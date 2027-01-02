# writes count.obl: eight levels (0 to 7) of the things of one x and one y. For each level, the last binary digits of how many things of kind x and of kind "both" there are; and the last digit of kind x if [u, v] and [v, u] were one thing.
N=[(1,1,0)]; O=[(1,1,0)]
for t in range(7):
    a,b,c=N[-1]; N.append((1+2*b*c,1+2*a*c,2*a*b)); a,b,c=O[-1]; O.append((1+b*c,1+a*c,a*b))
b=lambda v:'['+', '.join('bit(%d)'%(x&1) for x in v)+']'
out=['# Written by countobl.py. The things of one x and one y, level by level (0 to 7: at most so many makings deep). For each level the last binary digits of how many there are. Digit 0 is the last.','model Pair {','  port [x, y]','  compare = [[0, 1], [1, 0]]','}']
J=[]
for k in range(4):
    out+=['read from_%d = '%k+b([t>=k for t in range(8)]),'read x_digit_%d = '%k+b([n[0]>>k for n in N]),'read both_digit_%d = '%k+b([n[2]>>k for n in N])]
    lab=0 if k==0 else 1
    J+=['prove force([from_%d], %d, x_digit_%d, %d)'%(k,lab,k,N[7][0]>>k&1),'prove force([from_%d], %d, both_digit_%d, %d)'%(k,lab,k,N[7][2]>>k&1)]
out+=['# from level k on, digit k never changes']+J
out+=['# if [u, v] and [v, u] were one thing, the last digit does change, also from level 3 on','read one_each = '+b([o[0] for o in O]),'prove force([from_3], 1, one_each, "free")']
open('count.obl','w').write('\n'.join(out)+'\n')
