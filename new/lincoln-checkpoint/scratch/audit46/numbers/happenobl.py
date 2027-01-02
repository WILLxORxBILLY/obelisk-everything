# writes happen.obl. Cases: a world in which m acts have happened so far and s acts happen in all (m <= s <= 3). Kept: any record of what has happened. Asked: does another act happen?
S=3; C=[(m,s) for s in range(S+1) for m in range(s+1)]
b=lambda f:'['+', '.join('bit(%d)'%f(m,s) for m,s in C)+']'
lab={}
for m,s in C: lab.setdefault(m,len(lab))
o=['# Written by happenobl.py. '+str(len(C))+' cases: m acts have happened so far, s in all, m <= s <= 3: '+' '.join('%d/%d'%c for c in C),'model Pair {','  port [x, y]','  compare = [[0, 1], [1, 0]]','}','# what has happened so far, whole: how many acts, in two binary digits','read now_1 = '+b(lambda m,s:m&1),'read now_2 = '+b(lambda m,s:m>>1&1),'read some_act = '+b(lambda m,s:m>0),'read another = '+b(lambda m,s:m<s)]
o+=['# with an act on record, that an act has happened is forced; with none, that none has']
o+=['prove force([now_1, now_2], %d, some_act, %d)'%(lab[m],m>0) for m in range(S+1)]
o+=['# whatever is on record, it does not say if another act happens (3 is left out: here the table ends)']
o+=['prove force([now_1, now_2], %d, another, "free")'%lab[m] for m in range(S)]
o+=['# the comparison says the same in every case: x other to y. It does not say it either','read x_other_y = '+b(lambda m,s:1),'prove force([x_other_y], 0, another, "free")','prove force([x_other_y], 0, some_act, "free")']
open('happen.obl','w').write('\n'.join(o)+'\n')
