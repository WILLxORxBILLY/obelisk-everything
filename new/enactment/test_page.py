"""Offline Chromium check of the four-port formation and action experiment."""
from pathlib import Path
import shutil
from playwright.sync_api import sync_playwright

page_source = Path(__file__).with_name("index.html").read_text(encoding="utf-8")
letters = "abcd"
dual = dict(zip(letters,"badc"))
pools = [set(a for k,a in enumerate(letters) if m & 2**k) for m in range(16)]
def bit(u,v):
    return sum(dual[s] in v for s in u) % 2
def fmt(u):
    return "+".join(sorted(u)) or "0"

def check(page,i,j):
    w,p=pools[i],pools[j]
    x,q,z=map(set,("a","ac","c"))
    l,r,g=bit(x,w),bit(q,w),bit(z,w)
    A=w^z if g else w
    u=w^x if l else w
    C=w ^ (x if l else set()) ^ (q if r else set())
    assert bit(q,u)==r and bit(w,A)==bit(w,C)==g
    expect=dict(inA=fmt(w),inC=fmt(w),outA=fmt(A),middle=fmt(u),outC=fmt(C),
                resultA="A = "+fmt(A),resultC="C = "+fmt(C),selfA=str(g),selfC=str(g),
                probeA=str(bit(p,A)),probeC=str(bit(p,C)))
    expected=("The outputs coincide." if A==C else
              "Different outputs, same probe bit." if bit(p,A)==bit(p,C) else
              "Probe "+fmt(p)+" separates the outputs.")
    expect['finding']=expected
    seen=page.evaluate("""keys=>Object.fromEntries(keys.map(k=>[k,document.getElementById(k).textContent]))""",list(expect))
    assert seen==expect,(i,j,expect,seen)
    assert ("probe "+fmt(p)+" reads "+str(bit(p,w))+" on "+fmt(w)+".") in page.inner_text("#note")
    assert page.locator("#grid [aria-pressed=true]").get_attribute("data-input")==str(i)
    assert page.locator("#grid [aria-pressed=true] i").text_content()==("Same" if A==C else "Differ")
    assert page.locator(".step span").all_text_contents()==["hit" if h else "miss" for h in (g,l,r)]
    assert page.locator("mark").count()==2*int(bit(p,A)!=bit(p,C))
    issues=page.evaluate("""()=>[document.documentElement,...document.querySelectorAll('article,.path,button,.line,.item,.formula,.control,.read,.result')].filter(el=>el.scrollWidth>el.clientWidth+1).map(el=>[el.outerHTML.slice(0,85),el.clientWidth,el.scrollWidth])""")
    assert not issues,(i,j,issues)

with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which("chromium"),args=["--no-sandbox"])
    for width in (360,1120):
        page=browser.new_page(offline=True,viewport={"width":width,"height":1000})
        errors=[]
        page.on("pageerror",lambda e:errors.append(str(e)))
        page.set_content(page_source)
        assert page.locator("#count").text_content()=="12 different outputs"
        assert page.locator("#grid button").count()==16
        check(page,8,2)
        for i in range(16):
            page.select_option("#w",str(i))
            for j in (1,2,4,8):
                page.select_option("#p",str(j))
                check(page,i,j)
        for i in range(16):
            page.locator(f'#grid [data-input="{i}"]').press("Enter")
            assert page.input_value("#w")==str(i)
            check(page,i,8)
        page.click("#reset")
        check(page,8,2)
        assert not errors,errors
        print(width,"PASS. All 16 inputs, four probes, both turn paths, all comparison bits, keyboard tiles, reset and layout.")
        page.close()
    browser.close()
