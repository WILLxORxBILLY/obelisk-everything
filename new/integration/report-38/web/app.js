const $=id=>document.getElementById(id), put=(id,s)=>$(id).innerHTML=s
const on=(ids,k)=>ids.forEach((id,i)=>$(id).classList.toggle("on",i===k))
const red='#b84421',teal='#08776c',navy='#19394d',gray='#e2e9ea'
const svg=(h,s)=>'<svg viewBox="0 0 580 '+h+'" role="img">'+s+'</svg>'
const text=(x,y,t,a='start',c='')=>'<text x="'+x+'" y="'+y+'" text-anchor="'+a+'" class="'+c+'">'+t+'</text>'
const line=(x,y,u,v,c=gray,w=1)=>'<path d="M'+x+','+y+'L'+u+','+v+'" stroke="'+c+'" stroke-width="'+w+'"/>'
const rect=(x,y,w,h,c)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'"/>'
const dot=(x,y,r,c)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>'
const amber='#af7220',blue='#396eb5',light='#ddede9'
const series=D.sectors,ends=[6067,6116,6149],names=['Full input pair','Square two readings','Padded two readings'],colors=[amber,blue,teal]
const fmt=x=>x.toLocaleString('en-US'),val=x=>{let [a,b]=x.split('/');return Number(a)/(b?Number(b):1)}
function bars(k){
 $('order').value=k;put('count',fmt(k))
 let x=t=>12+0.0805*t,s=''
 const cuts=[1162,...ends]
 cuts.forEach((n,i)=>{
 let y=35+i*64,c=i?colors[i-1]:red
 s+=text(12,y-10,['Whole-input symmetry',...names][i])+rect(12,y,532,14,gray)+rect(12,y,x(n)-12,14,c)+text(x(n)+6,y+13,fmt(n),'start','val')})
 for(let i=0;i<=6000;i+=1000)s+=text(x(i),294,fmt(i),'middle','tiny')
 s+='<path d="M'+x(k)+',5v266" stroke="#163d50" stroke-width="1.4" opacity=".65" stroke-dasharray="3 3"/>'+text(282,321,'symmetric proof copies','middle')
 put('bars',svg(334,s))
 put('answer',(k>1162?'The extra symmetry would reject. ':'The symmetric input trial still passes. ')+(k<=6149?'<b>The actual two-reading test accepts.</b>':'<span class="warn">The actual two-reading result is unknown here.</span>')+(k<=6067?' Even fixing the entire two-copy input density admits a negative score.':''))
}
$('order').oninput=e=>bars(+e.target.value);$('early').onclick=()=>bars(1163);$('late').onclick=()=>bars(6150);bars(1163)
let mode=2
function curve(k){
 k=Math.max(6000,Math.min(6200,k));$('n').value=k
 let x=t=>50+(t-6000)*2.48,y=t=>152-t*3.45,s=''
 for(let j=-30;j<=30;j+=10)s+=text(40,y(j)+4,j,'end','sm')+line(50,y(j),546,y(j),j?gray:navy,j?1:2)
 for(let j=6000;j<=6200;j+=50)s+=text(x(j),317,fmt(j),'middle','sm')
 s+=text(50,21,'normalized score × 10⁶')+text(297,343,'proof order','middle')
 const data=series.chart
 for(let i=0;i<3;i++){
  s+='<polyline fill="none" stroke="'+colors[i]+'" stroke-width="'+(i==mode?4:1.7)+'" points="'+data.map(o=>x(o.k)+','+y(val(o.s[i])*1e6)).join(' ')+'"/>'
  s+=text(x(ends[i]),i==1?137:180,ends[i],'middle','tiny')
 }
 let rat=data[k-6000].s[mode],v=val(rat)
 s+=line(x(k),25,x(k),153,navy,1)+line(x(k),199,x(k),289,navy,1)+dot(x(k),y(v*1e6),6,colors[mode])
 put('curve',svg(351,s));put('setting',names[mode].toUpperCase()+'  /  '+fmt(k))
 put('sign',(v<0?'Negative':'Positive')+' · '+(v*1e6).toFixed(4)+' × 10⁻⁶')
 let g=series.ends[[4,8,28][mode]].last
 put('decomp','The last passing order in this family is <b>'+fmt(ends[mode])+'</b>. Its proof weights are shown below.<p>'+g.weights.map((w,j)=>['Message sector','Correction','Octonions'][j]+' &nbsp;<b>'+ (100*val(w)).toFixed(6)+'%</b>').join('<br>')+'</p>Current exact score')
 put('exact',rat);on(['full','sq','pad'],mode)
}
;['full','sq','pad'].forEach((id,i)=>$(id).onclick=()=>{mode=i;curve(ends[i])})
$('n').oninput=e=>curve(+e.target.value);$('minus').onclick=()=>curve(+$('n').value-1);$('plus').onclick=()=>curve(+$('n').value+1);curve(6149)
let changed=false
const options=n=>Array.from({length:n},(_,i)=>'<option>'+i+'</option>').join('')
put('list',options(8))
function axes(){
 let [a,o,t,b]=D.circuit.witnesses[+$('list').value],u=changed?b:a
 let x=i=>49+68*i,s='',cnt=0
 for(let i=0;i<8;i++){
  s+=rect(x(i)-24,112,48,177,t.includes(i)?'#fae4cc':'#f4f7f7')+text(x(i),136,u[i],'middle','val')
  for(let j=0;j<5;j++)s+=rect(x(i)-16,150+j*26,32,22,u[i]>>j&1?teal:gray)
  for(let j=0;j<i;j++){
   let h=0,z=0
   for(let p=0;p<5;p++)for(let q=p+1;q<5;q++)z^=(o>>h++&1)&((u[i]>>p&u[j]>>q)^(u[i]>>q&u[j]>>p))
   if(z){cnt++;s+='<path d="M'+x(j)+',111 Q'+((x(j)+x(i))/2)+','+(94-24*(i-j))+' '+x(i)+',111" stroke="'+red+'" fill="none" opacity=".8" stroke-width="2"/>'}
  }
 }
 put('axes',svg(318,s+text(285,311,'axis labels · least significant bit at the top','middle')))
 put('switch',changed?'Show original':'Show rewrite')
 put('explain','<b>'+(changed?'Rewritten':'Original')+' · '+cnt+' anticommuting pairs</b><p>Axis labels '+t.map(i=>a[i]).join(' · ')+' become '+t.map(i=>b[i]).join(' · ')+'. The polar matrix is number '+o+' in the enumeration.</p>'+(changed?'Every phase choice now fails the cubic comparison.':'The original tests leave at least one phase choice undecided.'))
}
$('list').onchange=axes;$('switch').onclick=()=>{changed=!changed;axes()};axes()
function parity(k){
 let u=D.overlap[k?'frame':'simplex'],n=u.circuit.length,s='',dx=332/n,dy=248/(n+1)
 for(let i=0;i<n;i++)s+=text(83+dx*(i+.5),25,u.circuit[i],'middle','val')
 const vals=[0,...u.flips]
 vals.forEach((h,j)=>{
  let y=40+dy*j
  s+=text(5,y+dy*.65,j?'flip '+h:'all +')+text(566,y+dy*.65,((j?1:n-2)/(2*n-2)*100).toFixed(2)+'%','end')
  u.signs[h].forEach((v,i)=>{s+=rect(83+dx*i,y,dx-4,dy-3,v==1?light:'#f4d9ce')+text(81+dx*(i+.5),y+dy*.62,v==1?'+':'−','middle','val')})
 })
 put('signs',svg(336,s+text(257,318,'joint signs by logical word','middle')))
 put('limit','Squared overlap ≤ '+u.price.join('/'));on(['seven','three'],k)
 put('syndrome','The shortest odd dependence has '+n+' words. All plus scores '+n+'. Any other row scores at least '+(2-n)+'.')
 put('mean','Every displayed column has mean zero. The first row carries <b>'+((n-2)/(2*n-2)*100).toFixed(2)+'%</b> of the weight.')
}
$('seven').onclick=()=>parity(0);$('three').onclick=()=>parity(1);parity(0)
;['p1','p2'].forEach(i=>{put(i,options(64));$(i).onchange=()=>grid()})
function grid(args){
 if(args){$('p1').value=args[0];$('p2').value=args[1]}
 let a=+$('p1').value,b=+$('p2').value,miss=[],s=''
 D.frame.charges.forEach((c,j)=>{
  let x=22+(j%8)*66,y=12+Math.floor(j/8)*46,p=D.force.probes[a][j],q=D.force.probes[b][j],lost=j&&c==0&&!p&&!q
  if(lost)miss.push(j)
  s+=rect(x,y,60,40,c?gray:j==0?'#bdd4f1':lost?'#ffc2a6':'#a1decf')+text(x+30,y+18,j,'middle','val')+text(x+30,y+34,''+p+q,'middle','tiny')
 })
 put('grid',svg(411,s+text(281,398,'label above · two probe bits below','middle')))
 put('choice',miss.length?'Collision · 0 and '+miss[0]:'All four distinguished')
 put('effect','Identity is blue. Gray labels already fail a charge test. '+(miss.length?'Still indistinguishable from zero &nbsp;<b>'+miss.join(', ')+'</b>.':'These readings recover the tag. Three native changes compute the identity bit.'))
}
$('erase').onclick=()=>grid([0,0]);$('solve').onclick=()=>grid(D.force.picked);grid([9,0])
function cost(r){
 $('rr').value=r
 let x=t=>54+(t-8)*24.5,y=t=>268-46*(t-8),s=text(32,27,'minimum non-Clifford rotation count proved here')
 let j=r==8?0:r<=16?1:2,l=[9,10,12][j]
 for(let i=8;i<=12;i++)s+=text(27,y(i)+4,i,'end')+line(40,y(i),558,y(i),gray)
 for(let i=8;i<=28;i++){
  let h=i==8?9:i<=16?10:12
  s+=rect(x(i)-10.5,y(h),21,y(8)-y(h),i==r?red:i==8?amber:i<=16?blue:teal)
  if(!(i%2))s+=text(x(i),290,i,'middle')
 }
 s+=text(286,320,'actual retained support dimension','middle')+text(x(r),y(l)-11,l,'middle','val')
 put('stairs',svg(335,s));put('lower','Rank '+r+' · at least '+l+' rotations')
 put('charge','A maximizing rounding has at least <b>'+[8,16,32][j]+' retained levels</b>.'+(j?' At least '+j+' blank stabilizer direction'+(j===1?' crosses':'s cross')+' into the message. The dimension count forces at least '+(6+j)+' independent directions and '+(2+j)+' dependencies.':' The stronger nine-rotation bound uses the signed path enumeration.')+'<p>The rounded circuit need only preserve rank. It can violate perfect recovery.</p>')
}
$('rr').oninput=e=>cost(+e.target.value);$('base').onclick=()=>cost(8);$('mid').onclick=()=>cost(16);$('high').onclick=()=>cost(28);cost(17)
