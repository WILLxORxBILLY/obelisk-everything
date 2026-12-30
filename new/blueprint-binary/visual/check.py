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
    assert len(plates)==11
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

    assert loc('#status').text_content()=='No finite lift'
    assert 'Z ≤ 0' in loc('#proof').text_content()
    loc('#preset').select_option('split')
    assert loc('#status').text_content()=='Least (1, 1, 1)'
    loc('#to21').select_option('-1')
    assert loc('#preset').input_value()=='edited'
    loc('#to20').select_option('0')
    assert loc('#status').text_content()=='No finite lift'
    totals=run("""() => Array.from({length:257},(_,t)=>{
        $('time').value=t; horizon(); return $('total').textContent
    })""")
    for t,z in enumerate(totals):
        u=3+t
        assert z==f'{u} live codes · {(u-1).bit_length()} live bits'
    # The separate oracle tries integer vectors in increasing total. Every
    # three-state finite case must exhibit an explicit witness below this
    # trial cap, or the test fails. Infeasibility is also certified directly
    # by checking cancellation of the selected rows.
    outcomes=run("""()=>{
      const outcomes=[0,0], trials=[];
      for(let i=1;i<=5;i++)for(let j=1;j<=5;j++)for(let l=1;l<=5;l++)
        trials.push([i,j,l]);
      trials.sort((x,y)=>sum(x)-sum(y));
      for(let id=0;id<4096;id++){
        let f=idx.map(i=>letters.map(j=>((id>>(4*i+2*j))&3)-1));
        const b=classify(f);
        const witness=trials.find(u=>{
          for(let j=0;j<2;j++){
            const d=[0,0,0];
            for(let i=0;i<3;i++)if(f[i][j]>=0)d[f[i][j]]+=u[i];
            for(let t=0;t<3;t++)if(d[t]>2*u[t])return false;
          }
          return true;
        });
        if(witness){
          if(!b.c||b.c.join()!=witness.join())throw Error('incorrect integer minimum '+id);
          outcomes[0]++;
        }else{
          if(b.c||!b.leaks.length)throw Error('missing leak proof '+id);
          for(const {s,r} of b.leaks){
            const g=b.tight.find(h=>h.includes(r.t));
            if(!g||g.includes(s)||f[s][r.a]!==r.t)throw Error('external source '+id);
            const chosen={};
            for(const i of g)for(const a of letters){
              const t=f[i][a];
              if(!g.includes(t)||(t in chosen && chosen[t]!==a))throw Error('internal row '+id);
              chosen[t]=a;
            }
            if(chosen[r.t]!==r.a)throw Error('leak on wrong letter '+id);
          }
          outcomes[1]++;
        }
      }
      return outcomes;
    }""")
    assert sum(outcomes)==4096 and min(outcomes)>0
    loc('#preset').select_option('chain')
    assert loc('#status').text_content()=='Least (2, 1, 1)'

    # Actual input, undo stack, wrong branch and substitute receipt.
    assert 'Recovered rank 5.' in loc('#inverse').text_content()
    loc('#claim').select_option('0')
    assert 'Rejected' in loc('#inverse').text_content()
    loc('#match').click()
    loc('#receipt').select_option('0')
    assert 'predecessor at rank 4.' in loc('#inverse').text_content()
    loc('#advance').click()
    assert loc('#active').text_content()=='6 · 2 / 0'
    loc('[data-letter="0"]').click()
    loc('#advance').click()
    assert loc('#active').text_content()=='3 · 0 / 3'
    assert loc('#history').text_content()=='10'
    loc('#undo').click()
    loc('#undo').click()
    assert loc('#undo').is_disabled() and loc('#active').text_content()=='5 · 1 / 1'
    loc('#last').click()
    assert loc('#active').text_content()=='7 · 3 / 0'
    # Derive rank from source intervals, independent of the offered shift.
    run("""()=>{
      for(let n=2;n<=20;n++){
        $('n').value=n; restart();
        const c=vector(n),N=sum(c);
        if(N!==2**(n-1)||$('codes').children.length!==n)throw Error('count '+n);
        for(let i=0;i<n;i++){
          const base=sum(c.slice(0,i));
          for(let copy of new Set([0,Math.floor(c[i]/2),c[i]-1])){
            const old=base+copy,where=decode(n,old);
            if(where.label!==i||where.copy!==copy)throw Error('decode');
            for(const a of [0,1]){
              const {next,d}=shift(n,old,a),post=decode(n,next);
              const target=a===0?0:Math.min(n-1,i+1);
              let offset=copy;
              for(let j=0;j<i;j++)if((a===0?0:Math.min(n-1,j+1))===target)offset+=c[j];
              if(post.label!==target||post.copy*2+d!==offset||back(n,next,a,d)!==old||
                 back(n,next,1-a,d)!==null)throw Error('interval dispatch');
            }
          }
        }
      }
    }""")
    # Check every unpadded diagnostic against the original native runs.
    def control(name,size):
        obj=json.loads((DATA/f'{name}.json').read_text())['payload']['result']
        assert obj['all_satisfied']
        return [{k:v[i] for k,v in obj['values'].items() if isinstance(v,list) and len(v)==size}
                for i in range(size)]
    def rank(r,prefix):
        return sum(r[f'{prefix}{j}']<<j for j in range(3))
    def label_copy(r,prefix=''):
        return {'label':r[prefix+'H']*2+r[prefix+'L'],'copy':r[prefix+'C1']*2+r[prefix+'C0']}
    for r in control('Shift',16):
        i,j=rank(r,'B'),rank(r,'N')
        assert run('([i,a])=>shift(4,i,a)',[i,r['A']])=={'next':j,'d':r['D']}
        assert run('i=>decode(4,i)',i)==label_copy(r)
        assert run('i=>decode(4,i)',j)==label_copy(r,'N')
    for r in control('Undo',32):
        j=rank(r,'N')
        i=run('x=>back(4,...x)',[j,r['A'],r['D']])
        assert i==(rank(r,'B') if r['legal'] else None)
        if i is not None:
            assert run('i=>decode(4,i)',i)==label_copy(r)
    for r in control('Sync',16):
        obj=run('x=>sync(...x)',[str(r['P'])+str(r['Q']),r['U'],r['E']])
        assert all(r[name]==v for name,v in obj.items())
    # The real scaling factor and the exact ring balance are independent tests.
    from math import gcd
    for n in range(4,31,2):
        c=run('n=>{$("ring").value=n;ring();return ringVector(n)}',n)
        assert min(c)==2**(n-3) and gcd(*c)==1
        d=[0]*n
        for i,x in enumerate(c):
            d[(i+1)%n]+=x
            d[(i+2)%n if i<n-1 else i]+=x
        assert all(y==2*x for x,y in zip(c,d))
        assert (sum(c)-1).bit_length()-((sum(c)-1)>>(n-3)).bit_length()==n-3
        assert f'{min(c):,}×' in loc('#ratio').text_content()
    for g in range(2,5):
        msg=run('g=>{$("guess").value=g;allocation();return $("guessNote").textContent}',g)
        assert ('fails' in msg)==(g==2) and ('least' in msg)==(g==3)
    penalties=run("""()=>{
      const records=[];
      for(let y=1;y<=50;y++)for(let h=0;h<5;h++){
        $('penY').value=y; $('penH').children[h].click();
        records.push([...$('penRows').lastElementChild.children].slice(-2).map(t=>+t.textContent));
      }
      return records;
    }""")
    for (y,h),entry in zip(product(range(1,51),range(5)),penalties,strict=True):
        assert entry==[5*y+20,5*y+20+5*((y+h)%5==0)]
    assert loc('#force').text_content()=='Both values possible'
    loc('#admit').uncheck()
    assert loc('#force').text_content()=='Forced 1'
    loc('#admit').check()
    loc('#initial').select_option('1')
    assert 'undefined' in loc('#ledgerSide').text_content()
    loc('#joint').select_option('01')
    assert loc('#force').text_content()=='Unavailable'
    ledgers=run("""()=>{
      const v=[];
      for(let j of ['00','01','10','11'])for(let e of ['mix','0','1'])
      for(let w of [0,1,3,5])for(let keep of letters)for(let yes of [false,true]){
        $('joint').value=j; $('initial').value=e; $('weight').value=w;
        $('keep').value=keep; $('admit').checked=yes; reuse();
        v.push([$('force').textContent,...Array.from($('ledgerSide').querySelectorAll('code'),c=>c.textContent)]);
      }
      return v;
    }""")
    sync_rows=control('Sync',16)
    for (j,e,w,keep,admit),actual in zip(product(['00','01','10','11'],['mix','0','1'],[0,1,3,5],
                                                 range(2),[False,True]),ledgers,strict=True):
        counts=[0,0]; masses=[0,0]
        for r in sync_rows:
            if r['legal'] and str(r['P'])+str(r['Q'])==j and (e=='mix' or str(r['E'])==e) and r['L']==keep:
                m=w if r['E'] else 3
                if admit or m:
                    counts[r['R']]+=1
                    masses[r['R']]+=m
        force=('Unavailable' if j=='01' else 'Both values possible' if all(counts) else
               'Forced 1' if counts[1] else 'Forced 0' if counts[0] else 'Empty fibre')
        def pair(sequence):
            return ', '.join(map(str,sequence))
        assert actual==[force,pair(counts),pair(masses),pair(x%2 for x in counts),
                        pair(int(x>0) for x in counts),str(Fraction(masses[1],sum(masses))) if sum(masses) else 'undefined']
    with (DATA/'scaling.csv').open() as f:
        observed=[{k:int(v) for k,v in row.items()} for row in csv.DictReader(f)]
    assert len(observed)==19
    for r in observed:
        n=r['n']
        row=run('n=>{$("size").value=n;timing();return rows[n-2]}',n)
        assert all(row[k]==v for k,v in r.items())
        assert row['scans']==row['rounds']+1 and row['rounds']*(n//2)>=row['states']-n
        assert loc('#sweepCount').text_content()==f"{row['rounds']:,}"
        assert run('[...document.querySelectorAll(".cursor")].map(x=>+x.getAttribute("x1"))')==[62+20*(n-2)]*4
    assert not errors,errors
    return outcomes


if __name__=='__main__':
    with sync_playwright() as pw:
        browser=pw.chromium.launch(executable_path=shutil.which('chromium'))
        bounded,unbounded=verify(browser.new_page(offline=True))
        browser.close()
    print(f'PASS · offline · 6 widths, 11 plates, {bounded} bounded and {unbounded} unbounded tables, '
          '257 horizons, 16 Shift, 32 Undo, 16 Sync rows, 192 conditional ledgers, '
          '14 rings, 250 penalties, 19 timing rows')
