// Length-p closed endpoint walks with the middle signs maximized independently.
fn ac(x: usize) -> (i32,i32) { (2*(x as i32/2)-1,2*(x as i32%2)-1) }
fn best(p:usize)->i32 {
    let mut val=-100000;
    for first in 0..16 {
        let mut v=[-100000;16];
        v[first]=0;
        for _ in 0..p {
            let mut d=[-100000;16];
            for (i,&prefix) in v.iter().enumerate() {
                let (a,c)=ac(i/4);
                let (b,e)=ac(i%4);
                for j in 0..4 {
                    let (x,y)=ac(j);
                    let k=(i%4)*4+j;
                    d[k]=d[k].max(prefix+b*(c+e)+(-2*b+e+2*a-2*x+y).abs());
                }
            }
            v=d;
        }
        val=val.max(v[first]);
    }
    val
}
fn bit(cond:bool)->i32 {if cond {1} else {-1}}
fn window(h:usize) {
    let n=4*h+2;
    let b=|i:usize| bit(i%n>=2*h);
    let a=|i:usize| b(i)*bit(i%2==0);
    let c=|i:usize| bit((i%n+n-h)%n<n/2);
    for j in 0..n {
        let r:i32=(0..n).map(|i|a(i)*c(i+j)).sum();
        assert_eq!(r,2*bit(j.min(n-j)<=h));
    }
    let mut v=[0;9];
    for i in 0..n {
        let (x,y,z)=(a(i),b(i),c(i));
        let (s,t,u)=(a(i+1),b(i+1),c(i+1));
        assert_eq!(x+s,t-y);
        for (k,g) in [x*y,z*y,y*t,x*s,z*u,x*t,z*t,y*s,y*u].iter().enumerate() {v[k]+=g;}
    }
    let r=n as i32-4;
    assert_eq!(v,[0,0,r,-r,r,4,4,-4,-4]);
}
fn main() {
    periods();
    let a:Vec<_>=(1..=12).map(best).collect();
    assert_eq!(a[7],32);
    println!("Closed scores p=1..12 {:?}",a);
    for h in 1..=128 {window(h);}
    println!("128 lag and saturation checks including every ordered cyclic offset passed");
}

// Evaluate the arbitrary-length dual on all cyclic A,C,B words of period p.
// Hold A fixed. Dynamic programming states encode (C,B), in that order.
fn lower(g:&[i32],p:usize)->i32 {
    let mut result=100000000;
    for mask in 0..(1<<p) {
        // The simultaneous sign complement preserves every product.
        if mask&1!=0 {continue;}
        let a=|j:usize| bit(mask & (1<<(j%p))!=0);
        let mut m=[[100000000;4];4];
        for i in 0..4 {m[i][i]=0;}
        for j in 0..p {
            let mut h=g[1]*a(j);
            for k in 1..p {h+=g[10+k]*a(j+p-k);}
            let mut next=[[100000000;4];4];
            for i in 0..4 {
                let (c,b)=ac(i);
                for k in 0..4 {
                    let (y,z)=ac(k);
                    let cost=g[0]+h*c+g[2]*a(j)*b+g[3]*c*b+g[4]*b*z+
                         g[5]*a(j)*a(j+1)+g[6]*c*y+g[7]*a(j)*z+
                         g[8]*c*z+g[9]*b*a(j+1)+g[10]*b*y;
                    for u in 0..4 {next[u][k]=next[u][k].min(m[u][i]+cost);}
                }
            }
            m=next;
        }
        for i in 0..4 {result=result.min(m[i][i]);}
    }
    result
}
fn periods() {
    let dir=std::env::args().nth(1).unwrap();
    for p in 8..=16 {
        let s=std::fs::read_to_string(format!("{}/p{}",dir,p)).unwrap();
        let g:Vec<i32>=s.split_whitespace().map(|x|x.parse().unwrap()).collect();
        assert_eq!(g.len(),p+10);
        assert!(g.iter().all(|x|x.abs()<100000));
        assert_eq!(lower(&g,p),0);
    }
    println!("Exact integer dual minima zero at lengths 8 through 16");
    for p in 8..=17 {
        let s=std::fs::read_to_string(format!("{}/f{}",dir,p)).unwrap();
        let g:Vec<i32>=s.split_whitespace().map(|x|x.parse().unwrap()).collect();
        assert_eq!(g.len(),p+10);
        assert!(g.iter().all(|x|x.abs()<100000));
        assert_eq!((g[6],g[8]),(0,0));
        assert_eq!(lower(&g,p),0);
    }
    println!("Five steps: exact integer dual minima zero from 8 to 17");
}
