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
 const scale=(k,s)=>`<g transform="scale(${k})">${s}</g>`;
 const a=plate(1,35,"One receipt determines the next target",
 "The call 1 → 2 produced 3. A participant w that met 1 must hit exactly one of the other two profiles.",
 [6,7].map((w,i)=>[i?"B    The other maker is positive":"A    The other maker is silent",move(20,0,scale(.86,diagram(w,false))),
   i?"The rule would require 7 → 2.":"The rule would require 6 → 3.",sea]),
 "Comparison selects the complementary target. Eventual service is an additional condition.",
 "Dashes are comparisons with the two possible targets. The darker dashed edge is positive. No firing is inferred.");
 const b=plate(2,35,"What four starting calls can reach",
 "The same four calls start both experiments on the 15 nonzero profiles. A row is a first maker and a column its partner.",
 ["family","all"].map((m,i)=>{
  let d=stages(15,m).at(-1);
  return [i?"B    All incident participants":"A    Only the two makers",move(125,-7,scale(.545,field(d,new Set(d)))),
  d.size+" of 120 directed positive pairs",i?sea:rust]}),
 "The full rule forces reciprocity and connects each new participant to both makers.",
 "Green cells are served. Peach cells are enabled and missing. Gray cells are silent. The initial path is 1, 2, 5, 8, 4.");
 const c=plate(3,36,"When production escapes every point",
 "Finite comparison signatures must distinguish the two ends of each initial edge. The infinite ray admits no finite list.",
 [["A    Finite path, nine starts",scale(.96,network("path",9,graph("path",9).best)),"Two green probes separate all eight edges.",sea],
 ["B    Two disjoint calls on an infinite ray",move(35,0,scale(.82,ray(0)))+move(35,144,scale(.82,ray(1))),"Every start sees at most one output.",rust]],
 "Call (4j + 2, 4j + 3) for each j from zero onward. The enabled pair (0, 1) never fires.",
 "Each purple pair fires. Its two endpoints and their immediate outside neighbors see that output. Later calls move away.");
 const d=plate(4,37,"One missing encounter, identical profiles",
 "Five calls from two initial items of profiles 1 and 2. Both runs add a new term every time. No ordered pair repeats.",
 [false,true].map((ids,i)=>[i?"B    Reveal the parent identities":"A    Read only profiles",move(0,7,scale(.98,trace(5,ids))),i?"Call 3 uses different first makers.":"The entire profile streams agree.",i?rust:sea]),
 "Left eventually serves every ordered pair. Right forever omits 0 → 1 among its actual items.",
 "Ref. is the physical reference moved by the same first-maker profile. No readout of these columns alone resolves the omission.");
 const e=plate(5,37,"Transport and erasure",
 "Write with actor 1 on recipient 2. During transport the same actor moves both the payload and the reference.",
 [2,4].map((n,i)=>[i?"B    Restore every coordinate":"A    Keep the mark while moving",move(0,12,scale(.98,inverse(n))),i?"The final state matches idle.":"The value is 2 again. Its reading changed.",i?rust:sea]),
 "Transport preserves the written bit. Exact undo removes every accessible distinction from idle.",
 "A reader has only the current payload and reference. The earlier rows are shown here for explanation.");
 return [a,b,c,d,e]
}
