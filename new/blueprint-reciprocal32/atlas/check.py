"""Fast verifier with optional C++ depth audit and optional browser pass."""
from build import *
import os,sys,argparse,shutil,subprocess as sp,tempfile,json
def census_check():
    t=census()
    assert len(t)==len({x['cycle'] for x in t})==5040
    for row in t:
        c=row['cycle']
        assert c.startswith('0') and ''.join(sorted(c))=='01234567'
        h=tour(c)
        m=sum(x!=y for x,y in zip(h,h[924:]))
        assert m==int(row['half_mismatch'])>0 and int(row['stable'])==1848
    print('5040 primitive success tours, exact antipodal range',min(int(t['half_mismatch']) for t in t),max(int(t['half_mismatch']) for t in t),flush=True)
    print('Depth histogram',sorted(Counter(int(row['depth']) for row in t).items()),flush=True)
def verify():
    for n,s in artifacts().items():assert (home/n).read_text()==s
    print('Both plates and standalone HTML regenerated')
    js=page().split('<script>')[1].split('</script>')[0]
    js+="""
    for(let a=0;a<8;a++)for(let j=0;j<64;j++){
     const k=rank([...base,answers[a][j]])-57
     check(k===parity(a,j)&& k===+(a===5&&[48,49,50,51,58,59,60,61].includes(j)))
    }
    console.log('8192 inverse checks, ranks',dims.join(','),'and all 512 candidate repairs')
    for(const c of ['01234567','01235674','01432675','01234567-off']){
      let {depth,classes,pair,word}=analyse(c,!c.endsWith('off'))
      check(classes.at(-1)===(depth?1848:2))
      check(depth===word.length)
      console.log(JSON.stringify([c,depth,pair[0],word,classes]))
    }
    """
    res=sp.check_output(['node'],input=js,text=True).splitlines()
    print(res[0])
    for line in res[1:]:
        c,d,p,w,t=json.loads(line)
        if d:
            assert t==partitions(c) and t[-1]==1848
            a,b=p
            assert f(a)==f(b)
            C=act(c)
            for z in w:
                g=route if z=='R' else C
                assert f(a)==f(b)
                a,b=g(a),g(b)
            assert f(a)!=f(b)
        else:assert t==[2]
        print(c,d,[divmod(x,8)for x in p],w)
def render(snap):
    from playwright.sync_api import sync_playwright
    if snap:snap.mkdir(parents=True,exist_ok=True)
    with sync_playwright() as ps:
        bb=ps.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
        p=bb.new_page()
        errs=[]
        p.on('pageerror',lambda e:errs.append(str(e)))
        p.on('request',lambda e:errs.append(e.url))
        p.set_default_timeout(60000)
        p.set_content(page())
        assert not errs,errs
        def get(sel):return p.locator('#'+sel).inner_text()
        for width in [320,390,768,1280]:
            p.set_viewport_size({'width':width,'height':860})
            assert p.evaluate("document.documentElement.scrollWidth<=innerWidth"),width
            p.click('[data-pair="5,0"]');assert get('q1')=='(11, 5)'
            p.check('#fault');assert 'wrong packet' in get('msg')
            p.uncheck('#fault');p.click('#apply');assert get('q0')=='(11, 5)' and get('q1')=='(5, 0)'
            p.click('#apply');p.click('#undo');assert get('q0')=='(5, 0)'
            for a,l in [(4,'Denied'),(6,'Reserved idle'),(7,'Reserved idle')]:
                p.select_option('#cmd',str(a));assert l in get('msg')
            p.click('[data-pair="0,0"]');assert 'Unused' in get('msg')
            p.fill('#key','1023');assert get('q2')=='(1023, 0)'
            for a,d in [('off',0),('01432675',51),('01235674',33),('01234567',34)]:
                p.select_option('#rot',a)
                assert int(get('metric1'))==d and int(get('finalRank'))==(1840 if d else 1)
                if d:
                    assert get('left')[-1]!=get('right')[-1]
                    p.click('#minus');assert get('left')[-1]==get('right')[-1]
                    p.click('#plus')
            p.fill('#manual','12345677');p.click('#custom');assert 'Use each' in get('warn')
            p.fill('#manual','12345670');p.click('#custom');assert int(get('metric1'))==34
            p.select_option('#rot','01234567')
            p.select_option('#action','7');assert 'Leaves' in get('gain')
            p.select_option('#action','5')
            p.click('#repair button:nth-child(49)');assert 'Repairs' in get('gain')
            p.fill('#column','53');assert 'Leaves' in get('gain')
            p.fill('#column','48')
            p.click('[data-pair="5,0"]')
            assert p.evaluate("document.documentElement.scrollWidth<=innerWidth"),width
            if snap and width in [390,1280]:
                p.evaluate("scrollTo(0,0)");p.screenshot(path=snap/f'page{width}.png',full_page=True)
        print('Browser passed 320, 390, 768 and 1280 px, transitions, inverse, fault, witness and horizons')
        for n in ['tour','witness']:
            p.set_viewport_size({'width':1240,'height':900})
            p.set_content('<style>body{margin:0}</style>'+(home/(n+'.svg')).read_text())
            bad=p.evaluate("Array.from(document.querySelectorAll('text')).filter(t=>{let r=t.getBBox();return r.x<0||r.y<0||r.x+r.width>1240||r.y+r.height>900}).map(t=>t.textContent)")
            assert not bad,bad
            if snap:p.screenshot(path=snap/(n+'.png'))
        assert not errs,errs
        bb.close()
    print('Plate bounds, embedded scripts and offline rendering passed')
def full():
    with tempfile.TemporaryDirectory() as d:
        exe=Path(d)/'rotations'
        sp.check_call(['g++','-std=c++17','-Wall','-O3','rotations.cc','-o',exe],cwd=home)
        assert sp.check_output([exe],cwd=home)==(home/'rotations.csv').read_bytes()
    print('Every 8-cycle depth recomputed and CSV matched')
if __name__=='__main__':
    if not __debug__:raise ValueError('enable assertions')
    p=argparse.ArgumentParser();p.add_argument('--browser',action='store_true');p.add_argument('--full',action='store_true');p.add_argument('--shots',type=Path)
    args=p.parse_args()
    verify()
    if args.browser:render(args.shots)
    census_check()
    if args.full:full()
