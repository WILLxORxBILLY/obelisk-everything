"""Recheck the offline calculator and alignment plate, optionally with Chromium."""
import sys,re,shutil,subprocess,xml.etree.ElementTree as ET,argparse
from pathlib import Path
sys.dont_write_bytecode=True
from build import DIR,build,read,printpage
def browser(html,plate,snapshots):
    from playwright.sync_api import sync_playwright
    errors=[]
    if snapshots:snapshots.mkdir(parents=True,exist_ok=True)
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
        page=b.new_page(offline=True,viewport={'width':1260,'height':1100})
        page.on('request',lambda r:errors.append(r.url))
        page.on('pageerror',lambda e:errors.append(str(e)))
        page.set_content(html)
        assert not errors,errors
        click=lambda i:page.click('#'+i)
        has=lambda i,t:t in page.locator('#'+i).text_content()
        assert has('result','flips') and has('joint','[151]') and has('possible','Ambiguous')
        if snapshots:page.screenshot(path=str(snapshots/'desktop.png'),full_page=True)
        click('match');assert has('result','start together') and has('joint','true h at i is 0')
        click('late');page.locator('#span').fill('39');assert has('test','Different prefixes')
        click('expire');click('align')
        assert has('result','Expired') and has('test','closed') and has('possible','closed')
        click('fresh')
        assert has('test','Unique start')
        page.locator('#iv').fill('511');page.locator('#jv').fill('510')
        click('advance');assert page.evaluate('i===0&&j===511')
        page.select_option('#n','3')
        assert has('possible','Exact') and has('b','Solo XOR')
        page.select_option('#n','4')
        assert has('possible','Nine-bit keys')
        click('amb');assert has('joint','both h bits')
        click('torn')
        for width in [320,375,430,630,768,810,1040,1440]:
            page.set_viewport_size({'width':width,'height':960})
            if snapshots and width==375:page.screenshot(path=str(snapshots/'mobile.png'),full_page=True)
            assert page.evaluate("document.documentElement.scrollWidth<=innerWidth"),width
            for start in [0,1,2,511]:
                assert page.evaluate("(s)=>{preset(s,s,1,39);return [...document.querySelectorAll('section')].every(x=>x.scrollWidth<=x.clientWidth)}",start),width
            click('torn')
        printpage(page,plate)
        errors+=page.evaluate("""()=>{
          const ts=Array.from(document.querySelectorAll('text'),el=>[el.textContent,el.getBBox()]),e=[]
          ts.forEach(([s,r],i)=>{
           if(r.x<0||r.y<0||r.x+r.width>1150||r.y+r.height>806)e.push(s)
           for(let [t,a] of ts.slice(i+1))if(a.x<r.x+r.width&&r.x<a.x+a.width&&a.y<r.y+r.height&&r.y<a.y+a.height)e.push(s+' / '+t)
          });return e
        }""")
        b.close()
    assert not errors,errors
    print('Offline controls, expiry, eight widths, print dimensions and text bounds passed')
if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--browser',action='store_true')
    ap.add_argument('--snapshots',type=Path)
    args=ap.parse_args()
    html,plate,js=build()
    assert (DIR/'index.html').read_text()==html
    assert (DIR/'alignment.svg').read_text()==plate
    ET.fromstring(plate)
    assert len(re.findall(rb'/Type\s*/Page\b',(DIR/'alignment.pdf').read_bytes()))==1
    subprocess.run(['node'],input=js+read('checks.js'),text=True,check=True)
    if args.browser or args.snapshots:browser(html,plate,args.snapshots)
