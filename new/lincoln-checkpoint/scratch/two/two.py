# all ordered pairs of present things on the first 5 records of the picker "oldest ready pair first", from one x and one y
m={'x':1,'y':2}; R=['x','y']; rows=[]; nm=lambda t: t if isinstance(t,str) else '['+nm(t[0])+','+nm(t[1])+']'
ids={}
for r in range(5):
    ready=[(u,v) for u in R for v in R if m[u]!=m[v] and (u,v) not in R]
    ready.sort(key=lambda p:(max(R.index(p[0]),R.index(p[1])),R.index(p[0])))
    pick=ready[0]
    for u in R:
        for v in R: rows.append((r,R.index(u),R.index(v),m[u],m[v],int((u,v) in R),int((u,v)==pick),int(m[u]!=m[v])))
    m[pick]=m[pick[0]]^m[pick[1]]; R=R+[pick]
b=lambda k,i:'['+', '.join('bit(%d)'%(row[k]>>i&1) for row in rows)+']'
o=['# Written by two.py. A case: a record (the first five of a run that does one act at a time, oldest first, from one x and one y) and two things u, v that are there. %d cases.'%len(rows),
'model Pair {','  port [x, y]','  compare = [[0, 1], [1, 0]]','}']
for n,k,i in [('u_x',3,0),('u_y',3,1),('v_x',4,0),('v_y',4,1),('u1',1,0),('u2',1,1),('u3',1,2),('v1',2,0),('v2',2,1),('v3',2,2),('rec1',0,0),('rec2',0,1),('rec3',0,2),('made_already',5,0),('one_acts',6,0),('all_act',7,0)]: o.append('read %s = %s'%(n,b(k,i)))
o+=['# all act: what the two mean says whether they are compared now','prove covers([u_x, u_y, v_x, v_y], all_act)',
'# one at a time: which two things they are does not say it, not even with whether they have been compared','refute covers([u_x, u_y, v_x, v_y], one_acts)','refute covers([u1, u2, u3, v1, v2, v3, made_already], one_acts)']
open('two.obl','w').write('\n'.join(o)+'\n'); open('flip.obl','w').write('\n'.join(o).replace('refute covers([u1','prove covers([u1')+'\n')
