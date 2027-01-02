exec(open('models.py').read().split("for drop in")[0])
def two(D): return any(D[i][j] and D[j][i] for i in range(len(D)) for j in range(len(D)) if i!=j)
def summ(D,k_xor): return k_xor
print('A two-way difference is there, and one demand is left out (the demand "out of silence nothing" is left out throughout):')
for drop in [('quiet',),('quiet','self'),('quiet','tn'),('quiet','tu'),('quiet','tv')]:
    for name,want in (('some other difference is one-way',lambda s,x,D: two(D) and not s),('all two-way, self-answers differ',lambda s,x,D: two(D) and s and len({D[i][i] for i in range(len(D))})>1)):
        r=None
        for n in (2,3,4):
            r=search(n,drop,want)
            if r: break
        print(' left out',drop[1:] or '(nothing)','|',name,':',r or 'none up to 4 kinds')
