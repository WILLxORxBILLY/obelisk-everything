from pathlib import Path
import json,csv,re,subprocess,os,sys
os.chdir(Path(__file__).resolve().parent)
old='b52ee00427ee9f7ac1e694f1b616ac3aac4450c8'
new='bccd86d3b7fe6d399ba24b95b8c645ccd1f27be7'
repo=Path(os.environ.get('V6',Path.home()/'Developer/obelisk-v6'))
def content(c):
 text=subprocess.check_output(['git','-C',str(repo),'show',c+':WALL.md'],text=True)
 results={}
 for m in re.finditer(r'(?m)^- \x60([^\x60\n]+)\x60 (.*)\n\n  \x60{3}lean\n([\s\S]*?)\n  \x60{3}',text):
  results[m[1]]= (m[2],' '.join(m[3].split()))
 return results
a=content(old);b=content(new)
print(len(a),len(b),'registered statements')
assert len(a)==10990 and len(b)==11004
assert set(a.items())<=set(b.items())
extra={n:b[n] for n in b if n not in a}
with open('delta.tsv','w') as f:
 t=csv.writer(f,delimiter='\t')
 t.writerow(['name','evidence','statement','path','line','commit'])
 for n,(ev,stmt) in extra.items():
  m,k=n.rsplit('.',1)
  path=m.replace('.','/')+'.lean'
  loc,=[i for i,v in enumerate(Path(path).read_text().splitlines(),1) if re.search('^theorem '+re.escape(k)+'\\b',v)]
  t.writerow([n,ev,stmt,path,loc,new])
print('Every previous statement and axiom label is unchanged. 14 additions.')
if len(sys.argv)>1:
 matched=re.findall(r"'([^' ]+)' depends on axioms: \[([^\]]+)\]",Path(sys.argv[1]).read_text())
 assert len(matched)==len(extra)
 reports={k:", ".join(x.strip() for x in dep.split(",")) for k,dep in matched}
 assert set(reports)==set(extra)
 for k,(ev,_) in extra.items():
  assert ev=='(axioms: '+reports[k]+')',(k,ev,reports[k])
  assert set(reports[k].split(', '))<=set(['propext','Classical.choice','Quot.sound'])
 print('14 matching additional reports. All dependencies standard.')
