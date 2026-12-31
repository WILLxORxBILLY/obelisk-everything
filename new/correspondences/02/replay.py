"""Python 3.10+, offline. LEAN and OBELISK optionally name external executables."""
from pathlib import Path
import hashlib, json, os, re, subprocess, sys
import xml.etree.ElementTree as ET
here=Path(__file__).resolve().parent
def read(name):return (here/name).read_text(encoding='utf8')
def run(*args):
    return subprocess.check_output(args,cwd=here,text=True,encoding='utf8')
def need(v,why):
    if not v:raise SystemExit(why)
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
for line in read('SHA256SUMS').splitlines():
    sha,name=line.split('  ',1)
    need(digest(here/name)==sha,name)
for plate in ['glue','surface','sites','spin','joint']:
    root=ET.parse(here/(plate+'.svg')).getroot()
    need(root.tag=='{http://www.w3.org/2000/svg}svg' and root.get('role')=='img',plate)
need(digest(here/'Third.obl') in read('native.txt'),'native receipt')
need(read('kernel.txt').count("'Obelisk02.")==11,'Lean receipt')
for group in re.findall(r'axioms: \[([^\]]*)\]',read('kernel.txt')):
    need(set(group.split(', '))<={'propext','Classical.choice','Quot.sound'},group)
if os.getenv('REPO'):
    for line in read('inputs.tsv').splitlines()[1:]:
        key,commit,path,oid,sha=line.split('\t')
        src=commit+':'+path
        cmd=['git','-C',os.environ['REPO']]
        need(run(*cmd,'rev-parse',src).strip()==oid,key)
        need(hashlib.sha256(subprocess.check_output(cmd+['show',src])).hexdigest()==sha,key)
    print('PASS original Git inputs')
if os.getenv('PAPERS'):
    for line in read('papers.tsv').splitlines()[1:]:
        row=line.split('\t')
        for ext,sha in zip(['.pdf','.src'],row[5:7]):
            need(digest(Path(os.environ['PAPERS'])/(row[0]+ext))==sha,row[0]+ext)
    print('PASS original PDF and source hashes')
if os.getenv('PRIOR'):
    for line in read('prior.tsv').splitlines()[1:]:
        name,sha=line.split('\t')
        need(digest(Path(os.environ['PRIOR'])/name)==sha,name)
    print('PASS prior PDFs')
if os.getenv('LEAN'):
    need(run(os.environ['LEAN'],'--trust=0','-DwarningAsError=true','Coherence.lean')==read('kernel.txt'),'Lean replay')
    print('PASS Lean')
if os.getenv('OBELISK'):
    need(run(sys.executable,'-IB','native.py',os.environ['OBELISK'])==read('native.txt'),'Obelisk replay')
    print('PASS native')
log=''
for script in ['tests','reuse','moravec','native','joint']:
    if script=='moravec':
        out=run(sys.executable,'-IB',script+'.py','--data')
        out,data=out.rstrip().rsplit('\n',1)
        need(json.loads(data)==json.JSONDecoder().raw_decode(read('atlas.html').split('const hist=')[1])[0],'handle data')
        out+='\n'
    else:out=run(sys.executable,'-IB',script+'.py')
    log+=out
    print('PASS',script,flush=True)
need(log==read('tests.txt'),'Test transcript mismatch')
print('PASS integrity, five plates and exact transcript')
