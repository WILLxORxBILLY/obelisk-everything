function table(x,y,n,get,size,emph){
 for(let i=0;i<n;i++)for(let j=0;j<n;j++){
    let v=get(i,j),p=x+size*j,q=y+size*i
    box(p,q,size-2,size-2,emph(i,j)?gold:v?blue:pale)
    txt(p+size/2-1,q+size*.62,v,Math.min(size*.5,20),v&&!emph(i,j)?'white':ink,700,'middle')
 }
}
function project(){
 $('controls').innerHTML=sel('ix','Symmetry case',C.map((x,i)=>i+' · '+(x[2]?'residual':'core')+' side'),ix)
 bind('ix',v=>ix=v)
 let [a,b,t,n]=C[ix]
 head('5,888 signatures fail outside the product','6,142 ORDERED SIGNATURES')
 box(25,130,1005,24,rust);box(1030,130,44,24,green)
 txt(25,184,'Removed   ·   5,888 with a rank-two factor',17,rust,700);txt(1074,184,'254 remain open',17,green,700,'end')
 txt(25,235,'82 symmetry cases',20,ink,700)
 C.forEach(([a,b,t,n],i)=>{
    let x=25+37*(i%10),y=257+31*Math.floor(i/10)
    box(x,y,34,28,i===ix?gold:n?rust:green,i,2);txt(x+17,y+19,i,13,i===ix?ink:'white',700,'middle')
 })
 txt(437,235,'Rank two',20,ink,700);txt(770,235,'Complement',20,ink,700)
 table(437,256,10,(i,j)=>1^a[i]*b[j],26,()=>false)
 table(770,256,10,(i,j)=>a[i]*b[j],26,()=>false)
 txt(438,540,'Rows are core triples. Columns are residual triples.',15,gray)
 line(24,556,1076,556)
 txt(25,590,'Case '+ix+'   /   '+n+' candidates examined',19,ink,700)
 txt(1075,590,'All assignments excluded',18,rust,700,'end')
 $('note').textContent='Teal cases closed without a new phase candidate. Rust cases triggered additional angle tests. Gold marks your selection. Cases overlap and share deductions, so these counts depend on search order.'
 $('detail').textContent='The complement has a two-element group on the '+(t?'residual':'core')+' side. Patterns in lexicographic triple order   '+a.join('')+'  ×  '+b.join('')
 rows=[['case','core','residual','side','examined'],...C.map(([a,b,t,n],i)=>[i,a.join(''),b.join(''),t,n])]
}
function parity(x){let r=0;while(x){x&=x-1;r^=1}return r}
function state(k,skip){
 let w=E.map(()=>0),b=0
 R.forEach(([j,h,path,acts,r,m,pairs],i)=>{if(i!==skip){for(let [e,c]of pairs)w[e]+=h*c;b+=h*parity(m&(1+2*k))}})
 return [w,b]
}
function relation(){
 $('controls').innerHTML=sel('face','Square',R.map(([j],i)=>(i+1)+' · face '+j),face)+sel('omit','Test',['Keep all','Erase selected'],Number(omit))+'<label>20-bit change mask <input id="mask" type="number" min="0" max="1048575" value="'+mask+'"></label>'
 bind('face',i=>face=i);bind('omit',v=>omit=!!v);bind('mask',v=>mask=Math.max(0,Math.min(1048575,Math.floor(v)||0)))
 let [w,b]=state(mask,omit?face:-1),bad=w.filter(Boolean).length
 head(bad?'Erasure leaves '+bad+' exposed edges':'Every angle cancels. The required sum is odd.','135 EDGES   /   20 FREE BITS')
 txt(25,140,'Signed incidence',19,ink,700);txt(700,140,'Selected circuit',19,ink,700)
 box(25,162,648,350.4,'#f3f7fa')
 rows=[['row','face','weight','path','actors','required','erased','edge','coefficient']]
 R.forEach(([j,h,path,acts,r,m,pairs],i)=>{
    let y=162+4.8*i,v=parity(m&(1+2*mask))
    box(25,y,648,4.8,i===face?'#ffe79b':i%2?'#edf3f6':'#f6f9fa',i)
    for(let [e,c]of pairs){
      box(25+4.8*e,y,4.6,4.6,i===face&&omit?gray:h*c>0?green:rust,i)
      rows.push([i+1,j,h,path.join(' '),acts.join(' '),v,Number(i===face&&omit),E[e].join('-'),h*c])
    }
 })
 w.forEach((v,i)=>box(25+4.8*i,520,4.7,9,v?rust:pale))
 let [j,h,t,acts,r,m]=R[face]
 txt(700,178,'Face '+j+'   ·   weight '+(h>0?'+1':'−1'),17,blue,700)
 const V=[[740,233],[986,233],[986,368],[740,368]]
 V.forEach(([x,y],i)=>{let [u,v]=V[(i+1)%4];line(x,y,u,v,green,3);let X=(x+u)/2,Y=(y+v)/2;box(X-26,Y-14,52,28,'white');txt(X,Y+5,acts[i%2],16,green,700,'middle')})
 V.forEach(([x,y],i)=>{box(x-32,y-17,64,34,ink,'',4);txt(x,y+6,t[i],16,'white',700,'middle')})
 txt(700,430,'Required bit   '+parity(m&(1+mask*2)),18,ink,700)
 txt(700,467,'Integer sum   '+b,18,ink,700)
 txt(700,504,'Edges left   '+bad,19,bad?rust:green,700)
 txt(25,563,'Teal  +1     Rust  −1     Gold  selected square',16,ink,700)
 txt(25,593,'Rows are weighted faces. Columns are actual edges. The strip below shows uncancelled columns.',15,gray)
 $('note').textContent=bad?'The shortened relation cannot certify failure. Its sum still contains unknown angles.':'All 135 column sums vanish. The parity is one on the full affine family, so none of the 1,048,576 assignments in this guard can work.'
 $('detail').textContent='Path '+t.concat(t[0]).join(' → ')+'    ·    coefficients '+R[face][6].map(([i,c])=>E[i].join('–')+' ('+h*c+')').join(', ')
}
const bit=(x,i)=>x>>i&1, val=(x,i,j)=>bit(x[0],x[1]?j:i)
function query(x){
 let [v,z,p,q]=x,j=range(6).find(i=>bit(v,i)!==bit(v,0))||0
 return [j,range(6).map(i=>bit(v,i)),j?[val(x,0,j),p]:[p,q]]
}
function readout(){
 $('controls').innerHTML=sel('record','Product record',D.map(([v,z,p,q],i)=>i+' · '+v.toString(2).padStart(6,'0').split('').reverse().join('')+' / '+(z?'column':'row')+' / '+p+q),record)+sel('stage','Revealed',['Six diagonals','All eight calls'],stage)
 bind('record',i=>record=i);bind('stage',i=>stage=i)
 let x=D[record],[j,d,r]=query(x),others=D.filter(y=>x[0]===y[0]&&(!stage||query(y)[2].join('')===r.join('')))
 head('Six diagonal bits leave '+(j?4:3)+' possible records','BASE GRADE 133    /    '+record+' OF 0–253')
 txt(25,144,'Ordered cross table',20,ink,700)
 table(25,171,6,(i,k)=>val(x,i,k),56,(i,k)=>i===k||stage&&j&&i===0&&k===j)
 txt(406,144,'First round   ·   one shared vector',19,ink,700)
 d.forEach((v,i)=>{box(406+i*50,169,44,42,gold);txt(428+i*50,197,v,19,ink,700,'middle')})
 txt(406,258,'Second round',19,ink,700)
 txt(406,292,j?'Read entry (1, '+(j+1)+') and the first surface bit.':'Read both surface bits. The cross table is constant.',17,gray)
 txt(406,330,stage?'Responses   '+r.join('   '):'Responses hidden',19,blue,700)
 txt(406,386,'Records still possible   ·   '+others.length,19,ink,700)
 others.forEach(([v,z,p,q],i)=>txt(406,419+26*i,(j?(z?'column':'row'):'constant')+'     /     surfaces '+p+q,17,green,700))
 line(25,540,1075,540)
 txt(25,580,'Gold marks the queried cells. Unqueried values are shown for inspection.',16,gray)
 txt(1075,580,'8 adaptive   /   13 fixed',18,blue,700,'end')
 $('note').textContent='In the first round the row and column models have identical answers. A single off-diagonal entry can distinguish them whenever the diagonal is nonconstant.'
 $('detail').textContent='First core loop   '+P[0].join(' → ')+'    ·    residual loop   '+P[6+j].join(' → ')
 rows=[['record','vector','column','surface1','surface2','diagonal','extraColumn','lastTwo'],...D.map((v,i)=>{let [j,d,r]=query(v);return [i,...v,d.join(''),j?j+1:'none',r.join('')]})]
}
function draw(){
 document.querySelectorAll('nav button').forEach((b,i)=>b.classList.toggle('sel',page===i))
 ;[project,relation,readout][page]()
 $('window').innerHTML=s+'</svg>'
 $('window').querySelectorAll('[data-i]').forEach(e=>e.onclick=()=>{if(page===0)ix=+e.dataset.i;else face=+e.dataset.i;draw()})
}
function check(){
 let code=new Set(D.map(x=>query(x).slice(1).flat().join('')))
 let [w,b]=state(0,-1),z=R.reduce((v,r)=>v^r[5],0)
 let ok=code.size===254&&z===1&&w.every(x=>!x)&&C.length===82&&R.every((r,i)=>state(0,i)[0].filter(Boolean).length===4)
 $('audit').textContent=ok?'82 cases · 73 erasures · 254 codes verified':'Data mismatch';return ok
}
document.querySelectorAll('nav button').forEach((b,i)=>b.onclick=()=>{page=i;draw()})
$('test').onclick=check
function download(type){
 let a=document.createElement('a'),url=URL.createObjectURL(new Blob([type==='svg'?s+'</svg>':rows.map(l=>l.join(',')).join('\n')],{type:type==='svg'?'image/svg+xml':'text/csv'}));a.href=url;a.download=['Projection','Cylinder','Stripe'][page]+'.'+type;a.click();setTimeout(()=>URL.revokeObjectURL(url),1000)
}
$('save').onclick=()=>download('svg');$('csv').onclick=()=>download('csv')
draw()
