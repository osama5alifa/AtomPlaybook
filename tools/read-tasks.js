// Reads main.yml and every task file with a real YAML parser and returns the actions
// in the order AME runs them. Used by check-options.ps1 and simulate.js.
// Usage: node read-tasks.js <Configuration folder>
const fs = require('fs');
const path = require('path');
const YAML = require('yaml');

function readPlaybook(root) {
  const actions = [];
  const problems = [];
  const seen = new Set();

  function readFile(name, conditions) {
    const file = path.join(root, name);
    seen.add(path.normalize(name).toLowerCase());
    if (!fs.existsSync(file)) { problems.push({ file: name, line: 0, message: 'file is missing' }); return; }

    const text = fs.readFileSync(file, 'utf8').replace(/^\uFEFF/, '');
    const rows = text.split('\n');
    const lines = new YAML.LineCounter();
    // AME turns each scalar into text or a typed property itself, so all scalars stay text here.
    const doc = YAML.parseDocument(text, { schema: 'failsafe', lineCounter: lines, logLevel: 'silent' });
    for (const error of doc.errors) {
      problems.push({ file: name, line: error.linePos ? error.linePos[0].line : 0, message: error.message.split('\n')[0] });
    }
    const list = doc.contents && doc.contents.items ? doc.get('actions', true) : null;
    if (!list || !list.items) { problems.push({ file: name, line: 0, message: 'no actions found' }); return; }

    const own = {};
    for (const key of ['option', 'options', 'builds', 'onUpgrade', 'cpuArch']) {
      const node = doc.get(key, true);
      if (node) own[key] = node.toJSON();
    }
    const scope = Object.keys(own).length ? [...conditions, own] : conditions;

    for (const node of list.items) {
      let line = lines.linePos(node.range[0]).line;
      while (line > 1 && !/^\s*-\s*!/.test(rows[line - 1])) line--;
      if (!node.tag || !node.items) { problems.push({ file: name, line, message: 'entry is not an action' }); continue; }
      const type = node.tag.replace(/^!|:$/g, '');
      const data = node.toJSON();
      if (/^(task|service|scheduledTask|appx|registryValue|registryKey)$/.test(type) && !rows[line - 1].trimEnd().endsWith('}')) {
        problems.push({ file: name, line, message: 'must be on one line, because Write-Report.ps1 reads it that way' });
      }
      if (type === 'task') {
        const { path: target, ...rest } = data;
        readFile(target, Object.keys(rest).length ? [...scope, rest] : scope);
      } else {
        actions.push({ file: name.replace(/\//g, '\\'), line, type, conditions: scope, data });
      }
    }
  }

  readFile('main.yml', []);
  for (const entry of fs.readdirSync(root, { recursive: true })) {
    if (/\.yml$/i.test(entry) && !seen.has(path.normalize(entry).toLowerCase())) {
      problems.push({ file: entry, line: 0, message: 'not started by any task, so AME never runs it' });
    }
  }
  return { actions, problems };
}

module.exports = { readPlaybook };
if (require.main === module) console.log(JSON.stringify(readPlaybook(process.argv[2])));
