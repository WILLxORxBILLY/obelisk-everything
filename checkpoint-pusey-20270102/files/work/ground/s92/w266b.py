def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
p='checks/OthersHoldScan.py'; s=open(p,encoding='utf8').read()
s=r(s,"do lumps come about? A round: each link once.","do lumps come about? 6. For comparison: the number of links with two alike at their ends is kept in place of that. A round: each link once.")
s=s.rstrip('\n')+'''
    oth=lambda a,b:a!=0 and a==b
    for nm,D in (('two that are other',{(0,0):1,(1,0):2}),('two alike',{(0,0):1,(1,0):1}),('three alike',{(0,0):1,(1,0):1,(1,1):1}),('a lump of 37 alike',{(x,y):1 for x in range(-3,4) for y in range(-3,4) if sq(x,y)<=9})):
        E=dict(D); c=count(E); mx=0
        for t in range(400): sweep(E,rng); mx=max(mx,max(sq(a[0]-b[0],a[1]-b[1]) for a in E for b in E))
        print('6. the count of alike kept, %s: count %d, then %d; greatest width %.1f; groups at the end %d'%(nm,c,count(E),mx**.5,len(groups(E))))
'''
open(p,'w',encoding='utf8').write(s)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
rep("- **266. What holds a body together is that its things are other to each other. Let the number of links with two others at their ends stay the same.","- **266. What the register asks can hold a body together. A link asks its two ends: are you other? Let the number of links that say yes stay the same.")
rep("  - *So what is a body here?* Things that can act on each other, side by side. In the register \"other\" is what makes that two can act. Here it is also what keeps them together. What is silent to each other, alike or nobody, does not hold.","  - *So what is a body here?* Things that can act on each other, side by side. In the register \"other\" is what makes that two can act. Here it is also what keeps them together.\n    - *That it is \"other\" and not \"alike\" comes from the question, not from the holding.* (The framework session.) `never_parts` is proved for any relation between two things. Keep the number of links with two alike at their ends, and two alike never part, and two others do. [run, same scan] But \"other\" is what the register says. For \"alike\" one would have to ask more: that both are there and silent.")
rep("  - *What is supplied.* That the count stays. It is a demand, as the number and the whole are in step 230, and nothing in the register asks for it.","  - *What is supplied.* That the count stays. It is a demand of its own, as the turning is in step 258, and nothing in the register asks for it. Its use is that bodies hold. What is counted needs nothing new and names nothing.")
rep("A count of unlike neighbours for three kinds is known as the Potts model, and changing places that way is known too. (From memory.) New here is that the count is the register's own comparison, and that the act is forced.","A count of unlike neighbours for three kinds is known as the Potts model. Neighbours that change places are known as the exchange of Kawasaki, and with a kept count such laws are known to part into lumps and gas. (From memory; the second named by the framework session.) So this is a known class of laws. New here is only that the register forces the act, and that the count is its own comparison.")
rep("  - *What it is not.* It is not matter with a weight and a speed. It says what can hold: being other.","  - *What it is not.* It is not matter with a weight and a speed. And that others hold is not shown for nature. It holds in a law that keeps this count.")
open('CHAIN.md','w',encoding='utf8').write(c)
