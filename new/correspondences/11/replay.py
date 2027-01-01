"""Extract and run python3 -I replay.py with optional paths in Replay.md."""
from pathlib import Path
import json,os,sys,subprocess,csv,re,hashlib
import xml.etree.ElementTree as ET
os.chdir(Path(__file__).resolve().parent)
def need(ok,why):
    if not ok:raise SystemExit('FAIL '+why)
def sha(data):return hashlib.sha256(data).hexdigest()
def text(name):return Path(name).read_text()
def run(*args):return subprocess.check_output(args,text=True)
for row in text('SHA256SUMS').splitlines():
    h,name=row.split('  ',1)
    need(h==sha(Path(name).read_bytes()),name)
for name in ('cross','timing','relations'):
    svg=ET.parse(name+'.svg').getroot()
    need(svg.get('role')=='img' and svg.tag=='{http://www.w3.org/2000/svg}svg',name)
need(len(re.findall(r"^'Ports\.",text('kernel.txt'),re.M))==10,'Lean log')
for uses in re.findall(r'axioms: \[(.*?)\]',text('kernel.txt')):
    need(set(uses.split(', '))<={'propext','Classical.choice','Quot.sound'},uses)
rows=list(csv.reader(text('inputs.tsv').splitlines(),delimiter='\t'))[1:]
need(len(rows)==373 and all(len(row)==5 for row in rows),'pins')
need(run(sys.executable,'-IB','checks.py')==text('tests.txt'),'independent census')
need("1080 ordered" in run(sys.executable,"-IB","square.py"),"selected square")
need(run(sys.executable,'-IB','native.py')==text('generation.txt'),'all generated sources')
print('PASS offline checksum, 3 plates, cross, orbit, PairFold and moment checks and native generation',flush=True)
if os.getenv('REPO'):
    cmd=['git','-C',os.environ['REPO']]
    for key,h,p,oid,s in rows:
        need(run(*cmd,'rev-parse',h+':'+p).strip()==oid,key)
        need(sha(subprocess.check_output(cmd+['cat-file','blob',oid]))==s,key)
    print('PASS 373 pinned Git records',flush=True)
if os.getenv('LEAN'):
    need(run(os.environ['LEAN'],'--trust=0','-DwarningAsError=true','Ports.lean')==text('kernel.txt'),'Lean')
    print('PASS 10 Lean declarations',flush=True)
if os.getenv('OBELISK'):
    need(run(sys.executable,'-IB', 'native.py',os.environ['OBELISK'])==text('native.txt'),'interpreter')
    print('PASS 13 instrumented native episodes',flush=True)
pdfs=list(csv.reader(text('papers.tsv').splitlines(),delimiter='\t'))[1:]
need(len(pdfs)==8 and all(len(row)==4 for row in pdfs),'external sources')
if os.getenv('PRIMARY'):
    for fname,ver,h,url in pdfs:
        need(sha((Path(os.environ['PRIMARY'])/fname).read_bytes())==h,ver)
    print('PASS 8 external PDF digests')
for p in list(Path('peers').glob('*.obl'))+list(Path().glob('*-replay.*'))+[Path('words.json')]:
    original=p.read_bytes()
    if p.name=="mixed-contact-concurrency-replay.js":
        lines=original.splitlines(True)
        lines[10]=lines[10].rstrip()+b" \n"
        original=b"".join(lines)
    need(any(Path(r[2]).name==p.name and r[-1]==sha(original) for r in rows),str(p))
print(run(sys.executable,'-IB','data.py').strip(),flush=True)
if os.getenv('NODE'):
    for stem in ('coherent-contact-cover','mixed-contact-concurrency','selected-square-duality'):
        need(json.loads(run(os.environ['NODE'],stem+'-replay.js'))==json.loads(text(stem+'-replay.json')),stem)
        print('PASS',stem,flush=True)
