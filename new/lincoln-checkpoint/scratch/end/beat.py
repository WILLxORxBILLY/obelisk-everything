# how little is enough to go on for ever, one act at a time? a three-beat, and "use the newest"
items=[(1,'x'),(2,'y')]; have=set(items); new=[]
newest=lambda m:[i for i in items if i[0]==m][-1]
for n in range(300):
    p,q=((1,2),(2,3),(3,1))[n%3]; i,j=newest(p),newest(q); t=(p^q,len(items)); key=(id(i),id(j)); new.append(key not in have); have.add(key); items.append(t)
print('three-beat 1-2, 2-3, 3-1 with the newest thing of each meaning: new at every one of 300 acts:',all(new))
