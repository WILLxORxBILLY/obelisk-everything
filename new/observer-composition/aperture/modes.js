function modes(){
 let code=L(16).map(i=>R.H[i][s.col]),t=s.pass,raw=s.mode==0;
 title('05   /   Representation versus motion','Where does the Fourier transform live?','Exchange permutes actual grades. A prepared record of paired counts can carry a sixteen-mode transform under that same permutation. Inspect what must be present at entry.','Derived arithmetic','Walsh matrix   /   rows = outputs · columns = inputs');
 if(initialize(-.45,.67,350)){
 for(let i=0;i<16;i++)for(let j=0;j<16;j++){
 let a=R.H[i][j],sel=j==s.col,x=(j-7.5)*12.7,z=(i-7.5)*11;
 let b=sel?28:11;
 block(V(x,a*b/2,z),sel?11:10,b,8.8,a==1?green:red,'row '+i+' · column '+j+' · '+(a==1?'+':'−')+'¼',sel?1:.58)
 }
 for(let k of [-1,1])rod(V(-103,0,k*90),V(103,0,k*90),.45,ink);
 let x=12.7*(s.col-7.5);label(V(x,38,-87),'input '+s.col);label(V(116,12,94),'row 15',ink);label(V(-116,8,-94),'row 0',ink)
 }else put('under',sv(400,400,each(16,i=>each(16,j=>rect(j*25,i*25,23,23,R.H[i][j]==1?green:red)))));
 put('cursor','Teal +¼  ·  Orange −¼  ·  raised column = selected input');
 let A=L(16).map(i=>i==s.col?4:0),C=raw?Array(16).fill(0):code;
 let top=t%2?C:A,bottom=t%2?A:C;
 let bars=(a,y)=>each(16,i=>rect(10+i*18,y-Math.max(0,a[i])*7,15,Math.max(1,Math.abs(a[i])*7),a[i]<0?red:a[i]?green:muted));
 panel('Exchange the sectors',sel('mode',['Single grade','Prepared pair'])+cap('Input coordinate '+s.col)+range('col',15)+cap(raw?'Occupied grades · sector A / B':'Count differences · sector A / B')+sv(305,125,
 line(7,40,298,40)+line(7,99,298,99)+bars(raw?top.map(a=>a/4):top,40)+bars(raw?bottom.map(a=>a/4):bottom,99)+text(12,57,'A · 10',ink,10,'start')+text(12,116,'B · 01',ink,10,'start'))+
 math(raw?'S(x) = one other grade':'(4eᵢ, H·ᵢ)  ↔  (H·ᵢ, 4eᵢ)')+tip(raw?'A lone grade moves from one sector to the other. It cannot produce 16 occupied outputs.':'Every destination already has a prepared partner. The least exact integer column in this two-sector code costs 4 + 16 occurrences.',raw));
 track('pass',2,'Apply the sector exchange once or twice. The bars show the count record. The field above shows the mathematical transform.');
 meters(['Exchanges',t],['A support',top.filter(Boolean).length],['B support',bottom.filter(Boolean).length],['Occurrences',raw?1:20,!raw]);
 method('Hᵢⱼ = (−1)ᴮ⁽ⁱ ʲ⁾ and H² = 16 I. Its normalized entries are ±¼. The balanced code uses differences of counts in Z-pairs on two orbits. Preparing its graph (a, Ha/4) is extra structure. Swapping the two physical orbits then acts as H/4 on a. The selected column is raised for emphasis. Values are signs, not intensities.');
 facts={H:R.H,column:s.col,normalizedDenominator:4,A:raw?top.map(a=>a/4):top,B:raw?bottom.map(a=>a/4):bottom}
}
function shutters(){
 let key=bank()+[s.a,s.b,s.l,s.r,s.k].join(''),exp=data.traces[key],n=exp.turns;
 s.tick=Math.min(n,s.tick);
 let panels=[wrd().bank.slice()];
 for(let [a,b,x,y,k,z]of exp.trace){let h=panels.at(-1).slice();h[b]=z;panels.push(h)}
 let k=s.tick,leg=k?exp.trace[k-1]:null;
 title('06   /   The classical control','Every shutter test passes','The visible support bits match the cancellation experiment for every setting. Inspect the ordinary reversible computation underneath. The two shutters both reach one device.','Unsigned native replay','Eight occupied slots   /   every attempted turn');
 let sequence=each(8,i=>line(79,61+i*41,703,61+i*41,'#cedad6')+text(38,66+i*41,'0'+i,ink,14)+text(744,66+i*41,panels[k][i],ink,16));
 let dx=619/n;for(let i=0;i<n;i++){
 let [a,b,aa,bb,hit]=exp.trace[i],c=i>=n/2?red:green,x=82+dx*(i+.53),y=61+41*a,v=61+41*b;
 sequence+='<g opacity="'+(i>=k?.25:1)+'">'+line(x,y,x,v,c,1.8)+rect(x-5,y-5,10,10,c,5)+rect(x-6,v-6,12,12,hit?c:'#fffcf6',2,'stroke="'+c+'" stroke-width="2"')+'</g>'
 }
 put('under',sv(790,425,text(38,25,'SLOT',ink,12)+text(737,25,'GRADE',ink,12)+text(235,25,'FORWARD',green,15)+text(551,25,'UNDO',red,15)+sequence+
 line(82+dx*k,40,82+dx*k,375,ink,2)+each(n,i=>rect(82+i*dx,42,dx,325,'transparent',0,'class=hit data-key="tick" data-val="'+(i+1)+'"'))+
 text(393,406,'● actor      ■ hit recipient      □ miss      │ current cut',ink,14)));
 let g=s.a*s.b;
 panel('Try to distinguish it',bankSwitch()+row(btn('a',1-s.a,'a · '+s.a),btn('b',1-s.b,'b · '+s.b),btn('k',1-s.k,s.k?'Tag held':'No tag'))+row(btn('l',1-s.l,'Left '+(s.l?'open':'shut')),btn('r',1-s.r,'Right '+(s.r?'open':'shut')))+tab(['Shutters','Untagged','Tagged'],[['00','00','00'],['01','11','11'],['10','11','11'],['11',''+g+(1-g),'11']],2*s.l+s.r)+tip('Both bits describe the requested output after the forward run. The entire bank then returns. There is no physical two-arm operation in this program.',true));
 track('tick',n,leg?'Slot '+leg[0]+' ('+leg[2]+') acts on slot '+leg[1]+'. Recipient '+leg[3]+' → '+leg[5]+' · '+(leg[4]?'hit':'miss')+'. Select any column.':'Eight original roots. The operator supplies a, b, the two shutter controls and the tag selection.');
 meters(['Offered a·b',g],['Output bits',exp.reply.join('')],['All hits',exp.hits+' / '+n],['Tag request',s.k?'Yes':'No']);
 method('The receipt is read halfway through. Orange strokes reverse the steps. This shared device supplies a counterexample for the specified observations. If independent arm-local access is enforced, recompute the attainable responses under those stronger constraints. The tag selects a second panel. It does not establish a particular path.');
 facts={key,...exp,panels}
}
function receiver(){
 let n=[4,8,16,256][s.n],law=s.law;s.x%=n;s.y%=n;
 const code=(x,y)=>{if(law==0)return [x^y,x^y,x];if(law==1)return [(x+y)%n,(x-y+n)%n,+(2*x>=n)];let d=(x-y+n+1)%(n+1);return [2*d<=n?y:x,d,0]};
 let m=n+(law==2),grid=new Uint16Array(n*m);
 for(let x=0;x<n;x++)for(let y=0;y<n;y++){let [a,b]=code(x,y);grid[a*m+b]++}
 let [p,a,k]=code(s.x,s.y),j=L(m).filter(i=>grid[p*m+i]).length,capacity=[n,2,1][law];
 title('07   /   What a receiver needs','A dark row must have odd size','Swap the two inputs. A symmetric first reading keeps them in the same row. For a reversible pair of readings every non-diagonal input needs a distinct partner. Only the diagonal can stand alone.','No signed premises','Output fibres   /   P down · R across');
 let dx=365/m,dy=365/n,pic='';
 for(let i=0;i<n;i++){
 let first=-1,start=0;for(let l=0;l<=m;l++){
 let v=l<m?grid[i*m+l]:-1;
 if(v!=first){if(first>0)pic+=rect(45+start*dx,45+i*dy,dx*(l-start)-(n<=16?1:0),dy-(n<=16?1:0),first==1?green:red);start=l;first=v}
 if(v>0&&n<=16)pic+=text(45+(l+.5)*dx,45+(i+.5)*dy+4,v,'white',n<10?17:11)
 }}
 let cl=45+a*dx,ct=45+p*dy;
 put('under',sv(724,466,rect(45,45,365,365,'#dce5e1')+pic+rect(cl-2,ct-2,dx+4,dy+4,'none',0,'stroke="'+ink+'" stroke-width="3"')+
 text(227,28,'Second answer R  →',ink,14)+text(24,52,'0')+text(22,409,n-1,ink,13)+text(47,437,'0',ink,13)+text(405,437,m-1,ink,13)+
 text(475,74,'ORDERED PAIR',ink,13,'start')+text(475,112,'('+s.x+', '+s.y+')',ink,27,'start')+line(479,137,663,137)+text(475,170,'P = '+p+'   R = '+a,ink,19,'start')+text(475,204,'undo tag = '+(law==2?'—':k),ink,15,'start')+
 text(475,252,'PREIMAGES / CELL',ink,13,'start')+each(3,i=>rect(475,272+i*30,16,16,['#dce5e1',green,red][i],3)+text(501,284+i*30,['None','Unique','Collision'][i],ink,14,'start'))+
 text(475,409,'Row '+p+' has '+j+' letters',ink,14,'start')));
 panel('Change the alphabet',sel('law',['XOR','Cyclic','Widen R'])+sel('n',['4','8','16','256'])+cap('First input x · '+s.x)+range('x',n-1)+cap('Second input y · '+s.y)+range('y',n-1)+row(btn('swap',0,'Exchange x ↔ y'),btn('diag',0,'Set equal'))+tip(['XOR collapses the entire diagonal. Exact undo needs the original x or an equivalent tag.','Modulo an even n, adding and subtracting leaves exactly two candidates per occupied cell. One more bit restores the order.','R has one extra symbol. Every occupied cell now identifies a pair. Some outputs are unavailable, and the code is nonlinear.'][law],law!=2));
 track('n',3,'Numbers in occupied cells count input pairs. At 256 the grid uses color only. Tags are additional information retained across the readout.');
 meters(['Alphabet',n+' × '+m],['Max fibre',capacity],['Undo bits',Math.log2(capacity)],['Unused cells',Array.from(grid).filter(x=>x==0).length]);
 method('The odd-row test applies when the two visible answers determine both inputs. In each row containing a diagonal, the diagonal is unique. Exchange pairs the remaining letters. A full even square of outputs cannot satisfy that requirement. The additive theorem additionally derives unique halving from a pure-output preparation condition. Neither proof uses a Hilbert space.');
 facts={n,m,law,p,a,k,histogram:[...grid]}
}
