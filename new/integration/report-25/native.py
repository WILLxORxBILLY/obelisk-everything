"""Drive archived Core as the search algorithm, then synthesize native probes from its result."""
from fixture import *
import tempfile,os
def call(data,op='finite'):
    return json.loads(subprocess.check_output([os.environ['CORE']],input=json.dumps(dict(op=op,input=data))+'\n',text=True))
def ids(values):
    seen={}
    return [seen.setdefault(v,len(seen))for v in values]
def search():
    # Equal signed actions leave 312 singletons. Remove those cases only, before trying any mask.
    mul=Counter(S.values())
    W=[w for w in F if mul[S[w]]>1]
    x=[S[w]for w in W]
    probes=[[w[j:j+1]for w in W]for j in range(9)]
    inp=dict(records=x,targets=W,probes=probes)
    res=call(inp)
    d=res['repair']
    assert d['sufficient'] and len(W)==508
    assert call(dict(program=d['decoder'],ids=d['record_ids']),'applyDecision')['outputs']==res['target_ids']
    print('Core',len(W),res['current'],d['probes'],d['optimal_count'])
    # Closure computed on context rows with one representative per row and a failure.
    reps=list({S[w]:w for w in F}.values())
    rank={S[w]:i for i,w in enumerate(reps)}
    trans=[[rank.get(S.get(a+w if side else w+a),len(reps))for w in reps]+[len(reps)]
           for side in [0,1]for a in 'ABCDE']
    closure=[]
    for signed in [False,True]:
        ans=ids([S[w] if signed else I[w] for w in reps]+[None])
        start=[-1 if w not in bank else bank[w]*signed for w in reps]+[-1]
        v=call(dict(records=start,actions=trans,targets=ans))['memory']
        assert v['ids']==ans
        for table,prog in zip(trans,v['actions']):
            assert call(dict(program=prog,ids=ans),'apply')['outputs']==[ans[x]for x in table]
        closure.append(v['states'])
    assert closure==[328,453]
    print('Core bilateral closure',closure)
    # For every retained label at the minimum, ask Core to find the cheapest local context panel.
    # 20 probes exceed its 12-probe API in large rows. Split off mandatory probes proved by twins.
    v=json.loads(Path('data/fixture.json').read_text())['panels'][-1]
    used=0;collisions=0
    for b,(fallback,panel) in enumerate(v['panels']):
        cohort=[w for w,j in zip(F,v['labels'])if j==b]
        dup=[i for i,m in Counter(I[w]for w in cohort).items()if m>1]
        rest=[w for w in cohort if I[w]not in dup]
        singles=sorted({I[w]for w in rest})
        if rest:
            # All singleton contexts are one-hot. Simultaneous here by the local m-1 theorem.
            assert len(rest)==len(singles)
            for j in range(0,len(rest),11):
                z=rest[j:j+11]
                if len(z)<2:continue
                part=call(dict(records=[0]*len(z),targets=z,probes=[[int(I[w]==i)for w in z]for i in singles[j:j+11]]))
                assert part['repair']['minimum']==len(z)-1
                collisions+=1
        used=max(used,len(dup)+max(0,len(rest)-1))
    assert used==v['B']
    collision=[W[i]for i in res['current']['collision']]
    out=dict(collision=collision,minimum=d['minimum'],optimal=d['optimal_count'],positions=d['probes'],
             decoder=d['decoder'],panelPrice=used,blocks=collisions,closure=closure)
    emit('core',out)
    return out
def vec(u):return '['+','.join(map(str,u))+']'
def evaluate(name,src):
    file=Path(name+'.obl');s='\n'.join(src)+'\n'
    if '--write' in sys.argv:file.write_text(s)
    assert file.read_text()==s
    idx=[i for i,a in enumerate(src)if a.startswith(('prove ','refute '))]
    data={}
    for j in range(-1,len(idx)):
        code=src[:]
        if j>=0:
            k=idx[j];t,z=code[k].split(' ',1)
            code[k]=('refute ' if t=='prove' else 'prove ')+z
        with tempfile.TemporaryDirectory()as D:
            p=Path(D,'Control.obl');p.write_text('\n'.join(code)+'\n')
            r=subprocess.run([os.environ['OBELISK'],'run',str(p)],capture_output=True,text=True)
            assert r.returncode==(0 if j<0 else 2),(j,r.stderr[:220],r.stdout[-360:])
            y=json.loads(r.stdout)['payload']
            assert y['input']['source_sha256']==sha256(p.read_bytes()).hexdigest()
            v=y['result']['judgments']
            assert len(v)==len(idx) and [a['index']for a in v if not a['satisfied']]==([]if j<0 else [j])
            if j==-1:
                data=dict(sha=y['input']['source_sha256'],total=len(v),negative=[a['evidence']for a in v if a['mode']=='refute'])
                print(name,data['sha'],len(v),'original + individual reversals',str(data['negative'])[:220],flush=True)
    return data
def gatecheck(core):
    # On generated collision, actually run the four complete traces of two tests.
    src=['model Live { port '+vec('p'+str(i)for i in range(8))+' compare = [22,41,73,134,97,146,148,104] }']
    def bind(s):
        name='u'+str(len(src));src.append(name+' = '+s);return name
    def mask(g):
        items=['p'+str(j) for j in range(8)if g>>j&1]
        r=items[0]
        for x in items[1:]:r=bind(f'other({r},{x})')
        return r
    def word(g):
        return bind('word("'+''.join('IXZJ'[bit(g,j)+2*bit(g,i)] for i,j in [(6,33),(9,18),(105,106),(151,255)])+'")')
    V=list(map(mask,A));signs=list(map(word,A))
    yes=[];no=[];out=[];exp=[]
    x,y=core['collision']
    z=next(u for u in U if all(u['words']))
    for a,b in ((x,y),tuple(w[0]for w in z['words'])):
        l,r=U[I[a]]['test']
        for h in [a,b]:
            seq=l+h+r;g=V[-1];sg=bind('word("IIII")')
            for i in letters(seq):
                response=bind(f'compare([{g}],[{V[i]}])')
                g=bind(f'turn({V[i]},{g})')
                if i==4:no.append(response)
                else:
                    yes.append(response)
                    sg=bind(f'enact({sg},{signs[i]})')
            out.append(bind(f'enact({sg},"sign")'));exp.append(bank[seq])
    for k,v in [('hits',yes),('miss',no),('central',out),('expected',exp),('on',[1]*4),('allhit',[1]*32)]:
        src.append('read '+k+' = '+vec(v))
    src+=['prove force(allhit,1,hits,1)','prove force(on,1,miss,0)','prove force(on,1,other(central,expected),0)']
    return evaluate('Live',src)

def build(core):
    src=['model Search { port [p,q] compare = [2,1] }']
    def col(name,v):
        src.append('read '+name+' = '+vec(map(int,v)))
        return name
    def bits(name,V,n):return [col(name+str(i),[(u>>i)&1 for u in V])for i in range(n)]
    base=bits('g',ids([S[w]for w in F]),9)
    full=bits('w',list(range(len(F))),10)
    src+=['refute covers('+vec(base)+','+vec(full)+')']
    taps=[]
    for j in core['positions']:
        taps+=bits('s'+str(j)+'b',[(' ABCDE'.index(w[j]) if j<len(w) else 0)for w in F],3)
    src+=['prove perp('+vec(base+taps)+')']
    for j in range(len(taps)//3):
        src+=['refute perp('+vec(base+taps[:3*j]+taps[3*j+3:])+')']
    A=evaluate('Search',src)
    assert A['negative'][0]['supplement_labels']==28
    assert [F[i]for i in A['negative'][0]['collision']]==core['collision']
    row=json.loads(Path('data/fixture.json').read_text())['panels'][-1]
    src=['model Paid { port [p,q] compare = [2,1] }']
    B=bits('label',row['labels'],5)
    def replies(w,j):
        i=Fmap[w];panel=row['panels'][row['labels'][i]][1]
        if j>=len(panel):return 0
        l,r=U[panel[j]]['test']
        return bank.get(l+w+r,-1)+1
    Fmap={w:i for i,w in enumerate(F)}
    Q=[]
    for j in range(20):
        Q+=bits('t'+str(j)+'b',[replies(w,j)for w in F],2)
    src.append('prove perp('+vec(B+Q)+')')
    src.append('refute perp('+vec(B+Q[:-2])+')')
    # Select an ambiguous sign cohort by actual generated owner, derive the retained bit from one test.
    i=next(i for i,z in enumerate(U)if min(map(len,z['words']))>0)
    V=[w for w in F if I[w]==i]
    l,r=U[i]['test']
    col('blank',[0]*len(V));col('answer',[bank[l+w+r]for w in V])
    col('orderbit',[parity(w.replace('E',''))for w in V])
    src+=['prove force(blank,0,orderbit,"free")','prove force(blank,1,orderbit,"infeasible")',
          'refute covers(blank,orderbit)','test = derive([answer],orderbit)','prove covers(answer,orderbit)']
    D=evaluate('Paid',src)
    emit('judgments',dict(search=A,paid=D,live=gatecheck(core),context=[l,r],cohort=V))
if __name__=='__main__':build(search())
