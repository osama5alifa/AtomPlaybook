// Applies main.yml on paper for one set of wizard choices and prints the final value of
// every service, registry value, scheduled task and app. Reads only, changes nothing.
// The scripts in Executables are listed, not followed.
//
// node tools\simulate.js --options profile-light,store-xbox-keep,defender-keep [--build 26100] [--json]
// node tools\simulate.js --conflicts      values written twice with different data, for every combination
// node tools\simulate.js --repeats        values written twice with the same data
const path = require('path');
const { readPlaybook } = require('./read-tasks.js');

const args = process.argv.slice(2);
const valueOf = (name, fallback) => (args.includes(name) ? args[args.indexOf(name) + 1] : fallback);
const root = valueOf('--root', path.join(__dirname, '..'));
const { actions } = readPlaybook(path.join(root, 'Configuration'));

// Same rules as AmeliorationUtil.cs: an 'options' or 'builds' list needs one match without '!'.
function hasOption(text, chosen) {
  if (text === undefined) return true;
  if (text.includes('&')) return text.split('&').every(name => hasOption(name.trim(), chosen));
  return text.startsWith('!') ? !chosen.has(text.slice(1)) : chosen.has(text);
}
function hasBuild(text, build) {
  if (text.startsWith('!')) return !hasBuild(text.slice(1), build);
  const [, sign, number] = text.match(/^(>=|<=|>|<|)(\d+)/);
  const wanted = Number(number);
  return { '>=': build >= wanted, '<=': build <= wanted, '>': build > wanted, '<': build < wanted, '': build === wanted }[sign];
}
function listMatches(list, test) {
  if (!list) return true;
  return list.some(item => !item.startsWith('!') && test(item)) && list.every(item => !item.startsWith('!') || test(item));
}
function applies(condition, chosen, build, upgrade) {
  return hasOption(condition.option, chosen)
    && listMatches(condition.options, item => hasOption(item, chosen))
    && listMatches(condition.builds, item => hasBuild(item, build))
    && (condition.onUpgrade !== 'true' || upgrade);
}

const startNames = { 0: 'Boot', 1: 'System', 2: 'Automatic', 3: 'Manual', 4: 'Disabled' };

function simulate(chosen, build, upgrade) {
  const final = { service: new Map(), registry: new Map(), task: new Map(), app: new Map(), scripts: [] };
  const writes = new Map();
  const put = (kind, name, value, action) => {
    const key = name.toLowerCase();
    const where = `${action.file}:${action.line}`;
    if (!writes.has(kind + key)) writes.set(kind + key, { kind, name, list: [] });
    writes.get(kind + key).list.push({ value, where });
    final[kind].set(key, { name, value, where });
  };

  for (const action of actions) {
    const { type, data } = action;
    if (![...action.conditions, data].every(condition => applies(condition, chosen, build, upgrade))) continue;
    if (type === 'service') {
      if (data.operation === 'change') put('service', data.name, startNames[data.startup], action);
      else if (!data.operation || data.operation === 'delete') put('service', data.name, 'Deleted', action);
    } else if (type === 'registryValue') {
      const name = `${data.path}\\${data.value || '(default)'}`;
      put('registry', name, data.operation === 'delete' ? 'Deleted' : `${data.data}`, action);
    } else if (type === 'registryKey') {
      const removed = data.operation !== 'add';
      if (!removed) continue;
      for (const [key, entry] of [...final.registry]) {
        if (key.startsWith(data.path.toLowerCase() + '\\')) put('registry', entry.name, 'Deleted', action);
      }
      put('registry', `${data.path}\\`, 'Key deleted', action);
    } else if (type === 'scheduledTask') {
      put('task', data.path, data.operation || 'delete', action);
    } else if (type === 'appx') {
      if (data.operation === 'clearCache') continue;
      put('app', data.name, 'Removed', action);
    } else if (type === 'run' || type === 'powerShell' || type === 'cmd') {
      const text = type === 'run' ? `${data.exe} ${data.args || ''}` : data.command.trim().split('\n')[0];
      final.scripts.push(`${action.file}:${action.line}  ${text}`);
    }
  }
  return { final, writes };
}

function combinations() {
  const result = [];
  for (const profile of ['profile-tiny', 'profile-light', 'profile-standard']) {
    for (const store of ['store-xbox-keep', 'store-xbox-remove']) {
      for (const defender of ['defender-keep', 'defender-disable']) {
        for (let bits = 0; bits < 8; bits++) {
          const extras = ['keep-bluetooth', 'keep-printing', 'keep-search'].filter((_, i) => bits & (1 << i));
          for (const build of [19045, 26100]) result.push({ chosen: new Set([profile, store, defender, ...extras]), build });
        }
      }
    }
  }
  return result;
}

function printWrites(wanted) {
  const found = new Map();
  for (const { chosen, build } of combinations()) {
    for (const { kind, name, list } of simulate(chosen, build, true).writes.values()) {
      if (list.length < 2) continue;
      const different = new Set(list.map(write => write.value)).size > 1;
      if (different !== (wanted === 'conflicts')) continue;
      const text = `${kind}  ${name}\n    ${list.map(write => `${write.value} (${write.where})`).join(' -> ')}`;
      found.set(text, (found.get(text) || new Set()).add([...chosen][0].replace('profile-', '')));
    }
  }
  for (const [text, profiles] of found) console.log(`${text}  [${[...profiles].join(', ')}]`);
  console.log(`${found.size} ${wanted}.`);
}

module.exports = { actions, applies, simulate };
if (require.main !== module) {
  // Used by make-reference.js
} else if (args.includes('--conflicts')) printWrites('conflicts');
else if (args.includes('--repeats')) printWrites('repeats');
else {
  const chosen = new Set(valueOf('--options', 'profile-light,store-xbox-keep,defender-keep').split(','));
  const { final } = simulate(chosen, Number(valueOf('--build', 26100)), args.includes('--upgrade'));
  if (args.includes('--json')) {
    const plain = {};
    for (const kind of ['service', 'registry', 'task', 'app']) plain[kind] = [...final[kind].values()];
    console.log(JSON.stringify({ ...plain, scripts: final.scripts }));
  } else {
    for (const kind of ['service', 'registry', 'task', 'app']) {
      console.log(`\n${kind} (${final[kind].size})`);
      for (const { name, value, where } of [...final[kind].values()].sort((a, b) => a.name.localeCompare(b.name))) {
        console.log(`  ${value}  ${name}  (${where})`);
      }
    }
    console.log(`\nscripts and commands, in order (${final.scripts.length})`);
    for (const line of final.scripts) console.log(`  ${line}`);
  }
}
