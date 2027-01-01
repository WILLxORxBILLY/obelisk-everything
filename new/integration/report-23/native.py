"""Generate actual dictionary terms on the exact contraction and signed word model."""
from service import *
import hashlib,os,tempfile,subprocess
def vec(it):return '['+','.join(map(str,it))+']'
def emit():
 src=['model Junction { port '+vec('p'+str(i)for i in range(8))+' compare = '+vec(M)+' }',
      'oneW = word("IIII")','negW = word("-IIII")']
 def let(x):
    a='n'+str(len(src));src.append(a+' = '+x);return a
 def other(a,b):return let('other('+a+','+b+')')
 def prod(a,b):return let('enact('+a+','+b+')')
 def inverse(a):return prod(a,'"inv"')
 def sign(a):return prod(a,'"sign"')
 def grade(n):return reduce(other,['p'+str(i)for i in range(8)if n>>i&1])
 def signed(n):
    a=''.join('IXZJ'[B(n,r)+2*B(n,p)]for p,r in pairs)
    return let('word("'+a+'")')
 def compare(a,b):return let('compare(['+a+'],['+b+'])')
 checks=defaultdict(list)
 def check(t,x,b=0):checks[t].append((x,b))
 def expect(a,b):
    check('closure',sign(prod(inverse(a),b)))
 for tag in [0,1]:
    raw=begin(dict(tag='EU'[tag],h=67))[:8]
    v=list(map(grade,raw));w=list(map(signed,raw))
    g0=v[:];s0=w[:]
    check('birth',compare(v[0],v[1]),1)
    v.append(other(v[0],v[1]));w.append(prod(w[0],w[1]))
    def step(i,j,back=False,silent=False,miss=False):
        bit=compare(v[i],v[j]);check('silent'if silent else 'refusal'if miss else 'hit',bit,int(not silent and not miss))
        v[j]=other(v[j],v[i])if silent else let('turn('+v[i]+','+v[j]+')')
        actor=inverse(w[i])if back else w[i]
        w[j]=prod(w[j],actor if silent else let('read([oneW,'+actor+'],'+bit+')'))
    step(6,8,silent=True)
    for i,j in ops[tag]:step(i,j)
    a=O[tag].index(36);check('birth',compare(v[7],v[a]),1)
    witness=prod(w[7],w[a]);start=w[7]
    for h in W[2:4]:
        for i in numbers(h['w'][:4]+'E'+h['w'][4:]):step(O[tag].index(H[i]),7,miss=i==4)
        faithful=w[7]
        for fault in [1,0]:
            x=prod(faithful,'negW')if fault else faithful
            r=sign(prod(inverse(witness),prod(x,w[a])))
            check('relative',r,h['p']^fault)
            check('temporal',other(sign(start),sign(x)),h['p']^fault)
            w[7]=prod(x,let('read([oneW,negW],'+r+')'))
            expect(witness,prod(w[7],w[a]));expect(start,w[7])
    for i,j in ops[tag][::-1]:step(i,j,True)
    step(6,8,True,True);expect(w[-1],prod(w[0],w[1]))
    for d,e,f,g in zip(g0,v,s0,w):
        expect(f,g)
        for k in range(8):check('grade',compare(other(d,e),'p'+str(k)))
 for z in Z0:
    for seq,desired in [('AA',q(z)),('ABCABC',1^q(z)),('ABCDDABC',1)]:
        x=signed(128);t=x
        for i in numbers(seq):x=prod(x,signed(H[i]^z))
        check('tariff',sign(prod(inverse(t),x)),desired)
 for label,items in checks.items():
    x,b=zip(*items)
    src.append('read '+label+' = '+vec(x))
    src.append('read '+label+'Expected = '+vec(b))
    src.append('read '+label+'Ones = '+vec([1]*len(x)))
 # grade and occurrence indistinguishability fixtures are supplied columns.
 src+=['read visible = [0,0,0,0]','read did = [1,1,1,0]','read fresh = [1,0,1,0]','read actual = [0,0,1,0]']
 for label in checks:
    src.append('prove force('+label+'Ones,1,other('+label+','+label+'Expected),0)')
 src+=['refute covers([visible,actual],did)','refute covers([visible,did,actual],fresh)','refute covers([visible,did,fresh],actual)']
 return '\n'.join(src)+'\n'
def run(file,src):
    path=Path(file)
    if '--write' in sys.argv:path.write_text(src)
    assert path.read_text()==src
    lines=src.splitlines(True);idx=[k for k,a in enumerate(lines)if a.startswith(('prove ','refute '))]
    print(file,hashlib.sha256(src.encode()).hexdigest(),len(idx),'judgments',flush=True)
    with tempfile.TemporaryDirectory() as d:
        for j in range(-1,len(idx)):
            a=lines[:];p=path
            if j>=0:
                i=idx[j];term,tail=a[i].split(' ',1)
                a[i]=('refute 'if term=='prove'else 'prove ')+tail
                p=Path(d)/'Control.obl';p.write_text(''.join(a))
            res=subprocess.run([os.environ['OBELISK'],'run',str(p)],capture_output=True)
            assert res.returncode==(0 if j<0 else 2),(res.stderr[:400],res.stdout[-450:])
            z=json.loads(res.stdout)['payload'];assert z['input']['source_sha256']==hashlib.sha256(p.read_bytes()).hexdigest()
            v=z['result']['judgments']
            assert len(v)==len(idx)and [x['index']for x in v if not x['satisfied']]==([]if j<0 else[j])
            print('original' if j<0 else 'reverse '+str(j),'exit',res.returncode,flush=True)
if __name__=='__main__':run('Junction.obl',emit())
