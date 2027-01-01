"""Positive production on the actual rosters. Profiles only."""
from shift import frame,Job,vec
from contact import *
import subprocess,sys
b,p,z,base=frame(8)
def Q(x):return (x.bit_count()+cap(b,x,x))%2
M=[x for x in z if Q(x)]
assert M==[63,94,97,104,134,176,185,209,216,238] and all(Q(x)==int(i<2)for i,x in enumerate(p))
assert rank([x^M[0]for x in M])==4 and hit(b,63,94)
def grow(roster):
    made={x:None for x in roster}
    L=list(roster)
    for a in L:
        for c in sorted(made):
            if not hit(b,a,c) or a^c in made:continue
            made[a^c]=(a,c)
            L.append(a^c)
    return made

def code(x):
    return (cap(b,x,x),x)
def extend(v,g):
    t,x=v;s,y=g
    return ((s+t+2*cap(b,y,x))%4,y^x)
def orders(menu):
    # Train on actual A calls. The tracked bit is the ordinary parity of A.
    nodes=[(0,(0,0))];seen=set(nodes)
    for h,v in nodes:
        for x in menu:
            n=h^1,extend(v,code(x))
            if n not in seen:seen.add(n);nodes.append(n)
    d=rank([x^menu[0]for x in menu])
    s={(h,x)for h,(_,x) in nodes}
    assert len(s)==2<<d
    kernel={a for h,(a,x) in nodes if not h and not x}
    assert len(nodes)==len(s)*len(kernel)
    if all(Q(x)for x in menu):
        assert all(t%2==(h+y.bit_count())%2 for h,(t,y) in nodes)
        assert kernel<={0,2}
    return d,len(kernel)
def native(d,name,roster,made):
    j=Job(8,'Stock'+name)
    j.out[2]=' compare = '+json.dumps(table(b,roster),separators=(',',':'))
    wires=dict(zip(roster,j.ports))
    for v,pair in made.items():
        if pair:
            a,c=pair
            assert hit(b,a,c) and turn(b,a,c)==v
            wires[v]=j.step(wires[a],wires[c])
    # Read against the original supplied roster itself. Nondegenerate.
    columns=[[],[],[],[],[],[],[],[],[]]
    for z0 in M:
        v=36^z0;w=100^z0
        f,g=wires[v],wires[w]
        for i,(a,c) in enumerate(product([3,35],[v,w])):
            columns[i].append((j.delta(wires[a],wires[c]),0))
        actor=j.step(f,g)
        y=j.step(actor,wires[7])
        for col,val in zip(columns[4:],[(f,v),(g,w),(actor,64),(y,71),(j.step(actor,y),7)]):col.append(val)
    j.init(90)
    checks=[k for c in columns for k in c]
    j.out.append('case rows = '+vec([x for x,y in checks]))
    for i,r in enumerate(roster):
        t='col'+str(i)
        j.out.append('read '+t+' = compare(p'+str(i)+',rows)')
        j.proofs.append('prove force(live,1,other('+t+','+vec([hit(b,r,y) for x,y in checks])+'),0)')
    txt='\n'.join(j.out+j.proofs)+'\n'
    Path('shifts',j.name+'.obl').write_text(txt)
    for i in range(-1,8):
        test=Path(d,'stock20.obl')
        test.write_text(txt if i<0 else txt.replace(j.proofs[i],j.proofs[i].replace('prove','refute')))
        r=subprocess.run([Path(d,'work/fund/rust/target/debug/obelisk-lang'),'run',test],capture_output=True)
        assert r.stdout,r.stderr
        u=json.loads(r.stdout)['payload']['result']
        assert (r.returncode==0)==(i<0)==u['all_satisfied']
        assert [k for k,x in enumerate(u['judgments']) if not x['satisfied']]==([]if i<0 else [i])
        if i<0:assert all(x['verdict'] for x in u['judgments'])
    print(name,len(made),'reachable, 8 judgments with single reversals,',txt.count('turn('),'turn expressions')

if __name__=='__main__':
    hist=Counter(orders(list(k))for n in range(1,11)for k in combinations(M,n))
    assert orders(M)==(4,2)
    for x in set(z)-set(M):assert orders(M+[x])==(4,4)
    print('Stock subsets',sorted(hist.items()),'each of six excluded banks opens order four')
    assert all(Q(x^y)==(Q(x)^Q(y)^hit(b,x,y))for x,y in product(range(256),repeat=2))
    records={}
    for name,roster in [('E',[1,2,4,8,16,32,64,128]),('U',[14,13,11,7,16,32,64,128])]:
        made=grow(roster)
        assert set(made)=={x for x in range(256)if Q(x)} and len(made)==120
        native(sys.argv[1],name,roster,made)
        records[name]=made
    write('stock',dict(effect=[4,4<<orders(M)[0],(4<<orders(M)[0])*orders(M)[1]],paths=records,admitted=M,counts=[[d,k,v]for (d,k),v in sorted(hist.items())]))
