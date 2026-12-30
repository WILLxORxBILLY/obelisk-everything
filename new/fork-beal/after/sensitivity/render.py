"""Test the offline document in Chromium. Pass --write to regenerate figures."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import json, sys
root = Path(__file__).resolve().parent
data = json.loads((root/'atlas.json').read_bytes())
names = ['models','cost','tags','colours','capacity','profile','swaps']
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
    check = page.evaluate("""()=>{
      let total=0
      function assert(ok,what){if(!ok)throw Error(what)}
      function inspect(ix){
        section=ix;paint();total++
        return [...document.querySelectorAll('.stat strong')].map(e=>e.innerText)
      }
      for(const r of D.native.rows){
        sign=parseInt(r.tags,2);source=r.d
        for(pin of [0,1]){
          const s=inspect(0)
          assert(s[1]==r.survival && +s[2]==r.rank,'guard')
          assert(+s[3]==(pin?r.independent_after:r.independent_before),'models')
          assert(document.querySelectorAll('mark').length==3,'signs')
        }
      }
      for(m of [2,3,4,5,6,7,8]){
        for(ix of range(D.cost.length)){
          width=ix%4
          const s=inspect(1)
          assert(+s[0]== +s[1]+ +s[2],'boundary')
          assert(document.querySelectorAll('.matrix .hot').length===8,'delta')
        }
      }
      for(tab of range(81)){
        const s=inspect(2)
        assert((s[3]=='Unmarked')==D.diag.misses.includes(tab),'flag')
      }
      tab=9;pick(1,0);assert(tab===0,'pick')
      for(const r of D.colors){
        ell=r.l;count=r.q;col=r.j
        const s=inspect(3)
        assert(s[3]===fmt(r.H)+' bits' && document.body.innerText.includes(r.models[0]),'colours')
        assert(document.querySelectorAll('.seed .hot').length===r.models.length,'density')
      }
      for(const r of D.arms){
        arms=r.d
        for(vec of range(r.V.length)){
          const s=inspect(4)
          assert(+s[2]==r.V.length && (s[3]=='Least')===(vec==0),'vector')
          assert(document.querySelector('.marked td').textContent==vec+1,'selected row')
        }
      }
      for(v of range(D.guard.length)){
        for(cap of range(5)){
          const s=inspect(5)
          assert(s[1]===D.guard[v][0].fixed.bits.length+' bits','size')
          assert(document.querySelector('.histo:last-of-type')||document.querySelectorAll('.histo').length===7,'cap')
        }
      }
      for(const a of D.orbits){
        od=a.d
        for(os of range(od+1)){
          oh=2**od-1
          const s=inspect(6)
          assert(+s[2]* +s[3]===a.models.length,'orbit product')
          assert(document.body.innerText.includes(a.models[oh]),'swapped model')
        }
      }
      return total
    }""")
    print(check,'view states passed')
    assert not err,err
    page.set_viewport_size({'width':390,'height':844})
    for i in range(7):
        click(i)
        for item in page.locator('select').all():
            item.select_option(index=0)
            layout()
        page.evaluate("document.querySelectorAll('details').forEach(d=>d.open=true)")
        layout()
    click(0)
    page.locator('#page button').first.click()
    assert stats()[1]=='00'
    click(2)
    page.get_by_text('Only unmarked table',exact=True).click()
    assert stats()[-1]=='Unmarked'
    click(3)
    page.locator('#ell').select_option(value='5')
    page.locator('#count').select_option(value='16')
    assert stats()[2]=='17 probes'
    layout()
    browser.close()
assert not err,err
print('PASS seven views, mobile controls, full encodings and figures')
