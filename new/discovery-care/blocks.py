"""Discover and measure command quotients of widths 2 through 5."""
from queue_bench import *
import struct
def generate(source,d):
    N=231
    entries=(source/'next.bin').read_bytes()
    A=[entries[j:j+N] for j in range(0,len(entries),N)]
    # An index in the active domain can be substituted by bytes.translate.
    trans=[t+bytes(256-N) for t in A]
    rows=[bytes(range(N))]
    code=Path('queue.c').read_text()
    prefix=code[:code.index('RUN pair')]
    suffix=code[code.index('int main(void)'):]
    names=['table','step','two']
    stats={};loads=[]
    for k in range(1,6):
        rows=[v.translate(t) for v in rows for t in trans]
        bank={};ids=[bank.setdefault(r,len(bank)) for r in rows]
        if k<2:continue
        capacity=N*len(bank)
        stats[k]=dict(classes=len(bank),jump=capacity,offsetBytes=4*len(ids))
        (d/f'offset{k}').write_bytes(struct.pack('<'+'I'*len(ids),*(N*i for i in ids)))
        (d/f'jump{k}').write_bytes(b''.join(bank))
        prefix+=f'static unsigned offsets{k}[{len(rows)}];static unsigned char jump{k}[{capacity}];\n'
        loads.append(f''' LOAD(offsets{k},"offset{k}");LOAD(jump{k},"jump{k}");
        for(unsigned u=0;u<{len(rows)};u++)for(unsigned s=0;s<STATES;s++){{
            unsigned j=s;
            for(int p={k-1};p>=0;p--)j=next[STATES*((u>>(3*p))&7)+j];
            assert(j==jump{k}[offsets{k}[u]+s]);}}''')
        for jump in [0,1]:
            if not jump and k==2:continue
            label=('batch' if jump else 'serial')+str(k)
            names.append(label)
            key='|'.join(f'((unsigned)v[t+{i}]<<{3*(k-i-1)})' for i in range(k))
            prefix+=f'''RUN {label}(unsigned char*v,uint64_t*dest){{
  unsigned i=enter[5];uint64_t sum=0;assert(N%{k}==0);
  for(int t=0;t<N;t+={k}){{
    unsigned j=i;\n'''
            if jump:prefix+=f'    i=jump{k}[offsets{k}[{key}]+i];\n'
            for a in range(k):
                prefix+=f'    unsigned z{a}=STATES*v[t+{a}]+j; SEND(t+{a},ans[z{a}]); j=next[z{a}];\n'
            if not jump:prefix+='    i=j;\n'
            prefix+='  }return sum;\n}\n'
    prefix+='static uint64_t (*methods[])(unsigned char*,uint64_t*)={'+','.join(names)+'};\n'
    suffix=suffix.replace('  verify();','  verify();\n'+'\n'.join(loads)).replace('k<4','k<10').replace('(r+5+k)%4','(r+11+k)%10').replace('r<16','r<10').replace('z<64','z<32').replace('target*64','target*32').replace('64*N','32*N')
    assert len(names)==10
    (d/'block.c').write_text(prefix+suffix)
    return names,stats
def run(source,out):
    t=time.perf_counter()
    with tempfile.TemporaryDirectory() as tmp:
        d=Path(tmp)
        data=list(source.glob('*.bin'))+[Path('../discovery-marker/machine')/n for n in ['returns.bin','raw.bin']]
        for p in data:shutil.copy(p,d/p.name)
        names,sizes=generate(source,d);gen=time.perf_counter()
        cmd=['gcc','-O3','-march=native','-std=gnu11','-falign-functions=64',d/'block.c']
        subprocess.run(cmd+['-o',d/'bench'],check=True)
        compiled=time.perf_counter()
        result=dict(cmd=[str(x) for x in cmd[:-1]],generation=gen-t,compile=compiled-gen,sizes=sizes,sha=hashlib.sha256((d/'bench').read_bytes()).hexdigest(),trials=[],checks={})
        cpu=sorted(os.sched_getaffinity(0))
        for i in range(3):
            for c in cpu[i:]+cpu[:i]:
                r=subprocess.check_output(['taskset','-c',str(c),'./bench'],text=True,cwd=d)
                rec=dict(cpu=c,trial=i)
                for j,k in enumerate(['returns','mixed']):
                    dat={n:[] for n in names}
                    for line in r.splitlines():
                        s,m,v,h=line.split()
                        if int(s)==j:
                            assert result['checks'].setdefault(k,h)==h
                            dat[names[int(m)]].append(float(v))
                    assert all(len(v)==10 for v in dat.values())
                    rec[k]=dict(ns=dat,median={n:statistics.median(v) for n,v in dat.items()})
                result['trials'].append(rec)
        result['wall']=time.perf_counter()-t
        for k in ['returns','mixed']:
            result[k]={}
            for n in names:
                a=[r[k]['median'][n] for r in result['trials']]
                diff=[v-r[k]['median']['batch2'] for v,r in zip(a,result['trials'])]
                result[k][n]=dict(ns=statistics.median(a),paired=statistics.median(diff),wins=sum(v>0 for v in diff))
            print(k,result[k])
        out.write_text(json.dumps(result,indent=1)+'\n')
if __name__=='__main__':run(Path(sys.argv[1]),Path(sys.argv[2]))
