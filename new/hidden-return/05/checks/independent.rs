// Exact integer controls independent of the Boolean compiler.
fn triangle() {
    for x in 0..2 {for y in 0..2 {for z in 0..2 {
        let mut found = false;
        for u in 0..3 { for v in 0..3 {
            found |= u!=x && v!=y && u!=v && u!=z && v!=z;
        }}
        assert_eq!(found,z==x || z==y);
    }}}
    println!("Rust: triangle projection checked");
}
fn turn(w:u32,n:u32)->u32 {
    (w>>1)|((w&1)<<(n-1))
}
fn drops(){
    let mut count=0;
    for n in 1..=11 {
        for x in 0..1u32<<n {
            let rise=turn(x,n)&!x;
            let fall=x&!turn(x,n);
            for f in 0..1u32<<n {
                count+=1;
                if fall & !(f|turn(f,n))==0 {assert!(rise.count_ones()<=f.count_ones())}
            }
        }
    }
    println!("Rust: {count} circular mark / flag assignments through length 11");
}
fn signs(){
    for m in (3..=17).step_by(2){
        let mut least=m*m;
        let mut balanced=0;
        let mut moment=0;
        for w in 0..1u32<<m {
            let s=m-2*(w.count_ones() as i32);
            least=least.min(s*s);
            if s.abs()==1 {
                balanced+=1;
                moment+=if (w&1)==((w>>1)&1){1}else{-1};
            }
        }
        assert_eq!(least,1);
        assert_eq!(m*moment,-balanced);
    }
    println!("Rust: odd exchangeable bound and extreme laws through 17 probes");
}
fn test(){
    for n in 0..=24 {
        let p=1i128<<n;
        // Scores and false-zero certificate with common denominator 4^n.
        let (t,x,y)=(p*p,p,1i128);
        let score=|z:i128,q:i128| (y-z)*q*q-2*(x-z)*q+t-z;
        assert_eq!(score(0,p),0);
        for j in 0..=24 {
            let q=1i128<<j;
            assert_eq!(score(0,q),(p-q)*(p-q));
            assert_eq!(score(1,q),score(0,q)-(q-1)*(q-1));
        }
        if n>0 {assert!(score(1,p)<0)}
    }
    // Test the cleared inequalities on a mesh including off-curve triples.
    let mut accepted=0;
    for x in 0..=12i128 { for y in 0..=12i128 {
        for u in 0..=12i128 {for v in 0..=12i128 {
            if 4*y>=v && 4*y-v>=4*x-2*u {
                accepted+=1;
                for q in 1..=100 {
                    assert!(4*q*q*y-4*q*x >= q*q*v-2*q*u);
                }
            }
        }}
    }}
    println!("Rust: dyadic levels through 24, {accepted} transfer pairs on the mesh");
}
fn main(){triangle();drops();signs();test()}
