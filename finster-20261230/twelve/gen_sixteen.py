"""Writes 8_sixteen.obl (text only; obelisk-lang decides every judgment).  Built from other (sum mod 2) and change (carry)."""
import itertools
B=[b for b in itertools.product((0,1),repeat=4)]; n=0; L=['# The sixteen points 1 + (e1 G1 + ... + e5 G5)/sqrt2 with an even number of minus signs.','# A point is a setting of four ports; the fifth sign is forced: it is the parity of the four.','# For a fixed point x and the sixteen y: d = number of signs that differ.  a.b = (5 - 2 d)/2.','#  d=0: a.b = 5/2, same.   d=2: a.b = 1/2, (1+a.b)^2 = 9/4 = det: just spacelike.   d=4: a.b = -3/2, (1+a.b)^2 = 1/4 < 9/4: spacelike.','model Sixteen {','  port [p1, p2, p3, p4]','  case ['+', '.join(f'y{k}' for k in range(16))+']','  compare = [[0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]]','}','read nil = ['+', '.join(['0']*16)+']','read one = ['+', '.join(['1']*16)+']']
for t in range(4): L.append(f'read b{t+1} = ['+', '.join(str(b[t]) for b in B)+']')
def ad(op,a,b,nm):
    global n; n+=1; L.append(f'read {nm}{n} = {op}({a}, {b})'); return f'{nm}{n}'
L.append('# the fifth sign from the four'); x=ad('other','b1','b2','fifth'); x=ad('other',x,'b3','fifth'); b5=ad('other',x,'b4','fifth')
def add(xs,B_):
    bits=['nil']*B_
    for c in xs:
        new=[]
        for b in bits: new.append(ad('other',b,c,'s')); c=ad('change',b,c,'k')
        bits=new
    return bits
bt=['b1','b2','b3','b4',b5]
L.append('# d in binary: bit 0 is always 0, so d is 0, 2 or 4'); d=add(bt,3); L.append(f'prove force(nil, 0, {d[0]}, 0)')
s0=ad('other','one',d[1],'m'); s1=ad('other','one',d[2],'m'); same=ad('change',s0,s1,'m'); two=ad('change',d[1],s1,'m'); four=ad('change',s0,d[2],'m')
L.append('# every y is exactly one of: same, two apart, four apart'); u=ad('other',ad('other',same,two,'m'),four,'m'); L.append(f'prove force(nil, 0, {u}, 1)'); L+= [f'prove force(nil, 0, {ad("change",a,b,"m")}, 0)' for a,b in ((same,two),(same,four),(two,four))]
L.append('# four ports already name the point; three do not; the fifth sign adds nothing'); L.append('read name = ['+', '.join(map(str,range(16)))+']'); L+=['prove covers([b1, b2, b3, b4], name)','refute covers([b1, b2, b3], name)',f'prove covers([b1, b2, b3, b4], {b5})',f'refute covers([b1, b2, b3], {b5})']
L.append('# who carries causal action: only the point itself'); L.append('read self = ['+', '.join('1' if k==0 else '0' for k in range(16))+']'); L+=[f'prove covers({same}, self)','prove covers(self, '+same+')']
L.append('# the relation (same / two / four) is not visible from the parity of one port'); L.append('read rel = ['+', '.join(str({0:0,2:1,4:2}[sum(b)+sum(b)%2]) for b in B)+']'); L+=[f'prove covers([{d[1]}, {d[2]}], rel)',f'refute covers({d[1]}, rel)',f'refute covers({d[2]}, rel)','refute covers(b1, rel)']
open('8_sixteen.obl','w').write('\n'.join(L)+'\n'); c={k:sum(1 for b in B if sum(b)+sum(b)%2==k) for k in (0,2,4)}; print('counts',c)
