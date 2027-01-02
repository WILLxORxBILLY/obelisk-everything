"""Find a universal relative challenge using native comparisons and finite repair."""
from compiler import a,arr
import itertools
def main(tag):
    roots=a.cfg['roots'][tag]
    assert len(roots)==8
    grades=[a.X(roots[i] for i in range(8) if h>>i&1) for h in range(256)]
    assert sorted(grades)==list(range(256))
    names={r:'p%d'%i for i,r in enumerate(roots)}
    parts={}
    # Discover charged actors using positive product closure. Obtain charges
    # independently from the ten-case support.
    lines=a.model(tag)
    rounds=[]
    while True:
        rounds.append(len(names))
        for i,j in itertools.combinations(tuple(names),2):
            if a.B(i,j) and i^j not in names:
                parts[i^j]=(i,j)
                lines.append('h%d = produce(%s,%s)'%(i^j,names[i],names[j]))
                names[i^j]='h%d'%(i^j)
        if len(names)==rounds[-1]:break
    C=list(names)
    assert len(C)==120
    lines+=['case actors = '+arr(names.values())]
    lines+=['read sig%d = compare(p%d,actors)'%(j,j) for j in range(8)]
    lines+=['refute covers(sig0,sig1)','prove force(sig0,1,sig1,"free")']
    out=a.lang('Closure'+tag,'\n'.join(lines))
    rows={x:[out['sig%d'%j][i] for j in range(8)] for i,x in enumerate(C)}
    coord={x:i for i,x in enumerate(grades)}
    def b(x,y):return sum(v for i,v in enumerate(rows[y]) if coord[x]>>i&1)%2
    assert len({tuple(x) for x in rows.values()})==120
    def bill(x):
        if x not in parts:return set()
        i,j=parts[x]
        return bill(i)|bill(j)|{x}
    fixed=set();L=[]
    for j in range(4):
        allowed=[x for x in C if all(not b(x,y) for y in L)]
        i,k=min(((x,y) for x,y in itertools.combinations(allowed,2) if b(x,y)),
                key=lambda pair:(len((bill(pair[0])|bill(pair[1]))-fixed),pair))
        L.extend([i,k]);fixed|=bill(i)|bill(k)
    assert all(b(u,v)==(i^j==1) for i,u in enumerate(L) for j,v in enumerate(L))
    print(tag,rounds,'basis',L,'paid products',len(fixed))
    import json
    from pathlib import Path
    pts=json.loads((Path(__file__).resolve().parent/'../blueprint-feedback34/sources/98bd9bd46-receipt.json').read_text())['case_witness']
    q=[sum((h&g).bit_count()%2 for h in pts)%4//2 for g in range(256)]
    assert [i for i,j in enumerate(q) if j]==sorted(C)
    src=a.model(tag)
    for z,(x,y) in parts.items():
        if z in fixed:src.append('h%d = produce(%s,%s)'%(z,names[x],names[y]))
    # The operands are test launches. Use all possible grades, independent
    # of the fixed charged actors. The action list is identical on every row.
    for i in range(256):src.append('z%d = '%i+a.expr(tag,i))
    probes=[[] for _ in range(4)];same=[];ends=[]
    for i in range(256):
        start=k='z%d'%i
        for j,v in enumerate(L+L[::-1]):
            node='u%dq%d'%(i,j)
            src.append(node+' = turn('+names[v]+','+k+')')
            k=node
            if j<8 and j%2:
                probes[j//2].append('compare('+start+','+k+')')
                if j==7:same.append('compare('+k+','+k+')')
        ends.append(k)
    for j,row in enumerate(probes):src.append('read w%d = '%j+arr(row))
    src+=['read own = '+arr(same),'read q = '+arr(q),'read any = '+arr([0]+[1]*255)]
    src+=['case endcol = '+arr(ends)]
    for j in range(8):
        src+=['read back%d = compare(p%d,endcol)'% (j,j)]
    src+=['read hit = other(other(w0,w1),change(w0,w1))',
          'read more = other(other(w2,w3),change(w2,w3))',
          'read out = other(other(hit,more),change(hit,more))',
          'prove covers(out,any)','prove force(out,0,any,0)','prove force(out,1,any,1)',
          'prove covers(w3,q)','prove force(w3,1,q,1)','prove force(w3,0,q,0)',
          'refute covers(w3,any)','refute covers(own,q)','refute covers([w1,w2,w3],any)',
          'decoder = derive([w0,w1,w2,w3],any)','prove derive([w0,w1,w2,w3],any)']
    r=a.lang('Blind'+tag,'\n'.join(src))
    assert r['w3']==q and r['out']==r['any'] and not any(r['own'])
    for j,x in enumerate(roots):assert r['back%d'%j]==[a.B(x,i) for i in range(256)]
    # Same transcripts for the alias and mirrored intervention. Include
    # both hypotheses at each nonzero launch in finite repair.
    for name,I in [('charged',C),('nonzero',list(range(1,256)))]:
        columns=[[0]*len(I)+[r['w%d'%j][i] for i in I] for j in range(4)]
        goal=[0]*len(I)+[1]*len(I)
        z=a.core(tag+name,records=[0]*len(goal),targets=goal,probes=columns)['repair']
        assert a.runprog(tag+name+'run',z['decoder'],z['record_ids'])==goal
        assert z['probes']==([3] if name=='charged' else [0,1,2,3])
        print(tag,name,'Core optimum after pairs',[1+j for j in z['probes']])
    print('three read prefixes with lost cases', [sum(1 for i in range(1,256) if not any(r['w%d'%j][i] for j in range(4) if j!=k)) for k in range(4)])
    return L
if __name__=='__main__':
    bases={tag:main(tag) for tag in 'EU'}
    a.save('generated/bases.txt',''.join(' '.join(map(str,L))+'\n' for L in bases.values()))
    a.save('evidence/blind-core.json',a.corelog);a.save('evidence/blind-native.json',a.native)
    print('Core',len(a.corelog),'native',len(a.native),'mutants',sum(len(x['flips']) for x in a.native.values()))
