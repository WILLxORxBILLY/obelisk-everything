"""Rebuild the offline chapter from the local proofs and scope correction."""
from pathlib import Path
import re
import markdown
from latex2mathml.converter import convert
root=Path(__file__).resolve().parent
def read(name):
    return (root/name).read_text(encoding='utf8')
def render(source):
    formula=[]
    def store(m):
        formula.append('<div class="math">'+convert(m[1],display='block')+'</div>')
        return 'EQNREPLACE'+str(len(formula))+'HERE'
    d=markdown.markdown(re.sub(r'\$\$(.*?)\$\$',store,source),extensions=['tables','sane_lists'])
    for i,eq in enumerate(formula,1):
        d=d.replace('<p>EQNREPLACE'+str(i)+'HERE</p>',eq)
    d=d.replace('<table>','<div class="table"><table>').replace('</table>','</table></div>')
    return d.replace('<a href="https:', '<a target="_blank" rel="noopener noreferrer" href="https:')
main=render(read('OTHERNESS.md'))
sections=iter(['relation','rules','square','freedom','nine','graph','phenomenon'])
main=re.sub('<h2>', lambda m:'<h2 id="'+next(sections)+'">',main)
assert next(sections,None) is None
main=main.replace('<!--GRID-->',read('grid.html')).replace('href="CORRECTIONS.md"','href="#audit"')
main+=render(read('CORRECTIONS.md')).replace('<h2>','<h3>').replace('</h2>','</h3>').replace('<h1>','<h2 id="audit">').replace('</h1>','</h2>')
out=read('frame.html').replace('<!--ARTICLE-->',main).replace('/*GRIDCODE*/',read('grid.js'))
assert out.count('<math ')==4 and 'EQNREPLACE' not in out and 'id="album"' in out
(root/'Otherness.html').write_text(out,encoding='utf8')
print(len(out), 'characters')
