// Report 44. Canonical labels use increasing even five-bit masks.
function qCap8(){
 const wt=n=>sum(range(5).map(i=>qBit(n,i))),masks=range(32).filter(x=>wt(x)%2===0);
 const ids=range(16),dist=(i,j)=>wt(masks[i]^masks[j]),far=(i,j)=>dist(i,j)===4;
 const name=i=>String(i+1).padStart(2,'0'),pairs=ids.flatMap(i=>ids.filter(j=>i<j&&far(i,j)).map(j=>[i,j]));
 main.innerHTML=head('44　 /　 RIGIDITY ON MIXED SUPPORTS','Fourteen caps determine all sixteen points','Each cap at its maximum mass contains a regular simplex of five equally weighted points. Omit two anchors whose signs differ in four places. The remaining fourteen simplexes, taken together, determine the whole demicube D.')+
 box('<h2>One cap in the completed geometry</h2><div class=row><label>Anchor '+select('qCA8',[])+'</label><label>Rotate '+input('qCR8',360,9)+'</label></div><div id=qCG8></div>',
     '<h2>How the fourteen caps intersect</h2><div class=row><label>Omit '+select('qCO8',pairs.map(([i,j])=>name(i)+' and '+name(j)))+'</label><label>Point '+select('qCP8',ids.map(name))+'</label></div><div id=qCI8></div>')+
 note('<b>What survives perturbation.</b> The cap test in Report 44 accepts arbitrary split spectra and correlated radii. If all fourteen masses approach 5/16, stationary laws at or below the crossing must converge to D up to a common change of basis. In every strictly cheaper stationary law at least one cap falls short by a uniform positive amount. The proof gives no numerical value for that amount.');
 let O,roots;
 const halo=(x,y,r,c)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" stroke="'+c+'" stroke-width="2" fill="none" pointer-events="none"/>';
 const ring=(x,y,r)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="none" stroke="#c2d1d5" stroke-dasharray="3 5"/>';
 function chooseOmission(){
  const last=roots&&roots[+el('qCA8').value];
  O=pairs[+el('qCO8').value];roots=ids.filter(i=>!O.includes(i));
  el('qCA8').innerHTML=opts(roots.map(name));
  el('qCA8').value=Math.max(0,roots.indexOf(last));
  const first=roots[+el('qCA8').value];
  el('qCP8').value=ids.find(j=>far(j,first));
  draw();
 }
 function draw(){
  const k=+el('qCA8').value,a=roots[k],b=+el('qCP8').value,spin=+el('qCR8').value*Math.PI/180;
  const cap=ids.filter(i=>far(a,i)),count=i=>roots.filter(j=>far(i,j)).length;
  // Project the sign basis onto five equally spaced unit rays, after sending the anchor to all plus.
  const xy=ids.map(i=>[0,1].map(k=>[161,169][k]+45*sum(range(5).map(j=>(1-2*qBit(masks[i]^masks[a],j))*Math.sin(spin+2*Math.PI*j/5-k*Math.PI/2)))));
  const active=(key,i)=>'class="act" data-'+key+'="'+i+'"',dim='#d7e3e9';
  let p=ring(161,169,90)+ring(161,169,145.623);
  cap.forEach((i,j)=>{
    p+=line(...xy[a],...xy[i],A,1.5,'3 4');
    cap.slice(j+1).forEach(h=>p+=line(...xy[i],...xy[h],G,1.8));
  });
  ids.forEach(i=>{
    const [x,y]=xy[i],col=i===a?A:far(i,a)?G:dim,attr=active('cnode',i);
    p+=pt(x,y,13,col,'Point '+name(i)+' · '+count(i)+' incidences',attr)+
      '<text x="'+x+'" y="'+(y+4)+'" fill="'+(col===dim?N:'white')+'" font-size="12" font-weight="600" text-anchor="middle" pointer-events="none">'+name(i)+'</text>';
  });
  p+=halo(...xy[b],16,V);
  p+=tx(340,39,'CURRENT ANCHOR',gray,'start',12)+tx(340,67,'Point '+name(a),A,'start',22);
  p+=tx(340,106,'FIVE CAP POINTS',gray,'start',12)+tx(340,132,cap.map(name).join('  ·  '),G,'start',16);
  p+=line(340,152,538,152)+tx(340,181,'SELECTED POINT',gray,'start',12)+tx(340,209,'Point '+name(b),V,'start',22);
  const m=['1','','1/5','','−3/5'][dist(a,b)];
  [['Cosine to anchor',m],['Cap score σ',['−6','','−3.6','','2'][dist(a,b)]],['Inside this cap',far(a,b)?'Yes':'No']].forEach(([s,t],i)=>{
    p+=tx(340,241+27*i,s,gray,'start')+tx(538,241+27*i,t,i===2&&far(a,b)?G:N,'end',15);
  });
  el('qCG8').innerHTML=svg(333,p)+stats([['Cap mass','5/16'],['Internal cosine','1/5'],['Score threshold','2']])+
     '<p class=qSub>Select a point to locate its column. The projection centers the anchor. Green edges form the simplex in five dimensions. Cosines and scores use the original coordinates at D.</p>';
  // Every allowed omission leaves six complete columns and ten columns missing one incidence.
  const cols=ids.slice().sort((i,j)=>count(j)-count(i)||i-j),X=i=>61+29*i+(i>=6?12:0),Y=i=>45+18.3*i;
  let q=tx(140,13,'FIVE CAPS EACH',G,'middle',12)+tx(393,13,'FOUR CAPS EACH',B,'middle',12);
  cols.forEach((j,h)=>{
    const x=X(h);
    q+=tx(x+13,36,name(j),j===b?V:N,'middle',13);
    roots.forEach((i,r)=>{
      const y=Y(r);
      if(h===0)q+=tx(46,y+13,name(i),i===a?A:N,'end',13);
      q+=oRect(x,y,26.5,16,far(i,j)?(h<6?G:B):(j===b||i===a?'#dde7ea':'#f0f3f4'),
         'Anchor '+name(i)+' · point '+name(j)+(far(i,j)?' in cap':' outside cap'),active('ccell',16*r+j));
    });
  });
  const outline=c=>'fill="none" stroke="'+c+'" stroke-width="2" pointer-events="none"';
  q+='<rect x="58.5" y="'+(Y(k)-1.2)+'" width="478" height="18.6" rx="2" '+outline(A)+'/>'+
    '<rect x="'+(X(cols.indexOf(b))-1.4)+'" y="43" width="29.1" height="257.8" rx="2" '+outline(V)+'/>';
  q+='<text transform="translate(16 172) rotate(-90)" text-anchor="middle" fill="'+gray+'" font-size="12">ANCHOR</text>';
  q+=tx(60,324,'Point '+name(b)+' belongs to '+count(b)+' caps',V,'start')+tx(534,324,roots.filter(j=>far(b,j)).map(name).join('  ·  '),N,'end');
  el('qCI8').innerHTML=svg(339,q)+stats([['Forced points','6 + 10'],['Incidences','70'],['Blue block rank','9']])+
    '<p class=qSub>Pick any cell to compare its anchor and point. The blue columns leave one possible displacement shared up to sign. Their anchor projections and unit lengths force it to vanish.</p>';
  qPick('cnode',i=>{el('qCP8').value=i;draw()});
  qPick('ccell',n=>{el('qCA8').value=Math.floor(n/16);el('qCP8').value=n%16;draw()});
 }
 el('qCO8').oninput=chooseOmission;
 ['qCA8','qCR8','qCP8'].forEach(id=>el(id).oninput=draw);
 chooseOmission();
}


function qVector8(){
 main.innerHTML=head('44　 /　 SCALAR AND VECTOR TESTS','Six coordinates detect what scalar weights miss','At κ = 7/172 compare lower bounds on the normalized price L against the target 47/50. A scalar test assigns nonnegative weights to points. A vector test assigns vectors with pairwise nonnegative inner products. Both use the same untruncated kernel K.')+
 box('<h2>One radius on the sixteen directions</h2><div class=row><label>Radius² '+input('qVA8',250,110)+'</label>'+select('qView8',['Show bounds','Include price'])+'</div><div id=qVL8></div>',
     '<h2>Two radii on opposite sides of 5/2</h2><div class=row><label>Separation '+input('qVT8',100,80)+'</label>'+select('qViewT8',['Show bounds','Include price'])+'<button id=qReset8>Both at D</button></div><div id=qVR8></div>')+
 note('<b>Scope of the comparison.</b> On the left the clique and vector bounds are individually optimal among their respective tests. On the right the clique gives one scalar bound. A separate proof in Report 44 shows that <b>every</b> scalar test accepts the proposed cheaper rows for t &gt; 0. The vector test rules them out. The direct prices belong to realized laws.');
 const money=x=>fmt(.94+x,7);
 // Domain of x is [0,1]. Trace values are differences in normalized price.
 function plot({u,lo,hi,ys,xs,xtitle,scale,fn,direct}){
   const X=x=>62+470*x,Y=y=>53+212*(hi-y)/(hi-lo);
   let h=oRect(62,53,470,Y(0)-53,'#eff8f5')+oRect(62,Y(0),470,265-Y(0),'#fff6ed');
   ys.forEach(y=>{h+=line(62,Y(y),532,Y(y),y===0?N:'#d7e2e1',y===0?1.5:1)+tx(51,Y(y)+4,y,gray,'end',13)});
   xs.forEach(([x,lab])=>{h+=line(X(x),265,X(x),270,gray)+tx(X(x),286,lab,N,'middle',13)});
   h+=tx(62,36,'(L − 47/50) × '+(scale===1000?'1,000':'100,000'),gray,'start',13)+tx(532,36,xtitle,N,'end',13);
   const curves=[[0,A,'6 4','Clique'],[1,G,'','Vector']];
   if(direct)curves.push([2,N,'2 3','Direct price']);
   curves.forEach(([k,c,dash,lab],i)=>{
     const lx=62+i*156;
     h+=line(lx,9,lx+30,9,c,3,dash)+tx(lx+40,14,lab,c,'start',14);
     h+=path(qTicks(0,1,160).map(z=>[X(z),Y(scale*fn(z)[k])]),c,2.8,dash);
   });
   h+=line(X(u),48,X(u),266,V,1.3,'4 3');
   curves.forEach(([k,c,dash,lab])=>{
     const v=fn(u)[k];h+=pt(X(u),Y(scale*v),5.8,c,lab+' '+money(v));
   });
   return svg(299,h);
 }
 function shell(x){
   const a=65/28+5*x/28;
   return [-(2*a-5)*(5*a-16)/100,-2*(a-2)*(2*a-5)/25,-(2*a-5)*(23*a-16)/100];
 }
 // Average K over the four mark pairs. The realized F uses max(K,0) in one star.
 function mixed(x){
   const t=x/1000,det=1.5-2.5*t+2.5*t*t;
   const base=.14*(det-1.5)*(det+1.5)+(-10*t+6.25*t*t)/16;
   const k2=t*(6+t*(-12.75+t*(12-6*t))),hh=-6*t*(2+5*t+4*t*t+t**3);
   return [base+k2/4,base+5*k2/16,base+10*(k2-hh/16)/16];
 }
 function left(){
   const u=+el('qVA8').value/250,direct=!!+el('qView8').value,[cp,v,price]=shell(u),a=65/28+5*u/28;
   let p=plot({u,lo:direct?-20:-18,hi:direct?140:12,ys:direct?[-20,0,35,70,105,140]:[-18,-12,-6,0,6,12],xs:[[0,'65/28'],[.16,'2.35'],[.44,'2.40'],[.72,'2.45'],[1,'2.50']],xtitle:'a = '+fmt(a,6),scale:1000,fn:shell,direct});
   let z='';
   const X=j=>135+j*25;
   [['Clique average',A,.4],['Vector Gram',G,.5]].forEach(([s,c,w],i)=>{
     const y=31+i*31;
     z+=tx(2,y+16,s,c,'start',14);
     range(16).forEach(j=>{
       const v=j===0?1:j<11?w:0;
       z+=oRect(X(j),y,22,22,v===1?N:v?c:'#e3ebed')+tx(X(j)+11,y+15,v===1?'1':v?(w===.4?'.4':'.5'):'0',v?'white':gray,'middle',12);
     });
   });
   z+=tx(146,19,'Self',N,'middle',12)+tx(283,19,'10 adjacent directions',gray,'middle',12)+tx(470,19,'5 opposite',gray,'middle',12);
   el('qVL8').innerHTML=p+stats([['Clique bound',money(cp)],['Vector bound',money(v)],['Direct price',money(price)]])+
     '<h3 style="margin-top:15px">One row of each test matrix</h3>'+svg(92,z)+
     '<p class=qSub>Each test keeps full self weight. The vector Gram matrix assigns half weight to adjacent pairs. For 65/28 ≤ a &lt; 5/2 this raises the lower bound above 47/50.</p>';
 }
 function right(){
   const u=+el('qVT8').value/100,t=u/1000,[cp,v,price]=mixed(u);
   const direct=!!+el('qViewT8').value,p=plot({u,lo:direct?-40:-20,hi:direct?280:25,ys:direct?[-40,0,70,140,210,280]:[-20,-10,0,10,20],xs:range(5).map(i=>[i/4,fmt(i/4,2)]),xtitle:'1,000 t = '+fmt(u,2),scale:100000,fn:mixed,direct});
   el('qVR8').innerHTML=p+stats([['Proposed price',money(-t/100)],['Vector bound',money(v)],['Direct price',money(price)]])+
     table(['Branch','Radius²','Mass'],[['Lower',fmt(2.5*(1-t)**2,7),'3/4'],['Upper',fmt(2.5*(1+t)**2,7),'1/4']])+
     '<p class=qSub>'+(t===0?'The two populations coincide at D. Both tests and the direct price agree.':'The clique bound is '+money(cp)+'. All scalar tests admit the proposed price 47/50 − t/100. The six-dimensional test certifies a price above 47/50 + 0.175t.')+'</p>';
 }
 wire('qVA8 qView8',left);
 wire('qVT8 qViewT8',right);
 el('qReset8').onclick=()=>{el('qVA8').value=250;el('qVT8').value=0;left();right()};
}
