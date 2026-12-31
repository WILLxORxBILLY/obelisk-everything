# One x and one y. States: how many things of each of the three kinds (each kind's things = its start + the acts that made it; at most 2 * (product of the other two kinds) acts). Over ALL runs: the least number of ready comparisons with N things.
import math
S={(1,1,0)}; bad=0; s=0.0
for N in range(2,121):
    least=min(2*(a*b+b*c+c*a)-(N-2) for a,b,c in S)
    c=N/3; low=4*c*math.sqrt(max(c-1,0)/2)-N      # the bound on paper
    bad+= least<low; s+=1/least
    if N in (2,5,10,20,40,80,120): print('N',N,'states',len(S),'least ready',least,'| least/N %.2f, least/N^1.5 %.2f'%(least/N,least/N**1.5),'| bound %.1f'%low)
    T=set()
    for (a,b,c) in S:
        x,y,z=a-1,b-1,c                            # acts done of each sort
        if x<2*b*c: T.add((a+1,b,c))
        if y<2*a*c: T.add((a,b+1,c))
        if z<2*a*b: T.add((a,b,c+1))
    S=T
print('bound broken:',bad,'| sum of 1/least up to 120: %.3f'%s)
