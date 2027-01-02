"""Offline plates from the proof objects, with browser tests."""
import json,sys,shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path(__file__).resolve().parent))
from cutgen import *
from octa import Y,T3,rows
from recipe import plan,clusters
out=Path(sys.argv[1]).resolve()
fans=[]
for a,b in C(Y,2):
 if edge(a,b)in I:continue
 m=[v for v in Y if edge(v,a)in I and edge(v,b)in I]
 i=m[0];h,=[v for v in m[1:]if edge(i,v)not in I]
 j,k=sorted(set(m)-{i,h})
 (f,p,q),=[(r,p,q)for r,p,q in zip(rows[5+2*len(fans):],(a,b),(b,a))if r in parityrows()]
 fans.append([[p,q,i,j,h,k],list(bits(f>>1)),f&1])
assert len(fans)==15
cs=[]
for k in range(2):
 r,n=sides(k);L,Bs,*_=cut(k)
 witness=[None]*len(L);hist=[0]*len(L)
 for x in range(1<<n):
    bad=[j for j,(u,v)in enumerate(r)if not ((u&x).bit_count()%2 or (v&x).bit_count()%2)]
    hist[bad[0]]+=1
    if len(bad)==1:witness[bad[0]]=x
 assert None not in witness
 cs.append(dict(n=n,r=r,hist=hist,w=witness,L=L,b=Bs))
actors=[[i,p,x,[E[e]for e in m[0]]]for i,p,x,m in clusters()]
dims=[list(map(int,v.split()[-1]))for v in Path('atlas.log').read_text().splitlines()if v.startswith('rank')]
import ast
payload=dict(pen=ast.literal_eval(Path('reuse.log').read_text().splitlines()[2].split('6 ',1)[1]),fans=fans,cs=cs,dims=dims,actors=actors,waves=plan()[-1])
Path('Lab.html').write_text(Path('studio.html').read_text().replace('DATA23',json.dumps(payload,separators=(',',':'))).replace('SCRIPT23',Path('lab.js').read_text()))
tests=[
 "for(fid=0;fid<15;fid++)for(fault=0;fault<2;fault++){svg=controls='';if(fan()!==4*fault)throw Error('fan')}",
 "for(kind=0;kind<2;kind++)for(j=0;j<D.cs[kind].w.length;j++){test=j;val=D.cs[kind].w[j];svg=controls='';if(links()!==1)throw Error('link')}",
 "for(rank=0;rank<5;rank++)for(pick=0;pick<50;pick++){svg=controls='';if(bridges()!==D.dims[rank][pick])throw Error('kernel')}",
 "for(wave=0;wave<=13;wave++){svg=controls='';if(recovery()!==198+D.waves.flat().slice(0,wave).reduce((a,b)=>a+b,0))throw Error('wave')}"]
tests.append("for(mask=0;mask<32;mask++){svg=controls='';if(pentagon()%2!==1)throw Error('cycle')}")
with sync_playwright()as w:
 browser=w.chromium.launch(executable_path=shutil.which("chromium"),args=['--no-sandbox','--disable-webgl'])
 page=browser.new_page(viewport={'width':1320,'height':960})
 errors=[];page.on('pageerror',lambda e:errors.append(str(e)))
 page.set_content(Path('Lab.html').read_text())
 for j,name in enumerate(['Fans','Links','Bridges','Recovery','Pentagon']):
    page.locator("nav button").nth(j).click()
    plate=page.locator('svg')
    Path(name+'.svg').write_text(plate.evaluate('e=>e.outerHTML')+'\n')
    plate.screenshot(path=out/(name+'.png'))
    with page.expect_download() as e:page.locator('#export').click()
    assert e.value.path().read_text().strip()==Path(name+'.svg').read_text().strip()
    page.evaluate(tests[j])
    assert not errors,errors
 page.evaluate("fid=fault=kind=mode=test=pick=rank=0;wave=13;draw()")
 page.set_viewport_size({'width':390,'height':820})
 for j in range(5):
    page.locator("nav button").nth(j).click()
    assert page.evaluate('document.body.scrollWidth<=innerWidth')
 assert not errors,errors
 browser.close()
print('Five plates, 32 reflection choices, 30 fan states, 26 deletion witnesses, 250 kernels, 14 recovery states passed.')
