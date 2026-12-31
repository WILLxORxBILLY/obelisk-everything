"""Read the cited objects, replay the installed 527-turn source in both directions and check all names."""
import csv,io,hashlib,json,sys,subprocess
from pathlib import Path
def digest(x):return hashlib.sha256(x).hexdigest()
def save(name,data):
    if not isinstance(data,str):data=json.dumps(data,sort_keys=True,separators=(',',':'))+'\n'
    if '--write' in sys.argv:Path(name).write_text(data)
    assert Path(name).read_text()==data,name
E='2b2d9ef66a8a87ebc51878d7e3932691e4f7b202'
O='4c59eeca77d84e0f1a6e1f3b55a60127e6a66467'
B='e847cb5957ee26e426e0e5ac0ec94edfcda7a272'
F='90f2afa34cfa109d911e81cc3acccf91fa9f3b0a'
L='993009ad516667030a48cc6d269b89c801e884bd'
T='f1a0e818ce59a7622b00670573acfe8befa80163'
P='new/entropy-geometric-frontier-20261228/'
def check(repo):
    hashes={}
    def get(rev,file):
        s=rev+':'+file
        b=subprocess.check_output(['git','-C',repo,'show',s])
        hashes[s]=digest(b)
        return b.decode()
    for rev,path,names in [
        (B,'new/blueprint-transport/','REPORT-19.md machine.py length/README.md'),
        (O,'new/relational-origin/','MARKED.md REPORT-54.md REPORT-55.md REPORT-56.md REPORT-57.md'),
        (F,'framework-20261223/','SHARED.md'),
        (L,'obl-20261223/','WORDS.md OBL.md obl/51-Futures.obl obl/54-Copy.obl checks/ManyQuestions.lean'),
        (T,'framework-20261223/checks/turok/obl/','Common_1_Source.obl Common_2_Dim4.obl Common_3_Both.obl Common_4_Repair.obl Common_5_Next.obl'),
        (E,P+'marked/','README.md Closure.md Descent.md Geometry.md Service.md Bridge.md Arc.md descent.py pullback.py'),
        ('0adea8ee8430301615be50b533c85650a8c6545b','new/fork-beal/after/normal/','REPORT.md CONTEXT.md PACKED.md'),
        ('5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d','1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/','D7/text.md D6/text.md F18/text.md F22/text.md')]:
        for name in names.split():get(rev,path+name)
    m=json.loads(get(E,P+'cycle/native/words.json'))
    w=m['words'][0]
    assert (w['mode'],w['d'],w['r'])==('alternating',266,265)
    n=w['d'];mask=(1<<n)-1
    def dual(x):
        y=((x&mask)<<n)^((x>>n)&mask)
        y^=((x&4095).bit_count()%2)<<(2*n)
        y^=4095*((x>>(2*n))&1)
        y^=((x>>(2*n+1))&1)<<(2*n+2)
        y^=((x>>(2*n+2))&1)<<(2*n+1)
        return y
    word=[(int(a,16),dual(int(a,16))) for a in w['actors']]
    assert len(word)==527
    rows=list(csv.DictReader(io.StringIO(get(E,P+'marked/packet.csv'))))
    old={(int(x['name']),int(x['rank'])):(int(x['sign']),int(x['count'])) for x in
        csv.DictReader(io.StringIO(get(E,P+'signed/atlas/partition1.csv')))}
    assert len(old)==len(rows)==4382 and sum(int(r['weight']) for r in rows)==150528
    for r in rows:
        assert old[int(r['name']),int(r['raw_rank'])]==(int(r['original']),int(r['weight']))
    assert [(int(r['four_slide']),int(r['weight'])) for r in rows[:286]]==[(1,512)]*269+[(-1,512)]*17
    for j,start in enumerate(w['initial']):
        cycle=[]
        a=int(start,16)
        for i in range(512):
            cycle.append(a)
            for v,b in word:
                if (a&b).bit_count()&1:a^=v
        assert a==cycle[0] and len(set(cycle))==512
        for prev in reversed(cycle):
            for v,b in reversed(word):
                if (a&b).bit_count()&1:a^=v
            assert a==prev
        s=[(x&4095).bit_count()&1 for x in cycle]
        assert ''.join(map(str,s))==m['trace']
        def taps(i,slots):return sum(s[(i+k)%512]<<l for l,k in enumerate(slots))
        X=[taps(i,[0,4,2,8,6,10]) for i in range(512)]
        windows=[taps(i,range(9)) for i in range(512)]
        assert len(set(windows))==512
        for i,raw in enumerate(rows[286+j*512:286+(j+1)*512]):
            u=cycle[i]&4095
            r={k:int(v) for k,v in raw.items()}
            assert (r['leaves'],r['name'],r['phase'],r['raw_rank'],r['X6'],r['four_slide'])==(
                u,286+j,i,windows[i],X[i],(-1)**((51&X[i]).bit_count()%2))
    assert j==7
    C=json.loads(get(E,P+'marked/descent.json'))
    save('origin.json',dict(trace=m['trace'],X=X,records=C['records'],cycles=C['orbits']))
    save('objects.json',hashes)
    print(len(hashes),'pinned objects, 4382 aligned rows, 150528 units, 8 x 512 x 527 forward + reverse')
    print('trace',digest(m['trace'].encode()),'chart words',len(set(X)))
if __name__=='__main__':check(sys.argv[1])
