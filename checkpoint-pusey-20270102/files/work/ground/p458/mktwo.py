# the native example of step 486: two nets of two squares, each with its own thing at a border, joined by one link
import sys
B=[[0,0,0,1,0,1,0,1],[0,0,0,1,1,1,1,1],[0,0,0,0,1,0,1,1],[1,1,0,0,1,0,0,1],[0,1,1,1,0,0,0,1],[1,1,0,0,0,0,1,1],[0,1,1,0,0,1,0,1],[1,1,1,1,1,1,1,0]]
ends=[{'00','10'},{'01','11'},{'02','12'},{'00','01'},{'01','02'},{'10','11'},{'11','12'}]; S={'00','11','02'}
P=[x+'1' for x in 'abcdefgh']+[x+'2' for x in 'abcdefgh']+['j']; M=[[0]*17 for _ in range(17)]
for i in range(8):
    for k in range(8): M[i][k]=M[8+i][8+k]=B[i][k]
for i in range(7):
    assert B[i][7]==len(ends[i]&S)%2 and all(B[i][k]==(len(ends[i]&ends[k])==1) for k in range(7))
    if '02' in ends[i]: M[i][16]=M[16][i]=1
    if '00' in ends[i]: M[8+i][16]=M[16][8+i]=1
M[7][16]=M[16][7]=1; M[15][16]=M[16][15]=1
t='''# Step 486. Two nets of two squares, each the net of s482_region.obl with its own thing h at a border, joined by one link j. Two records at once, and none knows of the other.
# In each net: a is 00-10, b is 01-11, c is 02-12, d is 00-01, e is 01-02, f is 10-11, g is 11-12, and h touches the border of 00, 11, 02. The link j goes from 02 of the first net to 00 of the second.
model TwoNets {
  port [PORTS]
  compare = [ROWS]
}
case all = [PORTS]
zero = other(a1, a1)
read none = compare(zero, all)
# no square's sign can be turned, by nothing in the world
'''.replace('PORTS',', '.join(P)).replace('ROWS',', '.join('['+', '.join(map(str,x))+']' for x in M))
q=0
for z in '12':
    for sq in ('adbf','becg'):
        q+=1; x=[c+z for c in sq]; t+='read s%d = compare(other(%s, other(%s, other(%s, %s))), all)\nprove force(none, 0, s%d, 0)\n'%(q,*x,q)
for z in '12': t+='''# a record in net Z: hZ is other to three things that are silent to each other
read rZ = [compare(hZ, aZ), compare(hZ, bZ), compare(hZ, cZ)]
read oZ = [1, 1, 1]
prove force(rZ, 1, oZ, 1)
prove force(oZ, 1, rZ, 1)
read kZ = [compare(aZ, bZ), compare(aZ, cZ), compare(bZ, cZ)]
read zZ = [0, 0, 0]
prove force(zZ, 0, kZ, 0)
'''.replace('Z',z)
t+='# and all that is in the one is silent to all that is in the other\ncase second = [h2, a2, b2, c2]\nread nothing = compare(zero, second)\n'
for i,x in enumerate(('h1','a1','b1','c1')): t+='read x%d = compare(%s, second)\nprove force(nothing, 0, x%d, 0)\n'%(i+1,x,i+1)
open(sys.argv[1],'w').write(t)
