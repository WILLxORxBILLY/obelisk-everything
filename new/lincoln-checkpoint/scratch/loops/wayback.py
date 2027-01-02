# writes wayback.obl: when z was made of two others u and v, and z is other to a, exactly one of u and v is other to a. All a, u, v on two pairs (16 meanings each) with u other to v: every case.
B=lambda u,v:((u&1)*(v>>1&1)+(u>>1&1)*(v&1)+(u>>2&1)*(v>>3&1)+(u>>3&1)*(v>>2&1))%2
import random
cases=[(a,u,v) for a in range(1,16) for u in range(1,16) for v in range(1,16) if B(u,v)]
seen={}
for a,u,v in cases: seen.setdefault((B(a,u),B(a,v),int(a==u^v)),(a,u,v))
rows=sorted(seen.values()); bit=lambda xs:'['+', '.join('bit(%d)'%x for x in xs)+']'
out=['# Written by wayback.py. a, u, v on two pairs, u other to v, z made of u and v: %d cases, of which one of each sort is kept (which of u and v is other to a; whether a means what z means): %d.'%(len(cases),len(rows)),
'model Pair {','  port [x, y]','  compare = [[0, 1], [1, 0]]','}',
'read u_other = '+bit([B(a,u) for a,u,v in rows]),'read v_other = '+bit([B(a,v) for a,u,v in rows]),'read z_other = '+bit([B(a,u^v) for a,u,v in rows]),
'read just_one = '+bit([int(B(a,u)!=B(a,v)) for a,u,v in rows]),'read a_is_z = '+bit([int(a==u^v) for a,u,v in rows])]
l=lambda xs,val: 0 if xs[0]==val else 1
z=[B(a,u^v) for a,u,v in rows]; m=[int(a==u^v) for a,u,v in rows]
out+=['# z other to a: just one of its makers is. z silent to a: both or none','prove force([z_other], %d, just_one, 1)'%l(z,1),'prove force([z_other], %d, just_one, 0)'%l(z,0),
'# if a is what u and v make, both are other to a: so the way back never meets a','prove force([a_is_z], %d, u_other, 1)'%l(m,1),'prove force([a_is_z], %d, v_other, 1)'%l(m,1),
'# which of the two it is, z does not tell','refute covers([z_other], u_other)']
open('wayback.obl','w').write('\n'.join(out)+'\n'); print(len(cases),len(rows))
