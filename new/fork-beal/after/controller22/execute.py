"""One netlist -> native controller, gate-level HDL, test harness. No tables in the design."""
import sys,pathlib,subprocess,tempfile,os
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from synth import *
from native import run,plus,array
def keep(name,s):
    p=Path('cad')/name
    if '--write' in sys.argv:p.write_text(s)
    assert p.read_text()==s
def emit(name,net):
    S=net['private']
    cases=list(product(range(85),range(5)))
    tests=[(stimulus(i,a,S),spec(i,a,S))for i,a in cases]
    lines=['# One invocation per row. Only grade, private bits and one-hot offer are inputs.',
           'model Controller { case 425 }']
    wires=[];rtl=['module controller(input wire [16:0] x,output wire [17:0] y);']
    for j in range(17):
        wires.append('x'+str(j))
        lines.append('read x%d = '%j+array([v>>j&1 for v,_ in tests]))
    def lin(u):return plus([wires[i] for i in indices(u)]) if u else 'other(x0,x0)'
    def hd(u):return '('+(' ^ '.join('x[%d]'%i if i<17 else wires[i] for i in indices(u)) or "1'b0")+')'
    for j,(u,v) in enumerate(net['gates']):
        w='p'+str(j)
        lines.append('read '+w+' = change('+lin(u)+','+lin(v)+')')
        rtl.append(' wire '+w+' = '+hd(u)+' & '+hd(v)+';')
        wires.append(w)
    for j,u in enumerate(net['outputs']):
        lines.append('read y%d = '%j+lin(u))
        rtl.append(' assign y[%d] = '%j+hd(u)+';')
    rtl.append('endmodule')
    keep(name+'.v','\n'.join(rtl)+'\n')
    lines+=['# Verification boundary. None of these columns feeds the circuit.',
            'read ones = '+lin(ONE),'read zeros = other(ones,ones)']
    for j in range(18):
        lines+=['read expected%d = '%j+array([v>>j&1 for _,v in tests]),
                'read error%d = other(y%d,expected%d)'%(j,j,j),
                'prove force(ones,1,error%d,0)'%j]
    lines+=['prove force(zeros,0,y12,"free")','prove force(zeros,1,y12,"infeasible")',
            'refute covers('+array(wires[:8]+wires[12:17])+',y12)',
            'prove covers('+array(wires[:17])+',y12)',
            'prove force(y17,1,y12,0)','prove force(y13,1,y14,"free")',
            'prove force(y15,0,y16,0)']
    vals,receipt=run(Path(sys.argv[1]).resolve(),'cad/'+name,'\n'.join(lines)+'\n')
    assert receipt['cost']['change']==net['price']
    returned=[sum(vals['y'+str(k)][r]<<k for k in range(18))for r in range(425)]
    assert returned==[y for _,y in tests]
    stimuli=[]
    for n,w in enumerate(data['words']):
        i=data['signed'][-1][n]
        for a,b in enumerate(abc):
            v=returned[5*i+a];ok=w+b in data['words']
            assert v>>12&1==ok
            r=w+b if ok else w
            assert (v>>13&15)==int(w in data['terms'])+2*data['terms'].get(w,0)+4*int(r in data['terms'])+8*data['terms'].get(r,0)
            stimuli.append((w+b,v))
    # Native replay checks the relation. HDL wires the outputs back at each later tick.
    tb=['module bench; reg [16:0] x; wire [17:0] y; controller c(x,y); initial begin']
    for w,v in stimuli:
        tb.append("x[11:0]=12'd%d;"%(128+256*S[0]))
        for i,a in enumerate(w):
            tb.append("x[16:12]=5'd%d; #1;"%(1<<abc.index(a)))
            if i+1<len(w):tb.append("x[11:0]=y[11:0];")
        tb.append("if (y!==18'd%d) $fatal(1,\"%s\");"%(v,w))
    tb.append('$display("PASS 1155 prefix offers with feedback"); end endmodule')
    with tempfile.TemporaryDirectory()as d:
        bench=Path(d)/'tb.v';bench.write_text('\n'.join(tb)+'\n')
        compiled=Path(d)/'sim'
        opts=['-B'+os.environ['IVL']] if os.getenv('IVL') else []
        subprocess.run(['iverilog']+opts+['-g2012','-o',compiled,'cad/'+name+'.v',bench],check=True)
        assert subprocess.check_output(['vvp',compiled]).strip()==b'PASS 1155 prefix offers with feedback'
    print('PASS feedback on',len(stimuli),'prefix offers including',len(data['traps']),'traps')
    return receipt
if __name__=='__main__':
    nets=json.load(open('nets.json'))
    save('cad/execution.json',{name:emit(name,n) for name,n in nets.items()})
