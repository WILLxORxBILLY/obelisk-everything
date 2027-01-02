# writes quiet.obl. x and y, silent to themselves, and at least one of them other to the other. c is what they make; a silent maker changes nothing, on both sides. `last`: what the rule gives when both makers are other. What is c to itself?
P=[(xy,yx,last) for xy in (0,1) for yx in (0,1) for last in (0,1) if xy or yx]
def cc(xy,yx,last):
    xc=xy; yc=yx                 # x is silent to x, so x is to c what x is to y; y is silent to y, so y is to c what y is to x
    return yc if xc==0 else xc if yc==0 else last
b=lambda v:'['+', '.join('bit(%d)'%i for i in v)+']'
C=[cc(*p) for p in P]; k=[]
for v in C:
    if v not in k: k.append(v)
out=['# Written by quietobl.py. x and y make c. Neither is other to itself; at least one is other to the other. A silent maker changes nothing, whichever way one asks. The six cases: x to y, y to x, and `last`, what the rule gives when both makers are other.',
'model Pair {','  port [x, y]','  compare = [[0, 1], [1, 0]]','}','read x_to_y = '+b(p[0] for p in P),'read y_to_x = '+b(p[1] for p in P),'read last = '+b(p[2] for p in P),'read c_to_c = '+b(C),
'# if c is not other to itself, then each of the two is other to the other, and the last place is no: one case of the six']
out+=['prove force([c_to_c], %d, x_to_y, 1)'%k.index(0),'prove force([c_to_c], %d, y_to_x, 1)'%k.index(0),'prove force([c_to_c], %d, last, 0)'%k.index(0),'# if c may be other to itself, nothing is told','prove force([c_to_c], %d, y_to_x, "free")'%k.index(1),'prove force([c_to_c], %d, last, "free")'%k.index(1)]
open('quiet.obl','w').write('\n'.join(out)+'\n'); print(len(P),'cases; c silent to itself in',[p for p,c in zip(P,C) if not c])
