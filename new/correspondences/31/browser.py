import runpy,sys,shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
g=runpy.run_path('square.py')
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    p=b.new_page(viewport=dict(width=1140,height=900))
    errors=[];p.on('pageerror',lambda e:errors.append(e))
    p.set_content(Path('Atlas.html').read_text())
    assert p.evaluate('st===5&&trace.length===9')
    assert p.locator('svg').evaluate('e=>[...e.querySelectorAll("text")].every(t=>t.getBBox().x+t.getBBox().width<1100)')
    if len(sys.argv)>1:p.screenshot(path=sys.argv[1])
    p.evaluate("""()=>{
      for(let k=0;k<28;k++)for(let i=0;i<3;i++)for(let delta of [1,2]){
        reset(k);for(let n=0;n<5;n++)step(F[k][(i+n*delta)%3]);
        if(st!==T[k]+5)throw Error('bit')
      }}""")
    outcomes=p.evaluate("""()=>S.map((f,k)=>f.map((p,i)=>{square(k);for(let t=0;t<4;t++)visit(f[(i+t)%4]);return res.split(' ')[0]}))""")
    for f,ans in zip(g['worlds'],outcomes,strict=True):assert ans==[g['dial'](f)]*4
    p.set_viewport_size(dict(width=380,height=730))
    p.locator('#twin').click()
    for _ in range(3):p.locator('#actions button').nth(1).click()
    assert p.evaluate('st<5&&C.includes(16)&&C.includes(0)')
    p.locator('#silence').click()
    p.locator('#parents button').nth(0).click();p.locator('#parents button').nth(2).click()
    assert p.locator('#saved').inner_text().startswith('Silence')
    assert not errors,errors
    b.close()
print('PASS 168 cyclic schedules, 48 parent rotations, W=5 extremum, mobile twins')
