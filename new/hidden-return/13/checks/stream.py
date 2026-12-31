from pairs import corner
for p in range(5,41):
    for high in (0,1):
        print(p,high)
        for q,a,c,b in corner(p,high):
            assert (p*q).denominator==1
            for _ in range(int(p*q)):print(a,c,b)
