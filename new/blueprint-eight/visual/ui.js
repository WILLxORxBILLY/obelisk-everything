let o=defaults()
const el=id=>document.getElementById(id), click=(id,fn)=>el(id).onclick=()=>{fn();paint()},
      change=(id,fn)=>el(id).onchange=()=>{fn(el(id).value);paint()},
      mark=(x,b)=>x.setAttribute('aria-pressed',!!b),
      tab=i=>{o.key=i;if(i===2)o.at=13;if(i===1)o.at=2;if(i!==3)o.mode=0}
function button(id,label,fn,container){
  const b=document.createElement('button')
  b.id=id;b.innerHTML=label;el(container).append(b);click(id,fn)
}
for(let [k,i] of order.entries())button('tab'+i,'<small>0'+(k+1)+'</small>'+panels[i][1],()=>tab(i),'menu')
;['Open','Shear','Install','Request','Sign','Return'].forEach((t,i)=>button('dep'+i,t,()=>o.flow=i,'deps'))
el('mode').innerHTML=each(scenarios,(s,i)=>'<option value="'+i+'">'+s+'</option>')
function limits(r){
  return o.key===1?[0,7]:o.key===2?[r.start+1,r.start+9]:[0,r.steps.length]
}
function refreshPath(r){
  const [a,b]=limits(r),sig=[o.history,o.key,o.tag,o.iface,o.fix,o.fault,a,b].join(',')
  if(el('pathbuttons').dataset.sig!==sig){
    el('pathbuttons').dataset.sig=sig
    el('pathbuttons').innerHTML=''
    for(let j=a;j<=b;j++){
      const s=r.steps[j-1],gate=s&&s.kind==='gate',lab=gate?names[s.l]:j
      button('turn'+j,lab,()=>o.at=j,'pathbuttons')
      const node=el('turn'+j)
      node.className=gate?(s.hit?'hit':'refuse'):(s&&['open','close','repair','read'].includes(s.kind)?'prep':'')
      node.title=j===0?'Initial roster':'Step '+j+' · '+s.label
      node.setAttribute('aria-label',node.title)
    }
  }
  for(let i=a;i<=b;i++)mark(el('turn'+i),i===o.at)
}
function paint(){
  let r=trace(o),[lo,hi]=limits(r)
  o.at=Math.max(lo,Math.min(hi,o.at))
  const v=draw(o),time=o.key<3
  for(let k of ['title','sub','note'])el(k).textContent=v[k]
  el('fig').innerHTML=v.joined;el('status').textContent=v.summary
  for(let i of order) mark(el('tab'+i),i===o.key)
  el('choose').hidden=o.key===7
  el('options').hidden=[1,5,7].includes(o.key)
  el('scenario').style.display=o.key===3?'flex':'none'
  for(let k of ['navrow','turns','key'])el(k).hidden=!time
  el('deps').hidden=o.key!==7
  for(let i=0;i<6;i++)mark(el('dep'+i),i===o.flow)
  if(el('history').dataset.sig!==String(o.group)){
    el('history').innerHTML=each(o.group===16?distinct:histories,(h,i)=>'<option value="'+h.w+'">'+(i+1)+' · '+wordOf(h)+'</option>')
    el('history').dataset.sig=o.group
  }
  if(el('fault').dataset.sig!==o.history){
    el('fault').innerHTML='<option value="0">None</option>'+times(8,i=>'<option value="'+(i+1)+'">Hit '+(i+1)+' · '+o.history[i]+'</option>')
    el('fault').dataset.sig=o.history
  }
  for(let k of ['tag','group','history','fault','iface','fix','mode'])el(k).value=o[k]
  mark(el('abc'),o.history===first);mark(el('cba'),o.history===otherRoute)
  el('step').min=lo;el('step').max=hi;el('step').value=o.at
  el('progress').textContent=o.at+' / '+hi
  el('prev').disabled=o.at===lo;el('next').disabled=o.at===hi
  el('open').hidden=lo>0;el('closed').hidden=o.key!==0
  if(time){
    const s=r.steps[o.at-1]
    el('key').innerHTML='<b>'+(o.at===0?'Ready':s.label)+'</b><span>Letters mark gate attempts. The slider reviews the stored trace.</span>'
    refreshPath(r)
  }
}
for(let k of ['tag','group','history','fault','iface','fix','mode'])change(k,t=>{
  o[k]=['tag','history'].includes(k)?t:+t
  if(o.group===16&&!distinct.some(h=>h.w===o.history))o.history=first
})
click('abc',()=>o.history=first);click('cba',()=>o.history=otherRoute)
click('prev',()=>o.at--);click('next',()=>o.at++)
click('open',()=>o.at=7)
click('refusal',()=>{o.key=2;o.at=13})
click('closed',()=>o.at=trace(o).steps.length)
click('continue',()=>tab((o.key+1)%8));click('reset',()=>o=defaults())
el('step').oninput=()=>{o.at=+el('step').value;paint()}
paint()
