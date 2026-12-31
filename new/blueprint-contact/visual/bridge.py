def draw(env):
    table,tx,box,line,plate,ink,green,sky,quiet=[env[k] for k in "table tx box line plate ink green sky quiet".split()]
    data=table("bridge.csv")
    s=tx(30,115,"Leaves",15,quiet,700)+tx(140,115,"Fraction with a start",15,quiet,700)+tx(935,115,"Trees admitted",15,quiet,700,"end")
    for n in range(1,6):
        y=150+50*(n-1)
        row=[r for r in data if int(r['cherries'])==n]
        a=sum(int(r['admitted_trees']) for r in row)
        b=int(row[0]['typed_total'])
        s+=tx(55,y+6,2*n,18,ink,650,"middle")+box(140,y-10,390,20,sky)+box(140,y-10,390*a/b,20,green)
        s+=tx(635,y+6,f'{100*a/b:.2f}%',17,green,700,"end",True)+tx(935,y+6,f'{a:,}',18,ink,600,"end",True)
    s+=line(30,385,950,385)+tx(30,419,'Each bar starts at zero and ends at 100%. A tree with several starts counts once.',17,quiet)
    return plate('bridge','Which typed trees can run as literal paths?','One fixed bracketing and one ordered actor sequence must survive every intermediate junction.',448,s)
