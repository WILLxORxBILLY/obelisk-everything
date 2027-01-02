from build import charts,home
from pathlib import Path
import argparse,os,shutil
p=argparse.ArgumentParser();p.add_argument('--browser',action='store_true');p.add_argument('--shots',type=Path)
a=p.parse_args()
files=charts()
for name,s in files.items():assert (home/name).read_text()==s
print('Atlas and two plates regenerated identically')
if a.browser:
    from playwright.sync_api import sync_playwright
    with sync_playwright() as ps:
        b=ps.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
        page=b.new_page()
        errors=[]
        page.on('request',lambda r:errors.append(r.url))
        page.on('pageerror',lambda r:errors.append(str(r)))
        page.set_content(files['index.html'])
        assert not errors,errors
        def txt(i):return page.inner_text('#'+i)
        for w in (320,390,768,1280):
            page.set_viewport_size({'width':w,'height':900})
            for tag in 'EU':
                page.select_option('#bank',tag);page.click('#sample')
                assert '9560' in txt('status'),txt('status')
                assert 'C3' in txt('context')
                page.click('#undo');assert '16569' in txt('status')
                page.click('#again');page.click('#bad');assert 'takes 48' in txt('note')
                page.click('#clear');page.click('#bits button')
                page.select_option('#req','7');assert 'No context' in txt('context')
                page.fill('#tick','4096');page.press('#tick','Enter');page.locator('#tick').blur()
                assert '58,183' in txt('scale')
                assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
            page.click('#sample')
            if a.shots and w in (390,1280):page.screenshot(path=a.shots/f'page{w}.png',full_page=True)
        for f in ('memory.svg','return.svg'):
            page.set_viewport_size({'width':1240,'height':900})
            page.set_content('<style>body{margin:0}</style>'+files[f])
            assert page.evaluate('Array.from(document.querySelectorAll("text")).every(t=>{let r=t.getBoundingClientRect();return r.left>=0&&r.right<=1240&&r.top>=0&&r.bottom<=900})')
            if a.shots:page.screenshot(path=a.shots/(f+'.png'))
        assert not errors,errors
        b.close()
        print('Offline browser passed banks, faults, undo, reserved context, recurrence and plate bounds at four page widths')
