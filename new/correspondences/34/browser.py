from pathlib import Path
from playwright.sync_api import sync_playwright
from collections import Counter
import sys,shutil,runpy
bank=runpy.run_path('bank.py')
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    p=b.new_page(viewport=dict(width=1190,height=975));err=[]
    p.on('pageerror',lambda e:err.append(e))
    p.set_content(Path('Atlas.html').read_text())
    assert not err,err
    if len(sys.argv)>1:
        p.screenshot(path=sys.argv[1]+'.png')
        p.locator('details').nth(1).evaluate('e=>e.open=true')
        for i in range(2):p.locator('svg[aria-label^="The same"],svg[aria-label^="Where"]').nth(i).screenshot(path=sys.argv[1]+str(i)+'.png')
    assert p.evaluate("Array.from({length:33},(_,i)=>{$('slack').value=i;return price()})")==[i//2+1 for i in range(33)]
    assert Counter(p.evaluate("Array.from({length:256},(_,i)=>setMask(i))"))=={2:16,3:48,4:15,'∞':177}
    got=p.evaluate("""()=>{let a=[];for(let i=0;i<28;i++){
      $('f').selectedIndex=i;setup();
      for(let j=0;j<3;j++)for(let k=0;k<4;k++){
        $('p').selectedIndex=j;$('path').selectedIndex=k;a.push(trace())}}return a}""")
    check=[]
    for i in range(28):
        actors,q,A=bank['model'](i)
        for a in actors:
            for j in (0,1,0,0):check.append([q^a^(151*j),j])
    assert got==check
    p.set_viewport_size(dict(width=390,height=760))
    p.locator('#cycle').click();assert 'No finite' in p.locator('#rule').inner_text()
    p.locator('#up').click();assert 'Maximal' in p.locator('#rule').inner_text()
    assert p.evaluate('document.documentElement.scrollWidth<=390')
    assert not err,err
    b.close()
print('PASS 336 histories, 33 caps, 256 masks, desktop and mobile')
