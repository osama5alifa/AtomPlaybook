# Static check of the playbook. Reads only. Exit code 1 when something would break.
param([string]$Root = (Split-Path $PSScriptRoot -Parent))

$errors = New-Object System.Collections.Generic.List[string]
$warnings = New-Object System.Collections.Generic.List[string]
$Root = (Resolve-Path -LiteralPath $Root).Path

function Add-Problem([string]$message) { $errors.Add($message) }
function Get-Relative([string]$path) { $path.Substring($Root.Length).TrimStart('\') }

# ---------------------------------------------------------------
# 1. playbook.conf - AME's own page limits, defaults and images
# ---------------------------------------------------------------
$defined = New-Object System.Collections.Generic.List[string]
try {
    [xml]$conf = Get-Content -LiteralPath (Join-Path $Root 'playbook.conf') -Raw -Encoding UTF8
} catch {
    Write-Host "ERROR: playbook.conf is not valid XML: $($_.Exception.Message)"
    exit 1
}

$pageNumber = 0
foreach ($page in $conf.Playbook.FeaturePages.ChildNodes) {
    if ($page.NodeType -ne 'Element') { continue }
    $pageNumber++
    $type = $page.LocalName
    $label = "playbook.conf page $pageNumber ($type)"
    $options = @($page.SelectNodes('Options/*'))
    $top = $null -ne $page.SelectSingleNode('TopLine')
    $bottom = $null -ne $page.SelectSingleNode('BottomLine')

    if ($options.Count -gt 4) { Add-Problem "${label}: more than 4 options." }
    if ($type -ne 'RadioImagePage') {
        if ($top -and $bottom -and $options.Count -gt 2) { Add-Problem "${label}: TopLine and BottomLine allow only 2 options." }
        elseif (($top -or $bottom) -and $options.Count -gt 3) { Add-Problem "${label}: TopLine or BottomLine allows only 3 options." }
    }

    $names = @()
    foreach ($option in $options) {
        if ($option.GetAttribute('None') -eq 'true') { continue }
        $nameNode = $option.SelectSingleNode('Name')
        if (-not $nameNode) { Add-Problem "${label}: an option has no Name."; continue }
        $names += $nameNode.InnerText
        if ($defined -contains $nameNode.InnerText) { Add-Problem "${label}: option '$($nameNode.InnerText)' is defined twice." }
        $defined.Add($nameNode.InnerText)
        $file = $option.SelectSingleNode('FileName')
        if ($file -and -not (Test-Path -LiteralPath (Join-Path $Root "Images\$($file.InnerText).png"))) {
            Add-Problem "${label}: image Images\$($file.InnerText).png is missing."
        }
    }

    $default = $page.GetAttribute('DefaultOption')
    if ($default -and ($names -notcontains $default)) { Add-Problem "${label}: DefaultOption '$default' is not one of its options." }

    $length = $page.GetAttribute('Description').Length
    if ($length -and ($length -lt 50 -or $length -gt 85)) { $warnings.Add("${label}: Description is $length characters (AME docs say 50-85).") }
}

# ---------------------------------------------------------------
# 2. YAML - option names, task paths, scripts, one-line actions
# ---------------------------------------------------------------
$configuration = Join-Path $Root 'Configuration'
$used = New-Object System.Collections.Generic.List[string]

foreach ($yml in Get-ChildItem -LiteralPath $configuration -Recurse -Filter *.yml) {
    $number = 0
    foreach ($line in Get-Content -LiteralPath $yml.FullName -Encoding UTF8) {
        $number++
        if ($line -match '^\s*#') { continue }
        $where = "$(Get-Relative $yml.FullName):$number"

        if ($line -match '^\s*-\s*!\w+:\s*\{') {
            if ($line.TrimEnd() -notmatch '\}$') { Add-Problem "${where}: one-line action does not end with '}'." }
            if ((($line.ToCharArray() | Where-Object { $_ -eq "'" }).Count % 2) -ne 0) { Add-Problem "${where}: unbalanced single quote." }
        }

        if ($line -notmatch '^\s*-\s*!' -and $line -notmatch '^\s*options?:') { continue }

        $items = @()
        if ($line -match '\boption:\s*(''[^'']*''|"[^"]*"|[^,}\s]+)') {
            $items += $Matches[1].Trim('''', '"')
        }
        if ($line -match '\boptions:\s*\[([^\]]*)\]') {
            $list = @($Matches[1] -split ',' | ForEach-Object { $_.Trim().Trim('''', '"') } | Where-Object { $_ })
            if (@($list | Where-Object { -not $_.StartsWith('!') }).Count -eq 0) {
                Add-Problem "${where}: an 'options' list with only '!' items is always skipped by AME."
            }
            $items += $list
        }

        foreach ($item in $items) {
            if ($item.Contains('&') -and $item.Contains('!')) { Add-Problem "${where}: '&' and '!' cannot be combined in '$item'." }
            foreach ($name in ($item -split '&')) {
                $name = $name.TrimStart('!')
                $used.Add($name)
                if ($defined -notcontains $name) { Add-Problem "${where}: option '$name' is not defined in playbook.conf." }
            }
        }

        if ($line -match '!task:\s*\{\s*path:\s*''([^'']+)''') {
            if (-not (Test-Path -LiteralPath (Join-Path $configuration $Matches[1]))) { Add-Problem "${where}: task file '$($Matches[1])' is missing." }
        }
    }

    foreach ($match in [regex]::Matches((Get-Content -LiteralPath $yml.FullName -Raw -Encoding UTF8), '-File\s+([\w\-\.]+\.ps1)')) {
        $script = $match.Groups[1].Value
        if (-not (Test-Path -LiteralPath (Join-Path $Root "Executables\$script"))) { Add-Problem "$(Get-Relative $yml.FullName): script Executables\$script is missing." }
    }
}

foreach ($name in $defined) {
    if ($used -notcontains $name) { Write-Host "note: option '$name' has no actions of its own." }
}

# ---------------------------------------------------------------
# 3. Commands - what PowerShell really receives from AME
# ---------------------------------------------------------------
# AME starts PowerShell.exe with -C "<command>" and escapes nothing, so a plain
# double quote inside a command is lost on the way. Parsing the YAML text hides
# that. Here the exact argument string is built and split the way Windows does it.
Add-Type -Namespace Atom -Name CommandLine -MemberDefinition @'
[DllImport("shell32.dll", SetLastError = true, CharSet = CharSet.Unicode)]
private static extern IntPtr CommandLineToArgvW(string line, out int count);
[DllImport("kernel32.dll")]
private static extern IntPtr LocalFree(IntPtr memory);
public static string[] Split(string line) {
    int count;
    IntPtr list = CommandLineToArgvW(line, out count);
    if (list == IntPtr.Zero) throw new System.ComponentModel.Win32Exception();
    try {
        string[] result = new string[count];
        for (int i = 0; i < count; i++) result[i] = Marshal.PtrToStringUni(Marshal.ReadIntPtr(list, i * IntPtr.Size));
        return result;
    } finally { LocalFree(list); }
}
'@

function Get-DeliveredCommand([string]$arguments) {
    $parts = @([Atom.CommandLine]::Split("PowerShell.exe $arguments"))
    for ($i = 1; $i -lt $parts.Count; $i++) {
        if ($parts[$i] -match '^-(c|command)$') { return ($parts[($i + 1)..($parts.Count - 1)] -join ' ') }
    }
}

$commandCount = 0
$brokenCount = 0
$node = Get-Command node.exe -ErrorAction SilentlyContinue
$reader = Join-Path $PSScriptRoot 'read-tasks.js'
if (-not $node -or -not (Test-Path -LiteralPath (Join-Path $PSScriptRoot 'node_modules\yaml'))) {
    Add-Problem "The YAML files were not parsed. Install Node.js, then run: npm install --prefix tools"
} else {
    [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
    $json = & $node.Source $reader $configuration
    Add-Type -AssemblyName System.Web.Extensions
    $serializer = New-Object System.Web.Script.Serialization.JavaScriptSerializer
    $serializer.MaxJsonLength = [int]::MaxValue
    $playbook = $serializer.DeserializeObject(($json -join "`n"))
    foreach ($problem in $playbook.problems) { Add-Problem "Configuration\$($problem.file):$($problem.line): $($problem.message)" }

    foreach ($action in $playbook.actions) {
        $where = "Configuration\$($action.file):$($action.line)"
        $data = $action.data

        if ($action.type -eq 'cmd') {
            # Without TrustedInstaller AME adds no outer quotes, and cmd then strips the first and the last one.
            $trusted = -not $data.ContainsKey('runas') -or $data.runas -eq 'trustedInstaller'
            if (-not $trusted -and $data.command.StartsWith('"') -and ($data.command.Split('"').Count - 1) -gt 2) {
                Add-Problem "${where}: cmd removes the outer quotes of this command."
            }
            continue
        }

        if ($action.type -eq 'powerShell') {
            $commandCount++
            $written = $data.command
            $delivered = Get-DeliveredCommand "-NoP -ExecutionPolicy Bypass -NonInteractive -C `"$written`""
            # \" is the correct way to pass a double quote.
            $expected = $written.Replace('\"', '"')
        } elseif ($action.type -eq 'run' -and $data.exe -match '^powershell' -and $data.args -match '\s-(c|command)\s') {
            $delivered = Get-DeliveredCommand $data.args
            $expected = $delivered
        } else { continue }

        $tokens = $null
        $parseErrors = $null
        [void][System.Management.Automation.Language.Parser]::ParseInput([string]$delivered, [ref]$tokens, [ref]$parseErrors)
        if ($parseErrors.Count) {
            $brokenCount++
            Add-Problem "${where}: this step never runs, PowerShell gets a broken command: $($parseErrors[0].Message)"
        } elseif ($delivered -cne $expected) {
            Add-Problem "${where}: PowerShell gets a different text than the YAML shows. Use single quotes or \`"."
        }
    }
    Write-Host "Inline PowerShell steps: $commandCount, broken: $brokenCount."
}

# ---------------------------------------------------------------
# 4. Scripts - line endings, .reg headers, PowerShell syntax
# ---------------------------------------------------------------
$shipped = @('Executables', 'PostInstall', 'tools') | ForEach-Object { Join-Path $Root $_ } | Where-Object { Test-Path -LiteralPath $_ }
$files = @($shipped | ForEach-Object { Get-ChildItem -LiteralPath $_ -Recurse -File })

foreach ($file in $files) {
    $relative = Get-Relative $file.FullName
    # Windows PowerShell cannot open paths of 260 characters or more without this prefix
    $readPath = if ($file.FullName.Length -ge 260) { "\\?\$($file.FullName)" } else { $file.FullName }
    switch ($file.Extension.ToLower()) {
        { $_ -in '.bat', '.cmd' } {
            $text = [System.IO.File]::ReadAllText($readPath)
            if ($text -match "`r(?!`n)") { Add-Problem "${relative}: carriage returns without line feeds, cmd cannot run it." }
        }
        '.reg' {
            $lines = @(Get-Content -LiteralPath $readPath)
            $header = if ($lines.Count) { $lines[0].Trim() } else { '' }
            if ($header -ne 'Windows Registry Editor Version 5.00' -and $header -ne 'REGEDIT4') { Add-Problem "${relative}: bad .reg header." }
            for ($i = 1; $i -lt $lines.Count; $i++) {
                if ($lines[$i] -match '^[^;\[@"\s\-][^=]*"\s*=') { Add-Problem "${relative}:$($i + 1): value name is missing its opening quote." }
            }
        }
        '.ps1' {
            $tokens = $null
            $parseErrors = $null
            [void][System.Management.Automation.Language.Parser]::ParseFile($file.FullName, [ref]$tokens, [ref]$parseErrors)
            foreach ($problem in $parseErrors) { Add-Problem "${relative}:$($problem.Extent.StartLineNumber): $($problem.Message)" }
        }
    }
}

# A browser uninstaller without --force-uninstall opens a survey page and shows popups mid-install.
$automatic = @('Configuration', 'Executables') | ForEach-Object { Get-ChildItem -LiteralPath (Join-Path $Root $_) -Recurse -File -Include *.yml, *.ps1, *.cmd, *.bat }
foreach ($file in $automatic) {
    $number = 0
    foreach ($line in Get-Content -LiteralPath $file.FullName -Encoding UTF8) {
        $number++
        if ($line -match '--uninstall\b' -and $line -notmatch '--force-uninstall' -and $line -notmatch '^\s*#') {
            Add-Problem "$(Get-Relative $file.FullName):${number}: '--uninstall' without '--force-uninstall' causes popups."
        }
    }
}

# Bundled third-party files are reported but do not stop a build.
$thirdParty = '4 windows-defender-remover-main'
foreach ($problem in @($errors | Where-Object { $_.Contains($thirdParty) })) {
    [void]$errors.Remove($problem)
    $warnings.Add("third-party file: $problem")
}

foreach ($warning in $warnings) { Write-Host "warning: $warning" }
foreach ($problem in $errors) { Write-Host "ERROR: $problem" }
Write-Host ("Checked {0} option names, {1} script files: {2} error(s), {3} warning(s)." -f $defined.Count, $files.Count, $errors.Count, $warnings.Count)
if ($errors.Count) { exit 1 }
exit 0
