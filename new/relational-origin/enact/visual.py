"""Offline checks against the Python models and scriptable plate export."""
import os,shutil,sys
from pathlib import Path
from playwright.sync_api import sync_playwright
from closure import B,saturation,tree
from twins import separates,twins
here=Path(__file__).resolve().parent
root=here.parent

def render(t):
    for i,s in enumerate(t.evaluate((here/'plates.js').read_text()),1):
        path=root/'evidence'/f'enact-{i}.svg'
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
        for w in (2,3,6,7):
            t.click(f'[data-w="{w}"]')
            t.click('#issue')
            assert 'satisfied' in t.inner_text('#issued')
            assert f'{w} → {2 if B(w,2) else 3}' in t.inner_text('#target')
            t.click('#allow')
        t.click('#reset')
        assert t.inner_text('#coverage').startswith('4 ')
        t.click('#next')
        assert t.inner_text('#coverage').startswith('18 ')
        t.click('#finish')
        assert t.inner_text('#coverage').startswith('120 ')
        t.click('[data-bit="2"]')
        assert not t.inner_text('#coverage').startswith('120 ')
        t.click('[data-bit="2"]')
        for rule,size in [('family',24),('apart',120),('none',4),('all',120)]:
            t.select_option('#rule',rule)
            n=t.evaluate('r=>stages(15,r).at(-1).size',rule)
            assert n==size
            assert t.inner_text('#coverage').startswith(str(n)+' ')
        for mode in ('clique','star','path'):
            t.click(f'[data-net={mode}]')
            t.locator('#number').fill('11')
            t.click('#clear')
            t.locator('[data-test="1"]').click()
            t.click('#least')
            assert 'Every initial' in t.inner_text('#separation')
            fits()
        t.locator('#along').fill('30')
        t.click('#first')
        t.click('#reveal')
        assert '3 → 1' in t.inner_text('#seen')
        t.click('#last')
        assert '1116, 1805, 1177' in t.inner_text('#pop')
        t.click('#hide')
        t.click('#restore')
        assert 'cannot be recovered' in t.inner_text('#restoreText')
        t.click('#back')
        t.click('#forward')
        fits()
        print('Viewport',width,'passed all five sections')

def model(t):
    values=t.evaluate("""()=>list(16).flatMap(m=>['all','family','apart','none'].map(rule=>
       [m,rule,stages(m,rule).map(d=>Array.from(d).sort((x,y)=>x-y))]))""")
    for m,k,stages in values:
        D={e for j,e in enumerate(tree(4)) if m>>j&1}
        out=[D] if k=='none' else saturation(D,external=k!='family',selfcase=k!='apart')
        assert stages==[sorted(16*a+b for a,b in E) for E in out]
    print('All stages across 64 starting sets and rule variants agree')
    for mode in ('clique','star','path'):
        for n in range(2,12):
            g=t.evaluate('([m,n])=>{let a=graph(m,n);return [a.best,a.E,a.missed(a.best)]}',[mode,n])
            assert not g[2] and int(g[0]).bit_count()==separates(n,g[1])
    print('All 30 minimum comparison lists agree')
    values=t.evaluate('rows')
    assert len(values)==4096
    for x,(a,b,p,r) in zip(values,twins(4096)):
        assert x['a']==list(a) and x['b']==list(b)
        assert (x['x'],x['y'],x['z'])==p and x['r']==r
    assert t.evaluate('cuts().map(t=>t.slice(1))')==[[2,32,'Fresh'],[3,32,'Marked'],[2,49,'Marked'],
                                                      [3,32,'Marked'],[2,32,'Fresh']]
    print('Both 4096-call streams, all carried references and the inverse match')

if __name__=='__main__':
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
        t=b.new_page(offline=True,reduced_motion='reduce')
        t.set_default_timeout(5000)
        errors=[]
        t.on('pageerror',lambda e:errors.append(str(e)))
        t.set_content((root/'enact.html').read_text())
        render(t)
        controls(t)
        model(t)

        assert not errors,errors
        b.close()
