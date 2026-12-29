"""Headless local interaction checks. Optionally pass a screenshot directory."""
from pathlib import Path
import shutil
import sys
from playwright.sync_api import sync_playwright

with sync_playwright() as pw:
    browser = pw.chromium.launch(executable_path=shutil.which('chromium'), args=['--no-sandbox'])
    page = browser.new_page(offline=True)
    errors = []
    page.on('pageerror', lambda error: errors.append(str(error)))
    page.set_default_timeout(2500)
    for width in (375, 1150):
        page.set_viewport_size(dict(width=width,height=1000))
        page.goto('about:blank')
        page.set_content(Path(__file__).resolve().with_name('index.html').read_text())
        click = lambda key: page.locator('#'+key).evaluate('b=>b.click()')
        read = lambda key: page.locator('#'+key).inner_text()
        assert read('events') == 'Empty trace'
        for word in ('bb','bap'):
            assert read('here') == 'Profile a'
            for a in word:
                assert page.locator('#moves button').count()==2
                click('turn'+a)
            assert read('here')=='Profile a' and read('turnCount')==str(len(word))+' turns'
            assert read('events')=='Empty trace'
            if word=='bb':
                click('back')
                assert read('here')=='Profile p'
                click('start')
        assert read('answer').startswith('No')
        click('make')
        assert read('answer').startswith('Yes')
        click('swap')
        assert read('answer').startswith('No') and 'profile p' in read('why')
        if len(sys.argv)>1:
            page.screenshot(path=Path(sys.argv[1])/f'compare-{width}.png',full_page=True)
        click('make')
        click('make')
        assert read('stock')=='4 items · 3 profiles' and read('count')=='3 events'
        click('undo')
        assert read('answer').startswith('Yes') and read('count')=='2 events'
        for u in ('a','b','t1','t2'):
            for v in ('a','b','t1','t2'):
                page.select_option('#u',value=u)
                page.select_option('#v',value=v)
                assert page.is_enabled('#make') == (u!=v and not (u.startswith('t') and v.startswith('t')))
                assert read('answer').startswith('Yes') == ((u,v) in [('a','b'),('b','a')])
        page.select_option('#u',value='a')
        page.select_option('#v',value='t1')
        click('make')
        assert '[a,t1]' in read('items') and read('answer').startswith('Yes')
        assert page.evaluate('document.documentElement.scrollWidth <= window.innerWidth')
        click('reset')
        assert read('here')=='Profile a' and read('turnCount')=='3 turns'
        assert read('events')=='Empty trace'
    assert not errors,errors
    print('PASS', browser.version, 'offline at widths 375 and 1150, two returns, 16 ordered pairs, repetition, nested term, swap, undo and independent resets')
    browser.close()
