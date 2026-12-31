"""Verify the offline figure bundle and the live, input-bound browser evaluator."""
from pathlib import Path
import json, shutil
from hashlib import sha256
from xml.etree import ElementTree as ET
from playwright.sync_api import sync_playwright

HERE=Path(__file__).resolve().parent
# Independently push literal actions from every start for each observed word.
TEST=r"""()=>{
  const all=Array.from({length:63},(_,i)=>i+1);
  function act(x,a){
    let b=0;
    for(let k=0;k<6;k+=2)b^=((a>>k)&(x>>(k+1))&1)^((x>>k)&(a>>(k+1))&1);
    return b?x^a:0;
  }
  function partial(s,w){
    const allowed=starts(s);
    for(const u of all){
      const v=w.reduce(act,u);
      ensure(v===(allowed.includes(u)?u^s.shift:0),'Literal action mismatch');
    }
  }
  const root={rows:Array(6).fill(0),shift:0,t:0,j:0,count:1};
  ensure(!run('push',root,0)&&!run('pop',root),'Zero actor or bad duration accepted');
  for(const a of all){
    const y=run('push',root,a);
    ensure(y&&y.target.count===1,'Missing initial call');
    partial(y.to,[a]);
    const x=run('pop',y.to);
    ensure(x.actor===a&&equal(x.to,root),'Initial call inverse');
  }
  let spells=0;
  for(const lane of data.lanes)for(const row of lane.push){
    const u={...row.target,t:row.t},x=run('pop',u);
    ensure(x.actor===lane.word[row.t-1],'Wrong actor');
    branchRows(x,'pop');
    const y=run('push',x.to,x.actor);
    ensure(equal(y.to,u),'Wrong result');
    branchRows(y,'push');
    partial(u,lane.word.slice(0,u.t));
    ensure(!run('pop',{...u,j:u.count}),'Padding accepted');
    spells++;
  }
  const goal={...data.lanes.find(l=>l.push[9].target.count===16862860541952).push[9].target,t:10};
  const recovered=new Set();
  for(const j of [0,1,123456,2**43,goal.count-2,goal.count-1]){
    const s={...goal,j},d=decode(s);
    ensure(equal(d.z,root)&&d.word.length===10,'Undo to root');
    partial(s,d.word);
    const restored=d.word.reduce((u,a)=>run('push',u,a).to,root);
    ensure(equal(restored,s),'Custom order failed');
    recovered.add(d.word.join(','));
  }
  ensure(recovered.size===6,'Distinct ordinals merged');
  ensure(!run('pop',{...goal,rows:[64,0,0,0,0,0]}),'Malformed geometry accepted');
  const u=run('pop',goal).to,images=starts(u).map(x=>x^u.shift);
  for(const a of all){
    const z=run('push',u,a);
    ensure(!!z===images.some(x=>!!act(x,a)),'Wrong acceptance of new call');
    if(z)ensure(equal(run('pop',z.to).to,u),'Wrong return after new call');
  }
  return spells;
}"""

def verify(q):
    assert __debug__
    html=(HERE/'index.html').read_text()
    assert '@@' not in html
    for name in ['register','pipeline','route','costs','structure']:
        s=(HERE/(name+'.svg')).read_text().strip()
        assert s in html and ET.fromstring(s).tag.endswith('svg')
    data=json.loads((HERE.parent/'evidence/live.json').read_text())
    errors=[]
    q.on('request',lambda x:errors.append(x.url))
    q.on('pageerror',lambda x:errors.append(str(x)))
    q.set_default_timeout(30000)
    q.set_content(html)
    assert q.evaluate('ready'), errors
    assert q.evaluate('data')==data
    loc=q.locator
    for op in ['push','pop','store','load']:
        raw=(HERE.parent/'native'/(op.capitalize()+'.obl')).read_bytes()
        assert loc('#'+op+'Hash').inner_text()==sha256(raw).hexdigest()
    n=q.evaluate(TEST)
    assert n==len(data['lanes'])*10
    assert loc('#value').inner_text()=='16,862,860,541,951'
    packet=loc('#wire').input_value()
    loc('#badKey').click()
    assert 'Rejected' in loc('#port').inner_text()
    loc('#low').click()
    loc('#wire').fill(packet)
    loc('#restore').click()
    assert 'Accepted' in loc('#port').inner_text() and loc('#wire').input_value()==packet
    loc('#reject').click()
    assert 'refused' in loc('#note').inner_text()
    assert loc('#value').inner_text()=='16,862,860,541,951'
    loc('#low').click()
    assert loc('#value').inner_text()=='0'
    loc('#ord').fill(str(2**43))
    loc('#set').click()
    assert loc('#value').inner_text()=='8,796,093,022,208'
    loc('#commit').click()
    assert loc('#duration').inner_text()=='9 / 10'
    loc('#push').click()
    actor=loc('#actor').input_value()
    loc('#actor').fill('0')
    assert loc('#commit').is_disabled()
    loc('#actor').fill(actor)
    loc('#commit').click()
    assert loc('#value').inner_text()=='8,796,093,022,208'
    loc('#all').click()
    assert loc('#pop').is_disabled() and loc('#decoded').inner_text()=='Empty word'
    loc('#actor').fill('2')
    loc('#commit').click()
    assert loc('#decoded').inner_text()=='2'
    loc('[data-t="10"]').click()
    loc('[data-i="11"]').click()
    assert loc('#nextBit').is_disabled()
    loc('#prev').click()
    assert loc('[data-i="10"]').get_attribute('aria-pressed')=='true'
    assert loc('#trace tr').count()==12
    for i,lane in enumerate(data['lanes']):
        loc('#preset').select_option(str(i))
        assert loc('#decoded').inner_text()==' · '.join(map(str,lane['word']))
    loc('#receipt').select_option('0')
    assert loc('#history tr').count()==10
    with q.expect_download() as dl:
        loc('#save').click()
    assert json.loads(Path(dl.value.path()).read_text())==data['lanes'][0]
    loc('#preset').select_option('0')
    for width in [1280,960,840,620,390,320]:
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
    print(f'{2*n} native operations matched in browser with storage round trips, {n} padding refusals, {63*n} literal start checks')
    print('PASS · 63 first calls, 63 final choices, 6 independent ordinal replays, 5 plates, 6 widths, offline')

if __name__=='__main__':
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=shutil.which('chromium'))
        verify(b.new_page(offline=True))
        b.close()
