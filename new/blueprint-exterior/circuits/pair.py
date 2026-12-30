"""Wire two copies of the deployed plane circuit. No target values supplied."""
import re
from pathlib import Path
src=(Path(__file__).resolve().parent.parent/'native/Plane.obl').read_text()
push=src.split('read zero = other(one,one)')[1].split('# Inverse from')[0]
pop=src.split('# Inverse from')[1].split('# Postconditions')[0].split('\n',1)[1]
def copy(fragment,prefix):
    def rename(m):
        w=m.group()
        return w if w in {'read','change','branch','other','one'} else prefix+w
    for line in fragment.splitlines():
        if line.startswith("read "):
            print(re.sub(r"[a-zA-Z][a-zA-Z0-9]*",rename,line))
def array(key,values):
    print("read "+key+" = ["+",".join(map(str,values))+"]")
print("# Two independent calls per tick, all 64 inputs. Only incoming call bits are bound.")
print("model Pair { case ["+','.join('i'+str(i) for i in range(64))+"] }")
array('one',[1]*64)
for p,k in [('L',3),('R',0)]:
    for i,v in enumerate("uvw"):
        array(p+v,[(j>>(k+2-i))&1 for j in range(64)])
    copy(push,p)
print("""# Before forgetting, test equality of the entire effect, then of the history.
read st = change(other(one,other(Ls,Rs)),other(one,other(Lt,Rt)))
read sameTag = other(one,other(Lr3,Rr3))
read isPure = change(other(one,Ls),other(one,Lt))
read agree = change(st,other(one,change(isPure,other(one,sameTag))))
read identical = change(st,sameTag)
# Successful cut. Four wires in the effect-equality contract.
read sCut = change(one,Ls)
read tCut = change(one,Lt)
read xCut = change(one,Lr3)
read yCut = change(one,Rr3)
# Unpack and invert. No reads from either side of the input.
read Ps = sCut
read Pt = tCut
read Pr3 = xCut
read Qs = sCut
read Qt = tCut
read Qr3 = yCut""")
copy(pop,'P')
copy(pop,'Q')
print("""# Postconditions only. Under true alignment the entire P decode works twice.
prove force(agree,1,other(Rs,Qs),0)
prove force(agree,1,other(Rt,Qt),0)
prove force(agree,1,other(xCut,yCut),"free")
prove force(identical,1,other(xCut,yCut),0)
refute covers([agree,sCut,tCut,xCut],yCut)
refute covers([agree,sCut,tCut,yCut],xCut)
refute covers([sCut,tCut,xCut,yCut],[Lu,Lv,Lw,Ru,Rv,Rw])""")
for i in 'UVW':
    print(f'prove force(agree,1,other(Pback{i},L{i.lower()}),0)')
    print(f'prove force(agree,1,other(Qback{i},R{i.lower()}),0)')
    print(f'prove force(identical,1,other(Pback{i},R{i.lower()}),0)')
for i in 'ABCDEF':
    print(f'prove force(agree,1,other(Pback{i},L{i}),0)')
    print(f'prove force(agree,1,other(Qback{i},R{i}),0)')

