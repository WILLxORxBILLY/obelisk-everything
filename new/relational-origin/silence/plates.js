() => {
 const move=(x,y,s)=>`<g transform="translate(${x} ${y})">${s}</g>`;
 const T=(x,y,v,r=20,c=ink,w=500)=>text(x,y,v,r,c,"start",w);
 const plate=(k,report,heading,intro,panels,conclusion,scope)=>{
  let s=`<rect width="1240" height="785" fill="#fffefa"/><rect width="1240" height="8" fill="${ink}"/>`;
  s+=T(48,59,"OBELISK   /   RELATIONAL ORIGIN",18,sea,700)+text(1192,59,`REPORT ${report}    ·    FIGURE 0${k}`,18,sea,"end",700);
  s+=`<text x="48" y="125" font-family="serif" font-size="49" fill="${ink}">${heading}</text>`;
  s+=T(48,170,intro,21,grey)+line(48,198,1192,198,"#b3c6bf",1.5)+line(620,222,620,620,"#b3c6bf",1.5);
  panels.forEach(([title,draw,cap,c],j)=>{
   const x=42+584*j;s+=T(x+13,251,title,25,ink,650)+move(x,278,draw)+T(x+13,606,cap,20,c,650)
  });
  s+=line(48,648,1192,648,"#b3c6bf",1.5)+T(48,699,conclusion,23,ink,650)+T(48,744,scope,19,grey);
  return `<svg xmlns="http://www.w3.org/2000/svg" width="1240" height="785" viewBox="0 0 1240 785" role="img" aria-labelledby="name desc"><title id="name">${heading}</title><desc id="desc">${intro} ${conclusion} ${scope}</desc>${s}</svg>`
 };
 const a=plate(1,29,"An intrinsic mark and its erasure",
 "Both inputs are prepared on 1 or 2. The reader sees the recipient alone and has no command count.",
 [1,2].map(i=>[i===1?"A    One turn":"B    Repeating the same turn",move(0,42,track(1,i)),i===1?"3 certifies an effective call.":"2 is also possible under inaction.",i===1?sea:rust]),
 "The positive encounter is distinguishable until a legal second call restores the initial state.",
 "An issued silent turn and a withheld turn are indistinguishable on the unchanged recipient.");
 const b=plate(2,28,"The table can outlive the parent links",
 "The four starts are a, b, c, d. Each nontrivial tag constrains one parity of the six comparison bits.",
 [[3,6,7,12,14],[3,6,7,12,14,15]].map((t,i)=>{
  const r=solve(new Set(t),false);
  return [i?"B    Add the tag abcd":"A    Keep ab, bc, abc, cd, bcd",net(r.bits),
    `Rank ${r.rank}   ·   ${r.laws.length} compatible table${i?"":"s"}`,i?sea:rust]
 }),
 "The missing comparison is forced silent by the last equation. It never needs to fire.",
 "Solid lines are positive, dotted lines silent, dashed lines undetermined. Only authenticated positive generation is assumed.");
 const X=new Set(V.filter(x=>!Q(x))),A=new Set(V.filter(Q));
 const c=plate(3,29,"Which later turns preserve the mark?",
 "Nine fresh profiles and six possible hit images exhaust the nonzero profiles in the rank-four space.",
 [0,1].map(i=>{
  const p=new Set(A);if(i)p.add(1);
  const o=inspect(X,p);
  return [i?"B    Also permit actor 1":"A    Only actors with Q = 1",marks(o),`${o.both.length} profiles possible in both classes`,i?rust:sea]
 }),
 "The two classes remain separate exactly while every nonzero later actor has Q = 1.",
 "Dark entries can occur. Orange marks the overlap after arbitrary later turns. This criterion uses a maximal fresh alphabet.");
 const d=plate(4,27,"A fixed maker has no finite complete list",
 "Each positive neighbor requires two children, one in each order. Every child is another neighbor.",
 [3,4].map(i=>[`${i===3?"A":"B"}    Required depth ${i}`,move(0,i===3?32:5,tree(i)),
   `${2**i} in the last level   ·   ${2**(i+1)-1} without cycles`,sea]),
 "Even with cycles, adjacent levels cannot overlap. The final two require 3 × 2ʰ⁻¹ identities.",
 "The drawings use fresh children and omit the fixed maker. Two colors indicate the two orders. No firing schedule is assumed.");
 return [a,b,c,d];
}
