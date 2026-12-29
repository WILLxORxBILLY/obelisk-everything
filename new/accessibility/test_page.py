"""Offline checks against fixed comparison data independent of the page."""
from collections import deque
from pathlib import Path
import shutil,sys
from playwright.sync_api import sync_playwright
base=Path(__file__).resolve().parent

def name(x):
    return '+'.join(c for k,c in enumerate('abcd') if x>>k&1) or '0'

def turn(x,u):
    h=(x & 5)<<1 | (x & 10)>>1
    return x^u if (u&h).bit_count()%2 else x

def cases(menu):
    # Shortest forward routes to every ordered pair, then every outgoing edge.
    paths={(4,8):[]}
    todo=deque(paths)
    while todo:
        x,y=todo.popleft()
        for m in menu:
            nxt=(turn(x,m),turn(y,m))
            w=paths[x,y]+[m]
            if nxt not in paths:
                paths[nxt]=w
                todo.append(nxt)
            yield w,nxt

def classes(menu):
    labels=[(i>>1)&1 for i in range(16)]
    while True:
        keys=[(labels[x],*(labels[turn(x,m)] for m in menu)) for x in range(16)]
        new=[keys.index(k) for k in keys]
        if len(set(new))==len(set(labels)):
            return len(set(new))
        labels=new

with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    for width in (360,1120):
        page=browser.new_page(offline=True,viewport=dict(width=width,height=1000))
        errors=[]
        page.on('pageerror',lambda e:errors.append(str(e)))
        page.set_content((base/'index.html').read_text())
        if len(sys.argv)>1:
            page.screenshot(path=str(Path(sys.argv[1])/f'accessibility-{width}.png'),full_page=True)
        entries=0
        for offer in (False,True):
            if offer:page.click('#offer')
            menu=[1,2,4,8,3,12]+([10] if offer else [])
            count=classes(menu)
            assert count==(16 if offer else 4)
            assert page.inner_text('#classes')==f'{count} classes / 16 profiles'
            assert page.is_disabled('#q')!=offer
            checks=list(cases(menu));entries+=len(checks)
            got=page.evaluate("""words=>{
                const id=s=>document.getElementById(s);
                return words.map(w=>{
                    restart();
                    // Apply the same word to both targets. Draw its endpoint.
                    for(const m of w){left=A.turn(m,left);right=A.turn(m,right);}
                    render();
                    return ['left','right','readL','readR','route'].map(s=>id(s).textContent);
                });
            }""",[w for w,_ in checks])
            for (word,(a,b)),row in zip(checks,got):
                assert row[:4]==[name(a),name(b),'a reads '+str(a>>1&1),'a reads '+str(b>>1&1)],(word,row)
                if (a^b)&2:assert row[4].startswith('The current readings differ')
                elif offer:
                    route=row[4].split(' is ')[1].rstrip('.').split(' → ')
                    choices={name(m):m for m in menu};choices['q']=10
                    for t in route:a,b=turn(a,choices[t]),turn(b,choices[t])
                    assert (a^b)&2
                else:assert row[4].startswith('No sequence')
            page.click('#reset')
            if offer:
                page.click('#q')
                assert page.inner_text('#left')=='b+c+d' and page.inner_text('#right')=='d'
                assert page.inner_text('#readL')=='a reads 1' and page.inner_text('#readR')=='a reads 0'
                page.click('#q')
                assert page.inner_text('#left')=='c'
            else:
                page.click('#use4')
                assert page.inner_text('#right')=='c+d'
        assert page.locator('tbody td').all_text_contents()==['d→c→g','x+d','x+c+d','x+c+d+g','c→d→g','x+c','x+c+d','x+c+d+g']
        for i,path in enumerate(('dcg','cdg')):
            page.click(f'[data-tree="{i}"]')
            for j,c in enumerate(path):
                assert page.inner_text('#step')=='Apply '+c
                assert page.inner_text('#children .hit')==c+' reads 1'
                if j<2:assert page.locator('#children code:not(.hit)').inner_text().endswith('reads 0')
                page.click('#step')
                assert page.inner_text('#profile')=='x+'+'+'.join(sorted(path[:j+1]))+' · r = '+str(int(j==2))
                assert page.inner_text('#path')==' → '.join(path[:j+1])
                assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
            assert page.is_disabled('#step')
            page.click('#restart')
            assert page.inner_text('#profile')=='x · r = 0'
        assert not errors,errors
        print(width,'PASS.',entries,'ordered-pair transitions. 4 vs 16 classes. Both tree expansions, reset and viewport fit.')
        page.close()
    browser.close()
