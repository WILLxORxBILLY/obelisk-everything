"""Evaluate the walk programs Mirror.obl and Oriented.obl (3-studies/memory-and-records/standing-3e80) with my own
semantics of the core words (Dec 24): other = XOR of profiles, turn(a,x) = x + B(a,x) a with B from the model's compare
table, covers(zero, gap) = the gap profile is zero. The .obl files are read as text and parsed; they are not executed."""
import re, os, sys
base=os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','..','3-studies','memory-and-records','standing-3e80')
def evaluate(fname):
    txt=open(os.path.join(base,fname)).read()
    m=re.search(r'compare = (\[\[.*?\]\])\s*\n',txt); M=eval(m.group(1))
    ports=re.search(r'port \[([^\]]*)\]',txt).group(1).replace(' ','').split(',')
    n=len(ports); val={p:1<<i for i,p in enumerate(ports)}
    assert all(M[i][j]==M[j][i] for i in range(n) for j in range(n)) and all(M[i][i]==0 for i in range(n))
    def Bf(x,y): return sum(((x>>i)&1)&((y>>j)&1) for i in range(n) for j in range(n) if M[i][j])%2
    def ev(e):
        e=e.strip()
        if e in val: return val[e]
        mo=re.fullmatch(r'other\((.*)\)',e)
        if mo:
            body=mo.group(1); depth=0
            for k,ch in enumerate(body):
                if ch=='(': depth+=1
                elif ch==')': depth-=1
                elif ch==',' and depth==0: return ev(body[:k])^ev(body[k+1:])
        raise ValueError(e)
    seq=[]; inactive=0; gaps_ok=True; actors=[]
    for line in txt.split('\n'):
        line=line.strip()
        mo=re.fullmatch(r'(\w+) = other\((.*)\)',line)
        if mo and not line.startswith('read'): val[mo.group(1)]=ev('other('+mo.group(2)+')'); continue
        mo=re.fullmatch(r'(\w+) = turn\((.*), (\w+)\)',line)
        if mo:
            a=ev(mo.group(2)); x=val[mo.group(3)]
            if not Bf(a,x): inactive+=1
            val[mo.group(1)]=x^(a if Bf(a,x) else 0); seq.append(val[mo.group(1)]); actors.append('J' if a==(val['A']|val['H']) else mo.group(2)); continue
        mo=re.fullmatch(r'read (\w+) = other\((\w+),(.*)\)',line)
        if mo: val[mo.group(1)]=val[mo.group(2)]^ev(mo.group(3)); continue
        mo=re.fullmatch(r'prove covers\(zero,(\w+)\)',line)
        if mo: gaps_ok&= val[mo.group(1)]==0
    return val,seq,inactive,gaps_ok,actors,n
for f in ('Oriented.obl','Mirror.obl'):
    val,seq,inactive,gaps_ok,actors,n=evaluate(f)
    start=val.get('start')
    closed=seq[-1]==start if seq else False
    cyc=seq if closed else seq
    rev=lambda x:int(format(x,'0%db'%n)[::-1],2)
    L=len(seq); half=L//2
    equiv=L%2==0 and all(seq[(k+half)%L]==rev(seq[k]) for k in range(L))
    print(f"{f}: {L} turns, {inactive} inactive, every prove covers(zero,gap) holds: {gaps_ok}, returns to start: {closed}, "
          f"distinct profiles {len(set(seq))} of {2**n-1}, zero visited: {0 in seq}, J uses {actors.count('J')}, "
          f"half-period shift equals reversal: {equiv}")
val,seq,inactive,gaps_ok,actors,n=evaluate('Mirror.obl')
cyc=[val['start']]+seq[:-1]                     # positions 0..295 starting at A
bitf=lambda v,i:(v>>i)&1
b=lambda x,a:bitf(a,2)^bitf(a,4)^bitf(a,6)^(bitf(a,0)&bitf(x,1))
pairs=[(cyc[k],b(cyc[k],cyc[k]^cyc[k-1])) for k in range(len(cyc))]
print("Mirror.obl: starts at A:",cyc[0]==val['A'],"| position 148 is H:",cyc[148]==val['H'],
      "| every (profile, arrival bit) pair occurs exactly once:",len(set(pairs))==len(pairs),
      "| pairs:",len(pairs),"distinct:",len(set(pairs)))
