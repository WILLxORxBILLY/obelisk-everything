"""Standalone plate for the fifteen compiled Join schedules."""
def frontier(rows,plate,tx,box,line,ink,quiet,green,blue,orange):
    colors={'Dense':green,'Stride':blue,'Wide':orange}
    totals=[(v['scratch'],v['turns'],v['turns']+42*v['swaps']) for v in rows]
    ceilings=list(map(max,zip(*totals)))
    s=tx(30,120,'Layout',16,quiet,700)+tx(170,120,'Block',16,quiet,700,'end')
    for x,name in zip([200,430,672],['Clean scratch','Direct turns','Turns with line routing']):
        s+=tx(x,120,name,16,quiet,700)
    for i,(v,values) in enumerate(zip(rows,totals)):
        y=158+i*36+(i//5)*15
        col=colors[v['scheme']]
        if i%5==0:
            s+=line(30,y-25,950,y-25)+tx(30,y,v['scheme'],16,col,700)
        block=v.get('block',0)
        s+=tx(170,y,'opt' if block==-1 else f'{block:,}' if block else 'all',15,ink,500,'end',True)
        for x,width,right,value,ceiling in zip([200,430,672],[116,116,122],[389,640,950],values,ceilings):
            s+=box(x,y-12,width,12,'#e7efee')+box(x,y-12,round(width*value/ceiling,3),12,col)
            s+=tx(right,y,f'{value:,}',15,ink,500,'end',True)
    y=158+(len(rows)-1)*36+((len(rows)-1)//5)*15+28
    s+=line(30,y,950,y)+tx(30,y+31,'Opt minimizes scratch over ordered interval cuts. Each column scales to its own maximum.',16,ink,600)
    s+=tx(30,y+59,'Routing adds 42 turns per adjacent swap including the swaps that restore the original order.',16,quiet)
    return plate('frontier','Smaller workspaces change the route','Each row executes the same Join specification. “All” retains the entire forward pass until readout.',y+84,s)
