"""Extract and run python3 -I replay.py with optional paths in Replay.md."""
from pathlib import Path
import os,sys,subprocess,csv,re,hashlib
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
for name in ('moments','roots','cost'):
    svg=ET.parse(name+'.svg').getroot()
    need(svg.get('role')=='img' and svg.tag=='{http://www.w3.org/2000/svg}svg',name)
need(len(re.findall(r"^'Boundary\.",text('kernel.txt'),re.M))==7,'Lean log')
for uses in re.findall(r'axioms: \[(.*?)\]',text('kernel.txt')):
    need(set(uses.split(', '))<={'propext','Classical.choice','Quot.sound'},uses)
rows=list(csv.reader(text('inputs.tsv').splitlines(),delimiter='\t'))[1:]
need(len(rows)==197 and all(len(row)==5 for row in rows),'pins')
need(run(sys.executable,'-IB','census.py')==text('tests.txt'),'independent census')
need(run(sys.executable,'-IB','native.py')==text('generation.txt'),'all generated sources')
print('PASS offline checksum, 3 plates, moment kernels, reversible monitor, paired charts and native generation',flush=True)
if os.getenv('REPO'):
    cmd=['git','-C',os.environ['REPO']]
    for key,h,p,oid,s in rows:
        need(run(*cmd,'rev-parse',h+':'+p).strip()==oid,key)
        need(sha(subprocess.check_output(cmd+['cat-file','blob',oid]))==s,key)
    print('PASS 197 pinned Git records',flush=True)
if os.getenv('LEAN'):
    need(run(os.environ['LEAN'],'--trust=0','-DwarningAsError=true','Boundary.lean')==text('kernel.txt'),'Lean')
    print('PASS 7 Lean declarations',flush=True)
if os.getenv('OBELISK'):
    need(run(sys.executable,'-IB', 'native.py',os.environ['OBELISK'])==text('native.txt'),'interpreter')
    print('PASS 2 positive moment pairs and 8 native event histories',flush=True)
