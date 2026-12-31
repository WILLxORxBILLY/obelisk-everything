"""Offline integrity and exact replay. An optional directory checks original arXiv files."""
from pathlib import Path
import csv, hashlib, re, subprocess, sys
import xml.etree.ElementTree as ET

here=Path(__file__).resolve().parent

def need(test, why):
    if not test:
        raise SystemExit(why)

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def rows(name):
    with (here/name).open(encoding="utf8") as f:
        return list(csv.reader(f,delimiter='\t'))[1:]

for line in (here/'SHA256SUMS').read_text().splitlines():
    sha,name=line.split('  ',1)
    need(digest(here/name)==sha,'Digest mismatch for '+name)
for s in ('surface','matching','boundary'):
    root=ET.parse(here/(s+'.svg')).getroot()
    need(root.tag=='{http://www.w3.org/2000/svg}svg' and root.get('role')=='img',s)
papers=rows('papers.tsv')
pages=rows('pages.tsv')
graph=rows('dependencies.tsv')
need(len(papers)==13 and len(pages)==575 and len(rows('blocks.tsv'))==1220,'source inventory')
for rec in papers:
    ident=rec[0]
    need([int(x[1]) for x in pages if x[0]==ident]==list(range(1,int(rec[1])+1)),ident)
    need(any(ident in edge[:2] for edge in graph),ident+' not in graph')
    if len(sys.argv)>1:
        for j,suffix in enumerate(['.pdf','.src'],5):
            need(digest(Path(sys.argv[1])/(ident+suffix))==rec[j],ident+suffix)
log=(here/'lean.txt').read_text()
modules=re.findall(r'^COMPILED (\w+) [a-f0-9]{64} [a-f0-9]{64}$',log,re.M)
need(len(set(modules))==len(modules)==176,'module count')
for item in ['UNIFIED_BUILD_OK 176','AuditChow passed','AuditPoids passed','GridToPermanent passed']:
    need(item in log,item)
axioms=re.findall(r"'([^']+)' depends on axioms: \[([^\]]+)\]",log)
for name,items in axioms:
    need(set(items.split(', '))<={'propext','Quot.sound','Classical.choice'},name)
for term in ['Split24.finite_spec','AllSupports.classification','Products20.disjoint_products','finiteViaGrid']:
    need(any(name.endswith(term) for name,_ in axioms),term)
print('PASS source inventory, graph, plates and archived Lean transcript (%d axiom reports)'%len(axioms))
out=subprocess.check_output([sys.executable,'-I',str(here/'checks.py')],text=True,encoding='utf8')
need(out==(here/'expected.txt').read_text(),'Replay output mismatch')
print(out,end='')
print('PASS offline independent checks')
