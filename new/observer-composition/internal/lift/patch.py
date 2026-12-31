"""Complete the *actual* four successful polar probes by the pivot hit and seven more."""
from minus import *
import random,sys
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/'receipt/law'))
import check
P=Path(__file__).resolve().parent
forms=check.laws(4)
extra={}
for a,b in combinations(range(1,64),2):extra.setdefault(check.wedge(6,a,b),(a,b))
rng=random.Random(324)
def branches(table,W):
    for m in W:
        j=0;hits=[];charged=[]
        while j>=0:
            x,y,l,r=table[j]
            ans=bit(m,(x,y))
            if ans and y:hits.append((x,y))
            charged.append((x,y,ans));j=r if ans else l
        assert j==-1 and len(hits)==4 and len(charged)<=11
        yield m,tuple(sorted(hits)),charged
def run():
    V=check.nd(6)
    rows=[]
    for name,path,wsize in [('plus',P.parent/'game/policy.json',6),('minus',P/'minus.json',10)]:
        T=json.loads(path.read_text())
        W=[h for h in range(1024) if sum(dot(h,role(z)) for z in E)==wsize]
        assert len(W)==(280 if wsize==6 else 168)
        good={}
        lengths=Counter()
        for m,C,probes in branches(T,W):
            lengths[len(probes)]+=1
            if C in good:continue
            B=check.form(4,m>>4)
            assert [h for h in forms if all(check.form(4,h)(x,y) for x,y in C)]==[m>>4]
            h=sum((B(x,y)^int(x==16 and y==32))<<i for i,(x,y) in enumerate(check.coords(6)))
            D=V
            for x,y in C+((16,32),):D&=check.bitset(6,check.wedge(6,x,y))
            assert D&(1<<h)
            choices=[p for p in extra if check.dot(h,p)]
            for trial in range(5000):
                add=rng.sample(choices,7);U=D
                for p in add:U&=check.bitset(6,p)
                if U.bit_count()==1:
                    good[C]=[extra[p] for p in add]
                    rows.append([name,m>>4,C,good[C]])
                    break
            else:raise AssertionError((C,m,D.bit_count()))
        print(name,len(good),'patches',sorted(lengths.items()))
    (P/'patches.json').write_text(json.dumps(rows,separators=(',',':'))+'\n')
if __name__=='__main__':run()
