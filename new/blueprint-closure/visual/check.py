"""Reproduce offline charts and run exact finite audits. Optional Chromium interaction tests."""
import sys, subprocess, re, shutil, argparse, xml.etree.ElementTree as ET
from pathlib import Path
sys.dont_write_bytecode=True
from build import HERE, read, build, pdf
BOUNDS="""()=>{
 const issues=[]
 if(document.documentElement.scrollWidth>innerWidth)issues.push('overflow at width '+innerWidth)
 for(let svg of document.querySelectorAll('svg')){
   const rect=svg.viewBox.baseVal,ts=[...svg.querySelectorAll('text')].map(el=>[el.textContent,el.getBBox()])
   ts.forEach(([t,a],i)=>{
     if(a.x<0||a.y<0||a.x+a.width>rect.width||a.y+a.height>rect.height)issues.push('outside '+t)
     for(let [u,b] of ts.slice(i+1)) if(a.x<b.x+b.width&&a.x+a.width>b.x&&a.y<b.y+b.height&&a.y+a.height>b.y)issues.push('overlap '+t+' / '+u)
   })
 }
 return issues
}"""
def browser(html,plates,dest):
    from playwright.sync_api import sync_playwright
    errors=[]
    if dest:dest.mkdir(parents=True,exist_ok=True)
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
        page=b.new_page(offline=True,viewport={'width':1210,'height':1000})
        page.on('pageerror',lambda e:errors.append(str(e)))
        page.on('request',lambda r:errors.append(r.url))
        page.set_content(html)
        assert not errors,errors
        click=lambda t:page.click('#'+t)
        choose=lambda x,y:page.select_option('#'+x,str(y))
        test=lambda t:t in page.locator('#fig').text_content()
        for i in range(7):
            click('tab'+str(i))
            if dest:page.screenshot(path=str(dest/('tab'+str(i)+'.png')),full_page=True)
        click('tab0')
        choose('dimension',6);click('rev')
        assert test('T(16, 38) = 54')
        choose('chart',0);assert page.locator('#use').is_disabled()
        choose('chart',1);click('use');assert test('No common scalar')
        choose('m',15);click('sign1');assert test('UV = −VU')
        click('bit0');assert page.locator('#compose').is_disabled()
        choose('m',0);click('compose');assert test('equal lifts')
        choose('c',1);assert test('opposite lifts')
        click('aU');assert test('Public actions differ')
        click('aundo');click('compare')
        assert test('Refuse')
        choose('fix',1);assert test('Refuse')
        choose('fix',4);assert test('Determinate · +1')
        choose('cut',0);assert test('Determinate · −1')
        click('tab4');choose('event','copy');click('live')
        assert test('miss') and test('halt')
        choose('event','new');assert test('moved tap')
        click('tab5');choose('metric',6);choose('r',8)
        assert page.evaluate("by('fig').textContent.includes(fmt(prices(o).rows[2].assignments))")
        click('reset')
        for width in [320,375,430,600,768,871,1150,1440]:
            page.set_viewport_size({'width':width,'height':930})
            for i in range(7):
                page.evaluate('(i)=>show(i)',i)
                errors+=page.evaluate(BOUNDS)
            if dest and width==375:
                page.evaluate('show(3)')
                page.screenshot(path=str(dest/'mobile.png'),full_page=True)
        errors+=page.evaluate("""()=>{
          let states=[]
          function inspect(i){show(i);states.push(...("""+BOUNDS+""")())}
          for(let dimension of [6,8])for(let rev of [true,false]){
            o={...state(),dimension,rev}
            for(let chart in origin(o).pairs){o.chart=+chart;inspect(0)}
          }
          for(let m=0;m<16;m++){o.m=m;inspect(1)}
          for(let b of ['VUVUVUVU','U','VU'])for(let c of [0,1]){
            o={...state(),a:'UVUVUVUV',b,c,cut:6};inspect(2);inspect(3)
          }
          for(let live of [true,false])for(let scenario in situations){o.live=live;o.scenario=scenario;inspect(4)}
          for(let metric in metrics)for(let r of [6,8]){
            o={...state(),metric:+metric,r};inspect(5)
          }
          return states
        }""")
        assert not errors,errors[:12]
        pdf(page,plates)
        b.close()
    assert not errors,errors[:12]
    print("Seven offline plates and print rendering, eight widths, interactions and boundary cases passed")
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--browser',action='store_true')
    p.add_argument('--snapshots',type=Path)
    args=p.parse_args()
    files,pages,js=build()
    for name,data in files.items():
        assert (HERE/name).read_bytes()==data.encode(),name
        if name.endswith('.svg'):ET.fromstring(data)
    assert len(re.findall(rb"/Type\s*/Page\b",(HERE/'plates.pdf').read_bytes()))==7
    print("Seven vector plates and offline HTML reproduced",flush=True)
    subprocess.run(['node'],input=js+read('check.js'),cwd=HERE,text=True,check=True)
    if args.browser or args.snapshots:browser(files['index.html'],pages,args.snapshots)
