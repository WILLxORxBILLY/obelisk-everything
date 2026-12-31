"""Browser test of the self-contained 3-D projection and every certificate."""
from playwright.sync_api import sync_playwright
from pathlib import Path
from importlib.metadata import version
import os
assert __debug__
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.environ.get('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
    p=b.new_page(offline=True)
    p.set_default_timeout(4500)
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('index.html').read_text())
    print('Chromium',b.version,'Playwright',version('playwright'))
    assert not errors,errors
    ev=p.evaluate
    click=lambda k:p.locator('#'+k).click()
    tab=lambda k:p.locator('[data-tab='+k+']').click()
    for width in (320,390,780,860,1180):
        for theme in ('light','dark'):
            p.set_viewport_size(dict(width=width,height=925));p.emulate_media(color_scheme=theme)
            for mode in ['query','gate','reader']:
                tab(mode)
                assert ev('document.documentElement.scrollWidth<=innerWidth'),(width,mode)
                assert ev('''()=>[...document.querySelectorAll(".world svg")].every(
                 svg=>svg.querySelectorAll("text").length===8&&[...svg.querySelectorAll("text")].every(e=>{
                 let r=e.getBoundingClientRect(),s=svg.getBoundingClientRect();
                 return r.left>=s.left-1&&r.right<=s.right+1&&r.top>=s.top-1&&r.bottom<=s.bottom+1}))''')
                if os.getenv('CAPTURE_DIR') and width in (320,1180) and theme=='light':
                    p.screenshot(path=str(Path(os.environ['CAPTURE_DIR'])/(mode+str(width)+'.png')),full_page=True)
    tab('query')
    before=ev("['svg0','svg1'].map(s=>$(s).innerHTML)")
    box=p.locator('#svg1').bounding_box()
    p.mouse.move(box['x']+90,box['y']+110)
    p.mouse.down();p.mouse.move(box['x']+172,box['y']+125,steps=5);p.mouse.up()
    after=ev("['svg0','svg1'].map(s=>$(s).innerHTML)")
    assert all(a!=c for a,c in zip(before,after))
    click('home')
    assert ev("['svg0','svg1'].map(s=>$(s).innerHTML)")==before
    for mode in ['unique','majority','count','interval','gate']:
        if mode=='gate':tab(mode)
        else:p.select_option('#kind',mode)
        assert ev("$('s').textContent")=='89,208'
        click('next');click('undo')
        meas=ev('''()=>{
        let ret=[];for(let rival=1;rival<5;rival++){
         $('other').value=rival;
         for(idx=0;idx<panel().length;idx++){
          run();let [f,E,c,m,ds]=B.faces[rival];
          let check=tab==='gate'?ds[idx][2].length===document.querySelectorAll('#svg1 line[stroke-dasharray="6 4"]').length
           :document.querySelectorAll('#svg1 circle[stroke-width="3"]').length===count(c,panel()[idx]);
          ret.push(check&&document.querySelectorAll('#svg1 text').length===8);
         }
         idx=0;
        }run();return ret}''')
        assert all(meas)
        click('finish')
        assert ev("$('n').textContent")=='1'
        assert ev("$('s').textContent")==('2' if mode=='gate' else '12')
        print(mode,'tested',len(meas),'views, final class count 1')
    tab('reader')
    for i,x in enumerate(['—','1/2','—']):
        p.locator('[data-role="'+str(i)+'"]').click()
        assert ev("$('areas').rows[2].cells[2].textContent")==x
    click('reset')
    assert not errors,errors
    print('30 responsive views, synchronized drag, reset, 3 reader settings, no errors')
    b.close()
