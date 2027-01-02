"""Reconcile Lean repairs with the original source pins and error ledger."""
from collections import Counter
import argparse
import gzip
import hashlib
import json
from pathlib import Path
import re
import subprocess
from urllib.parse import unquote

ROOT = Path(__file__).resolve().parents[2]
REG = ROOT/'canonical/registry'
PATH = REG/'repairs'
PREFIX = 'https://github.com/WILLxORxBILLY/obelisk-everything/blob/'
AXIOMS = {'propext', 'Classical.choice', 'Quot.sound'}


def require(test, message):
    if not test:
        raise ValueError(message)


def read(name):
    return json.loads((PATH/(name+'.json')).read_bytes())


def source_pin(url):
    require(url.startswith(PREFIX), url)
    rev, path = unquote(url[len(PREFIX):]).split('/', 1)
    require(re.fullmatch('[a-f0-9]{40}', rev) and '\n' not in path, url)
    return rev + ':' + path


def receipts():
    sources = read('sources')
    with gzip.open(REG/'batch.tsv.gz','rt') as rows:
        errors = {r[0]: r[2] for r in map(lambda l: l.split('\t'), rows) if r[3]=='error'}
    require(len(sources)==270 and sources.keys() <= errors.keys(), 'original population')
    out = {}
    pins = {source_pin(url):oid for oid,url in sources.items()}

    def add(oid, group, status, reports=()):
        require(oid in sources and oid not in out, oid)
        allowed = AXIOMS
        if status == 'native-replay':
            if oid == '9f298fd7555da7019dd6547bf61bdf7a26bd4631':
                require(len(reports)==5, oid)
                allowed = AXIOMS | {'Lean.ofReduceBool'}
            else:
                require(oid in {'bb7e1564069cfed05b4967f0142ca0564e5f1508',
                                'd2a3af0df1bcc4a4a19de85038dfaff2e5259534'} and len(reports)==13, oid)
                allowed = AXIOMS | {'address._native.native_decide.ax_1', 'sums._native.native_decide.ax_1'}
        require(all(set(ax) <= allowed for ax in reports), 'unexpected axiom '+oid)
        out[oid] = dict(cohort=group, status=status, reports=len(reports))

    for oid, row in read('mathlib-ports')['cases'].items():
        require(row['body_sha256']==errors[oid], oid)
        status = row['status']
        passed = status in ('kernel-replayed','definitions-only-replayed')
        if passed:
            require(len(row['declarations'])>0 or status=='definitions-only-replayed', oid)
            require(any(v['status']==status for v in row['attempts']), oid)
        add(oid, 'mathlib-ports', status if passed else 'unresolved',
            [d['axioms'] for d in row.get('declarations',[])])
    for row in read('direct')['proofs']:
        oid = row['blob']
        require(row['body_sha256']==errors[oid], oid)
        if 'replay' not in row:
            add(oid, 'direct', 'unresolved')
            continue
        run = row['standalone']
        require(run['blob']==oid and run['verified'] and
                set(run['verified'])==set(run['axiom_reports']), oid)
        group = 'original' if row['replay']['run_blob']==oid else 'direct-port'
        add(oid, 'direct', group, list(run['axiom_reports'].values()))
    for row in read('contexts'):
        oid = row['source']['blob']
        group = row['status']
        require(group in ('context-replay','replay','proof-repair','import-replay',
                          'unresolved','expected-rejection','native-replay'), group)
        if group == 'expected-rejection':
            require(row['source']['path'].endswith('/bad.lean') and row['line']==2, oid)
        for key in ('source','context','archived_context'):
            if key in row:
                r = row[key]
                if 'commit' in r:
                    pins[r['commit']+':'+r['path']] = r['blob']
        add(oid, 'contexts', group, [item[1] for item in row.get('axiom_reports',[])])
    require(out.keys()==sources.keys(), 'cohort partition')
    for row in read('history')['entries']:
        oid = row['source']
        log = row['log']
        pins[log['commit']+':'+log['path']] = log['blob']
        if 'source_path' in log:
            pins[log['commit']+':'+log['source_path']] = oid
        if row['status']=='archived-all-printed':
            require(row['requested'] and not row['errors'] and not row['unexpected_axioms']
                    and not row['absent_prints'], oid)
            out[oid]['archived_prints'] = True
    return out, pins


def verify(pins):
    command = ['git', 'cat-file', '--batch-check=%(objectname)']
    data = subprocess.check_output(command, cwd=ROOT, text=True,
                                   input=''.join(k+'\n' for k in pins))
    for spec, actual in zip(pins, data.splitlines(), strict=True):
        require(pins[spec]==actual, spec)
    from recheck_mathlib_ports import check_source, patched
    from direct_import_replay import replay_source
    for oid,row in read('mathlib-ports')['cases'].items():
        if row['status'] in ('kernel-replayed','definitions-only-replayed'):
            check_source(oid,row)
    for row in read('direct')['proofs']:
        if 'replay' in row:
            replay_source(ROOT,row)
    for row in read('contexts'):
        oid = row['source']['blob']
        src = subprocess.check_output(['git','cat-file','blob',oid],cwd=ROOT)
        if row['status']=='context-replay':
            parent = row.get('archived_context',row['context'])
            content = subprocess.check_output(['git','cat-file','blob',parent['blob']],cwd=ROOT)
            require(src.strip() in content, oid)
        elif row['status'] in ('proof-repair','import-replay','native-replay'):
            body = src.decode()
            if row['status']=='native-replay' and 'context' in row:
                context = row['context']['blob']
                require(context=='e5f16ad757953bcf694b71e5ae425a990da4f609', oid)
                entire = subprocess.check_output(['git','cat-file','blob',context],cwd=ROOT).decode()
                body = ''.join(entire.splitlines(keepends=True)[460:652])
                fragment = src.decode().strip().removeprefix('namespace Central\n').removesuffix('\nend Third')
                require(fragment in body, oid)
            port = row.get('preamble','') + patched(body,row.get('patch','')) + row.get('suffix','')
            require(hashlib.sha256(port.encode()).hexdigest()==row['source_sha256'], oid)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--verify',action='store_true',help='resolve source pins and reconstruct edited inputs')
    parser.add_argument('--show',help='print a status or a Git blob prefix')
    args = parser.parse_args()
    results, pins = receipts()
    if args.verify:
        verify(pins)
        print('PASS', len(pins), 'source and companion pins, repaired inputs and context checks')
    counts = Counter(v['status'] for v in results.values())
    print('New dispositions across',len(results),'previously unresolved Lean sources')
    for name,n in sorted(counts.items()):
        print(f'{n:3}  {name}')
    print('Still unresolved with a complete archived print list',
          sum(v['status']=='unresolved' and v.get('archived_prints',False) for v in results.values()))
    if args.show:
        sources = read('sources')
        for oid,r in sorted(results.items()):
            if oid.startswith(args.show) or r['status']==args.show:
                print(oid,r,sources[oid])


if __name__=='__main__':
    main()
