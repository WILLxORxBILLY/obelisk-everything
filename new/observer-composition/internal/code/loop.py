"""Native mark-indistinguishable reader loop. Only the extra physical phase changes."""
from lift import *
import os,subprocess
n=4;d=width(n)
S,w,F=lift(n);L=S+2*n
ops=[]
for pos in [d,S,S+n]:
    def p(i):return i+pos-d if d<=i<d+n else i
    for t,*v,k in w:ops.append((p(t) if t>=0 else ~p(~t),*(p(i) for i in v),k))
entry=1+(1<<d)+(4<<S)+(5<<(S+n))
extra=F-1
end=entry^(1<<extra)
body,_,count=source(ops,bytearray(1+(entry>>j&1) for j in range(L)),False,spell)
def case(name,z):return f'case {name} = ['+','.join('p'+str(1+(z>>j&1)) for j in range(L))+']\n'
s=case('expect',end)+case('start',entry)+'read silent = other(r1,r1)\n'
for k in '1358':s+=f'prove force(silent,0,other(r{k},compare(p{k},expect)),0)\n'
s+='refute force(silent,0,other(r1,compare(p1,start)),0)\n'
p=Path('Loop.obl');p.write_bytes(body+s.encode())
z=json.loads(subprocess.check_output([os.environ['B'],'run',str(p)]))['payload']
assert len(z['result']['judgments'])==5 and num(z['result']['values']['r1'])==end
print('lifted reader toggled and all other rails restored',count,L)
r=ledger(L,ops)
r.update(entry=str(entry),end=str(end),setupTurns=1,addressBits=(L+2).bit_length(),
         positionBits=count.bit_length(),programBits=2*count*(L+2).bit_length())
Path('loop.json').write_text(json.dumps(r,indent=2)+'\n')
