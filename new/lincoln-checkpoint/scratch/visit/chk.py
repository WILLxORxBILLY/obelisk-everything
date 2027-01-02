# three items, each other to the other two; asked only about those items: is "a and b" ever a record? (my own check)
import itertools
exec(open('/tmp/claude-0/s/717049487620/scratchpad/f22/rec.py').read().split("if __name__==")[0])
E=[(0,1),(0,2),(1,2)]; D=table(3,E); Y=tuple(sum(D[i][j]<<j for j in range(3)) for i in range(3)); Q,st,fin=records(3,E,Y)
want=tuple((y>>0&1)&(y>>1&1) for y in Y); print('readings of a,b,c:',Y,'| "a and b" on them:',want,'| asked by some record:',want in Q,'| search finished:',fin,'| questions',len(Q),'of 8')
