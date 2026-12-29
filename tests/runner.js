#!/usr/bin/env node
'use strict';

const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { spawnSync, execFileSync } = require('node:child_process');

const testsDir = __dirname;
const rootDir = path.resolve(testsDir, '..');

function usage() {
  console.log(`Usage: node tests/runner.js [suite[/test]] [options]

Options:
  --factorio <path>     Factorio executable (otherwise search Steam libraries)
  --timeout <seconds>   Per-test timeout, including startup (default: 120)
  --test-arg <string>   Value available to scenarios as script.test_arg
  --help                Show this help`);
}

function parseArgs(args) {
  const options = { timeout: 120 };
  const seen = new Set();
  for (let i = 0; i < args.length; i++) {
    const arg = args[i];
    if (arg === '--help') {
      usage();
      process.exit(0);
    } else if (['--factorio', '--timeout', '--test-arg'].includes(arg)) {
      if (i + 1 >= args.length || args[i + 1].startsWith('--')) {
        throw new Error(`${arg} requires a value`);
      }
      const key = { '--factorio': 'factorio', '--timeout': 'timeout', '--test-arg': 'testArg' }[arg];
      if (seen.has(key)) throw new Error(`Duplicate ${arg}`);
      seen.add(key);
      options[key] = args[++i];
    } else if (arg.startsWith('-')) {
      throw new Error(`Unknown option: ${arg}`);
    } else if (options.selection !== undefined) {
      throw new Error('Specify at most one suite or suite/test');
    } else {
      options.selection = arg;
    }
  }
  options.timeout = Number(options.timeout);
  if (!Number.isInteger(options.timeout * 1000) || options.timeout < 0.001 || options.timeout * 1000 > 2147483647) {
    throw new Error('Timeout must be between 0.001 and 2147483.647 seconds, in millisecond increments');
  }
  return options;
}

function steamRoots() {
  const home = os.homedir();
  if (process.platform === 'win32') {
    const roots = [];
    try {
      const output = execFileSync('reg', ['query', 'HKCU\\Software\\Valve\\Steam', '/v', 'SteamPath'], { encoding: 'utf8', stdio: ['ignore', 'pipe', 'ignore'] });
      const match = output.match(/SteamPath\s+REG_\w+\s+(.+)/i);
      if (match) roots.push(match[1].trim());
    } catch (error) {
      if (error.code !== 'ENOENT' && error.status !== 1) throw error;
    }
    if (process.env['ProgramFiles(x86)']) roots.push(path.join(process.env['ProgramFiles(x86)'], 'Steam'));
    if (process.env.ProgramFiles) roots.push(path.join(process.env.ProgramFiles, 'Steam'));
    return roots;
  }
  if (process.platform === 'darwin') return [path.join(home, 'Library', 'Application Support', 'Steam')];
  return [path.join(home, '.steam', 'steam'), path.join(home, '.local', 'share', 'Steam'), path.join(home, '.var', 'app', 'com.valvesoftware.Steam', '.local', 'share', 'Steam')];
}

function findFactorio() {
  const libraries = new Set(steamRoots());
  for (const root of [...libraries]) {
    const libraryFile = path.join(root, 'steamapps', 'libraryfolders.vdf');
    if (!fs.existsSync(libraryFile)) continue;
    const content = fs.readFileSync(libraryFile, 'utf8');
    for (const match of content.matchAll(/"path"\s+"((?:\\.|[^"\\])*)"/g)) {
      libraries.add(match[1].replace(/\\\\/g, '\\').replace(/\\"/g, '"'));
    }
  }
  const executable = process.platform === 'win32' ? ['bin', 'x64', 'factorio.exe']
    : process.platform === 'darwin' ? ['factorio.app', 'Contents', 'MacOS', 'factorio']
      : ['bin', 'x64', 'factorio'];
  for (const library of libraries) {
    const candidate = path.join(library, 'steamapps', 'common', 'Factorio', ...executable);
    if (fs.existsSync(candidate)) return candidate;
  }
  throw new Error('Factorio not found in Steam libraries; specify --factorio <path>');
}

function discoverTests(selection) {
  const parts = selection ? selection.split(/[\\/]/) : [];
  if (parts.length > 2 || parts.some(part => !part || part === '.' || part === '..')) {
    throw new Error('Selection must be a suite or suite/test');
  }
  const directories = dir => fs.readdirSync(dir, { withFileTypes: true })
    .filter(entry => entry.isDirectory()).map(entry => entry.name).sort();
  const suites = directories(testsDir).filter(name => !parts[0] || name === parts[0]);
  const tests = [];
  for (const suite of suites) {
    for (const test of directories(path.join(testsDir, suite))) {
      if (parts[1] && test !== parts[1]) continue;
      const dir = path.join(testsDir, suite, test);
      if (!fs.existsSync(path.join(dir, 'control.lua'))) throw new Error(`Missing control.lua: ${suite}/${test}`);
      tests.push({ name: `${suite}/${test}`, dir });
    }
  }
  if (!tests.length) throw new Error(`No tests found${selection ? ` for ${selection}` : ''}`);
  return tests;
}

function main() {
  const options = parseArgs(process.argv.slice(2));
  const tests = discoverTests(options.selection);
  const executable = path.resolve(options.factorio || findFactorio());
  if (!fs.existsSync(executable)) throw new Error(`Factorio executable not found: ${executable}`);

  const tempDir = fs.mkdtempSync(path.join(os.tmpdir(), 'trainlib-tests-'));
  try {
    const modsDir = path.join(tempDir, 'mods');
    const scenariosDir = path.join(tempDir, 'scenarios');
    fs.mkdirSync(modsDir);
    fs.mkdirSync(scenariosDir);
    const mods = [{ name: 'base', enabled: true }];
    for (const entry of fs.readdirSync(path.join(rootDir, 'mods'), { withFileTypes: true })) {
      if (!entry.isDirectory()) continue;
      const source = path.join(rootDir, 'mods', entry.name);
      const info = JSON.parse(fs.readFileSync(path.join(source, 'info.json'), 'utf8'));
      fs.cpSync(source, path.join(modsDir, entry.name), {
        recursive: true,
        filter: file => path.basename(file) !== '.git'
      });
      mods.push({ name: info.name, enabled: true });
    }
    fs.writeFileSync(path.join(modsDir, 'mod-list.json'), JSON.stringify({ mods }));
    const dataDir = path.resolve(path.dirname(executable), process.platform === 'darwin' ? '..' : '../..', 'data');
    const config = path.join(tempDir, 'config.ini');
    fs.writeFileSync(config, `[path]\nread-data=${dataDir}\nwrite-data=${tempDir}\n`);

    let failed = 0;
    for (const test of tests) {
      const scenario = path.join(scenariosDir, 'test');
      fs.cpSync(test.dir, scenario, { recursive: true });
      console.log(`\nRunning ${test.name}`);
      const args = ['--config', config, '--test-scenario', 'test'];
      if (options.testArg !== undefined) args.push('--test-arg', options.testArg);
      const result = spawnSync(executable, args, { stdio: 'inherit', timeout: options.timeout * 1000 });
      if (result.error || result.status !== 0) {
        failed++;
        const reason = result.error ? result.error.message : result.signal ? `signal ${result.signal}` : `exit code ${result.status}`;
        console.error(`FAIL ${test.name}: ${reason}`);
      } else {
        console.log(`PASS ${test.name}`);
      }
      fs.rmSync(scenario, { recursive: true, force: true });
    }
    console.log(`\n${tests.length - failed}/${tests.length} tests passed.`);
    if (failed) process.exitCode = 1;
  } finally {
    fs.rmSync(tempDir, { recursive: true, force: true });
  }
}

try {
  main();
} catch (error) {
  console.error(`Error: ${error.message}`);
  process.exitCode = 1;
}
