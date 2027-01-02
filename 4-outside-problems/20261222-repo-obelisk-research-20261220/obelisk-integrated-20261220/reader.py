from common import *
def encode(x):return json.dumps(x,ensure_ascii=False,separators=(',',':')).replace('<','\\u003c')
essays=[]
for t in Path('essay.txt').read_text().splitlines():
 if '|' in t:
  j,h,b=t.split('|');essays.append((h,[b]))
 else:essays[-1][1].append(t)
data=read('register.csv');sel=read('Selections.csv')
order={(x['collection'],x['id']):i for i,x in enumerate(sel)}
data.sort(key=lambda x:order.get((x['collection'],x['id']),10000))
files={x['source']:[x['unit'],x['sha256']] for x in read('sources.csv')}
Path('index.html').write_text(Path('template.html').read_text().replace('__FILES__',encode(files)).replace('__ESSAY__',encode(essays)).replace('__DATA__',encode([list(x.values()) for x in data])))
def uri(p,n):return (Path(p).as_uri() if p.startswith('/') else p)+('#L'+str(n) if int(n)>1 else '')
intro=['# Obelisk · The integrated report','[Phone edition](pdf/Obelisk.pdf) · [Search](index.html) · [Evidence](Evidence.md) · [Publication scores](pdf/Assessment.pdf)','']
for h,ps in essays:intro+=['## '+h,'',*sum(([p,'']for p in ps),[])]
for fn,title,src in [('Results','Reading register',sel),('Candidates','Earlier novelty flags',read('Candidates.csv')),('Library','Expanded library',read('Library.csv'))]:
 out=(intro.copy() if fn=='Results' else [])+['# '+title,'']
 for x in src:
  out+=['## '+x['id']+' · '+x['title'],'','**'+x['evidence']+'**  ·  '+x['collection'],'',x['statement'],'',x['scope'],'',x['decision'],'','[View source · '+x['line']+']('+uri(x['source'],x['line'])+')'+(' · [Companion]('+uri(x['companion'],1)+')' if x['companion'] else ''),'']
 Path(fn+'.md').write_text('\n'.join(out))
