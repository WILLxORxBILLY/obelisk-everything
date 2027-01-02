import sys,shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
with sync_playwright()as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    p=b.new_page(viewport={'width':1160,'height':1040})
    errors=[];p.on('pageerror',lambda err:errors.append(str(err)))
    p.set_content(Path('atlas.html').read_text())
    assert not errors,errors
    svgs=[]
    for j,name in enumerate(['pulses','cancel','choice','bill','drift']):
        p.evaluate(f'view({j})')
        for w in [360,1160]:
            p.set_viewport_size({'width':w,'height':1040})
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
        svg=p.locator('svg')
        s=svg.evaluate('e=>e.outerHTML')+'\n';svgs.append(s)
        a=Path(name+'.svg')
        if '--write' in sys.argv:a.write_text(s)
        assert a.read_text()==s
        if j==0:
            p.evaluate("""()=>{for(let [r,[m,w]] of Object.entries(schedules)){
              $('report').value=r;draw();for(let i=1;i<=w.length;i++){$('slot').value=i;draw()
              if(!$('paper').textContent.includes('Slot '+i+' '))throw Error('slot')}}}""")
        if j==1:
            p.evaluate("""()=>{for(let i=0;i<=180;i++)for(let y of [0,1]){
              if(quat(0,y,i).bad>1e-20||Math.abs(quat(2,y,90).bad-1024/3125)>1e-12)throw Error('weights')
            }
            if(Math.abs((quat(1,0,90).bad+quat(1,1,90).bad)/2-516947968/6103515625)>1e-12)throw Error('order')}""")
        if j==2:
            p.evaluate("""()=>{for(let i=0;i<64;i++){setSigns(i);let [r,o,b]=routes[i];if(!str(i,6).match(/^(11|..11|....11)/)&&b)throw Error('sign')}}""")
        if j==3:
            p.evaluate("()=>{$('cap').value=42;draw()}");assert '64 out of 64' in svg.text_content()
        if j==4:
            p.evaluate("()=>{$('eps').value=-100;draw()}");assert '1.000e+0' in svg.text_content()
    assert not errors,errors
    p.set_content('<style>@page{size:1120px 660px;margin:0}body{margin:0}svg{display:block;break-after:page}</style>'+''.join(svgs))
    if '--write'in sys.argv:p.pdf(path='Plates.pdf',prefer_css_page_size=True,print_background=True)
    b.close()
print('PASS 56 slots, 362 angle and middle-bit combinations, 64 sign words, cost, drift, SVGs and both widths')
