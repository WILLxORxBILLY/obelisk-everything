from routes import *
from fixture import A
from hashlib import sha256
import tempfile,subprocess,os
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
    yes=[];no=[];out=[];exp=[];returned=[];grade=[];base=[]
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
            curr=addr(seq)
            while curr!=addr(''):
                curr,actual=pop(curr);i='ABCDE'.index(actual)
                if i!=4:
                    g=bind(f'turn({V[i]},{g})')
                    inv=bind(f'enact({signs[i]},"inv")')
                    sg=bind(f'enact({sg},{inv})')
            returned.append(bind(f'enact({sg},"sign")'))
            for p in range(8):
                grade.append(bind(f'compare([{g}],[p{p}])'))
                base.append(bit(A[-1],1<<p))
    for k,v in [('unwound',returned),('grade',grade),('base',base),('hits',yes),('miss',no),('central',out),('expected',exp),('on',[1]*4),('allhit',[1]*32)]:
        src.append('read '+k+' = '+vec(v))
    src+=['prove force(allhit,1,hits,1)','prove force(on,1,miss,0)','prove force(on,1,other(central,expected),0)']
    src+=['prove force(on,1,unwound,0)','prove force(allhit,1,other(grade,base),0)']
    return evaluate('Live',src)

def circuit(name,records,widths):
    src=['model '+name+' { port [p,q] compare = [2,1] }'];L=len(records)
    def row(x,v):src.append('read '+x+' = '+vec(v))
    row('on',[1]*L);row('off',[0]*L)
    b=(L-1).bit_length()
    for i in range(b):row('dest'+str(i),[t>>i&1 for t in range(L)])
    ids={}
    def branch(i,v):
        if len(set(v))==1:return ['off','on'][v[0]]
        r=1<<i
        a,c=branch(i-1,v[:r]),branch(i-1,v[r:])
        if a==c:return a
        if (i,a,c)not in ids:
            k='m'+str(len(ids));ids[i,a,c]=k
            src.append(f'read {k} = branch(dest{i},{c},{a})')
        return ids[i,a,c]
    for j,width in enumerate(widths):
        test=[]
        for r in range(width):
            v=[z[j]>>r&1 for z in records]
            ans=branch(b-1,v+[0]*((1<<b)-L));y=f'gold{j}c{r}';row(y,v)
            test.append('other('+ans+','+y+')')
        x=test.pop()
        for y in test:
            # OR via if x then on else y
            v='u'+str(len(src))
            src.append(f'read {v} = branch({x},on,{y})');x=v
        src.append(f'prove force(on,1,{x},0)')
    probe=next(r for r in range(widths[0]) if (records[0][0]^records[1<<(b-1)][0])>>r&1)
    src.append('refute covers('+vec('dest'+str(i)for i in range(b-1))+f',gold0c{probe})')
    print(name,L,len(ids),'rows branches',flush=True)
    evaluate(name,src)
gatecheck(load('inputs/core'))
# Encode actual VIEW [0,820) and return slots [820,1376).
a,b,rows=forest(orders()['fast'],1)
circuit('Restore',[(rows[i][0]-clean,rows[i][1],rows[i][2])if i in rows else(Q+a.index(i),511,3) for i in range(view,cap)],[10,9,2])
circuit('Predecessor',[(names[w[:-1]],ord(w[-1])-65)if w else(820,7)for w in F],[10,3])
