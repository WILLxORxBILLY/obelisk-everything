"""Offline checks against the Python models and scriptable plate export."""
import os,shutil,sys
from pathlib import Path
from playwright.sync_api import sync_playwright
from trees import *
from law import trial
here=Path(__file__).resolve().parent
root=here.parent

def render(t):
    for i,s in enumerate(t.evaluate((here/'plates.js').read_text()),1):
        path=root/'evidence'/f'partition-{i}.svg'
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
    print('Five SVG figures regenerated, parsed and checked for clipping')

def controls(t):
    for width in (320,768,1380):
        t.set_viewport_size(dict(width=width,height=850))
        def fits():
            assert t.evaluate('document.documentElement.scrollWidth<=innerWidth'), t.evaluate("Array.from(document.querySelectorAll('body *')).filter(e=>e.getBoundingClientRect().right>innerWidth+1).slice(0,8).map(e=>[e.nodeName,e.id,e.getBoundingClientRect().right])")
            bad=t.evaluate("""Array.from(document.querySelectorAll('section,.card,aside,table,button,.bar,.stat,.big')).filter(e=>e.scrollWidth>e.clientWidth+2).map(e=>[e.className,e.id,e.innerText.slice(0,52)])""")
            assert not bad,bad
        for k,n in enumerate([10,3,1,1]):
            t.click(f'[data-ev="{k}"]')
            assert t.inner_text('#remain').startswith(str(n)+' ')
        t.click('#typed')
        assert '4 compatible laws' in t.inner_text('#answer')
        t.click('#typed')
        assert '1 compatible law' in t.inner_text('#answer')
        t.click('#loop')
        assert 'physical reference' in t.inner_text('#verdict')
        t.click('#reset')
        t.click('[data-a="1"]')
        assert 'loses' in t.inner_text('#verdict')
        t.click('#undo')
        assert 'Both' in t.inner_text('#verdict')
        t.select_option('#rank','10')
        t.select_option('#bias','plane')
        t.locator('#mix').fill('100')
        assert 'undefined' in t.inner_text('#mass')
        t.select_option('#bias','left')
        t.select_option('#mark','3')
        t.select_option('#probe','3')
        assert 'Signed mean -1' in t.inner_text('#defect')
        t.select_option('#tr','10')
        t.locator('#height').fill('10')
        fits()
        t.select_option('#tr','6')
        t.locator('#height').fill('5')
        assert '26,050,010,246,960' in t.inner_text('#total')
        assert t.is_disabled("#top")
        for _ in range(5):
            t.click('#left')
        assert t.is_disabled('#right') and 'Fresh 61' in t.inner_text('#branch')
        t.click('#up')
        t.click('#right')
        assert 'Fresh 4' in t.inner_text('#branch')
        t.click('#top')
        t.select_option('#rank','4')
        t.locator('#mix').fill('50')
        t.select_option('#bias','plane')
        assert '2.3921' in t.inner_text('#stats')
        fits()
        print('Viewport',width,'role evidence, loop, erased mark, zero hits, probes, packet controls passed')

def model(t):
    for i in range(8):
        for typed in (False,True):
            good=[]
            for v in [0,4,8,12]:
                f=lambda x:x^3 if B(x,v) else x
                if all(B(f(a),f(b)) and (not typed or not (Q(f(a)) or Q(f(b))))
                       for j,(a,b) in enumerate([(4,8),(4,9),(5,8)]) if i>>j&1):
                    good.append(v)
            assert t.evaluate('([i,t])=>star(i,t).alive',[i,typed])==good
    print('All 16 role and evidence variants agree with the four native specimens')
    for k,S in enumerate([[],[1,2],[1,2,15],[3,14]]):
        answers=t.evaluate('k=>matrix(k).valid',k)
        assert answers==[a for a in range(16) if not Q(a) and all(not B(a,u) for u in S)]
    ways=t.evaluate("""()=>V.flatMap(a=>V.flatMap(b=>V.map(c=>path([a,b,c]).at(-1))))""")
    from model import T
    for cmd,row in zip(product(range(1,16),repeat=3),ways):
        ref=32
        z=3
        for a in cmd:
            u=a+16*(1-Q(a))
            ref,z=T(u,ref),T(u,z)
        assert row==[cmd[-1],z%16,ref%16,ref>>4&1] and not B(z,ref)
    print(len(ways),'three-command transports match independent six-coordinate turns')
    for r in (2,4,6,8,10):
        X,Y,E=support(r)
        for mode in ('plane','atom','left'):
            for b in (0,1,3,4):
                G,hm,hp,er,delta,dhat=t.evaluate("""([r,m,b])=>{
                    const l=trial(r,m,b/4);return [l.G,l.hm,l.hp,l.er,l.delta,l.inferred]
                }""",[r,mode,b])
                if mode!='left':
                    assert abs(delta-dhat)<1e-10
                if b==4 and mode!='left':
                    assert G==0
                    continue
                L=[x for x in X if not x&0xaaaa] if mode=='plane' else [1]
                p={x:(4-b)*len(L)+b*len(X)*(x in L) for x in X}
                q=p if mode!='left' else {x:1 for x in X}
                result=trial(r,p,q,p)
                assert all(abs(a-float(c))<1e-10 for a,c in zip((G,hm,hp,er),result))
    print('60 preparation trials including 10 undefined conditional laws agree with exact weights')
    for r in (4,6,8,10):
        for h in range(1,11):
            v=t.evaluate('([r,h])=>{let s=capacity(r,h);return [s.P.toString(),s.lo,s.hi]}',[r,h])
            assert tuple(map(int,v))==width(r,h)
    assert tuple(t.evaluate('flatten(tree)'))==slots(expand(6,3,5,counts(6,5)[-1]-1),5)
    print('All 40 width pairs and the 32-slot native specimen agree')

if __name__=='__main__':
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
        t=b.new_page(offline=True,reduced_motion='reduce')
        t.set_default_timeout(5000)
        errors=[]
        t.on('pageerror',lambda e:errors.append(str(e)))
        t.set_content((root/'partition.html').read_text())
        render(t)
        controls(t)
        model(t)

        assert not errors,errors
        b.close()
