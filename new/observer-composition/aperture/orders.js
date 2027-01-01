function orders(){
 let i=s.i,j=s.j,gm=gamma(),rel=tables[i][j],words=[W[i],W[j]],ans=rel[gm],temp=words.map(t=>gate.sigs[t]);
 title('03   /   The retained order','Six comparisons can still flip','The pale trajectories show the 44 legal programs. Choose a matrix cell or two scripts, then vary Γ. Both targets return to 128. Their complete products can still disagree.','Conditional lifts','44 trajectories   /   cut × grade × sign');
 let gs=[...new Set(W.flatMap(k=>gate.trace[k].map(t=>t[1])))].sort((a,b)=>a-b);
 function at(k,t){let a=gate.trace[k];return [t==9?128:a[t][1],t?a[t-1][5]:0]}
 function pt(k,t,d=0){let [g,b]=at(k,t);return V(27*(t-4.5),b?-26:26,(gs.indexOf(g)-(gs.length-1)/2)*11+d)}
 if(initialize(-.33,.49,365)){
 for(let a of [-26,26]){for(let t=0;t<=9;t++)rod(V(27*(t-4.5),a,-58),V(27*(t-4.5),a,58),.22,muted);for(let z of gs)rod(V(-122,a,(gs.indexOf(z)-5)*11),V(122,a,(gs.indexOf(z)-5)*11),.15,muted)}
 for(let k of W)for(let t=0;t<9;t++)rod(pt(k,t),pt(k,t+1),.53,'#769999',null,.15);
 for(let a of [0,1]){let k=words[a],d=a?4:-4,c=a?red:green;for(let t=0;t<=9;t++){
 let v=pt(k,t,d),desc=k+' · '+t+' / '+sign(at(k,t)[1])+at(k,t)[0];
 if(t)rod(pt(k,t-1,d),v,1.8,c,desc,t>s.cut?.27:1);
 ball(v,t==s.cut?5.5:2.75,t==5?gold:c,desc);
 if(t==s.cut)label(v.clone().add(V(a?15:-15,a?-14:14,0)),sign(at(k,t)[1])+at(k,t)[0],c)
 }}
 label(V(-124,29,77),'＋',green);label(V(-124,-26,77),'−',red);label(V(0,31,-73),'E · refusal',ink)
 }else put('under',tab(['Cut',...words],L(10).map(t=>[t,...words.map(k=>at(k,t).join(' / '))]),s.cut));
 if(root)put('cursor','Time →   ·   depth = grade order   ·   height = sign');
 panel('Compare two programs',row(pick('i',W),pick('j',W))+cap('Missing comparison · Γ = '+gm)+row(btn('sample',0,'Set Γ = 0'),btn('sample',1,'Set Γ = 1'))+'<canvas width=440 height=440 id=matrix aria-label="44 by 44 ordered script pairs"></canvas><div id=legend>TEAL equal · ORANGE opposite<br>GRAY different action · GOLD variable</div>'+tip('Of 946 pairs, 632 have different actions, 288 always agree and 20 always oppose. Six depend on Γ.',rel[0]!=rel[1]));
 let ctx=$('matrix').getContext('2d');
 for(let a=0;a<44;a++)for(let b=0;b<44;b++){
 let z=tables[a][b],k=z[gm];ctx.fillStyle=k<0?red:k>0?green:'#dfe5df';ctx.fillRect(b*10,a*10,9,9);if(z[0]!=z[1]){ctx.strokeStyle='#efaf23';ctx.lineWidth=3;ctx.strokeRect(b*10-1,a*10-1,12,12)}
 }ctx.strokeStyle=ink;ctx.lineWidth=3;ctx.strokeRect(j*10-4,i*10-4,18,18);
 $('matrix').onclick=e=>{let b=e.target.getBoundingClientRect();s.i=Math.min(43,Math.floor((e.clientY-b.top)*44/b.height));s.j=Math.min(43,Math.floor((e.clientX-b.left)*44/b.width));show()};
 track('cut',9,'Top and bottom are the two signs of the encoded target. Click a trajectory bead for its grade. The matrix compares complete terminal operators.');
 meters(['Target signs',temp.map(t=>sign(t.sign)).join(' / ')],['Full action',ans?'Same':'Differs'],['Γ-sensitive',rel[0]!=rel[1]?'Yes':'No'],['Product',ans>0?'Equal':ans<0?'Opposite':'Mixed',ans<0]);
 method('Fixed implementers for each active letter and no relative sign on E. The six variable pairs have inversion difference AB, AD, BC, CD, yielding Γ = B(δA+δC, δB+δD). Under repeatable prefix-dependent signs 38 independent signs remain. Cut grades are unshifted targets, paired with the encoded sign. Both selected paths are displaced slightly in depth for visibility.');
 facts={words,action:temp.map(t=>t.grade),relative:ans,gamma:gm,cuts:words.map(k=>gate.trace[k])}
}
function loop(){
 let u=s.u,v=s.v,b=wrd(),gm=gamma(),z=s.bank?46:34,arr=[z],ops=[b.X[u],b.Y[v],b.X[u],b.Y[s.detour?1:v]],trace=[z];
 ops.forEach(o=>{for(let i of o){let a=b.bank[i];z^=B(z,a)*a;trace.push(z)}arr.push(z)});
 let hit=B(16,z^arr[0]);
 title('04   /   A cover-free comparison','An unsigned loop leaves a bit','Choose two of the 16 spectator grades. Four reversible blocks write their comparison into the moving grade. A changed last block can leave exactly the same reply.','F18 · 8 + 1 roles','32 grades   /   orbit 10 · Q = 1');
 function pt(x){let [a,b,c,d,i]=R.code[x];return V((i%4-1.5)*61,b?33:-33,((i>>2)-1.5)*39)}
 if(initialize(-.39,.5,356)){
 for(let x=0;x<256;x++){
 let [a,b,c,d,i]=R.code[x];if(!c||d||!q(x))continue;
 let p=pt(x);if(!b)rod(p,pt(x^9),.42,'#869f9f');let k=arr.indexOf(x);
 ball(p,x==arr[s.step]?8:k!=-1?5.8:3.9,k!=-1?(b?red:green):b?'#c8a18c':'#8cb7b4','Grade '+x+' · w '+i+' · b '+b)}
 for(let i=0;i<4;i++){let a=pt(arr[i]),b=pt(arr[i+1]),c=i%2?red:green,k=(i<s.step)?1:.24;
 let p=V().lerpVectors(a,b,.5).add(V(i%2?17:0,i%2?1:15,(i-1.5)*12));
 let curve=new THREE.QuadraticBezierCurve3(a,p,b);obj(new THREE.TubeGeometry(curve,24,1.7,8,false),c,V(),(i+1)+' · '+arr[i]+' → '+arr[i+1],k)}
 let placed=new Set();arr.forEach((x,i)=>{if(placed.has(x))return;placed.add(x);let p=pt(x);label(p.add(V(0,p.y>0?14:-14,0)),x+' · '+arr.map((z,t)=>z==x?t:null).filter(v=>v!=null).join('/'),p.y>0?red:ink)})
 put('cursor','One vertical pair per w  ·  crossing layers toggles b');
 }else put('under',math(arr.join(' → ')));
 panel('Choose the two inputs',bankSwitch()+cap('u and v · Report 44 coordinates')+row(pick('u',R.coord),pick('v',R.coord))+sel('detour',['Reuse Yᵥ','Last Y₈₇'])+tab(['Block','Grade','Turns','b'],arr.map((x,i)=>[['Start','Xᵤ','Yᵥ','Xᵤ',s.detour?'Y₈₇':'Yᵥ'][i],x,i?ops[i-1].length:'—',R.code[x][1]]),s.step)+tip(s.detour?'The last block uses 87. At the default settings the changed call passes even a complete endpoint check.':'The receiver reads B(16, start) ⊕ B(16, end). A ninth moving value comes from a positive production on two roots.',s.detour));
 track('step',4,'Edges are compiled blocks. Save data for every slot index and intermediate recipient.');
 meters(['Γ requested',gm],['Observed flip',hit,hit!=gm],['Forward turns',trace.length-1],['Final grade',z]);
 method('X and Y act on a grade built from two hyperbolic pairs and a four-space. XYXY acts as Z raised to B(u,v). It exchanges the two b values on every vertical pair if the bit is one. The 16 labels use a comparison-preserving coordinate change. The bank does not supply the physical orientation choices.');
 facts={bank:bank(),u:R.coord[u],v:R.coord[v],ops,arr,trace,hit,gm}
}
