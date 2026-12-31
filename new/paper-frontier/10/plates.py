from pathlib import Path
from playwright.sync_api import sync_playwright
from xml.etree import ElementTree as ET
import json,shutil
assert __debug__
W,R=[json.loads(Path(name+".json").read_text()) for name in ("walk","risk")]
source=Path('studio.html').read_text().replace('DATA_HERE',json.dumps([W,R],separators=(',',':')))
Path('lab.html').write_text(source)
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    page=browser.new_page(viewport={'width':1100,'height':900})
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(source)
    def fits():
        assert not errors,errors
        assert page.evaluate("""() => Array.from(document.querySelectorAll('svg text')).every(x=>{
          const b=x.getBBox();return b.x>=0 && b.y>=0 && b.x+b.width<=960 && b.y+b.height<=x.ownerSVGElement.viewBox.baseVal.height
        })""")
        assert 'NaN' not in page.content()
    fits()
    for name in ['wires','detectors','memory']:
        svg=page.locator('#'+name).inner_html()
        ET.fromstring(svg)
        Path(name+'.svg').write_text(svg+'\n')
        with page.expect_download() as download:
            page.locator('[data-id='+name+']').click()
        assert download.value.path().read_text()==svg
    import sys
    sys.path.insert(0,str(Path(__file__).resolve().parent))
    from core import E,U,echo,hit
    for idx,f in enumerate([E,U]):
        page.select_option('#bank',index=idx)
        for i in range(8):
            page.select_option('#first',index=i)
            for j in range(8):
                page.select_option('#second',index=j)
                g=f.copy();g[i],g[j]=g[j],g[i]
                z=echo(f,16,32,g)
                ok=all(echo(f,x,x)==echo(f,x,x,g)for x in [16,32])
                assert not ok or z==echo(f,16,32)
                for switched in [False,True]:
                    page.locator('#switch').set_checked(switched)
                    text=page.locator('#wires').text_content()
                    assert 'Aggregate   '+str(z)+' ' in text and 'Bit   '+str(hit(64,z)) in text
                    assert ('ACCEPT'in text)==(switched or ok)
                    fits()
    for p in range(2):
        page.select_option('#par',index=p)
        for j,r in enumerate(R[p]):
            page.select_option('#starts',index=j)
            assert r['risk'] in page.locator('#exact').text_content()
            fits()
    count=0
    for i,(n,D) in enumerate(W.items()):
        page.select_option('#bins',index=i)
        for j,w in enumerate(D):
            page.select_option('#win',index=j)
            for k in range(int(n)//2):
                page.select_option('#cut',index=k)
                t=page.locator('#detectors').text_content()
                for A in w['curves']:
                    a,b,_,_=A[k]
                    assert (str(b)+' bits at tick '+str(a) if b else 'blind') in t
                fits(); count+=1
    page.set_viewport_size({'width':360,'height':780})
    assert page.evaluate('document.body.scrollWidth<=360')
    assert not errors,errors
    browser.close()
    print('256 routings, 10 risk frontiers,',count,'detector views, mobile and downloads')
