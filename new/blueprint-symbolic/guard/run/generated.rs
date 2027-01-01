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
