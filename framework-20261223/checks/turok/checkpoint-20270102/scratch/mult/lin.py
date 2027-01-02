"""Linear test mod p on the stage-2 fingerprints.  Within each pattern: rank of the variation (Y - Y0), as codes are added.
Across: is Y0(second) - Y0(first) in the span of both variations?  If not: no weighted average (weights summing to 1) of
codes of one pattern has the same stage-2 tables as one of the other: a linear obstruction for these codes.
Also: any two codes, one of each pattern, with equal fingerprints."""
import json
p=(1<<61)-1
rows=[json.loads(l) for l in open('fps.jsonl')]
P1,P2='d4^4 d8^2 d10','d6^4 e7^2'
Y={q:[r['fp'] for r in rows if r['pattern']==q] for q in (P1,P2)}
def rank(vs):
    basis=[]  # (pivot, vector)
    for v in vs:
        v=[x%p for x in v]
        for piv,b in basis:
            if v[piv]: c=v[piv]; v=[(x-c*y)%p for x,y in zip(v,b)]
        nz=next((i for i,x in enumerate(v) if x),None)
        if nz is not None:
            inv=pow(v[nz],p-2,p); v=[x*inv%p for x in v]
            basis=[(pv,[(x-b[nz]*y)%p for x,y in zip(b,v)]) for pv,b in basis]+[(nz,v)]
    return len(basis)
var={q:[[(a-b)%p for a,b in zip(y,Y[q][0])] for y in Y[q][1:]] for q in Y}
for q in Y:
    print('%-15s codes %d; rank of the variation after 10, 20, 40, all codes: %s'%(q,len(Y[q]),[rank(var[q][:n]) for n in (9,19,39,len(var[q]))]))
both=var[P1]+var[P2]; d=[(a-b)%p for a,b in zip(Y[P2][0],Y[P1][0])]
r0=rank(both); r1=rank(both+[d])
print('rank of both variations together: %d (fingerprint length %d)'%(r0,len(d)))
print('difference between the patterns inside that span: %s'%(r1==r0))
same=[(a['A8'],a['t']) for a in rows if a['pattern']==P1 for b in rows if b['pattern']==P2 and a['fp']==b['fp']]
print('code pairs (one of each pattern) with equal stage-2 fingerprints: %d'%len(same))
# the new pair (first code of each pattern): equal?
print('the new pair has equal fingerprints: %s'%(Y[P1][0]==Y[P2][0]))
