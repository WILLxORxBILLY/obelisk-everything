from proof import *
from agency import *
vals=json.load(open('visible.json'));out=[]
for j,z in enumerate(vals):
 for n,a in enumerate(acts(z['mask'])):
  tails=[(p,([]if a<0 else[a])+back[n])for p,back in z['tails']]
  r=verify({**z,'tails':tails},f"Use{z['i']}M{z['mask']}P{j}A{n}")
  out.append(dict(policy=j,action=a,**r))
Path('use.json').write_text(json.dumps(out,indent=1));print(len(out),sum(x['tests']for x in out))
