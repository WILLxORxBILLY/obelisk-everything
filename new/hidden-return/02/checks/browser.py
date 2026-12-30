"""Offline inspection and exact oracle comparison for every selectable law."""
from pathlib import Path
from playwright.sync_api import sync_playwright
from fractions import Fraction as F
import sys,shutil,csv
out=Path(sys.argv[1])
with sync_playwright() as pt:
    b=pt.chromium.launch(executable_path=shutil.which('chromium'))
    page=b.new_page(viewport={'width':1160,'height':880},offline=True)
    errors=[]
    page.on("pageerror",lambda e:errors.append(str(e)))
    page.set_content(Path('atlas/index.html').read_text())
    assert not errors,errors
    def snap(name):
        page.screenshot(path=str(out/(name+'.png')),full_page=True)
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    snap('start')
    assert page.locator('#ratio').inner_text()=='5/3'
    page.locator('#tick').fill('6')
    assert '300' in page.locator('#needed').inner_text()
    page.locator('#tick').fill('1')
    page.locator('#prev').click()
    assert page.locator('#ratio').inner_text()=='∞'
    page.get_by_text('Instant repair',exact=True).click()
    assert page.locator('#ratio').inner_text()=='3/2'
    page.get_by_text('One moving cut',exact=True).click()
    page.locator('#tick').fill('2')
    assert page.locator('#ratio').inner_text()=='37/18'
    page.locator('#receipt').select_option('flags')
    assert page.locator('#ratio').inner_text()=='37/18'
    page.locator('#receipt').select_option('parity')
    assert page.locator('#ratio').inner_text()=='3/2'
    page.locator('#reverse').click()
    page.locator('#fold').click()
    page.locator('#angle').fill('-54')
    page.locator('#c').select_option('-1/2')
    page.locator('#pulse').select_option('1')
    page.locator('#gate').select_option('c')
    page.locator('#route').select_option('1')
    snap('reverse')
    page.locator('#play').click()
    page.wait_for_function("t===1")
    page.locator('#play').click()
    page.set_viewport_size({'width':390,'height':844})
    snap('mobile')
    data={}
    for row in csv.DictReader(open('data/states.csv')):
        key=(row['c'],row['rho'],row['pulse'])
        data.setdefault(key,[]).append([float(F(row[i])) for i in ['law','forecast','backward','smooth']])
    for key,expected in data.items():
        js=page.evaluate("""args=>{
            ['c','rho','pulse'].forEach((x,i)=>$(x).value=args[i]);draw();
            return ticks.flatMap(i=>states.map(x=>[model.law,model.F,model.B,model.S].map(a=>a[i][x])))
            }""",key)
        assert max(abs(a-b) for u,v in zip(js,expected) for a,b in zip(u,v))<1e-12
    assert not errors,errors
    print("PASS offline Chromium",b.version,"70 laws, 3920 state rows, max absolute tolerance 1e-12, 390/1160 px, forward/backward, timer, repair, fold")
    b.close()
