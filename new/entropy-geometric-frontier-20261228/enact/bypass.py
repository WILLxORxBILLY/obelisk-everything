from pathlib import Path
def fixture():
    names='abcspqhz'
    edges=['as','bs','cs','bp','cq','hz']
    matrix=[[int(i+j in edges or j+i in edges) for i in names]for j in names]
    bank=['a']
    for i in range(8):
        t='other(s,z)'
        for j,k in enumerate('bch'):
            if i>>j&1:t=f'turn({k},{t})'
        bank.append(t)
    X='other(other(b,c),h)'
    action='turn('+X+')'
    moves='[turn(b),turn(c),'+action+']'
    return f"""# Two hidden packet signs on the live sector, one private pair h,z. h is silent to every public actor.
model Bypass {{
 port [{','.join(names)}]
 compare = {matrix}
}}
case x = [{','.join(bank)}]
case y = [{','.join('turn('+X+','+t+')' for t in bank)}]
read live = compare(a,x)
read g = compare(p,x)
read j = compare(q,x)
read parity = other(g,j)
read mark = compare(z,x)
read oneStep = compare({X},x)
read ng = compare(p,y)
read nj = compare(q,y)
read nm = compare(z,y)
read np = other(ng,nj)
read zero = other(live,live)
prove force(zero,0,other(live,oneStep),0)
prove force(zero,0,other(live,other(g,ng)),0)
prove force(zero,0,other(live,other(j,nj)),0)
prove force(zero,0,other(live,other(mark,nm)),0)
prove force(zero,0,other(parity,np),0)
refute covers([live,g,j,oneStep],mark)
refute derive([live,g,j,oneStep],mark)
refute perp([live,g,j,oneStep])
prove perp([live,g,j,mark])
prove reuse(x,[live,g,j,oneStep],{moves})
prove compile(x,[live,g,j,oneStep],{moves},5)
prove compile(x,[live,g,j,mark],{moves},9)
prove compile(x,[live,parity],{moves},3)
"""
def verify(name,v):
    assert name=='Bypass'
    expected={key:[0] for key in ['live','g','j','mark','parity','ng','nj','nm','np','oneStep']}
    for i in range(8):
        b,c,h=[(i>>k)&1 for k in range(3)]
        for k,val in zip(expected,[1,b,c,h,b^c,1-b,1-c,1-h,b^c,1]):expected[k].append(val)
    assert all(v[k]==row for k,row in expected.items())
examples=['Bypass']
if __name__=='__main__':Path('Bypass.obl').write_text(fixture())
