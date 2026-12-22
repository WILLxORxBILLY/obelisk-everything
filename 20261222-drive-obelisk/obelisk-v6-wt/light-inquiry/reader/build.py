"""Run inside light-inquiry. Uses Python-Markdown and latex2mathml."""
import html, json, re, os
from pathlib import Path
import markdown
from latex2mathml.converter import convert
from html.parser import HTMLParser
paths=[Path(f) for f in ('INQUIRY.md','COLOR.md')]+sorted(Path('synthesis').glob('*.md'))+[Path('AUDIT.md'),Path('EVIDENCE.md')]+sorted(Path('bridges').glob('*.md'))+sorted(Path('histories').glob('*.md'))
anchors={p.resolve():p.with_suffix('').as_posix().replace('/','-').lower() for p in paths}
titles={p:p.read_text().splitlines()[0][2:].strip() for p in paths}
esc=html.escape
sections=[]
links=set()
all_links=[]
nav=[]
def format_section(p):
    body=p.read_text()
    store={}
    def tex(m):
        raw=m.group(0)
        block=raw.startswith(('$$',r'\['))
        expr=raw[2:-2].strip() if block or raw.startswith(r'\(') else raw[1:-1].strip()
        expr=expr.replace(r'\tag{1}','').replace(r'\operatorname{Tr}',r'\mathrm{Tr}')
        expr=re.sub(r'\\(mathbb|mathcal|mathsf|mathrm|mathbf)\s+([a-zA-Z])',r'\\\1{\2}',expr)
        expr=re.sub(r'\\(tfrac|frac)\s?(\d)(\d)',r'\\frac{\2}{\3}',expr)
        expr=expr.replace(r'\middle\Vert',r'\Vert')
        key='EQNPLACEHOLDER'+str(len(store))+'END'
        try:
            store[key]='<span class="'+('eq' if block else 'in')+'" title="'+esc(expr)+'">'+convert(expr,display='block' if block else 'inline')+'</span>'
        except Exception as err:
            print('Math conversion error',p,expr,err);raise
        return key
    body=re.sub(r'\$\$[\s\S]*?\$\$|\\\[[\s\S]*?\\\]|\\\([^\n]*?\\\)|\$[^$\n]+?\$',tex,body)
    body=markdown.markdown(body,extensions=['tables','fenced_code','sane_lists'])
    for k,v in store.items():body=body.replace(k,v)
    body=body.replace('<table>','<div class="wide"><table>').replace('</table>','</table></div>')
    def rewrite(m):
        href=html.unescape(m[1])
        if href.startswith(('https:','http:')):
            links.add(href)
            all_links.append((p.as_posix(),href))
            return 'target="_blank" rel="noopener noreferrer" href="'+esc(href)+'"'
        dest,_,frag=href.partition('#')
        orig=(p.parent/dest).resolve()
        if not orig.exists(): print('Unavailable local path:',p,href)
        if orig in anchors:return 'href="#'+anchors[orig]+'"'
        if dest.startswith('/'):return 'href="file://'+esc(href)+'"'
        return 'href="'+esc(os.path.relpath(orig))+(('#'+frag) if frag else '')+'"'
    return re.sub(r'href="(.*?)"',rewrite,body)
for i,p in enumerate(paths):
    if i in [0,2,5,7,19]:
        group={0:'The inquiry',2:'Three proofs',5:'Verification',7:'I · Philosophical origins',19:'II · Historical investigations'}[i]
        nav.append('<h3>'+group+'</h3>')
    tag=anchors[p.resolve()]
    n= str(i-6 if 7<=i<19 else i-18 if i>=19 else i-1).zfill(2) if i in range(2,5) or i>=7 else ''
    label=esc(titles[p])
    nav.append(f'<a href="#{tag}"><small>{n}</small>{label}</a>')
    body=format_section(p)
    if i in [0,1,2,4]:
        piece=Path('reader/demos.html').read_text().split('<!--BREAK-->')[{0:0,1:1,2:2,4:3}[i]]
        if i==0:body=body.replace('<h2>Where the intuition',piece+'<h2>Where the intuition')
        elif i==1:body=body.replace('<h2>Proof and replay',piece+'<h2>Proof and replay')
        elif i==2:body=body.replace('<h2>What remains',piece+'<h2>What remains')
        else:body=body.replace('<h2>What extra evidence',piece+'<h2>What extra evidence')
    nxt=paths[(i+1)%len(paths)]
    sections.append(f'<article id="{tag}"><div class="kicker">{group} &ensp; {n}</div>{body}<div class="next"><a href="#{anchors[nxt.resolve()]}">Next &nbsp; → &nbsp; {esc(titles[nxt])}</a></div></article>')
data=Path('checks/spectra.json').read_text()
template=Path('reader/page.html').read_text().replace('CONTENTS',''.join(nav)).replace('CHAPTERS','\n'.join(sections)).replace('SPECTRA_JSON',data)
Path('Light.html').write_text(template)
print('chapters, link instances, unique URL strings, math',len(sections),len(all_links),len(links),template.count('<math '))
import csv
with open('evidence/links.csv','w') as f:
    w=csv.writer(f);w.writerow(['chapter','link']); w.writerows(all_links)
