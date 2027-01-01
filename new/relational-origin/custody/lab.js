import {bench} from './model.js'
import data from './cases.json'
const $=s=>document.getElementById(s),txt=(i,t)=>$(i).textContent=t,html=(i,t)=>$(i).innerHTML=t
const name=['P0','P1','P2','P3','P4','P5','A','X','J','W'],sign=([x,b])=>(b?'−':'+')+x,join=(s)=>s.map(i=>name[i]).join(', ')||'None'
const titles={detour:'Witness detour · 5',equal:'Direct repetition · 5',one:'Direct hit · 1',relay:'Relay via J · 4',shift:'Shifted actor · 6',exchange:'Grade-only swap · 4',probe:'Hidden loop · E / U',prepare:'Prepare a guard · 3'}
const desc={
 detour:'W already contains the earlier product. At write 3, W supplies A’s signed value before the actor slot has acted.',
 equal:'Same duration as the detour. Here A supplies every write. A second hit restores a previously lost positive comparison with W.',
 one:'A multiplies X directly. The only comparison with W that changes is the one at X, from hit to silence.',
 relay:'J carries A to X. The endpoint agrees but the new W–J hit at write 2 violates persistent refusals.',
 shift:'The same cold actor changes A and X before contact. A writes directly in a different signed state. All refusals persist.',
 exchange:'Four writes recover the grades on the prepared case. The wrong witness sign exposes an incomplete restoration.',
 prepare:'Grade 100 acts on P0 before the hit. At cut 1 every possible writer has a cold neighbor. Cut 2 completes the hit. Undo at 3 needs a release, so a continuous refusal rule stops here.',
 probe:'P4 is 16. On E it has no cold neighbor. W first adjusts the other hot residents, allowing P4 to change W invisibly and undo it. On U a cold comparison exposes the write.'}
html('scene',Object.entries(titles).map(([v,t])=>`<option value="${v}">${t}</option>`).join(''))
let bank='E',cut=5,chosen=9,model=null,mode='iso',interval=null,limit=5
const kind=()=>$('scene').value, raw=()=>data[bank][kind()], prep=()=>+$('prep').value, dataAt=()=>({...raw(),cuts:raw().cuts[prep()]})
const yes=(s,t)=>`<div>${s}<b class="${t?'':'fail'}">${t?'Yes':'No'}</b></div>`, equal=(a,b)=>JSON.stringify(a)===JSON.stringify(b)
function stop(){clearInterval(interval);interval=null;txt('play','▶')}
function config(){
 const p=$('policy').selectedIndex,r=raw()
 let k=p===1?r.first-1:p===2?r.ops.findIndex(([,j])=>j===9):-1
 return k<0?r.ops.length:k
}
function layout(d){
 let s=new Set([6,7,9,...d.ops.flat()])
 return [6,7,9,8,4,0,1,2,3,5].filter(i=>s.has(i))
}
function plan(d){
 let arr=layout(d),H=80+arr.length*62,W=83+d.cuts.length*88
 let s=`<svg viewBox="0 0 ${W} ${H}" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="All signed states"><rect width="100%" height="100%" fill="#0d2232" rx="8"/>`
 const label=(x,y,t,c='#d5eeea',size=14)=>s+=`<text x="${x}" y="${y}" font-family="monospace" font-size="${size}" fill="${c}" text-anchor="middle">${t}</text>`
 for(let i=0;i<d.cuts.length;i++){
   let x=113+i*88,st=d.cuts[i]
   if(i===cut)s+=`<rect x="${x-41}" y="6" width="82" height="${H-12}" fill="#302e51" rx="6"/>`
   label(x,26,i?String(i):'IN')
   if(i)label(x,H-18,d.ops[i-1].map(k=>name[k]).join('→'),i>limit?'#e9a59c':'#bfdae3')
   arr.forEach((j,r)=>{
     const y=r*62+59,hot=st.path[j]&64
     if(i===0)label(31,y+5,name[j])
     s+=`<rect x="${x-36}" y="${y-18}" width="72" height="36" fill="${hot?'#6c3926':'#134450'}" rx="5"/>`
     label(x,y+6,sign(st.values[j]),hot?'#ffbf85':'#a3faed',16)
   })
 }
 html('plan',s+'</svg>')
}
function matrix(d){
 let s=d.cuts[cut],old=d.cuts[Math.max(0,cut-1)],zz='<span></span>',out='<span></span>'
 txt('matcut',bank+' / CUT '+cut)
 name.forEach(v=>zz+=`<span class="cell">${v}</span>`)
 function cls(i,j){
   let v=+s.gram[i][j],before=+old.gram[i][j]
   return (i===9||j===9)&&before!==v?v?'chosen':'loss':v?'positive':'silence'
 }
 for(let i=0;i<10;i++){
   zz+=`<span class="cell">${name[i]}</span>`
   for(let j=0;j<10;j++){
     zz+=`<button class="${cls(i,j)} ${i===chosen||j===chosen?'ring':''}" data-row="${i}" title="${name[i]} × ${name[j]} = ${s.gram[i][j]}" aria-label="Inspect ${name[i]} against ${name[j]}">${s.gram[i][j]}</button>`
   }
 }
 html('grid',zz);$('raster').style.gridTemplateColumns=`27px repeat(${d.cuts.length},1fr)`
 d.cuts.forEach((r,i)=>out+=`<span class="cell">${i}</span>`)
 for(let j=0;j<9;j++){
   out+=`<span class="cell">${name[j]}</span>`
   d.cuts.forEach((r,i)=>{
     let v=r.row[j],changed=i&&v!==d.cuts[i-1].row[j]
     let cl=changed?v?'chosen':'loss':v?'positive':'silence'
     out+=`<button class="${cl} ${i===cut?'ring':''}" data-time="${i}" data-who="${j}" aria-label="Cut ${i}, ${name[j]}, comparison ${v}">${v}</button>`
   })
 }
 html('raster',out)
 txt('rowname',name[chosen]+'   /   '+sign(s.values[chosen]))
 const indices=a=>a.flatMap((v,i)=>v?[i]:[])
 let cold=indices(s.row.map(x=>!x))
 txt('desc',chosen===9?'Currently silent to W — '+join(cold)+'.':'Hits '+join(indices(s.gram[chosen].split('').map(Number)))+'. Cold neighbors — '+join(cold.filter(i=>+s.gram[chosen][i]))+'.')
 txt('blind',s.blind.length?'With persistent refusals from this cut, only W and '+join(s.blind)+' can feed W. Each listed writer hits W and misses every cold resident.':'With persistent refusals from this cut, only W can feed itself. Every possible writer hits a cold resident. Even a relay cannot bypass them.')
}
function status(d){
 const ops=d.ops.slice(0,cut),s=d.cuts[cut],g=data[bank].one.cuts[prep()][1],p=ops.at(-1),v=d.cuts[cut-1],blocked=cut===limit&&limit<d.ops.length
 txt('where',blocked?'Stopped before write '+(cut+1):cut===d.ops.length?'Completed test':'Selected cut  /  '+cut)
 txt('action',blocked?'Write refused':p?p.map(i=>name[i]).join('  →  '):'Initial bank')
 const msg=blocked?($('policy').selectedIndex===1?'Would turn silence into a hit at '+join(d.promote[cut])+'.':'Would alter the protected W.'):''
 let info=p?`${name[p[1]]} changes from ${sign(v.values[p[1]])} to ${sign(s.values[p[1]])} using ${sign(v.values[p[0]])}. `+(d.promote[cut-1].length?'New hit at '+join(d.promote[cut-1])+'.':'No new hit at W.'):'W was opened as the product XA. The actor and target both hit it. The sign preparation is shown below.'
 txt('comment',msg||info)
 let path=!!(s.path[7]&64),used=ops.some(([i])=>i===6)
 html('metrics',yes('A slot acted',used)+yes('A input reached X',path)+yes('Direct A → X',ops.some(([i,j])=>i===6&&j===7))+yes('W held throughout',!ops.some(([,j])=>j===9))+yes('Signed bank matches goal',equal(s.values,g.values)))
 txt('parity',name.filter((x,i)=>s.coeff[7]>>i&1).join(' ⊕ '))
 txt('explain',s.coeff[7]&64?'A contributes with odd parity.':path?'A reaches X but its contributions cancel.':'No path from the current A input.')
 txt('caption',desc[kind()]);txt('jump','Next experiment →')
 for(let f of [0,1]){
   let v=raw().cuts[f].at(-1),g=data[bank].one.cuts[f][1]
   html(f?'od':'ev',`<div class="pair"><em>X ${sign(v.values[7])} / W ${sign(v.values[9])}</em><span>Goal X ${sign(g.values[7])}</span><b class="${raw().ok[f]?'pass':'fail'}">${raw().ok[f]?'Match':'Mismatch'}</b></div>`)
 }
 txt('counter',raw().ok.every(Boolean)?'The full signed bank agrees on both preparations. Agreement alone does not prove continuous protection.':'At least one legal input separates the proposed word from the direct hit.')
}
function show(n,reset=false){
 const d=dataAt();limit=config();cut=Math.min(limit,Math.max(0,n))
 $('cut').max=limit;$('cut').value=cut;txt('count',cut+' / '+d.ops.length)
 $('prev').disabled=cut===0;$('next').disabled=cut===limit;$('play').disabled=limit===0
 document.querySelectorAll('[data-bank]').forEach(b=>b.classList.toggle('active',b.dataset.bank===bank))
 let is3=mode==='iso'
 for(const q of ['space','overlay'])$(q).style.display=is3?'block':'none'
 $('plan').style.display=is3?'none':'block'
 $('iso').classList.toggle('active',is3);$('flat').classList.toggle('active',!is3)
 txt('modelabel',(is3?'ASSEMBLY':'SECTION')+' / '+bank+' '+String(cut).padStart(2,'0'));txt('hint',is3?'Drag to orbit · pick a socket':'Signed grades · all proposed cuts')
 matrix(d);status(d);plan(d)
 if(is3)model.build(d,cut,layout(d),name,sign,reset)
}
function refresh(){stop();chosen=9;show(config(),true)}
try{if(!location.search.includes('flat'))model=bench((n,j)=>{stop();chosen=j;show(n)})}catch(e){console.warn('2D fallback',e)}
if(!model){mode='flat';$('iso').disabled=true}
for(let id of ['scene','policy','prep'])$(id).onchange=refresh
for(let b of document.querySelectorAll('[data-bank]'))b.onclick=()=>{bank=b.dataset.bank;refresh()}
$('cut').oninput=()=>{stop();show(+$('cut').value)}
function step(i){stop();show(cut+i)}
$('prev').onclick=()=>step(-1);$('next').onclick=()=>step(1)
$('play').onclick=()=>{
 if(interval){stop();return}
 if(cut===limit)show(0)
 txt('play','Ⅱ');interval=setInterval(()=>{show(cut+1);if(cut>=limit)stop()},1200)
}
$('grid').onclick=e=>{if(e.target.dataset.row){chosen=+e.target.dataset.row;matrix(dataAt())}}
$('raster').onclick=e=>{if(e.target.dataset.time){stop();chosen=+e.target.dataset.who;show(+e.target.dataset.time)}}
$('iso').onclick=()=>{mode='iso';show(cut,true)}
$('flat').onclick=()=>{mode='flat';show(cut)}
$('reset').onclick=()=>show(cut,true)
$('jump').onclick=()=>{$('scene').selectedIndex=($('scene').selectedIndex+1)%8;refresh()}
$('loop').onclick=()=>{bank='E';$('scene').value='probe';$('policy').selectedIndex=1;refresh();show(4);$('bench').scrollIntoView()}
$('save').onclick=()=>{
 let a=document.createElement('a'),three=mode==='iso'
 a.download='Witness-'+bank+'-'+kind()+'-'+cut+(three?'.png':'.svg')
 if(three){
   const cv=document.createElement('canvas'),src=$('space')
   const k=src.width/src.clientWidth
   cv.width=src.width;cv.height=src.height;const ctx=cv.getContext('2d')
   ctx.fillStyle='#0e2231';ctx.fillRect(0,0,cv.width,cv.height);ctx.drawImage(src,0,0);ctx.scale(k,k)
   ctx.font='13px IBM';ctx.textAlign='center'
   for(let z of $('overlay').children)if(z.style.display!=='none'){
     const x=parseFloat(z.style.left),y=parseFloat(z.style.top)
     ctx.fillStyle='#0b1e2f';ctx.fillRect(x-23,y-11,46,22);ctx.fillStyle='#e1f4f0';ctx.fillText(z.textContent,x,y+4)
   }
   ctx.font='11px IBM';ctx.textAlign='left';ctx.fillStyle='#fff';ctx.fillText('OBELISK   /   '+titles[kind()]+'   /   cut '+cut+'   /   '+bank+'   /   '+(prep()?'odd':'even'),12,22)
   ctx.fillText('Orange = path from current A',12,src.clientHeight-12);a.href=cv.toDataURL()
 }else a.href='data:image/svg+xml;charset=utf-8,'+encodeURIComponent($('plan').innerHTML)
 a.click()
}
document.addEventListener('keydown',e=>{
 if(!['INPUT','SELECT'].includes(e.target.tagName)&&['ArrowLeft','ArrowRight'].includes(e.key)){e.preventDefault();step(e.key==='ArrowRight'?1:-1)}
})
window.atlas={select:(b,s,p,k,i)=>{bank=b;$('scene').value=s;$('prep').value=p;$('policy').selectedIndex=k;stop();show(i??config(),true)},view:(a,z)=>model.view(a,z),status:()=>({cut,limit,mode,s:dataAt().cuts[cut]}),show}
refresh()
