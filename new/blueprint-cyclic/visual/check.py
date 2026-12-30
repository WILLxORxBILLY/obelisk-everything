"""Offline atlas regression. Run after build.py with local Chromium and Python Playwright."""
import csv
from fractions import Fraction
from itertools import product
import json
from pathlib import Path
import shutil
import xml.etree.ElementTree as ET
from playwright.sync_api import sync_playwright

HERE = Path(__file__).resolve().parent
DATA = HERE.parent / 'evidence'


def verify(page):
    errors=[]
    page.on('pageerror',lambda e: errors.append(str(e)))
    page.on('request',lambda req: errors.append(req.url))
    html=(HERE/'index.html').read_text()
    assert '@@' not in html
    plates=sorted(HERE.glob('*.svg'))
    assert len(plates)==9
    for svg in plates:
        img=svg.read_text().strip()
        assert img in html and ET.fromstring(img).tag.endswith('svg')
    page.set_content(html)
    page.set_default_timeout(6000)
    run,loc=page.evaluate,page.locator
    run('document.querySelectorAll("details").forEach(e=>e.open=true)')
    for width in (1200,960,820,705,390,320):
        page.set_viewport_size({'width':width,'height':940})
        assert run('document.documentElement.scrollWidth <= innerWidth'), width
        assert run("""[...document.querySelectorAll('svg text')].every(e=>{
           const b=e.getBBox(),v=e.ownerSVGElement.viewBox.baseVal;
           return b.x>=0 && b.y>=0 && b.x+b.width<=v.width && b.y+b.height<=v.height
        })"""), width
    page.set_viewport_size({'width':1200,'height':900})
    # Test the visible controls including a disabled move and a padding violation.
    assert loc('#status').text_content()=='No finite lift'
    assert 'Z ≤ 0' in loc('#proof').text_content()
    assert loc('#minR').text_content().startswith('3 ·')
    assert 'Recovered z · 0' in loc('#inv-output').text_content()
    loc('#digit').select_option('1')
    assert loc('#inv-output').text_content().startswith('Rejected')
    loc('#letter').select_option('1')
    assert loc('#step').is_disabled()
    loc('#letter').select_option('0')
    loc('#step').click()
    assert loc('#present').text_content()=='x · 2'
    loc('#letter').select_option('1')
    loc('#step').click()
    assert loc('#present').text_content()=='y · 1'
    loc('#undo').click()
    loc('#undo').click()
    assert loc('#present').text_content()=='z · 0'
    assert loc('#undo').is_disabled()
    loc('#example').select_option('split')
    assert loc('#status').text_content()=='(1, 1, 1)'
    loc('#m22').select_option('-1')
    loc('#m20').select_option('0')
    assert loc('#status').text_content()=='No finite lift'
    loc('[data-r="3"]').click()
    assert loc('#status').text_content()=='(1, 1, 1)'
    loc('#example').select_option('extra')
    assert loc('#status').text_content()=='(2, 1, 1)'
    loc('#example').select_option('shared')

    # Native truth columns define the finite-horizon contract independently.
    def wire(name):
        payload=json.loads((DATA/(name+'.json')).read_text())['payload']['result']
        assert payload['all_satisfied']
        return payload['values']
    a,b=map(wire,['Pack','Unpack'])
    forward,backward=run("""([x,y])=>{
      const horizon=(v,i)=>v.mid[i]+2*v.late[i];
      return [x.A.map((a,j)=>{
        const t=horizon(x,j),c=layers(rows,2n,t),s=x.Y[j]+2*x.Z[j];
        const w=move({s,i:BigInt(x.C[j]),t,c},a);
        return w?[w.next.s,Number(w.next.i),w.d]:null;
      }),y.A.map((a,j)=>{
        const c=layers(rows,2n,horizon(y,j));
        const p=inverse(c,a,y.NY[j]+2*y.NZ[j],BigInt(y.lo[j]+2*y.hi[j]),y.D[j]);
        return p.bad?null:[p.s,Number(p.i)];
      })]
    }""",[a,b])
    assert len(forward)==24 and len(backward)==60
    for j,ret in enumerate(forward):
        assert ret==([a['NY'][j]+2*a['NZ'][j],a['lo'][j]+2*a['hi'][j],a['D'][j]] if a['enabled'][j] else None)
    for j,ret in enumerate(backward):
        assert ret==([b['Y'][j]+2*b['Z'][j],b['C'][j]] if b['legal'][j] else None)

    # Every three-state partial deterministic controller on three supplied letters.
    # Check every claimed contradiction or fixed point directly on the input cells.
    total=run("""()=>{
      let count=0;
      for(let code=0;code<4**9;code++){
        const f=xyz.map(i=>xyz.map(a=>((code>>(2*(i*3+a)))&3)-1));
        const rr=makeRows(f);
        for(let r=1;r<=3;r++){
          const {c,contradiction:w}=solve(rr,r);
          if(w){
            let d=[0,0,0];
            w.ids.forEach((ix,j)=>{
               const {t,a}=rr[ix];
               if(!(w.a[j]>0))throw Error('coefficient');
               d[t]-=r*w.a[j];
               xyz.forEach(i=>{if(f[i][a]===t)d[i]+=w.a[j]});
            });
            if(d.some(x=>x<0)||d.every(x=>x===0)||d.join()!==w.d.join())throw Error('dual');
          }else{
            if(!c.every(x=>x>0n))throw Error('nonpositive');
            for(const a of xyz)for(const t of xyz){
               let z=0n;
               for(const i of xyz)if(f[i][a]===t)z+=c[i];
               if(z>BigInt(r)*c[t])throw Error('capacity');
            }
          }
          count++;
        }
      }
      return count;
    }""")
    assert total==786432

    # Check the linked count/mass controls and the separate four-by-two law.
    for w,k,admit in product([0,1,3,5],[0,1],[False,True]):
        cells,force,prob,count=run("""([w,k,admit])=>{
          $('weight').value=w;$('keep').value=k;$('zero').checked=admit;
          $('keep').dispatchEvent(new Event('change'));
          return [[...document.querySelectorAll('#population td')].map(e=>e.textContent),
                  $('force').textContent,$('prob').textContent,$('cnt').textContent];
        }""",[w,k,admit])
        weights=[3,w,w,3]
        assert cells==[f'{int(admit or val>0)} · {val}' for val in weights]
        assert force==('Both values possible' if admit or w else 'V′ = '+str(k))
        assert Fraction(prob)==Fraction(weights[2*k+1],3+w)
        assert int(count)==int(admit or weights[2*k+1]>0)
    for c,admit in product([-1,0,1],[False,True]):
        cells,force,pulse=run("""([c,admit])=>{
          $('c').value=c;$('all').checked=admit;$('c').dispatchEvent(new Event('change'));
          return [[...document.querySelectorAll('#cycle td')].map(e=>e.textContent),
                  $('conditional').textContent,$('pulse').textContent];
        }""",[c,admit])
        weights=[Fraction(1+c*(-1)**i.bit_count(),8) for i in range(8)]
        assert cells==[f'{int(admit or v>0)} · {v}' for v in weights]
        assert ('both values possible' if admit or not c else 'V = '+str(int(c>0))) in force
        assert pulse.endswith(' is '+str(Fraction(4+3*c,16))+'.')
    growth=run("""()=>{
        return Array.from({length:257},(_,t)=>{
          $('compare').value=t;$('compare').dispatchEvent(new Event('input'));
          return [...document.querySelectorAll('#exact .tile')].map(e=>e.textContent.split('Total ')[1]);
        });
    }""")
    for t,values in enumerate(growth):
        assert list(map(int,values))==[3,t+3,3*2**t]
    with (DATA/'scaling.csv').open() as f:
        for i,row in enumerate(csv.DictReader(f)):
            k=int(row['k'])
            v=[2**k+1,1]+[2**k+1-2**(k-j) for j in range(1,k+1)]
            assert sum(z.bit_length() for z in v)==int(row['least_bits'])
            loc('#family').select_option(index=i)
            assert loc('#vector').text_content().endswith('('+', '.join(map(str,v))+')'),(k,v,loc('#vector').text_content())
            assert loc('#values td:last-child').all_text_contents()==[
                f'{int(n):,}' for key,n in row.items() if key not in ['k','radix']]
            assert loc('.cursor[x1="'+str(62+(k-2)*20)+'"]').count()==4
    for x in range(256,276):
        loc('#trialX').fill(str(x))
        assert loc('#trialAnswer').text_content().startswith('Fails' if x%5==2 else 'Fits')
    assert not errors,errors


if __name__=='__main__':
    with sync_playwright() as pw:
        b=pw.chromium.launch(executable_path=shutil.which('chromium'))
        verify(b.new_page(offline=True))
        b.close()
    print('PASS · offline · 6 widths, 9 plates, 20 rounding cases, 786432 controller/radix checks, '
          '24 Pack and 60 Unpack rows, 16 population and 6 cycle ledgers, '
          '257 horizons, 13 timing rows')
