"""Read a relation after disconnection, store a new target, then invert after disconnecting it too."""
from circuit import *
from network import patterns
def deck():
    generate()
    base=Path("Memory.cir").read_text().splitlines()
    lines=['Obelisk IV - disconnected sources and delayed return',base[3],
           '.subckt cell d2 d3 d4 d5 delta z0 probe']
    lines+=base[9:base.index('.control')]+['.ends cell']
    def supply(node,fn):
        pts=[(0,0)]
        for i,(u,v,t) in enumerate(patterns):
            for start,end,value in fn(u,v,t):
                a=36*i+start
                b=36*i+end
                pts.extend([(a,0),(a+.00001,value),(b,value),(b+.00001,0)])
        lines.append(f'V{node} {node} 0 PWL('+' '.join(f'{x:.6f} {y}' for x,y in pts)+')')
    supply('u',lambda u,v,t:[(.1,8.2,u)])
    supply('v',lambda u,v,t:[(.1,8.2,v)])
    supply('bias',lambda *_:[(.1,8.2,18)])
    supply('fix',lambda *_:[(.1,8.2,3.25)])
    supply('an',lambda *_:[(.1,8.2,.43),(12.2,35.9,.43)])
    supply('t',lambda u,v,t:[(12.3,20.5,t)])
    supply('write',lambda *_:[(12.3,20.5,1)])
    supply('back',lambda *_:[(24.6,32.8,1)])
    lines+=['Vkeep keep 0 .43','Gu 0 sum u 0 4.15','Gv 0 sum v 0 4.15','Rsum sum 0 1',
            'Xn sum bias fix 0 nd nz an cell']
    for src in 'nd':
        lines.append(f'B{src} {src} 0 V=max(0,min(1,0.5-50*v({src}d)))')
    for role,enable,left,right in [('d','write','n','t'),('r','back','n','d')]:
        for src in [left,right]:
            name=role+src
            lines+=[f'B{name}p {name}p 0 V=3.25*(1-v({src}))*v({enable})',
                    f'B{name}m {name}m 0 V=22*v({src})*v({enable})']
        lines.append(f'X{role} {role}{left}p {role}{left}m {role}{right}p {role}{right}m {role}d {role}z keep cell')
    lines+=['.control','set noaskquit','set numdgt=13','set wr_singlescale',
            'tran 0.02 288 0 0.02 uic',
            'wrdata gap.dat v(nz) v(dz) v(rz) v(nd) v(dd) v(rd) v(sum) v(bias) v(fix) v(an) v(write) v(t) v(back) v(dnp) v(dnm) v(dtp) v(dtm)',
            'quit','.endc','.end']
    Path('Gap.cir').write_text('\n'.join(lines)+'\n')

def run():
    deck()
    with tempfile.TemporaryDirectory() as wd:
        p=subprocess.run(['ngspice','-n','-b',str(Path('Gap.cir').resolve())],cwd=wd,capture_output=True,text=True)
        if p.returncode or not Path(wd,'gap.dat').exists():raise RuntimeError((p.stdout+p.stderr)[-1200:])
        a=np.loadtxt(Path(wd,'gap.dat'))
    assert a[-1,0]>=287.999 and np.isfinite(a).all()
    rows=[]
    traces=[]
    for i,(u,v,t) in enumerate(patterns):
        def window(l,h):
            w=a[(a[:,0]>=i*36+l)&(a[:,0]<=i*36+h)]
            assert len(w)>3
            return w
        n=(1-u)*(1-v)
        assert np.max(abs(window(8.21,12.19)[:,7:]))<1e-10
        assert np.min((-1)**n*window(8.21,35.89)[:,1])>.95
        assert np.max(abs(window(8.21,35.89)[:,7:10]))<1e-10
        assert np.min((-1)**(n^t)*window(20.51,35.89)[:,2])>.95
        assert np.max(abs(window(20.51,35.89)[:,[11,12,14,15,16,17]]))<1e-10
        signs=np.array([(-1)**v for v in (n,n^t,t)])
        end=window(32.9,35.89)
        assert np.min(end[:,4:7]*signs)>.023
        rows.append([1-u,1-v,t,*map(int,end[-1,4:7]<0)])
        times=np.arange(1,361)/10
        traces.append(np.column_stack([times]+[np.interp(36*i+times,a[:,0],u) for u in a[:,1:7].T]).round(7).tolist())
    assert rows==json.loads(Path('chain.json').read_text())['rows']
    return dict(rows=rows,traces=traces)
if __name__=='__main__':print(json.dumps(run(),separators=(',',':')))
