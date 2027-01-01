from data import *
def arr(L):return '['+','.join(map(str,L))+']'
def word(x):return ''.join("IXZJ"[(x>>i&1)+2*(x>>(5+i)&1)] for i in range(5))
print('# Signed five-slot words. The port model supplies the comparison table.')
print('model Return {\n port [p0,p1,p2,p3,p4,p5,p6,p7,p8]')
print(' compare = '+arr([arr([(g>>i)&1 for i in range(9)])for g in json.load(open('data.json'))[0]['g']])+'\n}')
print('word pos = word("IIIII")')
for prefix,C in zip('ab',json.load(open('data.json'))):
    G=C['g'];w=C['w']
    print('# Product chart '+prefix+' guards '+arr(C['p']))
    for i,a in enumerate(C['reps']):print(f'word {prefix}{i} = word("{word(a)}")')
    B=[]
    for j,h in enumerate(C['p']):
        path=run(h,G,w);u='pos'
        for i,z,t in zip(w,path,path[1:]):
            if z[0]!=t[0]:u='enact('+u+','+prefix+i+')'
        key=prefix+'row'+str(j);B.append(key);print(key+' = enact('+u+',"sign")')
    print(f'read {prefix}panel = '+arr(B))
    print('prove force('+arr([0]*9)+',0,other('+prefix+'panel,'+arr(C['ans'])+'),0)')
    print('refute derive(['+arr([0]*9)+'],'+prefix+'panel)')
print('refute force(apanel,0,bpanel,0)')
