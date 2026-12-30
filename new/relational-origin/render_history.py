"""Check both history experiments against independent counts and render offline."""
from itertools import product
from pathlib import Path
import shutil,json
from playwright.sync_api import sync_playwright
from spelling import vactor

def triples():
    alphabet=range(1,16)
    actual={}
    for w in product(alphabet,repeat=3):
        t=bytes(range(16))
        for a in w:
            t=t.translate(vactor(a,4))
        actual[','.join(map(str,w))]=','.join(map(str,t[1:]))
    return actual

def paths(n):
    # Count all paths directly by the rank increments, including the initial point.
    d=2**(n-1)
    counts=[0,(2**n-1)*d]+[0]*(n-1)
    for k in range(1,25):
        yield f'{counts[n]:,} of {sum(counts):,} paths determine their starting target.'
        new=[0]*(n+1)
        for rank in range(1,n+1):
            stay=2**(rank-1)
            new[rank]+=stay*counts[rank]
            if rank<n:new[rank+1]+=(d-stay)*counts[rank]
        counts=new

with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which('chromium'))
    print('Chromium',browser.version)
    for width in (1220,390):
        p=browser.new_page(viewport={'width':width,'height':870},offline=True)
        errors=[]
        p.on('pageerror',lambda e:errors.append(str(e)))
        p.set_content(Path('histories.html').read_text())
        def click(id):p.locator('#'+id).click()
        def val(id):return p.locator('#'+id).inner_text()
        def check():
            assert not errors,errors
            assert p.evaluate('document.documentElement.scrollWidth')==width
        def capture(id):
            check()
            p.mouse.move(2,2)
            p.screenshot(path=f'evidence/{id}-{width}.png',full_page=True)
        if width==1220:
            assert p.evaluate('Object.fromEntries(T)')==triples()
            print('3375 triples on all 15 nonzero inputs agree with byte table')
        assert p.locator('#other').input_value()=='3,2,7'
        assert '10 and finish at 12' in val('detail')
        capture('history')
        click('x14')
        assert '14 and finish at 8' in val('detail')
        click('x10')
        click('loop')
        assert p.evaluate('trace(getWord(),start)[3]===start')
        click('repeat')
        assert val('matches')=='1 / 3,375' and p.locator('#other').is_hidden()
        click('fail')
        assert val('matches')=='0 effective' and p.locator('#diagram').is_hidden()
        assert p.locator('#diagramMsg').is_visible()
        click('swap')
        assert p.locator('#diagram').is_visible()
        p.locator('#other').select_option(index=0)
        p.locator('#b').select_option('1')
        assert p.evaluate('getWord()')==[1,1,5]
        check()
        click('second')
        assert val('mean')=='5.476 calls'
        capture('open')
        for n in range(2,13,2):
            p.locator('#rank').select_option(str(n))
            totals=p.evaluate('''()=>Array.from({length:24},(_,i)=>{
              el('length').value=i+1;el('length').dispatchEvent(new Event('input'));
              return el('exacts').textContent})''')
            assert totals==list(paths(n))
            check()
        click('third')
        capture('record')
        summary=json.loads(Path('evidence/spellings-4.json').read_text())
        assert p.evaluate("JSON.stringify(counts,(k,v)=>typeof v==='bigint'?v.toString():v)")==json.dumps(summary,separators=(',',':'))
        for a in [8,4,2,1]:
            click('s'+str(a))
            for k in [4,32]:
                p.evaluate("n=>{el('horizon').value=n;el('horizon').dispatchEvent(new Event('input'))}",k)
                row=summary[k-1][str(5-a.bit_length())]
                assert val('few')==f'{int(row[1]):,}' and val('many')==f'{int(row[2]):,}'
                check()
        click('first')
        check()
        print(width,'controls, three tabs, 144 exact path counts and 32 exact word tables pass')
        p.close()
    browser.close()
