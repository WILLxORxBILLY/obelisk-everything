const $=id=>document.getElementById(id),options=(items,value,lab)=>each(items,(t,i)=>'<option value="'+value(t,i)+'">'+lab(t,i)+'</option>'),
 byIndex=(t,i)=>i,same=t=>t,click=(id,f)=>$(id).onclick=()=>{f();paint()},
 change=(id,f)=>$(id).onchange=()=>{f($(id).value);paint()},
 button=(id,t,s='')=>'<button id="'+id+'" '+s+'>'+t+'</button>',
 show=(id,v)=>$(id).hidden=!v
let o=defaults()
$('menu').innerHTML=each(panels,([,label],i)=>button('tab'+i,'<small>0'+(i+1)+'</small>'+label))
$('attack').innerHTML=options(trials,byIndex,same)
$('history').innerHTML=options(histories,t=>t.w,t=>wordOf(t)+'  '+signed(t.sig))
$('fault').innerHTML=options(faultNames,byIndex,same)
$('grade').innerHTML=options(codes,l=>l[0].grade,l=>l[0].grade)
const cuts={'Original':0,'Install':7,'E':14,'Read':20,'Pop':22,'Finish':38}
$('goto').innerHTML=each(Object.keys(cuts),s=>button('go'+s,s))
function goto(i){
  let d=defaults(i)
  if(i===1||i===7)d.at=o.at
  o={...d,tag:o.tag,history:o.history,fault:o.fault,attack:o.attack}
}
function jump(j){
  o.at=j;o.pick=null
  if(o.key===0&&!(j>=10&&j<=18||j>=22&&j<=30))o.key=1
}
function paint(){
  const q=draw(o),{r,n}=current(o),gate=o.key===0,
  memory=[2,3].includes(o.key)
  for(let x of ['title','sub','note'])$(x).textContent=q[x]
  $('fig').innerHTML=q.joined;$('status').textContent=q.summary
  order.forEach(i=>$('tab'+i).setAttribute('aria-pressed',i===o.key))
  $('tag').value=o.tag;$('history').value=o.history
  $('fault').value=o.fault;$('attack').value=o.attack
  show('frames',[1,7].includes(o.key));show('calls',gate)
  show('lookup',memory);show('challenge',o.key===4)
  $("joint").style.display=o.key===3?"inline":"none";$("joint").setAttribute("aria-pressed",!!o.expanded)
  show('choose',!memory)
  $('fault').parentElement.hidden=![1,5,6].includes(o.key)
  $('fault').parentElement.style.display=[1,5,6].includes(o.key)?'flex':'none'
  $('progress').textContent=' '+o.at+' / '+r.steps.length
  $('step').value=o.at;$('prev').disabled=!o.at;$('next').disabled=o.at===38
  if(memory){
    for(let el of [$("grade").parentElement,$("code").parentElement,$("pop"),$("terminal"),$("decoded")])el.style.display=o.expanded?"none":""
    $('grade').value=n.grade
    $('code').innerHTML=options(byGrade[n.grade],t=>t.code,t=>t.code)
    $('code').value=n.code;$('pop').disabled=!n.id
    $('decoded').textContent='Prefix   '+(path(n)||'∅')
  }
  if(gate){
    $('calls').innerHTML=each([...r.gate,...r.undo],(s,i)=>{
      let k=i<9?10+i:i+13
      return button('call'+k,(i<9?'→ ':'← ')+names[s.l],'class="'+(s.hit?'hit':'miss')+'" aria-pressed="'+(o.at===k)+'" title="'+s.label+'"')
    })
    for(let i=0;i<9;i++)for(let j of [10+i,22+i])click('call'+j,()=>jump(j))
  }
}
click("joint",()=>{o.expanded^=1;o.pick=null;o.at=18})
click('pop',()=>{let n=current(o).n;o.pick=incoming(n.grade,n.code).source.id})
click('terminal',()=>{o.pick=null;o.at=18})
click('reset',()=>{o=defaults()})
click('continue',()=>goto((o.key+1)%8))
click('abc',()=>{o.history=first;o.pick=null})
click('cba',()=>{o.history=otherRoute;o.pick=null})
click('prev',()=>jump(o.at-1));click('next',()=>jump(o.at+1))
for(let k in cuts)click('go'+k,()=>jump(cuts[k]))
order.forEach(i=>click('tab'+i,()=>goto(i)))
change('grade',k=>{o.pick=byGrade[k][0].id})
change('code',k=>{o.pick=findNode(+$('grade').value,+k).id})
for(let k of ['tag','history','fault','attack'])change(k,v=>{o[k]=['fault','attack'].includes(k)?+v:v;o.pick=null})
$('step').oninput=()=>{jump(+$('step').value);paint()}
paint()
