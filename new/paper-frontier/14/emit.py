"""Three actual binary planes. Corresponding words are separately installed."""
from functools import reduce
def v(i):return f'p{i}'
def xor(x,y):return f'other({x},{y})'
def mul(x,y):return f'enact({x},{y})'
def inv(x):return mul(x,'"inv"')
def bit(x):return mul(x,'"sign"')
def put(k,x):
    print(k,'=',x)
    return k
def word(k,x):return put(k,'word("'+x+'")')
def test(x,t):
    print(f'prove force(zero,0,[{x},{x}],{t})')
def read(k,x,y):
    put('read '+k,'['+x+','+y+']')
def turn(k,a,b):
    test(f'compare({a},{b})',1)
    return put(k,f'turn({a},{b})')
def restore(x,y):
    for j in range(6):test('compare('+v(j)+','+xor(x,y)+')',0)
print('model Child {\nport [p0,p1,p2,p3,p4,p5]')
print('compare =',[[int(i^j==1) for j in range(6)] for i in range(6)])
print('case 2\n}')
read('zero','0','0')
read('required','0','1')
# Shared moving child of the four active contacts in checkpoint 13.
print('# One encounter, four guarded hits, two orientations')
p=word('firstParent','XII')
q=[word('actor'+str(i),x) for i,x in enumerate(['ZII','ZXI','ZIX','ZXX','-ZXX'])]
w=put('child','produce(p0,p1)')
test('compare(p0,p1)',1)
L=['p1',xor('p1','p2'),xor('p1','p4'),xor(xor('p1','p2'),'p4')]
x=w
for j,a in enumerate(L+L[::-1]):
    x=turn('leg'+str(j),a,x)
    if j in [3,7]:restore(x,w)
root=put('signedChild',mul(p,q[0]))
for i in range(2):
    order=q[:3]+[q[3+i]]
    y=put('reached'+str(i),reduce(mul,order,root))
    h=put('relative'+str(i),mul(inv(root),y))
    test(bit(h),i)
    back=put('undo'+str(i),reduce(mul,map(inv,order[::-1]),y))
    test(bit(mul(inv(root),back)),0)
read('sameGrade','compare(p0,leg3)','compare(p0,child)')
read('answer',bit('relative0'),bit('relative1'))
# Two live child witnesses, unresolved separately, one closed joint product.
print('# Two triangles in rank six')
sy=[]
for i,(a,b,c,d) in enumerate([('XII','ZII','iJII','iJIX'),('IXI','IZI','iIJI','iIJX')]):
    j=str(i);A,B=v(2*i),v(2*i+1)
    W=put('held'+j,f'produce({A},{B})')
    test(f'compare({A},{B})',1)
    C=xor(A,B);D=xor(C,'p4')
    x=A
    for l,e in enumerate([C,D,D,C]):
        x=turn('move'+j+'s'+str(l),e,x)
        if l==1:restore(x,xor(A,'p4'))
    restore(x,A)
    a,b,c=[word(n+j,m) for n,m in zip(['left','right','axis'],[a,b,c])]
    r=put('birth'+j,mul(a,b))
    row=[]
    for z in range(i+1):
        t=j+'s'+str(z)
        e=word('mate'+t,'-'*z+d)
        end=put('returned'+t,mul(mul(a,c),e))
        row.append(put('defect'+t,mul(inv(r),mul(end,b))))
        rev=mul(mul(end,inv(e)),inv(c))
        test(bit(mul(inv(a),rev)),0)
    sy.append(row)
for i in range(2):
    put('joint'+str(i),mul(sy[0][0],sy[1][i]))
read('globalBit',bit('joint0'),bit('joint1'))
print("""refute covers(sameGrade,required)
refute force(sameGrade,1,required,0)
refute force(sameGrade,1,required,1)
refute perp([sameGrade])
refute derive([sameGrade],required)
prove derive([globalBit],required)
prove covers(answer,required)
prove covers(globalBit,required)
prove perp([answer])
# Same nominal route, changed actual terminal sign (external countermodel)
read planned = [1,1]
read executed = [1,0]
refute covers(planned,executed)""")
print('case orbit = [signedChild,enact(signedChild,joint1)]')
read('rootSign',bit(root),bit(mul(root,'joint1')))
ops='[enact(joint0),enact(joint1)]'
for s in [f'reuse(orbit,rootSign,{ops})',f'reversible(orbit,rootSign,rootSign,{ops})',f'compile(orbit,rootSign,{ops},2)']:
    print('prove '+s)
