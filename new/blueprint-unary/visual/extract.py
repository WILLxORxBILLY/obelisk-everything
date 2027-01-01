"""Lift larger exact placement values from the unchanged Rust recurrence in scratch."""
import json,os,sys,re,tempfile,subprocess as sp,shutil,hashlib,ast,math
from pathlib import Path
s=Path(__file__).resolve().parent
rust=s.parent/'rust'
cases=['seed','yes','no','three','wide']
def read():
    text=(rust/'panel.log').read_text()
    tab=[]
    for line in text.splitlines():
        if line.startswith("p="):
            p,q,states,part,l,d=re.fullmatch(r'p=(\d+) bank=(\[.+?\]) states=(\d+) partitions=(\d+) Lucas residues=(\[.+?\]) Delta mod p=(\d+)',line).groups()
            q=ast.literal_eval(q.replace("true","True").replace("false","False"))
            tab.append(dict(p=int(p),q=[a if b else -a for a,b in q],states=int(states),count=int(part),res=json.loads(l),z=int(d)))
        if line.startswith("  exact Delta="):tab[-1]['exact']=line.split('=')[1]
    return dict(zip(cases,[tab[i] for i in [0,5,6,7,8]]))
def obtain():
    bank=read()
    with tempfile.TemporaryDirectory() as t:
        a=Path(t)/'probe'
        shutil.copytree(rust,a,ignore=shutil.ignore_patterns('target'))
        src=a/'src/main.rs'
        code=src.read_text()
        assert code.count('fn main() {')==1
        stem=code.replace('fn main() {','fn original_main() {')
        src.write_text(stem+"""
fn main() {
    let args=env::args().skip(1).collect::<Vec<_>>();
    if args.is_empty(){original_main();return;}
    let row=parse(&args[1..]);
    let m=args[0].parse().unwrap();
    for z in Net::new(&row).sample(m,None){println!("{z}");}
}
""")
        env={**os.environ,'CARGO_TARGET_DIR':str(a/'target')}
        sp.run(['cargo','build','--quiet','--locked','--release'],cwd=a,env=env,check=True)
        for k,v in bank.items():
            m=max(10,(len(v['q'])//3)*v['p'])
            v['C']=sp.check_output([a/'target/release/unary29',str(m),*map(str,v['q'])],cwd=a,env=env,text=True).splitlines()
    return json.dumps(bank,separators=(',',':'))+'\n'
if __name__=='__main__':
    data=obtain()
    if '--record' in sys.argv:(s/'samples.json').write_text(data)
    assert (s/'samples.json').read_text()==data
    print('Exact placements reproduced from the Rust recurrence')
