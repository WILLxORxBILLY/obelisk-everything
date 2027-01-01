const $=x=>document.getElementById(x),put=(id,s)=>$(id).innerHTML=s,num=id=>+$(id).value;
const ink='#17384b',green='#00796b',rust='#ac4924',grey='#627682',line='#d7e2e4',fmt=x=>x.toLocaleString('en-US'),pct=x=>(x*100).toFixed(1)+'%';
const svg=(w,h,s,desc)=>'<svg viewBox="0 0 '+w+' '+h+'" role="img" aria-label="'+desc+'">'+s+'</svg>';
const text=(x,y,t,col=ink,a='middle',size=15)=>'<text x="'+x+'" y="'+y+'" fill="'+col+'" text-anchor="'+a+'" style="font-size:'+size+'px">'+t+'</text>';
const seg=(x,y,u,v,col=line,w=1)=>'<path d="M'+x+','+y+'L'+u+','+v+'" stroke="'+col+'" stroke-width="'+w+'"/>';
const dot=(x,y,r,col)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+col+'"/>';
const path=(xs,col,w=3)=>'<polyline points="'+xs.map(v=>v.join(',')).join(' ')+'" fill="none" stroke="'+col+'" stroke-width="'+w+'"/>';
const stats=xs=>xs.map(([a,b])=>'<div>'+a+'<b>'+b+'</b></div>').join('');
function game(){
 let m=num('m'),c=num('c')/100;put('co',c.toFixed(2));
 const P=t=>((Math.sqrt(1+(m-1)*t)+(m-1)*Math.sqrt(1-t))/m)**2,C=t=>1-(m-1)*t/m;
 const x=t=>58+480*t,y=p=>297-252*p;
 let s=text(58,22,'Order success',ink,'start');
 for(let j=0;j<=4;j++){
 let t=j/4;s+=seg(x(0),y(t),x(1),y(t))+text(48,y(t)+5,j*25+'%',grey,'end',13)+text(x(t),319,50+50*t+'%',grey,'middle',14)}
 s+=text(298,347,'Sign success')+seg(x(0),y(1/m),x(1),y(1/m),grey,2)+seg(x(0),y(1),x(1),y(1/m),rust,2.7)+path(Array.from({length:401},(_,i)=>[x(i/400),y(P(i/400))]),green,3.5);
 s+=seg(x(c),y(0),x(c),y(P(c)),ink,1.2)+dot(x(c),y(C(c)),6,rust)+dot(x(c),y(P(c)),7,green);
 for(let [i,t,col]of [[0,'Coherent record',green],[1,'Lottery bound',rust],[2,'One point log¹',grey]])s+=seg(44+i*175,374,64+i*175,374,col,3)+text(70+i*175,379,t,col,'start',14);
 put('plot',svg(580,395,s,'Best order success against sign success')+'<small>¹ A single point log at positive visibility. At zero visibility a full point log retains all orders.</small>');
 put('rates',stats([['Sign',pct((1+c)/2)],['Order',pct(P(c))],['Lottery',pct(C(c))]]));
 let t=text(10,18,'Balanced input',ink,'start')+text(408,18,'Fixed read',ink,'end');
 for(let i of [0,1]){
 let Y=55+60*i;t+=seg(30,85,90,Y,ink,2)+seg(90,Y,315,Y,ink,2)+seg(315,Y,380,85,ink,2)+dot(30,85,6,green)+dot(380,85,6,rust);
 t+=text(200,Y-10,i?'Order v  ·  σ rᵥ':'Order u  ·  rᵤ',ink);
 }t+=text(205,152,'Real overlap  '+c.toFixed(2)+'    /    residual rank  '+(c===1?1:m),green);
 put('rails',svg(420,163,t,'Two routed products and residual marker vectors'));
 put('explain',c===1?'Identical markers give perfect sign and leave an order tie.':c===0?'Perfect order leaves no interference in the fixed readout.':'Every pair meets the same sign floor. The record spans all '+m+' directions at the optimum.');
 let n=({2:2,6:3,24:4,120:5})[m],W=D.prices[n][c===1?'effect':'history'].clock;
 put('bill','<b>'+n+' roles · '+fmt(W)+' receiver slots · '+fmt(W*2)+' with the dedicated rail.</b> Unit source and payload. Both branches need a genuine common action. Without interference the two blind orientations have identical ordinary reports.');
}
function price(){
 let n=num('n'),a=D.prices[n],mode=$('clock').value,s='';
 let w=435/(n+1);
 ['effect','sign','history'].forEach((key,i)=>{
 let r=a[key],A=r[mode==='clock'?'layers':'levels'],top=Math.max(...A),Y=96+i*110,col=[ink,green,rust][i];
 s+=text(8,Y-55,['Effect','Literal','Order'][i],col,'start',16)+text(8,Y-25,fmt(r[mode]),col,'start',18)+seg(115,Y,550,Y);
 A.forEach((v,j)=>{let X=115+(j+.5)*w,h=62*v/top;s+=seg(X,Y,X,Y-h,col,w*.65)+text(X,Y-h-6,fmt(v),col,'middle',12);if(i===2)s+=text(X,Y+18,j,grey)});
 });
 put('bars',svg(570,365,s+text(330,360,'Delivered slots'),'Per-depth prices in three different units of demand'));
 put('formula','One source value, unit payload. Each row has its own linear scale. The left total adds the displayed widths.');
 let R=num('rank'),j=$('tap').selectedIndex,T=D.joint[R],r=T[j],x=i=>40+i*43,y=v=>178-145*v/T[0].full;
 s=seg(30,179,394,179)+seg(x(j),30,x(j),178,grey);
 for(let [key,C]of [['aligned',ink],['full',green]])s+=path(T.map((u,i)=>[x(i),y(u[key])]),C)+dot(x(j),y(r[key]),6,C);
 T.forEach((_,i)=>s+=text(x(i),200,['–',0,1,2,3,4,6,8,10][i],grey));
 s+=text(25,17,'Two orders',green,'start')+text(400,17,'One effect',ink,'end');
 put('tariff',svg(420,210,s,'Internal two-role price by last tap'));
 put('joint',stats([['Effect',fmt(r.aligned)],['Order',fmt(r.full)],['Fibre',r.d]]));
 put('taps','Internal depth, unit payload. The price is 7d + N or 7d + 2N. The tap disclosure leaves mean defect '+D.packet[R].metrics[j].weightedLeak+'.');
}
let code=15;
function chart(){
 let A=[[62,48],[62,203],[448,48],[448,203]],s='',m='';
 for(let i of [0,2])s+=seg(...A[i],...A[i+1],ink,5);
 for(let j=0;j<4;j++){let hit=!!(code>>j&1),label=['pr','ps','qr','qs'][j];s+=seg(...A[j>>1],...A[2+j%2],hit?green:line,hit?4:1);
 m+='<button aria-pressed="'+hit+'" aria-label="Toggle '+label+'" data-bit="'+j+'">'+label+' '+Number(hit)+'</button>'}
 A.forEach(([x,y],i)=>s+=dot(x,y,23,ink)+text(x,y+6,'pqrs'[i],'white','middle',20));
 put('marks',svg(510,246,s,'Two internal comparisons and the four cross comparisons'));
 put('matrix',m);put('result',code===15?'Opposite representatives':code===0?'Identical representatives':'Distinct signed effects');
 put('coeff','Reversal factors in pr, ps, qr, qs order are '+[0,1,2,3].map(i=>code>>i&1?'−1':'+1').join(', ')+'. '+(code===0||code===15?'One ordinary effect.':'No scalar sign compares the orders.'));
 s='';[7,39,103,71,7].forEach((v,i)=>{let a=32+i*88;if(i<4)s+=seg(a,51,a+88,51,green,2)+text(a+44,23,i%2?64:32,green);s+=dot(a,51,23,ink)+text(a,57,v,'white')});
 put('cycle',svg(420,86,s,'Selected square by alternating 32 and 64'));
 let z=D.join.refinements.find(a=>a.mask===num('mask'));
 put('repair',!z?'The star fails the common square test. A separate volume chart can use 16, 32, 111, 147.':'Change six named squares. A separate volume-204 chart reuses '+z.reuse+' with '+z.additional.join(', ')+'.');
}
function phase(reset=false){
 let v=D.volume[num('r')];if(reset)put('which',v.windows.map((w,i)=>'<option value="'+i+'">'+w.extra.join(' · ')+'</option>').join(''));
 let w=v.windows[num('which')],i=num('start');put('idx',i);
 let F=v.choice.map((_,k)=>Math.max(...w.indices.map(J=>Math.min(...J.map(j=>(j-k+512)%512)))));
 let x=k=>56+918*k/511,y=t=>275-235*t/511,s='';
 for(let j of [0,128,256,384,511])s+=seg(56,y(j),974,y(j))+text(47,y(j)+5,j,grey,'end')+text(x(j),296,j,grey);
 s+=text(56,20,'Offset to last grade',ink,'start')+text(970,20,'Fixed chart',ink,'end')+text(810,20,'Best available chart',green,'end');
 for(let [a,col]of [[F,ink],[v.choice,green]])s+=path(a.map((t,k)=>[x(k),y(t)]),col,2.5);
 s+=seg(x(i),34,x(i),275,rust,2)+dot(x(i),y(F[i]),6,rust)+text(510,321,'Start index');
 put('timeline',svg(1010,330,s,'Latest required cyclic offset for each of 512 possible start positions'));
 put('times',stats([['Fixed here',F[i]],['Best here',v.choice[i]],['Worst fixed',w.worst]]));
 put('why','Held '+w.held.join(', ')+'. At this start the individual offsets are '+w.indices.map(J=>Math.min(...J.map(j=>(j-i+512)%512))).join(', ')+'. The best fixed worst case is '+Math.min(...v.windows.map(a=>a.worst))+'. With chart choice after the start it is '+Math.max(...v.choice)+'.');
}
for(let id of ['m','c'])$(id).oninput=game;
for(let id of ['n','clock','tap','rank'])$(id).oninput=price;
$('mask').oninput=chart;$('matrix').onclick=e=>{if(e.target.dataset.bit!=null){let j=+e.target.dataset.bit;code^=1<<j;chart();$('matrix').children[j].focus()}};
document.querySelectorAll('[data-code]').forEach(b=>b.onclick=()=>{code=+b.dataset.code;chart()});
$('r').oninput=()=>phase(true);$('which').oninput=$('start').oninput=()=>phase();
game();price();chart();phase(true);
function six(){
 const A=D.six,k=num('reads'),r=A.fixed[k],g=num('grade'),names=['H','36','67','96','99','100'];
 let s='',ord=[...r.grades,...A.W.filter(t=>!r.grades.includes(t))];
 put('nr',k);put('sixbill',stats([['Largest fibre',r.d],['Effect',r.effect],['Order',r.order]]));
 let y=i=>108+i*42,x=j=>72+32*j;
 s+=text(12,21,'Square-positive answers',ink,'start',18)+text(536,21,'Paid columns in teal',green,'end',15);
 names.forEach((n,i)=>s+=text(46,y(i)+5,n,ink,'end'));
 ord.forEach((v,j)=>{
 s+=text(x(j),69,v,j<k?green:grey,'middle',13)+seg(x(j),86,x(j),340,v===g?'#ffe5c9':j<k?'#d4ede8':'#f2f6f7',30);
 A.rows.forEach((R,i)=>{s+=dot(x(j),y(i),R[A.W.indexOf(v)]?2:9,R[A.W.indexOf(v)]?'#bdcdcf':j<k?green:ink)})
 });
 put('table',svg(560,365,s,'Six refinement rows and fifteen pair tests'));
 let P=names.map((t,i)=>[200+106*Math.cos(Math.PI*i/3),136+99*Math.sin(Math.PI*i/3)]),selected;
 s='';for(let [v,a,b] of A.tests)if(!r.grades.includes(v))s+=seg(...P[a],...P[b],line,2);
 for(let [v,a,b]of A.tests){if(r.grades.includes(v))s+=seg(...P[a],...P[b],green,5);if(g===v)selected=[a,b]}
 s+=seg(...P[selected[0]],...P[selected[1]],rust,3);
 P.forEach(([a,b],i)=>s+=dot(a,b,21,selected.includes(i)?rust:ink)+text(a,b+5,names[i],'white'));
 put('pairs',svg(400,270,s,'All six laws, paid pairs in teal and highlighted probe in orange'));
 put('detail','Grade '+g+' accepts '+selected.map(i=>names[i]).join(' and ')+'. Paid grades are '+(r.grades.join(', ')||'absent')+'. An adaptive block at this depth leaves largest fibre '+A.adaptive[k]+'.');
}
put('grade',D.six.W.map(t=>'<option>'+t+'</option>').join(''));$('reads').oninput=$('grade').oninput=six;six();
