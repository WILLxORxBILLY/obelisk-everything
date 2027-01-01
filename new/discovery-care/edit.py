from packed import *
def encode(g):
    return str(len(g['nodes']))+'\n'+''.join(f'{1 if t=="other" else 3} {a} {b}\n' for t,a,b in g['nodes'])+' '.join(map(str,g['roots']))+'\n'
def decode(p):
    rows=[list(map(int,line.split())) for line in Path(p).read_text().splitlines()]
    g=Net(13)
    @functools.cache
    def emit(i):
        t,*v=rows[i]
        if t==0:return i
        if t==3:return g.op('change',*map(emit,v))
        return g.parity(list(map(emit,v)))
    for i,row in enumerate(rows):
        if row[0]==3:emit(i)
    g.roots=[emit(i) for i,r in enumerate(rows) if r[0]==2]
    return g.result()
if __name__=='__main__':
    g=readnet(sys.argv[1]);y=struct.unpack('<8192Q',Path(sys.argv[2]).read_bytes())
    p=Path(os.environ['OUT'])/'plan'
    proc=subprocess.run([sys.argv[3],sys.argv[4],sys.argv[5],p],input=encode(g),text=True,capture_output=True,check=True)
    a=decode(p)
    print(proc.stdout,verify_all(a,y))
    dump('net.json',a)
    dump('trace.json',dict(summary=proc.stdout,log=proc.stderr))
