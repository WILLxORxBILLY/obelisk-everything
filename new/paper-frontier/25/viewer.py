import sys,shutil,ast,bisect
from pathlib import Path
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path(__file__).resolve().parent))
from base25 import *
out=Path(sys.argv[1]).resolve()
payload=[]
for q,path in enumerate(['basis.json','one.json']):
 r=json.load(open(path));es,_,fs=graph(q)
 ids=six if not q else [2,13,19,607,613,1393]
 edges=sorted({i for j in ids for i,s in fs[j]})
 V0={v for i in edges for v in es[i]}
 nodes=[[v,2*a-1,2*b-1,2*c-1]for a,b,c in product(range(2),repeat=3)if (v:=(3 if q else 106)^a^(7*b)^(19*c))in V0]
 assert len(nodes)==7
 faces=[]
 for j in ids:
    m=sum(1<<edges.index(i)for i,s in fs[j])
    k=sum(s for i,s in fs[j]if ax.kind[parity(es[i])]==(1,2))//2%2
    faces.append([j,m,k])
 assert [list(bits(m))for j,m,k in faces]==[[8,9,10,11],[3,4,6,11],[3,5,7,8]]+([[0,1,4,9],[0,2,5,10],[1,2,6,7]]if q else [[0,1,6,10],[0,2,7,9],[1,2,4,5]])
 order=[5685,37665,47825]if q else [17055,70355,80095]
 payload.append(dict(faces=faces,edges=[es[i]for i in edges],nodes=nodes,start=0 if q else 1541,initial=len(r['known'])+len(r['fixed']),seed=len(r['seed']),phases=''.join(str(bisect.bisect_right(order,j))for i,j in r['pivots']),ids=[i for i,j in r['pivots']],facesN=len(fs)))
cases=[]
for l in Path('split.log').read_text().splitlines():
 a=l.split()
 if a[0]=='core':cases.append([int(a[1]),[]])
 else:cases[-1][1].append(['retained','signed','local'].index(a[0]))
payload[0]['cases']=cases
payload[0]['hist']=ast.literal_eval(next(x for x in Path('axis.log').read_text().splitlines()if x.startswith('local '))[6:])
payload[0]["plans"]=sorted(json.load(open("../24/fold.json")),key=lambda r:r["ts"]!=[6,26,65,194])
Path('Lab.html').write_text(Path('studio.html').read_text().replace('DATA25',json.dumps(payload,separators=(',',':'))).replace('SCRIPT25',Path('lab.js').read_text()))
tests=["for(q=0;q<2;q++)for(twist=0;twist<2;twist++)for(mask=0;mask<4096;mask++)if(bits().reduce((a,b)=>a^b)!==twist)throw Error('sign');mask=0;q=0;twist=1", "for(q=0;q<2;q++)for(how=0;how<=100;how++){svg=controls='';let n=stream();if(n!==D[q].initial+D[q].seed+Math.round(how*D[q].phases.length/100))throw Error('pivot')}q=0;how=100", "for(caseNo=0;caseNo<3;caseNo++){svg=controls='';branch()}"]
tests.append("for(template=0;template<53;template++)for(at=0;at<=15;at++){svg=controls='';windowPlot();if(!svg.includes('2,513 edges covered'))throw Error('closure')}template=0;at=15")
with sync_playwright()as w:
 browser=w.chromium.launch(executable_path=shutil.which("chromium"),args=['--no-sandbox','--disable-webgl'])
 page=browser.new_page(viewport={'width':1320,'height':960})
 errors=[];page.on('pageerror',lambda e:errors.append(str(e)))
 page.set_content(Path('Lab.html').read_text())
 for j,name in enumerate(['Circuit','Schedule','Split','Window']):
    page.locator("nav button").nth(j).click()
    plate=page.locator('svg')
    Path(name+'.svg').write_text(plate.evaluate('e=>e.outerHTML')+'\n')
    plate.screenshot(path=out/(name+'.png'))
    with page.expect_download() as e:page.locator('#export').click()
    assert e.value.path().read_text().strip()==Path(name+'.svg').read_text().strip()
    page.evaluate(tests[j])
    assert not errors,errors
 page.evaluate("face=mode=caseNo=0;draw()")
 page.set_viewport_size({'width':390,'height':820})
 for j in range(4):
    page.locator("nav button").nth(j).click()
    assert page.evaluate('document.body.scrollWidth<=innerWidth')
 assert not errors,errors
 browser.close()
print('16384 sign states, 202 schedule positions, 3 core classes, 848 quartet views, exports and mobile layout passed.')
