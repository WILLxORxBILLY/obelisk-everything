"""Literal shortest counterwords and arbitrary-occupant transfer controls."""
import os,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from physical import *
def search(a,x,J,held,kind):
    S=(a,x,J);goal=(a,mul(x,a),J)
    d={(S,False):''};Q=list(d)
    for V,b in Q:
        for i,j in moves(V):
            if j in held:continue
            W=list(V);move(W,i,j)
            if (i,j)==(0,1):
                if kind==0 or (kind==1 and not b) or (kind==2 and V[:2]==S[:2]):continue
            nxt=(tuple(W),b or j in (0,1))
            if nxt not in d:d[nxt]=d[V,b]+str(i)+str(j)+' ';Q.append(nxt)
    return d.get((goal,True))
def detour(a,x,j):
    W=[a,x,j]
    u=hit(j,a);v=hit(j,x)
    assert u or v
    if not v:move(W,0,2)
    if not u:move(W,1,2)
    assert hit(W[2],W[0])and hit(W[2],W[1])
    for i,k,b in [(2,1,True),(0,2,False),(2,1,False),(0,2,True)]:move(W,i,k,b)
    if not v:move(W,0,2,True)
    if not u:
        move(W,0,2);move(W,1,2,True)
    assert W==[a,mul(x,a),j]
def main():
    for x,offset in product([128,164],range(2)):
        a=36;j=x^(offset<<8)
        for mask0 in [(),(0,),(2,),(0,2)]:
            paths=[search(a,x,j,mask0,k) for k in range(3)]
            assert (paths[0] is None)==(2 in mask0)
            assert (paths[1] is None)==(paths[2] is None)==(mask0==(0,2))
            print(x,offset,mask0,*[w.strip() if w else '-' for w in paths],sep=' | ')
    cases0=0
    for a in [36,128]:
        for x in range(256):
            if hit(a,x):
                for j in range(256):
                    if hit(j,a)or hit(j,x):detour(a,x,j);cases0+=1
    print('detours',cases0)
    # A, X remain literal inputs of the four-write witness in the installed bank.
    for (t,a,x),p in charts.items():
        V=bank(t,a,x)
        j=next(i for i,u in enumerate(V)if (u&255)in H and hit(x,u)and hit(V[a],u))
        W=V[:]
        for i,l in [(j,7),(a,j),(j,7),(a,j)]:move(W,i,l)
        move(V,a,7);assert W==V
    print('PASS 48 endpoint twins')
if __name__=='__main__':main()
