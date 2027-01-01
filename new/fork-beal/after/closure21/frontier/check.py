"""Exercise the inline source with a CSS file supplied only for preview."""
from playwright.sync_api import sync_playwright
from pathlib import Path
import sys,csv
data=list(csv.DictReader(open('four/sweep.csv')))
assert len(data)==606
with sync_playwright()as pw:
    b=pw.chromium.launch(executable_path='/usr/bin/chromium')
    p=b.new_page(viewport=dict(width=728,height=860))
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    css=Path(sys.argv[2]).read_text()if len(sys.argv)>2 else 'body{font:14px sans-serif}.viz-row{display:flex;flex-wrap:wrap}'
    p.set_content('<style>'+css+'</style>'+Path(sys.argv[1]).read_text())
    assert p.locator('#obl-h').inner_text()=='0.4999'
    if len(sys.argv)>3:p.screenshot(path=sys.argv[3],full_page=True)
    results=p.evaluate("""rows=>rows.map(([k,u])=>{
        const s=document.querySelector('#obl-w'),r=document.querySelector('#obl-r')
        s.value=u;r.value=k;r.dispatchEvent(new Event('change'))
        const t=document.querySelector('.chosen')
        return [t.querySelectorAll('.lost').length,parseFloat(t.querySelector('i').style.width),t.lastChild.textContent,
        document.querySelector('#obl-pass').textContent,document.querySelector('#obl-credit').textContent,
        [...document.querySelectorAll('#obl-rows tr')].map(v=>[...v.cells].map(z=>z.textContent)).sort()]
    })""",[(r['record'],r['u_pct'])for r in data])
    for v,q in zip(results,data):
        a,bits,h,rec,positive,raw=v
        assert a==int(q['hidden_pairs']) and abs(bits/100-float(q['conditional_bits_rounded_9dp']))<6e-7
        assert abs(float(h)-float(q['conditional_bits_rounded_9dp']))<=.000050001
        assert (rec=='Yes')==bool(int(q['recover_all'])) and positive.endswith('passes')==bool(int(q['recover_positive']))
        for name,w,r,t,f in raw:
            assert w==q['w'+name] and int(t)==(name=='11')
            assert (f=='Both')==(len({z[3]for z in raw if z[2]==r})==2)
    for width in (320,736):
        p.set_viewport_size(dict(width=width,height=820))
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert not errors
    print('PASS 606 settings, 2424 input rows, hidden pairs, numeric marks, rounding, support and recovery')
    b.close()
