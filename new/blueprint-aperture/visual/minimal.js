// The return path may consume the first output again, or issue another turn.
function minimal(f,m){
 const k=pop[m],d=partial(f,m,240),r=B(d,48),small=m&(-m);
 const x=k===2?(r?48:80):240,y=k===2?(r?64:32):(r?64:16);
 const again=k===2,active=again?small:m,delta=partial(f,active,x),b=B(delta,y),u=b^+(k===3);
 const work=[[m,240],...(again?[[small,x]]:[])].flatMap(([s,p])=>ids(s).map(i=>{
   const v=banks[f][i-1],mid=turn(v,p),back=turn(v,mid),hit=B(p,mid);
   test(hit===1&&back===p,'Effective contact '+i);
   return [i,p,v,mid,hit,back];
 }));
 test(delta===partial(f,m,x)&&(!again||!partial(f,m^small,x)),'Omission has zero change');
 test(r===(pop[m&3]&1)&&u===+(f==='U'),'Output '+f+' '+m);
 const name='Min'+f+ids(m).join(''),native=replay(name);
 test(eq([r,b,u,work.length*2],[native.r,native.b,native.u,native.calls]),'Native agreement '+name);
 return {k,d,r,x,y,b,u,again,active,delta,work,native,name};
}
// Every launch/reader mask occurs via a combination of pins 16,32,64,128.
// The decision tree observes two aggregate bits. Its service test uses every subset.
function countPolicies(bound){
 const tests=seq(256,j=>{
  const x=j&240,y=(j&15)<<4;
  return ['E','U'].flatMap((f,u)=>masks(2).map(m=>{
   const hit=m&sum(moves(f,x).slice(0,4).map((v,i)=>v?1<<i:0));
   return {m,u,x,hit,word:read(f,m,x,y)};
  }));
 });
 function joins(a,b,branch){
  const seen=[0,0];
  for(const [i,{m,u,hit,word}] of a.entries()){
   if(word!==branch)continue;
   if((hit|b[i].hit)!==m||pop[hit]+(a[i].x===b[i].x?0:pop[b[i].hit])>bound)return false;
   seen[u]|=1<<b[i].word;
  }
  return !(seen[0]&seen[1]);
 }
 let first=0,allTrees=0;
 for(const a of tests){
  const [z,o]=[0,1].map(r=>sum(tests.map(b=>+joins(a,b,r))));
  if(z*o)first++;
  allTrees+=z*o;
 }
 return {first,allTrees};
}
const frontier=[2,3,4].map(countPolicies);
function liveMin(){
 const k=pop[S],left=ids(S)[0],e=minimal('E',S);
 const step=+val('minStep'),second=step===2;
 put('minCost',metrics([['Required sites',k],['Forward hits',e.work.length,true],['Return turns',e.work.length],['Body assignments',e.native.steps]]));
 put('minRule','Launch <b>240</b> at each selected site. Read the combined change with <b>48</b>. The result r = <b>'+e.r+'</b> is the parity of selected sites in {1, 2}. '+(k===2?
 'For r = 0 use (80, 32), for r = 1 use (48, 64). Only the smaller site contributes to this second probe. Issue it at site <b>'+left+'</b> alone.':
 'Read the same change again with 16 for r = 0 or 64 for r = 1.'+(k===3?' Flip this second bit for size three.':'')));
 put('minRuns',['E','U'].map(f=>{
   const a=minimal(f,S);
   const work=second?a.work:a.work.slice(0,k);
   return '<article class="panel"><h3>Frame '+f+' · '+a.name+'.obl</h3>'+
    table(['Read','Launch','Reader','XOR','Bit'],[['1',240,48,a.d,a.r],['2',a.again?a.x:'reuse',a.y,second?a.delta:'·',second?a.b:'·']],step-1)+
    table(['Site','Start','Actor','Mid','Hit','Back'],work)+
    metrics([['Frame bit',second?a.u:'—',second],['Full audit',a.native.scored+' / '+a.native.scored]])+'</article>';
 }).join(''));
 note('minOutcome',!second?'The first bit is identical on both frames. Inspect the second reading to see which frame acted.':k===2?'Both first returns are '+e.d+'. The extra turn yields the contribution of site '+left+'. The second reading now distinguishes E from U.':'Two readings, one launch per site. Every site moves on 240. Its in-flight comparison survives restoration.',second?'good':'');
 put('wireCost',k===1?'A lone site can be anywhere. The lead gives no positional promise.':
  table(['Lead','Site','E at 128','U at 128','Hits','Releases'],[left,ids(S).at(-1)].map((i,j)=>[j?'Last instead':'Least selected',i,...['E','U'].map(f=>read(f,1<<(i-1),240,128)),k,i===4?'Inverted':'Frame']),0));
 put('minProof',table(['Hit cap','Possible first tests','Legal adaptive trees'],frontier.map(({first,allTrees},i)=>[i+2,first+' of 256',allTrees]),1));
}
