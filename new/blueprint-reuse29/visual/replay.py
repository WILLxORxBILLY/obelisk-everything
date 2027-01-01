"""Regenerate all plates in memory, test the interaction model and optionally inspect Chromium."""
from pathlib import Path
import argparse,os,shutil,subprocess as sp
from render import root,generate

def browse(dest=None,pdf=None):
    from playwright.sync_api import sync_playwright
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=os.environ.get('CHROMIUM') or shutil.which('chromium'),args=['--no-sandbox'])
        q=b.new_page(offline=True,viewport={'width':1160,'height':850})
        q.set_default_timeout(6000)
        bad=[]
        q.on('request',lambda r:bad.append(r.url))
        q.on('pageerror',lambda r:bad.append(str(r)))
        q.set_content((root/'index.html').read_text())
        assert not bad,bad
        txt=lambda k:q.locator('#'+k).inner_text()
        choose=lambda k,j:q.select_option('#'+k,str(j))
        click=lambda k:q.click('#'+k)
        assert (txt('fixed'),txt('fresh'))==('000000','000001')
        if dest:
            dest.mkdir(parents=True,exist_ok=True)
            q.screenshot(path=dest/'screen.png')
        for width in [320,375,500,730,768,920,1100,1360]:
            q.set_viewport_size({'width':width,'height':860})
            assert q.evaluate('document.documentElement.scrollWidth===innerWidth'),width
        click('undo');click('undo')
        assert txt('fixed')==txt('fresh')
        choose('trit0',1);click('move');click('back');click('undo');click('undo')
        assert txt('fixed')==txt('fresh')
        choose('preset',26)
        assert txt('fresh')=='FFFFFF'
        click('start')
        for _ in range(3):click('next')
        assert txt('fresh')=='FFFFFF'
        choose('preset',27)
        assert txt('fresh')=='000000'
        for j in [0,7,8,16,23]:
            choose('preset',j)
            assert txt('fresh')==format(1<<j,'06X')
        click('clear')
        assert txt('fresh')==txt('fixed')=='000000'
        for v,n in [('all',27),('a',9),('full',1)]:
            choose('obs',v)
            assert txt('reused').startswith(str(n)+' ') and txt('drawn').startswith(str(27*n)+' ')
        choose('pent',2);click('tryPent')
        assert '0   0   1' in q.locator('#separation').text_content()
        for j in range(4):click('family'+str(j))
        assert '1 / 24' in txt('ranks')
        q.evaluate("document.getElementById('policy').value=28; document.getElementById('policy').dispatchEvent(new Event('input'))")
        assert '24 / 24' in txt('fixedRank')
        choose('u',1);choose('v',1)
        assert 'No legal extension' in txt('retained')
        choose('u',0);assert 'k = 2' in txt('retained')
        for w in (320,760,1160):
            q.set_viewport_size({'width':w,'height':840})
            assert q.evaluate('document.documentElement.scrollWidth===innerWidth'),w
        print('Offline walkthrough verified from 320 to 1360 px')
        q.set_viewport_size({'width':1120,'height':790})
        style='<style>@page{size:1120px 790px;margin:0}body{margin:0}svg{display:block;width:1120px;height:790px;break-after:page}svg:last-child{break-after:auto}</style>'
        q.set_content(style+''.join((root/f).read_text() for f in ('wiring.svg','compiler.svg')))
        assert q.evaluate("""[...document.querySelectorAll('svg')].every(s=>[...s.querySelectorAll('text')].every(t=>{let r=t.getBBox();return r.x>=0&&r.y>=0&&r.x+r.width<=1120&&r.y+r.height<=790}))""")
        if dest:
            for j,f in enumerate(['wiring','compiler']):
                q.locator('svg').nth(j).screenshot(path=dest/(f+'.png'))
        if pdf:q.pdf(path=pdf,prefer_css_page_size=True,print_background=True)
        assert not bad,bad
        b.close()
    print('Both print plates fit the viewbox with no external requests')

def main():
    if not __debug__:raise RuntimeError('Use assertions')
    p=argparse.ArgumentParser()
    p.add_argument('--browser',action='store_true')
    p.add_argument('--shots',type=Path)
    p.add_argument('--pdf',type=Path)
    a=p.parse_args()
    for name,s in generate().items():
        assert (root/name).read_bytes()==s.encode(),name
    print('Byte match for offline HTML and both SVG plates',flush=True)
    sp.run(['node','verify.js'],cwd=root,check=True)
    if a.browser or a.shots or a.pdf:browse(a.shots,a.pdf)
if __name__=='__main__':main()
