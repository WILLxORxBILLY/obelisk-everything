"""Original compiler, separate expression evaluator, destination-only traversal."""
from pathlib import Path
import csv,sys,os,subprocess,hashlib,re,json,runpy,tempfile
from collections import defaultdict
from fractions import Fraction
os.chdir(Path(__file__).resolve().parent)
assert __debug__
mod=runpy.run_path('build.py')
base=mod['base'];H=base['H']
P=mod['P'];G=mod['G'];routes=mod['routes']
A=mod['A'];sid=mod['sid'];z=mod['z']
def nat(v):return sum(x<<j for j,x in enumerate(v))
def cgrade(v):return 1<<v['id']if v['kind']=='port'else v['coord']
def native(text,ok=()):
    f.write_text(text)
    r=subprocess.run([Path(os.environ['WORKDIR'])/'verified/target/debug/obelisk-lang','run',f],cwd=p,capture_output=True)
    assert r.returncode==(2 if ok else 0),r.stderr
    d=json.loads(r.stdout)['payload']
    assert d['input']['source_sha256']==hashlib.sha256(text.encode()).hexdigest()
    ans=d['result'];J=ans['judgments']
    assert [a['index']for a in J if not a['satisfied']]==list(ok)
    return ans['values'],len(J)
def program(name,t):
    text=Path(name+'.obl').read_text()
    assert text=='\n'.join(t.s)+'\n'
    env,n=native(text)
    Q=Prog(text);ans=Q.run()
    assert len(ans)==n and all(x[2]for x in ans)
    for k,x in t.G.items():assert nat(Q.env[k][1])==cgrade(env[k])==x
    for k,(x,r) in t.S.items():
        a,b,c=Q.env[k][1]
        for j,k0,col in [('x',a,'X'),('z',b,'Z')]:
            assert nat(k0)==int(env[k][j][::-1],2)==base[col][x]
        assert c==2*r==env[k]['phase']
    cols=0
    for k,(kind,v)in Q.env.items():
        if kind in ('col','num'):
            assert env[k]==v
            cols+=int(kind=='col')
    # Reverse the verdict sought for each claim. Every claim must now fail.
    reverse=re.sub('^(prove|refute) ',lambda m:'prove 'if m[1]=='refute'else 'refute ',text,flags=re.M)
    revn,rc=native(reverse,range(n))
    assert rc==n and revn==env
    res=Prog(reverse).run()
    assert len(res)==n and not any(x[2]for x in res)
    print(name,'both evaluators checked',len(t.G),'grades',len(t.S),'words',cols,'columns',n,'judgments and all flipped verdicts')
    return env,text
with tempfile.TemporaryDirectory(dir=os.getenv('WORKDIR'))as td:
    p=Path(td);f=p/'read.obl'
    for line in Path('pins.txt').read_text().splitlines():
        name,h=line.split();d=subprocess.check_output(['git','show',name])
        assert hashlib.sha256(d).hexdigest()==h
        if name.endswith('obl_eval2.py'):
            (p/'eval.py').write_bytes(d)
            Prog=runpy.run_path(str(p/'eval.py'))['Prog']
        if '/new/' in name or ':new/entropy-'in name:
            rel=name.split('entropy-geometric-frontier-20261228/')[-1]
            if rel!=name:assert d==(Path('../..')/rel).read_bytes()
    V,text=program('Undo',mod['prefix']())
    # Use evaluated inverse columns in order. The destination grade plus
    # local index is the whole key. Prefix IDs and depths are unnecessary.
    inverse={}
    for j in range(230):
        after=tuple(V['post'+str(i)][j]for i in range(14))
        source=tuple(V['decoded'+str(i)][j]for i in range(17))
        inverse[after]=source[:14],nat(source[14:])
        assert after==sid(P[j+1])
        assert V['chargeE'][j]==V['chargeU'][j]==z(P[j+1])
    assert len(inverse)==230 and sid('')not in inverse
    def rewind(state):
        word=''
        while state!=sid(''):
            state,a=inverse[state]
            word=A[a]+word
            assert len(word)<=9
        return word
    assert [rewind(sid(u))for u in P]==P
    # The product interpretation is unchanged if a silent write is omitted
    # but the supplied comparison and selected data row are left intact.
    skipped,n=re.subn(r'^(g\d{3}) = turn\(g13,(g\d+)\)$',r'\1 = \2',text,count=1,flags=re.M)
    assert n==1 and native(skipped)[0]==V
    assert 'word w17 = enact(w9,w16)' in text
    bad=text.replace('word w17 = enact(w9,w16)','word w17 = enact(w16,w9)')
    x,_=native(bad,[0])
    assert all(a!=b for a,b in zip(x['chargeE'],V['chargeE']))
    print('All 231 prefixes inverted. Omitted silent write invisible. Reversed E child flips all 230 E charges.')
    packet,codes=mod['packet']()
    v,_=program('Packet',packet)
    data=json.loads(Path('packet.json').read_text())
    raw=list(csv.DictReader(open('../../marked/packet.csv')))
    for i,r in enumerate(raw):
        assert v['gateE'][i]==v['gateU'][i]==int(r['four_slide']=='-1')
        assert v['original'][i]==int(r['original']=='-1')
    n=0
    for h in range(10):
        def state(i):return tuple(v['cut'+str(h)+'b'+str(j)][i]for j in range(14))
        assert not any(any(state(i))for i in range(286))
        for a in range(8):
            bucket=defaultdict(lambda:[0,0])
            for j in range(512):
                i=286+512*a+j
                u=rewind(state(i))
                assert u==routes[codes[j]][:h]
                for k,ch in enumerate(u):
                    assert nat(v['letter'+str(k)+'b'+str(bit)][i]for bit in range(3))==A.index(ch)
                bucket[state(i)][v['gateE'][i]]+=1
                n+=1
            assert sorted(bucket.values())==data['cuts'][h][2]['cells']
            U=sum(Fraction(a*b,128*(a+b))for a,b in bucket.values())
            assert str(U)==data['cuts'][h][2]['U']
    print(n,'decoded active cuts. All addresses match stated F09 fibres and four-slide signs. Inactive rows preserved.')
