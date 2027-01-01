const $=s=>document.querySelector(s), V=(x,y,z)=>new THREE.Vector3(x,y,z), t='#48e0cc',r='#ff896d',g='#ffcb68',w='#dfedf1',sl='#6588ab',dark='#29455c',purple='#bdabfb';
const stage=$('#stage'),root=$('#view'),labelbox=$('#labels'),scene=new THREE.Scene(),cam=new THREE.OrthographicCamera(-7,7,5,-5,.1,100);
let renderer;
try{renderer=new THREE.WebGLRenderer({alpha:true,antialias:true,preserveDrawingBuffer:true});renderer.setPixelRatio(Math.min(devicePixelRatio,2));root.append(renderer.domElement)}catch(err){console.warn('Using precomputed projections')}
let a=.5,b=.62,zoom=1,tab=0,base=[.44,.65],group,labels=[],xy=null;
const hemi=new THREE.HemisphereLight(0xeff8ff,0x8eaacb,1.75);scene.add(hemi);
for(const [p,i] of [[[3,8,4],2.2],[[-6,3,-7],1.5]]){let l=new THREE.DirectionalLight(0xffffff,i);l.position.set(...p);scene.add(l)}
function render(){
 let W=stage.clientWidth,H=stage.clientHeight,aspect=W/H,half=Math.max(tab===5?5.38:4.15,6.45/aspect)/zoom;
 if(!renderer){$('.legend').style.display='none';root.style.cssText='background:center / contain no-repeat url('+fallback[tab]+')';$('.front').textContent='FIXED IMAGE • WEBGL OFF';$('.tools').style.display='none';labelbox.innerHTML='';return}
 if(renderer.domElement.clientWidth!==W||renderer.domElement.clientHeight!==H)renderer.setSize(W,H);
 Object.assign(cam,{left:-half*aspect,right:half*aspect,top:half,bottom:-half});cam.position.set(24*Math.sin(a)*Math.cos(b),24*Math.sin(b),24*Math.cos(a)*Math.cos(b));cam.lookAt(0,0,0);cam.updateProjectionMatrix();renderer.render(scene,cam);
 labels.forEach(([node,v])=>{let p=v.clone().project(cam);node.style.left=(p.x+1)*W/2+'px';node.style.top=(1-p.y)*H/2+'px'})
}
function reset(){[a,b]=base;zoom=1;render()}
$('#reset').onclick=reset;$('#top').onclick=()=>{a=0;b=1.568;zoom=1;render()};
root.onpointerdown=e=>{xy=[e.clientX,e.clientY];root.setPointerCapture(e.pointerId)};
root.onpointermove=e=>{if(!xy)return;a-=(e.clientX-xy[0])*.008;b=Math.min(1.568,Math.max(-1.47,b+(e.clientY-xy[1])*.008));xy=[e.clientX,e.clientY];render()};root.onpointerup=root.onpointercancel=()=>xy=null;
root.onwheel=e=>{e.preventDefault();zoom=Math.min(4,Math.max(.6,zoom*Math.exp(-e.deltaY*.001)));render()};
new ResizeObserver(render).observe(stage);
$('#save').onclick=()=>{let x=document.createElement('canvas'),c=x.getContext('2d'),W=stage.clientWidth,H=stage.clientHeight;x.width=2*W;x.height=2*H;c.scale(2,2);c.fillStyle='#102030';c.fillRect(0,0,W,H);c.drawImage(renderer.domElement,0,0,W,H);c.font='12px monospace';c.textAlign='center';labels.forEach(([n])=>{let px=parseFloat(n.style.left),py=parseFloat(n.style.top);c.fillStyle='#102030';c.fillRect(px-n.offsetWidth/2,py-10,n.offsetWidth,19);c.fillStyle=n.style.color;c.fillText(n.textContent,px,py+4)});c.textAlign='left';c.fillStyle=w;c.fillText($('#title').textContent,16,23);c.fillText($('.legend').innerText,16,H-13);let link=document.createElement('a');link.href=x.toDataURL();link.download='Obelisk-'+tab+'.png';link.click()}
function point(s,p,c=w){let n=document.createElement('i');n.textContent=s;n.style.color=c;labelbox.append(n);labels.push([n,V(...p)])}
function mesh(geo,color,pos,opacity=1,flat=false){
 let mat=new THREE.MeshStandardMaterial({color,roughness:.58,metalness:.14,transparent:opacity<1,opacity,depthWrite:opacity===1,side:THREE.DoubleSide,flatShading:flat})
 let m=new THREE.Mesh(geo,mat);m.position.set(...pos);group.add(m);return m
}
function ball(p,size,c,o=1){return mesh(new THREE.SphereGeometry(size,18,16),c,p,o)}
function box(p,size,c,o=1){return mesh(new THREE.BoxGeometry(...size),c,p,o)}
function line(pts,c,o=1){let m=new THREE.Line(new THREE.BufferGeometry().setFromPoints(pts.map(p=>V(...p))),new THREE.LineBasicMaterial({color:c,transparent:true,opacity:o}));group.add(m)}
function tube(pts,c,rad=.04,o=1){let path=new THREE.CatmullRomCurve3(pts.map(p=>V(...p)));return mesh(new THREE.TubeGeometry(path,Math.max(16,pts.length*2),rad,8,false),c,[0,0,0],o)}
function clear(){
 if(group){group.traverse(x=>{if(x.geometry)x.geometry.dispose();if(x.material)x.material.dispose()});scene.remove(group)}
 group=new THREE.Group();scene.add(group);labels=[];labelbox.innerHTML='';
 let grid=new THREE.GridHelper(14,28,0x628393,0x547184);grid.material.transparent=true;grid.material.opacity=.21;grid.position.y=-2.7;group.add(grid)
 $('#mini').innerHTML=''
}
const range=(id,name,min,max,value,step=1)=>'<div class="ctl"><label for="'+id+'">'+name+'<output id="'+id+'Out"></output></label><input id="'+id+'" type="range" min="'+min+'" max="'+max+'" step="'+step+'" value="'+value+'"></div>';
const toggle=(id,txt,checked=false)=>'<div class="ctl"><label>'+txt+'<input type=checkbox id="'+id+'" '+(checked?'checked':'')+'></label></div>'
const choose=(id,items)=>'<select aria-label="Choose a case" id="'+id+'">'+items.map(x=>'<option>'+x+'</option>').join('')+'</select>'
const read=id=>+$('#'+id).value,yes=id=>$('#'+id).checked,val=(id,x)=>$('#'+id+'Out').value=x
function stats(rows,txt,bad=false){$('#values').innerHTML=rows.map(([n,l])=>'<div><strong>'+n+'</strong><span>'+l+'</span></div>').join('');$('#finding').innerHTML=txt;$('#finding').className=bad?'warn':''}
const legend=(...items)=>$('.legend').innerHTML=items.map(([c,name])=>'<b style="background:'+c+'"></b>'+name+' ').join('')
const pages=[
['Reader','01 / STEP ASSEMBLY  •  109 SOLIDS','Acquisition','Four reads, one sign','Four bars mark a minimum schedule for signed return. Select a complete word and lift the bars to inspect the binary anchor patterns.',range('lift','Exploded view',0,100,38)+choose('word',data.histories.map(h=>h.word))+toggle('installed','Restrict acquisition to single actors'),[.43,.72],
'The schedule reads 68, 103, 103, 68 at stages 2, 3, 6, 7. Light inserts encode one bits. Stage 5 is amber. The base measures 218 × 88 mm. The assembled height is 18 mm.',
'This is a scale teaching model. Its dimensions are design choices. An actual reader needs stage access, the selected anchor and a noninterfering comparison. The bars do not implement physical sensing.',
'The two independent searches test all fixed panels. The formula passes the native build test at two ANDs and fails at one. The STEP file was reimported and checked for solid overlap.'],
['Continuation','02 / ADMISSIBLE PREFIXES','Obelisk • joint controller','An act with no motion','Each vertex is an admitted prefix. Amber edges commit E without moving the target. A highlighted path traces a particular history.',choose('word',data.histories.map(h=>h.word))+range('depth','Committed letters',0,9,5)+toggle('receipt','Record the stationary commitment')+toggle('go','Require a productive commit at every step'),[-.21,.42],
'The grade-change log has 207 classes over 231 prefixes. Twenty-four pairs collide across the E boundary. One E-issued bit restores the exact history to this log.',
'The displayed tree assumes the nine-letter grammar. Every branch permits completion. Forcing progress excludes indefinite waiting. It leaves a choice at 37 nonterminal prefixes.',
'Swift Core compiled 60 legal and 85 signed classes plus the refusal sink. Boundary.obl tests all 48 sides of the 24 stationary transitions.'],
['Vacuum','03 / HORIZON  •  SMOOTH FAMILY','390 • Vacuum collapse','Agreement at every order','Eight smooth functions coincide before the crossing. Time runs to the right. Depth separates labels for display. Height is the measured value, scaled ×4.',range('time','Sample time',.05,1,.5,.01)+range('prec','Absolute error bound 10⁻ᵖ',1,12,4),[-.35,.42],
'All derivatives vanish at zero. In this example a sufficiently accurate sample at t = ½ separates eight labels. For a continuous Hilbert cube of labels no finite continuous vector of readings is injective.',
'These curves are flat-function examples, not solutions of Einstein’s equations. The manuscript supplies a conditional embedding by the full post-crossing jet. It need not supply a finite exact measurement.',
'<a href="P11#L3383-L3409">Smooth futures ↗</a> · Horizon.obl tests the discrete codes. The report proves a finite-resolution compactness result.'],
['Fluid','04 / TRANSFER SCALES  •  NORMALIZED','388 • Navier–Stokes','An infinite chain in finite time?','Each ring marks an epoch. Radius represents length. Vertical separation follows elapsed time. The centre follows an illustrative bounded drift.',range('ratio','Length ratio ρ',.2,1,.65,.01)+range('epochs','Epochs drawn',2,12,7)+toggle('clock','Duration proportional to length squared',true)+toggle('pass','Assume passage through every boundary',true),[.52,.26],
'With ℓ₀ = 1, ℓⱼ = ρʲ and Δtⱼ = ℓⱼ², the infinite duration is 1/(1−ρ²) if ρ < 1. Dropping that clock or allowing a blocked passage breaks the inference.',
'An analytic scale model, not a fluid simulation. Actual blowup also requires a single smooth evolution, uniform estimates, localization and a growing witness. The ring rotation carries no physical meaning.',
'<a href="P4#L1175-L1256">Transfer criterion ↗</a> · Transfer.obl separates the clock and arrival assumptions.'],
['Gravity','05 / PROJECTED MOMENTS  •  2 SITES','391 • Newtonian observation','What one plane hides','The horizontal plane sees the same moments for four reflected configurations. Solid points are one pair. Ghosts show reflections. Select a second plane to resolve one elevation.',choose('reflect',['+ +','+ −','− +','− −'])+toggle('xz','Read the XZ quadrupole sign')+toggle('yz','Read the YZ quadrupole sign'),[-.57,.42],
'On this bank the signs of Im M₂ on XZ and YZ recover the two elevations. Their XOR reports opposite sides. Either single sign leaves that target free.',
'Two prescribed paths with known in-plane positions, positive weights and nonzero heights. The illustration uses 0.42 display units per coordinate unit. Access to the extra planes is supplied.',
'<a href="P8#L400-L435">Reconstruction from one plane ↗</a> · Tides.obl verifies the comparison logic after projection.'],
['Tensor','06 / SIGN MATRIX  •  4 × 4','389 • Arithmetic tensor curve','What survives composition?','Rows are early bits ab. Columns are late bits cd. Positive products rise above the plane. Negative products fall below it.',range('copies','Independent copies',1,12,5)+choose('query',['One product','Individual signs','Adjacent pair products']),[.59,.59],
'The four signed rows have three normalized types. Two rows differ only by a global minus. Joint parity questions can reuse that orientation information.',
'Only the 16 attained bit patterns and the full Cartesian product of copies enter this calculation. One-way, deterministic, zero-error communication. It is an elementary sign tensor, not an arithmetic curve.',
'<a href="P17#L6422-L6468">Simultaneous measurements ↗</a> · Joint.obl and 135 exact parity-family tests.'],
['Stream','07 / CHANGE STREAM  •  NO CLOCK','Acquisition • event stream','A sign before the finish','Top rows show the two comparison changes at each actual step. Below, the receiver sees only nonzero pairs in order. Scrub the true step to reveal the gap.',choose('word',data.histories.map(h=>h.word))+range('depth','Actual commits • hidden from receiver',0,9,7)+toggle('strip','Allow locally legal dead ends'),[.16,.42],
'68 and 103 see A as 11, B as 10, C as 01. D and E disappear. Five visible events settle the eventual sign. The sixth certifies completion on the admitted prefixes.',
'Simultaneous, noiseless monitoring from the root, with no merged events. The sign forecast assumes eventual completion. Elapsed time and the visible event count are different resources.',
'Eight dead ends mimic complete streams. FalseFinish.obl checks the missing D count. Of 105 pairs of distinct nonzero response patterns, 12 recover sign and none recover the complete word.'],
['Agency','08 / LOCAL RULE  •  251 PREFIXES','Decision • progress assumed','How much choice is needed?', 'Each step either lets any local actor fire, or spends one override to select the actor. Bright paths show every response under one optimal policy. Faint paths show what it excludes.',choose('goal',['Finish either way','Finish positive','Finish negative'])+toggle('stall','Allow indefinite waiting even after selection'),[-.19,.36],
'Local rules admit 18 dead ends. With progress, an optimal policy guarantees completion in at most two overrides, a positive result in two or a negative one in four.',
'The controller sees the full prefix and can enforce an enabled choice. The opponent chooses every unregulated step. A selection with no guarantee of execution cannot prevent endless delay.',
'Viability.obl tests viability and inevitability. The policy file stores the minimax decision for every local prefix and all three goals. A separate budget search checks the minima.']
]
function draw(){
 clear();
 if(tab===0){
 let f=read('lift')/100;val('lift',Math.round(f*100)+'%')
 for(const p of parts){let geo=new THREE.BufferGeometry();geo.setAttribute('position',new THREE.Float32BufferAttribute(p.xyz,3));geo.setIndex(p.idx);geo.computeVertexNormals();let m=mesh(geo,'#'+p.color,[0,(-10-16*f+p.lift*f)/20,0],1,true);m.rotation.x=-Math.PI/2;m.scale.setScalar(.05)}
 for(let j=0;j<9;j++){let x=(j-4)*1.2;point(String(j+1),[x,-.51-.8*f,2.55],j===4?g:w)}
 for(let j of [2,3,6,7]){
 let x=(j-5)*1.2,yy=1.14+1.1*f,cc=j===2||j===7?t:r;
 line([[x,.35+.4*f,0],[x,yy,0]],cc);point(cc===t?'68':'103',[x,yy+.06,0],cc)}
 const h=data.histories[$('#word').selectedIndex],v=h.bits,sign=h.sign?'−':'+';let s=yes('installed')
 $('#mini').textContent='abcd = '+v.join('')+'   →   '+sign+'   •   grade 128';
 stats([[s?6:4,'Fixed sign'],[s?5:4,'Adaptive sign'],[s?8:7,'Fixed history']],s?'Displayed four-bar design is unavailable under this menu. Six fixed single-actor tests suffice.':'<b>Minimum panel.</b> The four displayed reads give the sign for all 44 words. Three further reads identify the exact word.',s)
 legend([t,'A ⊕ B'],[r,'A ⊕ C'],[g,'Stationary E'])
 }
 if(tab===1){
 const h=$('#word').value,d=read('depth'),rc=yes('receipt'),go=yes('go');val('depth',d)
 let pos={},all=data.prefixes;
 for(const u of all){let l=u.h.length,hit=data.histories.map((x,i)=>x.word.startsWith(u.h)?i:-1).filter(i=>i>=0);
 let p=[(l-4.5)*1.08,(u.x-187)/44,(hit[0]+hit.at(-1)-43)*.104];pos[u.h]=p;
 let chosen=h.startsWith(u.h)&&l<=d,cc=l===5?g:l===9?(u.h===h?t:data.histories[hit[0]].sign?r:t):sl;
 ball(p,chosen?.112:.046,chosen?(l===5?g:w):cc);
 if(l){let last=pos[u.h.slice(0,-1)];if(chosen)tube([last,p],l===5?g:t,.04);else line([last,p],cc,.62)}
 }
 let q=all.find(v=>v.h===h.slice(0,d)),p=pos[q.h];ball(p,.17,g);point((q.h||'root')+' · '+q.x,[p[0],p[1]+.52,p[2]],g)
 $('#mini').textContent='Current offers   '+(q.offers.join('  ')||'FINISH')+'  /  signed class '+q.s
 stats([[rc?231:207,'Log classes'],[rc?0:24,'Hidden E pairs'],[go?5:'∞','Worst E step']],(rc?'The committed E is recorded. ':'<b>'+h.slice(0,4)+'</b> and <b>'+h.slice(0,5)+'</b> give the same changes. ')+(go?'Every run from the root commits E on step five.':'Allow waiting and no finite E deadline follows.'),!rc||!go)
 legend([t,'Chosen history'],[g,'E / cursor'],[r,'Negative leaf'])
 }
 if(tab===2){
 let time=read('time'),pr=read('prec'),e=10**(-pr);val('time',time.toFixed(2));val('prec',pr);
 const y=(i,x)=>x<=0?0:Math.exp(-1/x**2)*((i>>2)+((i>>1)&1)*x+(i&1)*x*x),pt=(i,x)=>[8*x-3,-1.75+4*y(i,x),.91*(i-3.5)]
 box([-3,0,0],[.015,4.6,7.4],w,.14);box([8*time-3,0,0],[.018,4.6,7.4],g,.21)
 let z=[];for(let i=0;i<8;i++){let c=i&4?t:r;tube(Array.from({length:71},(_,j)=>pt(i,-.25+1.25*j/70)),c,.032);ball(pt(i,time),.095,g);z.push(y(i,time))}
 z.sort((x,y)=>x-y);let gap=Math.min(...z.slice(1).map((x,i)=>x-z[i]))
 point('t = 0',[-3,2.54,0]);point('t = '+time.toFixed(2),[8*time-3,2.54,0],g)
 $('#mini').textContent='F(t) = exp(−1/t²) · (a + bt + ct²) for t > 0'
 stats([[8,'Labels'],[gap.toExponential(1),'Min gap'],[gap>2*e?'Yes':'No','Robust']],gap>2*e?'The minimum gap exceeds twice the error. One sample separates all eight labels.':'At least two possible measurement intervals intersect. This precision cannot guarantee recovery.',gap<=2*e)
 legend([r,'a = 0'],[t,'a = 1'],[g,'Sample'])
 }
 if(tab===3){
 let rho=read('ratio'),clock=yes('clock'),pass=yes('pass'),n=read('epochs'),u=clock?rho*rho:1;
 val('ratio',rho.toFixed(2));val('epochs',n);
 let sum=k=>u===1?k:(1-u**k)/(1-u),points=[]
 for(let j=0;j<n;j++){
 let L=rho**j,ang=j*1.46,cx=.75*L*Math.cos(ang),cz=.75*L*Math.sin(ang),cy=-2.3+4.65*sum(j)/sum(n);
 points.push([cx,cy,cz]);let c=pass||j<2?(j%2?t:sl):r;
 let ring=mesh(new THREE.TorusGeometry(L*2.9,Math.max(.002,L*.048),10,100),c,[cx,cy,cz],!pass&&j>=2?.26:1);ring.rotation.x=Math.PI/2;
 ball([cx,cy,cz],.065,c);if(j)line(points.slice(-2),g)
 }
 point('ℓ₀ = 1',[3.85,-2.3,0]);point(pass?'epoch '+(n-1):'passage withheld',[0,2.92,0],pass?t:r);
 let ok=pass&&clock&&rho<1;stats([[sum(n).toFixed(3),'Σ proposed Δt'],[ok?(1/(1-u)).toFixed(3):pass?'∞':'?','Limit'],[(rho**(n-1)).toPrecision(2),'Last scale']],!pass?'A scale list can be written even when the next operation cannot be reached. Faded rings are proposals.':ok?'The squared-length clock is summable. The estimate alone says nothing about fluid singularity.':'The supplied durations do not sum to a finite limit.',!ok)
 $('#mini').textContent='ℓⱼ = ρʲ   /   Δtⱼ = '+(clock?'ℓⱼ²':'1')+'   /   vertical range normalized'
 legend([t,'Even epochs'],[sl,'Odd epochs'],[g,'Centre drift'])
 }
 if(tab===4){
 let k=$('#reflect').selectedIndex,X=yes('xz'),Y=yes('yz'),s=k<2?1:-1,q=k%2?-1:1
 box([0,0,0],[8,.02,8],sl,.26);if(X)box([0,0,0],[8,5,.02],t,.18);if(Y)box([0,0,0],[.02,5,8],r,.18)
 let P=(x,y,z)=>[x*.42,z*.42,-y*.42];for(let i=0;i<3;i++){let a=[0,0,0];a[i]=i===2?7:10;line([[0,0,0],P(...a)],w);point('XYZ'[i],P(...a))}
 for(let [x,y,z,c,m] of [[3,0,4*s,t,1],[0,4,3*q,r,2]]){
 let p=P(x,y,z),ghost=P(x,y,-z);ball(p,.28*m**.33,c);ball(ghost,.25,c,.28);ball(P(x,y,0),.09,w);line([p,ghost],c);point('β'+m+'  '+(z>0?'+':'−')+Math.abs(z),[p[0]+.47,p[1]+.44,p[2]],c)
 for(let f of [1,-1])line([P(x===0?-5:x,y===0?-5:y,f*z),P(x===0?5:x,y===0?5:y,f*z)],c,f===1?1:.29)
 }
 ball([0,0,0],.13,g);let n=4/(X?2:1)/(Y?2:1);stats([[n,'Candidates'],[X?s>0?'+':'−':'?', 'XZ sign'],[Y?q>0?'+':'−':'?', 'YZ sign']],n===1?'Both sites identified. They are on '+(s===q?'the same side.':'opposite sides.'):'Same-side and opposite-side worlds still agree on all retained readings.',n>1)
 $('#mini').textContent='Im M₂ × 3125     XZ '+(X?24*s:'—')+'     YZ '+(Y?48*q:'—')
 legend([t,'Site 1'],[r,'Site 2'],[sl,'XY plane'])
 }
 if(tab===5){
 let k=read('copies'),j=$('#query').selectedIndex;val('copies',k)
 let M=[[1,-1,-1,1],[-1,1,1,1],[-1,1,1,-1],[1,-1,1,1]],bits=['00','01','10','11']
 for(let i=0;i<4;i++){point(bits[i],[-4.2,0,(i-1.5)*1.93]);point(bits[i],[(i-1.5)*1.93,0,4.25])
 for(let l=0;l<4;l++){let sign=M[i][l];box([(l-1.5)*1.93,sign*.86,(i-1.5)*1.93],[1.63,1.72,1.63],sign>0?t:r)}}
 box([0,0,0],[7.9,.02,7.9],w,.18)
 let n=j===0?2*3**k-2**k:j===1?4**k:k===1?1:4**k-2**(k-1)
 stats([[n.toLocaleString('en-US'),'Messages'],[Math.ceil(Math.log2(n)),'Bits'],[2*k,'All signs · bits']],j===0?'Product messages = 2 · 3ᵏ − 2ᵏ. The first one-bit saving over preserving all signs is at five copies.':j===1?'Each early row must be recoverable. There are four choices per independent copy.':k===1?'One copy has no adjacent pair, so the target is empty.':'Adjacent products discard a common flip only when every copy permits both orientations.')
 $('#mini').innerHTML='<table><tr><th>ab / cd</th>'+bits.map(x=>'<th>'+x+'</th>').join('')+'</tr>'+M.map((v,i)=>'<tr><th>'+bits[i]+'</th>'+v.map(n=>'<td class="'+(n>0?'y':'n')+'">'+(n>0?'+':'−')+'</td>').join('')+'</tr>').join('')+'</table>'
 legend([t,'+1'],[r,'−1'],[w,'Zero plane'])
 }
 if(tab===6){
 let h=$('#word').value,d=read('depth'),ss=h.slice(0,d),visible=x=>x.replace(/[DE]/g,''),v=visible(ss);val('depth',d)
 let pool=yes('strip')?Object.keys(policy.menu).map(h=>({h})):data.prefixes,matching=pool.filter(z=>visible(z.h)===v),candidates=data.histories.filter(z=>visible(z.word).startsWith(v)),signs=new Set(candidates.map(z=>z.sign))
 let colors={A:t,B:r,C:purple,D:sl,E:g},X=i=>(i-4)*1.06;
 for(let j=0;j<2;j++){point(j?'103':'68',[-5.28,1.1,2*j-2],w);line([[-4.8,.24,2*j-2],[4.8,.24,2*j-2]],sl)}
 for(let i=0;i<9;i++){
 let ch=h[i],active=i<d;point(active?ch:'·',[X(i),2.15,-1],active?colors[ch]:sl)
 for(let j=0;j<2;j++){let dv=active&&(j?'AC':'AB').includes(ch)?1.14:.06;box([X(i),.25+dv/2,2*j-2],[.7,dv,.82],active?colors[ch]:sl)}
 }
 for(let i=0;i<6;i++){
 let x=(i-2.5)*1.41,ch=v[i];box([x,-1.46,1.9],[1.13,.35,1.28],ch?colors[ch]:sl,ch?1:.22);point(ch?ch+' '+({A:'11',B:'10',C:'01'})[ch]:'·',[x,-.88,1.9],ch?colors[ch]:sl)}
 $('#mini').textContent='Observed   '+(v||'∅')+'   /   '+candidates.length+' possible complete words'
 stats([[v.length,'Visible'],[matching.length,'Prefixes'],[signs.size===1?(candidates[0].sign?'−':'+'):'?','Final sign']],(matching.every(z=>z.h.length===9)?'Finish certain. ':v.length===6?'A dead end matches this complete stream. ':'Finish unconfirmed. ')+(signs.size===1?'Every compatible completion agrees on sign.':'Both signs remain possible.'),signs.size>1)
 legend([t,'A'],[r,'B'],[purple,'C'],[sl,'D'],[g,'E'])
 }
 if(tab===7){
 let goal=['finish','positive','negative'][$('#goal').selectedIndex],p=policy.policies[goal],hold=yes('stall')
 let live=new Set(['']),pos={},ends=Object.keys(policy.menu).filter(h=>!policy.menu[h].length),outcomes=0,control=0
 for(let h of Object.keys(policy.menu).sort((a,b)=>a.length-b.length)){
 let hit=ends.map((x,i)=>x.startsWith(h)?i:-1).filter(i=>i>=0),q=[(h.length-4.5)*1.03,(policy.grades[h]-188)/52,(hit[0]+hit.at(-1)-61)*.066];pos[h]=q
 let parent=h.slice(0,-1),op=p[parent].decision;
 if(h&&live.has(parent)&&(op==='allow'||op==='choose '+h.at(-1)))live.add(h)
 let active=live.has(h),dead=p[h].cost===99&&h.length<9&&!policy.menu[h].length,paid=p[h].decision.startsWith('choose'),cc=dead?r:active?(paid?g:t):sl;
 if(active&&paid)control++;if(active&&h.length===9)outcomes++
 ball(q,dead?.081:active?(paid?.13:.076):.038,cc,active||dead?1:.47)
 if(h){if(active)tube([pos[parent],q],hold?sl:cc,.031);else line([pos[parent],q],dead?r:sl,.27)}
 }
 point(hold?'wait ↺':'start',[...[-4.64,-.57,0]],hold?r:t)
 stats([[hold?'∞':p[''].cost,'Overrides'],[18,'Dead ends'],[hold?'—':outcomes,'Policy leaves']],hold?'A single infinite wait at the root defeats every policy. The displayed tree assumes commits.':'Each amber vertex enforces one enabled actor. The budget counts the most costly single run.',hold)
 $('#mini').textContent='Root decision   '+p[''].decision+'   /   '+control+' choice sites across paths'
 legend([t,'Free step'],[g,'Override'],[r,'Dead end'])
 }
 render()
}
function select(i){
 tab=i;let [name,title,type,head,intro,ctrl,angle,result,limits,proof]=pages[i];base=angle;
 for(let [s,v] of Object.entries({'#title':title,'#type':type,'h2':head,'#intro':intro,'#controls':ctrl,'#result':result,'#limits':limits,'#proof':proof}))$(s).innerHTML=v;
 document.querySelectorAll('nav button').forEach((x,j)=>{x.className=i===j?'on':'';x.setAttribute('aria-pressed',i===j)})
 ;[a,b]=base;zoom=1;draw()
}
pages.forEach((p,i)=>{let b=document.createElement('button');b.innerHTML='<span>0'+(i+1)+'</span>'+p[0];b.onclick=()=>select(i);$('nav').appendChild(b)})
$('#controls').oninput=draw;select(0);
