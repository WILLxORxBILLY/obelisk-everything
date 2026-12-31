"""Offline browser verification. Compare native receipts, literal action and the gate evaluator."""
from pathlib import Path
from hashlib import sha256
import json, shutil
from xml.etree import ElementTree as ET
from playwright.sync_api import sync_playwright

HERE=Path(__file__).resolve().parent
ROOT=HERE.parent

TEST=r"""()=>{
  // Execute each actor literally, rejecting a zero comparison.
  function act(x,a){
    let b=0;
    for(let k=0;k<6;k+=2)b^=((a>>k)&(x>>(k+1))&1)^((x>>k)&(a>>(k+1))&1);
    return b?x^a:0;
  }
  let n=0;
  function check(q,w){
    ensure(q.depth===w.length&&arrayEq(w,q.letter.slice(0,q.depth)),'Order changed');
    const allowed=effect(q);
    for(let u=1;u<=63;u++){
      ensure(w.reduce(act,u)===(allowed.includes(u)?u^q.shift:0),'Literal action mismatch');
      n++;
    }
  }
  ensure(END===70964974101017809n,'Cardinality');
  ensure(!pop(0n)&&!pop(END)&&!pop(LIMIT-1n)&&!run(1n,1,1)&&!push(0n,0)&&!push(10n,1),'Invalid operation accepted');
  // All one- and two-actor words are effective. Check all, including repeats.
  const codes=new Set([0n]);
  for(let a=1;a<=63;a++){
    const y=push(0n,a),u=pop(y.code);
    check(u,[a]);
    codes.add(y.code);
    ensure(u.code===0n&&u.actor===a,'First actor');
    for(let b=1;b<=63;b++){
      const z=push(y.code,b),v=pop(z.code);
      check(v,[a,b]);
      codes.add(z.code);
      ensure(v.code===y.code&&v.actor===b,'Second actor');
    }
  }
  ensure(codes.size===1+63+63*63,'Alias in depth two census');
  const ends=[];
  data.names.forEach(([,w],i)=>{
    for(let t=1;t<=10;t++){
      const c=BigInt(data.push[t-1].outputs[i].code);
      const q=pop(c);
      ensure(q.rest[0]===c&&push(q.code,q.actor).code===c,'Address mismatch');
      check(q,w.slice(0,t));
      if(t===10)ends.push(q);
    }
  });
  for(const [u,v] of [[0,1],[1,2],[7,8]]){
    const a=ends[u],b=ends[v];
    ensure(a.shift===b.shift&&arrayEq(effect(a),effect(b))&&a.rest[0]!==b.rest[0],'Equal effects merged');
  }
  // Consecutive 56-bit addresses must stay distinct even beyond Number.MAX_SAFE_INTEGER.
  const words=new Set();
  for(const c of [1n,2n,2n**53n-1n,2n**53n,2n**53n+1n,END-2n,END-1n]){
    let v=c,w=[];
    while(v){
      const q=pop(v);
      ensure(q&&q.code<v&&push(q.code,q.actor).code===v,'Inverse failed');
      breakdown(q);
      w.unshift(q.actor);
      v=q.code;
    }
    check(pop(c),w);
    words.add(w.join('.'));
  }
  ensure(words.size===7,'High addresses aliased');
  // After nine independent/repeated calls, test all actor inputs directly.
  for(const x of data.push[8].outputs.slice(0,data.names.length)){
    const c=BigInt(x.code),q=pop(c);
    const images=effect(q).map(u=>u^q.shift);
    for(let a=1;a<=63;a++){
      const v=push(c,a);
      ensure(!!v===images.some(x=>!!act(x,a)),'Wrong legal set');
      if(v)ensure(pop(v.code).code===c&&pop(v.code).actor===a,'Inverse of new call');
    }
  }
  return n;
}"""

def check_data(d):
    assert d['names']==json.loads((ROOT/'native/stimuli.json').read_text())
    for mode in ['push','pop']:
        docs=(ROOT/f'evidence/{mode}.jsonl').read_text().splitlines()
        assert len(docs)==len(d[mode])==10
        for line,rows in zip(docs,d[mode]):
            native=json.loads(line)
            for key,lanes in rows.items():
                for lane in lanes:
                    if lane is not None:
                        lane['code']=int(lane['code'])
                        if 'rest' in lane:
                            lane['rest']=list(map(int,lane['rest']))
                assert lanes==native[key]

def verify(q):
    assert __debug__
    html=(HERE/'index.html').read_text()
    assert '@@' not in html
    for name in ['pipeline','growth','formats','gates','tree','route']:
        s=(HERE/(name+'.svg')).read_text().strip()
        assert s in html and ET.fromstring(s).tag.endswith('svg')
    errors=[]
    q.on('request',lambda x:errors.append(x.url))
    q.on('pageerror',lambda x:errors.append(str(x)))
    q.set_default_timeout(30000)
    q.set_content(html)
    assert q.evaluate('ready'),errors
    d=q.evaluate('data')
    check_data(d)
    loc=q.locator
    raw=(ROOT/'native/Joint.obl').read_bytes()
    assert loc('#digest').inner_text()==sha256(raw).hexdigest()
    assert q.evaluate('net.stats')==dict(bytes=len(raw),xor=raw.count(b'other('),**{'and':raw.count(b'change(')})
    n=q.evaluate(TEST)
    assert n==63*(63+63*63+10*len(d['names'])+7)
    loc('#high').click()
    top='70,964,974,101,017,808'
    assert loc('#value').inner_text()==top
    loc('#reject').click()
    assert 'refused' in loc('#note').inner_text() and loc('#value').inner_text()==top
    loc('#commit').click()
    assert loc('#duration').inner_text()=='9 / 10'
    loc('#push').click()
    actor=loc('#actor').input_value()
    loc('#actor').fill('0')
    assert loc('#commit').is_disabled()
    loc('#actor').fill(actor)
    loc('#commit').click()
    assert loc('#value').inner_text()==top
    loc('#address').fill(str(2**53+1))
    loc('#set').click()
    assert loc('#value').inner_text()=='9,007,199,254,740,993'
    loc('#all').click()
    assert loc('#decoded').inner_text()=='Empty word'
    loc('#pop').click()
    assert loc('#commit').is_disabled()
    loc('#push').click()
    loc('#actor').fill('2')
    loc('#commit').click()
    assert loc('#decoded').inner_text()=='2'
    loc('[data-t="10"]').click()
    loc('[data-i="9"]').click()
    assert loc('#nextBit').is_disabled()
    loc('#prev').click()
    assert loc('[data-i="8"]').get_attribute('aria-pressed')=='true'
    assert loc('#trace tr').count()==10
    loc('#prefix').click()
    assert loc('#address').input_value()==str(d['push'][7]['outputs'][0]['code'])
    loc('#commit').click()
    assert loc('#address').input_value()==str(d['push'][8]['outputs'][0]['code'])
    for i,(_,word) in enumerate(d['names']):
        loc('#preset').select_option(str(i))
        assert loc('#decoded').inner_text()==' · '.join(map(str,word))
    loc('[data-lane="7"]').click()
    assert loc('#decoded').inner_text()=='1 · 4' and loc('#call').inner_text()=='4'
    loc('[data-lane="8"]').click()
    assert loc('#decoded').inner_text()=='4 · 1' and loc('#call').inner_text()=='1'
    loc('#twins').select_option('10')
    loc('[data-lane="8"]').click()
    assert loc('#decoded').inner_text()==' · '.join(map(str,d['names'][8][1]))
    loc('#receipt').select_option('6')
    assert loc('#history tr').count()==10
    with q.expect_download() as dl:
        loc('#save').click()
    copy=json.loads(Path(dl.value.path()).read_text())
    assert copy['word']==d['names'][6][1]
    assert copy['pop'][0]['input']['code']=='70964974101017808'
    assert copy['pop'][-1]['output']['code']=='0'
    loc('#preset').select_option('0')
    widths=[1280,1060,960,840,620,390,320]
    for width in widths:
        q.set_viewport_size({'width':width,'height':820})
        assert q.evaluate('document.documentElement.scrollWidth<=innerWidth'),width
        assert q.evaluate("""()=>[...document.querySelectorAll('figure svg text')].every(e=>{
          const b=e.getBBox(),v=e.ownerSVGElement.viewBox.baseVal;
          return b.x>=0&&b.y>=0&&b.x+b.width<=v.width&&b.y+b.height<=v.height
        })"""),width
    loc('figure').first.click()
    assert loc('#large').is_visible()
    loc('#close').click()
    assert not loc('#large').is_visible() and not errors,errors
    print(loc('#boot').inner_text())
    print(f'{n} literal start checks, all 4033 codes through two calls distinct, 7 custom replays')
    print(f'PASS · 63 final choices per saved example, 6 plates, {len(widths)} widths, offline')

if __name__=='__main__':
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=shutil.which('chromium'))
        verify(b.new_page(offline=True))
        b.close()

