//! Blueprint 26, host bank from 24. Private inhabited addresses, one consumed transaction, no reverse-label input.
//! Grade and word algebra adapted from Blueprint 23 (8683c63, new/blueprint-eight/audit/service.rs).
//! This is an operational host for the declared transfer model. No physical provenance is inferred.
#![forbid(unsafe_code)]
const X: usize = 7;
const W: usize = 9;
const H:[u8;5]=AXES;
const PAIRS:[(u8,u8);4]=[(6, 33), (9, 18), (105, 106), (151, 255)];
fn dot(a: u8, b: u8) -> u8 {
    ((a & b).count_ones() % 2) as u8
}
fn b(x: u8, y: u8) -> u8 {
    ROWS.iter()
        .enumerate()
        .fold(0, |r, (k, a)| r ^ (((x >> k) & 1) * dot(*a, y)))
}
fn roots(tag:char)->[u8;8]{match tag {'E'=>[1, 2, 4, 8, 16, 32, 64, 128],'U'=>[14, 13, 11, 7, 16, 32, 64, 128],_=>panic!()}}
fn installation(tag:char)->[(usize,usize);5]{match tag {'E'=>[(8, 5), (0, 1), (5, 1), (1, 2), (2, 6)],'U'=>[(8, 5), (5, 3), (3, 6), (0, 1), (5, 1)],_=>panic!()}}
fn rank(rows: impl Iterator<Item = u16>) -> usize {
    let mut basis = [0; 16];
    for mut x in rows {
        while x != 0 {
            let k = x.trailing_zeros() as usize;
            if basis[k] == 0 {
                basis[k] = x;
                break;
            }
            x ^= basis[k];
        }
    }
    basis.iter().filter(|x| **x != 0).count()
}
#[derive(Clone, Copy, Eq, PartialEq, Debug)]
struct Word {
    x: u8,
    z: u8,
    s: u8,
}
impl Word {
    fn at(v: u8) -> Self {
        let mut w = Self { x: 0, z: 0, s: 0 };
        for (k, (p, r)) in PAIRS.into_iter().enumerate() {
            w.x |= b(v, r) << k;
            w.z |= b(v, p) << k;
        }
        w
    }
    fn mul(self, v: Self) -> Self {
        Self {
            x: self.x ^ v.x,
            z: self.z ^ v.z,
            s: self.s ^ v.s ^ dot(self.z, v.x),
        }
    }
    fn neg(self, f: u8) -> Self {
        Self {
            s: self.s ^ f,
            ..self
        }
    }
    fn inv(self) -> Self {
        self.neg(dot(self.z, self.x))
    }
    fn scalar(self) -> u8 {
        assert_eq!((self.x, self.z), (0, 0));
        self.s
    }
}
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
struct Role {
    g: u8,
    w: Word,
}
#[derive(Debug, Eq, PartialEq)]
struct Bank {
    tag: char,
    slots: Vec<Role>,
    graph: Vec<u16>,
}
impl Bank {
    fn new(tag: char, orientation: u8) -> Self {
        let mut a = Bank {
            tag,
            slots: vec![],
            graph: vec![],
        };
        for (i, g) in roots(tag).into_iter().enumerate() {
            a.insert(Role {
                g,
                w: Word::at(g).neg((orientation >> i) & 1),
            });
        }
        a.invariant();
        a
    }
    fn insert(&mut self, r: Role) {
        let j = self.slots.len();
        let mut row = 0;
        for (i, x) in self.slots.iter().enumerate() {
            let bit = u16::from(b(x.g, r.g));
            row |= bit << i;
            self.graph[i] |= bit << j;
        }
        self.slots.push(r);
        self.graph.push(row);
    }
    fn bit(&self, i: usize, j: usize) -> u8 {
        ((self.graph[i] >> j) & 1) as u8
    }
    fn invariant(&self) {
        let n = self.slots.len();
        assert_eq!(self.graph.len(), n);
        assert_eq!(rank(self.graph.iter().copied()), 8);
        assert_eq!(rank(self.slots.iter().map(|r| r.g.into())), 8);
        for (i, x) in self.slots.iter().enumerate() {
            // Coordinates and rank are checked independently, never used as a phase oracle.
            assert_eq!(x.w, Word::at(x.g).neg(x.w.s));
            assert_eq!(self.graph[i] >> n, 0);
            for (j, y) in self.slots.iter().enumerate() {
                assert_eq!(self.bit(i, j), b(x.g, y.g));
            }
        }
    }
    fn open(&mut self, x: usize, a: usize) {
        let j = self.slots.len();
        assert!(matches!((x, a, j), (0, 1, 8) | (7, 6, 9)));
        assert_eq!(self.bit(x, a), 1);
        let l = self.slots[x];
        let r = self.slots[a];
        self.insert(Role {
            g: l.g ^ r.g,
            w: l.w.mul(r.w),
        });
        self.invariant();
    }
    fn can_close(&self, x: usize, a: usize) -> bool {
        let j = self.slots.len() - 1;
        matches!((x, a, j), (0, 1, 8) | (7, 6, 9))
            && self.bit(x, a) == 1
            && self.slots[j].g == self.slots[x].g ^ self.slots[a].g
            && self.slots[j].w == self.slots[x].w.mul(self.slots[a].w)
    }
    fn close(&mut self, x: usize, a: usize) {
        assert!(self.can_close(x, a));
        self.slots.pop();
        self.graph.pop();
        for row in &mut self.graph {
            *row &= (1 << self.slots.len()) - 1;
        }
        self.invariant();
    }
    fn update(&mut self, i: usize, j: usize, undo: bool, flip: u8) {
        assert_ne!(i, j);
        let a = self.slots[i];
        let t = &mut self.slots[j];
        let factor = if undo { a.w.inv() } else { a.w };
        t.g ^= a.g;
        t.w = t.w.mul(factor.neg(flip));
        // Evolving Graph conjugation. Actor and target incidences are read before the update.
        self.graph[j] ^= self.graph[i];
        for row in &mut self.graph {
            *row ^= ((*row >> i) & 1) << j;
        }
        self.invariant();
    }
    fn hit(&mut self, i: usize, j: usize, undo: bool, flip: u8) {
        assert_eq!(self.bit(i, j), 1);
        self.update(i, j, undo, flip)
    }
    fn silent64(&mut self, undo: bool) {
        // Narrow authorization. The only allowed silent recipient is the returning junction.
        let expected = if undo { 67 } else { 3 };
        assert_eq!(self.slots.len(), 9);
        assert_eq!(
            (self.slots[6].g, self.slots[8].g, self.bit(6, 8)),
            (64, expected, 0)
        );
        assert_eq!(rank(self.slots[..8].iter().map(|r| r.g.into())), 8);
        assert_eq!(
            self.slots[8].g,
            self.slots[0].g ^ self.slots[1].g ^ (if undo { 64 } else { 0 })
        );
        self.update(6, 8, undo, 0);
        assert_eq!(self.slots[8].g, expected ^ 64);
    }
    fn load(&mut self, tag: char) {
        self.open(0, 1);
        self.silent64(false);
        for (i, j) in installation(tag) {
            self.hit(i, j, false, 0);
        }
        self.open(X, self.coords()[0]);
        assert_eq!(self.slots[W].g,self.slots[X].g^H[0]);
    }
    fn unload(&mut self, tag: char) {
        self.close(X, self.coords()[0]);
        for (i, j) in installation(tag).into_iter().rev() {
            self.hit(i, j, true, 0);
        }
        self.silent64(true);
        self.close(0, 1);
    }
    fn terminal(&self) -> u8 {
        self.slots[9]
            .w
            .inv()
            .mul(self.slots[7].w)
            .mul(self.slots[self.coords()[0]].w)
            .scalar()
    }
    fn coords(&self) -> [usize; 5] {
        let tag=self.tag; let wired = match tag {'E'=>[6, 1, 8, 5, 2],'U'=>[6, 1, 8, 5, 3],_=>panic!()};
        assert_eq!(wired.map(|i| self.slots[i].g), H);
        wired
    }
}
impl Bank {
    fn snapshot(&self) -> Vec<[u8; 2]> {
        self.slots.iter().map(|r| [r.g, r.w.s]).collect()
    }
    fn twist(&mut self, j: usize, d: u8) {
        self.slots[j].w = self.slots[j].w.neg(d)
    }
}
// Emitted by guard/build.py from acquired pairings and native derive. No prefix rows.
pub const AXES:[u8;5]=[36,96,67,99,100];
pub const ROWS:[u8;8]=[22,41,73,134,97,146,148,104];
pub const P:[bool;5]=[true,false,true,false,false];
pub const GRAM:[[bool;5];5]=[[false,true,true,true,true],[true,false,true,true,true],[true,true,false,true,true],[true,true,true,false,true],[true,true,true,true,false]];
pub fn trap(c:[u8;4])->bool{
    debug_assert!(c.iter().all(|&v|v<=2));
    let one=true;
    let hi0=c[0]==2;
    let lo1=c[1]==1;
    let hi1=c[1]==2;
    let hi2=c[2]==2;
    let lo3=c[3]==1;
    let hi3=c[3]==2;
    let g12=hi1&hi3;
    let g13=g12^one;
    let g14=hi0&hi2;
    let g15=g14^one;
    let g16=lo1^lo3;
    let g17=lo1&lo3;
    let g18=g16^g17;
    let g19=g15^one;
    let g20=g18^one;
    let g21=g19&g20;
    let g22=g13&g21;
    g22
}
pub fn admissions(c:[u8;4],flag:bool)->[bool;5]{
    debug_assert!(c.iter().all(|&v|v<=2));
    let one=true;
    let lo0=c[0]==1;
    let hi0=c[0]==2;
    let lo1=c[1]==1;
    let hi1=c[1]==2;
    let lo2=c[2]==1;
    let hi2=c[2]==2;
    let lo3=c[3]==1;
    let hi3=c[3]==2;
    let g0=hi1^lo1;
    let g1=hi3^lo3;
    let g2=hi0^hi2;
    let g3=g0^hi0;
    let g4=g2&g3;
    let g5=g4^hi0;
    let g6=g0^g2;
    let g7=g1&g6;
    let g8=g5^g7;
    let g9=flag^one;
    let g10=g8&g9;
    let g11=g10^one;
    let g12=hi1&hi3;
    let g13=g12^one;
    let g23=lo1^one;
    let g24=g23^lo2;
    let g25=g24^lo3;
    let g26=hi2&lo0;
    let g27=g13&g26;
    let g28=hi0^one;
    let g29=g25&g28;
    let g30=g11&g29;
    let g31=g27^one;
    let g32=g30&g31;
    let g33=lo0^lo2;
    let g34=g33^lo3;
    let g35=hi1^one;
    let g36=g34&g35;
    let g37=g11&g36;
    let g38=lo0^one;
    let g39=g38^lo1;
    let g40=g39^lo3;
    let g41=hi0&lo2;
    let g42=g13&g41;
    let g43=hi2^one;
    let g44=g40&g43;
    let g45=g11&g44;
    let g46=g42^one;
    let g47=g45&g46;
    let g48=lo0^lo1;
    let g49=g48^lo2;
    let g50=hi3^one;
    let g51=g49&g50;
    let g52=g11&g51;
    let g53=g49^lo3;
    let g54=g53^one;
    let g55=g54&g9;
    let g56=g55&g8;
    [g32,g37,g47,g52,g56]
}
pub fn allows(c:[u8;4],e:bool,a:usize)->bool{a<5 && admissions(c,e)[a]}

// Generated from Core and native derive.
#[allow(unused_variables)]
pub fn wire(x:[u8;6])->[u8;3]{
    let [v2,v3,v4,v5,v6,v7]=x;
    let v8 = v5 ^ v6;
    let v9 = v4 & v8;
    let v10 = v5 ^ v9;
    let v11 = v2 & v10;
    let v12 = v6 ^ v9;
    let v13 = v3 & v12;
    let v14 = v4 ^ v7;
    [v11,v13,v14]
}


// Specialization to four paid actors, one committed test at paid cut four.
// A call carries the occupied graph and a protected byte. No prefix lookup.
type Counts=[u8;4];
#[derive(Clone,Copy,PartialEq,Debug)]
struct Cell{ c:Counts, e:bool, p:usize }
fn weight(c:Counts)->u8{c.iter().sum()}
fn phase(k:u8,e:bool)->bool{if e{k>=4}else{k<=4}}
fn toggle(c:Counts,i:usize)->usize{c.iter().skip(i+1).map(|v|*v as usize).sum::<usize>()&1}
fn step(s:Cell,i:usize)->Option<Cell>{
    if !allows(s.c,s.e,i){return None}
    let mut t=s;
    if i==4{t.e=true}else{t.p^=toggle(s.c,i);t.c[i]+=1}
    Some(t)
}
fn pred(t:Cell,i:usize)->Option<Cell>{
    let mut s=t;
    if i==4{if !t.e{return None}s.e=false}
    else{if t.c[i]==0{return None}s.c[i]-=1;s.p^=toggle(t.c,i)}
    if phase(weight(s.c),s.e)&&step(s,i)==Some(t){Some(s)}else{None}
}
fn choose(n:u8,k:u8)->u32{assert!(k<=n&&n<=2);if k==1{n as u32}else{1}}
// Aggregate memo lives only for this control invocation. No per-label keys.
#[derive(Default)]
struct Work{memo:std::collections::BTreeMap<Counts,[u32;2]>, terms:usize, blocks:usize}
impl Work {
    fn count(&mut self,z:Counts)->[u32;2]{
        if let Some(r)=self.memo.get(&z){return *r}
        let [op,cp,on,cn]=z;
        let k=op+on+2*(cp+cn);
        let mut r=[0,0];
        if k==0{r[0]=1}
        else if op==on+k%2{
            // Last hit at even paid index opens P or closes N.
            // At odd index it opens N or closes P. A closing term
            // inserts a new odd label after the opens of its type.
            for j in if k%2==1{[0,3]}else{[2,1]}{
                if z[j]==0{continue}
                let mut d=z;d[j]-=1;
                if j%2==1{d[j-1]+=1}
                let t=self.count(d);
                let shift=if j<2{on as usize&1}else{0};
                for a in 0..z[j] {
                    let i=shift^if j%2==0{a as usize&1}else{0};
                    r[0]+=t[i];r[1]+=t[1-i];self.terms+=1;
                }
            }
        }
        self.memo.insert(z,r);r
    }
    fn exact(&mut self,s:Cell)->u32{
        if !phase(weight(s.c),s.e)||trap(s.c){return 0}
        let mut z=[0;4];let mut twist=0;
        for i in 0..4{
            let j=if P[i]{0}else{2};
            if s.c[i]==1{if j==0{twist^=z[2]&1}z[j]+=1}
            if s.c[i]==2{z[j+1]+=1}
        }
        self.count(z)[s.p^twist as usize]
    }
    fn mass(&mut self,o:Counts,c:Counts,h:usize)->u32{
        self.blocks+=1;
        let (mut open,mut closed,mut left)=([0;2],[0;2],[0;2]);
        for i in 0..4{
            let j=usize::from(!P[i]);
            if o[i]==1{open[j]+=1}
            else if i<h{closed[j]+=c[i]/2}
            else{left[j]+=1}
        }
        let mut m=0;
        for a in 0..=left[0]{for b in 0..=left[1]{
            let cp=closed[0]+a;let cn=closed[1]+b;
            if cp==2&&open[1]==0&&cn<2{continue}
            let t=self.count([open[0],cp,open[1],cn]);
            let k=open[0]+open[1]+2*(cp+cn);
            m+=(t[0]+t[1])*choose(left[0],a)*choose(left[1],b)*if k==4{2}else{1};
        }}
        m
    }
    fn decode(&mut self,o:Counts,mut r:u32)->(Cell,u32){
        let mut c=o;
        for i in 0..4{if o[i]==0{
            let m=self.mass(o,c,i+1);
            if r>=m{c[i]=2;r-=m}
        }}
        for e in [false,true]{for p in 0..2{
            let s=Cell{c,e,p};let m=self.exact(s);
            if r<m{return (s,r)}
            r-=m;
        }}
        panic!("unattained code")
    }
    fn encode(&mut self,s:Cell,mut r:u32)->u8{
        assert!(r<self.exact(s));
        let o=s.c.map(|t|t%2);
        for i in 0..4{if s.c[i]==2{
            let mut c=s.c;c[i]=0;r+=self.mass(o,c,i+1);
        }}
        for e in [false,true]{for p in 0..2{
            let t=Cell{c:s.c,e,p};
            if t==s{assert!(r<64);return r as u8}
            r+=self.exact(t)
        }}
        unreachable!()
    }
    fn forward(&mut self,s:Cell,r:u32,j:usize)->Option<u8>{
        let t=step(s,j)?;
        let mut l=r;
        for a in 0..j{if let Some(d)=pred(t,a){l+=self.exact(d)}}
        Some(self.encode(t,l))
    }
    fn backward(&mut self,t:Cell,mut r:u32)->Option<(usize,u8)>{
        for a in 0..5{if let Some(s)=pred(t,a){
            let m=self.exact(s);
            if r<m{return Some((a,self.encode(s,r)))}
            r-=m;
        }}
        assert_eq!((t.c,t.e,t.p,r),([0;4],false,0,0));None
    }
}
fn put(v:&mut [u8;47],i:usize,w:usize,t:u8){for j in 0..w{v[i+j]=(t>>j)&1}}
fn evaluate(pins:Counts,code:u8)->Answer {
    let u=std::array::from_fn::<_,4,_>(|i|pins[i]^P[i] as u8);
    // K4 incidence is its own inverse over F2.
    let s=u.iter().fold(0,|a,x|a^x);
    let o=u.map(|x|x^s);
    let mut w=Work::default();
    let (cell,r)=w.decode(o,code.into());
    assert_eq!(w.encode(cell,r),code);
    let mut v=[0;47];
    if cell.c==[2;4]&&cell.e{v[0]=1;v[1]=cell.p as u8}
    for i in 0..5{
        let j=2+7*i;
        if let Some(m)=w.forward(cell,r,i){v[j]=1;put(&mut v,j+1,6,m)}
        else{put(&mut v,j+1,6,code)}
    }
    if let Some((a,b))=w.backward(cell,r){v[37]=1;put(&mut v,38,3,a as u8);put(&mut v,41,6,b)}
    usage(w.memo.len(),w.terms,w.blocks);
    Answer(v)
}
const KEY:[usize;4]=[0,1,2,3];



// Verification counters live outside the service. They never flow to control.
thread_local! {static STAT: std::cell::Cell<[usize;7]>=const {std::cell::Cell::new([0;7])};}
fn usage(a:usize,b:usize,c:usize){
    STAT.with(|z|{let mut t=z.get();t[0]+=1;
        for (i,x) in [a,b,c].into_iter().enumerate(){t[i+1]+=x;t[i+4]=t[i+4].max(x)}
        z.set(t)});
}
#[derive(Clone,Copy,Debug,PartialEq)]
struct Block{f:Counts,bits:[[u8;3];4],p:u8,cut:Option<u8>}
impl Block {
    fn one()->Self{Self{f:[0;4],bits:[[1,1,0];4],p:0,cut:None}}
    fn letter(a:usize)->Self{
        let mut x=Self::one();
        if a==4{x.cut=Some(0)}
        else{x.f[a]=1;for i in 0..4{x.bits[i]=[(i!=a) as u8,1,GRAM[i][a] as u8]}}
        x
    }
    fn join(self,v:Self)->Self{
        let mut z=self;z.p^=v.p;
        for i in 0..4{
            let [a,b,c]=self.bits[i];let [d,e,f]=v.bits[i];
            z.bits[i]=wire([a,b,c,d,e,f]);
            z.f[i]+=v.f[i];
            z.p^=(v.f[i]&1)*(toggle(self.f,i) as u8);
        }
        if let Some(t)=v.cut {assert!(z.cut.is_none());z.cut=Some(weight(self.f)+t)}
        z
    }
}
fn challenge(tag:char,h:&str) {
    let mut g=Gate::new(tag,0);let mut block=Block::one();
    for a in h.bytes(){
        let j=(a-b'A')as usize;
        g.offer(j as u8).commit().unwrap();
        block=block.join(Block::letter(j));
    }
    assert!((0..4).all(|i|block.bits[i][P[i]as usize]==1));
    if block.cut.is_some(){assert_eq!(block.cut,Some(4))}
    let mut approved=0;
    for j in 0..5{
        let before=(g.bank.snapshot(),g.packed);
        if let Some(e)=g.offer(j).commit(){
            approved|=1<<j;
            let q=g.pop().unwrap();
            assert_eq!((q[0],q[1],q[7],q[10]),(e[0],e[1],e[10],e[7]));
        }
        assert_eq!(before,(g.bank.snapshot(),g.packed))
    }
    println!("[{},{},{},{},{}]",g.bank.slots[X].g,g.packed&63,approved,block.p,block.cut.is_some()as u8);
}


type Edge = [u8;13];
struct Gate { bank: Bank, packed:u8 }
struct Request<'a> {gate:&'a mut Gate, issue:Option<u8>}
struct Answer([u8;47]);
impl Answer {
    fn bits(&self, i:usize,k:usize)->u8 {
        (0..k).fold(0,|s,j|s|(self.0[i+j]<<j))
    }
    fn step(&self, issue:Option<u8>)->Option<(u8,u8)> {
        match issue {
            Some(a) if a<5 => {let j=2+7*a as usize;
                (self.0[j]!=0).then(||(a,self.bits(j+1,6)))}
            Some(_)=>None,
            None=>(self.0[37]!=0).then(||(self.bits(38,3),self.bits(41,6))),
        }
    }
}
impl Gate {
    fn new(tag:char, signs:u8)->Self {
        let mut bank=Bank::new(tag,signs);bank.load(tag);
        Self{bank,packed:0}
    }
    fn control(&self)->Answer {
        let pins=KEY.map(|a|self.bank.bit(self.bank.coords()[a],X));
        evaluate(pins,self.packed&63)
    }
    fn offer(&mut self,a:u8)->Request<'_>{Request{gate:self,issue:Some(a)}}
    fn pop(&mut self)->Option<Edge>{Request{gate:self,issue:None}.commit()}
    fn diagnose(&mut self)->Option<[u8;3]> {
        let r=self.control();
        if r.0[0]==0 {return None}
        let p=r.0[1];let rho=self.bank.terminal();
        let tau=(self.packed>>6)^self.bank.slots[X].w.s;
        self.bank.twist(X,p^tau);
        self.bank.twist(W,rho^tau);
        Some([p,rho,tau])
    }
    fn release(mut self)->Bank {
        assert!(self.control().step(None).is_none());
        self.bank.unload(self.bank.tag);
        self.bank
    }
}
impl Request<'_> {
    fn commit(self)->Option<Edge> {
        let g=self.gate;
        let (a,c)=g.control().step(self.issue)?;
        let i=g.bank.coords()[a as usize];
        let act=g.bank.slots[i];let x=g.bank.slots[X];let w=g.bank.slots[W];
        let h=g.bank.bit(i,X);
        let undo=self.issue.is_none();
        assert_eq!(h,b(x.g,act.g));
        assert_eq!(h,u8::from(a!=4));
        if h==1{g.bank.hit(i,X,undo,0)}
        let base=g.packed&63;
        g.packed=c;
        if !undo && g.control().0[0]!=0 {
            let s=w.w.mul(g.bank.slots[g.bank.coords()[0]].w.inv()).s;
            g.packed |= s<<6;
        }
        let y=g.bank.slots[X];
        Some([a,i as u8,act.g,act.w.s,h,x.g,x.w.s,base,y.g,y.w.s,c,w.g,w.w.s])
    }
}

// The external harness supplies offers, fault interventions and permitted invocation.
fn main(){
    let input=std::io::read_to_string(std::io::stdin()).unwrap();
    let mut seen=std::collections::BTreeSet::new();
    let mut tags=std::collections::BTreeSet::new();
    let mut total=0;
    for row in input.lines(){
        let fields:Vec<_>=row.split_ascii_whitespace().collect();
        let layout=fields[0].chars().next().unwrap();
        if fields[1]=="?" {challenge(layout,fields.get(2).copied().unwrap_or(""));continue}
        let signs=fields[1].parse::<u8>().unwrap();
        let tx=fields[2].parse::<u8>().unwrap();let tw=fields[3].parse::<u8>().unwrap();
        let mut gate=Gate::new(layout,signs);
        let commissioned=gate.bank.snapshot();
        let mut fwd=vec![];let mut rev=vec![];
        for k in fields[4].bytes(){
            let r=gate.control();
            assert_eq!(r.0[0],0);
            if gate.bank.slots[X].g==128 {tags.insert(gate.packed);}
            seen.insert((gate.bank.slots[X].g,gate.packed&63));
            if k==b'E' {
                let before=(gate.bank.snapshot(),gate.packed);
                drop(gate.offer(k-b'A'));
                assert!(gate.offer(0).commit().is_none());
                assert_eq!(before,(gate.bank.snapshot(),gate.packed));
            }
            let e=gate.offer(k-b'A').commit().unwrap();
            if k==b'E'{
                assert_eq!(e[4],0);assert_ne!(e[7],e[10]);
                assert!(gate.offer(4).commit().is_none());
            }
            fwd.push(e);
        }
        tags.insert(gate.packed);
        seen.insert((gate.bank.slots[X].g,gate.packed&63));
        gate.bank.twist(X,tx);gate.bank.twist(W,tw);
        let [p,rho,tau]=gate.diagnose().unwrap();
        assert_eq!([p^tau,rho^tau],[tx,tw]);
        while let Some(e)=gate.pop(){rev.push(e);assert!(rev.len()<100)}
        assert_eq!(fwd.len(),rev.len());
        for (a,b) in fwd.iter().rev().zip(&rev) {
            let mut e=*a;for j in 5..8{e.swap(j,j+3)}
            assert_eq!(e,*b);
        }
        assert_eq!(commissioned,gate.bank.snapshot());
        let back=gate.release();
        assert_eq!(back,Bank::new(layout,signs));
        total+=1;
        println!("[{p},{rho},{tau},{commissioned:?},{fwd:?},{rev:?},{:?}]",back.snapshot());
    }
    STAT.with(|s|eprintln!("evaluations, totals and maxima for memo cells, signed terms and branch sums {:?}",s.get()));
    eprintln!("{total} restored runs, {} prefix keys, {} distinct grade-128 tags",seen.len(),tags.len());
}
