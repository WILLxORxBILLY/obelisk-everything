"""Offline page checks. Optional argument saves desktop and mobile screenshots."""
from pathlib import Path
import sys,shutil
from playwright.sync_api import sync_playwright
out=Path(sys.argv[1]) if len(sys.argv)>1 else None
if out:out.mkdir(parents=True,exist_ok=True)
V=range(16)
def b(x,y):
    return ((((x&5)<<1)|((x&10)>>1))&y).bit_count() % 2
def lab(x):
    return "⊕".join(c for i,c in enumerate("abcd") if x&(1<<i)) or '0'
def t(a,x):
    return x^a if b(a,x) else x
def path(x,key):
    if key=='rotate':return [x,t(1,x),t(2,t(1,x))]
    if key=='commute':return [x,t(1,x),t(4,t(1,x))]
    return [x,dict(identity=x,single=t(1,x),produce=(1^x)*b(1,x),translate=1^x)[key]]
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    errors=[]
    for width in (375,1150):
        page=browser.new_page(offline=True,viewport={'width':width,'height':950})
        page.on('pageerror',lambda e:errors.append(str(e)))
        page.set_default_timeout(3000)
        page.set_content(Path(__file__).with_name('index.html').read_text())
        for key in ('rotate','single','identity','commute','translate','produce'):
            page.click('#'+key)
            a=[path(i,key)[-1] for i in V]
            m=[i for i in V if a[i]!=i]
            bad=sum(b(i,j)!=b(a[i],a[j]) for i in V for j in V)
            exp=[len(set(a)),len(m),len(set(i^a[i] for i in m)),sum(b(i,a[i])==0 for i in m),bad]
            got=page.locator('.count').all_text_contents()
            assert list(map(int,got))==exp,(key,exp,got)
            assert page.is_visible('#find')==(bad>0)
            if out:page.screenshot(full_page=True,path=str(out/f"{width}-{key}.png"))
            if bad:
                page.click('#find')
                assert page.locator('#right').get_attribute('class')=='warn'
            assert ("No single" in page.inner_text('#actor'))== (not any(all(t(r,i)==a[i] for i in V) for r in V))
            page.click('button[data-x="0"]')
            page.select_option('#y','3')
            data=page.evaluate("""() => {
              const get=(s)=>document.querySelector(s).textContent;
              const res=[];
              for(const tile of document.querySelectorAll('.tile')){
                tile.click();
                const one=[];
                for (let j=0;j<16;j++){
                  const probe=document.getElementById('y');
                  probe.value=j;probe.dispatchEvent(new Event('change'));
                  if(document.documentElement.scrollWidth>innerWidth) throw new Error('horizontal overflow');
                  for (const el of document.querySelectorAll('#compare div,.tile'))
                    if(el.scrollWidth>el.clientWidth+1)throw new Error('element overflow '+el.textContent);
                  one.push([get('#before'),get('#after')]);
                }
                res.push([get('#route'),tile.className,tile.getAttribute('aria-pressed'),one]);
              }
              return res;
            }""")
            assert len(data)==16
            for i,(route,tclass,pressed,pairs) in enumerate(data):
                assert route==' → '.join(map(lab,path(i,key)))
                assert pressed=='true'
                assert tclass=='tile '+('fixed' if i==a[i] else 'positive' if b(i,a[i]) else 'silent')
                def pair(h,k):return f'B({lab(h)},{lab(k)}) = {b(h,k)}'
                assert pairs==[[pair(i,j),pair(a[i],a[j])] for j in V]
        page.close()
    assert not errors,errors
    print('PASS Chromium',browser.version,'offline at 375 and 1150 px. All six updates, each target, all 256 ordered pairs per update, totals, single actors, mismatch search, overflow and input paths checked.')
    browser.close()
