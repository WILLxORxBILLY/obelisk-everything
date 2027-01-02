# Check Lincoln's walls: on the L x L torus of places (other = next), the diagonal lines last (kernel of the table),
# they span the whole kernel for odd L, and with every-other-row and every-other-column they span it for even L.
def rank2(rows):
    piv={}; r=0
    for v in rows:
        while v:
            h=v.bit_length()-1
            if h in piv: v^=piv[h]
            else: piv[h]=v; r+=1; break
    return r
for L in range(3,13):
    N=L*L; idx=lambda x,y: (x%L)*L+(y%L)
    rows=[]
    for x in range(L):
        for y in range(L):
            rows.append(sum(1<<idx(x+dx,y+dy) for dx,dy in ((1,0),(-1,0),(0,1),(0,-1))))
    kdim=N-rank2(rows)
    def silent(v): return all(bin(v & r).count('1')%2==0 for r in rows)
    diag=[sum(1<<idx(i,i+c) for i in range(L)) for c in range(L)]+[sum(1<<idx(i,c-i) for i in range(L)) for c in range(L)]
    alt=[sum(1<<idx(x,y) for x in range(0,L,2) for y in range(L)), sum(1<<idx(x,y) for y in range(0,L,2) for x in range(L))] if L%2==0 else []
    rowline=sum(1<<idx(0,y) for y in range(L))
    print("L=%2d kernel %2d | diagonals all last: %s, span %2d | with alternate rows/cols: last %s, span %2d | one row lasts: %s" % (
        L, kdim, all(silent(d) for d in diag), rank2(diag), all(silent(a) for a in alt), rank2(diag+alt), silent(rowline)))
