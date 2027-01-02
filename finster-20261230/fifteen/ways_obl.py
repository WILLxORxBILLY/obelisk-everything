"""writes ways.obl : the two or four ways, natively.  In obelisk-lang: compare = same/other, other(x, y) = the meaning of both together."""
five=list('abcde'); seven=['p%d'%i for i in range(1,8)]; out=['r']; P=five+seven+out; n=len(P); ix={p:i for i,p in enumerate(P)}
M=[[0]*n for _ in P]
for grp in (five,seven):
    for x in grp:
        for y in grp:
            if x!=y: M[ix[x]][ix[y]]=1
for x in ('p1','p3'): M[ix['r']][ix[x]]=M[ix[x]][ix['r']]=1
L=["# Two or four ways. Five things a to e, each two other to each other. Seven things p1 to p7, each two other to each other. r stands outside: it is other to p1 and p3 only.",
"# 1 to 3 (five): a, b and c together compare as d and e together: nothing is beyond a way and a turn. All five together are silent to each. Four together block four ways and leave the fifth.",
"# 4 to 9 (seven): three meanings of four, silent to each other (4 to 6), block p1 to p4 (7), p5 and p6 (8), and p7 (9). No way is left.",
"# 10 (seven): p1, p2 and p3 together do not compare as p4 and p5 together: there is something beyond.",
"# 11 to 13: such a meaning is never made, but it is how r has been turned. p1 with p2 is other to r (11), p3 with p4 is other to what comes of it (12), and the thing made then differs from r just for p1 to p4 (13)."]
L+=['model Ways {','  port [%s]'%', '.join(P),'  compare = [%s]'%', '.join('['+','.join(map(str,r))+']' for r in M),'}']
L+=['case five = [%s]'%', '.join(five),'case seven = [%s]'%', '.join(seven),'case four = [a, b, c, d]','case last = [e]','case f1 = [p1, p2, p3, p4]','case f2 = [p5, p6]','case f3 = [p7]','case s2 = [p1, p2, p5, p6]','case rr = [r]']
L+=['read z1 = [0]','read z2 = [0, 0]','read z4 = [0, 0, 0, 0]','read z5 = [0, 0, 0, 0, 0]','read z7 = [0, 0, 0, 0, 0, 0, 0]']
S='other(other(%s, %s), other(%s, %s))'; s1=S%('p1','p2','p3','p4'); s2=S%('p1','p2','p5','p6'); s3=S%('p1','p3','p5','p7'); k=0; J=0
def j(expr,z,word='prove'):
    global J; J+=1; L.append('read d%d = %s'%(J,expr)); L.append('%s force(%s, 0, d%d, 0)'%(word,z,J))
j('other(compare(other(other(a, b), c), five), compare(other(d, e), five))','z5')
j('compare(other(%s, e), five)'%(S%('a','b','c','d')),'z5')
j('other(compare(%s, four), [1, 1, 1, 1])'%(S%('a','b','c','d')),'z4'); 
j('compare(%s, last)'%(S%('a','b','c','d')),'z1')
def sil(x,ys):  # x silent to the sum of ys: the four answers add up to nothing
    return 'other(other(compare(%s, [%s]), compare(%s, [%s])), other(compare(%s, [%s]), compare(%s, [%s])))'%(x,ys[0],x,ys[1],x,ys[2],x,ys[3])
L+=['case q%d = [p%d]'%(i,i) for i in range(1,8)]
def sil(x,ys): return 'other(other(compare(%s, q%d), compare(%s, q%d)), other(compare(%s, q%d), compare(%s, q%d)))'%(x,ys[0],x,ys[1],x,ys[2],x,ys[3])
j(sil(s1,(1,2,5,6)),'z1'); j(sil(s1,(1,3,5,7)),'z1'); j(sil(s2,(1,3,5,7)),'z1')
j('other(compare(%s, f1), [1, 1, 1, 1])'%s1,'z4'); j('other(compare(%s, f2), [1, 1])'%s2,'z2'); j('other(compare(%s, f3), [1])'%s3,'z1')
j('other(compare(other(other(p1, p2), p3), seven), compare(other(p4, p5), seven))','z7','refute')
j('other(compare(other(p1, p2), rr), [1])','z1')
j('other(other(compare(other(p3, p4), rr), other(compare(other(p3, p4), q1), compare(other(p3, p4), q2))), [1])','z1')
j('other(other(compare(r, seven), compare(other(other(p3, p4), other(other(p1, p2), r)), seven)), [1, 1, 1, 1, 0, 0, 0])','z7')
open('ways.obl','w').write('\n'.join(L)+'\n'); print('judgments',J)
