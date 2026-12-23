// Writes docs\reference\ACTIONS.md, SERVICES.md and SETTINGS.md from the task files, so they
// never differ. The purpose of a service, and the effect, source and evidence of a setting,
// are taken from the tables that are already in SERVICES.md and SETTINGS.md.
//
// node tools\make-reference.js
const fs = require('fs');
const path = require('path');
const { actions, applies, simulate } = require('./simulate.js');

const root = path.join(__dirname, '..');
const folder = path.join(root, 'docs', 'reference');
const version = fs.readFileSync(path.join(root, 'playbook.conf'), 'utf8').match(/<Version>([^<]+)/)[1];
const profiles = ['profile-tiny', 'profile-light', 'profile-standard'];

const choices = {
  'keep-bluetooth': ['Bluetooth ticked', 'Bluetooth unticked'],
  'keep-printing': ['Printing ticked', 'Printing unticked'],
  'keep-search': ['Search ticked', 'Search unticked'],
  'store-xbox-keep': ['Store kept', 'Store removed'],
  'defender-keep': ['Defender kept', 'Defender removed'],
};
const browsers = { 'browser-brave': 'Brave chosen', 'browser-firefox': 'Firefox chosen', 'browser-chrome': 'Chrome chosen', none: 'no browser chosen' };

// Every combination of the wizard pages for one profile
function wizard(profile) {
  const result = [];
  const names = Object.keys(choices);
  for (const browser of Object.keys(browsers)) {
    for (let bits = 0; bits < 1 << names.length; bits++) {
      const chosen = new Set([profile, browser]);
      const facts = new Set([browsers[browser]]);
      names.forEach((name, i) => {
        const on = Boolean(bits & (1 << i));
        if (on) chosen.add(name);
        else if (name.endsWith('-keep')) chosen.add({ 'store-xbox-keep': 'store-xbox-remove', 'defender-keep': 'defender-disable' }[name]);
        facts.add(choices[name][on ? 0 : 1]);
      });
      result.push({ chosen, facts });
    }
  }
  return result;
}
const wizards = Object.fromEntries(profiles.map(profile => [profile, wizard(profile)]));

// The shortest wording that is true for exactly these combinations
const facts = [...Object.values(choices).flat().reverse(), ...Object.values(browsers)];
function condition(profile, test) {
  const all = wizards[profile];
  const same = check => all.every(item => check(item.facts) === test(item));
  for (const a of facts) if (same(f => f.has(a))) return a;
  for (const a of facts) for (const b of facts) if (same(f => f.has(a) && f.has(b))) return `${a} and ${b}`;
  for (const a of facts) for (const b of facts) if (same(f => f.has(a) || f.has(b))) return `${a} or ${b}`;
  throw new Error('No short wording for a condition. Add one to make-reference.js.');
}

const code = text => '`' + String(text).replace(/\s*\n\s*/g, ' ').replace(/\|/g, '\\|').trim() + '`';
const startNames = { 0: 'Boot', 1: 'System', 2: 'Automatic', 3: 'Manual', 4: 'Disabled' };

function describe({ type, data }) {
  const build = data.builds ? ` (build ${data.builds.join(', ')})` : '';
  const removed = !data.operation || data.operation === 'delete';
  switch (type) {
    case 'service': return ['Service', `${code(data.name)} ${data.operation === 'change' ? `set to ${startNames[data.startup]}` : 'removed'}${build}`];
    case 'registryValue': {
      const name = code(`${data.path}\\${data.value || '(default)'}`);
      if (data.operation === 'delete') return ['Registry', `delete ${name}${build}`];
      return ['Registry', `${name} = ${data.data === '' ? 'empty' : code(data.data)}${build}`];
    }
    case 'registryKey': return ['Registry key', `${removed ? 'delete' : 'add'} ${code(data.path)}${build}`];
    case 'scheduledTask': return ['Task', `${{ deleteFolder: 'delete folder', disable: 'disable', enable: 'enable' }[data.operation] || 'delete'} ${code(data.path)}${build}`];
    case 'appx': return ['App', `${data.operation === 'clearCache' ? 'clear the cache of' : 'remove packages matching'} ${code(data.name)}${data.type ? ` (${data.type})` : ''}${build}`];
    case 'taskKill': return ['Process', `stop ${code(data.name)}`];
    case 'run': {
      const script = (data.args || '').match(/-File (.+)$/);
      return [script ? 'Script' : 'Command', code(script ? script[1] : `${data.exe} ${data.args || ''}`) + build];
    }
    case 'cmd': case 'powerShell': return ['Command', code(data.command) + build];
  }
  return null;
}

function cell(action, profile) {
  const list = [...action.conditions, action.data].map(({ builds, onUpgrade, ...rest }) => rest);
  const test = item => list.every(entry => applies(entry, item.chosen, 26100, true));
  const count = wizards[profile].filter(test).length;
  if (count === 0) return '-';
  return count === wizards[profile].length ? 'yes' : `if ${condition(profile, test)}`;
}

function writeActions() {
  const files = new Map();
  for (const action of actions) {
    const text = describe(action);
    if (!text) continue;
    if (!files.has(action.file)) files.set(action.file, []);
    files.get(action.file).push(`| ${text[0]} | ${text[1]} | ${profiles.map(profile => cell(action, profile)).join(' | ')} |`);
  }
  const total = [...files.values()].reduce((sum, rows) => sum + rows.length, 0);
  const out = [
    '# Atom Playbook: every action', '', `Applies to version \`${version}\`.`, '',
    '## 1. How to read the tables', '',
    `The tables list ${total} actions from \`main.yml\` and ${files.size - 1} task files, in the order they run. Progress messages and task calls are not listed.`, '',
    '| Cell | Meaning |', '| --- | --- |', '| yes | Always runs for that profile |', '| - | Never runs for that profile |', '| if ... | Depends on your wizard choices |', '',
    'What each script does: [02 §4](../02_ARCHITECTURE_AND_CORE.md#4-execution-pipeline).', '',
    'This page is written by `tools\\make-reference.js`. Change the task files, not this page.',
  ];
  let number = 1;
  for (const [file, rows] of files) {
    out.push('', `## ${++number}. \`${path.win32.basename(file)}\` (${rows.length} action${rows.length === 1 ? '' : 's'})`, '', '<details>', '<summary>Show actions</summary>', '',
      '| Type | Action | Tiny | Lite | Standard |', '| --- | --- | --- | --- | --- |', ...rows, '', '</details>');
  }
  fs.writeFileSync(path.join(folder, 'ACTIONS.md'), out.join('\n') + '\n');
  return total;
}

function writeServices() {
  const file = path.join(folder, 'SERVICES.md');
  const old = fs.readFileSync(file, 'utf8').replace(/\r\n/g, '\n');
  const purposes = new Map([...old.matchAll(/^\| `([^`]+)` \| ([^|]+) \|/gm)].map(match => [match[1].toLowerCase(), match[2]]));
  const names = new Map();
  const final = Object.fromEntries(profiles.map(profile => [profile, wizards[profile].map(item => {
    const { service } = simulate(item.chosen, 26100, false).final;
    for (const { name } of service.values()) if (!names.has(name.toLowerCase())) names.set(name.toLowerCase(), name);
    return { item, service };
  })]));

  const missing = [];
  const rows = [...names].sort(([a], [b]) => a.localeCompare(b)).map(([key, name]) => {
    if (!purposes.has(key)) missing.push(name);
    const cells = profiles.map(profile => {
      const values = new Map(final[profile].map(({ item, service }) => [item, service.has(key) ? service.get(key).value.replace('Deleted', 'Removed') : 'unchanged']));
      const kinds = [...new Set(values.values())].sort((a, b) => (a === 'unchanged') - (b === 'unchanged') || (a === 'Disabled' ? -1 : b === 'Disabled' ? 1 : 0));
      if (kinds.length === 1) return kinds[0];
      if (kinds.length > 2) throw new Error(`${name}: more than two results on ${profile}`);
      if (kinds[1] === 'unchanged') return `${kinds[0]} if ${condition(profile, item => values.get(item) === kinds[0])}`;
      return `${kinds[0]} (${kinds[1]} if ${condition(profile, item => values.get(item) === kinds[1])})`;
    });
    return `| \`${name}\` | ${purposes.get(key) || '?'} | ${cells.join(' | ')} |`;
  });
  if (missing.length) console.log(`Add a purpose in SERVICES.md for: ${missing.join(', ')}`);

  const start = old.indexOf('| Service | Purpose |');
  const rest = old.slice(start).split('\n');
  const end = rest.findIndex(line => !line.startsWith('|'));
  const head = old.slice(0, start).replace(/\*\*\d+ services\*\*/, `**${rows.length} services**`).replace(/version `[^`]+`/, `version \`${version}\``);
  fs.writeFileSync(file, `${head}${rest.slice(0, 2).join('\n')}\n${rows.join('\n')}\n${end < 0 ? '' : rest.slice(end + 1).join('\n')}`);
  return rows.length;
}

// Registry values, boot, power and network commands, and scheduled tasks. The rows go between
// the two markers in SETTINGS.md, the text around them is written by hand.
function writeSettings() {
  const file = path.join(folder, 'SETTINGS.md');
  const old = fs.readFileSync(file, 'utf8').replace(/\r\n/g, '\n');
  const known = new Map([...old.matchAll(/^\| (`[^`]+`) \|(?: [^|]* \|){4} ([^|]+ \| [^|]+ \| [^|]+) \|$/gm)].map(match => [match[1].toLowerCase(), match[2]]));
  const rows = new Map();
  const missing = new Set();
  for (const action of actions) {
    const { type, data } = action;
    let name, value;
    if (type === 'registryValue' && !data.path.includes('\\Project Atom')) {
      name = code(`${data.path}\\${data.value || '(default)'}`);
      value = data.operation === 'delete' ? 'deleted' : data.data === '' ? 'empty' : code(data.data);
    } else if (type === 'scheduledTask') {
      name = code(data.path);
      value = { disable: 'disabled', enable: 'enabled', deleteFolder: 'folder deleted' }[data.operation] || 'deleted';
    } else if (type === 'run' && /^(bcdedit|powercfg|netsh|compact\.exe|sc\.exe)$/.test(data.exe) || type === 'powerShell' && /MMAgent/.test(data.command)) {
      name = code(type === 'run' ? `${data.exe} ${data.args}` : data.command);
      value = 'run';
    } else continue;
    const cells = profiles.map(profile => cell(action, profile));
    const about = known.get(name.toLowerCase());
    if (!about) missing.add(name);
    const row = `| ${name} | ${value}${data.builds ? `, build ${data.builds.join(', ')}` : ''} | ${cells.join(' | ')} | ${about || '? | ? | ?'} |`;
    rows.set(row, true);
  }
  if (missing.size) console.log(`Add effect, source and evidence in SETTINGS.md for: ${[...missing].join(', ')}`);
  const [start, end] = ['<!-- settings start -->', '<!-- settings end -->'];
  const table = ['| Setting | Value | Tiny | Lite | Standard | Effect | Source | Evidence |', '| --- | --- | --- | --- | --- | --- | --- | --- |', ...rows.keys()];
  fs.writeFileSync(file, `${old.slice(0, old.indexOf(start) + start.length)}\n\n${table.join('\n')}\n\n${old.slice(old.indexOf(end))}`.replace(/version `[^`]+`/, `version \`${version}\``));
  return rows.size;
}

console.log(`${writeActions()} actions, ${writeServices()} services, ${writeSettings()} settings.`);
