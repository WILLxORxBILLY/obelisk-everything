"""Offline behavioral tests of the rendered instrument."""
from pathlib import Path
import os,json
from importlib.metadata import version
from playwright.sync_api import sync_playwright
assert __debug__
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.environ.get('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
    print('Chromium',b.version,'Playwright',version('playwright'))
    p=b.new_page(offline=True)
    p.set_default_timeout(5000)
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('index.html').read_text())
    ev=p.evaluate
    def tab(s):p.locator('[data-tab='+s+']').click()
    assert not errors,errors
    for w in [320,390,755,1180]:
        p.set_viewport_size(dict(width=w,height=1050))
        for c in ('light','dark'):
            p.emulate_media(color_scheme=c)
            for k in ['graphs','panel','cost','tap']:
                tab(k)
                assert ev('document.documentElement.scrollWidth<=innerWidth'),(w,c,k)
    tab('graphs')
    d=json.loads(Path('data/frames.json').read_text())
    for k in ['six','eight']:
        p.locator('#rank').select_option(k)
        assert ev('''[...document.querySelectorAll('#decks svg')].map(s=>s.querySelectorAll('line').length)''')==[len(f['edges']) for f in d[k]['frames']]
        assert ev('[el("bit0").textContent,el("bit1").textContent]')==['Bit 0','Bit 1']
        p.locator('#op').select_option('R')
        assert ev('[el("sum0").textContent,el("sum1").textContent]')==['Sum '+str(f['echo']) for f in d[k]['frames']]
        assert ev('''()=>bank.lap.every((a,x)=>[0,1].every(i=>trial(i,0,x,0,"L").total===a))''')
        assert ev('''()=>bank.lap.every((a,x)=>bank.lap.every((b,y)=>[0,1].every(i=>
        trial(i,x,y,0,"R").total===(trial(i,x,y,0,"Y").total^(pair(a,y)*x)^(pair(x,y)*a)))))''')
        original=p.locator('#svg1').inner_html()
        p.locator('#svg0').press('ArrowRight')
        assert original!=p.locator('#svg1').inner_html()
        p.locator('#default').click()
        assert ev('''()=>[...document.querySelectorAll("svg")].every(g=>{let b=g.getBBox();return b.x>0&&b.y>0&&b.x+b.width<482&&b.y+b.height<344})''')
    tab('panel')
    for v in d['masks']:
        x=ev('''a=>{for(let i=0;i<4;i++)if((a^m)>>i&1)document.querySelectorAll('#mask button')[i].click()
        return [...document.querySelectorAll('#tables td')].map(e=>Number(e.textContent))}''',v['m'])
        assert x==[b for f in v['scores'] for row in f for b in row]
        assert p.locator('#tables .num').last.inner_text()==v['word']
    tab('cost')
    assert ev('''()=>C.every(a=>{el('r').value=a.r;capacity(true);return el('capacity').textContent.includes('determined')&&
       (+el('blind').textContent.split(' ')[0]===a.blind) && (!a.free || (el('m').value=a.free-1,capacity(false),el('capacity').textContent.includes('Four')))})''')
    tab('tap')
    for j in range(4):
        p.locator('#route').select_option(index=j)
        assert p.locator('#trace .word').all_text_contents()==[s[j] for s in ('1100','1100','1000','1000','0000','0000')]
    assert ev('''()=>{step=13;let ok=0;for(let j=0;j<144;j++){el("order").value=j;service()
      if(!el("state").textContent.includes("Release ready"))return false
      if(!el("packet").querySelector(".warn"))ok++
      if([...el("packet").children].map(e=>+e.textContent).sort().join()!==S.ids.slice().sort().join())return false}return ok===1}''')
    assert not errors,errors
    b.close()
print('All input pairs, synchronized rotation, 16 apertures, 256 sizes, 4 routes, 144 schedules. Light/dark at 320, 390, 755 and 1180.')
