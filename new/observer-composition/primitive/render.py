from pathlib import Path
from itertools import combinations
from playwright.sync_api import sync_playwright
import json
def verdict(r,ix,k):
    return all(r[i][k]==r[j][k] or any(r[i][l]!=r[j][l] for l in ix)
        for i,j in combinations(range(len(r)),2))
samples=json.loads(Path('evidence/completions.json').read_text())['samples']
orig=samples['Triangle and tail']
with sync_playwright() as engine:
    b=engine.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    p=b.new_page(viewport={'width':1260,'height':900},reduced_motion='reduce')
    errors=[]
    p.on('pageerror',lambda e: errors.append(str(e)))
    p.route('**/*',lambda route:route.abort())
    p.set_content(Path('index.html').read_text())
    checked=0
    for w in (1260,900,731,730,390,320):
        p.set_viewport_size({'width':w,'height':900})
        for i in range(4):
            p.locator('#anchors button').nth(i).click()
            out=p.locator('#split').inner_text().split('/')
            for val,t in enumerate(out):
                assert t.split('→')[1].split()==[c for j,c in enumerate('xyza') if orig['rows'][i]>>j&1==val]
        p.locator('#anchors button').nth(0).click()
        for mode in range(4):
            p.locator('#model button').nth(mode).click()
            if w in (1260,390) and mode in (0,1,2,3):
                p.mouse.move(0,0)
                p.screenshot(path=f'evidence/inspector-{w}-{mode}.png',full_page=True)
            for ix in range(p.locator('#answers button').count()):
                p.locator('#answers button').nth(ix).click()
                z=ix+2
                T=orig['rows'] if mode==0 else orig['completion']
                if mode==2:
                    items=[{1},{2},{3},{1,2},{4}]
                    T=[sum(1<<j for j,v in enumerate(items) if u.isdisjoint(v)) for u in items]
                data=[[v>>i&1 for i in (0,1,z)] for v in T]
                if mode==3:data.extend([[0,0,1],[0,0,0]])
                disp=p.locator('tbody tr').evaluate_all("r=>r.map(t=>[...t.children].slice(1).map(c=>+c.textContent))")
                assert disp==[r+[int(r[0]!=r[1])] for r in data]
                args=[((0,1),2),((0,),2),((1,),2),((0,2),1),((1,2),0)]
                obs=p.locator('#tests b').all_text_contents()
                ok=[verdict(data,u,k) for u,k in args]
                assert obs==['Yes' if s else 'No' for s in ok]
                marks=p.locator('#tbl tr').evaluate_all("r=>r.flatMap((t,i)=>t.classList.contains('mark')?[i]:[])")
                if all([ok[0],ok[3],ok[4]]):assert not marks
                else:
                    i,j=marks
                    I,k=args[next(j for j in (0,3,4) if not ok[j])]
                    assert all(data[i][l]==data[j][l] for l in I) and data[i][k]!=data[j][k]
                assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
                checked+=1
    assert not errors,errors
    print(b.version,checked,'candidate screens, 24 anchor checks, 300 determinations, all marked collisions correct. 6 widths offline.')
    b.close()
