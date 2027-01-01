function apparatus(){
 let G=s.route?data.grades:Array(5).fill([36,64]),u=G[s.mark],p=s.explode/100;
 title('01   /   Physical identity','Can the marker change hands?','The opening turns 100 into 36. Follow the orange marker through two occupied positions, then undo both writes. The target sees the same value on either route.','CAD · illustrative','E installation   /   304 × 204 mm');
 if(initialize(-.25,1.09-.42*p,390+37*p,9+p*60)){
  for(let [n,o]of glb()){
   let a=n.extras;o.position.set(...n.translation).multiplyScalar(1000);o.position.y+=p*a.rise_mm;
   let selected=n.name.startsWith('Snapshot_'+s.mark+'_');o.material.emissive.set(selected?0x341a07:0x000000);
   root.add(o);items.push(o)
  }
  if(s.route&&p<.38)label(V(-68+46*s.mark,47+p*98,s.mark==2?6:-22),s.mark===2?'36 · use':s.mark===1||s.mark===3?'in transit':'36',s.mark==2?red:ink);
 }else put('under','<img id=fallback alt="Static E bank assembly" src="data:image/jpeg;base64,'+FALL+'">');
 put('cursor',renderer?'Drag to orbit · select any solid to inspect':'Static studio view · WebGL unavailable');
 panel('Inspect the assembly',cap('Separate the six layers')+range('explode',100)+cap('Compare a route with the relief')+sel('route',['Direct','Move & undo'])+tab(['Snapshot','Slot 1','Slot 2'],G.map((g,i)=>[['Opened','Write 1','Use','Undo 2','Undo 1'][i],...g]),s.mark)+tip(s.route?'The helper becomes the marker. It takes two positive writes to move the signed value and two more to restore both roles.':'The direct route holds 36 in slot 1 throughout. Compare this table with the fixed relief of the moved route.',!s.route));
 track('mark',4,'The lower rails are two alternative programs. Their physical combiner is the open question marked in gold.');
 meters(['Slot 1',u[0]],['Slot 2',u[1]],['Actor at use',s.route?'Slot 2':'Slot 1',s.route],['Target at use','128 → 164']);
 method('The 97 STEP solids and 69 printed labels represent a teaching instrument. Columns are successive times. The diagram always shows the detour. Both moves hit, so (36,64) goes to (100,64), then (100,36). Under the optional signed right product, A(BA) = B when A² = −1 and AB = −BA. No charge law is required for the unsigned transfer.');
 facts.sequence=G
}
function contact(){
 let parents=[[39,103,3,35],[71,7,3,35],[3,35,4,68],[67,99,36,100],[3,35,36,100],[1,2,4,8]][s.case],sq=parents.map(t=>q(t,s.h)),bits=L(4).map(i=>B(parents[i>>1],parents[2+(i&1)])),ratio=bits.every(b=>b==bits[0])?(bits[0]?'Opposite':'Equal'):'Mixed';
 let ok=sq[0]==sq[1]&&sq[2]==sq[3],ax=parents[0]^parents[1],ay=parents[2]^parents[3];
 title('02   /   What comparison forgets','One answer hides four exchanges','Choose two parent pairs. Every example has silent fused actors, yet reversing the literal orders can preserve the product, negate it or do neither.','Conditional lift','Comparison cell   /   cross bits in row order');
 const n=['North · retained','South · retained','Star · all one','Opposite · all one','Silent · all zero','PairFold · mixed'];
 let pts=[[145,95],[145,320],[576,95],[576,320]];
 put('under',sv(722,440,
 each(2,i=>rect(78+i*431,30,134,355,'#dfe8e4',67))+each(4,i=>{
 let [x,y]=pts[i>>1],[X,Y]=pts[2+i%2],k=bits[i],c=k?red:'#749591',u=.29;return line(x,y,X,Y,c,k?5:2)+rect(x+(X-x)*u-14,y+(Y-y)*u-14,28,28,c,14)+text(x+(X-x)*u,y+(Y-y)*u+5,k,'white',15)})+
 each(4,i=>{let [x,y]=pts[i];return rect(x-42,y-42,84,84,ink,42)+text(x,y+8,parents[i],'white',27)+text(x,y+(i%2?-59:68),'q = '+sq[i],ink,15)})+
 text(145,213,'⊕ '+ax,green,19)+text(576,213,'⊕ '+ay,green,19)+text(360,54,'B('+ax+', '+ay+') = '+B(ax,ay),ink,20)+text(360,385,'1   exchange costs a minus',red,16)+text(360,409,'0   exchange is silent',green,16)));
 panel('Test a square law',pick('case',n)+cap('Generator mask h = '+s.h)+range('h',255)+row(btn('h',0,'Even'),btn('h',255,'Odd'),btn('h',101,'Six even'))+tab(['Pair','Square','Lift'],[[0,1],[2,3]].map(([i,j])=>[parents[i]+' / '+parents[j],sq[i]==sq[j]?sign(sq[i])+'1':'differs',sq[i]!=sq[j]?'Nilpotent':sq[i]?'Quarter turn':'Involution']))+tip(!ok?'At least one sum squares to zero. Its inverse is unavailable.':ratio=='Mixed'?'Four different product grades cannot share a single order sign when their exchange bits disagree.':'A constant cross matrix fixes the order sign for matched parent orientations.',!ok||ratio=='Mixed'));
 track('case',5,'The quadratic refinement is an input here. Vary it while keeping the four grades and all comparisons fixed.');
 meters(['Actor bit',B(ax,ay)],['Cross bits',bits.join('')],['Lifts',ok?'Both':'Refusal',!ok],['Order ratio',ok?ratio:'—',ok&&ratio!='Equal']);
 method('Report 44 §§2–4. Interchanging two factors costs B in the indicated signed extension. The table is native. Four distinct output grades make coefficientwise equality necessary. The relative ratio of the North and South commutators is central minus under a matched reference.');
 facts={parents,sq,bits,ok,ratio}
}
