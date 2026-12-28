from order import *
import html, re
src=json.load(open('sources.json'))
load=lambda name: json.loads(F(name+'.json').read_text())
pageset={'e':'Book','r':'R-reading','p':'P-reading','u':'R-path','v':'P-path','f':'Founding','j':'Join','w':'Practice','a':'Scope'}
data={'pages':{k:F(v+'.md').read_text() for k,v in pageset.items() if F(v+'.md').exists()},'picture':load('picture'),'voices':load('voices'),'proof':load('case/replay'),'coverage':load('coverage')}
for k,rows in D.items():
 for i,m in enumerate(rows,1):
  m['book']='R' if i<=162 else k
  m.pop('loc')
data.update(D)
data['runs']=load('case/crosscheck')
lib=F('../Five-01a289a3/Foundations/lib')
# Avoid double loading or executing untrusted historical Markdown. Only the edited chapters use marked.
embed=json.dumps(data,ensure_ascii=False,separators=(',',':')).replace('<',r'\u003c')
assert '<' not in embed
template=F('reader.html').read_text()
F('index.html').write_text(template.replace('%%MARKED%%',(lib/'marked.umd.js').read_text()).replace('%%DATA%%',embed))
F('marked-license.md').write_bytes((lib/'marked-license.md').read_bytes())
