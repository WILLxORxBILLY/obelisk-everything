exec(open('symF.py').read().split("G2=[[0,1]")[0])
G3=[[0,0,1],[0,0,0],[1,0,0]]
for p0 in (0,1):
  for q0 in (0,1):
    for p1 in (0,1):
      for q1 in (0,1):
        P=(0,0,0,p0,q0,p1,q1)
        print(P[3:], "J(x,y,z)=",J(P,G3,3,1,2,4),"J(x,x+y,z)=",J(P,G3,3,1,3,4))
