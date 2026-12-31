const J=@audit@, C=@cycle@, blocks=@blocks@, lags=@lags@, packet=@packet@, words=@words@;
const w0=4/147,base=36/49,axisD=6/7,high=J.overlaps.reduce((s,v)=>s+v), f9=x=>x.toFixed(9),incr=(id,n)=>$(id).value=n;
function toFold(u){choose(axisD,u/(1-base));$('root').scrollIntoView()}
function risk(R,H){
 const E=(1-Math.sqrt(1-R**2))/2,d=(1+R)/2;
 if(H<=R/2+E)return E;
 let l=E,h=.5;for(let k=0;k<60;k++){let t=(l+h)/2,a=Math.sqrt(1-t),b=Math.sqrt(t);if((1-2*R*a*b)/(1-R*R)+Math.max(0,H*(a+b)/(1+R)-b)**2/(d-H*H/d)>1)l=t;else h=t}
 return h
}
const ord=x=>Math.log2(x&-x),count=x=>C.counts[0][x/16-1];
for(const id of ['ga','gb']) set(id,range(8).map(i=>'<option>'+16*(i+1)+'</option>').join(''));
let types,G,js,rr,score;
function graph(){
 let d=Math.min(...G.map(x=>x&-x)),n=256/d,pt=i=>[230+152*Math.sin(i*tau/n),190-152*Math.cos(i*tau/n)],route='',j=js[0];
 for(let z of G)for(let i=0;i<n;i++)if(z<128||i<n/2)route+=line(pt(i),pt((i+z/d)%n),ord(z)===j?teal:red,2.3);
 for(let i=0;i<n;i++)route+=dot(pt(i),19,i%2?blue:teal)+'<text x="'+pt(i)[0]+'" y="'+(pt(i)[1]+4)+'" style="fill:#fff;font-size:13px" text-anchor="middle">'+(i*d)+'</text>';
 set('graph',svg(route,382));set('graphKey','Vertices carry both lifts of each low point. '+(js.length==1?'Every step changes bit '+j+'. The graph admits two colors.':'A red edge closes an odd walk. Two binary replies cannot label all four members of every block.'));
 let b=val('payload'),mode=$('binding').selectedIndex,sz=js.length===1?1281:1537;
 set('payloadN',b);
 set('layers',table([['Initial',b],['Matched cut',512*b],['Further live layers',js.length>2?'At least two':js.length===1?256*b:256*b+' + '+256*b],['Sharp end',512*b],['Closed dimension',mode?'Infeasible':js.length>2?'≥ '+sz*b:sz*b]]));
 set('bindingNote',mode===1?'An equal-profile copy reproduces all the answers. Requiring its rejection makes the value-only experiment infeasible.':mode===2?'Without a later reply, exact phase recovery forces orthogonal images. The displayed optimum is impossible.':js.length===1?'Read bit '+j+', then bit 8. Rotate each second pair by a quarter turn.':js.length===2?'Read bits '+js[1]+', 8 and '+j+'. Two rotations of subspaces compress the continuing layers.':'The three-bit lower bound applies. More than two valuations require a separate synthesis test.')
}
function front(){
 let r=$('kind').selectedIndex,A=val('ga'),B=val('gb'),z=B==128||r?0:val('blend');
 $('partA').hidden=!!r;$('extra').hidden=!!r||B==128;set('typeB',r?'Four-set gap':'Angle 76 gap');set('shareB',fmt(z));
 types=r?[[0,0,.6,0],[128,B,.4,.75]]:[[75,A,J.weights[0],J.nodes[0]],[76,B,(1-z)*J.weights[1],J.nodes[1]],[76,128,z*J.weights[1],J.nodes[1]]].filter(t=>t[2]>0);
 G=[...new Set(types.map(t=>t[1]).filter(Boolean))];js=[...new Set(G.map(ord))].sort((a,b)=>a-b);
 let R=r?.4:high,H=r?B===128?.4:0:(A==128?J.overlaps[0]:0)+(B==128?1:z)*J.overlaps[1],E=risk(R,H),S0=risk(R,0),u=0,c=0;
 for(let [i,gap,v,x] of types)if(gap){let m=1-4*x/3;u+=v*w0*count(gap)/256*(1-m*m);c+=v*w0*count(gap)/256*g(m)}
 let S=g(Math.sqrt(base+u));score=S+c;rr=r;
 set('design',table([['Gap support',G.join(' · ')],['Opposite overlap H',fmt(H)],['Sharpest risk in class',f9(S0)],['This risk',f9(E)],['Labels',512*types.length]]));
 set('explain',(E-S0<1e-10?'Best singleton accuracy. ':'A looser singleton test is needed. ')+(js.length===1?'Two later bits suffice. ':js.length===2?'Exactly three later bits. ':'At least three later bits. ')+(r?'Rational recurrence gives C = U.':'Both angles recur by step 512.'));
 let s='';set('plotInfo','Bar height shows S + C above '+(r?'0.370501':'0.371725')+' bit. Red needs a looser late test. Numbers above bars are balanced starts out of 256.');for(let i=0;i<8;i++){let f=count(16*(i+1)),f0=0,f1=0;
 for(let [j,gap,v,x] of types)if(gap){let m=1-4*x/3;f0+=v*w0*f/256*(1-m*m);f1+=v*w0*f/256*g(m)}
 let q=g(Math.sqrt(base+f0))+f1,y=166-(q-(r?.370501:.371725))*1800000,x=33+56*i;
 s+=line([x,166],[x,y],i===7?red:teal,26)+txt([x,191],16*(i+1))+txt([x,y-9],f)}
 set('metric',svg(s+txt([230,217],'Common gap · labels count balanced starts'),230));
 set('comparison',table([['Folded U',f9(u)],['Conditional C',f9(c)],['Spectral S',f9(S)],['S + C',f9(score)]]));
 set('jointStats',stats([['Survival × 512',fmt(1+3*R)],['Matched width','512 b'],['Closed cost',js.length==1?'1,281 b':js.length==2?'1,537 b':'≥ 1,537 b'],['Original axial H',fmt(g(6/7))]]));
 click('showFront',()=>toFold(u));
 set('which',types.map(([j,gap,v])=>'<option>'+j+' · '+(gap?'gap '+gap:'singleton')+' · '+fmt(v)+'</option>').join(''));
 graph();phase()
}
function preset(a,b,z=0,k=0){$('kind').selectedIndex=k;incr('ga',a);incr('gb',b);incr('blend',z);front()}
each('ga gb kind blend',front);each('binding payload',graph);
for(let [id,a,b,z,k] of [['joint',96,96],['mix',96,128],['split',128,96,J.split76],['pure',128,128],['rat',80,80,0,1]])click(id,()=>{incr('payload',1);$('binding').selectedIndex=0;preset(a,b,z,k)});
function phase(){
 let i=val('phase'),[j,d,p,q]=types[$('which').selectedIndex],b=d?[i,i^256,(i+d)%512,((i+d)%512)^256]:[i],l=[1-q,q/3,q/3,q/3],m=b.reduce((s,v,k)=>s+(2*C.F[v]-1)*l[k],0),s='';
 for(let t=0;t<512;t++){let x=40+13*(t%32),y=14+13*(t>>5);
 if(!(t%64))s+=txt([28,y+10],t,'end');
 s+='<rect x="'+x+'" y="'+y+'" width="10.7" height="10.7" rx="1" fill="'+(C.F[t]?teal:light)+'" stroke="'+(t===i?red:b.includes(t)?gold:'none')+'" stroke-width="3"/>'}
 set('dots',svg(s,236));set('phaseN',i);set('selected','Orange marks the estimate. Gold marks its possible rivals. The four-slide sign is computed at offsets 0, 4, 6, 10.');
 set('members',table([['Phase','Word','Bit','Posterior'],...b.map((t,l0)=>[t,words[t],C.F[t],fmt(l[l0])])]));
 set('post','Local |m| = '+fmt(Math.abs(m))+' · D = '+fmt(1-m*m)+' · conditional entropy = '+fmt(g(m))+' bit. '+(Math.abs(m)>.999999?'Pure sign.':'Order '+(j===75?512:j===76?128:4)+' on the mixed plane.'))
}
each('which phase',phase);click('next',()=>{incr('phase',(val('phase')+1)%512);phase()});preset(96,96);
function cut(){
 let n=val('angle'),m=$('width').selectedIndex,h=blocks[n],b=val('block'),ids=packet[b],sum=ids.reduce((s,i)=>s+C.F[i],0),pt=r=>[56+350*(r.U-.0186)/.0038,220-186*(r.C-.0201)/.003];
 $('angle').disabled=!!m;$('sendCut').disabled=m===1;set('pairN',m?'—':h.i+' / '+h.j);set('blockN',b+1);
 let s=line([44,226],[436,226])+line([44,226],[44,16])+txt([52,246],'.0186')+txt([407,246],'.0224')+txt([24,26],'.023')+txt([24,223],'.020');
 blocks.forEach((r,i)=>s+=dot(pt(r),4,m?steel:teal));if(!m)s+=dot(pt(h),7,red);
 set('scatter',svg(s+txt([233,268],'U → · one dot per unordered angle pair'),281));
 $('scatter').onclick=e=>{let v=$('scatter').querySelector('svg').getBoundingClientRect(),x=460*(e.clientX-v.x)/v.width,y=281*(e.clientY-v.y)/v.height,d=Infinity,k=0;blocks.forEach((r,i)=>{let p=pt(r),t=Math.hypot(x-p[0],y-p[1]);if(t<d){d=t;k=i}});if(d<23){incr('angle',k);$('width').selectedIndex=0;cut()}};
 set('cutNote',['9 at the cut. The common centroid allows both terminal tests and exact continuation.','8 at the cut. Both posterior means would have magnitude 1/3. This violates recurrence.','12 at the cut. A rational recurrent binary sign interruption must reveal the sign perfectly.'][m]);
 set('cutVals',table(m===1?[['Matched survival · free',fmt((2+Math.sqrt(3))/8)],['Recurrent sign test','Impossible']]:m===2?[['Error',0],['U = C',0],['S + C',f9(g(6/7))],['Survival','1/4']]:[['Plus / minus error',fmt(+h.plus_error)+' / '+fmt(+h.minus_error)],['U',f9(+h.U)],['Spectral S',f9(+h.S)],['Conditional C',f9(+h.C)],['S + C',f9(+h.combined)],['Matched survival','1/2']]));
 set('blockNote','Phases '+ids.join(', ')+' · bits '+ids.map(t=>C.F[t]).join(' ')+' · '+(sum===2?'balanced, applicable':'pure, excluded from the 112-point calculation'));
 click('sendCut',()=>toFold(m?0:+h.U))
}
each('angle block width',cut);for(let [id,t] of [['condBest',111],['sumBest',0]])click(id,()=>{incr('angle',t);$('width').selectedIndex=0;cut()});cut();
set('early',table([['Unread · optimum',f9(J.singleton)],['Unread · only 128',f9(risk(high,high))],['Read · 1,024 labels',f9(J.readRisk)],['Read · 1,536 labels','1/5']]));
set('readCost','The smaller public receipt exceeds 1/5 by '+f9(J.readRisk-.2)+'. A third directed type suffices. The new design can still use two later replies.');
function late(){
 let n=$('alternative').selectedIndex,a=Math.cos(72*Math.PI/256),b=Math.cos(105*Math.PI/256),p=b/(a+b);
 set('lateTab',table([['Best error',n===0?f9(1-p*(1+3*a)):n===1?'1/10':f9((1-Math.SQRT1_2)/2)],['False positive',n===0?f9(p*(1-a)):n===1?'1/10':f9((1-Math.SQRT1_2)/2)],['Signed order',n===0?'Divides 512':n===1?'Unrestricted':'8'],['Closed dimension','24']]));
 set('lateExplanation',['Angles 72 and 105 give the best recurring singleton interrupt. All three false probabilities must agree near this optimum.','No signed recurrence is imposed on the single-name output. Its target reports yes with probability 9/10.','The command or command times sign can be chosen as a separate interrupt. Their success is the same.'][n])
}
each('alternative',late);late();
function moment(){
 let i=val('one'),j=val('two'),v=val('alpha'),x=t=>Math.sin(Math.PI*t/256),m=t=>Math.cos(Math.PI*t/256),avg=f=>v*f(i)+(1-v)*f(j),s=avg(x),u=w0*avg(t=>x(t)**2),c=w0*avg(t=>g(m(t))),e=(1-avg(m))/2,pt=(a,b)=>[39+377*a,268-235*b];
 set('oneN',i);set('twoN',j);set('alphaN',f9(v));
 set('hull',svg(path([...range(129).map(t=>pt(x(t),x(t)**2)),pt(0,0)],teal,2,1,'#e0eee9')+line(pt(0,0),pt(1,0))+line(pt(0,0),pt(0,1))+line(pt(x(i),x(i)**2),pt(x(j),x(j)**2),gold,3)+dot(pt(s,u/w0),6,red)+txt([38,288],0)+txt([415,288],1)+txt([22,36],1)+txt([225,294],'Mean radius · 512 F − 1'),310));
 set('mTable',table([['Mean error',f9(e)],['512 F',f9(1+s)],['Counted U',f9(u)],['Conditional C',f9(c)],['S + C',f9(g(Math.sqrt(base+u))+c)]]));
 set('budget',(e<=.200000001?'Within':'Above')+' the 1/5 error allowance. Teal bounds are the two-moment projection. The gold segment joins your chosen nodes.');
 click('sendMoment',()=>toFold(u))
}
each('one two alpha',moment);
for(let [id,i,j,x]of [['momentBest',75,76,J.weights[0]],['momentRat',0,128,.6]])click(id,()=>{incr('one',i);incr('two',j);incr('alpha',x);moment()});$('momentBest').click();
function trajectory(){
 let s=$('signal').value,rs=lags.filter(r=>r.sign===s);$('time').max=rs.length;
 let t=val('time'),a=rs[t-1],pt=x=>[38+378*(x.k-1)/(rs.length-1),238-213*x.eligible/512];
 set('timeN','0 to '+(t-1));set('trajectory',svg(line([38,238],[417,238])+line([38,25],[38,238])+path(rs.map(pt),teal,3)+dot(pt(a),6,red)+txt([19,28],512)+txt([38,261],1)+txt([415,261],rs.length)+txt([228,269],'Number of allowed lags'),287));
 set('lagTab',table([['Eligible phases',a.eligible],['512 F · real',f9(+a.NF_real)],['512 F · rational',a.NF_rational]]));
 let who='';if(+a.eligible===2){let r=C[s],rev=range(512).map(i=>range(t).map(k=>r[(i+k)%512]).join(''));who='Complementary pair '+range(512).filter(i=>rev.includes([...rev[i]].map(z=>1-z).join(''))).join(' and ')+'.'}
 set('lagNote',who||(+a.eligible?'Every reusable pair must differ on all '+t+' listed lags.':'Every pair agrees somewhere. Orthogonality forces 512 F = 1.'))
}
each('signal time',trajectory);for(let [id,k]of [['last',1],['gone',0]])click(id,()=>{incr('time',+$('time').max-k);trajectory()});trajectory();
function paritySet(){
 let c=val('corr')/100,r=[Math.sqrt(1-c*c)/2,Math.sqrt((1+c)/2),Math.sqrt((1-c)/2)],nm=['Sign','Command','Product'],ks=r.map(x=>Math.ceil(256*Math.acos(x)/Math.PI-1e-10));
 set('corrN',c.toFixed(2));set('parityBars',bars(r.map((v,i)=>[nm[i],v,[teal,blue,red][i]])));
 set('parityTab',table([['Test','Angle index','Bias'],...ks.map((n,i)=>[nm[i],n,fmt(Math.cos(n*Math.PI/256))])]));
 set('parityNote',(ks[0]<=100?'The sign ceiling of 1/3 is attainable. ':'The sign ceiling of 1/3 fails. ')+'The upper bars are unrestricted advantages 1 − 2e. The angle table imposes recurrence. These tests are chosen one at a time.')
}
each('corr',paritySet);paritySet()
