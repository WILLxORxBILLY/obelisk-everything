# if every two others act at once, does the meaning of the whole still show that something new was made?
m={'x':1,'y':2}; S=['x','y']; on=set(S)
for r in range(1,5):
    new=[]
    for a in S:
        for b in S:
            if m[a]!=m[b] and (a,b) not in on: m[(a,b)]=m[a]^m[b]; on.add((a,b)); new.append((a,b))
    w=0
    for t in S: w^=m[t]
    S+=new; w2=0
    for t in S: w2^=m[t]
    print('round',r,'| new things',len(new),'| whole before',w,'after',w2,'| shows it:',w!=w2)
    if len(S)>400: break
