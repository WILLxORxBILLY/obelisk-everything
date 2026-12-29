"""Offline check of every positive partner and every subset of the extra probes."""
from pathlib import Path
from itertools import product
import shutil
from playwright.sync_api import sync_playwright

base=Path(__file__).resolve().parent
dual=dict(zip('abcd','badc'))
def name(x):return '+'.join(sorted(x))
def where(x):return 'outside' if set(x)&set('cd') else 'inside'
def kind(xs):
    s={where(x) for x in xs}
    return s.pop() if len(s)==1 else 'both'
partners=[set(a+b) for a in 'ba' for b in ('','c','d','cd')]
p=set('ab')
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    for width in (360,1120):
        page=browser.new_page(offline=True,viewport=dict(width=width,height=1000))
        errors=[]
        page.on('pageerror',lambda e:errors.append(str(e)))
        page.set_content((base/'index.html').read_text())
        buttons=page.locator('[data-x]')
        assert buttons.all_text_contents()==[name(x) for x in partners]
        for c,d in product([False,True],repeat=2):
            page.set_checked('#c',c)
            page.set_checked('#d',d)
            marks='ab'+c*'c'+d*'d'
            groups={}
            for y in partners:
                key=''.join(str(int(dual[a] in y)) for a in marks)
                groups.setdefault(key,[]).append(y)
            assert len(groups)==2**(1+c+d)
            mixed=sum(kind(v)=='both' for v in groups.values())
            assert mixed==(0 if c and d else 2)
            assert page.inner_text('#score')==f'{mixed} of {len(groups)} readings ambiguous'.upper()
            for i,x in enumerate(partners):
                buttons.nth(i).click()
                assert page.locator('[aria-pressed="true"]').inner_text()==name(x)
                assert page.inner_text('#event')==f'Hit · produce(p, {name(x)}) = {name(p^x)} · partner {where(x)}'
                expected=[str(int(dual[a] in y)) if a in marks else '—' for y in [p,x,p^x] for a in 'abcd']
                assert page.locator('#readings td:not(:first-child)').all_text_contents()==expected
                key=''.join(str(int(dual[a] in x)) for a in marks)
                assert page.locator('.match .bits').inner_text()==key
                assert page.locator('.match code').inner_text()==', '.join(map(name,groups[key]))
                assert page.locator('.match .kind').inner_text()==kind(groups[key])
                assert page.inner_text('#verdict')=={'inside':'Inside forced','outside':'Outside forced','both':'Both possible'}[kind(groups[key])]
                assert page.evaluate('document.documentElement.scrollWidth<=innerWidth && [...document.querySelectorAll("td,th,button,.group")].every(x=>x.scrollWidth<=x.clientWidth)')
        page.click('#reset')
        assert page.inner_text('#verdict')=='Both possible'
        assert page.locator('[aria-pressed="true"]').inner_text()=='b+c'
        assert not page.is_checked('#c') and not page.is_checked('#d')
        assert not errors,errors
        print(width,'PASS. All eight hits and four probe sets, comparisons, group membership, verdicts, reset and layout.')
        page.close()
    browser.close()
