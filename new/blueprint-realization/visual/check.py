"""Offline regression for the generated atlas. Requires Playwright and Chromium."""
import csv
import json
import xml.etree.ElementTree as ET
from fractions import Fraction
from itertools import product
from pathlib import Path
from shutil import which
from playwright.sync_api import sync_playwright

HERE = Path(__file__).resolve().parent
DATA = HERE.parent / 'evidence'


def check(page):
    failures = []
    page.on("pageerror", lambda err: failures.append(str(err)))
    page.on("request", lambda req: failures.append(req.url))
    page.set_default_timeout(6000)
    html = (HERE / 'index.html').read_text(encoding='utf-8')
    assert '@@' not in html
    for plate in HERE.glob('*.svg'):
        image = plate.read_text(encoding='utf-8').strip()
        assert image in html and ET.fromstring(image).tag.endswith('svg')
    page.set_content(html)
    run = page.evaluate
    loc = page.locator
    run('document.querySelectorAll("details").forEach(p=>p.open=true)')
    for width in [1280, 940, 820, 700, 390, 320]:
        page.set_viewport_size({'width':width, 'height':920})
        assert run('document.documentElement.scrollWidth <= innerWidth'), width
        assert run("""[...document.querySelectorAll('svg text')].every(e=>{
          const b=e.getBBox(), v=e.ownerSVGElement.viewBox.baseVal;
          return b.x>=0 && b.x+b.width<=v.width && b.y>=0 && b.y+b.height<=v.height
        })"""), width
    page.set_viewport_size({'width':1280, 'height':900})
    loc('#raw [data-state="6"]').click()
    assert loc('#classes [aria-pressed=true]').text_content() == '110'
    loc('#classes [data-state="4"]').click()
    assert loc('#raw [aria-pressed=true]').get_attribute('data-state') == '4'
    assert loc('#means').text_content() == 'M = 1/2   ·   Z = 1/4'
    for c,rho,stage in product([-1,0,1],[0,.75,1],range(3)):
        raw, margins, post, opposite = run("""([c,r,s])=>{
          for(const [k,v] of [['c',c],['rho',r],['stage',s]]){
            document.querySelector('#laws [data-control="'+k+'"] [data-value="'+v+'"]').click();
          }
          return ['raw','margins'].map(id=>[...document.querySelectorAll('#'+id+' td')].map(e=>e.textContent)).concat(
            ['post','opp'].map(id=>document.getElementById(id).textContent));
        }""",[c,rho,stage])
        # Invert the rotor, then use the parity formula on each possible start.
        def mass(u,v,k):
            parity = (v+k if stage else u+v+k) % 2
            return Fraction((1+c*(-1)**parity*(rho if stage==2 else 1))/8)
        assert list(map(Fraction,raw)) == [mass(*args) for args in product(range(2),repeat=3)]
        expected = [sum(mass(*args) for args in product(range(2),repeat=3)
                        if args[which_bit]==value and args[2]==k)
                    for which_bit,value,k in product(range(2),repeat=3)]
        assert list(map(Fraction,margins)) == expected
        assert Fraction(post)==(1+c*rho)/4 and Fraction(opposite)==(1-c*rho)/4
    for c,admit in product([-1,0,1],[False,True]):
        loc(f'#laws [data-control="c"] [data-value="{c}"]').click()
        loc('#admit').set_checked(admit)
        cells=[Fraction(x) for x in loc('#ledger td').all_text_contents()]
        assert cells==[z for w in [1-c,1+c] for z in (int(admit or w!=0),Fraction(w,8),int(admit or w!=0))]
        expected='both values remain possible' if admit or c==0 else 'V = '+str(int(c==1))
        assert expected in loc('#forced').text_content()
    with (DATA/'pulse.csv').open() as f:
        profiles={(r['menu'],r['rho']):r for r in csv.DictReader(f)}
    with (HERE.parent/'fixtures/classes.csv').open() as f:
        for row in csv.DictReader(f):
            if row['rho'] not in ['0','1','3/4']:
                continue
            menu={'K':'sign','VK':'product'}.get(row['menu'],row['menu'])
            rho=float(Fraction(row['rho']))
            groups, headline = run("""([menu,rho])=>{
              document.querySelector('#quotient [data-value="'+rho+'"]').click();
              const select=document.querySelector('#menu');
              select.value=menu;select.dispatchEvent(new Event('change'));
              return [[...document.querySelectorAll('.cluster')].map(g=>
                [...g.querySelectorAll('button')].map(b=>b.dataset.state).join('')),
                document.querySelector('#class-count').textContent];
            }""",[menu,rho])
            assert sorted(groups)==sorted(row['blocks'].split()),(row,groups)
            current=profiles[row['menu'],row['rho']]
            for i,k in enumerate('mass count parity support force exact live'.split()):
                n=int(current[k])
                assert loc('#profiles tr').nth(i).locator('td').all_text_contents()==[str(n),str((n-1).bit_length())]
            assert loc('#livecodes div').all_text_contents()==[chr(65+j)+' · '+ ' , '.join(f'{int(x):03b}' for x in g) for j,g in enumerate(current['live_partition'].split())]
            assert headline.split()[0]==row['classes'] and headline.split()[-1]==row['rank']
    # Drive all input words through DOM buttons. Read only the displayed results.
    cases=run("""()=>{
      const data=[];
      const read=id=>document.getElementById(id).textContent;
      for(let n=0;n<64;n++){
        for(const panel of ['move','signed']){
          document.querySelectorAll('#'+panel+' [data-bit]').forEach((b,i)=>{
            if(+(b.getAttribute('aria-pressed')==='true')!==((n>>(5-i))&1))b.click();
          });
        }
        const keep=document.getElementById('save');
        if(!keep.checked)keep.click();
        const back=read('back');keep.click();
        data.push({steps:['seen','star','rot','movebit','next'].map(read),back,lost:read('back'),
          graph:Object.fromEntries([...document.querySelectorAll('#graph [data-key]')].map(t=>[t.dataset.key,t.textContent])),
          signed:['splits','both','flipped','return'].map(read)});
      }
      return data;
    }""")
    native=json.loads((DATA/'signed.json').read_text())['payload']['result']['values']
    for i,case in enumerate(cases):
        u,v,k,pulse,m,b=map(int,f'{i:06b}')
        start=f'{u}{v}{k}'
        star=k^(pulse*u)
        next_k=b if m else star
        d=star^next_k
        rot=f'{v}{u^v}'
        assert case['steps']==[str(v*k),str(star),rot,str(d),rot+str(next_k)]
        assert case['graph']==dict(A=start[:2],k=str(k),pulse=str(pulse),m=str(m),b=str(b),
                                  star=str(star),d=str(d),read=str(v*k),rot=rot,next=str(next_k))
        assert case['back']=='Recovered '+start
        assert case['lost']==(f'Either {u}{v}0 or {u}{v}1' if m else 'Recovered '+start)
        y=native['answer'][i]
        assert case['signed']==[f"{native['ab'][i]}, {native['cd'][i]}",str(native['bothSplit'][i]),
                                str(native['flipped'][i]),f"y = {y}   ·   Y = {'−1' if y else '+1'}"]
    with (DATA/'chain.csv').open() as f:
        widths={}
        for row in csv.DictReader(f):
            key=(row['origins'],row['receipt_alphabet'])
            widths.setdefault(key,[]).append(int(row['live_classes']))
    for (n,r),expected in widths.items():
        actual,caption=run("""([n,r])=>{
          document.querySelector('#origins').value=n;
          const input=document.querySelector('#receipts');
          input.value=r;input.dispatchEvent(new Event('change'));
          return [[...document.querySelectorAll('#schedule b')].map(e=>+e.textContent),
            document.querySelector('#receipt-cost').textContent];
        }""",[n,r])
        assert actual==expected
        assert f'needs {(actual[-1]-1).bit_length()} fixed-width bit' in caption
        assert f'cost {8*(int(r)-1).bit_length()} bits' in caption
    with (DATA/'lift.csv').open() as f:
        for r in csv.DictReader(f):
            loc('#reset').select_option(r['letters']+','+r['radix'])
            loc('#depth').select_option(r['depth'])
            assert loc('#needed').text_content()==r['final_per_block']
            assert loc('#lift-cost td').all_text_contents()==[f'{int(r[key]):,}' for key in ['copy_bits','receipt_bits','offset_bits','build_ns','dispatch_ns','undo_ns']]
            c=i=1
            m,R=map(int,(r['letters'],r['radix']))
            i=0
            for t in range(int(r['depth'])):
                old=i
                i=((m-1)*c+i)//R
                c=(m*c+R-1)//R
            assert loc('#pack').text_content().endswith('old copy = '+str(old))
    for x,y in product(range(9),repeat=2):
        values=run("""([x,y])=>{
          document.querySelector('#px').value=x;
          const input=document.querySelector('#py');
          input.value=y;input.dispatchEvent(new Event('input'));
          return [...document.querySelectorAll('#xy td')].map(e=>e.textContent);
        }""",[x,y])
        assert list(map(Fraction,values))==[Fraction(a*b,64) for a in [8-x,x] for b in [8-y,y]]
    with (DATA/'scaling.csv').open() as f:
        for row in csv.DictReader(f):
            loc('#blocks').fill(row['blocks'])
            b=int(row['blocks'])
            pairs=[(8**b,8*b)]
            for template in ['{}_bytes','{}_bits','build_{}_ns','query_{}_ns','update_{}_ns']:
                pairs.append(tuple(int(row[template.format(k)]) for k in ['explicit','factored']))
            assert loc('#costs td:not(:first-child)').all_text_contents()==[f'{n:,}' for pair in pairs for n in pair]
            assert loc('#answer').text_content()==f'{8**b//2:,} histories'
            assert f'{16**b//2:,}' in loc('#total').text_content()
            assert loc('#cost .cursor[x="'+str(61+(b-1)*64)+'"]').count()==5
    assert not failures, failures


if __name__ == '__main__':
    with sync_playwright() as playwright:
        browser = playwright.chromium.launch(executable_path=which('chromium'))
        check(browser.new_page(offline=True))
        browser.close()
    print('PASS · offline · 6 widths, 27 tables, 6 filtered ledgers, 15 menus × 7 interfaces, 64 dispatches and inverses, '
          '64 native returns, 42 schedules, 36 interval lifts, 81 product laws, 7 benchmarks')
