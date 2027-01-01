"""Exhaust all bypasses of the unique sufficient operand. Algebra over truth columns."""
from late import *
from discover import native,column,dump
import struct
def basis():
    rows={}
    def insert(x,i):
        z=x;c=0
        while z:
            j=z.bit_length()
            if j not in rows:
                rows[j]=z,c^(1<<i)
                return True,1<<i
            a,b=rows[j];z^=a;c^=b
        return False,c
    return insert
def solve(name,g,table):
    pins=[pack(x>>i&1 for x in range(8192)) for i in range(13)]
    v=evalnet(g,8192,pins)
    answers=[v[r] for r in g['roots']]
    assert answers==[pack(x>>i&1 for x in table) for i in range(64)]
    # Use the repeated command slice to infer the identity offset.
    slices=[tuple(table[a::8]) for a in range(8)]
    idle,={s for s in slices if slices.count(s)>1}
    shift,=[i for i in range(55) if all(((y>>i)&1023)==x for x,y in enumerate(idle))]
    def delta(z):
        return [z[r]^(pins[i-shift+3] if shift<=i<shift+10 else 0) for i,r in enumerate(g['roots'])]
    T=delta(v);w=functools.reduce(int.__or__,T)
    factors=Counter(v[j] for op,a,b in g['nodes'] if op=='change' for j in (a,b))
    candidates=[u for u in factors if not (w&~u)]
    assert candidates==[w]
    # The first missed row certifies rejection of each alternative.
    proof=[dict(index=i,rejected_at=(w&~u&-(w&~u)).bit_length()-1) for i,u in enumerate(factors) if u!=w]
    for record in proof:
        j=record['rejected_at']
        assert w>>j&1 and not (list(factors)[record['index']]>>j&1)
    sites=[j for j,(op,a,b) in enumerate(g['nodes']) if op=='change' and w in (v[a],v[b])]
    assert len(sites)==factors[w]==6
    records=[]
    for m in range(1<<len(sites)):
        z=v[:15];ins=basis();depth=[0]*15
        for j,u in enumerate(z):ins(u,j)
        count=0;rewrites={}
        for j,(op,a,b) in enumerate(g['nodes']):
            d=max(depth[a],depth[b])
            if op=='other':u=z[a]^z[b]
            elif j in sites and m>>sites.index(j)&1:
                t=b if w==v[a] else a
                u=z[t];d=depth[t]
            else:
                assert op=='change'
                u=z[a]&z[b];d+=1
                fresh,c=ins(u,len(z))
                if fresh:count+=1
                else:rewrites[j]=list(bitlist(c))
            z.append(u);depth.append(d)
        S=delta(z)
        assert [u&w for u in S]==T
        fresh,c=ins(w,len(z));assert not fresh
        guard=list(bitlist(c))
        assert functools.reduce(int.__xor__,(z[i] for i in guard),0)==w
        repair=[];recover=[];base=len(z)
        for i,u in enumerate(T):
            fresh,c=ins(u,base+len(repair))
            if fresh:repair.append(i)
            recover.append(list(bitlist(c)))
        # Independent execution of the emitted replacements and repair masks.
        def parity(indices):
            return functools.reduce(int.__xor__,(wire[j] for j in indices),0)
        wire=z[:15]
        for j,(op,a,b) in enumerate(g['nodes']):
            if j in rewrites:u=parity(rewrites[j])
            elif op=='other':u=wire[a]^wire[b]
            elif j in sites and m>>sites.index(j)&1:u=wire[b if v[a]==w else a]
            else:u=wire[a]&wire[b]
            wire.append(u)
        assert wire==z
        s=delta(wire);test=parity(guard)
        wire.extend(s[i]&test for i in repair)
        assert [parity(row) for row in recover]==T
        ins=basis();dead=[x^y for x,y in zip(S,T)]
        err=functools.reduce(int.__or__,dead,0)
        record=dict(bypass=m,kept=g['ands']-m.bit_count(),depthBeforeRepair=max(depth),independent=count,
                    incorrect=err.bit_count(),errorRank=sum(ins(u,i)[0] for i,u in enumerate(dead)),
                    additional=len(repair),total=count+len(repair),rawTotal=g['ands']-m.bit_count()+len(repair))
        records.append(record)
        if m in [0,63]:
            dump(name+str(m)+'.json',dict(**record,rewrites=rewrites,guard=guard,repair=repair,recover=recover))
        if m==63:
            # Prove each repaired response and refute the unmasked replacement.
            src=[H,'read nil = '+column(0,8192),'read live = '+column(test,8192),'read bad = '+column(err,8192),
                 'refute force(nil,0,bad,0)','prove force(live,1,bad,0)']
            for i,(x,y) in enumerate(zip(s,T)):
                src+=['read guess'+str(i)+' = '+column(x,8192),
                      'read miss'+str(i)+' = other(change(live,guess'+str(i)+'),'+column(y,8192)+')',
                      'prove force(nil,0,miss'+str(i)+',0)']
            native('Guard'+name,'\n'.join(src)+'\n')
    res=dict(productOperands=sum(factors.values()),distinct=len(factors),sufficient=len(candidates),
             sites=sites,shift=shift,active=w.bit_count(),witnesses=proof,records=records)
    dump(name+'.json',res)
    print(name,len(factors),sites,records[0],records[-1])
    for d in range(7):
        selected=[r for r in records if r['bypass'].bit_count()==d]
        print(d,[(min(r[k] for r in selected),max(r[k] for r in selected)) for k in ('additional','total','rawTotal')])
if __name__=='__main__':
    t=time.perf_counter()
    table=struct.unpack('<8192Q',Path('../discovery-marker/machine/raw.bin').read_bytes())
    for name,g in frontier().items():solve(name,g,table)
    print(time.perf_counter()-t)
