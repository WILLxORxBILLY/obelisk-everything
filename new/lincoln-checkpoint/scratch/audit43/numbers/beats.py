# One x and one y. At each beat all ready ones go, in both orders, each once. How many things of each kind, and is each kind other to all that is there, taken together?
B=lambda a,b: a and b and a!=b
n={1:1,2:1,3:0}; done={(a,b):0 for a in n for b in n}
for beat in range(6):
    whole=0
    for k in n:
        if n[k]&1: whole^=k
    print('beat',beat,'x, y, both:',n[1],n[2],n[3],'| other to the whole:',{'x':bool(B(1,whole)),'y':bool(B(2,whole)),'both':bool(B(3,whole))})
    new={1:0,2:0,3:0}
    for a in n:
        for b in n:
            if B(a,b): new[a^b]+=n[a]*n[b]-done[a,b]; done[a,b]=n[a]*n[b]
    for k in n: n[k]+=new[k]
