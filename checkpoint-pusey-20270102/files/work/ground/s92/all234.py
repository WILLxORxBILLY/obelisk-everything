import re
S='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s234/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
s=open(S+'AllOfIt.lean',encoding='utf8').read()
s=r(s,"show (1 : ZMod 2) + 1 = 0 from rfl] at e\n    exact e\n","show (1 : ZMod 2) + 1 = 0 from rfl] at e\n    have k : a + b + b = b := by rw [e, zero_add]\n    rwa [add_assoc, twice, add_zero] at k\n")
open('checks/AllOfIt.lean','w',encoding='utf8').write(s)
p=open('checks/ThreeWaysScan.py',encoding='utf8').read()
i=p.index("def mutual2("); j=p.index("def fit(")
p=p[:i]+'''def whole(G,V):
    """all of it: every thing at a place is turned at one beat by all that are other to it there. By odd and even a meaning that is there twice turns nothing. So the odd ones turn all the rest, if they are silent to each other; if two of them are other, nothing happens"""
    F,perm,m=rules(G,V); N=len(V); P=1<<np.arange(N); s=np.arange(1<<N); on=((s[:,None]>>np.arange(N))&1).astype(np.int16); often=on[:,:m]+on[:,m:]; odd=often==1; O=F[:m,:m]%2; calm=np.einsum('si,ij,sj->s',odd.astype(int),O,odd.astype(int))==0; out=s.copy()
    for w in range(m): b=(out[:,None]>>np.arange(N))&1; out=np.where(calm&odd[:,w],(b*P[perm[w]]).sum(1),out)
    return on,s,out,calm,odd,often
'''+p[j:]
p=p.replace("mutual2","whole").replace("in twos","all of it")
p=r(p,'''Two forms. In twos: only if each meaning other to w is there twice or not at all; that reads no sign. In balance: only if the others weigh nothing by the form; that reads signs. In both: a state gives way to another only if that is its one end, and it is the one end of that other. So the act is its own way back.''','''Two forms. All of it: every thing there turns all its others at one beat; what is there twice turns nothing, so the odd ones turn, and if two of these are other nothing happens; that reads no sign. In balance: one thing turns, only if its others weigh nothing by the form; that reads signs; a state gives way to another only if that is its one end, and it is the one end of that other.''') if "Two forms. In twos" in p else p.replace("Two forms. All of it: only if each meaning other to w is there twice or not at all; that reads no sign. In balance: only if the others weigh nothing by the form; that reads signs. In both: a state gives way to another only if that is its one end, and it is the one end of that other. So the act is its own way back.","Two forms. All of it: every thing there turns all its others at one beat; what is there twice turns nothing, so the odd ones turn, and if two of these are other nothing happens; that reads no sign. In balance: one thing turns, only if its others weigh nothing by the form; that reads signs; a state gives way to another only if that is its one end, and it is the one end of that other.")
p=p.replace("the act all of it takes the one end","the act (all of it) takes the one end")
open('checks/ThreeWaysScan.py','w',encoding='utf8').write(p)
