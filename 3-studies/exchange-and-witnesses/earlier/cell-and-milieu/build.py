"""Build an offline reader in the same directory as this file."""
from pathlib import Path
import re
from markdown import markdown
from latex2mathml.converter import convert

root = Path(__file__).resolve().parent
read = lambda f: (root / f).read_text(encoding='utf-8')
def math_display(m):
    return '<div class="math">' + convert(m[1], display='block') + '</div>'
body = markdown(re.sub(r'\$\$(.*?)\$\$',math_display,read('CELL.md')), extensions=['tables','sane_lists'])
body = body.replace('<a href="https:', '<a target="_blank" rel="noopener noreferrer" href="https:')
ids = iter(('body','voltage','timing','sign','spin','bit','capacity','traces','test','first'))
body = re.sub(r'<h2>', lambda m:'<h2 id="'+next(ids)+'">', body)
assert next(ids,None) is None
body = body.replace('<h1>', '<header><div class="eyebrow">OBELISK &nbsp; / &nbsp; THE LIGHT INQUIRY &nbsp; + &nbsp; 01</div><h1>')
body = body.replace('<h2 id="body">','</header><h2 id="body">')
for name, fragment in zip(('PHASE','SPIN','FORK','SLOTS'),read('figures.html').split('<!--NEXT-->')):
    assert '<!--'+name+'-->' in body
    body = re.sub('<!--'+name+'-->.*?<!--END'+name+'-->',lambda m:fragment,body,flags=re.S)
out = read('frame.html').replace('<!--ARTICLE-->',body).replace('/*BEHAVIOR*/',read('turn.js'))
assert len(set(re.findall(r' id="(.+?)"',out))) == len(re.findall(r' id="(.+?)"',out))
for anchor in re.findall('href="#(.+?)"',out):
    assert 'id="'+anchor+'"' in out
(root/'The-turn.html').write_text(out,encoding='utf-8')
print(len(out),'characters,',out.count('href="https:'),'external citations,',out.count('<math '),'formulas')
