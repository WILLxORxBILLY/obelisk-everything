import sys,shutil,io
from pathlib import Path
from contextlib import redirect_stdout
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path(__file__).resolve().parent))
from columns import cols,rows
from station import *
out=Path(sys.argv[1]).resolve()
with redirect_stdout(io.StringIO()):z,A,W,i,j=station()
A=A+[None]
second=json.load(open('../19/loops.json'))[1]
depths=[s['depth']for s in (z,second)]
payload=dict(rows=rows,cols=list(cols.values()),walks=W,i=i,j=j,
 link=[[int(b in g.get(a,set())) for b in A]for a in A],
 deg=[len(g.get(a,set()))for a in A],
 waves=[[l.count(k)for k in range(max(l)+1)]for l in depths])
Path("Lab.html").write_text(Path("studio.html").read_text().replace("DATA22",json.dumps(payload,separators=(',',':'))).replace("SCRIPT22",Path("lab.js").read_text()))
tests=[
 "for(fid=0;fid<39;fid++)for(fault=0;fault<3;fault++){svg=controls='';let [s,n]=incidence();if(n!==(fault?4:0)||s!==1-fault*D.rows[fid][0])throw Error('incidence')}",
 "for(sel=0;sel<6;sel++){svg=controls='';if(ranks()!==[true,false,true,false,true,false][sel])throw Error('rank')}",
 "for(tid=0;tid<62;tid++){svg=controls='';if(station()!==698)throw Error('inputs')}",
 "for(side=0;side<2;side++){let v=0;for(wave=0;wave<D.waves[side].length;wave++){svg=controls='';v=waves()}if(v!==[2513,1960][side])throw Error('edges')}"]
with sync_playwright()as w:
 browser=w.chromium.launch(executable_path=shutil.which("chromium"),args=['--no-sandbox','--disable-webgl'])
 page=browser.new_page(viewport={'width':1320,'height':960})
 errors=[];page.on('pageerror',lambda e:errors.append(str(e)))
 page.set_content(Path('Lab.html').read_text())
 for j,name in enumerate(['Boundary','Jordan','Station','Waves']):
    page.locator("nav button").nth(j).click()
    plate=page.locator('svg')
    Path(name+'.svg').write_text(plate.evaluate('e=>e.outerHTML')+'\n')
    plate.screenshot(path=out/(name+'.png'))
    with page.expect_download() as e:page.locator('#export').click()
    assert e.value.path().read_text().strip()==Path(name+'.svg').read_text().strip()
    page.evaluate(tests[j])
    assert not errors,errors
 page.evaluate("fid=fault=tid=side=mode=0;sel=1;wave=25;draw()")
 page.set_viewport_size({'width':390,'height':820})
 for j in range(4):
    page.locator("nav button").nth(j).click()
    assert page.evaluate('document.body.scrollWidth<=innerWidth')
 assert not errors,errors
 browser.close()
print('Four plates, 117 boundary states, six partitions, 62 reads and both schedules passed.')
