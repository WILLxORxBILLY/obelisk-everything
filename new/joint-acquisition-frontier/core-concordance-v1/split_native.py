from pathlib import Path
import json
R=Path(__file__).resolve().parent
rec=json.loads((R/'receipt.json').read_text()); S=rec['case_witness']
data=json.loads((R/'split-bridge.json').read_text()); axes=data['axes'];gd,gx,gz,gu,gv=axes
M={a:sum(((a&x).bit_count()%2)<<i for i,x in enumerate(S)) for a in range(256)}
L=['# Case-derived literal split-quaternion word identities and complementary fold signs.','model FoldWords { case 10 }']
for j in range(10):
    k=j//2;name='Z'*k+('Y' if j%2 else 'X')+'I'*(4-k)
    L.append(f'word g{j} = word("{name}")')
for a in axes:L.append(f'word w{a} = enact('+','.join('g'+str(j) for j in range(10) if M[a]>>j&1)+')')
L+=['word D = enact(w'+str(gx)+',w'+str(gz)+')','word F = enact(w'+str(gu)+',w'+str(gv)+')']
for name in ['D','F']:
    L += [f'read square{name} = [enact(enact({name},{name}),"sign")]',f'prove force([0],0,square{name},1)']
for name,sg in [('D',[0,1,1,0,0]),('F',[0,0,0,1,1])]:
    for a,i in zip(axes,sg):
        L += [f'word c{name}{a} = enact({name},w{a},enact({name},"inv"),enact(w{a},"inv"))',
              f'read s{name}{a} = [enact(c{name}{a},"sign")]',f'prove force([0],0,s{name}{a},{i})']
L += [f'word db = enact(D,w{gx},enact(w{gz},"inv"))','read sdb = [enact(db,"sign")]','prove force([0],0,sdb,1)',
      f'word cd = enact(w{gz},D,enact(w{gx},"inv"))','read scd = [enact(cd,"sign")]','prove force([0],0,scd,1)',
      'word df = enact(D,F,enact(D,"inv"),enact(F,"inv"))','read sdf = [enact(df,"sign")]','prove force([0],0,sdf,0)']
(R/'SplitBridge.obl').write_text('\n'.join(L)+'\n')
