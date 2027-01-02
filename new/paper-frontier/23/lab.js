const $=x=>document.querySelector(x),ink='#142f45',sub='#496475',teal='#00776a',amber='#b94821',ice='#e8f1f2',navy='#2d558e',light='#bbcbd1'
function rect(x,y,w,h,c,r=0){svg+='<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="'+r+'" fill="'+c+'"/>'}
function line(x,y,u,v,c=light,w=1,d=''){svg+='<line x1="'+x+'" y1="'+y+'" x2="'+u+'" y2="'+v+'" stroke="'+c+'" stroke-width="'+w+'" stroke-dasharray="'+d+'"/>'}
function dot(x,y,r,c){svg+='<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>'}
function txt(x,y,s,n=16,c=ink,b=400,a='start',font='Arial,sans-serif'){svg+='<text x="'+x+'" y="'+y+'" font-family="'+font+'" font-size="'+n+'" font-weight="'+b+'" fill="'+c+'" text-anchor="'+a+'">'+s+'</text>'}
function label(x,y,s,c=sub){txt(x,y,s,14,c,700)}
function head(title,caption){txt(35,31,'OBELISK    /    23      +      '+names[mode].toUpperCase(),14,teal,700);txt(35,74,title,35,ink,500,'start','Georgia,serif');txt(35,105,caption,17,sub);line(35,125,1125,125)}
function note(s){$('#note').textContent=s}
function select(s,list,n,f){controls+='<label>'+s+'<select onchange="'+f+';draw()">'+list.map((x,i)=>'<option value="'+i+'" '+(i===n?'selected':'')+'>'+x+'</option>').join('')+'</select></label>'}
function slider(s,k,v,min,max){controls+='<label>'+s+' <input type="range" min="'+min+'" max="'+max+'" value="'+v+'" oninput="'+k+'=+this.value;draw(false)" onchange="draw()"></label>'}
const names=['01  Square fans','02  Period cuts','03  Mixed bridges','04  Recovery','05  Reuse']
let mask=0
function pentagon(){
 controls+='<label>Flip a reflection '+[0,1,2,3,4].map(i=>'<button aria-pressed="'+!!(mask>>i&1)+'" onclick="mask^=1<<'+i+';draw()">'+String.fromCharCode(65+i)+'</button>').join('')+'</label>'
 head('Five returns expose a reuse failure','At grade 6 each negative-determinant block is nonscalar. The four commutations force the last two blocks to commute too.')
 label(35,167,'A     /     TRY TWO REFLECTIONS ON EACH VERTEX')
 let pts=[0,1,2,3,4].map(i=>[305+198*Math.sin(2*Math.PI*i/5),393-198*Math.cos(2*Math.PI*i/5)])
 let n=0
 pts.forEach(([x,y],i)=>{
 let j=(i+1)%5,[u,v]=pts[j],bad=((mask>>i^mask>>j)&1)!==+(i===4)
 line(x,y,u,v,bad?amber:teal,4,i===4?'8 5':'')
 dot((x+u)/2,(y+v)/2,17,bad?amber:teal)
 mid((x+u)/2,(y+v)/2,bad?'×':'✓',20,'white',700)
 n+=+bad
 })
 pts.forEach(([x,y],i)=>{dot(x,y,29,ink);mid(x,y+6,String.fromCharCode(65+i)+' • '+(mask>>i&1?'Z':'X'),16,'white',600)})
 label(608,167,'B     /     TRIANGLE ACTORS');label(901,167,'INDEX');label(1025,167,'BLOCK')
 D.pen.forEach((a,i)=>{
 rect(598,193+i*54,523,49,ice)
 txt(620,224+i*54,String.fromCharCode(65+i),17,sub,700)
 txt(663,224+i*54,a.join('   ⊕   '),18)
 mid(923,224+i*54,i%2?'X':'Z',18,navy,700)
 mid(1050,224+i*54,mask>>i&1?'Z':'X',18,teal,700)
 })
 txt(610,516,n+' violated relation'+(n===1?'':'s'),24,amber,700)
 txt(610,566,'Solid edges require commutation.',17)
 txt(610,595,'The dashed edge requires anticommutation.',17)
 txt(35,652,'A specific tensor assignment passes every test on four names. Each nonzero charge-zero grade has a five-name obstruction.',15,sub)
 note('Flip any reflection to move the failure. Even allowing arbitrary negative-determinant real two-by-two blocks cannot repair this assignment. Other assignments are not excluded.')
 return n
}
let svg,controls,mode=0,fid=2,fault=0,yaw=27,tilt=29,kind=1,test=7,val=D.cs[1].w[7],rank=2,pick=12,wave=13
function mid(x,y,s,n=15,c=ink,b=500){txt(x,y,s,n,c,b,'middle')}
function fan(){
 select('Fan',D.fans.map(([v],j)=>(j+1)+' · pole '+v[0]),fid,'fid=+this.value')
 slider('Turn','yaw',yaw,0,360);slider('Pitch','tilt',tilt,-75,75)
 select('Test',['All 15','Remove selected'],fault,'fault=+this.value')
 head('The triangle signs cancel in pairs','Each row uses four triangles around an equator. The last column includes the orientation correction.')
 label(35,163,'A     /     FAN '+(fid+1)+'   •   GRADE IDs')
 let [v,idx,r]=D.fans[fid],a=yaw*Math.PI/180,b=tilt*Math.PI/180
 let p=[[0,0,1],[0,0,-1],...[0,1,2,3].map(j=>[Math.cos(a+j*Math.PI/2),Math.sin(a+j*Math.PI/2),0])].map(([x,y,z])=>[239+185*x,374-185*(z*Math.cos(b)-y*Math.sin(b)),y*Math.cos(b)+z*Math.sin(b)])
 for(let j=2;j<6;j++){
 let h=j===5?2:j+1
 line(...p[1].slice(0,2),...p[j].slice(0,2),light,2,'5 5')
 svg+='<polygon points="'+[0,j,h].map(q=>p[q].slice(0,2).join(',')).join(' ')+'" fill="'+teal+'" opacity=".10"/>'
 }
 for(let j=2;j<6;j++){
 let h=j===5?2:j+1
 line(...p[0].slice(0,2),...p[j].slice(0,2),teal,2)
 line(...p[j].slice(0,2),...p[h].slice(0,2),amber,4)
 }
 ;[0,1,2,3,4,5].sort((i,j)=>p[i][2]-p[j][2]).forEach(j=>{let [x,y]=p[j];dot(x,y,19,j===0?teal:j===1?sub:ink);mid(x,y+5,v[j],14,'white',700)})
 mid(235,604,'Equator   '+[...v.slice(2),v[2]].join(' → '),16,amber,600)
 label(486,163,'B     /     TRIANGLE   1 – 30');label(1090,163,'RHS')
 let xor=Array(31).fill(0)
 D.fans.forEach((f,i)=>{
 let y=190+23*i
 if(i===fid)rect(455,y-12,668,23,ice)
 mid(474,y+5,i+1,13,i===fid?teal:sub)
 for(let j=0;j<31;j++){
 let x=499+19.4*j+(j===30?21:0),z=j===30?f[2]:+f[1].includes(j),off=i===fid&&fault
 if(!off)xor[j]^=z
 if(j===30)mid(x,y+5,z,15,off?light:amber,700)
 else rect(x-7,y-7,14,14,z?(off?light:i===fid?teal:navy):'#eff3f5',2)
 }
 })
 line(458,537,1123,537);mid(474,563,'Σ',17)
 xor.forEach((z,j)=>mid(499+j*19.4+(j===30?21:0),563,z,14,z?amber:sub,700))
 let n=xor.slice(0,30).reduce((a,b)=>a+b)
 txt(475,611,n?n+' triangle signs left unpaired':'Contradiction     0 = 1   mod 2',22,n?sub:amber,700)
 txt(35,652,'Octahedral incidence only. The coordinates used for drawing provide no metric on the controller.',15,sub)
 note('Turn the octahedron to see the opposite pole. Removing any selected row breaks this dependence. The orientation argument uses real determinant-one transport on the plane.')
 return n
}
function parity(x){let n=0;while(x){x&=x-1;n^=1}return n}
function links(){
 let d=D.cs[kind]
 select('Vanishing periods',['Core','Residual'],kind,'kind=+this.value;test=0;val=D.cs[kind].w[0]')
 select('Single failure',d.w.map((x,i)=>'Link '+(i+1)),test,'test=+this.value;val=D.cs[kind].w[test]')
 controls+='<label>Flip bit '+Array.from({length:d.n},(_,i)=>'<button aria-label="bit '+i+'" aria-pressed="'+!!(val>>i&1)+'" onclick="val^=1<<'+i+';draw()">'+(val>>i&1)+'</button>').join('')+'</label>'
 head('A pair of zero periods is unavoidable','Bars count assignments by their first failed link, in list order. The dots evaluate your current assignment.')
 label(36,164,'A     /     ALL '+(1<<d.n).toLocaleString('en-US')+' ASSIGNMENTS   •   LOG₂ (1 + COUNT)')
 let n=0,bad=[]
 d.r.forEach(([a,b],i)=>{
 let x=59+i*(kind?29:152),h=300*Math.log2(1+d.hist[i])/d.n,u=parity(a&val),v=parity(b&val)
 if(!(u||v)){bad.push(i+1);n++}
 if(i===test)rect(x-13,181,26,403,ice)
 rect(x-9,492-h,18,h,i===test?teal:navy,2);mid(x,511,i+1,12)
 dot(x,538,8,u?teal:light);dot(x,562,8,v?teal:light)
 if(!u&&!v)rect(x-10,579,20,5,amber)
 })
 label(35,622,'LINK INDEX     /     UPPER AND LOWER PERIODS     •     GREEN = ONE')
 let j=test
 rect(756,154,367,465,'#f1f6f7',6)
 label(781,191,'B     /     LINK '+(j+1)+'   •   GRADE '+d.b[j])
 d.L[j].forEach((a,i)=>{txt(781,237+42*i,a.join('    ⊕    '),21,ink);mid(1078,237+42*i,parity(d.r[j][i]&val),22,teal,700)})
 txt(781,334,d.hist[j]+' first failures',19,navy,600)
 txt(781,373,'Witness integer   '+d.w[j],16,sub)
 txt(781,403,'Current integer    '+val,16,sub)
 line(781,429,1095,429)
 txt(781,474,n+' failed link'+(n===1?'':'s'),27,amber,700)
 for(let k=0;k<n;k+=9)txt(781,510+k*3,bad.slice(k,k+9).join('   '),15,amber)
 note('Choose a link to load an assignment failing only that clause. The independent bits run from low to high. Flipping them tests the obstruction in the reduced system. These assignments need not extend to controllers.')
 return n
}
function bridges(){
 let choices=['0, 1','1, 0','1, 1','1, 2','2, 1']
 select('Product ranks',choices,rank,'rank=+this.value')
 select('Mixed actor',D.actors.map(a=>a[2]),pick,'pick=+this.value')
 head('Fifty linear tests before nonlinear gluing','Each cell is a real kernel dimension for one specific product. A zero rules out every invertible extension of that product.')
 label(35,167,'A     /     CORE LETTER  ×  RESIDUAL PAIR     •     RANKS  ('+choices[rank]+')')
 let dims=D.dims[rank]
 dims.forEach((n,j)=>{
 let x=91+(j%10)*59,y=229+Math.floor(j/10)*58
 if(j<10)mid(x+25,212,D.actors[j][1].join('/'),12,sub)
 if(j%10===0)mid(54,y+33,D.actors[j][0],16)
 if(j===pick)rect(x-4,y-4,58,58,ink,5)
 rect(x,y,50,50,n===0?amber:n===2?teal:navy,4)
 mid(x+25,y+32,n,20,'white',700)
 })
 ;[0,2,4].forEach((n,i)=>{dot(57+208*i,562,7,[amber,teal,navy][i]);txt(73+208*i,568,dims.filter(x=>x===n).length+' of dimension '+n,16)})
 let [i,p,x,edges]=D.actors[pick]
 label(732,167,'B     /     ACTOR   '+x+'   •   18 GRADE PAIRS')
 txt(732,213,[i,...p].join(' ⊕ ')+' = '+x,23,ink,600)
 edges.forEach(([a,b],j)=>{let X=732+191*(j%2),Y=245+35*Math.floor(j/2);rect(X,Y,173,31,j?ice:ink,3);mid(X+86,Y+21,a+'   ↔   '+b,16,j?ink:'white')})
 txt(35,633,dims.includes(0)?'This product fails before the sign test.':'An invertible choice reached the sign test and failed. Other choices remain open.',19,amber,600)
 note('The first pair is the seed. Square relations carry it to the other seventeen. The displayed rank pair identifies an example from checkpoint 18. It does not fix the matrices uniquely.')
 return dims[pick]
}
function recovery(){
 slider('Completed waves','wave',wave,0,13)
 let a=D.waves.flat(),n=198
 head('Recovering the active maps','Tree frames and seeds are counted from the start. Each wave uses only earlier data and one signed square per new edge.')
 label(36,171,'A     /     NEW EDGES PER WAVE');label(790,171,'B     /     MAPS KNOWN')
 let color=i=>i<6?teal:i<9?navy:amber
 a.forEach((z,i)=>{
 let x=46+54*i,h=.7*z
 rect(x,542-h,44,h,i<wave?color(i):ice,2)
 mid(x+22,531-h,z,14,i<wave?color(i):sub,700)
 mid(x+22,565,i+1,13)
 if(i<wave)n+=z
 })
 line(35,543,753,543)
 ;[[0,'Pure product'],[6,'Mixed'],[9,'Exterior']].forEach(([i,s])=>label(46+54*i,604,s,color(i)))
 txt(790,264,n+' / 2513',47,ink,600)
 rect(790,293,321,11,ice);rect(790,293,n*321/2513,11,teal)
 ;['134   frame edges','  14   pure chords','  50   mixed seeds',(n-198)+'   forced maps'].forEach((s,i)=>txt(790,365+42*i,s,20,ink))
 txt(790,586,'9,635 further square tests',19,amber,600)
 txt(35,652,'Replayed exactly on the eight-dimensional signed table. The fourteen returns use three tree-based locations.',15,sub)
 note('This schedule exposes the linear bridge kernels. The optimal single-station acquisition of checkpoint 22 uses 62 whole maps and 187 transitions under its own access assumptions.')
 return n
}
function draw(reset=true){
 svg='<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1160 680" role="img" aria-label="'+names[mode]+'"><title>'+names[mode]+'</title>';rect(0,0,1160,680,'white')
 controls='';[fan,links,bridges,recovery,pentagon][mode]()
 $('#plate').innerHTML=svg+'</svg>'
 if(reset)$('#tools').innerHTML=controls
 document.querySelectorAll('nav button').forEach((b,i)=>b.setAttribute('aria-pressed',i===mode))
}
$('nav').innerHTML=names.map((s,i)=>'<button onclick="mode='+i+';draw()">'+s+'</button>').join('')
$('#export').onclick=()=>{let a=document.createElement('a');a.href=URL.createObjectURL(new Blob([$('svg').outerHTML],{type:'image/svg+xml'}));a.download=names[mode]+'.svg';a.click();setTimeout(()=>URL.revokeObjectURL(a.href),3000)}
draw()
