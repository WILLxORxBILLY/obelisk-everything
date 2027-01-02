"""Replay historical Lean errors with their original declared imports."""
import argparse
from ast import literal_eval
from collections import Counter, defaultdict
import gzip
from pathlib import Path
import hashlib
from itertools import combinations, product
import json
import re
import subprocess
import time

from evidence import stream
from intake import ROOT, compressed, dump, git
from kernel import allowed, deny, imp, opaque

MATHLIB = 'fc4f59e577feb1a4956671bc04ac18aaaf8cd842'
SOURCE_ID = re.compile(r'[a-f0-9]{40}')
BODY_ID = re.compile(r'[a-f0-9]{64}')
HEADER_ROOTS = {'Init', 'Lean', 'Std', 'Mathlib'}
FORBIDDEN_COMMANDS = re.compile(rb'(?m)^\s*(?:module|prelude|#(?:exit|guard_msgs|run|eval|check_failure))\b')
IMPORT_NAME = re.compile(r'[A-Za-z0-9_]+(?:\.[A-Za-z0-9_]+)*')
DRIVER = r'''import Lean

open Lean Elab Command

private unsafe def load (header : HeaderSyntax) (msgs : MessageLog)
    (ctx : Parser.InputContext) (opts : Options) : IO (Environment × MessageLog) := do
  enableInitializersExecution
  processHeader header opts msgs ctx (mainModule := `Case)

private def untilError (ctx : Parser.InputContext) (parser : Parser.ModuleParserState)
    (state : Command.State) : IO Command.State := do
  let process : Frontend.FrontendM Command.State := do
    repeat
      let done ← Frontend.processCommand
      let current ← Frontend.getCommandState
      if done || current.messages.hasErrors then return current
    Frontend.getCommandState
  let (result, _) ← (process {inputCtx := ctx}).run
    {commandState := state, parserState := parser, cmdPos := parser.pos}
  return result

run_cmd do
  let opts := ({} : Options).setBool `Elab.async false |>.set `maxHeartbeats (1000000 : Nat)
  let input ← IO.FS.Handle.mk "queue" .read
  let out ← IO.FS.Handle.mk "report" .write
  let mut cache : Option (Array Import × Environment) := none
  repeat
    let entry ← input.getLine
    if entry.isEmpty then break
    let path := entry.trimAscii.toString
    out.putStrLn ("@F " ++ path)
    out.flush
    let ctx := Parser.mkInputContext (← IO.FS.readFile path) "Case.lean"
    let (header, st, hmsgs) ← Parser.parseHeader ctx
    let imports := headerToImports header
    if (HeaderSyntax.isModule header) ||
        imports.any (fun i => !([`Init, `Lean, `Std, `Mathlib].contains i.module.getRoot)) then
      throwError "Unexpected header in recovery queue"
    let (base, msgs) ← match cache with
      | some (oldImports, env) =>
        if imports == oldImports then pure (env, hmsgs) else unsafe load header hmsgs ctx opts
      | none => unsafe load header hmsgs ctx opts
    if !msgs.hasErrors then
      cache := some (imports, base)
    let result ← if msgs.hasErrors then
        pure (Command.mkState base msgs opts)
      else
        untilError ctx st (Command.mkState base msgs opts)
    if result.messages.hasErrors then
      for msg in result.messages.toList do
        if msg.severity == .error then
          out.putStrLn ("@E " ++ (toJson (msg.pos.line, (← msg.data.toString).take 500 |>.toString)).compress)
          break
    else
      withEnv result.env do
        for (n, ci) in result.env.constants.map₂.toList do
          if let .thmInfo _ := ci then
            let ax ← Lean.collectAxioms n
            let used := ci.getUsedConstantsAsSet.toList.filter (fun k => result.env.constants.map₂.contains k)
            out.putStrLn ("@P " ++ (toJson (toString n, toString ci.type, ax.map toString, used.map toString)).compress)
    out.putStrLn "@DONE"
    out.flush
'''



COMPATIBILITY = {
    'add_right_eq_self': 'add_eq_left',
    'abs_add': 'abs_add_le',
    'Finset.not_mem_empty': 'Finset.notMem_empty',
    'Finset.card_insert_of_not_mem': 'Finset.card_insert_of_notMem',
    'Set.not_mem_empty': 'Set.notMem_empty',
}


def compatibility_driver():
    # Compile the aliases in the imported environment before the original
    # source is processed. Exclude those aliases from the source proof count.
    aliases = '\n'.join(f'alias {old} := {new}' for old, new in COMPATIBILITY.items())
    source = DRIVER.replace(
        '  processHeader header opts msgs ctx (mainModule := `Case)',
        '  let (base, diagnostics) ← processHeader header opts msgs ctx (mainModule := `Case)\n'
        '  if diagnostics.hasErrors then return (base, diagnostics)\n'
        f'  let (base, extra) ← Lean.Elab.process {json.dumps(aliases)} base opts\n'
        '  return (base, diagnostics ++ extra)',
    )
    return source.replace('          if let .thmInfo _ := ci then',
                          '          if base.constants.map₂.contains n then continue\n'
                          '          if let .thmInfo _ := ci then')


def legacy_driver():
    # Lean 4.15 uses the pre-module frontend API.
    return (DRIVER.replace('(header : HeaderSyntax)', '(header : Syntax)')
            .replace('  processHeader header opts msgs ctx (mainModule := `Case)',
                     '  let (base, diagnostics) ← processHeader header opts msgs ctx\n'
                     '  return (base.setMainModule `Case, diagnostics)')
            .replace('Option (Array Import × Environment)', 'Option (Array String × Environment)')
            .replace('    let imports := headerToImports header', '    let imports := (headerToImports header).map toString')
            .replace('    if (HeaderSyntax.isModule header) ||\n'
                     '        imports.any (fun i => !([`Init, `Lean, `Std, `Mathlib].contains i.module.getRoot)) then',
                     '    if (headerToImports header).any (fun i =>\n'
                     '        !(["Init", "Lean", "Std"].contains (i.module.toString.splitOn ".").head!)) then')
            .replace('entry.trimAscii.toString', 'entry.trim')
            .replace('.take 500 |>.toString', '.take 500'))


def driver_source(out):
    plan = json.loads((out / 'mode.json').read_bytes()) if (out / 'mode.json').exists() else 'exact'
    if plan == 'exact':
        return DRIVER
    if plan == 'mathlib-aliases':
        return compatibility_driver()
    if plan == 'lean415':
        return legacy_driver()
    raise ValueError('Unknown replay mode')

def import_names(source):
    names = [part.decode() for line in imp.findall(source)
             for part in line.split(b'--')[0].split()]
    if any(not IMPORT_NAME.fullmatch(name) or name.split('.')[0] not in HEADER_ROOTS
           for name in names):
        return None
    return tuple(sorted(names))


def prepare(out, baseline, previous, with_mathlib, aliases=False, legacy=False):
    if out.exists():
        raise ValueError('Choose an unused output directory')
    index = json.loads((baseline / 'inputs.json').read_bytes())
    if aliases:
        names = {c.rsplit('.', 1)[-1] if c.startswith(('Finset.', 'Set.')) else c
                 for c in COMPATIBILITY} | set(COMPATIBILITY)
        failed = {body for body, line in old_errors(previous)
                  for name in names if re.search(
                      rb'`' + re.escape(name.encode()) + rb'(?:\.[a-zA-Z0-9]+)?`', line)}
    else:
        failed = {body for body, _ in old_errors(previous)}
    recovered = {}
    sizes = {}
    batches = defaultdict(list)
    selected = {oid: key for oid, (_, key) in index.items() if key in failed}
    if any(not SOURCE_ID.fullmatch(oid) or not BODY_ID.fullmatch(key)
           for oid, key in selected.items()):
        raise ValueError('Invalid source map')
    out.mkdir(mode=0o700, parents=True)
    for oid, content in stream(selected):
        names = import_names(content)
        if names is None or deny.search(content) or len(content) > 500000 \
                or FORBIDDEN_COMMANDS.search(content):
            continue
        if aliases:
            if names != ('Mathlib',):
                continue
        elif 'Mathlib' in names or any(n.startswith('Mathlib.') for n in names):
            if not with_mathlib or 'Mathlib' in names:
                # The baseline already supplied every Mathlib import.
                continue
        body = re.sub(rb'(?m)^[ \t]*(?:(?:public|meta)[ \t]+)*import[ \t]+[^\n]+', b'', content)
        if hashlib.sha256(body).hexdigest() != selected[oid]:
            raise ValueError('Unverified baseline body ' + oid)
        recovered[oid] = [selected[oid], names]
        sizes[oid] = len(content)
        (out / oid).write_bytes(content)
        batches[names].append(oid)
    ordered = [oid for cohort in sorted(batches)
               for oid in sorted(batches[cohort], key=lambda key: (sizes[key], key))]
    dump(out / 'inputs.json', recovered)
    if aliases or legacy:
        dump(out / 'mode.json', 'mathlib-aliases' if aliases else 'lean415')
    (out / 'Recovery.lean').write_text(driver_source(out), encoding='utf-8')
    (out / 'queue').write_text(''.join(oid + '\n' for oid in ordered), encoding='utf-8')
    print(len(ordered), 'original sources queued from', len(failed), 'failed bodies', flush=True)


def driver_checksum(out):
    return hashlib.sha256((out / 'Recovery.lean').read_bytes()).hexdigest()


def run_with_deadline(command, out, details, timeout, file_timeout, startup_slack):
    """Allow a long case to be deferred without losing earlier receipts."""
    report = out / 'report'
    offset = 0
    completed = 0
    active = None
    start = time.monotonic()
    case_started = start
    with subprocess.Popen(command, stdout=details, stderr=subprocess.STDOUT) as process:
        while process.poll() is None:
            if report.exists():
                with report.open('rb') as reader:
                    reader.seek(offset)
                    for line in reader:
                        if not line.endswith(b'\n'):
                            break
                        offset += len(line)
                        if line.startswith(b'@F '):
                            active = line[3:].decode().strip()
                            case_started = time.monotonic()
                        elif line == b'@DONE\n':
                            completed += 1
                            active = None
            now = time.monotonic()
            limit = file_timeout if completed else file_timeout + startup_slack
            if now - start > timeout or active and now - case_started > limit:
                process.terminate()
                try:
                    process.wait(timeout=5)
                except subprocess.TimeoutExpired:
                    process.kill()
                    process.wait()
                if active:
                    if not SOURCE_ID.fullmatch(active):
                        raise ValueError('Invalid queue identity at deadline')
                    dump(out / 'deadline.json', {'blob': active, 'case_seconds': limit})
                print('Deferred a case after a resource deadline', flush=True)
                return
            time.sleep(1)
        if process.returncode:
            raise subprocess.CalledProcessError(process.returncode, command)


def run(out, tool, lib=None, timeout=400, file_timeout=None):
    out = out.resolve()
    tool = tool.resolve()
    if (out / 'report').exists():
        raise ValueError('Results already exist. Make a new attempt directory.')
    version = subprocess.check_output([tool / 'bin/lean', '--version'], text=True).strip()
    mode = json.loads((out / 'mode.json').read_bytes()) if (out / 'mode.json').exists() else 'exact'
    expected = '4.15.0' if mode == 'lean415' else '4.36.0'
    if f'version {expected},' not in version or mode == 'lean415' and lib:
        raise ValueError('Lean or Mathlib pin')
    command = ['prlimit', '--core=0', '--fsize=134217728', '--', 'bwrap', '--clearenv', '--unshare-all',
               '--new-session', '--die-with-parent', '--ro-bind', '/usr/lib', '/usr/lib',
               '--symlink', 'usr/lib', '/lib', '--ro-bind', '/usr/lib64', '/lib64',
               '--ro-bind', str(tool), '/tool', '--tmpfs', '/tmp', '--dev', '/dev',
               '--proc', '/proc', '--bind', str(out), '/job', '--chdir', '/job']
    if lib:
        lib = lib.resolve()
        if git('-C', str(lib), 'rev-parse', 'HEAD').decode().strip() != MATHLIB:
            raise ValueError('Mathlib pin')
        paths = [lib / '.lake/build/lib/lean', *sorted((lib / '.lake/packages').glob('*/.lake/build/lib/lean'))]
        command += ['--ro-bind', str(lib), '/library', '--setenv', 'LEAN_PATH',
                    ':'.join('/library/' + str(path.relative_to(lib)) for path in paths)]
    command += ['--', '/tool/bin/lean', '-j1', '-s65536', 'Recovery.lean']
    if driver_checksum(out) != hashlib.sha256(driver_source(out).encode()).hexdigest():
        raise ValueError('Recovery driver changed')
    has_mathlib = any(any(name.split('.')[0] == 'Mathlib' for name in names)
                      for _, names in json.loads((out / 'inputs.json').read_bytes()).values())
    if has_mathlib and not lib:
        raise ValueError('Supply the pinned Mathlib root for this queue')
    dump(out / 'run.json', {'driver_sha256': driver_checksum(out),
                            'lean': expected, 'mathlib': MATHLIB if lib else None,
                            **({'compatibility': COMPATIBILITY} if mode == 'mathlib-aliases' else {})})
    with (out / 'details').open('wb') as details:
        if file_timeout is None:
            subprocess.run(command, stdout=details, stderr=subprocess.STDOUT, timeout=timeout, check=True)
        else:
            if file_timeout < 1:
                raise ValueError('Use a positive case deadline')
            run_with_deadline(command, out, details, timeout, file_timeout, 100 if lib else 20)


def read_results(out):
    inputs = json.loads((out / 'inputs.json').read_bytes())
    results = {}
    active = None
    with (out / 'report').open('rb') as receipt:
        for line in receipt:
            if not line.endswith(b'\n'):
                break
            if line.startswith(b'@F '):
                if active is not None:
                    raise ValueError('Unclosed receipt')
                active = line[3:].decode().strip()
                if active not in inputs or active in results:
                    raise ValueError('Unrecognized or duplicate receipt ' + active)
                content = (out / active).read_bytes()
                blob = hashlib.sha1(f'blob {len(content)}\0'.encode() + content).hexdigest()
                if blob != active or tuple(inputs[active][1]) != import_names(content):
                    raise ValueError('Source checksum or header mismatch ' + active)
                rows = []
                error = None
            elif line.startswith(b'@P ') and active:
                name, (kind, (axioms, dependencies)) = json.loads(line[3:])
                mask = 0
                for axiom in axioms:
                    mask |= allowed.get(axiom.encode(), 8)
                rows.append([opaque(name.encode()), hashlib.sha256(kind.encode()).hexdigest(),
                             mask, sorted(opaque(dep.encode()) for dep in dependencies)])
            elif line.startswith(b'@E ') and active:
                error = json.loads(line[3:])
            elif line == b'@DONE\n' and active:
                if error and rows:
                    raise ValueError('Mixed receipt')
                status = ('error' if error else 'empty' if not rows else
                          'other-axiom' if any(row[2] & 8 for row in rows) else 'elaborated')
                results[active] = status, sorted(rows), error
                active = None
            else:
                raise ValueError('Unrecognized receipt')
    return inputs, results


def merge_results(roots):
    inputs = {}
    results = {}
    execution = None
    drivers = {}
    deadlines = {}
    for out in roots:
        sources, outcomes = read_results(out)
        run = json.loads((out / 'run.json').read_bytes())
        if run['driver_sha256'] != driver_checksum(out) or run['lean'] not in ('4.15.0', '4.36.0') \
                or run['mathlib'] not in (None, MATHLIB):
            raise ValueError('Unverified execution identity')
        digest = run.pop('driver_sha256')
        if execution and execution != run:
            raise ValueError('Replay environments differ. Collect them separately.')
        execution = run
        if (out / 'deadline.json').exists():
            deadline = json.loads((out / 'deadline.json').read_bytes())
            oid = deadline['blob']
            if oid not in sources:
                raise ValueError('Deadline outside recovery queue')
            deadlines[oid] = deadline['case_seconds']
        for oid, entry in sources.items():
            if inputs.setdefault(oid, entry) != entry:
                raise ValueError('Conflicting source index ' + oid)
        for oid, result in outcomes.items():
            if results.setdefault(oid, result) != result:
                raise ValueError('Conflicting replay ' + oid)
            drivers.setdefault(oid, digest)
    return inputs, results, execution, drivers, deadlines


def resume(out, original, attempts, limit):
    if out.exists() or limit is not None and limit < 1:
        raise ValueError('Choose an unused output directory and positive limit')
    inputs, results, _, _, _ = merge_results([original, *attempts])
    pending = sorted(inputs.keys() - results.keys(),
                     key=lambda oid: ((original / oid).stat().st_size, oid))
    selected = pending[:limit] if limit else pending
    selected.sort(key=lambda oid: (inputs[oid][1], (original / oid).stat().st_size, oid))
    out.mkdir(mode=0o700, parents=True)
    for oid in selected:
        content = (original / oid).read_bytes()
        if hashlib.sha1(f'blob {len(content)}\0'.encode() + content).hexdigest() != oid:
            raise ValueError('Source checksum mismatch ' + oid)
        (out / oid).write_bytes(content)
    dump(out / 'inputs.json', {oid: inputs[oid] for oid in selected})
    if (original / 'mode.json').exists():
        (out / 'mode.json').write_bytes((original / 'mode.json').read_bytes())
    (out / 'Recovery.lean').write_text(driver_source(out), encoding='utf-8')
    (out / 'queue').write_text(''.join(oid + '\n' for oid in selected), encoding='utf-8')
    print(len(selected), 'of', len(pending), 'pending sources queued', flush=True)


def collect(out, registry, attempts, prepared=None):
    inputs, results, execution, drivers, deadlines = merge_results([out, *attempts])
    if prepared:
        expected = 'mathlib-aliases' if execution.get('compatibility') else (
            'lean415' if execution['lean'] == '4.15.0' else 'exact')
        mode_path = prepared / 'mode.json'
        mode = json.loads(mode_path.read_bytes()) if mode_path.exists() else 'exact'
        if mode != expected:
            raise ValueError('Preparation and replay environments differ')
        queued = json.loads((prepared / 'inputs.json').read_bytes())
        for oid, (body, names) in queued.items():
            if not SOURCE_ID.fullmatch(oid) or not BODY_ID.fullmatch(body):
                raise ValueError('Invalid prepared source map')
            if not execution['mathlib'] and any(n.split('.')[0] == 'Mathlib' for n in names):
                raise ValueError('Prepared sources require the pinned Mathlib root')
            content = (prepared / oid).read_bytes()
            oid_bytes = f'blob {len(content)}\0'.encode() + content
            core = re.sub(rb'(?m)^[ \t]*(?:(?:public|meta)[ \t]+)*import[ \t]+[^\n]+', b'', content)
            if hashlib.sha1(oid_bytes).hexdigest() != oid or tuple(names) != import_names(content) \
                    or hashlib.sha256(core).hexdigest() != body:
                raise ValueError('Prepared source checksum or header mismatch ' + oid)
            entry = [body, names]
            if inputs.setdefault(oid, entry) != entry:
                raise ValueError('Conflicting prepared source ' + oid)
    counts = Counter()
    def rows():
        for oid, (body, names) in sorted(inputs.items()):
            status, theorems, error = results.get(oid, ('resource-limit' if oid in deadlines else 'pending', [], None))
            counts[status] += 1
            yield [oid, body, status, json.dumps(names, separators=(',', ':')),
                   str(error[0]) if error else '', json.dumps(theorems, separators=(',', ':')),
                   drivers.get(oid, '')]
    alias_mode = bool(execution.get('compatibility'))
    basename = ('recovery-ports' if alias_mode else
                'recovery-lean415' if execution['lean'] == '4.15.0' else
                'recovery-mathlib' if execution['mathlib'] else 'recovery-lean')
    checksum = compressed(registry / (basename + '.tsv.gz'), rows())
    scope = ('Unchanged proof bodies with a compatibility prelude supplying named Mathlib aliases'
             if alias_mode else
             'Re-elaboration of unchanged sources with original declared imports and independent axiom inspection')
    info = {**execution, 'driver_sha256': sorted(set(drivers.values())), 'sha256': checksum,
            'sources': counts, 'case_deadlines': {oid: seconds for oid, seconds in deadlines.items()
                if oid not in results}, 'scope': scope}
    dump(registry / (basename + '.json'), info)
    print(info)



def old_errors(previous):
    for root in previous:
        key = None
        diagnostic = None
        with (root / 'report').open('rb') as receipt:
            for line in receipt:
                if line.startswith(b'@F '):
                    key = line[3:].strip().decode()
                    diagnostic = None
                elif line.startswith(b'@E '):
                    diagnostic = line.split(b' ', 2)[2]
                elif line == b'@DONE\n' and diagnostic:
                    yield key, diagnostic


def context_matches(baseline, previous, commit, registry):
    """Find verbatim fragments inside their co-located historical source files."""
    commit = git('rev-parse', '--verify', f'{commit}^{{commit}}').decode().strip()
    index = json.loads((baseline / 'inputs.json').read_bytes())
    missing = {key for key, message in old_errors(previous) if message.startswith(b'unknown namespace ')}
    targets = {oid for oid, (_, digest) in index.items() if digest in missing}
    directories = defaultdict(set)
    locations = defaultdict(set)
    for record in git('--no-lazy-fetch', 'ls-tree', '-rz', commit).split(b'\0'):
        if not record:
            continue
        info, path = record.split(b'\t', 1)
        mode, kind, oid = info.decode().split()
        if kind == 'blob' and path.endswith(b'.lean'):
            directory = path.rsplit(b'/', 1)[0] if b'/' in path else b''
            directories[directory].add(oid)
            if oid in targets:
                locations[oid].add(directory)
    candidates = defaultdict(set)
    for fragment, dirs in locations.items():
        for directory in dirs:
            for candidate in directories[directory] - {fragment}:
                candidates[candidate].add(fragment)
    candidates = {oid: fragments for oid, fragments in candidates.items() if oid not in targets}
    check = subprocess.run(['git','--no-lazy-fetch','cat-file','--batch-check'],
                           input=''.join(oid + '\n' for oid in sorted(candidates)).encode(),
                           cwd=ROOT, capture_output=True, check=True).stdout
    available = {line.split()[0].decode() for line in check.splitlines()
                 if len(line.split()) == 3 and line.split()[1] == b'blob'}
    sources = {oid: content.strip() for oid, content in stream(locations)}
    matched = set()
    def rows():
        for container, payload in stream(available):
            for fragment in sorted(candidates[container]):
                content = sources[fragment]
                if not content:
                    continue
                i = payload.find(content)
                if i < 0 or payload.find(content, i + 1) >= 0:
                    continue
                before = payload[payload.rfind(b'\n', 0, i) + 1:i]
                j = i + len(content)
                if before.strip() or payload[j:].split(b'\n', 1)[0].strip():
                    continue
                matched.add(fragment)
                yield [fragment, container, str(payload.count(b'\n', 0, i) + 1),
                       str(content.count(b'\n') + 1), index.get(container, ['', 'unlisted'])[1]]
    checksum = compressed(registry / 'recovery-context.tsv.gz', rows())
    info = {'commit': commit, 'sha256': checksum, 'missing_namespace_sources': len(targets),
            'sources_in_tree': len(locations), 'source_fragments_located_in_full_source': len(matched),
            'excluded_unfetched_companions': len(candidates) - len(available),
            'scope': 'Unique line-aligned verbatim containment with outer whitespace ignored. No proof status is assigned.'}
    dump(registry / 'recovery-context.json', info)
    print(info)



def check_mathlib_imports(preparation, lib, registry):
    """Identify missing direct modules before running an exact-import replay."""
    lib = lib.resolve()
    if git('-C', str(lib), 'rev-parse', 'HEAD').decode().strip() != MATHLIB:
        raise ValueError('Mathlib pin')
    roots = [lib / '.lake/build/lib/lean',
             *sorted((lib / '.lake/packages').glob('*/.lake/build/lib/lean'))]
    if not (roots[0] / 'Mathlib.olean').is_file():
        raise ValueError('Build the pinned Mathlib environment first')
    sources = json.loads((preparation / 'inputs.json').read_bytes())
    missing = {}
    available = []
    count = 0
    for oid, (_, names) in sources.items():
        imports = [name for name in names if name.startswith('Mathlib.')]
        if not imports:
            continue
        count += 1
        absent = [name for name in imports
                  if not any((root / (name.replace('.', '/') + '.olean')).is_file()
                             for root in roots)]
        if absent:
            missing[oid] = sorted(set(absent))
        else:
            available.append(oid)
    info = {'mathlib': MATHLIB, 'lean': '4.36.0', 'sources': count,
            'missing_source_count': len(missing), 'missing': missing, 'available': sorted(available),
            'scope': 'Presence of original direct Mathlib imports in the pinned build. No proof status is assigned.'}
    dump(registry / 'recovery-mathlib-imports.json', info)
    print(count, 'specific Mathlib sources with', len(missing), 'missing direct-import cases')


def published_rows(registry, name):
    summary = json.loads((registry / f'{name}.json').read_bytes())
    data = (registry / f'{name}.tsv.gz').read_bytes()
    if hashlib.sha256(data).hexdigest() != summary['sha256']:
        raise ValueError('Published ledger checksum mismatch: ' + name)
    return summary, (line.split('\t') for line in gzip.decompress(data).decode().splitlines())


def recovery_coverage(registry):
    batch, baseline = published_rows(registry, 'batch')
    failed = {oid: body for oid, _, body, state, _ in baseline if state == 'error'}
    if len(set(failed.values())) != batch['distinct_bodies']['error']:
        raise ValueError('Standalone failed body count mismatch')
    evidence = defaultdict(dict)
    for mode in ('lean', 'lean415', 'ports', 'mathlib'):
        name = 'recovery-' + mode
        if mode == 'mathlib' and not (registry / f'{name}.json').exists():
            continue
        _, rows = published_rows(registry, name)
        for oid, body, state, *_ in rows:
            if failed.get(oid) != body:
                raise ValueError('Recovery source missing from the standalone failure ledger: ' + oid)
            evidence[oid][mode] = state
    _, matches = published_rows(registry, 'recovery-context')
    related = defaultdict(set)
    for fragment, container, *_ in matches:
        if fragment in failed:
            related[fragment].add(container)
    direct = json.loads((registry / 'recovery-mathlib-imports.json').read_bytes())
    available = set(direct['available'])
    outside = set(failed) - set(evidence)
    reasons = {oid: 'direct-import-absent' for oid in outside & direct['missing'].keys()}
    reasons.update({oid: 'direct-import-present' for oid in outside & available})
    unclassified = sorted(outside - reasons.keys())
    object_ids = ''.join(oid + '\n' for oid in unclassified).encode()
    local_objects = git('--no-lazy-fetch', 'cat-file', '--batch-check', data=object_ids)
    candidates = {fields[0].decode() for fields in map(bytes.split, local_objects.splitlines())
                  if len(fields) == 3 and fields[1] == b'blob'}
    for oid, content in stream(candidates):
        names = import_names(content)
        if len(content) > 500000 or deny.search(content) or FORBIDDEN_COMMANDS.search(content):
            reasons[oid] = 'outside-runner-constraints'
        elif names is None:
            reasons[oid] = 'project-import'
        elif 'Mathlib' in names:
            reasons[oid] = 'full-Mathlib-baseline-error'
        else:
            reasons[oid] = 'no-exact-import-attempt'
    for oid in outside - reasons.keys():
        reasons[oid] = 'source-unavailable'
    outcomes = defaultdict(set)
    priority = ('elaborated', 'resource-limit', 'pending', 'other-axiom', 'error', 'empty')

    def rows():
        for oid, body in sorted(failed.items()):
            statuses = evidence[oid]
            state = next((value for value in priority if value in statuses.values()), 'outside-recovery')
            outcomes[body].add(state)
            context = sorted(related.get(oid, ()))
            imports = ('missing' if oid in direct['missing'] else 'present' if oid in available else '')
            yield [oid, body, state, json.dumps(statuses, separators=(',', ':'), sort_keys=True),
                   json.dumps(context, separators=(',', ':')), imports, reasons.get(oid, '')]

    checksum = compressed(registry / 'recovery-coverage.tsv.gz', rows())
    types = (*priority, 'outside-recovery')
    by_body = Counter(min(states, key=types.index) for states in outcomes.values())
    info = {'batch_sha256': batch['sha256'], 'sha256': checksum, 'sources': len(failed),
            'distinct_bodies': by_body, 'outside_recovery_sources': Counter(reasons.values()),
            'scope': 'Recovery dispositions for published standalone replay errors. Fragment and import findings carry no proof status.'}
    dump(registry / 'recovery-coverage.json', info)
    print(info)


def check_sheet(registry):
    """Check the finite tetrahedron sheet where full Lean reduction is slow."""
    source = '9f298fd7555da7019dd6547bf61bdf7a26bd4631'
    lean = git('--no-lazy-fetch', 'cat-file', 'blob', source).decode()
    expected = literal_eval(re.search(r'^def twelve .* := (\[.*\])$', lean, re.M)[1])

    def neighbors(vertex):
        first = vertex[0]
        return [tuple(target if x == first else first if x == target else x for x in vertex)
                for target in range(4) if target != first]

    def grow(vertices):
        return list(dict.fromkeys(vertices + [v for u in vertices for v in neighbors(u)]))

    vertices = [(0, 1, 2, 3)]
    for _ in range(4):
        vertices = grow(vertices)
    if len(vertices) != 24 or vertices != grow(vertices):
        raise ValueError('Vertex bank')
    adjacency = {v: neighbors(v) for v in vertices}
    for v, row in adjacency.items():
        if len(set(row)) != 3 or any(v not in adjacency[u] for u in row):
            raise ValueError('Adjacency')

    faces = []
    for v in vertices:
        paths = [(v,)]
        cycles = []
        for length in range(1, 7):
            paths = [(x, *path) for path in paths for x in adjacency[path[0]]
                     if len(path) < 2 or x != path[1]]
            closed = [path for path in paths if path[0] == v
                      and length >= 3 and path[1] != path[-2]]
            if length < 6 and closed:
                raise ValueError('Unexpected short cycle')
            cycles += closed
        endpoints = Counter((path[1], path[-2]) for path in cycles)
        if endpoints != Counter((a,b) for a in adjacency[v] for b in adjacency[v] if a != b):
            raise ValueError('Six-cycle incidence')
        faces.extend(tuple(i for i,u in enumerate(vertices) if u in path) for path in cycles)
    faces = list(dict.fromkeys(faces))
    if faces != [tuple(face) for face in expected]:
        raise ValueError('Face order')

    edges = {tuple(sorted((vertices.index(v),vertices.index(u))))
             for v in vertices for u in adjacency[v]}
    vertex_masks = [sum(1 << i for i,face in enumerate(faces) if v in face)
                    for v in range(len(vertices))]
    if any(mask.bit_count() != 3 for mask in vertex_masks):
        raise ValueError('Vertex face incidence')
    if any((vertex_masks[a] & vertex_masks[b]).bit_count() != 2 for a,b in edges):
        raise ValueError('Edge face incidence')
    patterns = [p for p in range(1 << len(faces))
                if all((p & mask).bit_count() % 2 == 0 for mask in vertex_masks)]
    if (len(edges),len(faces),len(patterns)) != (36,12,4):
        raise ValueError('Cell or parity counts')
    info = {'source_blob':source,'vertices':len(vertices),'edges':len(edges),'faces':len(faces),
            'even_face_patterns':patterns,'scope':'Exact finite enumeration of the archived graph and parity conditions'}
    dump(registry / 'recovery-sheet.json', info)
    print(info)


def check_axis_base(registry):
    """Verify the four seed banks and the eight-axis extension from AxisCount."""
    source = 'edb071ef055241db19d28a6d1e7c1303df9f716f'
    lean = git('--no-lazy-fetch', 'cat-file', 'blob', source).decode()
    body = lean.split('def baseLL ',1)[1].split('\ndef base ',1)[0]
    bank = {int(n): literal_eval(data.replace('true','True').replace('false','False'))
            for n,data in re.findall(r'^  \| ([1-4]) => (\[.*\])$', body, re.M)}

    def charge(v):
        return sum(x and z for x,z in v) % 2

    def compare(u,v):
        return sum((x and z2) ^ (x2 and z) for (x,z),(x2,z2) in zip(u,v,strict=True)) % 2

    if [len(bank[n]) for n in range(1,5)] != [2,3,5,9]:
        raise ValueError('Unexpected original base banks')
    for width,axes in bank.items():
        if any(len(v)!=width or charge(v) for v in axes):
            raise ValueError('A base grade has odd charge or wrong width')
        if not all(compare(u,v)==1 for u,v in combinations(axes,2)):
            raise ValueError('A base pair is silent')
    first = bank[4][:8]
    offset = [tuple(sum(v[i][j] for v in first) % 2 for j in (0,1)) for i in range(4)]
    if charge(offset) or not all(compare(offset,v)==1 for v in first):
        raise ValueError('The extension offset must be singular and pair positively with all eight axes')
    info = {'source_blob':source,'base_sizes':{k:len(v) for k,v in bank.items()},
            'extension_axes':len(first),'extension_offset':offset,
            'scope':'Exact validation of the four seed banks and the fixed extension offset'}
    dump(registry / 'recovery-axis.json', info)
    print(info)


def check_quaternion_classes(registry):
    """Check the archived bar cycles and subgroup trivializations with integer arithmetic."""
    source = '9c1202db4aa1fc18d6ceb5e8ce2fe026caa8a09e'
    lean = git('--no-lazy-fetch', 'cat-file', 'blob', source).decode()
    untwisted, twisted = lean.split('namespace Twisted\n', 1)

    def table(section, name):
        match = re.search(r'^def ' + name + r' : [^\n]+ :=\s*(\[[^\]]*\])', section, re.M)
        if match is None:
            raise ValueError('Missing archived quaternion certificate: ' + name)
        return literal_eval(match[1])

    # Entry at (u, v) gives 4 times the sign bit plus the unit index.
    products = ((0, 1, 2, 3), (1, 4, 3, 6), (2, 7, 4, 1), (3, 2, 5, 4))

    def quaternion(g, h):
        return (4 * (g // 4 + h // 4) + products[g % 4][h % 4]) % 8

    def semidirect(g, h):
        return (g % 4 + (-1) ** (g // 4) * (h % 4)) % 4 + 4 * ((g // 4 + h // 4) % 4)

    def x(g):
        return g % 2

    def quaternion_cochain(g, h, k):
        return x(g) * x(h) * ((k % 4) // 2)

    def twisted_cochain(g, h, k):
        carry = ((h % 4 + k % 4) >= 4) if h // 4 % 2 == 0 else (h % 4 < k % 4)
        return x(g) * carry

    def verify(size, mul, sign, cochain, cycle, subgroups, expected_pairing):
        elements = range(size)
        triples = list(product(elements, repeat=3))
        if any(mul(0, g) != g or mul(g, 0) != g for g in elements) or any(
                not any(mul(g, h) == mul(h, g) == 0 for h in elements) for g in elements):
            raise ValueError('Group identity or inverse')
        if any(mul(mul(g, h), k) != mul(g, mul(h, k)) for g, h, k in triples):
            raise ValueError('Group associativity')
        if any(sign(mul(g, h)) != sign(g) * sign(h) for g, h in product(elements, repeat=2)):
            raise ValueError('Coefficient action')
        for g, h, k, l in product(elements, repeat=4):
            coboundary = (sign(g) * cochain(h, k, l) - cochain(mul(g, h), k, l)
                          + cochain(g, mul(h, k), l) - cochain(g, h, mul(k, l)) + cochain(g, h, k))
            if coboundary % 2:
                raise ValueError('Cocycle identity')
        boundary = Counter()
        for coefficient, g, h, k in cycle:
            boundary[h, k] += coefficient * sign(g)
            boundary[mul(g, h), k] -= coefficient
            boundary[g, mul(h, k)] += coefficient
            boundary[g, h] -= coefficient
        twice_pairing = sum(coefficient * cochain(g, h, k) for coefficient, g, h, k in cycle)
        if any(boundary.values()) or twice_pairing != expected_pairing or twice_pairing % 2 != 1:
            raise ValueError('Nontriviality certificate')
        for group, entries in subgroups:
            if entries and len(entries) != size * size:
                raise ValueError('Quarter-table dimensions')
            lookup = entries or [0] * (size * size)
            if 0 not in group or any(mul(g, h) not in group or mul(g, h) != mul(h, g)
                                     for g, h in product(group, repeat=2)):
                raise ValueError('Abelian subgroup')
            for g, h, k in product(group, repeat=3):
                delta = (sign(g) * lookup[size * h + k] - lookup[size * mul(g, h) + k]
                         + lookup[size * g + mul(h, k)] - lookup[size * g + h])
                if (2 * cochain(g, h, k) - delta) % 4:
                    raise ValueError('Subgroup trivialization')
        groups = [group for group, _ in subgroups]
        if any(mul(g, h) == mul(h, g) and mul(h, k) == mul(k, h) and mul(g, k) == mul(k, g)
               and not any({g, h, k} <= group for group in groups) for g, h, k in triples):
            raise ValueError('Coverage of commuting triples')
        return {'size': size, 'cocycle_equations': size ** 4, 'cycle_terms': len(cycle),
                'cycle_pairing': f'{twice_pairing}/2', 'abelian_subgroup_sizes': list(map(len, groups))}

    quarter_k = [2 * (g // 4) * x(h) for g, h in product(range(8), repeat=2)]
    subgroup_q = [({g for g in range(8) if g % 4 in (0, unit)}, entries)
                  for unit, entries in enumerate(([], [], quarter_k), 1)]
    subgroup_e = [({g for g in range(16) if g % 2 == 0}, []),
                  ({0, 2, 5, 7, 8, 10, 13, 15}, table(twisted, 'e2')),
                  ({g for g in range(16) if g // 4 % 2 == 0}, table(twisted, 'e3'))]
    info = {'source_blob': source,
            'quaternion': verify(8, quaternion, lambda g: 1, quaternion_cochain,
                                 table(untwisted, 'cyc'), subgroup_q, -3),
            'semidirect': verify(16, semidirect, lambda g: (-1) ** x(g), twisted_cochain,
                                 table(twisted, 'cyc'), subgroup_e, 1),
            'scope': 'Exact checks of the bar cycles, cocycles and subgroup trivializations'}
    dump(registry / 'recovery-quaternion.json', info)
    print(info)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest='command', required=True)
    prepare_parser = sub.add_parser('prepare')
    prepare_parser.add_argument('output', type=Path)
    prepare_parser.add_argument('baseline', type=Path)
    prepare_parser.add_argument('previous', nargs='+', type=Path)
    modes = prepare_parser.add_mutually_exclusive_group()
    modes.add_argument('--with-mathlib', action='store_true')
    modes.add_argument('--mathlib-aliases', action='store_true')
    modes.add_argument('--legacy-core', action='store_true')
    run_parser = sub.add_parser('run')
    run_parser.add_argument('output', type=Path)
    run_parser.add_argument('toolchain', type=Path)
    run_parser.add_argument('--mathlib', type=Path)
    run_parser.add_argument('--timeout', type=int, default=400)
    run_parser.add_argument('--file-timeout', type=int)
    collect_parser = sub.add_parser('collect')
    collect_parser.add_argument('output', type=Path)
    collect_parser.add_argument('registry', type=Path)
    collect_parser.add_argument('attempts', nargs='*', type=Path)
    collect_parser.add_argument('--prepared', type=Path)
    resume_parser = sub.add_parser('resume')
    resume_parser.add_argument('output', type=Path)
    resume_parser.add_argument('original', type=Path)
    resume_parser.add_argument('attempts', nargs='*', type=Path)
    resume_parser.add_argument('--limit', type=int)
    context_parser = sub.add_parser('contexts')
    context_parser.add_argument('registry', type=Path)
    context_parser.add_argument('commit')
    context_parser.add_argument('baseline', type=Path)
    context_parser.add_argument('previous', nargs='+', type=Path)
    import_parser = sub.add_parser('mathlib-imports')
    import_parser.add_argument('preparation', type=Path)
    import_parser.add_argument('mathlib', type=Path)
    import_parser.add_argument('registry', type=Path)
    sheet_parser = sub.add_parser('sheet')
    sheet_parser.add_argument('registry', type=Path)
    axis_parser = sub.add_parser('axis-base')
    axis_parser.add_argument('registry', type=Path)
    coverage_parser = sub.add_parser('coverage')
    coverage_parser.add_argument('registry', type=Path)
    quaternion_parser = sub.add_parser('quaternion')
    quaternion_parser.add_argument('registry', type=Path)
    args = parser.parse_args()
    if args.command == 'prepare':
        prepare(args.output, args.baseline, args.previous, args.with_mathlib, args.mathlib_aliases, args.legacy_core)
    elif args.command == 'run':
        run(args.output, args.toolchain, args.mathlib, args.timeout, args.file_timeout)
    elif args.command == 'collect':
        collect(args.output, args.registry, args.attempts, args.prepared)
    elif args.command == 'resume':
        resume(args.output, args.original, args.attempts, args.limit)
    elif args.command == 'contexts':
        context_matches(args.baseline, args.previous, args.commit, args.registry)
    elif args.command == 'mathlib-imports':
        check_mathlib_imports(args.preparation, args.mathlib, args.registry)
    elif args.command == 'sheet':
        check_sheet(args.registry)
    elif args.command == 'axis-base':
        check_axis_base(args.registry)
    elif args.command == 'quaternion':
        check_quaternion_classes(args.registry)
    else:
        recovery_coverage(args.registry)


if __name__ == '__main__':
    main()
