const el=x=>document.getElementById(x), val=x=>+el(x).value, put=(x,y)=>el(x).innerHTML=y, range=n=>Array.from({length:n},(_,i)=>i)
const box=(x,y,w,h,c,r=1)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'" rx="'+r+'"/>'
const txt=(x,y,t,c='',a='middle',col='#19384a')=>'<text class="'+c+'" x="'+x+'" y="'+y+'" text-anchor="'+a+'" style="fill:'+col+'">'+t+'</text>'
const green='#08776b',red='#b44626',navy='#183849',ash='#e5edeb',gold='#eab66a'
function facts(e,rows){put(e,rows.map(([a,b])=>'<div><b>'+a+'</b>'+b+'</div>').join(''))}
function on(i,f){el(i).onclick=f}
const reps=data.extension.reps, parity=x=>x.toString(2).split('1').length%2===0
put('kind',reps.map((w,i)=>'<option value="'+i+'">k '+w.k+' · h '+w.g+' ('+w.copies+' bases)</option>').join(''))
for(let e of ['a','b'])put(e,range(64).map(x=>'<option value="'+x+'">'+(x||'Off')+'</option>').join(''))
function grid(){
 let w=reps[val('kind')],u=val('a'),v=val('b'),pass=i=>parity(i&u)||parity(i&v),bad=w.rows.filter(i=>!pass(i))
 let a=txt(9,23,'s / b','tiny','start')
 for(let i=0;i<8;i++)a+=txt(80+i*60,23,i,'val')+txt(24,i*41+60,i,'val')
 for(let i=0;i<64;i++){
 let x=52+60*(i%8),y=35+41*(i>>3),c=i===0?navy:!w.rows.includes(i)?ash:pass(i)?green:red
 a+=box(x,y,56,37,c,3)+txt(x+28,y+24,i,'','middle',c===ash?'#788c8c':'white')
 }
 ;['Zero','Hit','Missed','Excluded'].forEach((s,i)=>{a+=box(36+i*125,381,14,14,[navy,green,red,ash][i])+txt(56+i*125,393,s,'','start')})
 put('grid',a)
 put('verdict','<h2 class="'+(bad.length?'warn':'')+'">'+(bad.length?'Free at zero':'Zero is separated')+'</h2>'+bad.length+' misses among '+w.rows.length+' candidate signatures.'+(bad.length?'<p>Least twin by signature <b>0 and '+bad[0]+'</b>. Both readings vanish.</p>':'<p>No external survivor has both parities zero. Averaging removes them from the proof channel.</p>'))
 put('how','<b>'+w.allowed.length+' of 128</b> extensions pass on this base. The minimum is '+w.pins.length+' linear test'+(w.pins.length===1?'':'s')+'. '+(w.pins.length===2?'All 63 single masks fail.':'The empty reading fails.'))
}
function repair(single=false){let p=reps[val('kind')].pins;el('a').value=p[0];el('b').value=single?0:p[1]||0;grid()}
el('kind').value=2;el('kind').onchange=()=>repair();on('one',()=>repair(true));on('repair',()=>repair());el('a').onchange=el('b').onchange=grid;repair(true)
function price(){
 let q=val('q'),r=data.rank[q-19],w=r.rows[1],n=w.need
 facts('rank',[[q,'transmitted dimensions'],[r.rankLimit,'maximum retained rank'],[n,'required by the paired sectors']])
 let a='',X=i=>55+10.85*(i-19),Y=i=>258-13.5*i
 for(let j of [0,4,8,12,16])a+=box(49,Y(j),509,1,'#cedad9')+txt(34,Y(j)+4,j)
 for(let i of [19,25,32,40,48,56,64])a+=txt(X(i),279,i)
 for(let d of data.rank){
 let x=X(d.Q);a+=box(x-4,Y(d.rankLimit),8,258-Y(d.rankLimit),d.Q===64?green:'#95bdb9')+box(x-5.5,Y(d.rows[1].need)-2,11,4,d.Q===64?green:red)
 }
 a+=box(X(q)-1,34,2,227,navy)+txt(305,304,'Message dimension Q')+txt(8,18,'Retained rank','','start')+txt(252,18,'Upper limit','','middle',green)+txt(465,18,'Sector minimum','','middle',red)
 put('bars',a)
 put('proof','<h2>'+(q===64?'Attained at 64':'Excluded at '+q)+'</h2>In the noncommuting case each of two sectors needs multiplicity ⌈64 / '+q+'⌉ = '+w.minN+'. Its Pauli pair has size two, giving 4 × '+w.minN+' = '+n+' retained dimensions.<p>In the commuting case eight distinct characters each need multiplicity '+r.rows[0].minN+'.</p><b>Whitened rank bound &nbsp; r ≤ ⌊Q / 8⌋</b>')
}
el('q').oninput=price;for(let [e,q]of [['five',32],['last',63],['six',64]])on(e,()=>{el('q').value=q;price()});price()
let add=0
function globalPlot(){
 let t=val('t'),s=2*t+add,bits=2*(3*t-s),p=data.sectors.caps[Math.min(4,t-2)]
 facts('totals',[[s,'qubits targeted at T = '+t],[2*bits+2,'minimum single-Pauli rotations'],[(2**bits-1).toLocaleString('en-US'),'required coefficient cancellations']])
 let a='',x=i=>40+35.5*(i-4),y=j=>286-3.2*j
 for(let j=0;j<=80;j+=20)a+=box(39,y(j),507,1,'#c5d4d1')+txt(22,y(j)+4,j)
 for(let i=4;i<=18;i+=2)a+=txt(x(i),307,i)
 a+=box(x(t)-1,31,2,255,navy)
 for(let [f,c]of [[i=>2*i+add,green],[i=>3*i,navy],[i=>4*i+2-4*add,red]]){
 let z=range(15).map(j=>x(j+4)+','+y(f(j+4))).join(' ')
 a+='<polyline fill="none" stroke="'+c+'" stroke-width="3" points="'+z+'"/>'+box(x(t)-5,y(f(t))-5,10,10,c,5)
 }
 a+=txt(83,17,'Qubit target','','middle',green)+txt(260,17,'Clifford qubits','','middle',navy)+txt(459,17,'Rotation bound','','middle',red)+txt(299,324,'Writes T')
 put('growth',a)
 put('cut','<h2>Fixed suffix at the floor</h2>On a three-write prefix the preserving algebra has at most <b>'+p.cap.toLocaleString('en-US')+' of 4,096</b> dimensions in the integer relaxation. The largest possible single matrix factor has size at most 32.<p>Relaxed maximizing pairs &nbsp; '+p.blocks.map(([a,b])=>a+' × '+b).join(' + ')+'.</p>'+(add?'This test concerns saturation only. The selected target includes an extra qubit.':'This test allows arbitrary legal writer rotations.'))
}
el('t').oninput=globalPlot;on('floor',()=>{add=0;globalPlot()});on('extra',()=>{add=1;globalPlot()});globalPlot()
function heat(i){
 const z=data.contrast[i],color=t=>'rgb('+[228-220*t,237-118*t,235-128*t].join(',')+')'
 let a=''
 for(let k=0;k<16;k++){
 a+=txt(67+k*21,19,k,'tiny')+txt(43,40+k*21,k,'tiny')
 for(let j=0;j<16;j++)a+=box(57+21*j,27+21*k,20,20,color(z.values[16*k+j]/z.norm))
 }
 for(let k=0;k<101;k++)a+=box(423,55+2.8*k,20,3.1,color(1-k/100))
 for(let k=0;k<=4;k++)a+=txt(451,61+70*k,(1-k/4).toFixed(2),'','start')
 put('heat',a+txt(231,391,'Shift × sign mask  ·  16 × 16'))
 put('legend','<h2>'+z.indices.length+' exact traceless words</h2>Peak projection score <b>'+(z.peak/z.norm).toFixed(6)+'</b>.<p>'+(i==='standard'?'Indices 25, 136 and 145 form one readable Pauli triple.':'The old basis may still be rotated. No product with a nonidentity front Pauli can be readable.')+'</p>')
}
on('base',()=>heat('standard'));on('rotate',()=>heat('reflected'));heat('reflected')
