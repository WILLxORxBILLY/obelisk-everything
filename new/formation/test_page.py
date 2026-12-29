"""Offline checks for the formation experiments. Optionally pass a screenshot directory."""
from pathlib import Path
import sys
import shutil
from playwright.sync_api import sync_playwright

out = Path(sys.argv[1]) if len(sys.argv)>1 else None
if out:
    out.mkdir(parents=True, exist_ok=True)

with sync_playwright() as pw:
    browser = pw.chromium.launch(executable_path=shutil.which("chromium"), args=["--no-sandbox"])
    errors=[]
    for width in (375,1150):
        page=browser.new_page(offline=True,viewport={"width":width,"height":950})
        page.on("pageerror",lambda e:errors.append(str(e)))
        page.set_default_timeout(2500)
        page.set_content(Path(__file__).with_name("index.html").read_text())
        def read(key):
            return page.locator('#'+key).inner_text()
        def check_width():
            assert page.evaluate("document.documentElement.scrollWidth <= window.innerWidth")
        def click(key):
            page.locator('#'+key).click()
        def save(label):
            if out:
                page.screenshot(path=out/f"{label}-{width}.png",full_page=True)
        check_width()
        save('parent')
        assert read("history")=="(a,b)" and read('events')=='1'
        for trail in ('a','b','ab','ba','aaba','bbab'):
            for i,c in enumerate(trail):
                click("left" if c=='a' else "right")
                assert read('events')==str(i+2)
                assert read('distinct')==str(1+len(set(trail[:i+1])))
                assert read('meanings')=='3'
                assert read('history').endswith(f'(p,{c})')
            click('undo')
            assert read('events')==str(len(trail))
            if len(trail)>1:
                click('reset')
            assert read('history')=='(a,b)'
        click('right')
        click('growTab')
        check_width()
        assert read('treeCount')=='1'
        def nodes():
            return page.locator('.node').evaluate_all('ns=>ns.map(n=>[n.dataset.path,n.dataset.pair,n.dataset.profile,n.tagName])')
        def check_tree(done):
            meanings={'a':'a','b':'b'}
            acts={'':('a','b')}
            for path,name in done.items():
                a,b=acts[path]
                assert meanings[a]!=meanings[b]
                meanings[name]=({'a','b','p'}-{meanings[a],meanings[b]}).pop()
                acts[path+'0']=(name,a)
                acts[path+'1']=(name,b)
            assert read('treeCount')==str(len(done)) and read('ready')==str(len(done)+1)
            rendered=nodes()
            assert len(rendered)==len(acts) and len({n[1] for n in rendered})==len(acts)
            for path,pair,answer,tag in rendered:
                a,b=acts[path]
                assert pair==f'({a},{b})'
                assert {meanings[a],meanings[b],answer}=={'a','b','p'}
                assert (tag=='DIV')==(path in done)
            check_width()
        def add(path):
            page.locator('button[data-path="'+path+'"]').click()
            done[path]='t'+str(len(done))
            check_tree(done)
        done={'':'p'}
        check_tree(done)
        for path in ('0','1','01'):
            add(path)
        save('tree')
        for path in ('11','010','0100','00','10','111','001'):
            add(path)
        click('undoTree')
        done.pop('001')
        check_tree(done)
        click('oneTab')
        assert read('history').endswith('(p,b)')
        click('growTab')
        check_tree(done)
        click('resetTree')
        check_tree({'':'p'})
        click('oneTab')
        assert read('history').endswith('(p,b)')
        page.close()
    assert not errors, errors
    print('PASS Chromium',browser.version,'offline, widths 375 and 1150, both orders, repeats, 10 branch extensions, child meanings and counts, undo, independent reset')
    browser.close()
