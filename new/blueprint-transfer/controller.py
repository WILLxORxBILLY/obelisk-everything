"""Grade-local packing of Entropy 40 by ordered incoming intervals."""
from pathlib import Path
import subprocess as sp, itertools, json, collections, sys
P=Path(__file__).resolve().parent
R=[22,41,73,134,97,146,148,104]
H=[36,96,67,99,100]
def B(x,y):return sum((m&y).bit_count() for i,m in enumerate(R) if (x>>i)&1)%2
def inv(w):return sum(a>b for i,a in enumerate(w) for b in w[i+1:] if a!='4')%2
def build():
    code=(P/'pins/peer.js').read_bytes()+b'\nconsole.log(JSON.stringify(build().broad.signed))\n'
    peer=json.loads(sp.check_output(['node'],input=code))
    S=peer['states']
    assert len(S)==85 and sum(len(q['next']) for q in S)==116
    loc=collections.Counter();base=collections.Counter()
    for q in S:
        g=q['g']
        q.update(local=loc[g],base=base[g],size=len(q['prefixes']))
        loc[g]+=1;base[g]+=q['size']
        n=0;q['offset']={}
        for a,i in sorted(q['prev'].items()):
            q['offset'][a]=n;n+=len(S[i]['prefixes'])
        assert n==q['size'] or q['id']==0 and n==0
    assert max(base.values())==59 and max(loc.values())==15
    nodes=[];prefix={};words={}
    def visit(w,g,q,j,parent,a):
        v=S[q]
        assert v['g']==g and w in v['prefixes'] and j<v['size']
        i=len(nodes)
        prefix[w]=i
        nodes.append((i,g,v['base']+j,q,v['local'],j,v['size'],parent,a,int(a in range(4)),inv(w)))
        if len(w)==9:words[w]=i
        for b,r in sorted(v['next'].items()):
            h=H[int(b)]
            assert B(h,g)==(b!='4')
            visit(w+b,g^(h if b!='4' else 0),r,j+S[r]['offset'][b],i,int(b))
    visit('',128,0,0,-1,-1)
    assert len(words)==44 and len(nodes)==len({(v[1],v[2]) for v in nodes})==231
    assert all(j==nodes[i][2] for i,(_,g,j,*_) in enumerate(nodes))
    return S,nodes,prefix
def table(rows):
    return 'id grade code q local j size parent letter hit sign\n'+''.join(' '.join(map(str,v))+'\n' for v in rows)
if __name__=='__main__':
    S,nodes,prefix=build()
    data=table(nodes)
    if '--write' in sys.argv:(P/'controller.tsv').write_text(data)
    assert (P/'controller.tsv').read_text()==data
    print('nodes',len(nodes),'grades',sorted(collections.Counter(v[1] for v in nodes).items()))
    print('terminal',[(s['id'],s['size']) for s in S if s['depth']==9])

