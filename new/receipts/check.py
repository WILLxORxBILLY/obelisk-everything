"""Offline receipt check. Run from a checkout of the research branch."""
from pathlib import Path
import hashlib
import json
import subprocess
import zipfile

root = Path(__file__).resolve().parents[2]
receipts = root / 'new/receipts'
meta = json.loads((receipts/'STUDIES.json').read_text())

def digest(data):
    return hashlib.sha256(data).hexdigest()

def require(ok, detail):
    if not ok:
        raise ValueError(detail)

def git(*args):
    return subprocess.check_output(['git', *args], cwd=root, text=True).strip()

for record in (receipts/'SHA256SUMS').read_text().splitlines():
    expected, path = record.split('  ', 1)
    require(digest((root/path).read_bytes()) == expected, path)

shallow = git('rev-parse', '--is-shallow-repository') == 'true'
if not shallow:
    git('merge-base','--is-ancestor',meta['base_commit'],'HEAD')
for name, rec in meta['studies'].items():
    study = root/rec['path']
    require(git('rev-parse','HEAD:'+rec['path']) == rec['git_tree'], name)
    if not shallow:
        git('merge-base','--is-ancestor',rec['research_commit'],'HEAD')
        require(git('rev-parse',rec['research_commit']+':'+rec['path']) == rec['git_tree'], name)
    package = root/rec['package']
    require(digest(package.read_bytes()) == rec['package_sha256'], package)
    first = name == 'first-principles'
    with zipfile.ZipFile(package) as z:
        require(z.testzip() is None, name)
        for key in z.namelist():
            path = key if first else key.removeprefix(name+'/')
            if path.startswith(('inputs/','sources/')) or path == 'MANIFEST.sha256':
                continue
            require(z.read(key) == (study/path).read_bytes(), key)
        for row in (root/rec['inputs']).read_text().splitlines():
            if first:
                module, source, expected = row.split()
                key = 'sources/'+module.replace('.','/')+'.lean'
            else:
                expected, source = row.split('  ', 1)
                key = name+'/inputs/'+source
            require(digest(z.read(key)) == expected, key)
    if not first:
        reports = json.loads((study/'evidence/results.json').read_text())
        for mod,entry in reports.items():
            if 'raw_certificate_sha256' in entry:
                raw = receipts/name/(mod+'.raw.lean')
                checked = study/'evidence'/(mod+'.lean')
                require(digest(raw.read_bytes()) == entry['raw_certificate_sha256'], raw)
                require(digest(checked.read_bytes()) == entry['checked_certificate_sha256'], checked)
    for program in sorted(study.glob('*.obl')):
        folder = study if first else study/'evidence'
        obj = json.loads((folder/(program.stem+'.json')).read_text())['payload']
        require(digest(program.read_bytes()) == obj['input']['source_sha256'], program)
        require(obj['result']['all_satisfied'], program)
    print(name, rec['git_tree'], 'OK')
if shallow:
    print('Shallow checkout. Commit ancestry checks omitted.')
