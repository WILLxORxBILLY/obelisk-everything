"""Run offline. An optional directory argument saves the layout checks."""
from pathlib import Path
import sys,shutil
from playwright.sync_api import sync_playwright
out=Path(sys.argv[1]) if len(sys.argv)>1 else None
if out:out.mkdir(parents=True,exist_ok=True)
def b(r,x):
    return ((((r&5)<<1)|((r&10)>>1))&x).bit_count() % 2
def profile(x):
    if not x:return "0"
    y="p" if x&3==3 else ('a' if x&1 else ('b' if x&2 else ''))
    return "⊕".join(v for v in [y,'c' if x&4 else '', 'd' if x&8 else ''] if v)
def calc(x,w):
    bits=str(b(3,x))
    y=x
    for r in w:
        y=(r^y) if b(r,y) else 0
        bits+=str(b(3,y))
    return profile(x),profile(y),bits
def expected(xs,w):
    facts=[calc(x,w) for x in xs]
    return [[x,y,z,sum((b,c)==(y,z) for a,b,c in facts)>1] for x,y,z in facts]
groups={'four':([1,5,9,13],[4,8]),'three':([1,5,9],[7,8]),'two':([1,2],[1,1])}
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which("chromium"),args=["--no-sandbox"])
    errors=[]
    for width in (375,1150):
        page=browser.new_page(offline=True,viewport={'width':width,'height':950})
        page.on('pageerror',lambda e:errors.append(str(e)))
        page.set_default_timeout(2200)
        page.set_content(Path(__file__).with_name('index.html').read_text())
        def snap(tag):
            assert page.evaluate("document.documentElement.scrollWidth<=innerWidth"), tag
            if out:page.screenshot(full_page=True,path=str(out/f"{width}-{tag}.png"))
        def check(xs,w):
            got=page.locator('#rows tr').evaluate_all("trs=>trs.map(t=>[...Array.from(t.cells,c=>c.textContent),t.classList.contains('focus')])")
            assert got==expected(xs,w),(got,expected(xs,w))
        for tag,(xs,w) in groups.items():
            page.click('#'+tag)
            check(xs,[])
            tests=([1],[1,1]) if tag=='two' else ([4],[8])
            g=page.locator('#fresh tr').evaluate_all("trs=>trs.map(t=>Array.from(t.cells,c=>c.textContent))")
            assert g==[[profile(x)]+[calc(x,t)[-1][-1] for t in tests] for x in xs]
            assert len(set(tuple(row[1:]) for row in g))==len(xs)
            if tag=='four':snap('start')
            page.click('#example');check(xs,w)
            snap(tag)
            page.click('#undo');check(xs,w[:1])
            page.click('#reset');check(xs,[])
            for i in (1,2,3,4,8):
                page.click(f'button[data-n="{i}"]')
                check(xs,[i])
                page.click('#undo')
            for i in range(16):
                page.select_option('#actor',str(i));page.click('#run')
                check(xs,[i]);page.click('#reset')
        page.click('#four')
        word=[3]*20
        for i in word:page.click(f'button[data-n="{i}"]')
        check(groups['four'][0],word)
        assert page.evaluate("document.documentElement.scrollWidth<=innerWidth")
        page.close()
    assert not errors,errors
    print('PASS Chromium',browser.version,'offline, 375 and 1150 px. Checked fresh and continuous readings, collisions, all 16 actors in each experiment, all replays, undo, reset, 20-call layout.')
    browser.close()
