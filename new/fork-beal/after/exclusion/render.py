"""Test the offline document in Chromium. Pass --write to regenerate figures."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import json, sys
root = Path(__file__).resolve().parent
data = json.loads((root/'atlas.json').read_bytes())
names = ['rounds','trace','guards','cost','packed','profile']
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
      let counts=[0,0,0,0,0,0];
      function render(i){
        section=i;paint(); counts[i]++;
        return [...document.querySelectorAll('.stat strong')].map(e=>e.textContent)
      }
      for(let x of D.budget){
        if(x[4]!==4 && x[4]!==10)continue;
        [J,sz,batch,n,round]=x;
        let y=render(0);
        assert((y[2]==='Blocked')===x[7]&&(y[3]==='Blocked')===x[8],'budget');
        assert(document.querySelectorAll('.block div').length===20,'round boxes');
        const u=4+2*sz*batch*round+sz*sz, v=1+J*batch*round*(2*sz+1);
        const fits=k=>BigInt(v)**BigInt(J*k+1)*BigInt(u)<=2n**BigInt(n-1)
        assert(!fits(x[9])&&(!x[9]||fits(x[9]-1)),'conflict threshold')
      }
      for(step=0;step<3;step++)for(hit=0;hit<7;hit++){
        let y=render(1);
        assert(+y[0]===D.trace.steps[step].live.length&&+y[1]===2-step,'residual')
      }
      for(signed of [0,1])for(source of [0,1])for(tag=0;tag<(signed?64:16);tag++){
        let y=render(2);
        assert(y[1]===String(source)+Number(Boolean(source&&tag)),'guard');
        assert(+y[3]!==+source+Number(Boolean(source&&tag)),'local rule')
        assert(document.querySelectorAll('mark').length===(signed?6:4),'offsets')
        if(!signed)assert(+y[2]===D.native.rows[source*16+tag].independent_after,'pairs')
      }
      for (m of [2,3,4,6])for(ix=0;ix<12;ix++){
        let v=D.lengths.filter(x=>x.m===m)[ix];
        for(seg of [0,v.segment.length-1]){
          let y=render(3);
          assert(y[0]===fmt(v.clauses)&&y[2]===fmt(v.segment[seg][2]-width),'cost');
        }
      }
      for(allocation=0;allocation<4;allocation++)for(lift=0;lift<2;lift++){
        let y=render(4);
        assert((y[0]==='Pass')===D.packed.tab[allocation].pass2&&+y[3]===D.packed.lifts[lift].margin,'packed')
      }
      for(cap of [0,1,2,3,4,8])for(mc=1;mc<=4;mc++){
        let y=render(5);
        assert((y[2]==='Yes')===(cap>0&&cap<=mc),'endpoint')
      }
      J=2;sz=2;batch=2;n=24;round=4;step=0;hit=2;signed=0;source=0;tag=0;
      m=3;ix=5;seg=0;allocation=1;lift=0;cap=2;mc=2;
      return counts
    }""")
    print('States',counts,sum(counts))
    assert not err,err
    page.set_viewport_size({'width':375,'height':812})
    for i in range(6):
        click(i)
        for item in page.locator('select').all():
            item.select_option(index=item.locator('option').count()-1)
            layout()
        page.evaluate("document.querySelectorAll('details').forEach(d=>d.open=true)")
        layout()
    click(0)
    assert stats()[1]=='40'
    click(1)
    page.get_by_text('Then blank d',exact=True).click()
    assert stats()[1]=='0'
    click(2)
    page.get_by_text('Satisfiable',exact=True).click()
    page.get_by_text('Indices + signs',exact=True).click()
    page.locator('#tag').select_option(value='63')
    assert stats()[1]=='11' and int(stats()[2])>0
    layout()
    click(3)
    page.locator('#m').select_option(value='2')
    page.locator('#ix').select_option(value='0')
    page.locator('#width').select_option(value='8')
    assert stats()[2]==str(data['lengths'][0]['d']-8)
    page.evaluate("document.querySelectorAll('details').forEach(d=>d.open=true)")
    layout()
    click(4)
    assert stats()[0]=='Fail' and stats()[3]=='6'
    click(5)
    assert stats()[2]=='No'
    browser.close()
assert not err,err
print('PASS all six figures, state checks, 375 px controls and expanded encodings.')
