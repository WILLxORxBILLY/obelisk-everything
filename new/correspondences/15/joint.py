"""Exhaustive unlabelled inverse, including interruption, stationary refusal and bad inverse actors."""
import os,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from core import *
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
