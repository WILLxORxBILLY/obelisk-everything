const $=s=>document.querySelector(s),tbody=$('#rank tbody'),rows=[...tbody.rows]
function filter(){
let n=0
for(let r of rows){
r.hidden=!r.textContent.toLowerCase().includes($('#find').value.toLowerCase())||!r.cells[11].textContent.startsWith($('#wave').value)
if(!r.hidden)n++
}
$('#count').textContent=n+' / '+rows.length
}
let last=-1,dir=1
function sortRows(i){dir=i===last?-dir:1;last=i
const val=r=>r.cells[i].textContent.trim()
rows.sort((a,b)=>dir*([0,3,4,5,6,7,8,9].includes(i)?Number(val(a))-Number(val(b)):val(a).localeCompare(val(b))))
tbody.replaceChildren(...rows)}
Array.from($('#rank thead').rows[0].cells).forEach((el,i)=>{el.tabIndex=0;el.onclick=()=>sortRows(i);el.onkeydown=e=>{if(e.key==='Enter')el.click()}})
$('#find').oninput=$('#wave').onchange=filter
$('#clear').onclick=()=>{$('#find').value=$('#wave').value='';last=-1;sortRows(0);filter()}
filter()
function lookup(){
const choice=$('#scope').selectedIndex,text=$('#needle').value.toLowerCase(),set=bank[choice===3?1:0].filter(r=>(choice!==1||r.shortlist==='True')&&(choice!==2||r.manuscript==='True')&&Object.values(r).join(' ').toLowerCase().includes(text))
$('#hits').replaceChildren()
$('#found').textContent=set.length+' records'
for(let r of set){
 const d=document.createElement('details'),s=document.createElement('summary')
 s.textContent=r.id+' · '+r.title+'  /  '+(r['final bucket']==='A'?'Archive':'W'+r['final bucket'])
 d.append(s);$('#hits').append(d)
 for(let k of ['current action','statement','original caveat','scope','register evidence','status','second review','route','file','source','line']){
 if(!r[k])continue
 let p=document.createElement('p'),b=document.createElement('strong')
 b.textContent=k.toUpperCase()+'   ';p.append(b,r[k]);d.append(p)}
 if(r.link&&r.link.startsWith('file:///')){const a=document.createElement('a');a.href=r.link;a.textContent='Local evidence';d.append(a)}
}}
$('#scope').onchange=$('#needle').oninput=lookup
lookup()
