function model(d) {
  const g=d.g, W=g.vertices, E=g.edges, F=g.frames, U=(1<<24)-1, menu=[];
  const adj=W.map(()=>[]), map=new Map;
  for(const e of E)if([1,3].includes(e.raw.length)){
    adj[e.x].push(e.id);adj[e.y].push(e.id);
    map.set(e.x*81+e.y,e.id);map.set(e.y*81+e.x,e.id)
  }
  const options=Array.from({length:27},(_,i)=>[Math.floor(i/9),Math.floor(i/3)%3,i%3]);
  function check(ok){if(!ok)throw Error('Inconsistent evidence')}
  const repeat=x=>x*65793
  const other=(i,e)=>{check(e.x===i||e.y===i);return e.x===i?e.y:e.x}
  function action(e,c,key='raw'){
    check(c.length===3&&c.every(i=>Number.isInteger(i)&&i>=0&&i<e[key].length))
    return c.reduce((v,j,i)=>v^(e[key][j]<<(8*i)),0)
  }
  function rank(vals){
    const pivots=new Map()
    for(let x of vals)while(x){let i=31-Math.clz32(x);if(!pivots.has(i)){pivots.set(i,x);break}x^=pivots.get(i)}
    return pivots.size
  }
  class Travel{
    constructor(){this.src=0;this.v=0;this.bound=0;this.fresh=0;this.hist=[];this.saved=new Map;this.work=0}
    append(id,c){
      let e=E[id],from=this.v,to=other(this.v,e),q=c.slice(),newKey=e.raw.length===3&&!this.saved.has(id)
      check([1,3].includes(e.raw.length));let proposed=action(e,q);
      if(newKey)this.saved.set(id,q)
      let bound=this.saved.get(id)||q
      this.bound^=action(e,bound);this.fresh^=proposed;this.v=to
      this.hist.push({id,from,to,q,bound,newKey});this.work+=6
    }
    undo(){
      check(this.hist.length>0)
      let h=this.hist.pop(),e=E[h.id]
      check(h.to===this.v);this.v=other(this.v,e)
      this.bound^=action(e,h.bound);this.fresh^=action(e,h.q)
      if(h.newKey)this.saved.delete(h.id)
      this.work+=6;return h
    }
    relative(r){return r^repeat(F[this.v]^F[this.src])}
  }
  const path=(v,label)=>({label,vertices:v,steps:v.slice(1).map((y,i)=>({id:map.get(v[i]*81+y),c:[0,0,0]}))})
  for(const w of [...d.a.witnesses].sort((a,b)=>a.bit-b.bit))
    menu.push({label:'Return only bit '+w.bit,vertices:w.route,steps:w.edges.map((id,i)=>({id,c:w.choices[i]}))})
  d.examples.forEach((x,j)=>menu.push(path(x.vertices,['Route via 0001','Route via 2222','Complement triangle'][j])))
  menu.push(path([0,40,80,0,40,80,0],'Triangle twice'))
  d.defects.forEach((x,j)=>menu.push(path(x.vertices.concat(0),'Separating pentagon '+(j+1))))
  function test(id,c,level){
    const e=E[id],out=new Map
    check(e.raw.length===3)
    const keep=options.filter(q=>level==='all'||(level==='a'?q[0]===c[0]:q.every((v,j)=>v===c[j])))
    for(let q of keep)for(let r of options){
      const mask=action(e,q)^action(e,r)
      let rec=out.get(mask)||{mask,same:0,fresh:0,pair:q.join('')+' → '+r.join('')}
      rec.fresh++
      if(q.every((v,i)=>v===r[i]))rec.same++
      out.set(mask,rec)
    }
    return {n:keep.length,rows:[...out.values()].sort((a,b)=>a.mask-b.mask)}
  }
  function active(sub){
    let cols=[U];for(let i=0;i<4;i++)if(sub&(1<<i))for(let id of d.a.links[i])for(let q of options)cols.push(action(E[id],q,'norm'))
    return rank(cols)
  }
  function policy(i){
    let p=d.a.policy_path[i]
    return rank([U,...d.a.policy_order.map((id,j)=>action(E[id],p.choices[j],'norm'))])
  }
  const touch=(a,j,x)=>Number(a<=x&&x<a+j)
  function interval(u,v,x){
    const rows=[0,1,2].map(k=>{
      const l=touch(x,k,x),r=touch(x-1,k,x);
      return {k,l,r,a:(touch(x,u,x)^l)===1,b:(touch(x,v,x)^r)===0}
    })
    return {rows,retained:rows.filter(z=>z.a&&z.b).map(z=>z.k),fresh:rows.filter(z=>z.a).length*rows.filter(z=>z.b).length}
  }
  function closed(k){
    let z=new Travel(),vals=[];z.src=z.v=1
    for(let id of [23,105,5,0]){
      z.append(id,[id===23?k:0,0,0]);vals.push(z.bound)
    }
    check(z.v===1)
    const mask=z.bound
    while(z.hist.length)z.undo()
    check(z.v===1&&!z.saved.size&&!z.bound&&!z.fresh&&z.work===48)
    return {vals,mask,back:z.bound}
  }
  return {closed,W,E,F,U,adj,options,other,action,rank,Travel,menu,test,active,policy,interval}
}
if(typeof module!=='undefined')module.exports={model}
if(typeof document!=='undefined'){
const M=model(D),{W,E,adj,other,options,Travel,menu}=M
const $=s=>document.getElementById(s),put=(s,t)=>$(s).textContent=t,html=(s,t)=>$(s).innerHTML=t
const hex=x=>x.toString(16).toUpperCase().padStart(6,'0'),add=(el,t,v)=>$(el).add(new Option(t,v))
const comma=n=>n.toLocaleString('en-US'),tr=a=>'<tr>'+a.map(x=>'<td>'+x+'</td>').join('')+'</tr>'
const trim=s=>s.join(''), link=e=>W[e.x]+' ↔ '+W[e.y]+' · '+e.id
const row=(tag,x)=>'<span>'+tag+'</span><div class="strip">'+Array.from({length:8},(_,i)=>'<span class="'+(x>>i&1?'on':'')+'">'+(x>>i&1)+'</span>').join('')+'</div>'
const grid=x=>['A','B','C'].map((t,i)=>row(t,x>>(8*i))).join('')
const bar=(n,full)=>'<div class="rank"><span style="width:'+100*n/full+'%"></span></div>'
let w,plan=[],j=0
function draw(){
 let route='<span class="vertex">0000</span>',table=tr([0,'0000','–','–','–','000000','000000']),f=0,r=0,optional=0
 for(let [i,t] of w.hist.entries()){
   let e=E[t.id];f^=M.action(e,t.bound);r^=M.action(e,t.q)
   let opt=e.raw.length===3;optional+=+opt
   route+='<span class="edge '+(opt?'edit':'')+'">→ '+(opt?trim(t.q):'•')+' →</span><span class="vertex">'+W[t.to]+'</span>'
   table+=tr([i+1,W[t.to],t.id,opt?trim(t.bound):'only',opt?trim(t.q):'only',hex(f),hex(r)])
 }
 html('route',route);html('log',table);$('log').closest('.history').scrollTop=1e8
 put('cost',w.hist.length+' steps retained · '+w.work+' elementary actions issued since reset')
 put('fixed',hex(w.bound));put('fresh',hex(w.fresh))
 html('fixedBits',grid(w.bound));html('freshBits',grid(w.fresh))
 put('fixedNorm','In local frame  '+hex(w.relative(w.bound)));put('freshNorm','In local frame  '+hex(w.relative(w.fresh)))
 let change=w.bound^w.fresh
 let text=change?'Different final bits: '+[...Array(24).keys()].filter(i=>change>>i&1).join(', ')+'. ':'Final registers agree. '
 text+=w.saved.size+' stored optional bindings across '+optional+' optional traversals. For this word path, the two choice counts before conditioning are 27^'+w.saved.size+' and 27^'+optional+'.'
 put('impact',text)
 $('undo').disabled=$('back').disabled=w.hist.length===0;$('next').disabled=j>=plan.length
 $('link').replaceChildren()
 for(let id of [...adj[w.v]].sort((a,b)=>E[b].raw.length-E[a].raw.length||a-b)){
   let e=E[id];add('link',W[other(w.v,e)]+' · '+(e.raw.length===1?'unique':'27 choices')+' · '+e.id,id)
 }
 if(w.hist.length)$('link').value=w.hist.at(-1).id
 prepare()
}
function prepare(){
 const e=E[+$('link').value],opt=e.raw.length===3
 $('trits').replaceChildren()
 if(opt)for(let i=0;i<3;i++){
   const l=document.createElement('label'),s=document.createElement('select')
   l.textContent='ABC'[i]+' ';s.id='trit'+i
   e.raw.forEach((x,t)=>s.add(new Option(t,t)))
   if(w.saved.has(e.id))s.value=w.saved.get(e.id)[i]
   l.append(s);$('trits').append(l)
 }
 const label=w.saved.has(e.id)?'Saved choice '+trim(w.saved.get(e.id)):'No stored choice'
 put('available','Link '+e.id+' · masks in index order (hex) '+e.raw.map(x=>hex(x).slice(-2)).join(', ')+(opt?' · '+label:''))
}
function load(run=true){
 w=new Travel();plan=menu[+$('preset').value].steps;j=0
 if(run)while(j<plan.length){let q=plan[j++];w.append(q.id,q.c)}
 draw()
}
function append(id,c){w.append(id,c);plan=[];j=0;draw()}
menu.forEach((z,i)=>add('preset',z.label,i))
$('link').onchange=prepare
$('preset').onchange=()=>load(true);$('load').onclick=()=>load(true);$('start').onclick=()=>load(false)
$('next').onclick=()=>{let q=plan[j++];w.append(q.id,q.c);draw()}
$('undo').onclick=()=>{w.undo();if(j>0)j--;draw()}
$('clear').onclick=()=>{w=new Travel();plan=[];j=0;draw()}
$('move').onclick=()=>{let id=+$('link').value;append(id,[0,1,2].map(i=>E[id].raw.length===1?0:+$('trit'+i).value))}
$('back').onclick=()=>{let h=w.hist.at(-1);append(h.id,h.q)}
load()
D.a.policy_order.forEach(i=>add('testEdge',link(E[i]),i));$('testEdge').value=166
options.forEach(q=>add('first',trim(q),trim(q)));$('first').value='222'
function condition(){
 const id=+$('testEdge').value,choice=$('first').value.split('').map(Number),level=$('obs').value
 $('first').disabled=level==='all'
 const {n,rows}=M.test(id,choice,level),e=E[id]
 let desc=level==='all'?'Unrestricted':level==='a'?'A = '+choice[0]:'All = '+trim(choice)
 put('evidence',desc+' · '+n+' surviving first matchings · masks '+e.raw.map(x=>hex(x).slice(-2)).join(', '))
 put('reused',n+' histories · 1 register value')
 put('drawn',(27*n)+' histories · '+rows.length+' register values')
 html('dist',rows.map(v=>tr([hex(v.mask),v.same,v.fresh,v.pair])).join(''))
}
for(let i of ['first','testEdge','obs'])$(i).onchange=condition;condition()
html('levels',D.levels.map(a=>tr([...a.slice(0,4).map(comma),a[4]+' / 322'+bar(a[4],322)])).join(''))
D.defects.forEach((r,i)=>add('pent',r.vertices.map(j=>W[j]).concat('0000').join(' → '),i))
function separation(){
 let q=menu[28+(+$('pent').value)]
 const shifts=D.alts.map(alt=>q.steps.reduce((v,e)=>v^Number(alt.includes(e.id)),0))
 put('separation','Change in return sign for alternatives A B C   ·   '+shifts.join('   '))
}
$('pent').onchange=separation;$('tryPent').onclick=()=>{$('preset').value=28+(+$('pent').value);load();$('walk').scrollIntoView()}
separation()
html('families',D.a.links.map((arr,i)=>'<label><input type="checkbox" id="family'+i+'" checked>Letter '+(i+1)+' ('+arr.length+')</label>').join(''))
function families(){
 let mask=[0,1,2,3].reduce((z,i)=>z|(+($('family'+i).checked)<<i),0),p=D.a.profiles[mask],n=M.active(mask)
 html('ranks','Fresh rank <b>'+n+' / 24</b>'+bar(n,24)+'<p>Fixed policy extremes <strong>'+p.fixed.join(' to ')+'</strong></p>Fresh lift has '+comma(81*2**n)+' possible (word, register) pairs.')
}
$('families').onchange=families;families()
function policy(){
 let i=+$('policy').value,n=M.policy(i);put('idx',i)
 html('fixedRank','Closed displacement rank <b>'+n+' / 24</b>'+bar(n,24)+'<p>'+comma(2**n)+' distinct returns at 0000.</p>')
}
$('policy').oninput=policy;policy()
function stops(){
 const x=+$('site').value,u=+$('u').value,v=+$('v').value;put('pos',x)
 const {rows,retained,fresh}=M.interval(u,v,x)
 put('firstProbe','Place u and k at origin '+x+'. At site '+x+', require '+u+' XOR [k ≥ 1] = 1.')
 put('secondProbe','Place v at origin '+x+' and k at '+(x-1)+'. At site '+x+', require '+v+' XOR [k ≥ 2] = 0.')
 const zero=M.closed(0).mask
 html('wires',rows.map(z=>{
   let c=M.closed(z.k),delta=c.mask^zero
   return tr([z.k,...c.vals.map(hex),(delta>>6)&1,(delta>>7)&1,hex(c.back)]).replace('<tr>',z.a&&z.b?'<tr class="hot">':'<tr>')
 }).join(''))
 let yn=b=>b?'yes':'no'
 html('truth',rows.map(z=>tr([z.k,z.l,z.r,yn(z.a),yn(z.b),yn(z.a&&z.b)]).replace('<tr>',z.a&&z.b?'<tr class="hot">':'<tr>')).join(''))
 put('retained',(retained.length?'Exactly one extension, k = '+retained[0]+'.':'No legal extension. The forbidden pair would require bits 0 and 1.')+' Using new independent edge stops on the two probes gives '+fresh+' surviving pair'+(fresh===1?'':'s')+'.')
}
$('u').onchange=$('v').onchange=$('site').oninput=stops;stops()
}
