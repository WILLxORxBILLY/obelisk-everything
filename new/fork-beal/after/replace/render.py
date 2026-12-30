"""Test the offline document in Chromium. Pass --write to regenerate figures."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import json, sys
root = Path(__file__).resolve().parent
data = json.loads((root/'atlas.json').read_bytes())
names = ['cost','proposal','paths','scale','syntax','native']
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
      function check(p,label){if(!p)throw Error(label)}
      let counts=[0,0,0,0,0,0];
      function test(i){
        section=i;paint();counts[i]++;
        return [...document.querySelectorAll('.stat strong')].map(x=>x.textContent);
      }
      for (let m of D.family){
        b=m.b;ix=0;
        for (const [i,j,n] of m.cap){
          s=i;w=j;
          let z=test(0);
          check(z[1]===fmt(n)+' / '+fmt(m.cases.length),'mass');
          check(n===(w&&s+w>b?Math.min(2**(2*b),2**(2*s+w-1)):0),'bound');
          if(b===2&&s===1)check(n===D.exhaustive.o[w],'one product')
        }
        for(let t of range(17)){
          db=m.b;tail=t+2;
          let z=test(1);
          check(z[0]===fmt(2**tail)&&z[2]==='1 / '+(2**db+1),'dual')
        }
      }
      for (const [i,z] of D.walsh.entries()) for(let j of range(5))for(let k of [1,2]){
        wi=i;which=j;hop=k;
        const t=test(2);
        check((t[1]==='Legal')===(z.live*2>=z.total)&& +t[2]===(k===1?z.M:1),'walk');
        check(document.querySelectorAll('.track').length===z.M,'scores')
      }
      for (let j of range(D.scale.length)){
        scaleIdx=j;
        let z=test(3);
        check((z[3]==='Pass')===D.scale[j].tested,'sizes')
      }
      for(let i of range(5))for(let j of range(9)){
        variant=i;level=j;
        let z=test(4);
        check(+z[3]===D.syntax.variants[i].F,'address');
        check(document.querySelector('details:last-of-type .bits').textContent===D.syntax.variants[i].model,'model')
      }
      for(let i of range(2))for(let j of range(8)){
        mode=i;seed=j;
        const z=test(5),f=D.native[mode?'odd':'slack'];
        check(+z[3]===f.cnf.length,'cnf');
        check((document.querySelectorAll('.strip div').length===3)===!!f.models[bin(seed)],'promise');
      }
      b=3;s=2;w=2;ix=0;db=3;tail=6;wi=2;which=1;hop=1;scaleIdx=9;variant=4;level=5;mode=1;seed=7;section=5;paint();
      return counts
    }""")
    assert counts==[180,85,30,21,45,16]
    print('PASS rendered states',counts)
    def pick(id,v):
        page.locator('#'+id).select_option(str(v))
        layout()
    def action(name):
        page.get_by_role('button',name=name,exact=True).first.click()
        layout()
    for width in [810,320,375]:
        page.set_viewport_size({'width':width,'height':812})
        for i in range(6):
            click(i)
        print('All layouts',width)
    click(0)
    pick('b',5)
    pick('ix',2047)
    page.locator('.heat button').first.click()
    assert stats()[0]=='0'
    layout()
    pick('s',5)
    pick('w',1)
    assert stats()[0]=='½'
    pick('ix',0)
    for item in page.locator('summary').all():
        item.click()
        layout()
    click(1)
    pick('tail',18)
    pick('db',5)
    click(2)
    action('Middle')
    assert 'This tie is disabled' in page.inner_text('#page')
    action('Two flips')
    assert stats()[2]=='1'
    action('M = 4')
    assert stats()[1]=='Failed'
    click(3)
    pick('scaleIdx',20)
    pick('scaleIdx',0)
    assert stats()[3]=='Uncertified'
    click(4)
    pick('level',8)
    action('First hole')
    assert stats()[3]=='0'
    action('Bypass')
    assert stats()[3]=='1'
    click(5)
    action('XOR with slack')
    assert stats()[0]=='4'
    pick('seed',0)
    assert 'No extension exists' in page.inner_text('#page')
    print('PASS actual mobile selections, disclosure panels, failed starts, bridge and address reversals')
    browser.close()
