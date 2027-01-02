const $=x=>document.querySelector(x),ink='#142f45',sub='#496475',teal='#00776a',amber='#b94821',ice='#e8f1f2',navy='#2d558e',light='#bbcbd1'
function rect(x,y,w,h,c,r=0){svg+='<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="'+r+'" fill="'+c+'"/>'}
function line(x,y,u,v,c=light,w=1,d=''){svg+='<line x1="'+x+'" y1="'+y+'" x2="'+u+'" y2="'+v+'" stroke="'+c+'" stroke-width="'+w+'" stroke-dasharray="'+d+'"/>'}
function dot(x,y,r,c){svg+='<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>'}
function txt(x,y,s,n=16,c=ink,b=400,a='start',font='Arial,sans-serif'){svg+='<text x="'+x+'" y="'+y+'" font-family="'+font+'" font-size="'+n+'" font-weight="'+b+'" fill="'+c+'" text-anchor="'+a+'">'+s+'</text>'}
function label(x,y,s,c=sub){txt(x,y,s,14,c,700)}
function head(title,caption){txt(35,31,'OBELISK    /    24      +      '+names[mode].toUpperCase(),14,teal,700);txt(35,74,title,35,ink,500,'start','Georgia,serif');txt(35,105,caption,17,sub);line(35,125,1125,125)}
function note(s){$('#note').textContent=s}
function select(s,list,n,f){controls+='<label>'+s+'<select onchange="'+f+';draw()">'+list.map((x,i)=>'<option value="'+i+'" '+(i===n?'selected':'')+'>'+x+'</option>').join('')+'</select></label>'}
function slider(s,k,v,min,max){controls+='<label>'+s+' <input type="range" min="'+min+'" max="'+max+'" value="'+v+'" oninput="'+k+'=+this.value;draw(false)" onchange="draw()"></label>'}
const names=['01  Station cover','02  Gluing','03  Twist','04  Five returns']
let mode=0,svg,controls,good=new Set(D.good),focus=0,plate=D.fold.findIndex(r=>r.ts.join()==='6,26,65,194'),percent=100,yaw=31,pitch=24,face=2,drop=0,order=0
const stations=D.grid.flat().concat(D.outside.flat())
function mid(x,y,s,n=15,c=ink,b=500){txt(x,y,s,n,c,b,'middle')}
function toggle(v){good.has(v)?good.delete(v):good.add(v);focus=0;draw()}
function button(s,f){controls+='<button onclick="'+f+';draw()">'+s+'</button>'}
function star(j){
 good=new Set([...D.outside.flat(),...D.grid.flatMap(r=>r.filter((_,i)=>D.pairs[i].includes(String(j))))]);focus=0
}
function coverage(){
 for(let j=0;j<5;j++)button('Star '+j,'star('+j+')')
 button('Miss one','good=new Set(D.good);good.add(stations.find(x=>!good.has(x)));focus=0')
 button('All good','good=new Set(stations);focus=0')
 let lost=[]
 for(let i=0;i<D.sets.length;i+=4)if(good.has(D.sets[i])&&good.has(D.sets[i+1])&&good.has(D.sets[i+2])&&good.has(D.sets[i+3]))lost.push(i)
 if(lost.length>1)slider('Missed set','focus',focus,0,lost.length-1)
 let fail=lost.length?D.sets.slice(lost[focus],lost[focus]+4):[]
 head('Every four-station test needs a bad station','Try changing a grade. Blue means a proposed common form on its linked triangles. Orange marks a station without one.')
 label(38,158,'A     /     PRODUCT GRADES    •    COLUMNS ARE CORE PAIRS')
 function cell(x,y,v){
 let flag=fail.includes(v)
 svg+='<g role="button" tabindex="0" style="cursor:pointer" aria-label="Grade '+v+'" onclick="toggle('+v+')" onkeydown="if(event.key===\'Enter\')toggle('+v+')"><title>Toggle grade '+v+'</title>'
 if(flag)rect(x-3,y-3,57,43,ink,5)
 rect(x,y,51,37,flag?'#f9d057':good.has(v)?navy:amber,3)
 mid(x+25,y+24,v,16,flag?ink:'white',600)
 svg+='</g>'
 }
 D.grid.forEach((row,i)=>{
 mid(109+i*59,192,D.pairs[i],14,sub,700)
 mid(53,224+44*i,D.pairs[i],14,sub,700)
 row.forEach((v,j)=>cell(84+59*j,200+44*i,v))
 })
 label(726,158,'B     /     SIX REMAINING BLOCKS')
 D.outside.forEach((row,i)=>{
 mid(735,224+44*i,i===5?'∅':i,14,sub,700)
 row.forEach((v,j)=>cell(764+59*j,200+44*i,v))
 })
 line(724,482,1100,482)
 txt(725,529,(130-good.size)+' bad  /  '+good.size+' good',26,ink,600)
 txt(725,568,lost.length+' missed of 54,000',22,lost.length?amber:teal,700)
 txt(725,608,lost.length?'Missed quartet   '+fail.join(' · '):'All constraints hit',17,ink,600)
 txt(37,662,'Rows index residual pairs. Numbers in cells are the original eight-bit grade IDs.',15,sub)
 note('Toggle cells by click or Enter. A missed quartet contradicts the gluing theorem. A valid cover only satisfies these incidence constraints. It supplies no matrices.')
 return lost.length
}
function glue(){
 select('Template',D.fold.map((v,i)=>(i+1)+'  ·  '+v.ts.join(' / ')),plate,'plate=+this.value')
 slider('Square waves (%)','percent',percent,0,100)
 let r=D.fold[plate],k=Math.round(percent*r.waves.length/100),z=r.waves.slice(0,k).reduce((a,b)=>a+b,0)
 head('Extending four proposed form lines','Each square with three compatible sides forces the fourth. Matching grade numbers alone never merges copies.')
 label(34,163,'A     /     STATIONS    •    '+r.ts.join('   ·   '))
 let p=[[210,205],[374,315],[210,425],[46,315]]
 D.links[plate].forEach(([i,j])=>line(...p[i],...p[j],teal,3))
 r.ts.forEach((t,i)=>{dot(...p[i],23,ink);mid(p[i][0],p[i][1]+5,t,16,'white',700)})
 label(35,499,'COMPATIBLE COPY EDGES')
 r.history.forEach(([n,q],i)=>{rect(37,518+i*20,246*q/1600,12,navy,2);txt(302,529+i*20,q+' / '+n+' copies',13)})
 label(468,163,'B     /     COMPLETIONS PER WAVE   •   '+k+' OF '+r.waves.length)
 let m=Math.max(...r.waves)
 for(let j=0;j<=4;j++){let h=420-j*52;line(489,h,1111,h,ice);mid(466,h+5,Math.round(m*j/4),13,sub)}
 let dx=620/r.waves.length
 r.waves.forEach((n,j)=>{let h=n*208/m;rect(490+dx*j,420-h,Math.max(1,dx-.7),h,j<k?teal:light)})
 line(490+k*dx,201,490+k*dx,437,amber,2)
 ;[[r.initial,'selected edges'],[r.forest.length,'forest steps'],[z,'square pivots']].forEach(([n,s],j)=>{txt(480+213*j,505,n,34,ink,600);txt(480+213*j,530,s,15,sub)})
 txt(480,597,(r.initial+r.forest.length+z)+' / 2513   accounted for',27,teal,700)
 txt(35,660,'Accounting includes the full forest. During replay each new grade is installed only when needed.',15,sub)
 note('Edges at left join stations with an irreducible carried family. The bars count simultaneous completions between forest steps. All 53 templates are taken from the proof replay.')
 return r.initial+r.forest.length+z
}
function twist(){
 select('Square',D.faces.map(r=>'Face '+r[0]),face,'face=+this.value')
 slider('Turn','yaw',yaw,0,360);slider('Pitch','pitch',pitch,-75,75)
 head('A sign that triangles miss cannot lift','The six faces give 12 edges, each counted twice. The correction column sums to three. No binary edge choices can absorb it.')
 label(34,160,'A     /     GRADE GRAPH    •    FACE '+D.faces[face][0])
 let a=yaw*Math.PI/180,b=pitch*Math.PI/180,loc={},selected=D.faces[face][1]
 D.nodes.forEach(([v,x,y,z])=>{
 let u=x*Math.cos(a)-y*Math.sin(a),h=x*Math.sin(a)+y*Math.cos(a)
 loc[v]=[254+124*u,380+124*(h*Math.sin(b)-z*Math.cos(b)),h*Math.cos(b)+z*Math.sin(b)]
 })
 for(let k=0;k<2;k++)D.edges.forEach(([v,w],j)=>{if(+selected.includes(j)===k)line(...loc[v].slice(0,2),...loc[w].slice(0,2),k?teal:light,k?4:1.8)})
 Object.keys(loc).sort((i,j)=>loc[i][2]-loc[j][2]).forEach(v=>{let [x,y]=loc[v];dot(x,y,20,ink);mid(x,y+5,v,15,'white',600)})
 label(536,160,'B     /     UNSIGNED EDGE INCIDENCE');label(1083,160,'RHS')
 D.edges.forEach(([v,w],j)=>{mid(644+35*j,217,v,12,sub);mid(644+35*j,236,w,12,sub)})
 D.faces.forEach(([id,L,h],i)=>{
 let y=272+43*i
 if(i===face)rect(534,y-20,593,40,ice,4)
 txt(550,y+6,id,15,ink,600)
 D.edges.forEach((e,j)=>rect(631+35*j,y-13,26,26,L.includes(j)?(i===face?teal:navy):'#e9eef3',3))
 mid(1098,y+6,h,18,amber,700)
 })
 line(535,520,1124,520);txt(550,551,'sum',16,sub)
 D.edges.forEach((e,j)=>mid(644+35*j,551,D.faces.filter(f=>f[1].includes(j)).length,16,ink))
 mid(1098,551,3,19,amber,700)
 mid(829,614,'0 = 1    modulo two',25,amber,700)
 txt(35,655,'Projection of a binary three-cube with one vertex absent. The display coordinates impose no controller metric.',15,sub)
 note('The vertices are actual grades displayed in a three-bit basis. The fourth direction is the sum of the basis directions. The sign defect prevents the factor swap and the form sign from both being the mixed-actor character.')
}
const mul=(A,B)=>A.map(row=>row.map((_,j)=>row.reduce((r,x,k)=>r+x*B[k][j],0)))
function five(){
 select('Delete',['None','A','B','C','D','E'],drop,'drop=+this.value')
 slider('Permutation','order',order,0,119)
 let ids=D.orders[order].filter(i=>i!==drop-1)
 function calc(a,rev){return a.map(i=>D.maps[+rev][i]).reduce(mul)}
 let m=calc(ids,false),n=calc(ids.slice().reverse(),true),den=drop===5?1:3
 let tr=M=>M.reduce((s,r,i)=>s+r[i],0)
 function frac(x){return x%den?x+'/'+den:String(x/den)}
 head('Five distinct returns can be necessary','Exact anchored example. Deleting any letter restores a common nonsingular form. Try every order or remove a map.')
 let word=ids.map(i=>'ABCDE'[i]).join(' · ')
 ;[[m,'A     /     '+word],[n,'B     /     INVERSE WORD']].forEach(([M,s],k)=>{
 let x=83+568*k
 label(x,177,s)
 M.forEach((r,i)=>r.forEach((v,j)=>{let y=206+76*i,X=x+101*j;rect(X,y,95,70,v>0?navy:v<0?amber:ice,3);mid(X+47,y+43,frac(v),23,v?'white':sub,600)}))
 txt(x,576,'Trace    '+frac(tr(M)),28,ink,600)
 })
 txt(83,631,tr(m)===tr(n)?'This word has equal traces.':'Reversal changes the trace by '+frac(tr(n)-tr(m))+'.',21,tr(m)===tr(n)?sub:amber,700)
 note('All arithmetic here uses small integer numerators and one common denominator. This sharpness example is an abstract tuple. It is not a feasible Obelisk table.')
 return tr(m)-tr(n)
}
function draw(reset=true){
 svg='<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1160 680" role="img" aria-label="'+names[mode]+'"><title>'+names[mode]+'</title>';rect(0,0,1160,680,'white')
 controls='';[coverage,glue,twist,five][mode]()
 $('#plate').innerHTML=svg+'</svg>'
 if(reset)$('#tools').innerHTML=controls
 document.querySelectorAll('nav button').forEach((b,i)=>b.setAttribute('aria-pressed',i===mode))
}
$('nav').innerHTML=names.map((s,i)=>'<button onclick="mode='+i+';draw()">'+s+'</button>').join('')
$('#export').onclick=()=>{let a=document.createElement('a');a.href=URL.createObjectURL(new Blob([$('svg').outerHTML],{type:'image/svg+xml'}));a.download=names[mode]+'.svg';a.click();setTimeout(()=>URL.revokeObjectURL(a.href),3000)}
draw()
