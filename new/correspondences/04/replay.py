"""Python 3.10+, standard library. Optional paths documented in Replay.md."""
import csv,hashlib,sys,os,subprocess,tarfile,re,json
from pathlib import Path
import xml.etree.ElementTree as ET
os.chdir(Path(__file__).resolve().parent)
def sha(b):return hashlib.sha256(b).hexdigest()
def read(name):return Path(name).read_text(encoding='utf8')
def rows(name):return list(csv.reader(read(name).splitlines(),delimiter='\t'))[1:]
def need(ok,msg):
    if not ok:raise SystemExit('FAILED '+msg)
def run(*cmd):return subprocess.check_output(cmd,text=True,encoding='utf8')
for line in read('SHA256SUMS').splitlines():
    s,name=line.split('  ',1)
    need(sha(Path(name).read_bytes())==s,name)
for name in ['trace','graph','decode']:
    r=ET.parse(name+'.svg').getroot()
    need(r.get('role')=='img' and r.tag=='{http://www.w3.org/2000/svg}svg',name)
need(len(rows('inputs.tsv'))==95 and len(rows('can.tsv'))==12 and len(rows('papers.tsv'))==2,'source inventory')
need(len(re.findall(r"^'Fidelity\.",read('kernel.txt'),re.M))==6,'Lean receipt')
for deps in re.findall(r'axioms: \[(.*?)\]',read('kernel.txt')):
    need(set(deps.split(', '))<={'Classical.choice','propext','Lean.trustCompiler','Lean.ofReduceBool','Quot.sound'},deps)
need(run(sys.executable,'-IB','checks.py')==read('tests.txt'),'exact transcript')
need(run(sys.executable,'-IB','native.py')==read('native.txt').splitlines(True)[0],'native source')
cpu=json.loads(read('cpu.txt').splitlines()[1])
need([r[1] for r in cpu]==[4,8,64,64] and [r[-1] for r in cpu]==[False,False,True,True],'CPU receipt')
print('PASS offline integrity, 3 plates, native generation, exact census and decoder certificate',flush=True)
if os.getenv('REPO'):
    cmd=['git','-C',os.environ['REPO']]
    for key,h,p,oid,s in rows('inputs.tsv'):
        need(run(*cmd,'rev-parse',h+':'+p).strip()==oid,key)
        need(sha(subprocess.check_output(cmd+['cat-file','blob',oid]))==s,key)
    print('PASS 95 pinned Git inputs')
if os.getenv('PAPERDIR'):
    p=Path(os.environ['PAPERDIR'])
    for ident,author,title,date,n,pdf,src,tex,texhash,url in rows('papers.tsv'):
        key=ident if (p/(ident+'.pdf')).exists() else ident.split('v')[0]
        for ext,h in [('.pdf',pdf),('.src',src)]:need(sha((p/(key+ext)).read_bytes())==h,ident+ext)
        with tarfile.open(p/(key+'.src')) as z:need(sha(z.extractfile(tex).read())==texhash,tex)
    print('PASS 2 PDFs, 2 sources and both TeX files')
if os.getenv('LEAN'):
    need(run(os.environ['LEAN'],'--trust=0','-DwarningAsError=true','Fidelity.lean')==read('kernel.txt'),'lean')
    print('PASS Lean 6 declarations')
if os.getenv('OBELISK'):
    need(run(sys.executable,'-IB','native.py',os.environ['OBELISK'])==read('native.txt'),'native')
    print('PASS native 9 judgments and reversal')
if os.getenv('CAN'):
    p=Path(os.environ['CAN'])
    need(run('git','-C',str(p),'rev-parse','HEAD').strip()=='47bda79f15f93918c8c78da85c84345e72107560','CAN commit')
    need(run(sys.executable,'-B','experiment.py',str(p))==read('cpu.txt'),'cpu')
    print('PASS upstream CAN, 80 updates on both modules, exact weights and inversion')
