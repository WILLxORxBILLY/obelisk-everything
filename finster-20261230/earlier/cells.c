/* Proves  Phi(x,y,s) >= 0  on all cells: w,w' in [0,1], (H,O),(H',O') in the triangle H,O>=0,H+O<=1, s in [0,1].   (kappa = 1/8)
   t = w w' + 2s-1,  a = (A-B/2) t + (D-E)/2,  k0 = B/2 t^3 + (D+E)/2 t^2 + F(2s-1) + G,  K = a q + k0 + R <E,E'>.
   Lines (L >= A_e q + v_e for every pair; M = m1m1'+m2m2', D = sqrt(m1m1'm2m2'), all divided by N^2 N'^2):
     0: A=1/4   v = t^2/4 - 3/2 M        1: A=3/4  v = -M/2          2: A=0  v = 2D         3: A=0  v = t^2/8
     4: A=1/2   v = 0                    5: A=0    v = 3/8 t^2 - 2M  6: A=0  v = 5/24 t^2 - 4/3 D    7: A=5/8  v = -D/2
     8: A=0     v = 11/40 t^2 - C        9: A=11/16 v = -5/16 C      with C = 2/3 m1m1' + 2 m2m2', used only where m2m2' <= m1m1'/9
   On each cell: nonnegative weights with sum 1 are chosen so that sum(weight*A_e) = a + shift; |q| <= 4 pays 4|shift|.
   sum(weight*v_e) - k0 - R e(x)e(y) is a polynomial: degree MW in w and in w', 3 in s, 2 in each triangle.  Its Bernstein coefficients are computed
   by interpolation at nodes; if all exceed TOL (a proved bound of the rounding error) the cell is proved, else it is cut in two. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
#include <time.h>
#define PM 8
#define NX 8
typedef double Lab[3][3];
typedef struct {double w0,w1,y0,y1,s0,s1,X[3][2],Y[3][2];int dep;} Cell;
static int PW[7],MW; static double Z[7][3*PM][3*PM],BI[NX][NX],BS[4][4],TOL,ATOL;
static const double AL[10]={.25,.75,0,0,.5,0,0,.625,0,.6875}; static const int II[6]={0,1,2,0,0,1},JJ[6]={0,1,2,1,2,2};
static double worst=1e9;
static void lines(double t,double M,double Q,double Ql,double C,double*v){double t2=t*t;v[0]=.25*t2-1.5*M;v[1]=-.5*M;v[2]=2*Ql;v[3]=.125*t2;v[4]=0;v[5]=.375*t2-2*M;v[6]=(5./24)*t2-(4./3)*Q;v[7]=-.5*Q;v[8]=.275*t2-C;v[9]=-.3125*C;}
static double root(double H,double O){double T=1-H-O;if(T<0)T=0;return .5*sqrt(T*(T+2*H));}
#define RV(a,b) KV[6][i][a][i2][b]
static int cell(const Cell*c,int*cut){
  const int m=MW,n=m+1; double w[NX],y[NX],s[4]; static double KV[7][NX][3][NX][3],px[NX][3][3*PM],py[NX][3][3*PM];
  for(int i=0;i<n;i++){w[i]=c->w0+(c->w1-c->w0)*i/m;y[i]=c->y0+(c->y1-c->y0)*i/m;} for(int i=0;i<4;i++)s[i]=c->s0+(c->s1-c->s0)*i/3;
  for(int e=0;e<7;e++){int P=PW[e];static double T[NX][3][3*PM];
    /* basis functions theta_l * C(P-1,p) w^p (1-w)^(P-1-p): all >= 0, sum = 1 */
    for(int i=0;i<n;i++)for(int j=0;j<3;j++){double L[3]={1-c->X[j][0]-c->X[j][1],c->X[j][0],c->X[j][1]},R[3]={1-c->Y[j][0]-c->Y[j][1],c->Y[j][0],c->Y[j][1]};
      for(int p=0;p<P;p++){double a=1,b=1,cb=1;for(int q=0;q<p;q++){a*=w[i];b*=y[i];cb=cb*(P-1-q)/(q+1);}for(int q=p;q<P-1;q++){a*=1-w[i];b*=1-y[i];}for(int l=0;l<3;l++){px[i][j][l*PM+p]=L[l]*cb*a;py[i][j][l*PM+p]=R[l]*cb*b;}}}
    for(int i=0;i<n;i++)for(int j=0;j<3;j++)for(int l=0;l<3;l++)for(int q=0;q<P;q++){double r=0;for(int k=0;k<3;k++)for(int p=0;p<P;p++)r+=px[i][j][k*PM+p]*Z[e][k*PM+p][l*PM+q];T[i][j][l*PM+q]=r;}
    for(int i=0;i<n;i++)for(int j=0;j<3;j++)for(int i2=0;i2<n;i2++)for(int k=0;k<3;k++){double r=0;for(int l=0;l<3;l++)for(int q=0;q<P;q++)r+=T[i][j][l*PM+q]*py[i2][k][l*PM+q];KV[e][i][j][i2][k]=r;}}
  /* triangle data: mu1 = T/2+H, mu2 = T/2, root = sqrt(mu1 mu2): concave, so vertex values bound it below and any tangent above */
  double mu[2][3][2],lo_[2][3],up_[2][3],cen[2][2]={{0,0},{0,0}},ev[2][NX][3],rmx[2],qc[2];
  for(int f=0;f<2;f++){const double (*L)[2]=f?c->Y:c->X;double a0=f?c->y0:c->w0,a1=f?c->y1:c->w1,wm=(a0+a1)/2;for(int j=0;j<3;j++){double T=1-L[j][0]-L[j][1];if(T<0)T=0;mu[f][j][0]=T/2+L[j][0];mu[f][j][1]=T/2;lo_[f][j]=root(L[j][0],L[j][1])*(1-1e-13);cen[f][0]+=L[j][0]/3;cen[f][1]+=L[j][1]/3;}
    double T=1-cen[f][0]-cen[f][1],e=sqrt((T/2+cen[f][0])/fmax(T/2,1e-9));if(e>1e3)e=1e3;rmx[f]=0;for(int j=0;j<3;j++){up_[f][j]=(mu[f][j][0]/e+e*mu[f][j][1])/2;double r=mu[f][j][0]>0?mu[f][j][1]/mu[f][j][0]:1;if(r>rmx[f])rmx[f]=r;} qc[f]=root(cen[f][0],cen[f][1]);
    /* |E| <= (1+w)/sqrt2 (H+O)  and  |E| <= P(H+O/2) + (1+w)/sqrt2 (ep + (1-w^2)O/ep)/2, P=(1-w^2)/2 */
    const double r2=.70710679;double ep=sqrt(fmax((1-wm*wm)*cen[f][1],0));if(ep<.02)ep=.02;double e1=(1+wm)*r2*(cen[f][0]+cen[f][1]),e2=(1-wm*wm)/2*(cen[f][0]+cen[f][1]/2)+(1+wm)*r2*.5*(ep+(1-wm*wm)*cen[f][1]/ep);
    for(int i=0;i<n;i++)for(int j=0;j<3;j++){double u=f?y[i]:w[i];ev[f][i][j]=e1<=e2?(1+u)*r2*(L[j][0]+L[j][1]):(1-u*u)/2*(L[j][0]+L[j][1]/2)+(1+u)*r2*.5*(ep+(1-u*u)*L[j][1]/ep);}}
  int u8=rmx[0]*rmx[1]<=.1111; Lab Mm,Ql,Qu,C4;for(int j=0;j<3;j++)for(int k=0;k<3;k++){Mm[j][k]=mu[0][j][0]*mu[1][k][0]+mu[0][j][1]*mu[1][k][1];Ql[j][k]=lo_[0][j]*lo_[1][k];Qu[j][k]=up_[0][j]*up_[1][k];C4[j][k]=2./3*mu[0][j][0]*mu[1][k][0]+2*mu[0][j][1]*mu[1][k][1];}
  static double av[NX][NX][4][3][3],kv[NX][NX][4][3][3],AC[3][3][NX][NX][4];
  for(int i=0;i<n;i++)for(int i2=0;i2<n;i2++)for(int r=0;r<4;r++){double cc=2*s[r]-1,t=w[i]*y[i2]+cc;for(int j=0;j<3;j++)for(int k=0;k<3;k++){double A=KV[0][i][j][i2][k],B=KV[1][i][j][i2][k],D=KV[2][i][j][i2][k],E=KV[3][i][j][i2][k];av[i][i2][r][j][k]=(A-B/2)*t+(D-E)/2;kv[i][i2][r][j][k]=B/2*t*t*t+(D+E)/2*t*t+KV[4][i][j][i2][k]*cc+KV[5][i][j][i2][k];}}
  double amin=1e9,amax=-1e9;
  for(int j=0;j<3;j++)for(int k=0;k<3;k++){double T1[NX][NX][4],T2[NX][NX][4];
    for(int a=0;a<n;a++)for(int i2=0;i2<n;i2++)for(int r=0;r<4;r++){double z=0;for(int i=0;i<n;i++)z+=BI[a][i]*av[i][i2][r][j][k];T1[a][i2][r]=z;}
    for(int a=0;a<n;a++)for(int b=0;b<n;b++)for(int r=0;r<4;r++){double z=0;for(int i=0;i<n;i++)z+=BI[b][i]*T1[a][i][r];T2[a][b][r]=z;}
    for(int a=0;a<n;a++)for(int b=0;b<n;b++)for(int q=0;q<4;q++){double z=0;for(int r=0;r<4;r++)z+=BS[q][r]*T2[a][b][r];AC[j][k][a][b][q]=z;if(z<amin)amin=z;if(z>amax)amax=z;}}
  amin-=ATOL;amax+=ATOL;
  /* centre values guide the choice of lines (no rigour needed here) */
  double wc=(c->w0+c->w1)/2,yc=(c->y0+c->y1)/2,sc=(c->s0+c->s1)/2,tc=wc*yc+2*sc-1,ac=(amin+amax)/2,pp=(1-wc*wc)*(1-yc*yc)/4,T=1-cen[0][0]-cen[0][1],T_=1-cen[1][0]-cen[1][1],vc[10];
  {double a1=(T/2+cen[0][0])*(T_/2+cen[1][0]),a2=T*T_/4;lines(tc,pp*(a1+a2),pp*qc[0]*qc[1],pp*qc[0]*qc[1],pp*(2./3*a1+2*a2),vc);}
  double d1=amin<0?-amin:0,d2=amax>.75?amax-.75:0; int cutw=0; if(d1>0&&d2>0)cutw=1;
  double shift=d1-d2,loss=4*(d1+d2),alo=amin+shift,ahi=amax+shift,a_=ac+shift; if(alo<0)alo=0; 
  int Zs[5]={2,3,5,6,8},nz=u8?5:4,z0=2;for(int i=0;i<nz;i++)if(vc[Zs[i]]>vc[z0])z0=Zs[i];
  int P[6]={z0,0,4,7,9,1},hv[6],nh=0;for(int i=0;i<6;i++){if(P[i]==9&&!u8)continue;while(nh>=2){int o=P[hv[nh-2]],p=P[hv[nh-1]],q=P[i];double u=(AL[p]-AL[o])/(AL[q]-AL[o]);if(vc[p]<=vc[o]+u*(vc[q]-vc[o])+1e-15)nh--;else break;}hv[nh++]=i;}
  int g=0;for(int i=0;i+1<nh;i++)if(a_>=AL[P[hv[i]]])g=i;
  double ex[5]={0,0,0,0,0};for(int j=0;j<3;j++)for(int k=0;k<3;k++)for(int a=0;a<n;a++)for(int b=0;b<n;b++)for(int q=0;q<4;q++){double z=AC[j][k][a][b][q];if(a<m)ex[0]=fmax(ex[0],m*fabs(AC[j][k][a+1][b][q]-z));if(b<m)ex[1]=fmax(ex[1],m*fabs(AC[j][k][a][b+1][q]-z));if(q<3)ex[2]=fmax(ex[2],3*fabs(AC[j][k][a][b][q+1]-z));for(int l=0;l<3;l++){ex[3]=fmax(ex[3],fabs(AC[l][k][a][b][q]-z));ex[4]=fmax(ex[4],fabs(AC[j][l][a][b][q]-z));}}
  double gx=0,gy=0;for(int j=0;j<3;j++){gx=fmax(gx,up_[0][j]-lo_[0][j]);gy=fmax(gy,up_[1][j]-lo_[1][j]);} gx*=pp*.5;gy*=pp*.5;
  double best=-1e9; *cut=-1;
  if(!cutw)for(int alt=0;alt<2;alt++){
    int i0=g,i1=g+1,fx=-1;double eta=0;
    if(alo>=AL[P[hv[g]]]&&ahi<=AL[P[hv[g+1]]]){if(alt){if(g+2<nh)i1=g+2;else break;}}
    else{if(alt)break;
      if(alo<AL[P[hv[g]]]&&g>0&&ahi<=AL[P[hv[g+1]]]){fx=g;i0=g-1;} else if(ahi>AL[P[hv[g+1]]]&&g+2<nh&&alo>=AL[P[hv[g]]]){fx=g+1;i1=g+2;}
      else{while(i0>0&&alo<AL[P[hv[i0]]])i0--;while(i1<nh-1&&ahi>AL[P[hv[i1]]])i1++;}}
    double Ao=AL[P[hv[i0]]],Aq=AL[P[hv[i1]]],Ap=fx>=0?AL[P[hv[fx]]]:0;
    if(fx>=0){eta=fmin((alo-Ao)/(Ap-Ao),(Aq-ahi)/(Aq-Ap))*(1-1e-9);if(eta<0)eta=0;if(eta>1)eta=1;}
    double base=eta*Ap+(1-eta)*Ao; if(!(alo>=base-1e-12&&ahi<=base+(1-eta)*(Aq-Ao)+1e-12))break;   /* weights eta, U, 1-eta-U are >= 0 */
    int usez=hv[i0]==0||hv[i1]==0||(fx>=0&&hv[fx]==0),ne=usez?nz:1,ord[5],NC=36*n*n*4;{int k=0;ord[k++]=z0;for(int i=0;i<nz;i++)if(Zs[i]!=z0)ord[k++]=Zs[i];}
    static double C[5][36*NX*NX*4],Phi[6][6][NX][NX][4];double bmi=-1e9,bth=1;int b1=0,b2=0;
    for(int e=0;e<ne;e++){int ze=ord[e];
      for(int i=0;i<n;i++)for(int i2=0;i2<n;i2++){double pq=(1-w[i]*w[i])*(1-y[i2]*y[i2])/4;for(int r=0;r<4;r++){double t=w[i]*y[i2]+2*s[r]-1;Lab Lp,U,Dl;
        for(int j=0;j<3;j++)for(int k=0;k<3;k++){double v[10];lines(t,pq*Mm[j][k],pq*Qu[j][k],pq*Ql[j][k],pq*C4[j][k],v);double vo=v[hv[i0]==0?ze:P[hv[i0]]],vq=v[P[hv[i1]]],vp=fx>=0?v[hv[fx]==0?ze:P[hv[fx]]]:0;
          Lp[j][k]=eta*vp+(1-eta)*vo-kv[i][i2][r][j][k]-loss;U[j][k]=(av[i][i2][r][j][k]+shift-base)/(Aq-Ao);Dl[j][k]=vq-vo;}
        for(int A=0;A<6;A++)for(int B=0;B<6;B++){int j=II[A],j2=JJ[A],k=II[B],k2=JJ[B];
          Phi[A][B][i][i2][r]=(Lp[j][k]+Lp[j2][k]+Lp[j][k2]+Lp[j2][k2]+U[j][k]*Dl[j2][k2]+U[j2][k]*Dl[j][k2]+U[j][k2]*Dl[j2][k]+U[j2][k2]*Dl[j][k]
            -(RV(j,k)*ev[0][i][j2]*ev[1][i2][k2]+RV(j2,k)*ev[0][i][j]*ev[1][i2][k2]+RV(j,k2)*ev[0][i][j2]*ev[1][i2][k]+RV(j2,k2)*ev[0][i][j]*ev[1][i2][k]))/4;}}}
      double mi=1e9,*Ce=C[e];int q0=0;
      for(int A=0;A<6;A++)for(int B=0;B<6;B++){double T1[NX][NX][4],T2[NX][NX][4];
        for(int a=0;a<n;a++)for(int i2=0;i2<n;i2++)for(int r=0;r<4;r++){double z=0;for(int i=0;i<n;i++)z+=BI[a][i]*Phi[A][B][i][i2][r];T1[a][i2][r]=z;}
        for(int a=0;a<n;a++)for(int b=0;b<n;b++)for(int r=0;r<4;r++){double z=0;for(int i=0;i<n;i++)z+=BI[b][i]*T1[a][i][r];T2[a][b][r]=z;}
        for(int a=0;a<n;a++)for(int b=0;b<n;b++)for(int q=0;q<4;q++){double z=0;for(int r=0;r<4;r++)z+=BS[q][r]*T2[a][b][r];Ce[q0++]=z;if(z<mi)mi=z;}}
      if(mi>=TOL){if(mi<worst)worst=mi;return 1;} if(mi>bmi){bmi=mi;b1=b2=e;bth=1;}
      for(int f=0;f<e;f++){double*Cf=C[f],lo=0,hi=1,t0=0,bb=-1e9;for(int it=0;it<9;it++){double th=(lo+hi)/2,m1=1e9;int im=0;for(int q=0;q<NC;q++){double z=Cf[q]+th*(Ce[q]-Cf[q]);if(z<m1){m1=z;im=q;}}
          if(m1>=TOL){if(m1<worst)worst=m1;return 1;} if(m1>bb){bb=m1;t0=th;} if(Ce[im]>Cf[im])lo=th;else hi=th;} if(bb>bmi){bmi=bb;b1=f;b2=e;bth=1-t0;}}}
    if(bmi>best){best=bmi;double*Ca=C[b1],*Cb=C[b2],vr[5]={0,0,0,0,0};
      #define CM(A,B,a,b,q) (bth*Ca[((((A)*6+(B))*n+(a))*n+(b))*4+(q)]+(1-bth)*Cb[((((A)*6+(B))*n+(a))*n+(b))*4+(q)])
      for(int A=0;A<6;A++)for(int B=0;B<6;B++)for(int a=0;a<n;a++)for(int b=0;b<n;b++)for(int q=0;q<4;q++){double z=CM(A,B,a,b,q);if(a<m)vr[0]=fmax(vr[0],m*fabs(CM(A,B,a+1,b,q)-z));if(b<m)vr[1]=fmax(vr[1],m*fabs(CM(A,B,a,b+1,q)-z));if(q<3)vr[2]=fmax(vr[2],3*fabs(CM(A,B,a,b,q+1)-z));if(A<3)for(int l=0;l<A;l++)vr[3]=fmax(vr[3],fabs(CM(l,B,a,b,q)-z));if(B<3)for(int l=0;l<B;l++)vr[4]=fmax(vr[4],fabs(CM(A,l,a,b,q)-z));}
      for(int i=0;i<5;i++)vr[i]+=.1*ex[i];vr[3]+=4*gx;vr[4]+=4*gy;*cut=0;for(int i=1;i<5;i++)if(vr[i]>vr[*cut])*cut=i;}}
  if(*cut<0){double z[5]={c->w1-c->w0,c->y1-c->y0,2*(c->s1-c->s0),0,0};for(int j=0;j<3;j++)for(int k=0;k<3;k++){z[3]=fmax(z[3],fabs(c->X[j][0]-c->X[k][0])+fabs(c->X[j][1]-c->X[k][1]));z[4]=fmax(z[4],fabs(c->Y[j][0]-c->Y[k][0])+fabs(c->Y[j][1]-c->Y[k][1]));}*cut=0;for(int i=1;i<5;i++)if(z[i]>z[*cut])*cut=i;}
  return 0;}
static void bisect(const double T[3][2],double A[3][2],double B[3][2]){int b=0,c=1;double d=-1;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++){double x=T[i][0]-T[j][0],y=T[i][1]-T[j][1],e=x*x+y*y+(x+y)*(x+y);if(e>d){d=e;b=i;c=j;}}double m[2]={(T[b][0]+T[c][0])/2,(T[b][1]+T[c][1])/2};memcpy(A,T,48);memcpy(B,T,48);memcpy(A[b],m,16);memcpy(B[c],m,16);}
int main(int argc,char**argv){ /* file  i j k  slices  seconds : block w in [i,i+1]/4, w' in [j,j+1]/4, s in [k,k+1]/slices */
  FILE*f=fopen(argv[1],"r");int bi=atoi(argv[2]),bj=atoi(argv[3]),bk=atoi(argv[4]),SL=atoi(argv[5]);double TL=atof(argv[6]);if(fscanf(f,"%d %lf %lf",&MW,&TOL,&ATOL)!=3)return 1;
  for(int i=0;i<=MW;i++)for(int j=0;j<=MW;j++)if(fscanf(f,"%lf",&BI[i][j])!=1)return 1; for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(fscanf(f,"%lf",&BS[i][j])!=1)return 1;
  for(int e=0;e<7;e++){if(fscanf(f,"%d",&PW[e])!=1)return 1;for(int i=0;i<3*PW[e];i++)for(int j=0;j<3*PW[e];j++){double z;if(fscanf(f,"%lf",&z)!=1)return 1;Z[e][(i/PW[e])*PM+i%PW[e]][(j/PW[e])*PM+j%PW[e]]=z;}} fclose(f);
  static Cell st[2000];int sp=0,md=0;long tot=0;clock_t t0=clock();Cell c={bi/4.,(bi+1)/4.,bj/4.,(bj+1)/4.,bk/(double)SL,(bk+1)/(double)SL,{{0,0},{1,0},{0,1}},{{0,0},{1,0},{0,1}},0};st[sp++]=c;
  while(sp){Cell q=st[--sp];int d;tot++;if(cell(&q,&d)){if(q.dep>md)md=q.dep;continue;} if(q.dep>=80||(clock()-t0)/(double)CLOCKS_PER_SEC>TL){printf("OPEN %d %d %d cells %ld depth %d\n",bi,bj,bk,tot,q.dep);return 2;}
    Cell u=q,v=q;u.dep++;v.dep++;if(d==0)u.w1=v.w0=(q.w0+q.w1)/2;else if(d==1)u.y1=v.y0=(q.y0+q.y1)/2;else if(d==2)u.s1=v.s0=(q.s0+q.s1)/2;else if(d==3)bisect(q.X,u.X,v.X);else bisect(q.Y,u.Y,v.Y);st[sp++]=u;st[sp++]=v;}
  printf("PROVED %d %d %d cells %ld depth %d time %.0f\n",bi,bj,bk,tot,md,(clock()-t0)/(double)CLOCKS_PER_SEC);return 0;}
