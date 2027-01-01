"""Exhaustive unlabelled inverse, including interruption, stationary refusal and bad inverse actors."""
import os,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from panels import *
def grade(u):return reduce(xor,(H[int(i)] for i in u if i!='4'),128)
def language(n=44):
 D={}
 for w,p in words():
    if n==2 and label(w) not in ('ABCDDABC','ABCDDCBA'):continue
    if n==16 and len(set(w[:4]))<4:continue
    s=''.join(map(str,w))
    D[s[:4]+'4'+s[4:]]=p
 assert len(D)==n
 return D
def compile0(n=44):
 D=language(n)
 F={}
 for w,s in D.items():
    for j in range(10):F.setdefault(w[:j],[]).append((w[j:],s))
 ids={};q={};count=Counter()
 for u in sorted(F,key=lambda u:(len(u),u)):
    key=(grade(u),tuple(sorted(F[u])))
    q[u]=ids.setdefault(key,len(ids));count[q[u]]+=1
 pred={};succ={}
 for u,h in q.items():
    if not u:continue
    p,a=q[u[:-1]],int(u[-1])
    assert pred.setdefault((h,a),p)==p and succ.setdefault((p,a),h)==h
 off={};prefix={};forward={};back={};sizes=Counter()
 for g,r in ids:
    h=ids[g,r];prefix[h]=sizes[g];sizes[g]+=count[h]
    j=0
    for a in range(5):
        if (h,a) in pred:
            p=pred[h,a];off[p,a]=j;j+=count[p]
    assert j==count[h] or h==0
 code={'':(128,0)}
 for u,h in q.items():
    if not u:continue
    a=int(u[-1]);p=q[u[:-1]];src=code[u[:-1]]
    dst=grade(u),prefix[h]+off[p,a]+src[1]-prefix[p]
    assert dst not in back and (src,a) not in forward
    forward[src,a]=dst;back[dst]=(src,a);code[u]=dst
 assert len(back)+1==len(code)==len(set(code.values()))
 for u,c in code.items():
    v=[];j=c
    while j in back:
        j,a=back[j];v.append(str(a))
    assert j==(128,0) and ''.join(v[::-1])==u
 stats=[n,len(q),len(ids),len(succ),max(count.values()),max(sizes.values()),sizes[128]]
 if n==44:assert stats==[44,231,85,116,28,59,59]
 return stats,code,forward,back
def test():
 for n in [2,16,44]:
    stats,code,F,R=compile0(n);print('monitor',stats)
 stats,code,F,R=compile0()
 N0=0;late=0
 for tag,k,bad in product(tags,range(8),range(2)):
    p=prepare(tag,k,bad);edges=p['edges']
    V=enter(tag,0);S=[grades(V).index(h) for h in H]
    for a,c in edges:born(V,a,c)
    for row,(u,dst) in enumerate(code.items()):
        m=(row*71+13*k+bad)%256
        start=enter(tag,m)
        for a,c in edges:born(start,a,c)
        V=start[:];carry=pre(V,p);pos=(128,0)
        for l in u:
            a=int(l)
            if a!=4:move(V,S[a],7)
            else:assert not hit(V[S[4]],V[7])
            pos=F[pos,a]
            assert pos[0]==V[7]&255
        assert pos==dst
        for fault,err in p['lookup'].values():
            # err denotes independent sign discrepancy from the faithful prefix.
            W=V[:];c=carry
            W[7]^=err<<8
            if fault>=0:W[fault]^=256
            if fault<-1:c^=1<<(-2-fault)
            # No word or reverse label is available to this loop.
            j=pos;emitted=[];odd=0
            while j in R:
                j,a=R[j];emitted.append(a)
                if a!=4:move(W,S[a],7,True);odd^=1<<S[a]
                else:assert not hit(W[S[4]],W[7])
                assert j[0]==W[7]&255
            assert j==(128,0)
            syndrome=read(W,p,c)
            x,t=p['lookup'][syndrome]
            # reconstruct the original intervention from the transported one
            d=t^int(x>=0 and (odd>>x)&1)
            assert (x,d)==(fault,err)
            if x>=0:W[x]^=256
            if x<-1:c^=1<<(-2-x)
            W[7]^=t<<8
            assert W==start and c==pre(W,p)
            for a,b0 in reversed(edges):close(W,a,b0)
            exitbank(tag,W)
            assert W==roots(tag,m)
            assert ''.join(map(str,emitted[::-1]))==u
            N0+=1
            if d!=t:late+=1
            if len(u)==9:
                assert not odd and V[7]^start[7]==language0[u]<<8
 print('PASS cases / changed target discrepancy after actual inverse',N0,late)
if __name__=='__main__':
 language0=language()
 test()
