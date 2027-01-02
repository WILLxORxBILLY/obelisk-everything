"""Closed electrical chain: NOR, parity turn and inverse. No software in the loop."""
from circuit import *
import itertools
patterns=list(itertools.product([0,1],repeat=3))

def deck():
    generate()
    base=Path("Memory.cir").read_text().splitlines()
    lines=['Obelisk IV - three continuous cells, one forward turn and one inverse',base[3],
           '.subckt cell d2 d3 d4 d5 delta pow0 pow1 z0 z1 z2',base[4]]
    lines+=base[9:base.index('.control')]+['.ends cell']
    for i,name in enumerate('uvt'):
        pts=[(0,patterns[0][i])]
        for n,(old,new) in enumerate(zip(patterns,patterns[1:]),1):
            pts.extend([(25*n,old[i]),(25*n+.001,new[i])])
        lines.append('V'+name+' '+name+' 0 PWL('+' '.join(f'{x} {y}' for x,y in pts)+')')
    # Two independent transconductances into a unit resistor. The constant rail opposes them.
    lines+=['Gu 0 sum u 0 4.15','Gv 0 sum v 0 4.15','Rsum sum 0 1','Vbias bias 0 18',
            'Vfix fix 0 3.25','Xn sum bias fix 0 nd np nm nz nx ny cell']
    for source in 'nd':
        lines.append(f'B{source} {source} 0 V=max(0,min(1,0.5-50*v({source}d)))')
    for source in 'ntd':
        lines+= [f'B{source}pdrv {source}pdrv 0 V=3.25*(1-v({source}))',
                 f'B{source}mdrv {source}mdrv 0 V=22*v({source})']
    lines+=['Xd npdrv nmdrv tpdrv tmdrv dd dp dm dz dx dy cell',
            'Xr npdrv nmdrv dpdrv dmdrv rd rp rm rz rx ry cell',
            '.control','set noaskquit','set numdgt=13','set wr_singlescale',
            'tran 0.02 200 0 0.02 uic',
            'wrdata chain.dat v(nz) v(dz) v(rz) v(nd) v(dd) v(rd) v(n) v(d)',
            'quit','.endc','.end']
    Path('Turn.cir').write_text('\n'.join(lines)+'\n')

def check():
    deck()
    with tempfile.TemporaryDirectory() as wd:
        p=subprocess.run(['ngspice','-n','-b',str(Path('Turn.cir').resolve())],cwd=wd,capture_output=True,text=True)
        if p.returncode or not Path(wd,'chain.dat').exists():raise RuntimeError((p.stdout+p.stderr)[-1600:])
        a=np.loadtxt(Path(wd,'chain.dat'))
    assert a[-1,0]>=199.999 and np.isfinite(a).all()
    rows=[]
    for i,(u,v,t) in enumerate(patterns):
        n=int(not (u or v))
        signs=np.array([(-1)**b for b in [n,n^t,t]])
        row=[]
        for j,s in enumerate(signs):
            w=a[(a[:,0]>=25*i+.001+8*(j+1))&(a[:,0]<=25*i+25)]
            assert len(w)>10 and min(s*w[:,j+1])>1.05 and min(s*w[:,j+4])>.023
            row.append(int(w[-1,j+4]<0))
        rows.append([1-u,1-v,t,*row])
    points=np.arange(1,2001)/10
    z=np.column_stack([points]+[np.interp(points,a[:,0],u) for u in a[:,1:7].T])
    return dict(rows=rows,columns='x y t xy updated restored'.split(),trace=z.round(7).tolist())
if __name__=='__main__':print(json.dumps(check(),separators=(',',':')))
