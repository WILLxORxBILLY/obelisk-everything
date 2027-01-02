"""Headless browser audits and static plates of the same data and controls."""
from pathlib import Path
import json,sys,hashlib
from playwright.sync_api import sync_playwright
D=json.loads(Path('data.json').read_text())
with sync_playwright() as p:
    b=p.chromium.launch(executable_path='/usr/bin/chromium')
    page=b.new_page(viewport={'width':1280,'height':940})
    errors=[];page.on('pageerror',lambda z:errors.append(str(z)))
    page.set_content(Path('index.html').read_text())
    assert not errors,errors
    ev=page.evaluate
    assert ev("sources")==D
    for i,s in enumerate(['decoder','active','mixed','arithmetic']):
        ev('n=>tab(n)',i)
        shot=page.screenshot(full_page=True)
        out=Path(s+'.png')
        if '--write' in sys.argv:out.write_bytes(shot)
        assert out.read_bytes()==shot,s
        print(s,hashlib.sha256(shot).hexdigest())
    for w in [1280,1024,820,720,390,320]:
        page.set_viewport_size({'width':w,'height':840})
        for i in range(4):
            page.locator('nav button').nth(i).click()
            assert ev('document.documentElement.scrollWidth')<=w,(w,i)
            assert not any(s in page.locator('main').inner_text()for s in ('NaN','undefined','Infinity'))
            if i==2:assert '60,466,176' in page.locator('main').inner_text()
            if i<2:
                q=page.locator('#map').bounding_box()
                assert abs(q['width']-q['height'])<.01
        page.locator('#ord').select_option(index=7)
        assert '40 of 40' in page.locator('main').inner_text(),(w,ev('order'),errors)
    page.set_viewport_size({'width':1280,'height':940})
    ev('tab(0)')
    for k,v in enumerate(D['cases']['data']):
        for z,a in enumerate(v['axes']):
            counts=ev('''([i,j])=>{k=i;side=j;sieve();let a=D.cases[i].axes[j],count=a.layers.map(()=>0);
            let bitmap=$('map').getContext('2d').getImageData(0,0,512,512).data;
            for(let w=0;w<16384;w++){
             let u=stage(a,w),pos=4*(4*(w%128)+512*(4*(w>>7)));
             let c=colors[u==a.layers.length?3:u];
             if(parseInt(c.slice(1),16)!=bitmap[pos]*65536+bitmap[pos+1]*256+bitmap[pos+2])throw Error(w);
             for(let g=0;g<u;g++)count[g]++
            }return count}''',[k,z])
            assert counts==[r[0] for r in a['widths']]
        words=ev('i=>seq(16384).map(w=>{let {t,g}=trace(D.cases[i],w);return t+16384*g})',k)
        assert len({x%16384 for x in words})==16384
        for w,h in enumerate(words):
            g=0
            for j,ab in enumerate(v['gates']):
                x,y=[(h>>(2*j+d)&1)^((a&g).bit_count()&1) for d,a in enumerate(ab)]
                assert 3-2*x-y==w>>(2*j)&3
                g|=(x*y)<<j
            assert g==h>>14
    page.locator('#map').click(position={'x':1,'y':1})
    assert ev('w')==0
    ev('tab(1)')
    for i,u in [(145,125),(148,119)]:
        ev('i=>{ix=i;cmd=5;keys()}',i)
        page.locator('#step').click()
        assert ev('D.core.active[ix]')==u
    assert ev('''()=>D.keys.values.every((v,i)=>v.every((d,j)=>
         D.keys.masks[j].every((m,b)=>{
         const x=D.core.active[i],features=[1,...seq(10).map(n=>x>>n&1),D.cut.f[i],
         ...D.keys.sources.map(([r,s])=>Number(BigInt(v[r])>>BigInt(s)&1n))];
         return features.reduce((u,t,k)=>u^(t*Number(BigInt(m)>>BigInt(k)&1n)),0)==Number(BigInt(d)>>BigInt(b)&1n);
         })))''')
    ev('tab(2)')
    assert page.locator('#mix .bit').count()*6**8==D['lines']['data']['errors']
    page.locator('#mix button').nth(0).click()
    assert ev('cell')==0
    ev('tab(3)')
    assert ev('''()=>seq(8).every(i=>{order=i+1;moments();return document.querySelectorAll('.lit').length===8*Math.max(0,i-2)})''')
    assert not errors,errors
    b.close()
    print('PASS six widths, 98304 map cells, 49152 words, 118272 bit readouts, mixed-tile counts, 8 orders and navigation')
