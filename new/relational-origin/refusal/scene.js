const $=id=>document.getElementById(id),put=(i,t)=>$(i).textContent=t,html=(i,t)=>$(i).innerHTML=t
const entries=Object.keys(bankData.E.series).sort(),names=['P0','P1','P2','P3','P4','P5','A','X','J','W']
const teal='#56e3d0',cream='#f4f5ed',dim='#afc7cc',coral='#ff936c',ink='#0b2330',green='#006b69',red='#a13712'
const bit=(s,i)=>s>>i&1,bits=s=>Array.from({length:10},(_,i)=>i).filter(i=>bit(s,i)),num=s=>bits(s).length
const text=(x,y,s,c=cream,size=15,anchor='start',weight=500)=>`<text x="${x}" y="${y}" fill="${c}" text-anchor="${anchor}" font-size="${size}" font-weight="${weight}">${s}</text>`
const line=(x,y,u,v,c,w=1,style='')=>`<line x1="${x}" y1="${y}" x2="${u}" y2="${v}" stroke="${c}" stroke-width="${w}" stroke-linecap="round" ${style}/>`
const circle=(x,y,r,c,stroke='none',w=1)=>`<circle cx="${x}" cy="${y}" r="${r}" fill="${c}" stroke="${stroke}" stroke-width="${w}"/>`
const svg=(w,h,s,color=ink)=>`<svg viewBox="0 0 ${w} ${h}" width="${w}" height="${h}" xmlns="http://www.w3.org/2000/svg" font-family="DejaVu Sans, sans-serif" style="height:auto"><rect width="100%" height="100%" fill="${color}"/>${s}</svg>`
function save(id){
 const a=document.createElement('a')
 a.download='Origin-'+id+'-'+$('bank').value+'-'+$('word').value+'.svg'
 const u=URL.createObjectURL(new Blob([$(id).innerHTML],{type:'image/svg+xml'}))
 a.href=u;a.click();setTimeout(()=>URL.revokeObjectURL(u),2000)
}
const labels={live:'Original gate',pair:'Transport both ends',block:'Preserve every old silence',price:'Minimum edge cut',serial:'One write per site',custom:'Your selection'}
let b,s,q,y,word,mask,mode,idx,timer
const cancel=()=>{clearInterval(timer);timer=null;put('play','▶')}
const move=(m,k=0)=>{
 cancel();mode=m;idx=k
 mask=({live:128,pair:128|1<<q,block:s.block,price:s.example,serial:s.order.slice(0,k).reduce((m,i)=>m|1<<i,0)})[m]
 draw()
}
const choose=i=>{if(bit(s.hit,i)){cancel();mode='custom';mask^=1<<i;draw()}}
function arrange(){
 const others=bits(s.hit).filter(i=>i!==7&&i!==q)
 const n=others.length+1
 const ring=Array.from({length:n},(_,i)=>[360-293*Math.cos(2*Math.PI*i/n),234-148*Math.sin(2*Math.PI*i/n)])
 let pos={[q]:ring[0],7:[360,234]}
 others.forEach((v,i)=>pos[v]=ring[i+1])
 const cost=()=>s.edges.reduce((z,[i,j])=>z+Math.hypot(pos[i][0]-pos[j][0],pos[i][1]-pos[j][1]),0)
 const swap=(i,j)=>{let t=pos[i];pos[i]=pos[j];pos[j]=t}
 for(let k=0;k<5;k++)for(let i of others)for(let j of others)if(i<j){
   let c=cost();swap(i,j);if(cost()>=c-1e-5)swap(i,j)
 }
 return pos
}
let pos
function draw(){
 const vals=b.roots.slice();vals[7]=s.xs[4][0]
 const a=vals[y],v=i=>vals[i]^(bit(mask,i)?a:0)
 const cross=([i,j])=>bit(mask,i)!==bit(mask,j)
 const opened=s.edges.filter(cross),danger=cross([7,q])
 let h=text(24,32,`BANK ${$('bank').value}    /    ${word.slice(0,4)} [100] ${word.slice(4)}`,dim,14)+text(696,32,`HIT 5     ${word[4]} = ${a}`,teal,14,'end',700)
 h+=line(24,47,696,47,'#35525f')
 const edge=([i,j])=>{
   const [x,z]=pos[i],[u,w]=pos[j],bad=cross([i,j])
   const dx=u-x,dy=w-z,dist=Math.hypot(dx,dy)
   const bend=i!==7&&j!==7&&Math.hypot((x+u)/2-360,(w+z)/2-234)<92?103:0
   const px=(x+u)/2-bend*dy/dist,py=(z+w)/2+bend*dx/dist
   const pair=(i===q&&j===7)||(j===q&&i===7)
   h+=`<path d="M${x} ${z} Q${px} ${py} ${u} ${w}" fill="none" stroke="${bad?coral:pair?teal:'#58828e'}" stroke-width="${pair?4:bad?3:1.7}" ${bad?'stroke-dasharray="7 5"':''}/>`
 }
 s.edges.filter(e=>!cross(e)).forEach(edge);opened.forEach(edge)
 for(let i of bits(s.hit)){
   const [x,z]=pos[i],on=bit(mask,i),ac=i===7||i===q
   const top=i===q?'Q':names[i]
   h+=`<g data-v="${i}" role="button" tabindex="0" aria-label="${top} grade ${v(i)}" aria-pressed="${!!on}"><title>${names[i]}   ${vals[i]} → ${v(i)}</title>`
   if(ac)h+=circle(x,z,34,ink,danger?coral:teal,1.5)
   h+=circle(x,z,28,on?teal:'#193a49',on?'#89fff0':'#8bb0ba',1.6)
   h+=text(x,z-4,top,on?ink:dim,13,'middle',700)+text(x,z+14,v(i),on?ink:cream,16,'middle',700)+'</g>'
 }
 h+=line(24,424,696,424,'#35525f')+circle(32,448,6,teal)+text(47,453,'Moves',dim,14)+circle(132,448,6,'#193a49',dim)+text(146,453,'Held',dim,14)
 h+=line(219,448,254,448,coral,3,'stroke-dasharray="6 4"')+text(266,453,`${opened.length} broken`,coral,14)
 h+=text(696,453,`Q–X reply    0 → ${+danger}`,danger?coral:teal,16,'end',700)
 html('network',svg(720,472,h))
 put('mode',labels[mode])
 put('verdict',danger?'The refusal becomes a hit':opened.length?'Q and X agree, other pairs break':'All old silences survive')
 const msg={live:'Q is grade 100, the actor of the middle refusal. The next hit changes X while Q stays fixed.',pair:'F18 preserves comparison when both ends follow the same turn. The old Q role would have to accept a different grade.',block:'Every site connected to X must move with it. Holding even one of these sites would break at least one old silence.',price:'Keep Q fixed and require X to move. This choice minimizes broken pairs among all joint updates.',serial:'A single pass through the required sites. This order has the smallest possible peak number of broken old replies.',custom:'You choose the recipients. Moving exactly one end changes an edge from silent to positive.'}
 put('story',msg[mode])
 html('stats',[['Sites moved',num(mask)+' / '+num(s.hit)],['Smallest safe set with X',num(s.block)],['Fewest breaks with Q held',s.price],['Best serial peak',s.peak]].map(([k,m])=>`<div class="measure">${k}<b>${m}</b></div>`).join(''))
 html('math',`<strong>Q &nbsp;100 → ${v(q)} &nbsp; X &nbsp;${vals[7]} → ${v(7)}</strong><br>Original reply 0 &nbsp;·&nbsp; Now <b class="${danger?'bad':'ok'}">${+danger}</b>`)
 put('cutlist','Broken pairs in this selection — '+(opened.map(z=>z.map(i=>i===q?'Q':names[i]).join('–')).join(', ')||'none')+'.')
 $('step').max=s.order.length;$('step').value=mode==='serial'?idx:0;put('prefix',mode==='serial'?idx+' / '+s.order.length:'Explore')
 document.querySelectorAll('[data-mode]').forEach(e=>e.classList.toggle('active',mode===e.dataset.mode))
 html('buttons',bits(s.hit).map(i=>`<button data-i="${i}" aria-pressed="${!!bit(mask,i)}" class="${bit(mask,i)?'active':''}">${i===q?'Q':names[i]} · ${vals[i]}</button>`).join(''))
}
function timeline(){
 let h=text(18,25,'BANK '+$('bank').value+'    /    '+(s.strict?'STRICT':'WIDE')+'    /    '+word.slice(0,4)+' [100] '+word.slice(4),green,14)+text(1060,25,'W = 164',ink,14,'end',700)
 const heads=['Effective call','Signed X','W against X','Resident release','Extra product','Q against X']
 heads.forEach((l,i)=>h+=text(18,68+38*i,l,ink,15,'start',600))
 for(let k=0;k<=8;k++){
   let x=226+k*98
   const [g,b]=s.xs[k],up=s.up.includes(k),dn=s.down.includes(k)
   for(let i=0;i<6;i++){
     const alert=i===3&&up||i===4&&dn||i===5&&k===5
     const val=[k?k+' · '+word[k-1]:'Entry',(b?'−':'+')+g,s.wr[k],up?'Release':'—',dn?'Release':'—',k===4?'Refused':k===5?'Hit':'·'][i]
     h+=`<rect x="${x-45}" y="${46+i*38}" width="90" height="33" rx="5" fill="${alert?'#ffdfc9':k===4?'#d4e4e3':'#eff4f2'}"/>`
     h+=text(x,68+i*38,val,alert?red:ink,15,'middle',alert?700:500)
   }
 }
 h+=line(667,40,667,276,'#b64717',2)+text(18,303,'Release marks the boundary across a write that breaks an old zero. The last row tracks only the middle request.',green,14)
 html('timeline',svg(1080,324,h,'white'));put('counts',`Resident releases at ${s.up.join(', ')}  ·  Extra products at ${s.down.join(', ')}`)
}
function select(k){
 if(k)$('word').value=k
 word=$('word').value;b=bankData[$('bank').value];s=b.series[word];q=b.actors[4];y=s.y;pos=arrange();move('live');timeline()
}
html('word',entries.map(k=>`<option value="${k}">${k.slice(0,4)} [100] ${k.slice(4)}  ·  ${bankData.E.series[k].strict?'strict':'wide'}</option>`).join(''))
$('bank').onchange=$('word').onchange=()=>select()
$('mirror').onclick=()=>select('ABCDDCBA')
$('presets').onclick=e=>{if(e.target.dataset.mode)move(e.target.dataset.mode)}
$('buttons').onclick=e=>{if(e.target.dataset.i)choose(+e.target.dataset.i)}
$('network').onclick=e=>{let n=e.target.closest('[data-v]');if(n)choose(+n.dataset.v)}
$('network').onkeydown=e=>{if([' ','Enter'].includes(e.key)&&e.target.dataset.v){e.preventDefault();const i=+e.target.dataset.v;choose(i);$('network').querySelector('[data-v="'+i+'"]').focus()}}
$('step').oninput=()=>move('serial',+$('step').value)
$('play').onclick=()=>{
 if(timer){cancel();return}
 if(mode!=='serial'||idx===s.order.length)move('serial')
 put('play','Ⅱ')
 timer=setInterval(()=>{mask|=1<<s.order[idx++];draw();if(idx===s.order.length)cancel()},900)
}
$('export').onclick=()=>save('network')
$('savehist').onclick=()=>save('timeline')
select('ABCDDCBA')
