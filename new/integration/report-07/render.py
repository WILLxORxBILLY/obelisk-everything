"""Offline interaction checks and static plates, run from report-07."""
from playwright.sync_api import sync_playwright
from pathlib import Path
import json,shutil
from fractions import Fraction
def run():
    with sync_playwright() as p:
        browser=p.chromium.launch(executable_path=shutil.which("chromium"),headless=True,args=['--no-sandbox'])
        page=browser.new_page(viewport={'width':1280,'height':1024},device_scale_factor=1.5)
        problems=[]
        page.on('pageerror',lambda err:problems.append(str(err)))
        page.on('request',lambda request:problems.append(request.url) if not request.url.startswith(('file:','blob:')) else None)
        page.set_content(Path("index.html").read_text())
        page.wait_for_function("document.querySelectorAll('svg').length==68",timeout=4500)
        for k,name in enumerate(["joins7","guards7","scale7","decide7","phase6","mechanism6","pairs6","banks",'blocks5','selectors5','orbit','overwrite','price4','split','each','partial','lift','clocks','experiment','proof','parallel']):
            page.locator('#'+name).screenshot(path=f'figures/{k+1:02}-{name}.png')
        assert page.evaluate("""()=>{
            const d=D.seven.contact
            for(const q of d.designs){
              ;['A','B','D'].forEach((c,i)=>$('edge'+c+'7').checked=q.active[i])
              $('bank7').selectedIndex=q.bank
              $('log7').oninput()
              const a=$('path7').textContent
              if(!a.includes(q.d?'Depth '+q.d+'   ·':'Cycle reaches'))return false
              const w=a.split('   ')[1].split(' → bank')[0].split(' → ').map(x=>'ABCD'.indexOf(x))
              if(w.at(-1)!==q.bank||(q.d?w.length!==q.d:new Set(w).size===w.length))return false
              if(w.slice(1).some((v,i)=>!q.edges.some(([x,y])=>x===w[i]&&y===v)))return false
            }
            for(const [a,x,y,u,v] of d.contacts)for(const m of ['hide','witness','bit']){
              $('x7').value=x;$('y7').value=y;$('call7').value=a;$('mode7').value=m;$('mode7').oninput()
              if(!$('portmsg7').textContent.includes('output '+u+v)||!$('fibmsg7').textContent.startsWith(m==='hide'?'2 ':'1 '))return false
            }
            for(const [t,p,j,h] of d.sizes){
              $('horizon7').value=t;$('horizon7').oninput()
              if(!$('tape7').textContent.startsWith(p+' parity states   ·   '+j+' joint states\\n'+h+' '))return false
            }
            for(const id of ['pairIndex7','angle7','ratio7','split7','beta7','frac7']){
              const f=$(id)
              for(let i=+f.min;i<=+f.max;i++){
                f.value=i;f.oninput()
                if(id==='pairIndex7'&&!$('gramMsg7').textContent.includes('z = '+D.seven.precision.gram[i-3][3]+' '))return false
                if(id==='split7'&&$('floor7').textContent.includes('Excluded')!==(i<=48))return false
                if(id==='frac7'){
                  const z=D.seven.rate, msg=$('rateMsg7').textContent
                  if(msg.includes('Exact plateau')!==(i>=44))return false
                  if(i&&!z.rows[i].slice(1,3).every(v=>msg.includes((v/z.scale).toFixed(10))))return false
                }
                if(id==='beta7'&&!$('law7').textContent.includes(Math.max(.5,i/100).toFixed(2)))return false
                if(['joins7','guards7','scale7','decide7'].some(x=>/NaN|Infinity/.test($(x).innerHTML)))return false
              }
            }
            return true
        }""")
        print("32 guard certificates, 24 inverse fibres, 9 tapes and all signal, angle, ratio, split, power and rate slider values")
        assert page.evaluate("""()=>{
            const hit=document.querySelectorAll('#strict6 rect')
            if(hit.length!==4 || hit[1].getBBox().width < 2*hit[3].getBBox().width || hit[3].getBBox().height<=0)return false
            for(const r of D.six.phase.rows){
              const key=r.t+','+Math.log2(r.L)
              document.querySelector('[data-cell="'+key+'"] rect').dispatchEvent(new MouseEvent('click',{bubbles:true}))
              if(+$('time6').value!==r.t||2**$('prec6').value!==r.L)return false
              if(![r.cl,r.cu,r.ql,r.qu].every(v=>$('numbers6').textContent.includes(v.toLocaleString('en-US'))))return false
            }
            return true
        }"""
        )
        for k in range(1,17):
            page.fill('#count6',str(k))
            assert ('Exact terminal' in page.inner_text('#probeMsg6'))==(k>=3)
        for k in range(2,8):
            page.fill('#level6',str(k))
            assert str(16*2**(k-2)-6)+' vertices' in page.inner_text('#nestMsg6')
        for key in ['edge','diagonal']:
            page.select_option('#pair6',key)
            for j in range(2):
                page.locator('#swap6').set_checked(bool(j))
                a=json.loads(Path('../report-06/certificates/pairs.json').read_text())['cases'][key+('Flip' if j else '')]
                assert f"{a['ppm']:,} per million" in page.inner_text('#priceMsg6')
        assert not page.evaluate("""()=>[...document.querySelectorAll('main>section:nth-child(-n+7) svg *')].some(x=>x.outerHTML.includes('NaN'))""")
        for k in [4,8,16,32]:
            for n in [16,32,64]:
                page.select_option("#shellK6",str(k))
                page.select_option("#shellN6",str(n))
                assert "128" in page.inner_text("#shell6")
        for j in range(5):
            page.select_option("#law6",index=j)
            assert "sublinear" in page.inner_text("#lead6")
        print("216 precision cells, 16 coherent collections, 6 powers, 4 origin tests, strict separation bars")
        budget=json.loads(Path('../report-05/certificates/stretched.json').read_text())['rows']
        for k,rows in budget.items():
            page.select_option('#eps5',k)
            for i,row in enumerate(rows):
                page.fill('#size5',str(i))
                assert f"{row['T']:,}" in page.inner_text('#scaleRead5')
        for side in ['L','R']:
            page.select_option('#side5',side)
            for j in range(1,9):
                page.fill('#hit5',str(j))
                assert ('implies '+side in page.inner_text('#hitMsg5'))==(j in (4,7))
        print('70 tolerance budgets, 16 pre-gate sample cases')
        graph=json.loads(Path('../report-05/data/graphs.json').read_text())
        moves=graph['banks']['2']['graph']
        words={'u':[]}
        for t in range(10):
            for v,w in list(words.items()):
                for a,q in moves[v].items():
                    if q not in words:words[q]=w+[a]
        assert set(words)==set(moves)
        for v,w in words.items():
            for a,q in moves[v].items():
                state,menu,after=page.evaluate("""([w,a])=>{
                    let key=s=>[...$('commands5').children].find(b=>b.textContent===s);
                    $('restart5').click();w.forEach(b=>key(b).click());
                    let y=$('location5').textContent,valid=[...$('commands5').children].filter(b=>!b.disabled).map(b=>b.textContent);key(a).click();return [y,valid,$('location5').textContent]}""",[w,a])
                assert 'State '+v+' ' in state and sorted(menu)==sorted(moves[v]) and 'State '+q+' ' in after
        for mode,data in [('bank',graph['banks']['2']['stages']),('nine',graph['nineStages'])]:
            page.select_option('#case5',mode)
            for i,d in enumerate(data):
                page.fill('#round5',str(i))
                assert str(d['size'])+' profiles' in page.inner_text('#obligation5')
        for k,o in graph['banks'].items():
            page.select_option('#bankN5',k)
            for t in [1,6,24,40]:
                page.fill('#bankT5',str(t))
                assert str(o['base']) in page.inner_text('#width5')
                assert f"{sum(a[2] for a in o['widths'][:t+1]):,}" in page.inner_text('#width5')
        cases=json.loads(Path('../report-05/data/blocks.json').read_text())
        for i,w in enumerate(cases):
            page.select_option('#prefix5',w)
            page.select_option('#block5',str(1+i%4))
            assert 'exact' in page.inner_text('#fix5')
            assert f"{float(Fraction(cases[w]['vectors'][0][1])):.5f}" in page.inner_text('#fix5')
        for i in [0,1,60,99,100]:
            page.fill('#radius5',str(i))
            assert ('Pure rays' in page.inner_text('#jump5'))==(i==100)
        for v in range(16):
            txt=page.evaluate("""n=>{for(let k=0;k<4;k++){let b=$('pair5'+k);if((b.getAttribute('aria-pressed')==='true')!==!!(n&(1<<k)))b.click()}return $('exclusion5').textContent}""",v)
            assert ('Excluded' in txt)==(v.bit_count()>=2)
        for d in [0,75,100,150]:
            page.fill('#dist5',str(d))
            assert 'NaN' not in page.inner_text('#priceText5')
        print('10 menus, 38 legal edges, 7 fold stages, 20 widths, 62 correction inputs, 5 radii, 16 selector subsets, 4 disturbances')
        for z in ['detail','full']:
            page.select_option('#zoom4',z)
            assert '0.005516' in page.inner_text('#gap4')
            if z=='detail':page.locator('#lens4').screenshot(path='figures/23-disk.png')
        print("2 qubit scales, separated reset costs")
        for m in ['mixed','pure']:
            page.select_option('#support',m)
            for i,z in enumerate(json.loads(Path('../report-04/data/clocks.json').read_text())['planes']):
                page.fill('#plane',str(i))
                d=z['d'] if m=='mixed' else z['T']+1
                assert f"{d} quantum dimensions" in page.inner_text('#minima')
                for t in (0,z['T']):
                    page.fill('#step4',str(t))
                    assert ('probability'+('1' if t==0 else z['alpha'])) in page.text_content('#wheel')
        for t in (1,17,323,7428):
            page.fill('#prime4',str(t))
            assert page.locator('.prime.hit').count()==sum(t%q==0 for q in [17,19,23,29,31])
        for t in (0,6,24):
            page.fill('#keep4',str(t))
            assert f'1/{2**(t+1)+1}' in page.inner_text('#law4')
        reset=json.loads(Path('../report-04/data/reset.json').read_text())
        for mode in ('sharp','noisy','none'):
            page.select_option('#policy4',mode)
            for e in (0,8,64):
                page.fill('#e4',str(e))
                v=min(64,e+dict(sharp=0,noisy=16,none=64)[mode])
                assert abs(float(page.inner_text('#rateTag').split()[0])-reset['rates'][v][0]/reset['scale'])<1e-9
        for x in [0,43,127]:
            for k in range(7):
                for i in range(8):
                    j=i^reset['H'][((x>>k)|(x<<(7-k)))&127]
                    ans=page.evaluate("""([x,i,k])=>{for(let [id,v] of [['word4',x],['shift4',k],['seed4',i]]) {$(id).value=v; $(id).oninput()} return $('seedTag').textContent}""",[x,i,k])
                    assert '→ '+str(j)+' ' in ans
        for t in (0,80,100):
            page.fill('#mix4',str(t))
            assert ('= 0.000000000 bits' in page.inner_text('#mixCost'))==(t==100)
        for k in range(4):
            page.select_option('#ac4',str(k))
            assert ('tags + and −' in page.inner_text('#tagNote'))==(k in [0,3])
        assert not problems,problems
        print('14 exact dimensions, 28 stop tests, 4 prime stops, 3 filters, 9 rates, 168 seed updates, 3 mixtures, 4 parity columns')
        for n in [0,3500,7789,7790,12000]:
            page.fill('#least',str(n))
            assert ('excludes' in page.inner_text('#eachText'))==(n<=7789)
        print("5 row thresholds checked")
        for key,plan in json.loads(Path('../report-03/data/growth.json').read_text())['plans'].items():
            page.select_option('#planG',key)
            for t in [0,6,32]:
                page.fill('#depthG',str(t))
                assert str(plan['values'][t])+' states' in page.inner_text('#countG')
        print('21 sharp dimension checks')
        controls=json.loads(Path("../report-03/data/controls.json").read_text())
        cases=json.loads(Path("../report-03/certificates/profiles.json").read_text())
        for label,d in cases['cases'].items():
            page.select_option('#scenario',label)
            expect='Minimum size / '+str(d['minimum']) if d['minimum'] else 'No bounded lift'
            assert expect in ' '.join(page.inner_text('#minimum').split())
        for item in cases['filter']:
            page.fill('#filterN',str(item['n']))
            assert item['posterior'] in page.inner_text('#posterior')
        for val in controls['masks']:
            page.evaluate("""v=>{for(let i=0;i<6;i++){let b=$('flip'+i);if((b.getAttribute('aria-pressed')==='true')!==!!(v&(32>>i))) b.click()}}""",val['mask'])
            assert ' '.join(page.inner_text('#maskText').split())==f"Rank {val['rank']} / Classical and quantum minimum {val['rows']}"
        for rule in range(16):
            page.select_option('#rule',format(rule,'04b'))
            assert 'Contrast' in page.inner_text('#ruleBox')
        for n in range(10):
            page.fill('#design',str(n))
            assert page.inner_text('#designNum')==str(n+1)+' / 10'
            assert 'NaN' not in page.inner_text('#costBox')
        for key in ['near','far']:page.click('#'+key)
        for policy in controls['telescope']:
            page.select_option('#tape',policy)
            assert f"{sum(map(int,policy[1:]))/4:.2f}" in page.inner_text('#tapeBox')
        print("7 graphs, 17 posteriors, 64 flip menus, 16 rules, 10 designs, both scales, 3 tapes")
        data=json.loads(Path('../report-02/certificates/exact.json').read_text())
        for x,ans in [('-1','6.00'),('0','4.00'),('1','2.00')]:
            page.fill('#table',x)
            assert 'K = '+ans in page.inner_text('#readings')
        for x in (0,74,75,100):
            page.fill('#tolerance',str(x))
            assert ('forced' in page.inner_text('#traces'))==(x<75)
        for n in [1,13,512]:
            page.fill('#timeT',str(n))
            _,l,u,q,w=data['growth'][n-1]
            assert f'{l} … {u} states' in page.inner_text('#sizes')
            assert f'{q} … {w} dimensions' in page.inner_text('#sizes')
        for cell in range(8):
            page.select_option('#cell',format(cell,'03b'))
            for word,vals in data['wordSignals'].items():
                page.evaluate("""word=>{ $('clear').click(); for(let x of word) $(x==='0'?'hold':'pulse').click() }""",word)
                val=float(page.inner_text('#signal').split('=')[-1])
                assert abs(val-float((1-Fraction(vals[cell]))/2))<1e-7
        print("120 terminal pulse tests, 3 tables, 4 trace budgets, 3 horizons")
        for i in (0,1):
            for j in (0,1):
                for a in (0,1):
                    for c in (0,1):
                        for pos,v in enumerate([i,j,a,c]):
                            page.locator('#controls div').nth(pos).locator('button').nth(v).click()
                        assert page.evaluate('[current.origin,j,current.a,current.c]')==[i,j,1-2*a,1-2*c]
                        assert page.evaluate('document.getElementById("dest").textContent')=='J = '+str(j)
                        assert page.evaluate('current.code.length')==48
        page.locator('#wide').click()
        page.locator('#theta').fill('90')
        assert '0.6000' in page.locator('#prob').inner_text()
        for k in range(4):
            page.select_option('#spectrum',str(k))
            assert int(page.locator('#idx').get_attribute('max'))==[32,16,32,48][k]
        for k in range(2,10):
            page.locator("#deg").fill(str(k))
            assert page.locator("#degOut").inner_text()==f"{k} / 9"
        for key in ['6','12','24','36','exp','0']:
            page.select_option('#delta',key)
            assert page.locator('#limit svg').is_visible()
        page=browser.new_page(viewport={"width":1280,"height":1000})
        page.set_content(Path("index.html").read_text())
        for w in [390,768,1024,1280]:
            page.set_viewport_size({'width':w,'height':1000})
            page.wait_for_timeout(130)
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
            if w==390: page.screenshot(path='figures/22-mobile.png',full_page=True)
        assert not problems,problems
        print('16 transitions, 4 spectra, 6 error schedules, 4 widths, no external requests or page errors')
        browser.close()
if __name__=='__main__':run()
