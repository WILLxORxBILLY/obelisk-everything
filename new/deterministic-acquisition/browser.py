"""Offline browser contract. Exercise all three views with no external I/O."""
import os
from pathlib import Path
from playwright.sync_api import sync_playwright
with sync_playwright() as w:
    b=w.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
    p=b.new_page(offline=True)
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('index.html').read_text(),timeout=25000)
    p.wait_for_function("window.ready===true",timeout=8000)
    ev=p.evaluate
    assert ev('''()=>D.native.runs.filter(v=>v.n===8&&v.policy==='all').every(v=>{
      let j=A.findIndex(x=>x.join()===v.output.join())
      let s=walk(j,v.t,[0,2].slice(0,v.t))
      return s.length===v.observations&&s.every((a,i)=>{let b=v.steps[i+1]
        return b.q.join()===a.slice(2,5).join()&&b.packet[1]===a[5]&&b.seen[0]===a[6]})
    })''')
    assert ev("()=>D.trees.every((_,t)=>[0,17,256,4095,4607].every(i=>walk(i,t,[2,6].slice(0,t)).length<=[13,17,20][t]))")
    p.locator('#flips button').first.click();assert ev("F.join()")== "2"
    p.locator('#t').select_option("0")
    assert ev("F.length===0")
    for width in (390,1024):
        p.set_viewport_size(dict(width=width,height=920))
        for i in (0,1,2):
            p.locator("nav button").nth(i).click()
            if i==1:
                for n in ('6','8'):
                    p.locator('#r').select_option(n)
                    assert p.locator('#chart span').count()==int(n)**2
            if i==2:
                for j in range(14):
                    p.locator('#retry').select_option(str(j))
                    assert ev("document.querySelectorAll('#evrows tbody tr').length===D.traces[+$('retry').value].events.length")
            assert ev("document.documentElement.scrollWidth<=innerWidth"),(width,i)
    assert not errors,errors
    print('Offline Chromium passed native U/E/W path match, flip routing, 14 retry traces, 390/1024 px')
    b.close()
