from pathlib import Path
from playwright.sync_api import sync_playwright
from xml.etree import ElementTree as ET
import json,shutil,sys,lzma
sys.path.insert(0,str(Path(__file__).resolve().parent))
from tree import banks,tests,dot
assert __debug__
def data(r):
    B,T=banks(r),list(tests(r))
    cases=[]
    ids=[0,B.index(sorted([14,13,11,7]+[1<<i for i in range(4,r)])),len(B)//2,len(B)-1]
    for t in range(3):
        root=json.loads(lzma.decompress(Path(str(r),f'code{t}.xz').read_bytes()))if t else json.load(open(f'tree{r}.json'))['root']
        def trim(a,i,t):
            if isinstance(a,int):
                assert -1-a==i
                return i
            x,y,z=T[a[0]]
            h=sum(dot(x,v)*dot(y,v)*dot(z,v)for v in B[i])%2
            return [x,y,z,h,trim(a[h+1],i,t),trim(a[2-h],i,t-1)if t else None]
        cases.append([[i,B[i],trim(root,i,t)]for i in ids])
    return cases
joint,market,proofs=[json.load(open(n+'.json'))for n in ('joint','market','proofs')]
paths=[data(r)for r in (6,8)]
source=Path('studio.html').read_text().replace('DATA_HERE',json.dumps([joint,market["atlas"],proofs,paths],separators=(',',':')))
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
    for name in ['frontier','ages','paths']:
        svg=page.locator('#'+name).inner_html()
        ET.fromstring(svg)
        Path(name+'.svg').write_text(svg+'\n')
        with page.expect_download() as download:
            page.locator('[data-id='+name+']').click()
        assert download.value.path().read_text()==svg
    def setopt(name,i):
        page.select_option('#'+name,index=i)
    for i,V in enumerate(joint):
        setopt('cap',i)
        for j in range(4):
            setopt('retry',j)
            assert str(V['slots']+84*j) in page.locator('#frontier').text_content()
            fits()
    count=0
    # Fire real DOM changes. Compare every selected risk to the source array.
    for i,d in enumerate(market['atlas'].values()):
        setopt('age',i)
        for j,W in enumerate(d.values()):
            setopt('bits',j)
            for n in range(5):
                setopt('draw',n)
                note=page.locator('#quote').text_content()
                for p0 in (0,1):assert f'{W[p0][n][0]:.9f}' in note
                count+=1
            fits()
    for i in (0,1):
        setopt('rank',i)
        for j in range(3):
            setopt('lies',j)
            for k,(idx,_,_) in enumerate(paths[i][j]):
                setopt('frame',k)
                for h in range(4):
                    setopt('pattern',h)
                    assert f'Recovered frame {idx} ' in page.locator('#paths').text_content()
                    fits()
    page.set_viewport_size({'width':360,'height':780})
    assert page.evaluate('document.body.scrollWidth<=360')
    assert not errors,errors
    browser.close()
    print('16 budgets,',count,'age / cost views, 96 coded paths, mobile layout and SVG downloads')
