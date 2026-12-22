"""Product construction checks. The all-t lower bound is a written argument."""
from certify import *

def run():
    m,f,neg=read()
    e=json.loads(Path('encodings.json').read_text())[0]
    # Three output bits per Pauli letter are unnecessary. Use two, little endian.
    def join(x,y,w):return x|(y<<w)
    count=0
    for a,b in product(range(1,64),repeat=2):
        assert pairing(a,b<<6)==0
        for F,w in [(f,6),(e['pauli'],10)]:
            x=join(F[a],0,w);y=join(0,F[b],w)
            assert x^y==join(F[a],F[b],w)
            assert phase(x,y)==0
            # Tensor signs on a mixed label are defined as the product of the two signs.
        count+=1
    print('Two copies:',count,'cross-copy products checked for both zero encodings.')
    for t in range(1,9):
        for F,w in [(f,6),(e['pauli'],10)]:
            seq=[y<<(w*j) for j in range(t) for y in F]
            assert rank(seq)==t*rank(F)
            for j in range(t):
                for a,b,c in m:
                    x,y,z=[F[k]<<(w*j) for k in (a,b,c)]
                    assert x^y==z and (phase(x,y)+2*len(neg&{a,b,c}))%4==0
        q=8**t
        assert (32**t)//(2*q)==2**(2*t-1)
        print(t,'copies | triples',26*t+3969*t*(t-1)//2,'| lift',32**t,'| device',2*q,'| ratio',2**(2*t-1))
if __name__=='__main__':
    assert __debug__
    run()
