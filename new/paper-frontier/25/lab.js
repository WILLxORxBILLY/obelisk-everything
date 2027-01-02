const $=x=>document.querySelector(x),ink='#142f45',sub='#496475',teal='#00776a',amber='#b94821',ice='#e8f1f2',navy='#2d558e',light='#bbcbd1'
function rect(x,y,w,h,c,r=0){svg+='<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="'+r+'" fill="'+c+'"/>'}
function line(x,y,u,v,c=light,w=1,d=''){svg+='<line x1="'+x+'" y1="'+y+'" x2="'+u+'" y2="'+v+'" stroke="'+c+'" stroke-width="'+w+'" stroke-dasharray="'+d+'"/>'}
function dot(x,y,r,c){svg+='<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>'}
function txt(x,y,s,n=16,c=ink,b=400,a='start',font='Arial,sans-serif'){svg+='<text x="'+x+'" y="'+y+'" font-family="'+font+'" font-size="'+n+'" font-weight="'+b+'" fill="'+c+'" text-anchor="'+a+'">'+s+'</text>'}
function label(x,y,s,c=sub){txt(x,y,s,14,c,700)}
function head(title,caption){txt(35,31,'OBELISK    /    25      +      '+names[mode].toUpperCase(),14,teal,700);txt(35,74,title,35,ink,500,'start','Georgia,serif');txt(35,105,caption,17,sub);line(35,125,1125,125)}
function note(s){$('#note').textContent=s}
function select(s,list,n,f){controls+='<label>'+s+'<select onchange="'+f+';draw()">'+list.map((x,i)=>'<option value="'+i+'" '+(i===n?'selected':'')+'>'+x+'</option>').join('')+'</select></label>'}
function slider(s,k,v,min,max){controls+='<label>'+s+' <input type="range" min="'+min+'" max="'+max+'" value="'+v+'" oninput="'+k+'=+this.value;draw(false)" onchange="draw()"></label>'}
const names=['01  The six faces','02  Forced comparisons','03  Split core','04  Uniform instability']
let template=0,at=15,mode=0,q=0,mask=0,twist=1,yaw=29,pitch=25,face=2,how=100,caseNo=0,svg,controls
function mid(x,y,s,n=15,c=ink,b=500){txt(x,y,s,n,c,b,'middle')}
function charged(){select('Charge',['Zero','One'],q,'q=+this.value')}
function btn(s,f){controls+='<button onclick="'+f+';draw()">'+s+'</button>'}
function toggle(i){mask^=1<<i;draw()}
function par(x){let h=0;while(x){x&=x-1;h^=1}return h}
function bits(){return D[q].faces.map(([j,r,b])=>par(r&mask)^(twist*b))}
function circuit(){
 charged();select('Control',['Repairable','Twisted'],twist,'twist=+this.value')
 select('Highlight',D[q].faces.map(r=>'Square '+r[0]),face,'face=+this.value')
 slider('Yaw','yaw',yaw,0,360);slider('Pitch','pitch',pitch,-65,65);btn('Clear flips','mask=0')
 let a=yaw*Math.PI/180,b=pitch*Math.PI/180,p={},s=D[q],row=s.faces[face][1],v=bits(),total=v.reduce((x,y)=>x^y)
 head('One obstruction survives every edge flip','Charge '+q+'    /    The two controls differ by a quarter rotation on mixed actors. Click a column to reverse its edge sign.')
 label(34,164,'A    /    GRADES AND SELECTED SQUARE');label(526,164,'B    /    SIX DISCREPANCIES OVER THE BINARY FIELD')
 s.nodes.forEach(([k,x,y,z])=>{
 let u=x*Math.cos(a)-y*Math.sin(a),h=x*Math.sin(a)+y*Math.cos(a)
 p[k]=[252+116*u,386+116*(h*Math.sin(b)-z*Math.cos(b)),h*Math.cos(b)+z*Math.sin(b)]
 })
 for(let r of [0,1])s.edges.forEach(([x,y],i)=>{if(r===((row>>i)&1))line(...p[x].slice(0,2),...p[y].slice(0,2),mask>>i&1?amber:r?teal:light,r?4:2,mask>>i&1?'6 3':'')})
 Object.keys(p).sort((x,y)=>p[x][2]-p[y][2]).forEach(k=>{let [x,y]=p[k];dot(x,y,20,ink);mid(x,y+5,k,15,'white',600)})
 rect(519,249+41*face,604,39,ice)
 s.faces.forEach(([j],i)=>{txt(530,274+i*41,j,16);mid(1099,274+i*41,v[i],18,v[i]?amber:teal,700)})
 mid(1099,229,'bit',14,sub,700)
 s.edges.forEach(([x,y],j)=>{
 let X=619+37*j,on=mask>>j&1
 svg+='<g role="button" tabindex="0" style="cursor:pointer" aria-label="Flip '+x+' to '+y+'" onclick="toggle('+j+')" onkeydown="if(event.key===\'Enter\')toggle('+j+')">'
 rect(X-17,187,34,355,on?'#fff0e8':'transparent',4)
 mid(X,208,x,13,sub);mid(X,228,y,13,sub)
 s.faces.forEach(([,r],i)=>rect(X-13,255+41*i,26,26,(r>>j)&1?on?amber:i===face?teal:navy:'#e2e9ee',3))
 mid(X,526,on?'−':'+',22,on?amber:sub,700)
 svg+='</g>'
 })
 txt(529,524,'Sign',15,sub);line(521,552,1122,552)
 txt(524,592,'Sum modulo two',21);mid(1096,592,total,26,total?amber:teal,700)
 txt(525,628,total?'Global lift fails':'Global lift exists for this control',21,total?amber:teal,600)
 txt(35,639,'Actors   1   ·   7   ·   19   ·   21',17,sub)
 note('Each column occurs twice. The six-square sum ignores every edge sign. The projected grades form a three-bit cube with one vertex omitted and a fourth direction equal to the other three added by XOR. The controls use 16 dimensions.')
 return total
}
function stream(){
 charged();slider('Replay (%)','how',how,0,100)
 let s=D[q],schedule=s.phases,k=Math.round(how*schedule.length/100),h=schedule.slice(0,k)
 head('Every remaining face is forced','Charge '+q+'    /    Each step uses one local relation with a single missing comparison. A direct triangle check contributes at most one rank.')
 label(36,162,'A    /    RANK ACCOUNTING')
 let P=s.start,N=s.seed,A=s.initial
 ;[[A,'automatic or installed cells'],[P,'initial augmented rank'],[N,'direct triangle checks'],[P+N,'final augmented rank']].forEach(([v,l],i)=>{
 let y=214+i*90
 txt(38,y,v.toLocaleString('en-US'),29,ink,600);txt(38,y+24,l,16,sub)
 rect(38,y+38,336,6,ice);rect(38,y+38,336*v/2379,6,i===2?amber:navy)
 })
 label(448,162,'B    /    PROPAGATION IN PROOF ORDER')
 let palette=[navy,teal,'#86528e',amber],height=220
 for(let j=0;j<90;j++){
 let from=Math.floor(j*schedule.length/90),to=Math.floor((j+1)*schedule.length/90),y=418
 rect(450+7.4*j,198,6,height,ice)
 palette.forEach((c,t)=>{let u=height*schedule.slice(from,Math.min(to,Math.max(k,from))).split(t).length/(to-from)-height/(to-from);y-=u;rect(450+7.4*j,y,6,Math.max(0,u),c)})
 }
 ;['Cubes','Prisms','Tetrahedra','Fans'].forEach((x,j)=>{
 let u=452+j*165;rect(u,450,12,12,palette[j]);txt(u+21,461,x,15)
 txt(u,499,(h.split(j).length-1).toLocaleString('en-US'),23,palette[j],700)
 })
 let count=k+A+N
 txt(446,572,count.toLocaleString('en-US')+' of '+(A+N+schedule.length).toLocaleString('en-US')+' comparisons',28,ink,600)
 txt(446,607,k?'Most recent cell   '+s.ids[k-1]+'    ·    '+(s.ids[k-1]<s.facesN?'square':'triangle'):'Ready for the first inference',16,sub)
 txt(38,656,'Equal-width bins follow the actual pivot order. Colors give the shares of the four relation families.',15,sub)
 note('The seed checks and initial comparisons are installed first. The rank lower bound applies to this last-unknown procedure. It is independent of the cost of obtaining actual matrices.')
 return count
}
function branch(){
 select('Core mask',['1','11','13'],caseNo,'caseNo=+this.value')
 head('Four sign tables survive the split-core test','This branch assumes real core weights. A survivor still owes simultaneous matrix realizations and the global sign bit.')
 label(35,165,'A    /    RETAINED CASES BY CORE MASK');label(662,165,'B    /    LARGEST LOCAL TRIPLE COMPONENT')
 D[0].cases.forEach(([code,arr],i)=>{
 let y=222+89*i
 if(i===caseNo)rect(27,y-34,589,77,ice,5)
 txt(42,y+6,code,20,ink,600)
 arr.forEach((c,j)=>{let x=108+j*31;rect(x,y-14,26,27,[teal,amber,navy][c],3);mid(x+13,y+5,j,12,'white',700)})
 })
 ;['Survives','Signed contradiction','Link contradiction'].forEach((s,i)=>{rect(37,488+32*i,15,15,[teal,amber,navy][i],3);txt(63,501+32*i,s,16)})
 D[0].hist.forEach(([k,h],j)=>{let y=216+j*46;mid(690,y+5,k,15,sub);rect(730,y-12,h*5.6,23,teal,2);txt(742+h*5.6,y+5,h,15,ink,700)})
 txt(666,558,'Names',14,sub);txt(731,558,'Number of grades',14,sub)
 txt(36,630,'172 rigid names    /    18,387 placements',24,ink,600)
 txt(662,630,'Minimum shared on each edge    6',20,ink,600)
 note('Green cases give the histogram on the right after fixing the omitted pair by permutation. The 450 linked triples identify an alternating form line. Its sign may reverse under transport.')
}

function draw(reset=true){
 svg='<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1160 680" role="img" aria-label="'+names[mode]+'"><title>'+names[mode]+'</title>';rect(0,0,1160,680,'white')
 controls='';[circuit,stream,branch,windowPlot][mode]()
 $('#plate').innerHTML=svg+'</svg>'
 if(reset)$('#tools').innerHTML=controls
 document.querySelectorAll('nav button').forEach((b,i)=>b.setAttribute('aria-pressed',i===mode))
}
$('nav').innerHTML=names.map((s,i)=>'<button onclick="mode='+i+';draw()">'+s+'</button>').join('')
$('#export').onclick=()=>{let a=document.createElement('a');a.href=URL.createObjectURL(new Blob([$('svg').outerHTML],{type:'image/svg+xml'}));a.download=names[mode]+'.svg';a.click();setTimeout(()=>URL.revokeObjectURL(a.href),3000)}
draw()
function windowPlot(){
 const P=D[0].plans,u=P[template]
 select('Four stations',P.map(p=>p.ts.join('  ·  ')),template,'template=+this.value')
 slider('Insertion row', 'at', at,0,15)
 head('Four stations control the entire charge-zero action','Bound these short traces for every pair of returns. Rank three bounds the missing direction. The frames can then be glued.')
 label(36,166,'A   /   THE TRACE TRANSFORM');label(554,166,'B   /   TRANSPORT THROUGH A PRESCRIBED QUARTET')
 const s=(a,b)=>a&2&&b&1?-1:1
 for(let i=0;i<16;i++){
  const a=i>>2,b=i%4
  const y=204+i*23
  if(i===at)rect(30,y-2,474,23,ice)
  txt(46,y+15,i+'',14,i===15?amber:sub,700)
  for(let j=0;j<16;j++){
   const c=j>>2,d=j%4
   const x=80+j*23
   const h=(a^b^c^d)?0:s(a,c)*s(a^c,b)*s(a^b^c,d)
   rect(x,y,19,19,h>0?teal:h<0?amber:'#e4ebf0',2)
   if(h)mid(x+9.5,y+15,h>0?'+':'−',15,'white')
  }
  txt(463,y+14,i===15?'omit':2+parcount(i)+'',14,i===15?amber:sub,600)
 }
 function parcount(v){let c=0;while(v){v&=v-1;c++}return c}
 txt(38,596,'Row '+at+'    /    '+['I','X','Z','XZ'][at>>2]+'  M  '+['I','X','Z','XZ'][at%4]+'  N    /    '+(at===15?'rank 4 residual':(2+parcount(at))+' letters'),17,ink,700)
 txt(555,221,u.ts.join('   ·   '),32,ink,600)
 const ns=[u.initial,u.forest.length,u.waves.reduce((a,b)=>a+b,0)]
 let x=555
 ns.forEach((n,i)=>{let w=550*n/2513;rect(x,250,w,24,[navy,amber,teal][i]);x+=w})
 ns.forEach((n,i)=>{let x=555+i*181;txt(x,318,n.toLocaleString('en-US'),25,[navy,amber,teal][i],700);txt(x,341,['Selected edges','New frames','Forced edges'][i],15,sub)})
 label(555,403,'NEW EDGES IN EACH SQUARE COMPLETION WAVE')
 let d=550/u.waves.length,top=Math.max(...u.waves)
 u.waves.forEach((v,i)=>rect(555+i*d,555-122*v/top,d*.83,122*v/top,teal))
 line(555,556,1105,556)
 txt(555,588,u.waves.length+' waves   /   peak '+top+'   /   '+ns.reduce((a,b)=>a+b,0).toLocaleString('en-US')+' edges covered',17,ink,700)
 note('Rows are indexed by ordered insertions from I, X, Z, XZ. Columns index the two first-factor components. Each row has squared norm four. The last row costs six letters and is omitted. Forest steps interleave with the displayed completion waves. The result is a uniform gap in a finite test, with no numerical gap value asserted.')
}
