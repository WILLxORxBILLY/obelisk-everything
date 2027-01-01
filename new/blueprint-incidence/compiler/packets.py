"""Binary transport for the two contracts. No Tutte or routed-price oracle is included."""
from route import *
import sys
from fractions import Fraction
def U(n):
    if n<0:raise ValueError('negative unsigned')
    t=bin(n)[2:];return '1'*len(t)+'0'+t
def unU(s):
    k=s.find('0')
    if k<=0 or len(s)!=2*k+1 or set(s)-set('01'):raise ValueError('bad unsigned')
    n=int(s[k+1:],2)
    if U(n)!=s:raise ValueError('noncanonical')
    return n
def graph(s):
    v=s.find('0');e=s.find('0',v+1)-v-1
    if v<0 or e<0 or set(s)-set('01'):raise ValueError('syntax')
    w=max(1,(v-1).bit_length());a=s[v+e+2:]
    if len(a)!=2*w*e:raise ValueError('length')
    z=[];loops=0
    for i in range(0,len(a),2*w):
        x,y=int(a[i:i+w],2),int(a[i+w:i+2*w],2)
        if max(x,y)>=v:raise ValueError('endpoint')
        if x==y:loops+=1
        else:z.append((x,y))
    return z,loops
def queries(s):
    g,l=graph(s)
    return [route(g,k) for k in [1,2]] if g else []
def combine(s,values):
    g,l=graph(s)
    if len(values)!=(2 if g else 0):raise ValueError('answer arity')
    if g:
        a,b=map(unU,values)
        j,r=divmod(b-2*a,6)
        if r or not (0<j<=4**len(g)):raise ValueError('inconsistent padding')
    else:j=1
    z=Fraction(j,1<<len(g))*Fraction(3,2)**l
    return U(z.numerator)+U(z.denominator)
def pulse(program,bank='E'):
    # The fixed expression interpreter is exercised on every calibration point.
    # Fresh programs go only to temporary storage.
    m,_,_=parse(program)
    body,inputs,names,choices=trace(program,bank=bank)
    with tempfile.TemporaryDirectory() as d:
        f=Path(d)/'Calibration.obl';f.write_text(body)
        raw=sp.check_output([os.environ['OBL'],'run',f])
        h=json.loads(raw)['payload']
        assert h['input']['source_sha256']==digest(f.read_bytes())
        r=h['result'];val=r['values']
        assert all(j['satisfied'] for j in r['judgments'])
        assert all(val[a]==[z>>i&1 for z in choices] for i,a in enumerate(inputs))
        return len(names),[packed(val[z][i+1]^val[z][0] for z in names) for i in range(m)]
def response(p):
    n,a=pulse(p)
    return '1'+U(len(a))+U(n)+''.join(''.join(map(str,bits(x,n))) for x in a)
def verify_early(cols,w):
    m=len(cols)
    if len(w)!=2*m or set(w)-set('01'):return False
    pivots={}
    for j,y in enumerate(cols):
        if w[j]=='0':continue
        while y:
            i=y.bit_length()-1
            if i not in pivots:pivots[i]=y;break
            y^=pivots[i]
    free=m-w[:m].count('1')+len(pivots)
    return '1' not in w[m+free:]
def run(mode,s,*args):
    try:
        if mode=='queries':return '\n'.join(queries(s)) or 'empty'
        if mode=='combine':return combine(s,args)
        if mode=='columns':return response(s)
        if mode=='witness' and len(args)==1:return str(int(verify_early(pulse(s)[1],args[0])))
    except ValueError:return '0'
    raise ValueError('queries, combine, columns or witness')
if __name__=='__main__':print(run(*sys.argv[1:]))
