"""Closed finite native route fixtures. The body never inspects hidden masks."""
from pathlib import Path
import json
HERE=Path(__file__).resolve().parent
NAMES='a b c d p q r s twin idle x request'.split()
def b(u,v):
    return sum(1 for i in range(8) if u>>i&1 for j in range(8)
               if v>>j&1 and (i^j).bit_count()==1)%2

def program(world,address):
    face={'E':[1,2,4,8],'U':[14,13,11,7]}[world]
    values=face+[16,32,64,128,face[0],0,3,address]
    mat=[[b(v,w) for w in values] for v in values]
    header='model Routes {\n port ['+','.join(NAMES)+']\n compare = '+json.dumps(mat,separators=(',',':'))+'\n}\n'
    body="""lo = compare(request,p)
hi = compare(request,q)
l = read([a,b],lo)
h = read([c,d],lo)
pick = read([l,h],hi)
bad = read([read([b,a],lo),read([d,c],lo)],hi)
case names = [line(a,d),line(b,d),line(c,p)]
read want = compare(pick,names)
"""
    for tag,v in [('real','pick'),('wrong','bad'),('copy','twin'),('silent','idle')]:
        body+=f"""read {tag}ID = compare({v},names)
read {tag}Mismatch = other(want,{tag}ID)
{tag}Match = change(covers([0,0,0],change({tag}Mismatch,[1,1,0])),covers([0,0,0],change({tag}Mismatch,[0,0,1])))
{tag}Head = braid({v},x)
{tag}Hit = compare(x,{tag}Head)
{tag}Back = braid({v},{tag}Head)
{tag}L = braid({v},p)
{tag}R = braid({v},r)
{tag}Low = other(compare(q,{tag}L),compare(q,p))
{tag}High = other(compare(s,{tag}R),compare(s,r))
{tag}Lback = braid({v},{tag}L)
{tag}Rback = braid({v},{tag}R)
{tag}OK = change({tag}Match,{tag}Hit)
{tag}Out = read([idle,read([a,b],other({tag}Low,{tag}High))],{tag}OK)
{tag}Next = braid({tag}Out,x)
{tag}Act = compare(x,{tag}Next)
{tag}Undo = braid({tag}Out,{tag}Next)
"""
    body+="""read allowed = [realOK,wrongOK,copyOK,silentOK]
read awake = [realAct,wrongAct,copyAct,silentAct]
read activity = [realHit,wrongHit,copyHit,silentHit]
read genuine = [1,0,0,0]
read sameRelease = [realOK,realOK]
read latent = [1,0]
read same = [1,1,1,1]
prove force(same,1,other(allowed,genuine),0)
prove force(same,1,other(awake,genuine),0)
prove force(activity,1,genuine,"free")
prove force(sameRelease,1,latent,"free")
refute covers(activity,genuine)
"""
    return (header+body).encode(),values
if __name__=='__main__':
    for f in 'EU': (HERE/f'Route{f}.obl').write_bytes(program(f,0)[0])
