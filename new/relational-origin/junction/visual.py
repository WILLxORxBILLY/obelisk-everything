"""Offline browser tests, figure generation and equality against Python state refinement."""
from pathlib import Path
import os,sys,shutil
from playwright.sync_api import sync_playwright
from graph import direct,one_run,subsets
from arity import precision
here=Path(__file__).resolve().parent
root=here.parent

def expected():
    V=range(4)
    edges=[(a,b) for a in V for b in V if a!=b]
    J=frozenset([1,2,3])
    ds=list(subsets(J))
    for mask in range(4096):
        g=[set() for _ in V]
        for i,(a,b) in enumerate(edges):
            if mask>>i&1:
                g[a].add(b)
        c=direct(g,J)
        answers={}
        for u in ds:
            local=len({c[j,0] for j in u})==len(u)
            live=one_run(g,u)
            durable=len({v for (j,x),v in c.items() if j in u})==sum(j in u for j,x in c)
            answers[u]=(local,live,durable)
        for p in range(0,16,2):
            u=frozenset(j for j in J if not (p>>j&1))
            yield [min(len(u-v) for v in ds if v<=u and answers[v][i]) for i in range(3)]

def render(t):
    for i,data in enumerate(t.evaluate((here/'plates.js').read_text()),1):
        path=root/'evidence'/f'junction-{i}.svg'
        if '--write' in sys.argv:
            path.write_text(data+'\n')
        assert path.read_text()==data+'\n'
        # Check all glyph bounds independently of the page's responsive scaling.
        clipped=t.evaluate("""s=>{
        let doc=new DOMParser().parseFromString(s,'image/svg+xml');
        if(doc.querySelector('parsererror')) throw Error('invalid SVG');
        let f=document.body.appendChild(document.importNode(doc.documentElement,true));
        f.style.width='1240px'; f.style.height='786px';
        let r=f.getBoundingClientRect(),out=[];
        for(let q of f.querySelectorAll('text')){
            let a=q.getBoundingClientRect();
            if(a.left<r.left+10||a.right>r.right-10||a.bottom>r.bottom||
               (a.top>r.top+208&&a.bottom<r.top+630&&a.left<r.left+620&&a.right>r.left+620))
                out.push(q.textContent)
        }
        f.remove();return out}""",data)
        assert not clipped,clipped

def tests(t):
    t.set_content((root/"junction.html").read_text())
    for w in [320,768,1380]:
        t.set_viewport_size({'width':w,'height':860})
        def fits():
            assert t.evaluate('document.documentElement.scrollWidth<=innerWidth')
            assert t.evaluate("Array.from(document.querySelectorAll('section,.card,aside,table,button')).every(e=>e.scrollWidth<=e.clientWidth+2)")
        fits()
        t.click('[data-graph="Chain"]')
        assert 'All later' in t.inner_text('#witness')
        t.click('[data-edge="tb"]')
        assert 'a and c' in t.inner_text('#witness')
        t.click('[data-probe="1"]')
        assert 'All later' in t.inner_text('#witness')
        for a in ['Fork','Safe sink','Bypass']:
            t.click(f'[data-graph="{a}"]')
            fits()
        for a in [1,2,0]:
            t.click(f'[data-out="{a}"]')
            assert ('dead' in t.inner_text('#swapAnswer'))==(a==0)
        for a in range(4):
            t.click(f'[data-row="{a}"]')
            for z in [1,2]:
                t.click(f'[data-z="{z}"]')
                t.click('[data-pos="17"]')
                assert ('Toggled' in t.inner_text('#execution'))==(a==3)
                t.click('[data-pos="34"]')
                assert 'Restored' in t.inner_text('#execution')
        for a in [3,6,10]:
            t.click(f'[data-k="{a}"]')
            assert ('Fail' in t.inner_text('#repeat'))==(a!=3)
        t.select_option('#q','12')
        t.select_option('#k','18')
        t.select_option('#d','72')
        fits()
        print('Viewport',w,'all controls and bounds passed')
    res=t.evaluate("""()=>Array.from({length:4096},(_,n)=>{
        const g=new Set(arcs.filter((_,i)=>n&(1<<i)));
        return Array.from({length:8},(_,i)=>analyse(g,i*2).prices)
    }).flat()""")
    assert len(res)==32768
    for i,(a,b) in enumerate(zip(res,expected(),strict=True)):
        assert a==b,(i,a,b)
    print('All 32,768 graph and probe settings agree with independent state search')
    phases=t.evaluate("""()=>Array.from({length:12*17*6},(_,i)=>
        minimum(1+Math.floor(i/102),2+Math.floor(i/6)%17,i%6))""")
    assert phases==[precision(q,k,h) for q in range(1,13) for k in range(2,19) for h in range(6)]
    tracks=t.evaluate("""()=>rows.flatMap((_,i)=>[1,2].map(z=>trace(i,z)))""")
    for i,v in enumerate(tracks):
        assert v==v[::-1] and v[17]==(3-v[0] if i>=6 else v[0])
    print('1,224 scale values and all eight forward/reverse trajectories checked')
    render(t)
    print('All four vector plates reproduced and text bounds checked')

if __name__=='__main__':
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
        t=b.new_page(offline=True,reduced_motion='reduce')
        t.set_default_timeout(4000)
        issues=[]
        t.on('pageerror',lambda e:issues.append(str(e)))
        tests(t)
        assert not issues,issues
        b.close()
