
const $=id=>document.getElementById(id)
const btn=(id,name,value,cls='')=>`<button class="${cls}" id="${id}" aria-pressed="${!!value}">${name}</button>`
const bin=x=>x.toString(2).padStart(2,'0')
const cells=(row,tag='td')=>'<tr>'+row.map(x=>`<${tag}>${x}</${tag}>`).join('')+'</tr>'
const head=(...row)=>cells(row,'th')
const bits=n=>(n-1n).toString(2).length
const price=(id,k,N,C)=>cells([id,k,fmt(N),bits(N),fmt(C),bits(C)])
let cfg,idx,mask
function preset(name){
 cfg=fixture(name,+$('copies').value);idx=0;mask=1;render()
}
function render(){
 const n=cfg.length,c=cfg[idx],z=solve(DATA,cfg,mask)
 const {input,output}=wire(cfg,z)
 $('ilabel').textContent='Input · '+input.length+' bits'
 $('olabel').textContent='Output · '+output.length+' bits'
 $('ibits').textContent=input
 $('obits').textContent=output
 $('cells').innerHTML=range(n).map(i=>btn('cell'+i,'Gate '+(i+1),i===idx)).join('')
 $('gate').textContent='Gate '+(idx+1)+' taps'
 $('taps').innerHTML=DATA.taps.map(([t,label],i)=>btn('t'+i,t+' · '+label,bit(c.t,i))).join('')
 $('phases').innerHTML=range(10).map(i=>btn('s'+i,i,bit(c.s,i))).join('')
 $('asks').innerHTML='<span class="label">Request XOR</span>'+range(n).map(i=>btn('q'+i,'q'+(i+1),bit(mask,i))).join('')
 const picks=z.groups.map((g,j)=>g.some(i=>bit(mask,i))?'B'+(j+1):'').filter(Boolean)
 const expr=picks.join(' ⊕ ')||'0'
 const text=z.route?'Collision. Complete the touched groups to recover '+expr+'.':'Forced by the readings. Your request equals '+expr+'.'
 $('verdict').textContent=text
 $('verdict').className=z.route?'warn':''
 $('fig').innerHTML=plate(DATA,cfg,mask,idx)
 if(z.route){
  const value=k=>z.examples.reduce((r,u,i)=>r^(bit(mask,i)&u[k].q),0)
  $('proof').innerHTML=`<div class="k">Collision certificate</div><h2>One record gives two answers</h2>
    <div class="audit">Left request = <b>${value('a')}</b> &nbsp; Right request = <b>${value('b')}</b> &nbsp; Both terminal signs = <b>${z.p}</b></div>
    <div class="scroll" tabindex="0"><table>${head('Gate','Left','q','Right','q','Taps','Checkpoints','Exit δ')}
    ${z.examples.map(({a,b,obs,end},i)=>cells([(i+1)+(bit(mask,i)?' ✓':''),'<code>'+a.word+'</code>',a.q,'<code>'+b.word+'</code>',b.q,obs[0]||'—',obs[1]||'—',end])).join('')}</table></div>
    <small>✓ marks requested gates. Both records agree on the tap and checkpoint columns, in button order. A dash indicates no reading of that kind.</small>`
 }else $('proof').innerHTML=`<div class="k">Certificate</div><h2>${expr}</h2><p>No path agrees at both ends and changes the requested XOR. Each complete group contributes its recovered parity. The empty request always gives zero.</p>`
 $('repeat').oninput=()=>{
  const r=Number($('repeat').value)
  $('curve').innerHTML=scaling(z,r)
  $('total').textContent=r+' panels · '+(r*n)+' gates'
 }
 $('repeat').oninput()
 $('prices').innerHTML=head('Gates','k','N = 2·3ᵏ − 2ᵏ','bits','C = max(6ᵏ, 8ᵏ/2)','bits')+z.groups.map(g=>{
  const k=BigInt(g.length),a=6n**k,b=8n**k/2n
  return price(g.map(i=>i+1).join(', '),k,2n*3n**k-2n**k,a>b?a:b)
 }).join('')+price('<strong>Joint</strong>',n,z.N,z.C)
 $('complete').onclick=()=>{for(const g of z.groups)if(g.some(i=>bit(mask,i)))for(const i of g)mask|=1<<i;render()}
}
function lookup(x,y){
 $('matrix').innerHTML=head('x ∖ y',...range(4).map(bin))+range(4).map(i=>cells([bin(i),...range(4).map(j=>btn('m'+i+j,DATA.table[i][j]+' · '+DATA.weights[i][j],i===x&&j===y,DATA.table[i][j]?'high':''))])).join('')
 const ws=DATA.words.filter(w=>w.x===x&&w.y===y)
 $('lookup').innerHTML=`<h3>x = ${bin(x)}, y = ${bin(y)}</h3>Sign bit ${ws[0].q} from ${ws.length} histories<p class="tokens">${ws.map(w=>w.word).join(' &nbsp; ')}</p><small>Early taps 2 · AB and 3 · AC<br>Late taps 6 · AC and 7 · AB</small>`
}
document.addEventListener('click',ev=>{
 const id=ev.target.id
 if(!id||!/^((cell|[tsq])\d|m\d\d)$/.test(id))return
 const i=Number(id.slice(-1))
 if(id[0]==='m')lookup(Number(id[1]),i)
 else{
  if(id[0]==='c')idx=i
  else if(id[0]==='q')mask^=1<<i
  else cfg[idx][id[0]]^=1<<i
  render()
 }
 $(id).focus({preventScroll:true})
})
$('core').onclick=()=>{cfg[idx].t=106;render()}
$('clear').onclick=()=>{cfg[idx]={t:0,s:0};render()}
$('copies').innerHTML=range(8).map(i=>'<option>'+(i+1)+'</option>').join('')
$('copies').onchange=()=>preset('mixed')
for(const id of ['mixed','cuts','terminal','all'])$(id).onclick=()=>preset(id)
$('reset').onclick=()=>{$('copies').value=6;$('repeat').value=64;preset('mixed');lookup(3,3)}
$('reset').onclick()

