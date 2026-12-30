"""Optional browser regression. Requires playwright and local chromium."""
from itertools import product
from pathlib import Path
from shutil import which
from playwright.sync_api import sync_playwright

ROOT = Path(__file__).resolve().parent
WORDS = [
    ["00000", "11100", "10010", "10101"],
    ["00000"] * 4,
    ["00000", "10100", "11110", "11011"],
    ["00000"] * 4,
    ["00000", "01000", "01100", "01110"],
]

def check(page):
    errors = []
    page.on("pageerror", lambda e: errors.append(str(e)))
    page.on("request", lambda req: errors.append(req.url))
    page.set_content((ROOT/"index.html").read_text(encoding="utf-8"))
    page.set_default_timeout(6000)
    text = page.locator
    def run(js):
        return page.evaluate(js)
    for size in (1280, 821, 390, 320):
        page.set_viewport_size({"width":size, "height":910})
        assert run("document.documentElement.scrollWidth <= innerWidth")
    page.set_viewport_size({"width":1280, "height":900})
    for p, a, zero in product((0,1), (0,1,-1), (False,True)):
        for group, v in [('parity',p), ('filter',a)]:
            text(f'#{group} [data-v="{v}"]').click()
        text('#zero').set_checked(zero)
        for i in range(7):
            text(f'#steps [data-v="{i}"]').click()
            live = [j for j in range(4) if (i<1 or j%2==p) and (i<4 or a<0 or (j in [1,2])==a)]
            expected = [WORDS[[0,0,1,2,2,3,4][i]][j] for j in live]
            assert text('.word').all_text_contents() == expected, (p,a,zero,i,expected)
            assert text('#result code').first.text_content() == str((len(live),len(live)-(zero and 2 in live)))
            bits = {w[2] for w in expected}
            verdict = text('.verdict').text_content()
            assert (verdict=='Both values possible' if len(bits)>1 else verdict.endswith('forced to '+next(iter(bits))))
        assert ('undefined' in text('#result').text_content()) == (zero and p==0 and a==1)
    for x,y in product((False,True), repeat=2):
        text('#a').set_checked(x)
        text('#b').set_checked(y)
        assert text('.cell').count()==2**(x+y)
    for d in range(-2,3):
        text('#delta').fill(str(d))
        assert text('#gate strong').last.text_content()==str((1,2-d))
    for n in [4,16,64,256,1024,4096]:
        text('#size').select_option(str(n))
        assert text('#huge').text_content()==str(n**64)
    for idx, counts in enumerate([(8,10),(3,4),(6,7),(1,1),(2,4),(2,4)]):
        text('#track').select_option(index=idx)
        for joint, count in enumerate(counts):
            text('#joint').set_checked(bool(joint))
            assert text('#equiv').text_content().split()[0]==str(count)
            assert text('#books tbody tr').count()==12
    assert not errors, errors

if __name__ == '__main__':
    with sync_playwright() as pw:
        browser=pw.chromium.launch(executable_path=which('chromium'))
        check(browser.new_page())
        browser.close()
    print("PASS · 84 trace states, 4 probe menus, 5 perturbations, 6 benchmark sizes, 4 viewport widths, 12 observable record partitions")
