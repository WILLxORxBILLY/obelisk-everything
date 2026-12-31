"""Offline checks against the Python models and scriptable plate export."""
import os,shutil,sys
from pathlib import Path
from playwright.sync_api import sync_playwright
from bank import reachable,reduce_rows,chart,parity
from access import nonsingular
from receipt import B,Q,turn

here=Path(__file__).resolve().parent
root=here.parent

def render(t):
    for i,s in enumerate(t.evaluate((here/'plates.js').read_text()),1):
        path=root/'evidence'/f'silence-{i}.svg'
        if '--write' in sys.argv:
            path.write_text(s+'\n')
        assert path.read_text()==s+'\n'
        bad=t.evaluate("""s=>{
            const doc=new DOMParser().parseFromString(s,'image/svg+xml');
            if(doc.querySelector('parsererror')) throw Error('SVG parse failure');
            const f=document.body.appendChild(document.importNode(doc.documentElement,true));
            f.style.width='1240px';f.style.height='785px';
            const r=f.getBoundingClientRect(),out=[];
            for(const e of f.querySelectorAll('text')){
                const a=e.getBoundingClientRect();
                if(a.left<r.left+10||a.right>r.right-10||a.bottom>r.bottom||
                 (a.top>r.top+213&&a.bottom<r.top+630&&a.left<r.left+620&&a.right>r.left+620))
                    out.push(e.textContent);
            }
            f.remove();return out
        }""",s)
        assert not bad,(i,bad)
    print('Four SVG figures regenerated, parsed and checked for clipping')

def controls(t):
    for w in (320,768,1380):
        t.set_viewport_size(dict(width=w,height=875))
        def fits():
            assert t.evaluate('document.documentElement.scrollWidth<=innerWidth')
            assert t.evaluate("""Array.from(document.querySelectorAll('section,.card,aside,table,button')).every(e=>e.scrollWidth<=e.clientWidth+2)""")
        for i in range(4):
            t.click(f'[data-pair="{i}"]')
            t.click('[data-h="1"]')
            t.click('[data-i="0"]')
            assert 'ruled out' in t.inner_text('#compatible')
            t.click('[data-i="1"]')
            assert ('forced' in t.inner_text('#compatible'))==(i in [1,2])
            t.click('[data-i="2"]')
            assert 'undetermined' in t.inner_text('#compatible')
        for i in range(3):
            t.click(f'[data-case="{i}"]')
            assert '1 table satisfies' in t.inner_text('#rankAnswer')
            t.click('#clear')
            t.click('#restore')
            t.locator('[data-tag]').first.click()
            fits()
        t.click('[data-case="2"]')
        t.uncheck('#nd')
        assert '4 tables satisfy' in t.inner_text('#rankAnswer')
        t.click('#reset')
        assert 'Separated' in t.inner_text('#survives')
        t.click('[data-act="1"]')
        assert 'Collision' in t.inner_text('#survives')
        t.click('#none')
        t.click('[data-fresh="3"]')
        assert 'Collision' in t.inner_text('#survives')
        t.click('#all')
        t.locator('#depth').fill('12')
        assert '8191' in t.inner_text('#level')
        t.select_option('#m','12')
        t.select_option('#t','32')
        fits()
        print('Viewport',w,'input, promise, evidence, continuation and depth tests passed')

def model(t):
    result=t.evaluate("""()=>presets.flatMap(tags=>list(1<<tags.length).flatMap(h=>
        [false,true].map(nd=>{
           let a=tags.filter((v,i)=>h&(1<<i)),r=solve(new Set(a),nd);
           return [a,nd,r.laws,r.rank,r.full,r.bits]
        })))""")
    M=chart(4)[1]
    for tags,nd,laws,r,full,bits in result:
        R=reduce_rows((M[x],1^parity(x)) for x in tags)
        A=[b for b in range(1,64) if (not nd or nonsingular(b)) and all(parity(u&b)==v for u,v in R)]
        assert A==laws and len(R)==r and reachable(4,set(tags)|{1,2,4,8})==full
        for j in range(6):
            vals={b>>j&1 for b in A}
            assert bits[j]==(next(iter(vals)) if len(vals)==1 else '?')
    print(len(result),'tag and prior combinations agree with independent linear systems')
    counts=t.evaluate("""()=>list(32768).map(h=>{
        let S=new Set(V.filter(x=>h&(1<<(x-1)))),T=new Set(V.filter(x=>Q(x)===0));
        let o=inspect(S,new Set()),r=inspect(T,S);
        return [o.Y.size,o.both.length,r.both.length]
    })""")
    V=set(range(1,16))
    X={x for x in V if not Q(x)}
    for h,(hits,both,later) in enumerate(counts):
        allowed={x for x in V if h>>(x-1)&1}
        Y={a^b for a in allowed for b in allowed if B(a,b)}
        assert (len(Y),len(Y&allowed))==(hits,both)
        # Independent equivalence closure of permutation edges.
        part={x:{x} for x in V}
        for a in allowed:
            for z in V:
                w=turn(a,z)
                if w not in part[z]:
                    joined=part[w]|part[z]
                    for k in joined:
                        part[k]=joined
        assert later==sum(bool(part[x]&X and part[x]-X) for x in V)
    print('All 32,768 initial alphabets and all 32,768 later menus on a maximal preparation agree')

if __name__=='__main__':
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
        t=b.new_page(offline=True,reduced_motion='reduce')
        t.set_default_timeout(5000)
        errors=[]
        t.on('pageerror',lambda e:errors.append(str(e)))
        t.set_content((root/'silence.html').read_text())
        render(t)
        controls(t)
        model(t)
        assert not errors,errors
        b.close()
