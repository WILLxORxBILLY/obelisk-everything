"""Create the offline edition of the supporting essays using Mistune 3 and KaTeX 0.16.22."""
from pathlib import Path
import os,sys,mistune,re,json,html,subprocess
os.chdir(Path(__file__).resolve().parent.parent)
topics=[
 ('Glossary','Vocabulary','notes/Glossary.md'),
 ('History','The original questions','notes/steering.md'),
 ('Algebra','Proofs and constructions','notes/proofs.md'),
 ('Science','Physical and biological models','notes/domains.md'),
 ('Boundary','Quantum records','notes/bridges.md'),
 ('Cases','The 44 finite tests','checks/Cases.md'),
 ('Joins','The six optional joins','notes/cases-review.md'),
 ('Phase','A phase around a loop','notes/Loop.md'),
 ('Memory','One machine for all words','notes/BM.md'),
 ('Coverage','Counting the record','notes/coverage-review.md')]
tex=[]
def maths(m):
 tex.append([m.group(1).strip(),m.group(0).startswith('$$')])
 return 'EQREFZZ'+str(len(tex)-1)+'ZZEND'
def present(pos,item):
 key,title,source=item
 raw=Path(source).read_text()
 if key=='Glossary':raw='# Vocabulary\n\n'+re.sub(r'^([A-Za-z ]+) - ',r'**\1** - ',raw,flags=re.M)
 if key in ('Coverage','Memory'):
  raw=raw.replace(r'\[','$$').replace(r'\]','$$').replace(r'\(','$').replace(r'\)','$')
 raw=re.sub(r'\$\$(.+?)\$\$',maths,raw,flags=re.S)
 raw=re.sub(r'(?<!\\)\$([^$\n]+?)(?<!\\)\$',maths,raw)
 md=mistune.create_markdown(escape=True,plugins=['table','url'])
 b=md(raw)
 b=b.replace('href="/Users/','href="file:///Users/')
 b=re.sub(r'href="(?!(?:https?:|codex:|file:|#|/))([^"]+)"',lambda m:'href="'+os.path.normpath(str(Path(source).parent/m[1]))+'"',b)
 b=b.replace('<table>','<div class="wide"><table>').replace('</table>','</table></div>')
 h=0
 def heading(m):
  nonlocal h
  h+=1
  return '<h2 id="'+key+'-'+str(h)+'">'+m[1]+'</h2>'
 b=re.sub(r'<h2>(.*?)</h2>',heading,b)
 return '<article id="'+key+'"><div class="meta">'+str(pos+1).zfill(2)+' &nbsp;/&nbsp; '+title+' &nbsp; · &nbsp; <a href="'+source+'">Source</a></div>'+b+'<p><a href="#top">Return to contents ↑</a></p></article>'
body=''.join(present(i,a) for i,a in enumerate(topics))
js="""const k=require(process.env.KATEX||'katex'),fs=require('fs');const req=JSON.parse(fs.readFileSync(0,'utf8'));let out=req.map(([t,displayMode],i)=>{try{return k.renderToString(t,{displayMode,output:'mathml',strict:'ignore',throwOnError:true,trust:false})}catch(e){console.error(i,t.slice(0,90),e.message);return null}});console.log(JSON.stringify(out));"""
eqs=json.loads(subprocess.run(['node','-e',js],text=True,input=json.dumps(tex),stdout=subprocess.PIPE,check=True).stdout)
print(len(eqs),'equations',sum(x is None for x in eqs),'unparsed')
def ins(m):
 i=int(m[1]);return ('<span class="wide formula">' if tex[i][1] else '<span class="inline">')+(eqs[i] or html.escape(tex[i][0]))+'</span>'
body=re.sub('EQREFZZ([0-9]+)ZZEND',ins,body)
head="""<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Otherness · The companion</title>
<style>
*{box-sizing:border-box}body{margin:0;background:#faf8f2;color:#112f40;font:19px/1.58 Georgia,serif}header{padding:28px 5vw;border-bottom:1px solid #c8d1cd;display:flex;justify-content:space-between;gap:14px;flex-wrap:wrap}a{color:#006961;text-underline-offset:3px}header,.meta,nav,h2,h3{font-family:system-ui,sans-serif}header,.meta{letter-spacing:.11em;font-size:12px;font-weight:680;text-transform:uppercase}header a{margin-right:14px}.meta{color:#a03d1c}#home{padding:50px 0 24px}#home h1{font-size:clamp(40px,6vw,70px)}h1{font-size:clamp(34px,4vw,48px);line-height:1.09;font-weight:400;letter-spacing:-.035em;margin:16px 0 24px}h2{font-size:24px;line-height:1.2;color:#095e62;margin-top:2.1em}h3{font-size:19px}main{max-width:1100px;margin:auto;padding:0 5vw;overflow-wrap:anywhere}article{max-width:805px;margin:auto;padding:44px 0;border-top:2px solid #113246} .inline{display:inline-block;max-width:100%;overflow-x:auto;vertical-align:middle;line-height:1.18;padding:1pt 0}.wide{display:block;overflow-x:auto;max-width:100%;padding-bottom:6px}math{font-family:math;font-size:1.06em}math[display=block]{margin:.4em auto}.formula{background:#eef4f1;padding:6px;margin:18px auto 20px}code,pre{font: .84em/1.5 ui-monospace,monospace}pre{padding:18px;overflow:auto;color:#18354b;background:#eef4f1}table{font:15px/1.45 system-ui;min-width:min(700px,100%);border-collapse:collapse}td,th{padding:10px 12px;border-bottom:1px solid #bccdc9;text-align:left;vertical-align:top}th{color:#006962}nav{display:grid;grid-template-columns:1fr 1fr;gap:0 30px;margin:30px 0;font-size:16px}nav a{display:flex;gap:12px;border-top:1px solid #cdd4d2;padding:14px 0;text-decoration:none}nav a:hover{text-decoration:underline}nav b{color:#a64122;font-weight:500}blockquote{border-left:3px solid #628e90;padding-left:18px;margin:1em 0}
@media(max-width:640px){header{padding:18px 5vw;font-size:11px}body{font-size:17px}nav{grid-template-columns:100%}#home{padding-top:24px}h2{font-size:20px}#home h1{font-size:40px}}
@media print{nav,header{display:none}article{break-before:page}body{font-size:11pt}a{color:inherit;text-decoration:none}h1,h2,h3{break-after:avoid}pre{white-space:pre-wrap}table{font-size:9pt}}
</style>
<header id="top"><span>Obelisk &nbsp; / &nbsp; VI &nbsp; · &nbsp; 12 Dec 2026</span><div><a href="output/pdf/Otherness.pdf">Theory</a><a href="Atlas.html">Atlas</a><a href="Sourcebook.html">Sourcebook</a></div></header>
<main><div id="home"><div class="meta">The research companion</div><h1>The Obeliskal Theory<br>of Otherness</h1>
<p>Read the original questions alongside the proofs they prompted. Each essay gives the conditions under which its conclusions hold. Links to session records and working files use the original local workspace.</p><nav>"""
nav=''.join('<a href="#'+k+'"><b>'+str(i+1).zfill(2)+'</b>'+title+'</a>' for i,(k,title,s) in enumerate(topics))
Path('Companion.html').write_text(head+nav+'</nav></div>'+body+'</main></html>')
