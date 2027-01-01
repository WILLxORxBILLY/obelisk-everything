"""Independent row-rank proof, explicit parity witness and native linear reconstruction."""
import json,struct,os,itertools,functools,sys
from pathlib import Path
from history import H,column,native,dump
def rank(rows):
    basis={}
    for t in rows:
        while t:
            bit=t&-t
            if bit not in basis:
                basis[bit]=t
                break
            t^=basis[bit]
    return len(basis)
def parity(xs):return functools.reduce(int.__xor__,xs,0)
def build():
    raw=struct.unpack('<8192Q',Path('../discovery-marker/machine/raw.bin').read_bytes())
    delta=[[raw[8*i+a]^(i<<48) for a in range(8)] for i in range(1024)]
    live=[i for i,x in enumerate(delta) if any(x)]
    assert len(live)==231 and all(r[6]==r[7] for r in delta)
    whole={i:sum(y<<(64*j) for j,y in enumerate(delta[i])) for i in live}
    idle={i:delta[i][6] for i in live}
    pins={i:1024+i for i in live}
    full={i:whole[i]^(idle[i]*sum(1<<(64*j) for j in range(8))) for i in live}
    def dim(*arr):
        return rank(sum(r[i]<<(512*j) for j,r in enumerate(arr)) for i in live)
    ranks=[dim(pins),dim(idle),dim(full),dim(whole),dim(pins,idle),dim(pins,whole)]
    assert ranks==[11,47,45,53,57,58]
    extra=[(j//64,j%64) for j in range(512) if dim(pins,idle,{i:(whole[i]>>j)&1 for i in live})==58]
    pairs={};witness=None
    for a,b in itertools.combinations(live,2):
        k=(a^b,idle[a]^idle[b])
        if k in pairs:
            c,d=pairs[k]
            if whole[a]^whole[b]^whole[c]^whole[d]:
                witness=sorted([a,b,c,d]);break
        pairs[k]=(a,b)
    if witness is None:
        p={}
        for i in live:
            t=(pins[i]<<64)^idle[i];z=whole[i];s=1<<i
            while t and (t&-t) in p:
                v,u,b=p[t&-t];t^=v;z^=u;s^=b
            if t:p[t&-t]=t,z,s
            elif z:witness=[a for a in live if s>>a&1];break
    assert not parity(pins[i] for i in witness) and not parity(idle[i] for i in witness)
    diff=parity(whole[i] for i in witness)
    assert extra==[(j//64,j%64) for j in range(512) if diff>>j&1]
    aliases=[(a,b) for a,b in itertools.combinations(live,2) if whole[a]==whole[b]]
    print(ranks,extra,witness,aliases)
    assert aliases==[(278,284)]
    for d in [47,53]:
        q=json.loads(Path(f'direct{d}/coordinates.json').read_text())
        assert sorted(q['order'])==live
        codes={i:t for i,t in zip(q['order'],q['code'])}
        for i in range(1024):
            u=codes.get(i,0)
            assert u<1<<d
            if i in codes and d==47:u|=(i>>4)<<48
            for a in range(8):
                v=sum(((u&(b^t)).bit_count()%2)<<j for j,(b,t) in enumerate(zip(q['base'],q['change'][a])))
                assert v==delta[i][a]
    dump('ranks.json',dict(ranks=ranks,choices=extra,witness=witness,aliases=aliases))
    # Emit all 512 readout tests on the live set with the 47-feature representation.
    q=json.loads(Path('direct47/coordinates.json').read_text())
    code=[t|((i>>4)<<48) for i,t in zip(q['order'],q['code'])]
    def string(bits):return '['+','.join(str(x) for x in bits)+']'
    lines=[H,'read zero = '+string(0 for i in code)]
    for j in range(54):
        lines.append(f'read c{j} = '+string((x>>j)&1 for x in code))
    for a in range(8):
        for j,(b,t) in enumerate(zip(q['base'],q['change'][a])):
            name=f'r{a}x{j}'
            s=string((delta[i][a]>>j)&1 for i in q['order'])
            for h in range(54):
                if (b^t)>>h&1:s=f'other(c{h},{s})'
            lines.extend([f'read {name} = {s}',f'prove force(zero,0,{name},0)'])
    result=native('Readout','\n'.join(lines)+'\n')
    assert len(result['judgments'])==512
if __name__=='__main__':build()
