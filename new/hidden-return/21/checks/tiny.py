import sys
sys.path.insert(0,'.')
from native import *
p,a,c,_,r,t=[spelling(v) for v in roles]
code=['model Anchor { case 4 }']+[n+' = word("'+s+'")' for n,s in zip(('gP','gA','gB','gR','gT'),[p,a,c,r,t])]
code+=['birth = enact(gP,gA)','helper = enact(gR,gT)','refw = enact(enact(gP,gB),helper)','checkref = enact(refw,"inv")']
for n,(u,v) in enumerate([('gA','gB'),('gB','gA')]*2):
    s=str(n)
    code+=['u'+s+' = enact(birth,'+u+')','v'+s+' = enact('+v+',helper)','w'+s+' = enact(u'+s+',v'+s+')','r'+s+' = enact(enact(checkref,w'+s+'),"sign")','undo'+s+' = enact(w'+s+',enact(v'+s+',"inv"),enact('+u+',"inv"))','back'+s+' = enact(enact(enact(birth,"inv"),undo'+s+'),"sign")']
code+=['read live = [1,1,1,1]','read orderbit = [r0,r1,r2,r3]','read reset = [back0,back1,back2,back3]','read service = [1,0,0,1]','prove force(live,1,other(orderbit,[1,0,1,0]),0)','prove force(live,1,reset,0)','refute covers(orderbit,service)']
Path('native/Anchor.obl').write_text('\n'.join(code)+'\n')
