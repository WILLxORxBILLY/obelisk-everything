"""Price an independent double acquisition, actual isolated lanes, and value-level refusal tests."""
from verify import *

class Double(Contact):
    def cross(self,*p):
        if hasattr(self,'join'):return super().cross(*p)
        self.banks.append(p)
        return super().cross(*p)
    def seal_roles(self,mode,fault,swap):
        self.banks=[]
        A,_=super().seal_roles(mode,fault,swap)
        _,D=super().seal_roles(mode,fault,swap)
        self.join=True
        v,w=self.banks
        m,same=self.cross(*v[:2],*w[2:])
        self.c,self.common=m[0],same
        self.boundary([same]+[self.eq(a,b,self.base) for a,b in zip(v,w)])
        self.mark('join')
        return A,D

def side(n,i):
    # Two separate models. No shared register or local matrix entry crosses the boundary.
    # The coordinate charts are restrictions to the two planes of the E fixture.
    # This does not certify that the two planes really are orthogonal in a larger installation.
    pair=([[1,32],[2,16]] if n==6 else [[1,2],[64,128]])[i]
    assert dot(lin(B[n],pair[0]),pair[1])==1
    body='''model Local {
 port [left,right]
 compare = [[0,1],[1,0]]
}
a = produce(left,right)
t = turn(a,left)
u = turn(a,t)
v = turn(a,u)
w = turn(a,v)
first = compare([left],[t])
second = compare([t],[u])
third = compare([u],[v])
fourth = compare([v],[w])
diff = other(w,left)
checkx = compare([left],[diff])
checky = compare([right],[diff])
read packet = [first,second,third,fourth,checkx,checky]
'''
    return scored(f'Side{n}p{i}',body.encode(),[1,1,1,1,0,0],dict(frame=pair))
def jobs():
    for n in (6,8):
        for i in range(2):yield side(n,i)
        b,d=Double(n).rep()
        d.update(mode='twice',captures=2)
        yield scored(f'Twice{n}',b,expected('shared','UVUV'),d)
def main(exe):
    out=[]
    for j in jobs():
        d=trial(exe,j)
        print(d['label'],d['bytesFull'],d['packet'],d.get('ops',{}))
        out.append(d)
    # Neither overload accepts profile data as a SignedWord at evaluation time.
    for label,term in [('Cast','word(a)'),('Join','enact(word("X"),a)')]:
        data=('model Invalid { port [p,q] compare = [[0,1],[1,0]] }\na = produce(p,q)\nw = '+term+'\nprove covers([0,0],[0,0])\n').encode()
        p='native/Denied'+label+'.obl'
        artifact(p,data)
        u=sp.run([exe,'run',H/p],capture_output=True)
        err=u.stderr.decode()
        assert u.returncode==2 and ('Word' in err or 'word' in err or 'enact' in err),(err,u.stdout[:100])
        print(p,u.returncode,err[:170].strip())
    artifact('evidence/extra.jsonl',b''.join((json.dumps(d,sort_keys=True)+'\n').encode() for d in out))
if __name__=='__main__':main(str(Path(sys.argv[1]).resolve()))

