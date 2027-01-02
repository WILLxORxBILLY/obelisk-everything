# writes everything.obl: one x and one y, two beats, each two others in both orders, by the language's own `produce`. Then all that is there, added up.
def kind(t): return t if isinstance(t,int) else kind(t[0])^kind(t[1])
T=[('x',1),('y',2)]; out=[]; done=set()
for beat in (1,2):
    out.append('# beat %d: every two others that have not made yet, in both orders'%beat); new=[]
    for i,(a,ka) in enumerate(T):
        for j,(b,kb) in enumerate(T):
            if ka!=kb and (a,b) not in done:
                n='%s_%s'%(a,b) if beat==1 else 'n%d'%(len(new)+1); out.append('%s = produce(%s, %s)'%(n,a,b)); done.add((a,b)); new.append((n,ka^kb))
    T+=new
    s=T[0][0]
    for i,(n,_) in enumerate(T[1:]):
        v='all%d'%beat if i==len(T)-2 else 'p%d_%d'%(beat,i); out.append('%s = other(%s, %s)'%(v,s,n)); s=v
    out+=['# all %d things that are there now, taken together: is anything left over against [x, y]?'%len(T),'over%d = other(all%d, x_y)'%(beat,beat),'read left%d = over%d'%(beat,beat),'prove force([nothing], 0, left%d, 0)'%beat]
out+=['# x and y are other to the whole, and it is not nothing','read see = all2','prove force([nothing], 0, see, 1)','# with only x, y and [x, y] there, the whole is nothing','three = other(other(x, y), x_y)','read see3 = three','prove force([nothing], 0, see3, 0)']
open('everything.obl','w').write('\n'.join(['# Written by everythingobl.py. One x and one y. What do all things that are there mean, taken together, at the end of a beat?','model Pair {','  port [x, y]','  compare = [[0, 1], [1, 0]]','}','read nothing = [bit(0), bit(0)]']+out)+'\n')
