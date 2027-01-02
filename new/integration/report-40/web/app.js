const $=id=>document.getElementById(id), put=(id,s)=>$(id).innerHTML=s
const on=(ids,k)=>ids.forEach((id,i)=>$(id).classList.toggle("on",i===k))
const red='#b84421',teal='#08776c',navy='#19394d',gray='#e2e9ea'
const svg=(h,s)=>'<svg viewBox="0 0 580 '+h+'" role="img">'+s+'</svg>'
const text=(x,y,t,a='start',c='')=>'<text x="'+x+'" y="'+y+'" text-anchor="'+a+'" class="'+c+'">'+t+'</text>'
const line=(x,y,u,v,c=gray,w=1)=>'<path d="M'+x+','+y+'L'+u+','+v+'" stroke="'+c+'" stroke-width="'+w+'"/>'
const rect=(x,y,w,h,c)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'"/>'
const dot=(x,y,r,c)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>'
const range=(n,start=0)=>Array.from({length:n},(_,i)=>i+start)
const gold='#c48525',blue='#416ca3',pale='#b2dcd2'
function loss(){
 let k=+$('n').value, p=text(10,20,'Squared loss','start','val'),y=x=>282-x*.51
 for(let v=0;v<=448;v+=64)p+=line(45,y(v),566,y(v))+text(37,y(v)+5,v,'end','sm')
 for(let a of data.direct.slice(1)){
  let x=62+60*a.n,d=a.defect,h=Math.max(0,2*(864-Number(a.values[3])))
  if(a.n===k)p+=rect(x-19,34,38,264,'#08776c20')
  p+=line(x,y(d),x,y(h),navy,2)+dot(x,y(d),8,blue)+dot(x,y(h),5,red)+text(x,319,a.n,'middle','sm')
 }
 $('nv').value=k
 let b=data.direct[k+1],a=2*(864-Number(b.values[3]))
 put('plot',svg(360,p+text(310,350,'Phases i per join','middle')))
 put('loss','<h2>Gram loss '+b.defect+'</h2>Joint energy '+b.values[3]+' • signed return '+b.signed+'<br>Exact split <b>'+a+' + '+(b.defect-a)+'</b> including the symmetric exchange term.<br>'+(a===b.defect?'The sign bound is tight.':a<0?'Signs alone give only zero.':'Signs alone miss part of the loss.'))
}
$('n').oninput=loss;loss()
function trial(k){
 on(['lo','hi'],k);let p='',v=data.rates.trials[k],cls=['I','S','K']
 for(let b of [0,1]){
  let x=b*288+39,arr=b?v.m:v.p
  p+=text(x+115,22,b?'Sent':'Retained','middle','val')
  for(let i=0;i<3;i++){
   p+=text(x+39+i*80,58,cls[i],'middle','val')+text(x-14,104+i*66,cls[i],'middle','val')
   for(let j=0;j<3;j++){
    let z=arr[i][j],y=68+66*i,u=x+80*j
    p+=rect(u,y,77,63,z==='0'?gray:i+j===0?navy:b?blue:teal)+text(u+38,y+37,z,'middle',z==='0'?'sm':'light')
   }
  }
 }
 put('table',svg(312,p+text(289,295,'I identity   /   S symmetric   /   K skew','middle','sm')))
 put('trial',k?'<h2>Rejected by four copies</h2>The local price is exactly 72. A physical sender at this budget requires more than 72.010.':'<h2>Rejected by dimension</h2>The scalar threshold is 16, below the independent 26-level lower bound.')
}
$('lo').onclick=()=>trial(0);$('hi').onclick=()=>trial(1);trial(1)
const rows=data.rates.rows
put('q',rows.map(a=>'<option>'+a.q+'</option>').join(''));$('q').value='32'
function law(){
 let q=+$('q').value,a=rows[q-26],p=text(12,20,'Lower counts by actual message size','start','val')
 for(let [i,v]of rows.entries()){
  let x=42+74*i
  if(v.q===q)p+=rect(x-18,32,72,254,'#08776c18')
  for(let [j,key]of ['h','lr','jr','count'].entries()){
   let n=v[key],h=3.8*n
   p+=rect(x+j*13,250-h,11,h,[navy,gold,teal,blue][j])+text(x+j*13+5,245-h,n,'middle','tiny')
  }
  p+=text(x+25,277,v.q,'middle','val')
 }
 ;['Binary span','Local rank','Joint rank','Joint words'].forEach((z,i)=>p+=rect(17+i*142,307,12,12,[navy,gold,teal,blue][i])+text(33+i*142,318,z,'start','tiny'))
 put('prices',svg(340,p))
 put('price','<h2>At least '+a.count+' joint words</h2>Binary span ≥ '+a.h+' • local rank ≥ '+a.lr+' • joint rank ≥ '+a.jr+'<br>Every joint sign has error ≥ <b>'+a.error+'</b>.')
}
$('q').onchange=law;law()
function geo(k){
 on(['six','seven'],k)
 let p=text(10,20,'Addresses 0–63 and 64–127','start','val'),f=data.force
 f.labels.forEach((v,i)=>{
  let x=12+(i%16)*35,y=38+Math.floor(i/16)*23+(i>=64?10:0)
  let c=i>=64&&!k?'#f4f4f3':i===0?navy:v?gray:k&&f.plane.includes(i)?red:teal
  p+=rect(x,y,32,20,c)
  if(!v&&(k||i<64))p+=text(x+16,y+15,i,'middle','light')
 })
 p+=text(14,271,'Hyperplanes by number of common planes','start','sm')
 ;[1,3,5,9,15].forEach((n,j)=>{
  let a=f.counts.filter(x=>x===n).length,x=30+j*109
  p+=rect(x,357-a*.6,64,a*.6,blue)+text(x+32,350-a*.6,a,'middle','sm')+text(x+32,379,n,'middle','val')
 })
 put('geom',svg(391,p))
 put('plane',k?'<h2>Five planes</h2>First witness in orange<br><b>16 ⊕ 64 = 80</b>. All three nonzero words vanish on both readings.':'<h2>No plane</h2>Five nonzero common zeros survive. Every sum of two distinct survivors fails a charge test.')
}
$('six').onclick=()=>geo(0);$('seven').onclick=()=>geo(1);geo(1)
function answer(k){
 on(['only','both'],k)
 let p=text(12,22,'Cases per record','start','val')
 for(let j=0;j<(k?4:2);j++){
  let l=data.force.labels.filter(z=>((z>>1)^(z&1))+(k?z&2:0)===j),a=l.filter(v=>!v).length,b=l.length-a,y=49+55*j
  p+=text(39,y+24,k?((j&1)+' · '+(j>>1)):j,'middle','val')+rect(83,y,5*a,34,teal)+rect(83+5*a,y,b*5,34,red)+text(93+l.length*5,y+23,a+' / '+b,'start','sm')
 }
 put('bar',svg(315,p+text(15,286,k?'Total · first charge':'Total charge','start','sm')+text(556,286,'Joint zero / other','end','sm')))
 put('answer',k?'<h2>Determined</h2>Every record value forces a single answer.':'<h2>0 and 5 collide</h2>Both have total charge zero. Their joint zero answers are opposite.')
}
$('only').onclick=()=>answer(0);$('both').onclick=()=>answer(1);answer(0)
const names=a=>a.left+a.right+(a.ell?' · mask '+a.ell:'')
put('caseid',data.shared.map((a,i)=>'<option value="'+i+'">'+names(a)+'</option>').join(''))
function shared(){
 const k=+$('caseid').value,a=data.shared[k],y=n=>302-(n-46)*13.5
 let p=text(13,24,'Normalized response cap','start','val')+text(561,44,'Required','end','val')
 for(let h=48;h<=64;h+=4)p+=line(41,y(h),560,y(h),h===64?red:gray,h===64?2:1)+text(32,y(h)+5,h,'end','sm')
 p+=rect(47+30*k,55,25,246,'#08776c18')
 data.shared.forEach((b,i)=>{
  let x=59+30*i,c=i===k?red:i<3?navy:i<10?blue:teal,h=1+b.unit/b.floor
  p+=line(x,y(64),x,y(h),c,1.3)+dot(x,y(h),i===k?7:5,c)+text(x,318,b.ell||b.left+b.right,'middle','tiny')
 })
 put('dots',svg(360,p+text(235,349,'X X   /   mask','middle','sm')+text(448,349,'X Y   /   mask','middle','sm')))
 let cap=Math.ceil(10000*(1+a.unit/a.floor))/10000
 put('cert','<h2>Cap ≤ '+cap.toFixed(4)+' &lt; 64</h2>'+names(a)+' • '+a.cells+' allowed cells<br>Origin weight '+a.unit+'<br>Minimum penalty '+a.floor+'<br>'+a.terms+' positive dual coefficients')
}
$('caseid').value='4';$('caseid').onchange=shared;shared()
