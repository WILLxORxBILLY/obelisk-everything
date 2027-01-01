"""Run exact finite checks and optionally inspect rendering with offline Chromium."""
import argparse,re,shutil,subprocess,sys,xml.etree.ElementTree as ET
from pathlib import Path
sys.dont_write_bytecode=True
from build import build,read,HERE,pdf
# Check text in SVG coordinate space, independently for each 540-unit panel.
BOUNDS="""()=>{
 const issues=[]
 if(document.documentElement.scrollWidth>innerWidth)issues.push('overflow at width '+innerWidth)
 for(let svg of document.querySelectorAll('svg')){
   const rect=svg.viewBox.baseVal,ts=[...svg.querySelectorAll('text')].map(el=>{
     const a=el.getBBox(),g=el.closest('g')
     return [el.textContent,{x:a.x+(g?542:0),y:a.y,width:a.width,height:a.height}]
   })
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
        page.set_default_timeout(5000)
        assert not errors,errors
        click=lambda t:page.click('#'+t)
        choose=lambda x,y:page.select_option('#'+x,str(y))
        test=lambda t:t in page.locator('#fig').text_content()
        def snap(index):
            if dest:page.screenshot(path=str(dest/(str(index)+'.png')),full_page=True)
        status=lambda:page.locator('#status').text_content()
        assert test('refuse') and test('R2')
        click('call26')
        assert test('Recovered letter') and test('refuse')
        click('tab1');click('goOriginal');assert test('Eight residents')
        click('goFinish');assert '8 occupied' in status()
        choose('tag','U');click('goE');assert test('Send E')
        click('tab2')
        for i in range(9):click('pop')
        assert page.locator('#pop').is_disabled() and 'Initial' in status()
        choose('grade',128);choose('code',58)
        assert page.locator('#decoded').text_content().startswith('Prefix')
        click('tab3');click('joint');assert '103' in status();errors+=page.evaluate(BOUNDS)
        click('tab4');choose('attack',5);assert 'Full forgery' in status()
        click('tab5');choose('fault',3);assert 'Both signs' in status()
        click('tab6');assert test('2 sign corrections')
        click('tab7');click('goRead');assert 'Reference' in status()
        click('reset')
        for width in [320,375,430,600,768,895,1041,1440]:
            page.set_viewport_size({'width':width,'height':940})
            for i in range(8):
                page.evaluate('(i)=>{o=defaults(i);paint()}',i)
                errors+=page.evaluate(BOUNDS)
                if width==1440:snap(i)
            if width==375:
                page.evaluate('o=defaults();paint()')
                snap('mobile')
        errors+=page.evaluate("""()=>{
          let issues=[]
          function inspect(){paint();issues.push(...("""+BOUNDS+""")())}
          for(let key of [0,1,4,5,6,7])for(let tag of ['E','U']){
            o={...defaults(key),tag}
            if(key<=1||key===7)for(let x=0;x<=38;x++){
              if(key===0&&(x<10||x>30||x>=19&&x<22))continue
              o.at=x;inspect()
            }
            else for(let x=0;x<6;x++){o.attack=x;o.fault=x%4;inspect()}
          }
          for(let key of [2,3]){
            o=defaults(key)
            for(let n of nodes){o.pick=n.id;inspect()}
          }
          return issues
        }""")
        pdf(page,plates)
        errors+=page.evaluate(BOUNDS)
        b.close()
    assert not errors,sorted(set(errors))[:22]
    print('Offline checks passed · 8 plates, 8 widths, 231 interval decodes, faults, controls and layout')
if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--browser',action='store_true')
    ap.add_argument('--snapshots',type=Path)
    ap.add_argument('--traces',type=Path)
    args=ap.parse_args()
    files,pages,js=build()
    for key,value in files.items():
        assert (HERE/key).read_bytes()==value.encode(),key
        if key.endswith('.svg'):ET.fromstring(value)
    assert len(re.findall(rb"/Type\s*/Page\b",(HERE/'plates.pdf').read_bytes()))==8
    run=['node','-',str(args.traces.resolve())] if args.traces else ['node']
    subprocess.run(run,input=js+read('check.js'),cwd=HERE,text=True,check=True)
    if args.browser or args.snapshots:browser(files['index.html'],pages,args.snapshots)
