"""Generate actual grade-level controls, without an operator or phase oracle."""
import sys,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from contact import *
n=int(sys.argv[1]);G=geometry(n);a=32;c=16 if n==6 else 64
P=['p'+str(i)for i in range(n)]
print('model Bridge'+str(n)+' {\n port ['+','.join(P)+']')
print(' compare =',[[dot(1<<i,b) for b in B[n][:n]]for i in range(n)])
print('}\nzero = other(p0,p0)')
def op(L,h='other'):
    if len(L)==1:return L[0]
    k=len(L)//2
    return h+'('+op(L[:k],h)+','+op(L[k:],h)+')'
def v(x):return op([p for i,p in enumerate(P)if x>>i&1])if x else 'zero'
def case(name,L):print('case '+name+' = ['+','.join(L)+']')
def read(name,x):print('read '+name+' = '+str(x))
def test(k,V):
    case(k,V)
    for i,p in enumerate(P):read(k+'b'+str(i),f'compare({p},{k})')
    read(k+'ok',op([f'other(one,{k}b{i})'for i in range(n)],'change'))
print('xx = '+v(7)+'\nyy = turn(p5,xx)')
# Actual ordered calls to both frame realizations. The two choices on the second lane
# below are assembled only after the pooled vectors have been computed.
for j,V in enumerate(frames(n)):
    for i,u in enumerate(V):
        print(f'd{j}x{i} = other(yy,turn({v(u)},yy))')
        print(f'k{j}x{i} = other(xx,turn(d{j}x{i},xx))')
    for target,h in [('t','d'),('z','k')]:
        print(f'{target}{j} = '+op([f'{h}{j}x{i}'for i in range(n)]))
    w=f't{j}' if n==8 else f'produce(xx,produce({v(c)},t{j}))'
    print(f'l{j} = {w}\nm{j} = produce(p5,l{j})')
    print(f'r{j} = produce(l{j},xx)\ns{j} = produce({v(c)},r{j})')
    print(f'a{j} = produce(l{j},m{j})\nc{j} = produce(r{j},s{j})')
    print(f'first{j} = turn(a{j},xx)\nsecond{j} = turn(c{j},xx)')
    print(f'end{j} = turn(c{j},first{j})\nback{j} = turn(c{j},turn(a{j},end{j}))')
    if n==8:
        for e in range(4):
            h='xx'if not e else ('yy' if e==1 else f'live{j}x{e-2}')
            k='yy'if not e else f'live{j}x{e-1}'
            name=f'n{j}x{e}'
            print(f'{name} = other({h},{k})')
            print(f'u{name} = other(other({v(35)},turn({name},{v(35)})),zero)')
            print(f'w{name} = other({v(35)},other(u{name},turn({h},u{name})))')
            for i,t in enumerate(V):
                print(f'd{name}t{i} = other({h},turn({v(t)},{h}))')
                print(f's{name}t{i} = other({k},turn(d{name}t{i},{k}))')
                print(f'r{name}t{i} = other(w{name},turn(s{name}t{i},w{name}))')
            print(f'live{j}x{e} = other({k},'+op([f'r{name}t{i}' for i in range(n)])+')')
# in order: authentic, swapped chronology, substituted copy, no action
W=[(j,k)for j in (0,1)for k in range(4)]
read('one',[1]*len(W));read('frame',[j for j,k in W])
read('original',[int(k<2)for j,k in W]);read('acted',[int(k!=3)for j,k in W])
read('order',[int(k==1)for j,k in W])
case('flag',[f'other(t{j},turn(z{j},t{j}))' for j,k in W])
# read displacement with a probe hitting K_U, since E has zero displacement
probe=next(i for i in range(n) if dot(B[n][i],G['rows'][1]['K']))
read('vote',f'compare(p{probe},flag)')
case('final',[f'end{j}'if k in (0,2)else f'turn(a{j},second{j})' if k==1 else 'xx' for j,k in W])
case('middle',[f'first{j}'if k in (0,2)else f'second{j}'if k==1 else 'xx'for j,k in W])
for i,p in enumerate(P):read('out'+str(i),f'compare({p},final)')
# The original x is restored in a full square and unchanged in a stopped run.
test('square',[f'other(back{j},xx)' if k!=3 else 'zero'for j,k in W])
test('actors',[f'other(a{j},p5)'if k%2 else f'other(c{j},{v(c)})'for j,k in W])
test('vector',[f'other(l{j},{v(G["rows"][j]["parents"][0])})'for j,k in W])
test('endpoint',[f'other(end{j},turn(a{j},second{j}))'for j,k in W])
if n==8:
    test('selected',[f'other(live{j}x{k},{v([103,71,7,39][k])})'for j,k in W])
read('allok',op((['selectedok'] if n==8 else [])+['squareok','actorsok','vectorok','endpointok','other(one,other(frame,vote))'],'change'))
j0=next(i for i in range(n)if dot(B[n][i],G['rows'][0]['parents'][0]))
def middle(j,k):return f'first{j}'if k in (0,2)else f'second{j}'if k==1 else 'xx'
case('path',[f'other(turn(l{j},{middle(j,k)}),{middle(j,k)})'for j,k in W])
read('tap',f'compare(p{j0},path)')
# Every cross bit by an actual hit displacement and a detecting comparison,
# grouping rows by the probe would need extra cases. Instead compare produced
# sums against predicted XORs across all independent fixture charts.
for i in range(4):
    results=[]
    for m,L in enumerate(G['charts']):
        u,t=v(L[i//2]),v(L[2+(i%2)])
        results.append(f'other(produce({u},{t}),'+(f'other({u},{t})' if m>>i&1 else 'zero')+')')
    case('cross'+str(i),results)
read('on',[1]*16)
read('chart',op([f'other(on,compare({p},cross{i}))'for i in range(4) for p in P],'change'))
outs=','.join('out'+str(i)for i in range(n))
print('prove force(one,1,allok,1)')
print('prove force(on,1,chart,1)')
print('refute derive([vote,'+outs+'],order)')
print('refute derive([vote,tap,'+outs+'],original)')
print('refute derive([vote,squareok],acted)')

print('prove force(acted,1,other(tap,order),0)')
