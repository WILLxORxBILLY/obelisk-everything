"""Regression checks in an offline Chromium context, including the period and lag thresholds."""
from playwright.sync_api import sync_playwright
from pathlib import Path
import sys,shutil
out=Path(sys.argv[1])
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'))
    p=b.new_page(viewport=dict(width=1160,height=880),offline=True)
    errors=[]
    p.on("pageerror",lambda e:errors.append(str(e)))
    p.set_content(Path('atlas/index.html').read_text())
    def snap(name):
        assert not errors,errors
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        assert p.locator('svg').count()>=9
        p.evaluate('scrollTo(0,0)')
        p.screenshot(path=str(out/(name+'.png')),full_page=True)
    def sel(key,v):p.locator('#'+key).select_option(v)
    def val(k):return p.locator('#'+k).inner_text()
    def tick(i):p.locator('#tick').fill(str(i))
    snap('contact');assert 'Sealed' in val('price')
    tick(1);sel('kind','w1s1e1');assert 'flip' in val('price');tick(1);snap('tap')
    sel('mode','token13');tick(2);snap('token');assert '4 token' in val('price')
    sel('mode','loss13');tick(3);snap('score');assert '76/125' in val('price')
    sel('mode','overlap13');tick(5);snap('pair');assert 'order 12' in val('price')
    sel('mode','rank13');tick(9);snap('shift');assert 'rank 9' in val('price')
    sel('mode','lag13');tick(5);snap('twins')
    p.set_viewport_size(dict(width=390,height=840))
    sel('mode','overlap13');snap('phone13')
    p.set_viewport_size(dict(width=1160,height=880))
    sel('mode','tiles')
    snap('tiles');assert 'Minimum order 12' in val('price')
    tick(6);assert 'stays fixed' in val('annotation')
    sel('kind','p5a0');tick(4);assert 'Minimum order 5' in val('price')
    sel('mode','window');snap('window');assert '-1/121' in val('result')
    sel('kind','s7');tick(7);assert 'Realized at 7' in val('price')
    sel('mode','bias');snap('bias');assert 'Order 5 works' in val('price')
    sel('kind','a12');assert 'Impossible' in val('price')
    sel('kind','a10');assert 'Order 12 works' in val('price')
    sel('mode','extent');snap('extent');assert 'Minimum order 12' in val('price')
    sel('kind','e2');assert '-11/25' in val('result')
    sel('mode','common');tick(12);snap('common');assert 'halfway' in val('annotation')
    tick(24);assert 'phase zero' in val('annotation')
    sel('mode','cap');snap('cap');assert 'Period 8' in val('price')
    sel('mode','outside');snap('outside');assert 'lag five fails' in val('result')
    sel('kind','b1');assert 'base cut fails' in val('result')
    p.set_viewport_size(dict(width=390,height=840))
    sel('mode','tiles');sel('kind','p10a0');snap('mob12')
    p.set_viewport_size(dict(width=1160,height=880))
    sel('mode','relay');snap('odd11');assert 'Minimum order 11' in val('price')
    tick(5);assert 'At this edge' in val('annotation')
    sel('kind','m8r7');tick(15);assert 'At this edge' in val('annotation')
    sel('mode','columns');snap('cols11');sel('kind','low8');tick(15)
    sel('mode','sector');snap('decision11');sel('kind','c3');snap('no11')
    assert 'Impossible' in val('price')
    sel('kind','c4');assert 'Impossible' in val('price')
    sel('mode','floor');tick(22);snap('floor11')
    sel('mode','edge11');tick(12);snap('edge11');assert 'Both return' in val('price')
    sel('kind','s1');tick(3);assert 'Minimum order 12' in val('price')
    sel('mode','boxes');snap('box11');assert 'Unbounded' in val('result')
    sel('kind','v456789');assert 'still open' in val('result')
    sel('kind','v3456789');assert '1/4' in val('price')
    p.set_viewport_size(dict(width=390,height=840))
    sel('mode','columns');sel('kind','pure8');snap('mob11')
    p.set_viewport_size(dict(width=1160,height=880))
    sel('mode','fifth')
    snap('fifth');assert 'Minimum order 18' in val('price')
    tick(18);sel('kind','d6');snap('omit');assert 'Order 4 works' in val('price')
    sel('kind','d9');assert 'Order 12 works' in val('price')
    p.set_viewport_size(dict(width=390,height=840))
    sel('mode','fifth');snap('phone5steps')
    p.set_viewport_size(dict(width=1160,height=880))
    sel('mode','sixteen')
    snap('sixteen');assert 'Order 16 works' in val('price')
    sel('kind','p10');tick(10);assert '179/645' in val('result')
    sel('mode','radius');assert 'passes' in val('price')
    tick(3);snap('h2');assert 'fails' in val('price')
    sel('kind','h8');tick(9);snap('h8')
    sel('mode','clocks');tick(12);snap('both');assert 'Both return' in val('price')
    sel('mode','budget');snap('menus');assert 'Period 12' in val('price')
    sel('kind','free456789');assert 'Outside' in val('price')
    sel('kind','zero456789');assert 'Period 12' in val('price')
    sel('mode','radii');snap('directions');assert 'Unresolved' in val('result')
    sel('kind','s8');assert '1/5' in val('price')
    p.set_viewport_size(dict(width=390,height=840))
    sel('mode','sixteen');snap('phone10')
    p.set_viewport_size(dict(width=1160,height=880))
    sel('mode','mux')
    snap('merge');assert 'Both copies' in val('price')
    sel('kind','removed');snap('removed');assert 'Half' in val('price')
    sel('kind','slip');assert 'Wrong point' in val('price')
    sel('mode','tiny');snap('small');assert 'Two dates' in val('price')
    sel('kind','blocked');assert 'Infeasible' in val('price')
    sel('kind','turn');assert 'Four dates' in val('price')
    sel('mode','cost9');snap('cost');assert '540' in val('price')
    sel('kind','direct');assert '496' in val('price')
    sel('mode','rays');assert 'Separated' in val('price')
    tick(6);snap('rays');assert 'Collision' in val('price')
    sel('kind','7');tick(12);assert 'Collision at 12' in val('price')
    sel('mode','spell');snap('spell');assert '1,075,200' in val('price')
    p.set_viewport_size(dict(width=390,height=840))
    snap('phone09');sel('mode','mux');snap('phonegate')
    p.set_viewport_size(dict(width=1160,height=880))
    sel('mode','sync');snap('launch')
    assert '1/576' in val('result')
    for j in range(4):
        sel('kind',str(j));tick(j)
        assert 'Entry' in val('price') and '1/144' in val('result')
    sel('mode','drain');tick(3);assert 'Local pass' in val('price')
    tick(4);snap('leak');assert 'Rejected' in val('price')
    sel('kind','ok4');tick(4);assert 'Valid' in val('price')
    sel('mode','freq');tick(2);snap('carry')
    assert 'Both tests pass' in val('result')
    assert '16 seeds' in val('machine')
    sel('kind','8');assert '64 seeds' in val('machine')
    sel('kind','tied');snap('tied');assert 'Cross product fails' in val('result')
    sel('kind','apart');assert 'Balance fails' in val('result')
    sel('mode','age');tick(4);assert 'Legal reset' in val('price')
    sel('kind','long');tick(9);snap('wrap');assert 'Conflict' in val('price')
    p.set_viewport_size(dict(width=390,height=820))
    sel('mode','sync');snap('phone08')
    p.set_viewport_size(dict(width=1160,height=880))
    sel('mode','echo');snap('main')
    assert '3791' in val('price');sel('kind','open');tick(4);assert '85/512' in val('result')
    sel('kind','five');tick(3);snap('five');assert '-11/256' in val('result') and 'Four dates' in val('fine')
    sel('mode','seam');tick(4);snap('seam');assert 'disagreement' in val('scene')
    sel('mode','menu7');sel('kind','bad');snap('too');assert val('price')=='Impossible'
    sel('mode','clock7');tick(8);snap('flat');assert 'Flat' in val('result')
    sel('mode','ports');snap('shared');assert val('price')=='8 points'
    sel('kind','4');snap('separate');assert val('price')=='5 points'
    p.set_viewport_size(dict(width=390,height=820));sel('mode','echo');snap('phone07')
    p.set_viewport_size(dict(width=1160,height=880));sel('mode','clock')
    assert val('price')=='One permutation'
    sel('kind','1');tick(4);assert 'x = 1/2' in val('result')
    sel('mode','mask');sel('kind','one');snap('mask');assert '0 and 1' in val('result')
    sel('mode','lag');sel('kind','conflict');tick(3);snap('lag');assert 'fails' in val('scene')
    sel('mode','orbit');tick(9);assert val('price')=='-16/375'
    sel('kind','odd');assert val('price')=='16/375';snap('orbit')
    sel('kind','fresh');assert val('price')=='0'
    sel('mode','batch');sel('kind','12m');tick(11);assert val('price')=='TV = 0'
    tick(12);assert val('price')=='TV = 1';snap('batch')
    p.set_viewport_size(dict(width=390,height=820));snap('narrow');sel('mode','clock');snap('mobile06')
    p.set_viewport_size(dict(width=1160,height=880));sel('mode','flag')
    assert '24 seeds' in val('price') and '96 states' in val('price')
    sel('kind','8');tick(8)
    assert '384 states' in val('price')
    sel('mode','program')
    for a in ['neq','unit','hidden']:sel('probe',a)
    tick(4);snap('program')
    sel('kind','forever');assert val('price')=='Unbounded'
    sel('mode','tangent');tick(3)
    assert 'passes locally' in val('result')
    tick(4);assert 'fails' in val('result')
    snap('depth')
    sel('kind','ok4');assert 'passes locally' in val('result')
    sel('mode','signs');tick(5)
    assert '1/40' in val('price')
    snap('odd')
    sel('mode','actor')
    assert val('price')=='5/8'
    sel('kind','fresh');assert val('price')=='1/2'
    sel('mode','ring')
    assert val('price')=='Impossible'
    sel('kind','psd')
    assert 'semidefinite' in val('result')
    sel('kind','tight')
    assert val('price')=='6 states'
    sel('kind','free')
    assert val('price')=='2 states'
    sel('mode','door')
    assert val('price')=='4 states'
    sel('kind','refusal')
    assert val('price')=='Impossible'
    sel('mode','delay')
    tick(8)
    assert 'gap 0.5' in val('result')
    p.locator('#fold').click();p.locator('#rev').click()
    p.locator('#angle').fill('116')
    snap('delay')
    p.locator('#play').click();p.wait_for_function('t===7')
    p.locator('#play').click()
    assert val('result').endswith('gap 0')
    sel('kind','anchor');tick(4)
    assert val('price')=='6 states' and val('result').endswith('gap 0')
    tick(5);assert val('result').endswith('gap 0.25')
    snap('anchor')
    sel('mode','pulse');tick(6)
    assert '300' in val('machine') and '8 released vs 5' in val('result')
    snap('pulse')
    sel('mode','alias');sel('gate','V')
    assert val('price')=='Unbounded'
    p.set_viewport_size(dict(width=390,height=820))
    snap('mobile')
    sel('mode','stop');snap('return')
    sel('mode','flag');snap('phone')
    for width in (1160,390):
        p.set_viewport_size(dict(width=width,height=880))
        result=p.evaluate("""()=>{
            let n=0,steps=0;
            for (let path of Object.keys(DATA.paths)){
                let [m,c,...rest]=path.split('/'),v=rest.join('/');
                $('mode').value=m;setup();$('kind').value=c;
                if(m==='ring')$('edge').value=v;
                if(m==='pulse')$('q').value=v;
                draw();if(path!==key)throw Error(path);
                for(let j of ticks){
                    $('tick').value=j;draw();steps++;
                    if(document.documentElement.scrollWidth>innerWidth||/NaN|undefined/.test(document.body.innerText))throw Error(key);
                    let check=z=>{if(!Number.isFinite(z)||Math.abs(z)>1e-10)throw Error(key+' reverse '+z)};
                    check(sum(P.s[j])-1);check(sum(P.f[j])-1);
                    if(j>0)P.s[j-1].forEach((x,i)=>check(x-sum(P.s[j].map((p,y)=>p*P.rev[j-1][y][i]))));
                    if(!$('types').querySelector('rect')||!$('mass').querySelector('rect'))throw Error(key+' empty')
                }n++
            }return [n,steps]}""")
        assert result==[407,3706] and not errors,errors
    print('Offline Chromium',b.version,*result,'paths and ticks per width, reverse error < 1e-10, selector boundaries and timer, 1160 and 390 px')
    b.close()
