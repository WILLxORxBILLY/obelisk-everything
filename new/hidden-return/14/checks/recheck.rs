// No Python dependencies. Exhaust all sign blocks through six edges, and
// independently differentiate histories by their suffix response table.
use std::collections::BTreeSet;
fn sign(w:u64, i:usize) -> i32 {2*((w>>i)&1) as i32-1}
fn block(w:u64,h:usize) {
    let mut diag=0;
    let mut area=0;
    for i in 0..h {
        let a=sign(w,3*i);
        let b=sign(w,3*i+2);
        let u=sign(w,3*i+3);
        let v=sign(w,3*i+5);
        let l=(a+u+v-b)/2;
        assert_eq!(2*l*l,2+a*u-v*b+a*v-b*u+u*v-a*b);
        for j in 0..h {
            let c=sign(w,3*j+1);
            let q=l*l-c*l;
            assert_eq!(q==0,l==0||c==l);
            if i==j {diag+=q;}
            area+=q;
        }
    }
    assert!(diag*diag<=12*area);
}
fn state(mut w:usize,n:usize,m:usize)->(usize,usize){
    let mut mask=0;
    let mut cost=0;
    for _ in 0..n {
        let d=w%(m+1);
        w/=m+1;
        if d>0 {mask ^= 1<<(d-1);cost+=1;}
    }
    (mask,cost)
}
fn main(){
    let mut count=0;
    for h in 1..=6 {
        for w in 0..1<<(3*(h+1)){block(w,h);count+=1;}
    }
    println!("Rust checked {count} complete sign blocks, all diagonal charges");
    let mut cuts=0;
    for m in 1..=4usize {
        for n in 1..=7usize {
            for t in 0..=n {
                let mut classes=BTreeSet::new();
                let mut seen=BTreeSet::new();
                let mut both=BTreeSet::new();
                let mut witnesses=BTreeSet::new();
                let weights=(0..1usize<<m).map(|x|x.count_ones() as usize);
                let mut reversible=0;
                for j in weights.clone().filter(|j|*j<=t) {reversible+=1+(t-j)/2;}
                for w in 0..(m+1).pow(t as u32) {
                    let (x,c)=state(w,t,m);
                    seen.insert((x,c));
                    both.insert((x,c>0));
                    let mut row=Vec::new();
                    for u in 0..(m+1).pow((n-t) as u32) {
                        row.push(state(u,n-t,m).0==x);
                    }
                    classes.insert(row);
                }
                for x in 0..1usize<<m {
                    let mut tail:Vec<_>=(1..=m).filter(|i|x&(1<<(i-1))!=0).collect();
                    if tail.len()>t {continue;}
                    while tail.len()<=t {
                        let mut a=vec![0;t-tail.len()];
                        a.extend_from_slice(&tail);
                        // Remove the longest common suffix. The exposed outputs must disagree.
                        for b in &witnesses {
                            let b:&Vec<usize>=b;
                            let mut j=t;
                            while j>0&&a[j-1]==b[j-1]{j-=1;}
                            let out=|r:&Vec<usize>| {
                                let mask=r[..j].iter().fold(0,|s,&u|s^((1<<u)>>1));
                                (mask,r[..j].iter().any(|&u|u!=0))
                            };
                            assert_ne!(out(&a),out(b));
                        }
                        witnesses.insert(a);
                        tail.splice(0..0,[1,1]);
                    }
                }
                assert_eq!(reversible,seen.len());
                assert_eq!(reversible,witnesses.len());
                assert_eq!(classes.len(),weights.clone().filter(|j|*j<=t.min(n-t)).count()+usize::from(t.min(m)>n-t));
                assert_eq!(both.len(),weights.filter(|j|*j<=t).count()+usize::from(t>=2));
                cuts+=1;
            }
        }
    }
    println!("Rust checked {cuts} cuts, suffix equivalences and pairwise injectivity witnesses");
}
