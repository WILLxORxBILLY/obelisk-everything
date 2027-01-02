"""Read back direct-import archived Lean receipt pins and matched requests."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess

AXIOMS = {'Classical.choice', 'propext', 'Quot.sound'}
AXIOM_LINE = re.compile(r"^'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)$", re.M)
AXIOM_REQUEST = re.compile(r'^#print axioms (\S+)',re.M)

def read_git(root, *args):
    return subprocess.check_output(['git','-C',str(root),*args])

def read_blob(root, commit, path, blob):
    rev = f'{commit}:{path}'
    assert read_git(root,'rev-parse',rev).decode().strip()==blob, rev
    data = read_git(root,'cat-file','blob',blob)
    assert hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()==blob
    return data

def verify_index(root, receipt):
    source=read_blob(root,receipt['commit'],receipt['path'],receipt['source'])
    assert hashlib.sha256(source).hexdigest()==receipt['source_sha256']
    idx,man = [json.loads(read_blob(root,receipt['commit'],receipt[k]['path'],receipt[k]['blob']))
               for k in ('index','manifest')]
    assert receipt['reports']==idx['sealed_core_print_axioms']
    expected=[(r['line'],r['target']) for r in receipt['reports']]
    requested=[(i, m[1]) for i,line in enumerate(source.decode().splitlines(),1)
               if (m:=re.fullmatch(r'#print axioms (\S+)',line))]
    assert expected==requested
    matching=[entry['sha256'] for entry in man['files']
              if any(str(value).endswith('ResolvabilityVsCapacity.lean') for value in entry.values())]
    assert set(matching)=={receipt['source_sha256']}
    assert all(set(r['verified_axioms']) <= AXIOMS and not r['custom_or_sorry'] for r in receipt['reports'])
    return len(expected)

def verify_log(root, receipt):
    log = receipt['log']
    src_path = log.get('source_path', log['path'].rsplit('.',1)[0]+'.lean')
    source = read_blob(root,log['commit'],src_path,receipt['source'])
    actual = read_blob(root,log['commit'],log['path'],log['blob']).decode(errors='replace')
    requested = set(AXIOM_REQUEST.findall(source.decode()))
    ax = {n:sorted(re.split(r',\s*',a) if a else []) for n,a in AXIOM_LINE.findall(actual)}
    assert requested==set(receipt['requested']) and ax==receipt['reported']
    for key,name in receipt['name_map'].items():
        assert key in requested and name in ax and (name==key or name.endswith('.'+key))
    if receipt['status']=='archived-all-printed':
        assert requested==set(receipt['name_map'])
        assert all(set(a)<=AXIOMS for a in ax.values())
        assert not re.search(r'error:|PANIC|does not exist|declaration uses .sorry.',actual)
        return len(ax)
    return 0

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('history',type=Path)
    parser.add_argument('sealed_index',type=Path)
    parser.add_argument('--repo',type=Path,default=Path('.'))
    args=parser.parse_args()
    history=json.loads(args.history.read_bytes())
    sealed=json.loads(args.sealed_index.read_bytes())
    covered={sealed['source']}
    total=verify_index(args.repo,sealed)
    for receipt in history['entries']:
        count=verify_log(args.repo,receipt)
        if count:
            covered.add(receipt['source'])
            total+=count
    print(f'PASS {len(covered)} distinct source pins, {len(history["entries"])} archived log pins and '
          f'{total} printed report occurrences')

if __name__=='__main__':
    main()
