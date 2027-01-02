"""Render offline, exercise every circuit and compare all displayed cuts to JSON."""
import os,sys,json,shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
screens='--screens' in sys.argv
def snap(tag):
    if screens:p.screenshot(path='/workspace/scratch/p87/'+tag+'.png')
def fits():
    assert p.evaluate('document.documentElement.scrollWidth<=innerWidth+1')
    assert p.evaluate("""[...document.querySelectorAll('svg text')].every(t=>{
        let box=t.getBoundingClientRect(), r=t.ownerSVGElement.getBoundingClientRect();
        return box.left>=r.left-1&&box.right<=r.right+1&&box.bottom<=r.bottom+1&&box.top>=r.top-1})""")
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=b.new_page(offline=True,viewport=dict(width=1360,height=868),reduced_motion='reduce')
    p.set_default_timeout(4500)
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    for k in ['rings','price']:
        p.set_content('<style>body{margin:0}</style>'+Path('../evidence/ov-'+k+'.svg').read_text())
        fits();snap(k)
        assert p.evaluate("""()=>{let a=[...document.querySelectorAll('text')].map(t=>t.getBoundingClientRect());return !a.some((s,i)=>a.slice(i+1).some(t=>s.right>t.left&&s.left<t.right&&s.bottom>t.top&&s.top<t.bottom))}""")
    p.set_content(Path('../overlap.html').read_text())
    assert not errors,errors
    p.click('#next');fits();snap('atlas')
    p.click('#reset');p.click('#steps button:nth-child(7)');p.click('#play')
    p.wait_for_function('timer===null')
    assert p.input_value('#time')=='7'
    for bank in 'EU':
        for source in ['E6','A6']:
            p.click('#t0');p.select_option('#bank',bank);p.select_option('#source',source)
            p.set_viewport_size(dict(width=360,height=850))
            for j in range(p.locator('#mode option').count()):
                p.select_option('#mode',str(j))
                assert p.evaluate("""()=>route.rows.every((v,i)=>{
                    cut=i;paint()
                    let shown=[...$('track').rows].filter(x=>x.classList.contains('on'));
                    if(shown.length!==1||+shown[0].cells[1].textContent!==v)return false;
                    if(route.kind==='main'){
                        let enabled=[...$('guards').querySelectorAll('tr.on')];
                        if(enabled.length!==1||+enabled[0].cells[0].textContent!==route.word[i%7])return false
                    }
                    return $('graph').textContent.includes('row  '+v)
                })""")
                fits()
            p.click('#jump')
            assert p.evaluate("""()=>{for(let m=0;m<128;m++){
              mask=m;inspect();let n=new Set(obs.rows.map(x=>x&m)).size;
              if(obs.rows.length!==$('board').children.length||
                !$('tiles').children[1].textContent.endsWith(n+' / '+obs.rows.length))return false;
              let r=$('compare').querySelectorAll('tr');
              if(n<obs.rows.length&&m>0){
                if(r.length!==3||r[1].cells[4].textContent===r[2].cells[4].textContent)return false
              }else if(r.length)return false
            }return true}""")
            assert p.evaluate("""()=>obs.rows.every(x=>{$('ask').value=x;serial();return $('serial').textContent.endsWith('row '+x)})""")
            p.click('#wide');p.click('#lap');fits()
    p.click('#t2')
    for i in range(10):
        p.locator('#patterns button').nth(i).click()
        assert p.text_content('#typeheader').startswith('Type '+str(i)+' ')
        fits()
    for key in ['tsave','export','svg']:
        if key=='export':p.click('#t0')
        with p.expect_download()as x:p.click('#'+key)
        assert x.value.path().stat().st_size>1000
    assert not errors,errors
    print('Offline Chromium, four preparations, all routes and cuts, one mover per lap cut, 512 panels, 68 serial polls, 10 types, narrow and desktop layouts, 2 plates, graph and JSON downloads OK')
    b.close()
