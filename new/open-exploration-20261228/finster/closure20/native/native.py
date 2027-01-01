"""Check concrete native profile comparisons, formula assignment, refusal and single faults."""
from pathlib import Path
import csv,sys,os,hashlib,tempfile,subprocess
from functools import reduce
from itertools import product
import check as ex
sys.path.insert(0,str(Path('../../frames').resolve()))
# Load the earlier driver by source path to avoid shadowing this file.
import runpy
test=runpy.run_path('../../frames/native.py')['check']
assert __debug__
def decode(v,key,n):
 return [sum(x<<j for j,x in enumerate(row))for row in zip(*(v[key+'b'+str(j)] for j in range(n)),strict=True)]
def arr(L):return '['+','.join(map(str,L))+']'
def xor(L):return reduce(lambda a,b:f'other({a},{b})',L)
def build(n):
 M=ex.J[n]
 A=[1<<i for i in range(n)]
 labels=['a'+str(i) for i in range(n)]+['copy']
 axis=A+[32]
 q=['model Profile {',' port '+arr(labels),' compare = '+arr(arr(ex.hit(n,x,y)for y in axis)for x in axis),'}']
 V=[]
 masks=[]
 for row in list(csv.DictReader(open('joint.csv')))+list(csv.DictReader(open('charges.csv'))):
    t=[int(row['X'+j])%(1<<n)for j in 'pqrs'];V.append(t);masks.append(int(row['m'+str(n)]))
 members=sorted(set(sum(V,[])+ex.bank(n,True)+A+[7,39]))
 for x in members:q.append(f'x{x} = '+xor(['other(a0,a0)']+[labels[i] for i,a in enumerate(A)if x&a]))
 # Probes on the actual profiles used in the source-coupled certificate.
 q+=['case inputs = '+arr(f'x{x}'for x in members),'read ones = '+arr([1]*len(members))]
 for j,p in enumerate(members):
    q+=[f'read left{j} = compare(x{p},inputs)',f'read expected{j} = '+arr(ex.hit(n,p,x)for x in members),
        f'read err{j} = other(left{j},expected{j})']
 # OR each observed discrepancy. Readings are separate from authorized boundary ports.
 err='err0'
 for j in range(1,len(members)):
    q+=[f'read difer{j} = other({err},err{j})',f'read both{j} = change({err},err{j})',f'read all{j} = other(difer{j},both{j})']
    err=f'all{j}'
 q+=[f'prove force(ones,1,{err},0)']
 # Supplied role and a different port with the same profile.
 q+=['real = turn(a5,x7)','swap = turn(copy,x7)','back = turn(a5,real)',
     'case choices = [real,swap,back,x7]','read issued = [1,0,0,0]','read moved = [1,1,0,0]']
 for j,a in enumerate(A):
    q+=[f'read cb{j} = compare(a{j},choices)']
 q+=['refute covers(moved,issued)','prove force(moved,1,issued,"free")']
 # Use Origin reply to fix the bit used in the host walk.
 out=[]
 for j in range(2):
    d=[];c=[]
    for k,v in enumerate(ex.bank(n,j)):
        part=f'd{j}p{k}';term=f'c{j}p{k}'
        q+=[part+f' = other(turn(x{v},x7),x7)',term+f' = other(turn({part},real),real)']
        d.append(part);c.append(term)
    q+=[f's{j} = '+xor(d),f'h{j} = '+xor(c),f'case cell{j} = [h{j}]',f'read vote{j} = compare(s{j},cell{j})',f'prove force(vote{j},{1-j},vote{j},{1-j})']
 return '\n'.join(q)+'\n',members,V,masks
with tempfile.TemporaryDirectory() as t:
 for n in [6,8]:
    raw=Path(f'Actual{n}.obl')
    assert hashlib.sha256(raw.read_bytes()).hexdigest()=={6:'08048f16a263e7a349bed8deb021ffce5a2ce1bfb6bbf33b1ec6a68a3c9e95b4',8:'2f84ad602eaf52258651b9ba0a640b7d110d276d309fedc4b3466c0fd0717fde'}[n]
    v=test(raw,Path(t))
    assert decode(v,'outputbank',n)==([55,23,7,39]*2 if n==6 else [103,71,7,39]*3+[16]+[103,71,7,39]*3+[22])
    assert not any(decode(v,'reversed',n))
    if n==8: assert decode(v,'cuts',8)==[103,39,39]*2
    proposals=[]
    for j in range(2):
        bank=ex.bank(n,j)
        actors=([16,32,16,32]if n==6 else [64,32,64,32]*3+[[1,7][j]])
        proposals.extend(x if x==a else 0 for a in actors for x in bank)
    assert decode(v,'contributions',n)==proposals
    text,members,fixtures,masks=build(n)
    path=Path(f'Window{n}.obl')
    if sys.argv[1:]==['--write']:path.write_text(text)
    assert path.read_text()==text
    v=test(path,Path(t));assert [v['vote0'],v['vote1']]==[[1],[0]]
    assert all(v['cb'+str(i)]==[ex.hit(n,1<<i,x)for x in [39,39,7,7]]for i in range(n))
    def bit(x,y):return v['left'+str(members.index(x))][members.index(y)]
    for (x,y,z,w),m in zip(fixtures,masks,strict=True):
        assert bit(x,y) and bit(z,w) and m==sum(bit(a,b)<<i for i,(a,b)in enumerate(product([x,y],[z,w])))
    print(n,'candidate votes',len(proposals),'windows',len(fixtures),'profile comparisons',len(members)**2,'votes E/U 1/0')
p=Path('Denied.obl');assert hashlib.sha256(p.read_bytes()).hexdigest()=='5a54d5f0c360d14a7399a88cd1c5801ea46afb1de00179187e071e7503aeb504'
r=subprocess.run([os.environ['B'],'run',str(p)],text=True,capture_output=True)
assert r.returncode and 'generated profiles are not boundary ports' in r.stderr
print('Profile-to-Port refusal verified')
