"""Offline screen, exact output and standalone plate regression."""
import os,shutil,sys,json
from pathlib import Path
from playwright.sync_api import sync_playwright
from resident import save
from slack import cube,mul,apply,fail

def test(p):
    def fit():
        e=p.evaluate("""()=>[...document.querySelectorAll('body,section,aside,figure,.row,.controls,select,button')].filter(t=>t.scrollWidth>t.clientWidth+3).map(t=>[t.id,t.nodeName,t.scrollWidth,t.clientWidth])""")
        clip=p.evaluate("""()=>[...document.querySelectorAll('svg text')].filter(t=>{
          const r=t.getBBox(),s=t.ownerSVGElement.viewBox.baseVal;
          return r.x < 0 || r.y < 0 || r.x+r.width>s.width || r.y+r.height>s.height
        }).map(t=>t.textContent)""")
        assert not e and not clip,(e,clip)
    def export(fig,name):
        t=p.locator('#'+fig+' svg').evaluate("s=>new XMLSerializer().serializeToString(s)")+'\n'
        save('../evidence/res-'+name+'.svg',t)
    def choose(k,s):p.select_option('#'+k,str(s))
    fit()
    export('route','three');export('path','honest');export('excess','gap');export('graph','cycle')
    p.click('#four');export('route','four')
    choose('rank',1);export('route','cube')
    choose('trial','stale');export('path','stale')
    choose('machine','live');choose('trial','split');export('path','split')
    p.click('#safe');assert p.evaluate('drawGraph()')==1
    export('graph','order')
    p.click('#loop');assert p.evaluate('drawGraph()')==2
    p.click('#clear');choose('shadow',1);assert p.evaluate('drawGraph()')==2
    choose('shadow',0);p.locator('#inc button').nth(1).click();p.locator('#inc button').nth(4).click()
    assert p.evaluate('drawGraph()')==2
    print('Nine standalone SVG plates and live assignment controls checked')
    for r in (0,1):
        choose('rank',r)
        for name in ['swap','copy','free','same','twin']:
            choose('case',name)
            for panel in ['trip','mask']:
                choose('length',panel);o=p.evaluate('drawRoute()')
                assert o['ok']==(name in ('free','same')or(name=='swap' and panel=='trip')),(r,name,panel,o)
                if name=='swap' and panel=='mask':
                    assert o['K']==([35,18,36,8] if r==0 else [50,81,164,200]),o
                fit()
    print('Both peer pairs and 20 routing scenarios checked')
    for machine in ['live','clean']:
        choose('machine',machine)
        data=json.load(open(machine+'.json'))
        for j,rows in enumerate(data):
            for row in rows:
                choose('bank',str(6+j*2)+' '+row['frame']);choose('trial',row['trial'])
                o=p.evaluate('drawPath()')
                assert o['p']==row.get('value',row.get('result'))
                assert o['s']==row.get('expected',row.get('receipt'))
                assert o['pass']==(row['trial']in ('bound','select','mask','again','split','stale'))
                assert o['good']==(row['trial']in ('bound','select','mask','again'))
                fit()
    print('All 64 native passage controls checked')
    for d in [0,75]+[r['id']for r in json.load(open('forms.json'))['false']]:
        choose('form',d);p.click('#bit')
        data=p.evaluate("""()=>seq(64).map(x=>{el('selector').value=x;return drawExcess()})""")
        for x,o in enumerate(data):
            M=mul(cube(d),x)
            assert o==dict(ex=fail(M),a=apply(M,2),aa=apply(M,apply(M,2))),(d,x,o)
        p.click('#bad');o=p.evaluate('drawExcess()');assert o['aa']!=o['a']
    print('All 1,408 selector slices on both frame controls and the twenty adversaries checked')
    for width in (320,400,768,890,1080,1450):
        p.set_viewport_size(dict(width=width,height=870));fit()
        choose('machine','clean');choose('trial','omitLast');choose('case','copy');fit()
        choose('machine','live');choose('trial','split');choose('case','swap');fit()
    print('No overflow or clipped labels at six viewport widths from 320 to 1450')
    p.click('#play');p.wait_for_function("num('step')===1");p.click('#play');assert p.evaluate('timer===null')
    p.click('#flow');p.wait_for_function("num('phase')===1");p.click('#advance');assert p.evaluate("timer===null&&num('phase')===2")
    p.click('#finish');p.click('#advance');assert p.evaluate("num('phase')===4")
    print('Playback, step, pause, capture and inverse cuts checked')
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=b.new_page(viewport=dict(width=1170,height=920),offline=True,reduced_motion='reduce')
    p.set_default_timeout(6000)
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('../resident.html').read_text())
    assert not errors,errors
    test(p)
    assert not errors,errors
    b.close()
