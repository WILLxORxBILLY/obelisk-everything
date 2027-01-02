const $=x=>document.getElementById(x), set=(k,s)=>$(k).innerHTML=s;
const rust='#ab4421', ink='#163e4b', jade='#087568', fog='#e0e8e8', sand='#ffe6ba';
const rect=(x,y,w,h,c,r=2)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'" rx="'+r+'"/>',
 txt=(x,y,s,a='middle',c='')=>'<text x="'+x+'" y="'+y+'" class="'+c+'" text-anchor="'+a+'">'+s+'</text>',
 dot=(x,y,r,c)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>';
const {turns:T,price:P,signs:S}=D;
set('point',T.singular.map(p=>'<option>'+p+'</option>').join(''));
function turn(){
 const i=+$('space').value,L=T.lines[i],p=+$('point').value;
 set('spos',i+1); set('grid',T.singular.map(x=>'<div class="'+(L.includes(x)?'yes ':'')+(x===p?'cur':'')+'">'+x+'</div>').join(''));
 const col=T.lines.map(b=>b.includes(p));
 set('evidence','Grade '+p+' • '+col.filter(Boolean).length+' of 135 supports');
 set('inc',col.map((v,j)=>rect(12+17*(j%22),6+17*Math.floor(j/22),14,14,v?jade:'#c0d1d3')+(i===j?dot(19+17*(j%22),13+17*Math.floor(j/22),4,'#e07631'):'')).join('')+txt(12,144,'Each square is one support. Orange marks yours.','start','tiny'));
 set('side','<b>Selected incidence '+(col[i]?'1 &nbsp;·&nbsp; centered value +8':'0 &nbsp;·&nbsp; centered value −1')+'</b>');
}
$('point').onchange=$('space').oninput=turn;turn();
function price(){
 let q=+$('q').value,b=P.bounds[q-16],x=n=>28+11*(n-16),s='';
 set('qp',q);
 for(const [i,[name,m,can]]of [['All senders',19,1],['One local sharp question',36,1],['One product skew on both slots',40,1],['Two independent Pauli labels',33,1],['Three independent Pauli labels',64,1]].entries()){
  let y=32+i*61;
  s+=txt(23,y-9,name,'start','val')+rect(22,y,540,20,fog)+rect(22,y,(m-16)*11,20,rust)+rect(x(64)-5,y,11,20,jade)+txt(566,y-8,'Q ≥ '+m,'end');
 }
 for(let n=16;n<=64;n+=8)s+=txt(x(n),341,n);
 s+=Array.from({length:5},(_,i)=>rect(x(q)-2,27+61*i,4,31,'#e39016')).join('');
 set('scale',s); set('judgment',q<19?'Excluded by the pencil bound':q===64?'Attained with six qubits':'Unrestricted Q = '+q+' remains open');
 set('detail','<p>Retained support must have <b>'+b.r+' ≤ r ≤ '+q+'</b>. The isometry needs Qr ≥ 256.</p><p>Double skew requires Q(64 + Q) ≥ 4,096. Here the left side is <b>'+b.cap.toLocaleString('en-US')+'</b>.</p><p>Mixed label sector test &nbsp; <b>'+b.mixed.length+' ordered possibilities</b>.'+(q===32?' Only (4, 4) survives.':'')+'</p>');
}
$('q').oninput=price;for(const [id,Q] of [['five',32],['cut',40],['six',64]])$(id).onclick=()=>{$('q').value=Q;price()};price();
let joint=true;
set('picker',P.labels.map((v,k)=>'<option value="'+k+'">'+(k>>2)+' , '+(k%4)+'</option>').join(''));$('picker').value=8;
function show(){
 let l=joint?P.labels:P.local,n=+$('picker').value,s='';
 for(let i=0;i<4;i++)s+=txt(100+119*i,20,'v = '+i)+txt(20,78+75*i,'u'+i);
 for(let [i,[a,b]]of l.entries()){
  const u=i>>2,v=i%4,x=45+119*v,y=35+75*u;
  if(i===n)s+=rect(x-3,y-3,116,72,'#cf8a1e',6);
  s+=rect(x,y,110,66,i===0?'#e3e6e6':u&&v?'#acf0dc':'#d3e6f3',5)+txt(x+55,y+31,a+' · '+b,'middle','val')+txt(x+55,y+51,'q = '+(+!!u)+(+!!v),'middle','tiny');
  if(i&&(!a||!b))s+='<circle cx="'+(x+96)+'" cy="'+(y+12)+'" r="6" stroke="'+rust+'" stroke-width="3" fill="none"/>';
 }
 set('words',s);let m=l.slice(1).filter(([a,b])=>a*b===0).length;
 set('local',m+' nonidentity local words');
 const [a,b]=l[n];set('explain','<b>Front '+a+' &nbsp; / &nbsp; old '+b+'</b> &nbsp; '+(n===0?'identity':a*b?'joint observable':a?'front alone':'old alone')+'<p>Distinct addresses in each slot &nbsp; <b>'+new Set(l.map(t=>t[0])).size+' of 16</b>.</p>');
}
$('attach').onclick=()=>{joint=true;show()};$('drop').onclick=()=>{joint=false;show()};$('picker').onchange=show;show();
function search(last=false){
 let c=S[$('geo').selectedIndex],a=c.counts,n=a.length-1;
 $('step').max=n;if(last)$('step').value=n;
 const k=+$('step').value;
 let x=i=>n?67+i*478/n:294,y=v=>250-44*Math.log10(1+v),s=txt(61,17,'Live signatures  /  log scale','start','val');
 for(let p of [0,9,99,999,9999,99999])s+=rect(62,y(p),492,1,'#c8d5d7')+txt(54,y(p)+4,p,'end','tiny');
 s+=rect(x(k)-3,30,6,220,sand)+'<polyline stroke="'+jade+'" fill="none" stroke-width="3" points="'+a.map((v,i)=>x(i)+','+y(v)).join(' ')+'"/>';
 a.forEach((v,i)=>{s+=dot(x(i),y(v),i===k?7:3.5,v?jade:rust);if(i===n||i%4===0&&n-i>=2)s+=txt(x(i),272,i+c.balRank)});
 set('trail',s+txt(303,302,'Rank of the comparisons tested'));set('at',k+'/'+n);
 set('live','<h2>'+a[k].toLocaleString('en-US')+' live at rank '+(k+c.balRank)+'</h2><b>Retained basis &nbsp; '+c.Z.join(' · ')+'</b><p>Parity and sign conventions leave '+c.free+' binary choices on the restricted cube. The '+c.balance+' distinct isometry tests use '+c.balRank+' independent comparisons. They leave '+c.balSurvive+' assignments.</p><div class=notice>'+(a[k]?'The next comparison doubles the trial list before new conditions are applied.':k?'The last '+(a[k-1]*2).toLocaleString('en-US')+' extensions all fail.':'The isometry tests alone exhaust this restriction after parity elimination.')+'</div>');
}
$('geo').onchange=$('end').onclick=()=>search(true);$('step').oninput=()=>search();search(true);
function slices(){
 let n=+$('count').value, t=8+4*n;
 set('ct',n);set('budget',t+' of 64 units required');
 set('partial',t>64?'The first front vector contributes eight by itself. Fifteen unequal pencils would require at least sixty more. This exceeds the trace bound by four.':'This count alone fits. In every basis containing the first vector, the other fifteen overlaps sum to at most 56. Their minimum is at most 56/15, strictly below four.');
 let s=txt(20,19,'Minimum required overlap per basis vector','start','val');
 for(let i=0;i<16;i++){
  let a=i===0?8:i<=n?4:0,x=21+33*i;
  s+=rect(x,35,28,96,fog)+rect(x,131-a*12,28,a*12,i?jade:ink)+txt(x+14,150,i+1);
 }
 s+=txt(20,185,'Total required','start')+txt(517,185,'64 limit','end');
 s+=rect(21,194,496,22,fog)+rect(21,194,Math.min(64,t)*7.75,22,ink)+rect(517,194,Math.max(0,t-64)*7.75,22,rust)+rect(516,188,2,35,rust);
 set('bars',s);
}
$('count').oninput=slices;$('reset').onclick=()=>{$('count').value=15;slices()};slices();
