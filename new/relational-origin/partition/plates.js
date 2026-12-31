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
 const a=plate(1,31,"Which values count as fresh?",
 "Each row is a plus refinement of the same rank-four comparison. Each column is a nonzero profile.",
 [0,2].map(i=>[i?"B    Identify both pairs as fresh":"A    Observe the bare hits",`<g transform="scale(.95)">${matrix(i).s}</g>`,i?"One partition survives the role labels.":"All ten partitions fit both equations.",i?sea:rust]),
 "The hits 1 + 2 → 3 and 1 + 15 → 14 identify the partition only with information about roles.",
 "Large dots denote marks. A check indicates a compatible row. Knowing all bare comparison outcomes leaves ten rows.");
 const b=plate(2,31,"What the reader must do",
 "First write 3 by turning 2 with 1. The same commands then act on the payload in both experiments.",
 [[1],[1,4,5]].map((p,i)=>{
  let m=motion(p);
  return [i?"B    Close a silent triangle":"A    Reuse a fresh maker",move(0,24,m.s)+T(12,245,i?"The chart returns. The reference flips.":"The value 2 is fresh in the fixed chart.",21,grey),
   i?"The hidden bit t distinguishes two readers.":"Moving the reader preserves the mark.",i?rust:sea]
 }),
 "A single reference transports the partition for every payload receiving the same command.",
 "The shift d determines every reading on lifted values. An extra probe can distinguish the two physical references.");
 const c=plate(3,32,"The same marks can hide different makers",
 "After each hit, read the mark and try one independent erasing actor drawn from the same fresh law.",
 [0,.5].map((t,i)=>{
  let v=trial(4,"plane",t);
  return [i?"B    Half the mass redirected to 1, 4, 5":"A    Uniform fresh inputs",distribution(v.pi,v.y,1/6)+T(24,268,"Hit "+(i?"1/3":"4/9")+"       Mean erasure 2/3",21,grey),
   "H(pair given mark) = "+fmt(v.hp,6)+" bits",i?rust:sea]
 }),
 "The mark and its erasure rate agree exactly. The hit rate and conditional maker entropy differ.",
 "Rank four. Each bar is a mark probability given a hit. The dashed line is 1/6. Both parents are independent.");
 const d=plate(4,33,"The price of recovering both children",
 "Rank six. The parent alone must restore its ordered children on every valid split, recursively.",
 [3,5].map((h,i)=>{
  let v=capacity(6,h);
  return [i?"B    Through ten fresh leaves":"A    Through six fresh leaves",move(0,18,widths(6,h))+T(14,251,v.P.toLocaleString("en-US")+" possible parents",21,grey),
   i?"32 six-bit slots realize the sharp bound.":"Eight six-bit slots suffice at peak two.",sea]
 }),
 "Two simultaneous values force affine output. Three let a prepared program decode a dense packet.",
 "Widths count parent bits. Horizontal scales differ by panel. Requiring a success bit for arbitrary inputs rules out peak two.");
 const e=plate(5,34,"All makers of 3 still leave four laws",
 "Begin with fresh pairs (1, 2), (5, 6) and (9, 10). Across four specimens the extra pair (4, 8) always hits.",
 [false,true].map((typed,i)=>[i?"B    Also certify both inputs fresh":"A    Observe one extra hit",move(0,25,star(1,typed).s),i?"One table remains.":"All four tables still fit.",i?sea:rust]),
 "Freshness of 4 and 8 supplies the two missing constraints. The hit alone supplies neither.",
 "Columns 4 + 9 and 5 + 8 show two other possible probes. Only 4 + 8 is added to the original evidence here.");
 return [a,b,c,d,e]
}
