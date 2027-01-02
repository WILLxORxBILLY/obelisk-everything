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
function select(id,a,b,n,go){put(id,range(b-a+1,a).map(x=>'<option>'+x+'</option>').join(''));$(id).value=n;$(id).onchange=go}
function legend(keys,names,y){return keys.map((c,j)=>rect(j*141+9,y-11,12,12,c)+text(j*141+27,y,names[j],'start','tiny')).join('')}
function rank(){
 const q=+$('msg').value,r=+$('rankpick').value
 let p=text(40,19,'q  /  r →','middle','sm')
 for(let i=8;i<=32;i++)if(i%2===0)p+=text(70+(i-8)*20,41,i,'middle','sm')
 let row=data.descent.boxes[q-26]
 data.descent.boxes.forEach((t,i)=>{
  let y=52+25*i
  p+=text(34,y+16,t.q,'middle','val')
  for(let j=8;j<=32;j++){
   let x=61+(j-8)*20
   p+=rect(x,y,18,22, j*t.q<256?navy:j>t.cap?gray:j>t.best?red:teal)
   if(j===r&&q===t.q)p+=dot(x+9,y+11,7,'white')+dot(x+9,y+11,4,'#20202b')
  }
 })
 put('grid',svg(281,p+legend([teal,red,navy,gray],['Unresolved','Descent','Volume','Exterior'],263)))
 const cnt=row.rows.filter(v=>v[0]===r).length
 let reason=cnt?'Open':r*q<256?'Volume fails':r>row.cap?'Exterior test fails':'Kernel descent excludes'
 put('rankresult','<h2>'+reason+'</h2>At q = '+q+', the exterior ceiling is '+row.cap+'. The surviving integer ceiling is <b>'+row.best+'</b>. At r = '+r+', there are '+cnt+' remaining (p, d, b) triples.')
}
select('msg',26,32,32,rank);select('rankpick',8,32,26,rank);rank()
function angle(d){
 on(['seven','eight'],d-7)
 let p=text(10,23,'16 image dimensions  /  sign +, intermediate, sign −','start','sm')
 for(let i=0;i<16;i++)p+=rect(10+i*35,36,32,43,i<d?teal:i>=16-d?blue:gold)
 p+=text(10,112,'128 addresses in one parity orbit','start','val')
 for(let i=0;i<128;i++)p+=rect(10+i%16*35,132+Math.floor(i/16)*21,31,17,d===7?gray:i<32?navy:red)
 put('plane',svg(345,p+(d===8?legend([navy,red],['Capacity 32','Excess 96'],330):text(10,330,'Intermediate angles prevent joint diagonalization.'))))
 put('angles',d===8?'<h2>128 exceeds 32</h2>The two halves split exactly. Commuting projections would require equal multiplicities across every even sign flip. One occupied orbit already exceeds capacity.':'<h2>16 + 7 + 2 = 25</h2>Two dimensions remain at intermediate angles. A twelve-variable pencil into seven rows permits at most two common kernel columns. This is the only surviving rank-25 profile.')
}
$('seven').onclick=()=>angle(7);$('eight').onclick=()=>angle(8);angle(8)
function widths(){
 let r=+$('ret').value,[,n,j]=data.decision.ranks[r-8];$('rv').value=r
 let p=text(12,26,'One 32-level message','start','val')
 let x=i=>14+17*i
 for(let i=0;i<32;i++){
  let a=i<n,b=i>=32-n
  p+=rect(x(i),50,15,45,a?teal:gray)+rect(x(i),132,15,45,b?blue:gray)
  if(a&&b)p+=rect(x(i),99,15,29,red)
 }
 p+=text(16,115,'A','start','sm')+text(555,115,'B','end','sm')
 for(let i=0;i<=32;i+=4)p+=text(x(i),200,i,'middle','sm')
 p+=legend([teal,blue,red],['Half A','Half B','Overlap'],236)
 put('widths',svg(255,p))
 put('span','<h2>At least '+j+' dimensions in common</h2>Each support has at least '+n+' dimensions. Their sum can span at most 32. '+(r>22?'At this rank every local sharp message projection is excluded, including complex ones.':'All nonconstant real local sharp readouts fail.'))
}
$('ret').oninput=widths;widths()
function game(){
 let m=+$('inm').value,s=+$('outs').value
 const cs={half:teal,other:blue,volume:'#cbd5db',thin:red}
 let p=text(80,17,'s   /   smaller message allocation','start','sm')
 for(let j=0;j<=16;j++)p+=text(78+28*j,44,j,'middle','sm')
 for(let i=1;i<=15;i++)p+=text(43,49+21*i,i,'middle','sm')
 p+=text(16,60,'m','start','val')
 for(let [a,b,k,f,d]of data.decision.cells){
  let x=65+28*b,y=34+21*a
  p+=rect(x,y,26,19,cs[k])
  if(m===a&&s===b){
   p+=dot(x+13,y+9.5,8,'white')+dot(x+13,y+9.5,4,navy)
   put('cost','<h2>Loss ≥ '+Number(d).toExponential(5)+'</h2>'+({half:'At least eight real directions share 16 or fewer message levels.',other:'The complementary sector has at most 17 levels.',volume:'After clipping both systems the output volume is too small.',thin:'A three-copy positive comparison rejects this volume equality.'})[k])
   $('frac').textContent=f
  }
 }
 put('heat',svg(412,p+legend(Object.values(cs),['First half','Opposite','Volume','Thin slice'],399)))
}
select('inm',1,15,6,game);select('outs',0,16,12,game);game()
function join(){
 let k=+$('mix').value,d=data.split[k];$('mv').value=k
 let p=text(14,24,'Squared joint defect','start','val'), x=i=>68+60*i,y=v=>280-v*.5
 for(let i=0;i<=448;i+=64)p+=text(48,y(i)+4,i,'end','sm')+line(59,y(i),561,y(i),i===192?teal:gray,2)
 for(let a of data.split){
  let t=x(a.k),b=y(4*a.defect)
  p+=line(t,280,t,b,'#b6c5ca',3)+dot(t,b,k===a.k?10:6,k===a.k?red:navy)+text(t,302,a.k,'middle','sm')
 }
 put('curve',svg(341,p+text(310,334,'Number of phases i in each block','middle')))
 put('gap','<h2>'+4*d.defect+' across four blocks</h2>Block addresses '+d.collision.join(' and ')+' have inner product ('+d.overlap[0]+' + '+d.overlap[1]+'i) / 8. Orthogonal inputs would require zero.')
}
$('mix').oninput=join;join()
let flags=[1,1,1,0]
function native(){
 let f=data.force,l=f.effects,rows=f.rows
 let p=text(12,30,'Label','start','val')
 let same=(i,j)=>flags.every((v,k)=>!v||rows[k][i]===rows[k][j])
 let t=null
 for(let i=0;i<16;i++)for(let j=i+1;j<16;j++)if(!t&&l[i]!==l[j]&&same(i,j))t=[i,j]
 for(let i=0;i<16;i++)p+=text(100+30*i,30,i,'middle','sm')
 for(let [k,row] of [...rows,l].entries()){
  let y=48+41*k
  p+=text(10,y+21,k<4?'B '+f.probes[k]:'Goal','start','sm')
  row.forEach((v,i)=>{
    let x=86+30*i,off=k<4&&!flags[k]
    p+=rect(x,y,28,34,off?gray:k===4&&t&&t.includes(i)?red:v?teal:navy)+text(x+14,y+22,off?'·':v,'middle',off?'sm':'light')
  })
 }
 put('bits',svg(306,p+text(10,287,t?'Red marks opposite answers on identical selected readings.':'All active readings together determine the answer.')))
 put('choice',t?'<h2>'+t[0]+' and '+t[1]+' collide</h2>Both answers occur behind the same record.':'<h2>All cases determined</h2>The nonlinear target has no nonzero translation period.')
 put('choose',flags.map((z,i)=>'<button aria-pressed="'+!!z+'" class="'+(z?'on':'')+'" onclick="flags['+i+']^=1;native()">B '+f.probes[i]+'</button>').join(''))
}
$('reset').onclick=()=>{flags.fill(0);native()};$('fix').onclick=()=>{flags.fill(1);native()};native()
