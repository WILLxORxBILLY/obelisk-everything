"""Only the strict upper triangle traverses the response channel."""
from algebra import pairs
from noise.rows import code, encode_matrix, decode_matrix

def repair(c,a):
    p=pairs(c.length)
    if len(a)!=len(p) or any(b not in (0,1) for b in a): raise ValueError('bad word')
    b=[[0]*c.length for i in range(c.length)]
    for (i,j),v in zip(p,a): b[i][j]=b[j][i]=v
    # Hamming case only. Guess one bad edge. Remaining <= 4 matrix errors.
    guess=[None]+(p if c.distance==3 else [])
    radius=3 if c.distance==3 else c.matrix_radius//2
    for pair in guess:
        if pair:
            i,j=pair
            b[i][j]^=1; b[j][i]^=1
        try:
            rows=decode_matrix(c,b)
        except ValueError:
            continue
        finally:
            if pair:
                i,j=pair
                b[i][j]^=1; b[j][i]^=1
        if any((v>>i)&1 for i,v in enumerate(rows)): continue
        if any((rows[i]>>j ^ rows[j]>>i)&1 for i,j in pairs(c.k)): continue
        w=encode_matrix(c,rows)
        if sum(w[i][j]!=v for (i,j),v in zip(p,a))<=radius:
            return [(rows[i]>>j)&1 for i,j in pairs(c.k)]
    raise ValueError('no alternating word in radius')

def panel(k,entry,pad=0):
    c=code(k,pad)
    return repair(c,[entry(c.masks[i],c.masks[j]) for i,j in pairs(c.length)])

