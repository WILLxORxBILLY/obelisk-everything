S='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s262/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
h=open(S+'hand.py').read(); q=open(S+'rest6.py').read(); w=open(S+'why.py').read()
p='checks/StillScan.py'; s=open(p,encoding='utf8').read()
ev=h[h.index("ORD=list("):h.index("def apart(")]; rn=q[q.index("def run(x,y,i"):q.index("if __name__=='__main__':")]; lk=w[w.index("def lk("):w.index("rng=np.random.default_rng(0)")]
s=r(s,"def heaps(a):",ev+rn+lk+"def heaps(a):")
s=r(s,"each form for just one order:',all(sum(n[f]==4 for n in R)==1 for f in range(12)))","each form for just one order:',all(sum(n[f]==4 for n in R)==1 for f in range(12)),'; as it is and turned, and mirrored:',[(sum(k==4 for k in n[:6]),sum(k==4 for k in n[6:])) for n in R])")
s=s.rstrip('\n')+'''
    seqs=[[ORD[0]],[(0,1,2),(1,2,0),(2,0,1)],[(0,1,2),(2,0,1),(1,2,0)],[(0,1,2),(2,1,0)],ORD,[(0,1,2),(1,2,0),(2,0,1),(2,1,0),(1,0,2),(0,2,1)]]
    with Pool() as pool: R=[(n,pool.map(part,[(n,f,seqs) for f in range(42)],1)) for n in (2,3,4,5,6)]
    for k,nm in enumerate(('one order','three orders by turns','the same the other way','there and back','all six by turns','all six in another round')):
        st={n:[z for r in q for z in r[k]] for n,q in R}; print('6. all starts on 7 places whose ways add up to nothing, %s: how many stay within 6 links for 36 beats, by how many things: %s%s'%(nm,{n:len(z) for n,z in st.items()},'; of these the body at rest, at one of its places: %d; whatever the order at each beat: %d'%(sum(any({(x-a,y-b,i) for x,y,i in s0}=={cells[c] for c in z} for a in (0,1,-1) for b in (0,1,-1)) for z in st[6]),sum(every({cells[c] for c in z}) is not None for n in st for z in st[n])) if k==0 else ''))
    rng=np.random.default_rng(0)
    for nm,s in (('two',{(0,0,0),(0,0,1)}),('three',{(0,0,0),(0,0,1),(0,1,1)}),('five',{(0,0,0),(0,1,0),(0,1,1),(0,-1,0),(0,-1,1)}),('six at rest',{(0,0,3),(0,0,4),(0,1,2),(1,0,5),(1,1,0),(1,1,1)})):
        R=[]
        for rows,half in ((0,0),(1,0),(0,1),(1,1)):
            h=0
            for q in range(40):
                t=s
                for b in range(150):
                    t=go(lk(t,rng.permutation(3) if rows else (0,1,2),rng.integers(0,2,3) if half else (0,0,0)))
                    if width(t)>6: break
                else: h+=1
            R.append(h)
        k=every(s); print('7. %s: of 40 runs of 150 beats it holds in: always one order %d, the rows in an order by chance %d, by chance which links of a row go first %d, both by chance %d. States it can come to if the rows take any order: %s'%(nm,*R,k if k else 'without end'))
'''
s=r(s,"beside 1 - v^2 (SlowActs.lean).","beside 1 - v^2 (SlowActs.lean). 6. Are there others at rest? All starts of two to six things on a place and its six neighbours. 7. What each body needs of the order.")
open(p,'w',encoding='utf8').write(s)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
rep("These hold only if the links act in the one order, and not in any order by chance. None of these bodies","These hold in any order of the rows, if on each row the same links always go first. If chance picks that too, they part. (This step first said that they hold in the one order only. The exact search of step 262 shows what they need.) None of these bodies")
i=c.index("    - *If the order turns round from beat to beat,* there are bodies of three and five"); j=c.index("    - *Where can such an order be?*",i)
c=c[:i]+"""    - *So the order gives the law a hand.* (The Ellis session's question.) A form and its mirror image never stand still for the same order. The orders 0 1 2, 1 2 0 and 2 0 1 let the form above stand and its turned ones, the three others let their mirror images. So which row comes first is not a name, as it was for the two sets of links in step 238 (`first_is_a_name`). It is a fact, and it can be read from inside. A crowd with one fixed order is left-handed or right-handed. The pull of nature shows no such thing (the Ellis session), but one of its forces, the weak one, does have a hand (the framework session; both from memory).
    - *What each body needs is not the same.* On each row half of the links go first, the even ones or the odd ones. Pairs hold whatever is picked. The bodies of three and five hold for any order of the rows, but the same half must go first. The body at rest holds whichever half goes first, but the order of the rows must stay. [40 runs of 150 beats each, and for the rows all orders at every beat, same scan]
    - *Is there another at rest?* Not among all starts of two to six things on a place and its six neighbours. With one order there is this one and no other. If three orders take turns, or two, or all six, there is none. [all starts tried, 36 beats, same scan; that this can be settled by trying all is the framework session's] In heaps with an order by chance, and by chance which half goes first, only pairs are left, alone or side by side.
"""+c[j:]
rep("But which row comes first is one more thing that has to stand in the start or in the law.","But which row comes first is one more thing that has to stand in the start or in the law, and it needs a reason that I do not have.")
rep("The body at rest is turned just twice for each thing and beat, the least there can be. No turn in it is lost. [same scan]","The body at rest is turned just twice for each thing and beat, the least there can be. No turn in it is lost. [same scan] (That it must be two at least the Ellis session found as well, at the same time.)")
rep("Rest is not one more thing to be put in. It can be made of going, if the links have an order that stays.","Rest is not one more thing to be put in. It can be made of going, if the rows of links have an order that stays. But such an order has a hand.")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read()
t=r(t,"turned and mirrored it has 12 forms, two for each order;","turned and mirrored it has 12 forms, two for each order, and a form and its mirror image never for the same order; of all starts of two to six things on a place and its neighbours no other is at rest;"); t=r(t,"with an order by chance only pairs hold;","with an order by chance, and by chance which links of a row go first, only pairs hold;")
t=r(t,"that nothing else is slow is only for the heaps looked at;","the order of the rows has a hand and no reason is known for it; larger bodies at rest were looked for only in heaps;")
open('STATUS.tsv','w',encoding='utf8').write(t)
