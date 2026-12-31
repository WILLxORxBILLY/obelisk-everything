"""Compare every permitted local substitution and every acquisition order in offline Chromium."""
import json,sys,os,shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
from itertools import permutations,product
from fold import ticks,targets,reps,buttons,walk
from net import fixed,local
def check(p):
    def fit():
        wide=p.evaluate("""()=>[...document.querySelectorAll('body,section,main,.diagram,.controls,button,select')].filter(x=>x.scrollWidth>x.clientWidth+2).map(x=>x.id||x.nodeName)""")
        clip=p.evaluate("""()=>[...document.querySelectorAll('svg text')].filter(x=>{
            const a=x.getBBox(),b=x.ownerSVGElement.viewBox.baseVal
            return a.x<0||a.y<0||a.x+a.width>b.width||a.y+a.height>b.height
        }).map(x=>x.textContent)""")
        assert not wide and not clip,(wide,clip)
    def save(node,name):
        f=p.locator('#'+node+' svg')
        data=f.evaluate('e=>new XMLSerializer().serializeToString(e)')+'\n'
        path=Path('../evidence/obl-'+name+'.svg')
        if '--write' in sys.argv:path.write_text(data)
        assert data==path.read_text()
        if os.getenv('SPOT'):f.screenshot(path=os.path.join(os.getenv('SPOT'),'service-'+name+'.png'))
    assert p.locator('svg').count()==5
    fit()
    save('menu','loop')
    p.click('#good')
    save('menu','skip')
    save('mass','mass')
    save('book','progress')
    p.click('#finish')
    save('book','complete')
    p.select_option('#fault','fake')
    save('counter','false')
    save('mirror','minimum')
    p.click('[data-key="3"]')
    p.click('[data-key="4"]')
    save('mirror','missing')
    print('Eight offline SVG plates reproduced')
    for width in (320,768,1280):
        p.set_viewport_size(dict(width=width,height=900))
        p.click('#bad');p.click('#run')
        assert p.evaluate('path.slice(1).includes(0)') is False
        p.click('#good');p.click('#run')
        assert p.evaluate('path.slice(1).includes(0)') is True
        p.select_option('#fixture','flat')
        p.click('#start');p.click('#auto');p.click('#tap3')
        assert p.evaluate('steps.at(-1).A["13"]')==9216
        p.click('#back');p.click('#tap2');p.click('#finish')
        assert p.evaluate('commands.length')==14
        p.locator('#cursor').press('Home')
        assert p.evaluate('commands.length')==0
        p.select_option('#bins','10')
        p.click('#none');p.click('#left')
        assert 'minimal' in p.inner_text('#price')
        for f in ['real','erase','fake','inverse','off']:
            p.select_option('#fault',f);fit()
        print('Viewport',width,'all controls and fit passed')
    D=local(3)
    alt=0
    for i,(_,v,*_) in enumerate(D):
        for j,(_,w,*_) in enumerate(D):
            if v!=w:continue
            a=[[(k+1)%16] for k in range(16)]
            if i!=j:a[i].append((j+1)%16)
            result=p.evaluate('([i,j])=>{choose(i,j);follow(16);return [lfp(i,j),path]}',[i,j])
            ranks,path=result
            assert bool(fixed(a,{0}))==all(ranks)==(j>=i)
            assert (0 in path[1:])==(j>=i)
            for k in range(16):
                if not ranks[k]:assert j<i and k<=i
                else:assert (j>=i or k>i) and ranks[k]==16-k
            fit()
            alt+=1
    print(alt,'local choices compared with the least fixed point')
    trace=json.loads(Path('run.json').read_text())
    for i,(name,init) in enumerate(reps()):
        row=p.evaluate("""name=>{replay(name,14);return [commands,steps.map(s=>[s.open,Object.keys(s.A).length]),order.map(c=>steps.at(-1).A[c]),steps.at(-1).W]}""",name)
        assert row[0]==[v[0] for v in trace['steps']]
        assert row[1][1:]==[v[1:] for v in trace['steps']]
        assert row[2]==[v[i] for v in trace['receipts']]
        for _ in range(4):init=walk(init)
        assert all(row[3][a][b]==init[a,b] for a,b in buttons)
        fit()
    paths=[sum((['F']+[str(t+1)+c for c in order] for t,order in enumerate(perm)),[])
            for perm in product(*(list(permutations(x)) for x in ticks))]
    done=p.evaluate("""P=>P.every(w=>{start('II');w.forEach(t=>take(t));return commands.join()==w.join()&&order.every((z,i)=>steps.at(-1).A[z]===trace.receipts[i].at(-1))})""",paths)
    assert done
    print('23 native cases and all 144 batch orders checked')
    for n in range(2,11):
        p.evaluate('k=>prepare(k)',n)
        fit()
    vals=p.evaluate("""()=>{prepare(6);return R(32).map(i=>{kept=R(5).filter(j=>(i>>j)&1).map(k=>k+1);mirror();return $('price').textContent.includes('possible')})}""")
    assert vals==[bool(i&17 and i&10 and i&4) for i in range(32)]
    print('All nine header layouts and all 32 six-bin header subsets passed')
with sync_playwright() as owner:
    b=owner.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    page=b.new_page(offline=True,reduced_motion='reduce',viewport=dict(width=1080,height=900))
    page.set_default_timeout(5000)
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path('../service.html').read_text())
    assert not errors,errors
    check(page)
    assert not errors,errors
    b.close()
