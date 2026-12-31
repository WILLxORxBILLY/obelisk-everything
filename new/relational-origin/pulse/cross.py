"""Peer log replay on the new operand path. No peer program is imported."""
from calls import run as rooted
from prices import *
from slack import cube,mul,fail
from collections import Counter
from hashlib import sha256
def blueprint():
    stream=[json.loads(row) for row in Path('peer/requests.jsonl').read_text().splitlines()]
    assert len(stream)==1731
    ledger=[]
    for trace in json.loads(Path('peer/traces.json').read_text()):
        F=tuple(trace['frame']);n=len(F)
        assert F in bank(n)[1:]
        name=trace['name']
        turns=[];changed=0
        for step in trace['steps']:
            for x,y,z,b,noisy in step['queries']:
                key,*rest=stream.pop(0)
                assert [x,y,z,b,noisy]==rest
                expected=dot(product(F,x,y),z)
                bit,raw=rooted(n,(F,x,y,z))
                assert bit==expected==b
                changed+=int(noisy!=bit)
                if not turns and not trace['noise']:save(name+'Call.obl',raw)
                turns.append(raw.count('turn('))
                ledger.append([key,sha256(raw.encode()).hexdigest(),name,x,y,z,bit,noisy,turns[-1]])
        print(name,len(turns),'actual rooted scalar calls',sum(turns),'turns',changed,'recorded flips downstream')
    assert len(ledger)==218
    for F,N in [(bank(6)[2],1080),((7,8,16,35,37,38),433)]:
        errs=0
        for i in range(N):
            key,x,y,z,b,r=stream.pop(0)
            assert dot(product(F,x,y),z)==b
            errs+=int(b!=r)
        print('Numerical cross-check only',N,'peer request values',errs,'recorded flips')
    assert not stream
    save('bridge.jsonl',''.join(json.dumps(r,separators=(',',':'))+'\n'for r in ledger))
def audit():
    hist=Counter()
    for d in range(1024):
        C=cube(d)
        # Stable symmetric calibrated product, full before/after comparison.
        cnt=0;formula=0
        for x in range(64):
            M=mul(C,x)
            cnt+=sum(apply(M,a)!=a for a in (apply(M,y)for y in range(64)))
            formula+=64-(64>>fail(M))
        assert cnt==formula
        hist[cnt]+=1
    assert hist[0]==32 and min(j for j in hist if j)==1728
    print('Rank six ordered reuse failures over 4096 input pairs',sorted(hist.items()))
    for n in [6,8]:
        J,E,U=bank(n)
        assert [dot(product(F,1,2),4)for F in (E,U)]==[0,1]
        assert product(E,17,product(U,17,2))==0!=product(U,17,2)
        for F in [E,U]:
            # A zero substitution can change the physical route without changing a bit
            # of any response at all. Verify the Observer write panels.
            tests=[(15,43),(15,39),(18,58)]if n==6 else [(255,50),(255,49),(255,162),(113,58)]
            wanted=({6:[53,58,18],8:[218,229,211,80]} if F==E else
                    {6:[53,58,29],8:[218,229,211,92]})[n]
            for (x,y),answer in zip(tests,wanted):
                launch=[dot(v,apply(J,y)) for v in F]
                i,j=next((i,j)for i,j in combinations(range(n),2) if launch[i]==launch[j])
                launch[i],launch[j]=launch[j],launch[i]
                assert add(v for k,v in enumerate(F)if launch[k]and dot(v,apply(J,x)))==answer
        print(n,'Observer 40 panel matched after input-dependent equal-bit swaps on both rosters')
        # Clean identity, deliberate wrong matching with exactly the same payload.
        H=history(n,n)
        for F in E,U:
            words=[w[v]for w in H for v in F]
            assert len(words)==len(set(words))
            seq=words+words[:n]
            assert seq[-n]==seq[0] and len(set(seq))==len(words)
        print(n,'oldest row can be substituted at first full-rank wrap, call',len(H)+1)
if __name__=='__main__':
    audit();blueprint()
