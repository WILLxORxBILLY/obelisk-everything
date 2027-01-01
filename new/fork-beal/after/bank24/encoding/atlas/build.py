"""Construct the offline view from public checker outputs and recompilations."""
import hashlib,json,sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
import chart as c

def artifact(name,b):
    p=Path(name)
    if '--write' in sys.argv:p.write_bytes(b)
    assert p.read_bytes()==b
    print(name,len(b),hashlib.sha256(b).hexdigest())
def setup():
    a=json.loads(Path('../controls.json').read_text())
    f=a['fixture']
    n,k,x,T=2,2,f['x'],f['D']
    assert c.emit(n,k,x,T)==f['bits']
    p=c.params(2,2)
    rows=[]
    for s in a['sizes']:
        assert c.params(s['n'],2)==s
        h=sum(len(c.gamma(s[v]))for v in ['n','k','V','C'])
        sign=s['n']+s['p']+4+12*s['G']
        assert s['L']==h+2*s['C']+sign*(s['r']+1)
        rows.append([str(t)for t in (s['n'],1<<s['n'],s['C'],s['V'],s['r'],h,2*s['C'],sign,sign*s['r'],s['L'])])
    for a0 in a['tariff']:
        for w,m,r in a0['rows']:
            for g,val in zip(('omit','read'),(m,r)):
                if val!=None:assert len(c.compile_bank(a0['n'],2,w,g)['gates'])==val
        assert len(c.compile_bank(a0['n'],2,2,'joint')['gates'])==a0['joint']
    nets={str(w):{g:c.compile_bank(2,2,w,g)for g in ('omit','read')if g=='omit'or w>=2} for w in range(1,11)}
    base=c.emit(2,2,0,'0'*8)
    flips=[[j for j,(l,r)in enumerate(zip(base,c.emit(2,2,(1<<i)&3,format((1<<i)>>2,'08b')[::-1]),strict=True)) if l!=r]for i in range(10)]
    assert len(set(sum(flips,[])))==sum(map(len,flips))
    for i in range(1024):
        digits=list(base)
        for j in range(10):
            if i>>j&1:
                for v in flips[j]:digits[v]=str(int(base[v])^1)
        assert ''.join(digits)==c.emit(2,2,i&3,format(i>>2,'08b')[::-1])
    return dict(cost=a['tariff'],size=rows,fixture=f,base=base,flips=flips,nets=nets)

if __name__=='__main__':
    D=setup()
    print('PASS 1024 affine pulls, 15 exact layouts,',sum(len(t['rows'])for t in D['cost']),'price rows')
    url='https://github.com/WILLxORxBILLY/obelisk-everything/blob/codex/fork-beal-saturation-24d3d68/new/fork-beal/after/bank24/encoding/'
    html=Path('page.template').read_text().replace('@ROOT@',url).replace('@SOURCE@',json.dumps(D,separators=(',',':')))
    artifact('index.html',html.encode())
