"""Offline audit. Chromium/Playwright are optional for the live interaction tests."""
from pathlib import Path
from xml.etree import ElementTree
import sys, shutil, argparse, json, random
sys.dont_write_bytecode=True
from build import HERE, L, build

def machines(c):
    n,x,z,r=L.unpack(c)
    def swapped(k):
        n,x,z,r=L.unpack(k)
        if n<2:return 0
        l,b=L.split(k)
        i,_,y,_=L.unpack(l)
        u,v=L.hit(x,y),L.hit(y,z)
        a,h=(l,b) if i<=n-i else (b,l)
        ceiling=L.C[n-i][v] if i<=n-i else L.C[i][u]
        for j,p,q,lo,hi,step in L.blocks(n,L.hit(x,z)):
            if lo<=r<hi:
                assert (j,p,q)==(i,u,v)
                return lo+((r-lo)//step)*step+swapped(a)*ceiling+swapped(h)
        raise AssertionError
    local=swapped(c)+sum(L.C[i][L.hit(x,z)] for i in range(1,n))
    idx=(x-1)*62+(z if z!=63 else x)-1
    stride=(67<<50)*idx+local if n else (67<<50)*3906+x-1
    return [str(stride),str((x<<63)+(z<<57)+local)]

def cases():
    targets=set([0,62,63,L.limit-1,*[c for c in L.base[:-1]]])
    for x in (1,10,63):
        for t in [0,1]:
            z=next(z for z in L.V if z!=x and L.hit(x,z)==t)
            for n in range(2,11):
                for *_,lo,hi,step in L.blocks(n,t):
                    for r in [lo,hi-1]:targets.add(L.pack(n,x,z,r))
    rng=random.Random(23)
    targets.update(rng.randrange(L.limit) for _ in range(100))
    for c in sorted(targets):
        n,x,z,r=L.unpack(c)
        yield [str(c),n,x,z,str(r),list(map(str,L.S(c))),machines(c)]
TEST="""rows=>{
  for(const [addr,n,x,z,r,pair,other] of rows){
    const c=BigInt(addr),p=openCode(c),q=decode(c);
    check(p.n===n&&p.x===x&&p.z===z&&p.r===BigInt(r),'open '+addr);
    check(String(alternatives(q))===String(other),'layout '+addr);
    check(compose(x,q.word)===c,'rebuild '+addr);
    if(n>=2)check(String([q.l.c,q.r.c])===String(pair),'split '+addr)
  }
  let accepted=0;
  for(let x=0;x<64;x++)for(let a=0;a<64;a++){
    let result;
    try{result=load(x,a)}catch{}
    check((result!==undefined)===!!(x&&(!a||hit(x,a))),'load permission');
    if(result!==undefined){
      accepted++;
      const p=openCode(result);
      check(p.a===a&&p.x===x&&p.z===(x^a),'leaf');
    }
  }
  check(accepted===2079,'loads');
  for(const [op,w] of Object.entries(library)){
    const sets=Array.from({length:2*w.length+1},()=>new Set());
    for(const x of types)for(const y of types){
      const v=trace(op,x,y),expected={AND:x&y,OR:x|y,XOR:x^y,Copy:x,NOT:x^1,Toggle:x^y}[op];
      check(v[w.length]===expected+1&&v.at(-1)===v[0],'F18 value');
      v.forEach((a,i)=>sets[i].add(a))
    }
    check(sets.every(s=>s.size<=3),'F18 peak');
  }
  check(square.reduce((a,b)=>a^b[3],0n)===1536n,'rectangle');
  check(limit===288860735533098613311n,'count');
  for(const [i,a] of ['11089','11090','44022719825636581393','44022719825636581394','664945','664434','','','9'].entries()){
    $('sample').children[i].click();
    check(a?$('addr').value===a&&!$('detail').hidden:$('detail').hidden&&$('alert').textContent.includes('collapse'),'preset '+i)
  }
  for(const j of $('junctions').children){
    j.click();$('inspect').click();check(Number(j.textContent)===split(read('addr')).y,'middle')
  }
  middle(11);
  for(let k=0;k<5;k++){
    $('shown').value=k;$('shown').oninput();
    check($('posterior').textContent.startsWith(2**(4-k)+' possible'),'fibre');
  }
  $('sample').children[3].click();
  for(let i=0;i<8;i++)$('goleft').click();
  check(read('addr')===11090n,'internal contact');
  for(let i=0;i<8;i++)$('back').click();
  check(read('addr')===44022719825636581394n,'restore view');
  $('padding').click();check($('detail').hidden,'padding');
  $('sample').children[0].click();
  $('rc').value='486';$('joiner').requestSubmit();
  check($('detail').hidden,'mismatch');
  $('rc').value='390';$('joiner').requestSubmit();
  check(!$('detail').hidden&&$('addr').value==='11089','join');
  for(const op of Object.keys(library)){
    $('op').value=op;$('op').onchange();$('next').click();$('image').click();$('reset').click();
    check($('next').disabled&&$('player').value==2*library[op].length,'steps')
  }
  check($("winner").textContent.includes("Stride")&&$("winner").textContent.includes("512"),"direct budget");
  $("budget").value=2589;choose();check($("winner").textContent.includes("minimum interval"),"optimal cuts");
  $("budget").value=1;choose();check($("winner").textContent.includes("None"),"undersized");
  $("budget").value=5000;$("cap").value=69;$("route").value=42;choose();
  check($("winner").textContent.includes("Wide")&&$("winner").textContent.includes("512"),"line budget");
  for(const op of ['Load','Open','Join','Split']){
    $('mode').value=op;$('mode').onchange();
    check($('machineData').innerText.includes('Counter bits')&&$('raw').innerText.includes('Source bytes'),'ledger')
  }
}"""
def verify(snap):
    from playwright.sync_api import sync_playwright
    with sync_playwright() as p:
        browser=p.chromium.launch(executable_path=shutil.which('chromium') or shutil.which('chromium-browser'),args=['--no-sandbox'])
        q=browser.new_page(viewport={'width':1200,'height':1000})
        errors=[]
        q.on('pageerror',lambda e:errors.append(str(e)))
        q.on('request',lambda r:errors.append(r.url))
        q.set_content((HERE/'index.html').read_text())
        if snap:
            snap.mkdir(parents=True,exist_ok=True)
            for key in ('contact','packet','rank','rails','cost','frontier'):
                q.locator('#'+key).screenshot(path=snap/(key+'.png'))
        assert not errors,errors
        checks=list(cases())
        q.evaluate(TEST,checks)
        for w in [1280,1050,980,820,760,640,390,320]:
            q.set_viewport_size({'width':w,'height':850})
            assert q.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
            assert q.evaluate("""()=>[...document.querySelectorAll('svg text')].every(t=>{
               const b=t.getBBox(),v=t.ownerSVGElement.viewBox.baseVal;
               return b.x>=0&&b.y>=0&&b.x+b.width<=v.width&&b.y+b.height<=v.height
            })"""),w
        assert not errors,errors
        browser.close()
        print(f'Browser passed {len(checks)} packet comparisons, 4096 loads, six F18 words, control checks and 8 viewport widths.')
def main():
    arg=argparse.ArgumentParser()
    arg.add_argument('--browser',action='store_true')
    arg.add_argument('--snapshots',type=Path)
    a=arg.parse_args()
    page=(HERE/'index.html').read_text()
    assets={p:p.read_bytes() for p in [HERE/'index.html',*sorted(HERE.glob('*.svg'))]}
    assert len(assets)==5
    for p,data in assets.items():
        if p.suffix=='.svg':
            ElementTree.fromstring(data)
            assert page.count(data.decode())==1
    outputs=build(False)
    assert all(outputs[p.name].encode()==v for p,v in assets.items())
    print('Atlas and four embedded SVG plates reproduce exactly.')
    if a.browser or a.snapshots:verify(a.snapshots)
if __name__=='__main__':main()
