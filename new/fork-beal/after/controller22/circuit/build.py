"""Extract bit-index lists without converting any packed mask to a JS Number."""
from pathlib import Path
from itertools import combinations
from hashlib import sha256
import sys,json
base=Path(__file__).resolve().parent
def save(f,s):
    file=base/f
    if '--write' in sys.argv:file.write_text(s)
    assert s==file.read_text(),f
    print(f,len(s.encode()),sha256(s.encode()).hexdigest())

def bit(w,i):return w>>i&1
def ports(mask):return [i for i in range(mask.bit_length())if bit(mask,i)]
def inputs(s,a,n):return s['grade']+(n['private'][s['id']]<<8)+(1<<(a+12))
def expected(s,a,n,S):
    d=S[s['next'][a]]
    fields=[s!=d,s['done'],s['sign'],d['done'],d['sign'],s==d]
    return d['grade']+(n['private'][d['id']]<<8)+sum(int(v)<<(12+j)for j,v in enumerate(fields))

def wirevalues(s,a,n,S):
    bits=inputs(s,a,n)
    dot=lambda m:(bits&m).bit_count()%2
    for j,(u,v) in enumerate(n['gates']):
        bits|=(dot(u)&dot(v))<<(17+j)
    y=sum(dot(m)<<k for k,m in enumerate(n['outputs']))
    assert y==expected(s,a,n,S)
    return bits|(y<<(17+len(n['gates'])))

def read():
    paths=[base.parent/j for j in ['rows.json','nets.json']]
    model,nets=[json.loads(f.read_text())for f in paths]
    S=model['states']
    assert len(S)==85 and len(nets)==14 and nets['cut11']['price']==44
    return S,nets,[sha256(f.read_bytes()).hexdigest()for f in paths]

def build():
    S,nets,digests=read()
    N={}
    for k,n in sorted(nets.items(),key=lambda x:(x[1]['price'],x[0])):
        assert len(n['outputs'])==18
        assert n['price']==len(n['gates'])==n['rank']-9+sum(n['mixed'])
        assert len({(s['grade'],w)for s,w in zip(S,n['private'])})==85
        assert len(n['private'])==85 and all(0<=w<16 for w in n['private'])
        levels=[0]*17
        gates=[]
        for j,(u,v) in enumerate(n['gates']):
            assert max(u,v)<1<<(17+j)
            levels.append(max(levels[r] for r in ports(u|v))+1)
            gates.append([ports(u),ports(v)])
        assert n['layers']==levels[17:]
        outputs=[ports(m) for m in n['outputs']]
        assert all(m<1<<len(levels) for m in n['outputs'])
        need=set(sum(outputs,[]))
        for j in reversed(range(n['price'])):
            if j+17 in need:need.update(sum(gates[j],[]))
        idle=[j for j in range(n['price']) if j+17 not in need]
        bits=[wirevalues(s,a,n,S) for s in S for a in range(5)]
        # Determine the productive part of compulsory Q by column elimination over states.
        pivots={}
        def insert(column):
            while column and column.bit_length()in pivots:column^=pivots[column.bit_length()]
            if column:pivots[column.bit_length()]=column
            return bool(column)
        cols=[s['o']+16*n['private'][i] for i,s in enumerate(S)]
        rows=[sum(bit(v,j)<<i for i,v in enumerate(cols))for j in range(8)]
        assert insert(2**85-1) and all(insert(c)for c in rows)
        forced=[]
        for q,(i,j) in enumerate(combinations(range(8),2)):
            if q in n['Q'] and insert(rows[i]&rows[j]):
                w=17+len(forced)
                assert all(bit(bits[t],w)==bit(cols[t//5],i)*bit(cols[t//5],j)for t in range(425))
                forced.append(q)
        assert all(i<len(forced) for i in idle)
        assert all(u==[12+i]for i,m in enumerate(n['mixed'])for u,v in gates[n['rank']-9+sum(n['mixed'][:i]):n['rank']-9+sum(n['mixed'][:i+1])])
        N[k]=dict(n,gates=gates,outputs=outputs,forced=forced,idle=idle)
        print(k,n['price'],'products',len(forced),'compulsory generators',n['rank']-9-len(forced),'further state',sum(n['mixed']),'offer products','unused',idle)
    print('PASS 5950 trajectories including 107100 output bits')
    src=(base/'template.html').read_text()
    save('index.html',src.replace('@@DATA@@',json.dumps(dict(S=S,N=N,digests=digests),separators=(',',':'))))
if __name__=='__main__':build()
