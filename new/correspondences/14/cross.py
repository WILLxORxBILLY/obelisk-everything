import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from native import *
for tag,seq,actor,path in [('E',[],6,[14,4]),('U',[6,6,8,1],1,[2,11])]:
    p=prepare(tag,7);lines=header('Avoid',tags[tag])
    def put(a):
        x='a'+str(len(lines));lines.append(x+' = '+a);return x
    def mul0(a,b):return put('enact('+a+','+b+')')
    M=[put(lit(x))for x in tags[tag]]
    M.append(mul0(M[0],M[1]))
    for i,j in [(6,8)]+ops[tag]:M[j]=mul0(M[j],M[i])
    for i,j in p['edges']:M.append(mul0(M[i],M[j]))
    for i in seq:M[7]=mul0(M[7],M[i])
    direct=mul0(M[7],M[actor]);via=mul0(mul0(M[7],M[path[0]]),M[path[1]])
    result=mul0(mul0(direct,'"inv"'),via)
    z=mul0(result,'"sign"');r=mul0(mul0(result,put('word("-IIIIIIII")')),'"sign"')
    lines+=['read same = '+vec([z,z]),'read opposite = '+vec([z,r]),'read both = [0,1]','refute covers(same,both)','prove covers(opposite,both)']
    src='\n'.join(lines)+'\n'
    checkfile(tag+'Bypass',src)
    if len(sys.argv)>1:
        v,n,c=run(src)
        assert v['same']==[0,0] and v['opposite']==[0,1] and n==2
        run(src,True)
    print(tag,path,'instead of',actor,sha(src))
