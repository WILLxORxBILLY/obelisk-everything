from pathlib import Path
from itertools import product
from math import comb
from playwright.sync_api import sync_playwright
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    for w in (375,1280):
        p=browser.new_page(viewport={'width':w,'height':900})
        errors=[]
        p.on('pageerror',lambda e:errors.append(str(e)))
        p.set_content(Path('roots.html').read_text())
        p.click('#twin')
        assert p.inner_text('#read').endswith('(1, 0, 0)')
        p.click('#reset')
        assert p.inner_text('#read').endswith('(0, 1, 1)')
        for x,y,z in product(range(5),repeat=3):
            v=p.evaluate('a=>[set(...a),$("cross").textContent,$("left").textContent,$("right").textContent]',[x,y,z])
            assert v==[[x,y,z],f'23 = {x}',f'12 = {(x+y)%5}',f'34 = {(x+z)%5}']
        for d in range(1,8):
            p.select_option('#n',str(d+3))
            for j in range(d):
                k,g,m,ranks=p.evaluate('j=>draw(j)',j)
                assert k==2+(j>0)+(j<d-1) and k+g==m==d
                assert ranks==[comb(d+1-i,i) for i in range((d+1)//2+1)]
                assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        for prime in (31,71,101):
            p.select_option("#prime",str(prime))
            for omit,r in [(0,231),(1,91)]:
                p.select_option("#omit",str(omit))
                assert p.evaluate("showOrbit()")==r
                if omit==0: assert p.evaluate("levels")==[1,6,21,44,61,53,29,11,4,1]
                assert p.evaluate("document.documentElement.scrollWidth<=innerWidth")
        from strata import census,trees,encode,series
        C,_,E=census(9)
        for i,(_,nodes,wgt) in enumerate(p.evaluate("examples")):
            p.select_option("#shape",str(i))
            j,h=series(nodes)
            assert C[j]==wgt and nodes==E[j]
            p.click("#clearEdge")
            for b in range(len(nodes)-1): p.locator("#edgeKeys button").nth(b).click()
            assert p.evaluate("edgeMask")==2**(len(nodes)-1)-1
            assert p.evaluate("document.documentElement.scrollWidth<=innerWidth")
        inputs=list(map(encode,trees(8)))
        outputs=p.evaluate("a=>a.map(countJets)",inputs)
        for a,(u,v) in zip(inputs,outputs):
            j,h=series(a)
            assert u==list(j)+[0]*(6-len(j)) and v==list(h)+[0,0]
        from law import cases,optimal,residual,F
        assert p.evaluate('laws')==[[str(t) for t in r] for _,r in cases()]
        p.click('#allFive')
        assert 'Unique' in p.inner_text('#lawStatus')
        p.click('#noFive')
        assert '32 records' in p.inner_text('#lawStatus')
        for n in range(32):
            p.evaluate('n=>setLaw(n)',n)
            assert p.evaluate("document.documentElement.scrollWidth<=innerWidth")
        vals=p.evaluate('Array.from({length:400},(_,i)=>{$("ratio").value=i+101;return showBound()})')
        for i,(a,b) in enumerate(vals,101):
            assert F(a,b)==max(map(abs,residual(*optimal(F(i,100)))))
        p.click('#falsePass')
        assert 'False pass' in p.inner_text('#runStatus')
        p.locator('#bitKeys button').first.click()
        assert 'Conflict at 1 of' in p.inner_text('#runStatus')
        p.click('#legalWord')
        assert '21 nine-point' in p.inner_text('#whyRun')
        controls=p.evaluate('Array.from({length:256},(_,i)=>renderPath(i))')
        for b,(e,j,passed,legal) in zip(product(range(2),repeat=8),controls):
            assert e==[x*y for x,y in zip(b,b[1:])]
            assert j==[x-y for x,y in zip(e,e[1:])]
            assert legal==(not any(e)) and passed==(legal or all(b))
        p.click('#seedCut')
        assert 'No pivot' in p.inner_text('#pivotRead')
        p.click('#oneCut')
        p.select_option('#dropSite','1')
        assert 'Use site 2' in p.inner_text('#pivotRead')
        p.select_option('#dropSite','2')
        assert 'Use site 1' in p.inner_text('#pivotRead')
        p.click('#manyCuts')
        assert p.evaluate("""()=>{
          const words=Array.from($('legalCode').options,k=>k.value);
          if(words.length!==21)return false;
          for(let k=1;k<64;k++)for(let w of words)for(let j=0;j<7;j++){
            const m=[0,...k.toString(2).padStart(6,'0').split('').map(Number),0];
            const a=pivotData(m,w,j);
            if(a.length!==2||a[0][0]>=a[1][0]||!a.some(r=>r[2]))return false;
            for(let [i,v,b] of a){
              const x=Number(w[i+1])-Number(w[i]);
              if(v!==(m[i]?2-x:2+x)||b!==(i!==j))return false;
            }
          }
          return true;
        }""")
        p.select_option('#fromSite','4')
        assert p.input_value('#toSite')=='4'
        p.select_option('#toSite','2')
        assert p.input_value('#fromSite')=='2'
        vals=p.evaluate("""()=>{
          const counts=[];
          for(let a=0;a<7;a++) for(let b=a;b<7;b++) for(let n=0;n<=30;n++){
            $('fromSite').value=a;$('toSite').value=b;$('jetDegree').value=n;
            counts.push(showBlock());
          }
          return counts;
        }""")
        assert vals==[comb(n+b-a,b-a) for a in range(7) for b in range(a,7) for n in range(31)]
        assert p.evaluate("document.documentElement.scrollWidth<=innerWidth")
        assert not errors,errors
        p.close()
    browser.close()
print('Root explorer passed at 375 and 1280 px, all 125 rotation triples, all 28 moving edges, six modular orbit tests, 261 stable shapes, 32 laws, 400 exact error bounds, 256 bracket masks, 9261 pivot tests and 868 omission counts.')
