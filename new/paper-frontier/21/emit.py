from rotate import *
def arr(L):return '['+','.join(map(str,L))+']'
def word(x):return ''.join('IXZJ'[(x>>i&1)+2*(x>>(6+i)&1)] for i in range(6))
print('# The host searches cyclic starts and specializes the guards.')
print('model Switch {\n port '+arr('p'+str(i) for i in range(11)))
print(' compare = '+arr(arr((g>>i)&1 for i in range(11))for g in G)+'\n}')
print('word pos = word("IIIIII")')
for j,v in enumerate(c['R']):print('word a%d = word("%s")'%(j,word(v)))
print('read fixed = '+arr([0]*11))
data=catalogue()
keys=[]
for t in data['starts']:
    A=W[t:]+W[:t];names=[];name='spin'+str(t);keys.append(name)
    for j,h in enumerate(Y):
        x,b,hits=run(G,h,A)
        assert x==0
        u='pos'
        for k in hits:u='enact('+u+',a'+str(k)+')'
        key=name+'row'+str(j)
        names.append(key);print(key+' = enact('+u+',"sign")')
    print('read '+name+' = '+arr(names))
    print('prove force(fixed,0,other('+name+','+arr(data['panel'][t]>>i&1 for i in range(11))+'),0)')
for i,key in enumerate(keys):print('refute derive('+arr(keys[:i]+keys[i+1:])+','+key+')')
for i in range(11):
    print('read single'+str(i)+' = '+arr(int(j==i)for j in range(11)))
    print('prove derive('+arr(keys)+',single'+str(i)+')')
