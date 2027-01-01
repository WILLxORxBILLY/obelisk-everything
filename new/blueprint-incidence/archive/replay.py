"""Verify historical source bytes and compile the actually resolved Lean island."""
import argparse,hashlib,json,os,re,subprocess as sp,tempfile
from pathlib import Path
here=Path(__file__).resolve().parent
pins=json.loads((here/'manifest.json').read_text())
src=here/'sources'
def audit(git=False):
    for row in pins['records']:
        b=(here/row['file']).read_bytes()
        assert len(b)==row['bytes']
        assert hashlib.sha256(b).hexdigest()==row['sha256']
        assert hashlib.sha1(b'blob %d\0'%len(b)+b).hexdigest()==row['blob']
        if git:
            assert sp.check_output(['git','show',pins['pin']+':'+row['source']],cwd=here)==b
    assert {r['file'] for r in pins['records'] if r['file'].startswith('sources/')}=={f.relative_to(here).as_posix() for f in src.rglob('*.lean')}
    print('Verified original source and receipt hashes',len(pins['records']),pins['pin'])
def norm(s):
    return re.sub(r'\s+',' ',s.strip())
def dependencies():
    graph={}
    for f in src.rglob('*.lean'):
        m='.'.join(f.relative_to(src).with_suffix('').parts)
        graph[m]=re.findall(r'^(?:public )?import +([A-Za-z0-9._]+)',f.read_text(),re.M)
    seen=[];missing=set();external=set()
    def visit(m):
        if m in seen:return
        if m not in graph:
            if m.split('.')[0] in ['Init','Std','Lean','Mathlib','Batteries']:external.add(m)
            else:missing.add(m)
            return
        for d in graph[m]:visit(d)
        seen.append(m)
    visit('StandardComplexity')
    assert set(seen)==set(graph)
    print('Original Lean sources',len(seen),'missing Obelisk imports',sorted(missing))
    print('External module roots and direct leaves',sorted(external))
    return graph,seen,missing,external
def receipt(m,log):
    s=(src/(m+'.lean')).read_text()
    r=re.findall(r'^#print axioms ([\w.]+)',s,re.M)
    names=re.findall(r"^'([^']+)' (?:depends on axioms|does not depend on any axioms)",log,re.M)
    assert len(r)==len(names)>0 and all(a==b or b.endswith('.'+a) for a,b in zip(r,names)),(r,names)
    assert 'sorryAx' not in log
    return len(r)
def build(t,graph,seen):
    env=dict(os.environ,LEAN_PATH=str(t))
    lean=os.environ.get('LEAN','lean')
    version=sp.check_output([lean,'--version'],env=env,text=True).strip()
    assert 'version 4.36.0,' in version
    print(version)
    resolved={'Std','Init','Lean'}
    for m in seen:
        if not set(graph[m])<=resolved:continue
        f=Path(*m.split('.')).with_suffix('.lean')
        o=t/f.with_suffix('.olean')
        o.parent.mkdir(parents=True,exist_ok=True)
        run=sp.run([lean,'-j2','-s','160000','-o',o,f],cwd=src,env=env,stdout=sp.PIPE,stderr=sp.STDOUT,text=True)
        if run.returncode:raise RuntimeError(m+'\n'+run.stdout)
        print('Fresh',m)
        resolved.add(m)
        if m=='ForceDictionary':
            log=(here/(m+'.log')).read_text()
            n=receipt(m,log)
            assert norm(run.stdout)==norm(log),(run.stdout,log)
            print('Fresh receipt equals archive after whitespace normalization',n)
    print('Fresh Lean modules',len(resolved)-3)
    assert {'ForceDictionary','Obelisk.Readings.OneOther'}<=resolved
    for m in ['ObeliskV6.Analysis.Record.PanelCost','StandardComplexity']:
        f=Path(*m.split('.')).with_suffix('.lean')
        run=sp.run([lean,'-j2',f],cwd=src,env=env,stdout=sp.PIPE,stderr=sp.STDOUT,text=True)
        assert run.returncode!=0 and 'error' in run.stdout
        print('Blocked',m,run.stdout.splitlines()[0].replace(str(t),'$BUILD'))
    print('Archived only, source directives aligned',receipt('StandardComplexity',(here/'StandardComplexity.log').read_text()))
def main():
    if not __debug__:raise RuntimeError('Enable Python assertions')
    a=argparse.ArgumentParser()
    a.add_argument('--git',action='store_true')
    a.add_argument('--audit-only',action='store_true')
    o=a.parse_args()
    audit(o.git)
    graph,seen,missing,external=dependencies()
    assert missing=={'ObeliskV6.Analysis.Record.PanelEntropy'}
    if not o.audit_only:
        with tempfile.TemporaryDirectory() as work:build(Path(work),graph,seen)
if __name__=='__main__':main()
