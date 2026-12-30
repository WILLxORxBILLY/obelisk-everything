"""Test the offline document in Chromium. Pass --write to regenerate figures."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import json, sys
root = Path(__file__).resolve().parent
data = json.loads((root/'atlas.json').read_bytes())
names = ['density','join','tests','recovery','lifts','population','retention']
err = []
fig = root/'figures'
write = '--write' in sys.argv
if write:
    fig.mkdir(exist_ok=True)

def layout():
    assert not err,err
    assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    bad = page.evaluate("""[...document.querySelectorAll('button, td, th, .box, .stat')].filter(
    x=>x.scrollWidth>x.clientWidth+1).map(x=>x.textContent.slice(0,55))""")
    assert not bad,bad

def click(i):
    page.locator('nav button').nth(i).click()
    page.wait_for_function('n=>location.hash==="#"+n',arg=names[i])
    layout()

def stats():
    return page.locator('.stat strong').all_text_contents()

with sync_playwright() as pw:
    browser = pw.chromium.launch(executable_path='/usr/bin/chromium')
    print('Chromium',browser.version)
    page = browser.new_page(viewport={'width':1200,'height':850})
    page.on('pageerror',lambda e:err.append(str(e)))
    page.set_content((root/'atlas.html').read_text())
    page.evaluate('document.fonts.ready')
    layout()
    for i,name in enumerate(names):
        click(i)
        page.evaluate('document.activeElement.blur();scrollTo(0,0)')
        page.mouse.move(1,1)
        png=page.screenshot(full_page=True,animations='disabled')
        path=fig/(name+'.png')
        if write:
            path.write_bytes(png)
        assert path.read_bytes()==png,name
        print(name,len(png),'bytes')
    counts=page.evaluate("""()=>{
      const assert=(v,lab)=>{if(!v)throw Error(lab)};
      let counts=[0,0,0,0,0,0,0];
      function render(i){
        section=i;paint(); counts[i]++;
        return [...document.querySelectorAll('.stat strong')].map(e=>e.textContent)
      }
      for(const [j,z] of D.shapes.entries())for(const [k,active] of z.cells.entries())for(const h of range(z.ports.length)){
        shape=j;cell=k;actor=h;
        let y=render(0);
        assert(y[0]===active.length+' / '+z.ports.length&&+y[2]===(active[0][1]^active[0][2]),'shape')
      }
      for (const r of D.controls.relations){
        ma=r.A;mb=r.B;twin=ma;
        let y=render(1);
        assert(+y[2]===r.boundary.filter(p=>p.length).length && +y[3]+(+y[2])===mask(r.separate,4).length,'join');
        assert((y[0]==='Infeasible')===!r.joint,'empty')
      }
      for (const j of [0,3,22,104,255])for(const k of range(8)){
        menu=j;test=k;
        let y=render(2);
        assert((y[2]==='Preserved')===(D.contexts[j].tests[k].union===k),'pullback')
      }
      for(const [j,r] of D.anchors.entries()){
        obs=r.obs;eid=j%48;
        let y=render(3);
        assert(+y[1]===r.valid.length&&+y[3]===D.embed[eid].target,'anchor');
        assert(y[2]===([...new Set(r.valid.map(w=>w[3]))].sort().join(' or ')||'–'),'possible values')
      }
      for(const i of [0,1])for(const c of range(5)){
        example=i;C=c;let f=i?D.big:D.small;model=f.models.length-1;
        let y=render(4);
        assert(y[1]===fmt(f.cnf.length)&&+y[3]===Math.floor(4*2**C/3),'bound');
        assert(document.querySelector('mark').textContent===f.models[model].slice(1,f.ell+1),'seed')
      }
      for(const [i,r] of D.penalty.entries()){
        mod=r[0];disc=r[1];depth=i%8;
        let y=render(5);
        assert(+y[0]===7&& +document.querySelector('table:last-of-type').rows.length>1,'population')
        assert(+[...document.querySelectorAll('td')].at(-1).textContent===(disc%mod?mod:0),'pair')
      }
      for(const [i,r] of D.keep.series.entries())for(const [j,f] of D.keep.filters.entries()){
        sampleIndex=i;bucket=j;
        let y=render(6);
        assert(y[0]===fmt(r.cnf.length)&&+y[2]===(r.ell+3)&&y[3]===f.count+' / 256','retention')
      }
      sampleIndex=5;bucket=0;
      shape=1;cell=3;actor=2;ma=9;mb=6;twin=0;menu=104;test=1;obs='111?';eid=4;example=1;model=0;C=3;depth=5;mod=16;disc=1;section=6;paint();
      return counts
    }""")
    print('Desktop scripted checks',counts)
    for width in [810,375,320]:
        page.set_viewport_size({'width':width,'height':812})
        for i in range(7):
            click(i)
        print('All layouts',width)
    page.set_viewport_size({'width':375,'height':812})
    def action(name):
        page.get_by_role("button", name=name, exact=True).first.click()
        layout()
    def pick(name,x):
        page.locator('#'+name).select_option(str(x))
        layout()
    click(0)
    action('Third · rank 2')
    pick('actor',5)
    page.locator('.cell').nth(8).click()
    assert stats()==['2 / 6','Both free','1','2']
    click(1)
    action('Incompatible')
    assert stats()==['Infeasible','Forced 0','0','1']
    pick('ma',6)
    pick('mb',9)
    assert stats()[0]=='Forced 1'
    click(2)
    action('Singletons')
    assert stats()[2]=='Preserved'
    action('{0}')
    assert stats()[2]=='Can split'
    click(3)
    action('Forced zero')
    assert stats()[2]=='0'
    action('Conflict')
    assert stats()[1]=='0'
    page.locator('.cell').last.click()
    assert stats()[1]=='1'
    pick('eid',47)
    click(4)
    pick('model',264)
    for item in page.locator('summary').all():
        item.click()
        layout()
    action('XOR of two seeds')
    pick('C',0)
    assert stats()==['71','309','2 / 4','1']
    click(5)
    pick('depth',7)
    pick('mod',32)
    pick('disc',-32)
    assert 'Modular alias' in page.inner_text('#page')
    action('Alias M')
    assert page.locator('#disc').input_value()=='32'
    click(6)
    pick('sampleIndex',11)
    pick('bucket',8)
    assert stats()[3]=='0 / 256'
    for item in page.locator('summary').all():
        item.click()
        layout()
    pick('sampleIndex',1)
    assert stats()[2]=='11'
    browser.close()
    print('PASS mobile clicks, selections, encodings, reversals and alias control')
