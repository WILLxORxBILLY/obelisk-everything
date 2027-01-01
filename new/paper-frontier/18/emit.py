from panel import *
c=fixture()
def arr(L):return '['+','.join(map(str,L))+']'
def word(x):return ''.join('IXZJ'[(x>>i&1)+2*(x>>(6+i)&1)] for i in range(6))
print('# Six formal word slots. Guard decisions are specialized by panel.py.')
print('model Hall {\n port '+arr('p'+str(i) for i in range(11)))
print(' compare = '+arr(arr((g>>i)&1 for i in range(11))for g in c['G'])+'\n}')
print('word pos = word("IIIIII")')
for j,v in enumerate(c['R']):print('word a%d = word("%s")'%(j,word(v)))
print('read fixed = '+arr([0]*11))
for label,W in [('whole',c['W']),('broken',c['W'][:-1])]:
    L=[]
    for j,h in enumerate(c['Y']):
        x,b,hits=run(c['G'],h,W)
        print('# guard',h,'mask',x,'hits',len(hits))
        u='pos'
        for k in hits:u='enact('+u+',a'+str(k)+')'
        key=label+'row'+str(j)
        L.append(key);print(key+' = enact('+u+',"sign")')
    print('read '+label+' = '+arr(L))
print('prove force(fixed,0,other(whole,'+arr(c['sign'])+'),0)')
print('refute derive([fixed],whole)')
print('refute force(fixed,0,whole,0)')
print('refute force(fixed,0,whole,1)')
print('prove force(fixed,0,other(whole,broken),0)')
for name,P in [('left',c['W']),('right',c['W'][:-1])]:
    keys=[];canon=[]
    for j,h in enumerate(c['Y']):
        x,b,hits=run(c['G'],h,P+[1])
        u='pos'
        for k in hits:u='enact('+u+',a'+str(k)+')'
        key=name+'after'+str(j)
        keys.append(key);print(key+' = enact('+u+',"sign")')
        for k in reversed(list(bits(x))):u='enact('+u+',a'+str(k)+')'
        canon.append(key+'ordered')
        print(canon[-1]+' = enact('+u+',"sign")')
    print('read '+name+'step = '+arr(keys))
    print('read '+name+'canon = '+arr(canon))
print('prove force(fixed,0,other(leftstep,rightstep),0)')
print('refute force(fixed,0,other(leftcanon,rightcanon),0)')
