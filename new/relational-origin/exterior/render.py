"""Generate the self-contained HTML, exercise every selector and make local screenshots."""
import json,shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
from links import partial,act,bank,reduced
from itertools import product

R=Path('exterior')
E=Path('evidence')
data=json.loads((E/'outside.json').read_text())
html=(R/'page.in').read_text().replace('__DATA__',json.dumps(data,separators=(',',':'))).replace('__JS__',(R/'view.js').read_text())
Path('outside.html').write_text(html)
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which('chromium'))
    print('Chromium',browser.version)
    for width in (1210,390):
        p=browser.new_page(offline=True,viewport={'width':width,'height':910})
        errors=[]
        p.on('pageerror',lambda e:errors.append(str(e)))
        p.set_content(html)
        p.set_default_timeout(2500)
        def click(id):p.locator('#'+id).click()
        def val(id):return p.locator('#'+id).inner_text()
        def check():
            assert not errors,errors
            assert p.evaluate('document.documentElement.scrollWidth')==width
        def cap(name):
            p.mouse.move(2,2)
            check()
            p.screenshot(path=f'evidence/outside-{name}-{width}.png',full_page=True)
        check()
        assert '112' in val('decode') and '233' in val('decode')
        cap('crossing')
        click('strict');assert 'Same record' in val('separate') and '112' not in val('decode')
        click('less');click('less');click('less');assert '∅' in val('decode')
        click('more');click('end')
        click('dir')
        for i in range(6):
            p.locator('#presets button').nth(i).click()
            assert val('match')=='Same full effect' and val('separate')=='Records differ'
            p.select_option('#direction','1')
            check()
            click('strict')
            assert (val('separate')=='Same record')==(i in (0,5))
            click('dir')
        p.fill('#w0','00');assert p.is_visible('#warning')
        p.fill('#w0','1'*24);p.fill('#w1','2'*24)
        assert p.is_visible('#trace') and p.is_hidden('#warning');check()
        p.fill('#w0','121');p.fill('#w1','121');assert p.is_visible('#warning')
        p.locator('#presets button').nth(3).click()
        p.select_option('#start','14')
        assert p.evaluate('x')==14
        if width==1210:
            K=bank(4)
            raw=p.evaluate("""()=>{let out=[];for(const i of range(4))for(const j of range(4))for(const a of range(4)){
              const w=[i,j,a], f=effect(4,w);const x=f.findIndex(y=>y>0)+1;
              if(!x)continue;
              const h=play(4,w,x,false)[0],s=play(4,w,x,true)[0];
              if(!eq(read(h,false).w,w))throw Error("inverse");
              out.push([w,f,x,h.map(Number),read(s,true).w])}return out}""")
            assert len(raw)==3165
            for w,f,x,h,u in raw:
                assert tuple(f)==partial(4,w)
                assert tuple(h)==act(K,x,w) and tuple(u)==reduced(w)
            print('3165 feasible rank-four triples checked independently')
        click('tab1');cap('fibres')
        for r in data:
            p.select_option('#rank',str(r['n']))
            p.locator('#ends button').nth([1,2,4].index(r['y'])).click()
            assert f"{r['count']:,}" in val('stats')
            assert p.locator('#bars .bar').count()==len(r['histogram'])
            check()
        click('tab2');cap('precision')
        for i in range(3):
            p.locator('#kinds button').nth(i).click()
            for m in ['in','joint']:
                p.select_option('#mode',m)
                outcomes=p.evaluate("""()=>Array.from({length:14},(_,i)=>{
                  el('bits').value=i+1;el('bits').dispatchEvent(new Event('input'));
                  return [el('coll').textContent,el('prec').querySelector('b').textContent]})""")
                r=data[2+i]
                t=r['mod'][m]
                for j,(c,z) in enumerate(outcomes):
                    assert (c=='Separated')==(j>=len(t)-1)
                    assert int(z.replace(',',''))==(t[j] if j<len(t) else r['count'])
                click('send');assert val('match')=='Same full effect' and val('separate')=='Records differ'
                check();click('tab2')
        print(width,'three panels, six examples, invalid words, all fibres and 84 precision cases pass')
        p.close()
    browser.close()
