"""Regenerate vectors and run finite audits. Optional browser pass checks offline behavior."""
import sys,subprocess,shutil,json,re,argparse,xml.etree.ElementTree as ET
from pathlib import Path
sys.dont_write_bytecode=True
from build import HERE,read,build,pdf
BOUNDS="""()=>{
 let errors=[]
 if(document.documentElement.scrollWidth>innerWidth)errors.push('page overflow '+innerWidth)
 for(let svg of document.querySelectorAll('svg')){
   const rect=svg.viewBox.baseVal,ts=[...svg.querySelectorAll('text')].map(el=>[el.textContent,el.getBBox()])
   ts.forEach(([t,a],i)=>{
     if(a.x<0||a.y<0||a.x+a.width>rect.width||a.y+a.height>rect.height)errors.push('outside '+t)
     for(let [u,b] of ts.slice(i+1)) if(a.x<b.x+b.width&&a.x+a.width>b.x&&a.y<b.y+b.height&&a.y+a.height>b.y)errors.push('overlap '+t+' / '+u)
   })
 }
 return errors
}"""
def browser(html,plates,dest):
    from playwright.sync_api import sync_playwright
    errors=[]
    if dest:dest.mkdir(parents=True,exist_ok=True)
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
        page=b.new_page(offline=True,viewport={'width':1240,'height':1100})
        page.on('pageerror',lambda e:errors.append(str(e)))
        page.on('request',lambda r:errors.append(r.url))
        page.set_content(html)
        assert not errors,errors
        for i,key in enumerate(['capture','transport','lifetime','entropy','cost','dependencies']):
            page.click('#tab'+str(i))
            assert page.evaluate("()=>{let d=document.createElement('div');d.innerHTML=records()[tab];return d.innerHTML===by('fig').innerHTML}")
            if dest:page.screenshot(path=str(dest/(key+'.png')),full_page=True)
        page.click('#tab0')
        for mode,w in [('swap','Refused'),('bypass','invalid source'),('wrap','outside deadline')]:
            page.select_option('#fault',mode)
            assert w in page.locator('#readout').text_content()
        page.click('#reset')
        page.click('#tab1')
        page.click('#damage')
        page.click('#dark')
        assert 'failure' in page.locator('#readout').text_content()
        page.click('#reset')
        page.click('#tab2')
        page.click('#fresh')
        assert '24 new root' in page.locator('#readout').text_content()
        page.click('#tab3')
        assert '-12' in page.locator('#readout').text_content()
        page.click('#refusal');page.click('#now')
        assert 'total 28' in page.locator('#readout').text_content()
        page.click('#reset')
        page.click('#tab4')
        page.locator('#block').fill('1')
        assert page.evaluate("[...document.querySelectorAll('#scalebill tbody tr')].every(t=>t.cells[2].textContent===t.cells[3].textContent)")
        page.select_option('#metric','statements')
        page.select_option('#schedule','parallel')
        page.click('#reset')
        for width in [320,375,430,650,768,980,1150,1440]:
            page.set_viewport_size({'width':width,'height':930})
            for i in range(6):
                page.evaluate('(i)=>show(i)',i)
                errors+=page.evaluate(BOUNDS)
            if dest and width==375:page.screenshot(path=str(dest/'mobile.png'),full_page=True)
        errors+=page.evaluate("""()=>{
          let states=[]
          function inspect(i){show(i);states.push(...("""+BOUNDS+""")())}
          for(let r of [6,8]){
            o=defaults();o.r=r;o.q=[msk(r),msk(r),msk(r)]
            for(let fault of Object.keys(faults)){o.fault=fault;inspect(0);inspect(5)}
            o.damage=true;inspect(1);o.breakAt=2;inspect(2)
          }
          for(let metric of Object.keys(metrics))for(let choice of ['6','8','matched']){
            o.metric=metric;o.choice=choice;inspect(4)
          }
          for(let keep of [0,1,65535,12094]){o.keep=keep;inspect(3)}
          return states
        }""")
        pdf(page,plates)
        errors+=page.evaluate(BOUNDS)
        b.close()
    assert not errors,errors[:12]
    print("Offline controls, six print pages, eight widths and reverse paths checked")

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--browser',action='store_true')
    p.add_argument('--snapshots',type=Path)
    args=p.parse_args()
    files,pages,js=build()
    for name,data in files.items():
        assert (HERE/name).read_bytes()==data.encode(),name
        if name.endswith('.svg'):ET.fromstring(data)
    assert len(re.findall(rb"/Type\s*/Page\b",(HERE/'plates.pdf').read_bytes()))==6
    print("Six vector plates and offline HTML reproduced",flush=True)
    subprocess.run(['node'],input=js+read('check.js'),cwd=HERE,text=True,check=True)
    if args.browser or args.snapshots:browser(files['index.html'],pages,args.snapshots)
