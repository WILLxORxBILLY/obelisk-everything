let o=defaults()
const el=id=>document.getElementById(id), click=(id,fn)=>el(id).onclick=()=>{fn();paint()},
      change=(id,fn)=>el(id).onchange=()=>{fn(el(id).value);paint()},
      mark=(x,b)=>x.setAttribute('aria-pressed',!!b), opt=n=>'<option>'+n+'</option>',
      tab=i=>{o.key=i;clamp()},
      updateIndex=index=>{o.index=index;o.at=trace(records[index]).start+5;clamp()}
function limits(r){
  if([1,6].includes(o.key))return [r.start+1,r.start+9]
  if(o.key===2)return [r.start,r.start+9]
  return [0,r.steps.length]
}
function clamp(){
  const r=trace(records[o.index]),[a,b]=limits(r)
  o.at=Math.min(b,Math.max(a,o.at))
}
function button(id,label,fn,container){
  const b=document.createElement('button')
  b.id=id;b.innerHTML=label;el(container).append(b);click(id,fn)
}
for(let [k,i] of order.entries())button('tab'+i,'<small>0'+(k+1)+'</small>'+panels[i][1],()=>tab(i),'menu')
;['Input','Program','State','Receipt','Sign','Undo'].forEach((t,i)=>button('dep'+i,t,()=>o.flow=i,'deps'))
function refreshPath(r){
  const [a,b]=limits(r),sig=[o.index,o.reverse,a,b].join(',')
  if(el('pathbuttons').dataset.sig!==sig){
    el('pathbuttons').dataset.sig=sig
    el('pathbuttons').innerHTML=''
    for(let j=a;j<=b;j++){
      const s=r.steps[j-1],gate=s&&s.kind==='Gate',label=gate?names[s.l]:j===0?'0':j
      button('turn'+j,label,()=>o.at=j,'pathbuttons')
      const node=el('turn'+j)
      node.className=gate?(s.q?'hit':'refuse'):(s&&s.kind.includes('rep')?'prep':'')
      node.title=j===0?'Initial roster':'Step '+j+' · '+fmtstep(s)+' · '+coord(s.i)+' → '+coord(s.j)
      node.setAttribute('aria-label',node.title)
    }
  }
  for(let i=a;i<=b;i++)mark(el('turn'+i),i===o.at)
}
function paint(){
  const {r}=current(o),v=draw(o), [lo,hi]=limits(r),time=[0,1,2,3,6].includes(o.key)
  for(let key of ['title','sub','note'])el(key).textContent=v[key]
  el('fig').innerHTML=v.joined;el('status').textContent=v.summary
  for(let i of order) mark(el('tab'+i),i===o.key)
  el('choose').hidden=[5,7].includes(o.key)
  for(let k of ['navrow','turns','key'])el(k).hidden=!time
  el('counter').hidden=o.key!==5;el('deps').hidden=o.key!==7
  for(let i=0;i<6;i++)mark(el('dep'+i),i===o.flow)
  el('family').value=r.fixed;el('tag').value=r.tag
  const seeds=records.filter(p=>p[0]===r.tag&&p[3]===r.fixed).map(p=>p[1])
  if(el('seed').dataset.sig!==r.tag+r.fixed){
    el('seed').innerHTML=seeds.map(opt).join('');el('seed').dataset.sig=r.tag+r.fixed
  }
  el('seed').value=r.seed
  el('abc').parentElement.hidden=o.key===4
  el('abc').parentElement.style.display=o.key===4?'none':''
  mark(el('abc'),!o.reverse);mark(el('cba'),o.reverse)
  el('shift').value=o.z
  el('step').min=lo;el('step').max=hi;el('step').value=o.at
  el('progress').textContent=o.at+' / '+r.steps.length
  el('prev').disabled=o.at===lo;el('next').disabled=o.at===hi
  el('open').hidden=lo>0;el('closed').hidden=lo>0
  if(time){
    const s=r.steps[o.at-1]
    el('key').innerHTML='<b>'+(o.at===0?'Ready':fmtstep(s)+' · '+coord(s.i)+' → '+coord(s.j))+'</b><span>'+
    (lo===0?'Numbers mark setup and undo. ':'')+'Letters mark gate requests. E is the refused axis.</span>'
    refreshPath(r)
  }
}
change('family',n=>{
  const [tag,seed]=records[o.index],k=find(tag,seed,+n)
  updateIndex(k<0?records.findIndex(x=>x[0]===tag&&x[3]===+n):k)
})
change('tag',t=>{const [,seed,,fixed]=records[o.index];updateIndex(find(t,seed,fixed))})
change('seed',n=>{let [t,,,fixed]=records[o.index];updateIndex(find(t,+n,fixed))})
click('abc',()=>o.reverse=false);click('cba',()=>o.reverse=true)
click('shortcut',()=>updateIndex(find('E',36,1)));click('except',()=>updateIndex(find('E',191)))
click('longest',()=>updateIndex(records.findIndex(x=>x[0]==='U'&&!x[3]&&x[2].length===10)))
click('prev',()=>o.at--);click('next',()=>o.at++)
click('open',()=>o.at=records[o.index][2].length)
click('refusal',()=>o.at=trace(records[o.index]).start+5)
click('closed',()=>o.at=trace(records[o.index]).steps.length)
el('step').oninput=e=>{o.at=+e.target.value;paint()}
el('shift').innerHTML=shifted.map(s=>opt(s.z)).join('')
change('shift',z=>o.z=+z)
click('honest',()=>o.z=0);click('false',()=>o.z=63);click('failed',()=>o.z=9)
click('reset',()=>o=defaults());click('continue',()=>tab(order[(order.indexOf(o.key)+1)%order.length]))
paint()
