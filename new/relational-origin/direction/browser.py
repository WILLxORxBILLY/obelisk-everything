"""Offline interface tests. Compare browser arithmetic with independent Python tables."""
import shutil
from pathlib import Path
from itertools import product
from playwright.sync_api import sync_playwright
from depth import quotient, partial2, plane
from verify import trace, col

def fmt(f,t):
    s = ''
    for i,x in enumerate(f):
        if not x: continue
        s += (' − ' if x<0 else ' + ') if s else ('−' if x<0 else '')
        if i==0 or abs(x)!=1: s += str(abs(x))
        s += (['','t','t²','t³','t⁴'] if t else ['','i'])[i]
    return s or '0'

def sample():
    for n in range(7):
        for w in product([1,2,3],repeat=n):
            e = partial2(w)
            if not any(x==1 for x,y in e): continue
            opts = {}
            for name,op in [('cut',quotient),('gauss',plane)]:
                opts[name] = [fmt(f,name=='cut') for sign in (1,-1) for f in op(w,sign)]
            for name,p in [('unit',1),('int',3),('bit',1)]:
                h = trace(2,1,w,p)
                opts[name] = [str(i%2 if name=='bit' else i).replace('-','−')
                              for i in col(h)+tuple(h[-1][:-1])]
            yield ''.join(map(str,w)),opts

def run():
    with sync_playwright() as pw:
        b = pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
        errors = []
        cases = list(sample())
        for width in [1100,390,320]:
            q = b.new_page(viewport={'width':width,'height':820},offline=True)
            q.on('pageerror',lambda error: errors.append(str(error)))
            q.set_content(Path('arrow.html').read_text())
            assert 'Collision' in q.inner_text('#conclusion')
            fits='document.documentElement.scrollWidth<=innerWidth'
            assert q.evaluate(fits)
            if width!=320:
                q.screenshot(path=f'evidence/arrow-{width}.png',full_page=True)
            q.evaluate('''cases=>{for(let [w,opts] of cases)for(let l of Object.keys(opts)){
                if(calc(w,l).links.join('|')!==opts[l].join('|'))throw Error(w+l)
            }}''',cases)
            q.evaluate('''()=>{for(let i=0;i<3;i++)for(let p of [1,3]){
                type=i; $('weight').value=p;
                for(let j=-24;j<=24;j++){
                    setStep(j);
                    if(+$('moved').textContent!==[0,2,3][i])throw Error('support')
                    if((i===0||j===0)!==$('return').textContent.includes('match'))throw Error('return')
                    if(document.documentElement.scrollWidth>innerWidth)throw Error('overflow')
                }
            }}''')
            q.click('[data-case="2"]')
            for v in ['unit','int','gauss','bit','cut']:
                q.select_option('#law',v)
                assert ('Collision' in q.inner_text('#conclusion'))==(v in ['gauss','cut','bit'])
            q.click('#back')
            assert q.inner_text('#prefixN')=='5 / 6'
            q.click('#finish')
            q.click('#four')
            assert 'reciprocal' in q.inner_text('#endA')
            q.click('#triple')
            assert 'distinguishes' in q.inner_text('#conclusion')
            for bad in ['1','x','21!']:
                q.fill('#A',bad)
                assert q.is_visible('#err') and not q.is_visible('#result')
            q.click('#original')
            assert q.is_visible('#result')
            q.fill('#A','')
            q.fill('#B','')
            assert 'Same word' in q.inner_text('#conclusion')
            q.fill('#A','213'*10)
            q.select_option('#law','int')
            assert q.evaluate(fits)
            assert not errors,errors
            print(width,'px,',len(cases)*5,'matched tables, 294 crossing settings, controls and invalid inputs pass')
            q.close()
        b.close()
if __name__=='__main__':
    run()
