"""Regenerate or verify seven PNG plates. Exercise selections in local Chromium."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import sys
root=Path(__file__).resolve().parent
fig=root/'figures'
write='--write' in sys.argv
if write:fig.mkdir(exist_ok=True)
errors=[]
def check():
    assert not errors,errors
    bad=page.evaluate("""[...document.querySelectorAll('body,.box,button,.stat,td,th,select,.bits')].filter(x=>x.scrollWidth>x.clientWidth+1).map(x=>[x.tagName,x.textContent.slice(0,25),x.scrollWidth,x.clientWidth])""")
    assert not bad,bad
def tab(i):
    page.locator('nav button').nth(i).click()
    page.wait_for_function('i=>section===i',arg=i)
    check()
def select(name,v):
    page.locator('#'+name).select_option(str(v))
    check()
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path='/usr/bin/chromium')
    print('Chromium',browser.version)
    page=browser.new_page(viewport=dict(width=1200,height=900))
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content((root/'atlas.html').read_text())
    page.evaluate('document.fonts.ready')
    check()
    for i,name in enumerate(['span','density','degree','budget','shield','oracle','trace']):
        tab(i)
        page.evaluate('document.activeElement.blur();scrollTo(0,0)')
        page.mouse.move(1,1)
        png=page.screenshot(full_page=True,animations='disabled')
        path=fig/(name+'.png')
        if write:path.write_bytes(png)
        assert path.read_bytes()==png,name
        print(name,len(png),'bytes')
    counts=page.evaluate("""()=>{
      let counts=[0,0,0,0,0,0,0];
      function test(i){
        section=i;paint();counts[i]++;
        return [...document.querySelectorAll('.stat strong')].map(x=>x.textContent);
      }
      function assert(x){if(!x)throw Error('mismatch at '+counts)}
      for(deg of [1,2])for(mask of range(8)){
        let z=test(0);assert((z[3]==='11')===(deg===1&&mask===7));
        assert(document.querySelectorAll('.matrix th').length===(deg===1?5:8))
      }
      for(T of range(20).map(x=>x+1)){
        let a=n.triples[T-1];assert((test(1)[3]==='Legal')===(2n*BigInt(a.count)>=BigInt(a.den)))
      }
      for(ci of range(D.checks.length))for(item of range(D.checks[ci].tests.length)){
        let a=D.checks[ci],z=test(2);assert(z[1]===fmt(a.tests[item].count)&& +z[2]===(a.d===1?a.t-1:a.t*a.d))
      }
      for(let a of D.scale){hh=a.h;dd=a.d;tt=a.t;let z=test(3);
        assert(z[2]===fmt(a.clauses)&&z[3]===fmt(a.cost)&&a.clauses===17*hh+7)
      }
      for(let v of D.worlds){k=v.k;world=v.j;query=v.i;let z=test(4)
        assert(document.querySelectorAll('.tile span').length===64&&(z[2]==='Legal')===v.legal&& +z[3]===v.replies.length)}
      for(let v of D.multipliers){t=v.t;q=v.q;let z=test(5)
        assert(+z[2]===t*q+1&&document.querySelectorAll('.world span').length===t*q)}
      for(let x of D.trace.limits){
        ht=x.h;bt=x.b;et=x.editStep;st=x.s;let z=test(6);
        assert(z[2]===fmt(Math.max(0,bt*(ht-x.edits)-st))&&document.querySelectorAll('.heat button').length===36)
      }
      ht=8;bt=4;et=1;st=1;
      mask=7;deg=1;T=13;ci=4;item=1;dd=2;tt=3;hh=6;k=3;world=0;query=1;t=2;q=3;section=5;paint();
      return counts;
    }""")
    print('PASS rendered states',counts,sum(counts))
    assert counts==[16,20,28,300,100,25,720]
    for w in [810,375,320]:
        page.set_viewport_size(dict(width=w,height=812))
        for i in range(7):tab(i)
        print('All layouts',w)
    tab(0)
    select('deg',2)
    page.locator('.bar button').first.click()
    check()
    assert 'Outside the span' in page.locator('#page').inner_text()
    tab(1)
    select('batch',12)
    assert 'Too sparse' in page.locator('#page').inner_text()
    tab(2)
    select('case',0)
    select('msg',7)
    tab(3)
    page.locator('details summary').nth(2).click()
    check()
    select('h',1024)
    select('d',4)
    select('t',6)
    tab(4)
    select('aux',3)
    assert 'Off promise' in page.locator('#page').inner_text()
    select('k',6)
    select('world',5)
    assert 'Legal branch' in page.locator('#page').inner_text()
    tab(5)
    select('base',5)
    select('copies',6)
    select('base',1)
    assert 'Substantive premise' in page.locator('#page').inner_text()
    tab(6)
    select('edits',0)
    select('err',0)
    page.locator('.heat button').last.click()
    page.locator('details summary').first.click()
    check()
    assert page.locator('.stat strong').nth(2).inner_text()=='2,048'
    print('PASS mobile controls, disclosure, promise reversals and conditional premise')
    browser.close()
