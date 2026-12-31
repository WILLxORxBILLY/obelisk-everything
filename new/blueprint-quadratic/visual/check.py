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
        for j,name in enumerate(['contact','split','noise','walk','cost']):
            page.locator('#tab'+str(j)).click()
            assert page.evaluate("()=>{const div=document.createElement('div');div.innerHTML=records()[tab];return div.innerHTML===by('fig').innerHTML}")
            if dest:page.screenshot(path=str(dest/(name+'.png')),full_page=True)
        page.evaluate('show(0)')
        for rec in json.loads(read('../evidence/traces.json')):
            page.select_option('#trace',rec['name'])
            for j,st in enumerate(rec['steps']):
                page.select_option('#split',str(j))
                errors+=page.evaluate(BOUNDS)
                page.fill('#slider',str(len(st['queries'])))
                page.evaluate('show(1)')
                errors+=page.evaluate(BOUNDS)
                page.evaluate('show(0)')
        for mode in ['E6 paired','U8 paired']:
            page.select_option('#trace',mode)
            page.click('#next')
            assert 'Side dimensions' in page.locator('#extra').text_content()
            errors+=page.evaluate(BOUNDS)
        for mode in ['Third','Walk']:
            page.select_option('#trace',mode)
            page.click('#corrupted')
            assert 'channel flip' in page.locator('#readout').text_content()
            errors+=page.evaluate(BOUNDS)
        page.evaluate('show(2)')
        for trigger,msg in [('tie','refuse'),('wrong','incorrect'),('sample','correct'),('clean','correct')]:
            page.locator('#'+trigger).click()
            assert page.locator('#readout').text_content().endswith(msg)
            errors+=page.evaluate(BOUNDS)
        page.click('#flip5')
        assert page.locator('#readout').text_content().startswith('1 flip')
        page.evaluate('show(3)')
        page.click('#fault')
        assert page.evaluate('wi===8')
        page.click('#next')
        assert 'impossible' in page.locator('#extra').text_content()
        for w in (320,380,430,580,768,840,1024,1280):
            page.set_viewport_size({'width':w,'height':920})
            for j in range(5):
                page.evaluate('(j)=>show(j)',j)
                errors+=page.evaluate(BOUNDS)
            if dest and w==380:page.screenshot(path=str(dest/'mobile.png'),full_page=True)
        page.click('#at256')
        assert page.evaluate('rank===256')
        pdf(page,plates)
        errors+=page.evaluate(BOUNDS)
        b.close()
    assert not errors,errors[:10]
    print('Offline controls, eight display widths and five print pages checked')

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--browser',action='store_true')
    p.add_argument('--snapshots',type=Path)
    args=p.parse_args()
    files,pages,js=build()
    for path,data in files.items():
        assert (HERE/path).read_bytes()==data.encode(),path
        if path.endswith('.svg'):ET.fromstring(data)
    assert len(re.findall(rb"/Type\s*/Page\b",(HERE/'plates.pdf').read_bytes()))==5
    print('Self-contained atlas and five vector plates reproduced',flush=True)
    if args.browser or args.snapshots:browser(files['index.html'],pages,args.snapshots)
    extra='const reference='+read('../packet/quadratic-checks.json')+'\nconst native='+json.dumps([json.loads(s)[1:] for s in read('../evidence/requests.jsonl').splitlines()])+'\n'
    subprocess.run(['node'],input=js+extra+read('check.js'),text=True,check=True)
