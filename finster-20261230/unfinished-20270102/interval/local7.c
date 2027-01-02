/* near the words: slack(rho*y)/rho^2 >= mu > 0 for 0<=rho<=R1, max(|ya|,|ya'|,yxi,yxi')=1, yxi>=|ydl| sqrt(1-2 rho^2 ydl^2) (same for ').
   slack/rho^2 = sum_{2<=|al|<=KP} c_al rho^(|al|-2) y^al  -  (sum_{|be|<=4} r_be rho^|be| y^be) e e'  -+ rest ,  e = sqrt(yxi^2+ydl^2-rho^2 ydl^4).
   box bound: smallest corner value - sum width^2/8 * sup(second derivative). */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
#include <omp.h>
#define NM 1000
static int n,al[NM][6],dg[NM];static double c[NM],REST,R1,MU,RM=0,rc[260]; /* RM > 0: contacts 'other','opp' with the overlap bound; RM >= sup R */static int nR,rl[260][6],rd[260];
typedef struct {double lo[7],hi[7];int dep;} Cell; /* rho, a, xi, dl, a', xi', dl' */
static double pw(double x,int k){double z=1;while(k--)z*=x;return z;}
static int cell(const Cell*q,int*cut,double*least){const double*lo=q->lo,*hi=q->hi;double wd[7],M[7];for(int i=0;i<7;i++){wd[i]=hi[i]-lo[i];M[i]=fmax(fabs(lo[i]),fabs(hi[i]));}
  for(int j=0;j<2;j++){double d0=lo[3+3*j],d1=hi[3+3*j],ad=d0>0?d0:(d1<0?-d1:0);if(hi[2+3*j]<ad*sqrt(1-2.01*hi[0]*hi[0])-1e-13)return 1;}
  double pm[7][8];for(int i=0;i<7;i++){pm[i][0]=1;for(int k=1;k<8;k++)pm[i][k]=pm[i][k-1]*M[i];}
  double U[7]={0};for(int t=0;t<n;t++){int d=dg[t];double ac=fabs(c[t]);double rr=pm[0][d-2];for(int i=0;i<6;i++){int k=al[t][i];if(k<2||wd[i+1]==0)continue;if(d==2){U[i+1]+=2*c[t];continue;}double z=ac*k*(k-1)*rr;for(int l=0;l<6;l++)z*=pm[l+1][l==i?k-2:al[t][l]];U[i+1]+=z;}if(d>=4){double z=ac*(d-2)*(d-3)*pm[0][d-4];for(int l=0;l<6;l++)z*=pm[l+1][al[t][l]];U[0]+=z;}}
  /* - R e e' : R>0, e convex in (yxi,ydl) up to the small term rho^2 ydl^4 */ double e0=sqrt(M[2]*M[2]+M[3]*M[3]),e1=sqrt(M[5]*M[5]+M[6]*M[6]),Rm=0,dR[6]={0},rI[6]={0},Rr=0,Rrr=0;for(int t=0;t<nR;t++){int d=rd[t];double ac=fabs(rc[t]),P=1;for(int l=0;l<6;l++)P*=pm[l+1][rl[t][l]];Rm+=ac*pm[0][d]*P;if(d>0)Rr+=ac*d*pm[0][d-1]*P;if(d>1)Rrr+=ac*d*(d-1)*pm[0][d-2]*P;
    for(int i=0;i<6;i++){int k=rl[t][i];if(!k)continue;double z=ac*pm[0][d]*k;for(int l=0;l<6;l++)z*=pm[l+1][l==i?k-1:rl[t][l]];dR[i]+=z;if(k>1){double y=ac*pm[0][d]*k*(k-1);for(int l=0;l<6;l++)y*=pm[l+1][l==i?k-2:rl[t][l]];rI[i]+=y;}}}
  for(int i=0;i<6;i++){double ei=i%3==0?0:1.05,eo=i<3?e1:e0;U[i+1]+=rI[i]*e0*e1+2*dR[i]*ei*eo+(i%3==2?Rm*eo*8*M[0]*M[0]*M[i+1]:0);}
  U[0]+=Rrr*e0*e1+2*Rr*(e0*M[6]*M[6]*M[6]+e1*M[3]*M[3]*M[3])*2*M[0]+Rm*4*(e0*M[6]*M[6]*M[6]+e1*M[3]*M[3]*M[3]);
  double err=0;for(int i=0;i<7;i++)err+=wd[i]*wd[i]/8*fmax(0,U[i]);
  int fr[7],nf=0;for(int i=0;i<7;i++)if(wd[i]>0)fr[nf++]=i;double val[128],mn=1e99;
  double pl[7][2][8];for(int i=0;i<7;i++)for(int s=0;s<2;s++){double x=s?hi[i]:lo[i];pl[i][s][0]=1;for(int k=1;k<8;k++)pl[i][s][k]=pl[i][s][k-1]*x;}
  for(int v=0;v<(1<<nf);v++){int s[7]={0};for(int i=0;i<nf;i++)s[fr[i]]=v>>i&1;double z=0;const double*p0=pl[0][s[0]],*p1=pl[1][s[1]],*p2=pl[2][s[2]],*p3=pl[3][s[3]],*p4=pl[4][s[4]],*p5=pl[5][s[5]],*p6=pl[6][s[6]];
    for(int t=0;t<n;t++)z+=c[t]*p0[dg[t]-2]*p1[al[t][0]]*p2[al[t][1]]*p3[al[t][2]]*p4[al[t][3]]*p5[al[t][4]]*p6[al[t][5]];
    double y[7]={p0[1],p1[1],p2[1],p3[1],p4[1],p5[1],p6[1]},R=0;for(int t=0;t<nR;t++)R+=rc[t]*p0[rd[t]]*p1[rl[t][0]]*p2[rl[t][1]]*p3[rl[t][2]]*p4[rl[t][3]]*p5[rl[t][4]]*p6[rl[t][5]];
    z-=fmax(R,0)*sqrt(fmax(0,y[2]*y[2]+y[3]*y[3]-y[0]*y[0]*y[3]*y[3]*y[3]*y[3]))*sqrt(fmax(0,y[5]*y[5]+y[6]*y[6]-y[0]*y[0]*y[6]*y[6]*y[6]*y[6]));val[v]=z;if(z<mn)mn=z;}
  /* the rest has only orders >= 7 of the slack, so rest/rho^2 <= REST (rho/R1)^5 ; 2e-9 for rounding */ double q5=hi[0]/R1*(1+1e-12),rest=REST*q5*q5*q5*q5*q5+2e-9; if(RM>0){ /* R * rest of the overlap bound / rho^2 : third order and higher.  p <= 1.001 xi for rho <= .02 */ double P=1.001*M[2],Q=1.001*M[5],D=M[3],E=M[6],de=D*E,h=M[0];
    rest+=RM*(h*(de*(P+Q)+2*(P*D*M[5]+Q*E*M[2]))+h*h*de*(3*P*P+3*Q*Q+5*P*Q+de))*(1+1e-12);} double res=mn-err-rest;if(res>MU){if(res<*least)*least=res;return 1;}
  double best=-1;for(int i=0;i<nf;i++){double v=0;for(int k=0;k<(1<<nf);k++)if(!(k>>i&1))v=fmax(v,fabs(val[k]-val[k|1<<i]));double sc=wd[fr[i]]*wd[fr[i]]/8*fmax(0,U[fr[i]])*3+(mn-rest<MU?v*.5:0);if(sc>best){best=sc;*cut=fr[i];}}if(q->dep%7==6){best=-1;for(int i=0;i<nf;i++)if(wd[fr[i]]*(fr[i]?1:R1>0?1/R1:1)>best){best=wd[fr[i]]*(fr[i]?1:1/R1);*cut=fr[i];}}return 0;}
int main(int argc,char**argv){FILE*f=fopen(argv[1],"r");if(fscanf(f,"%d %lf %lf %lf %lf",&n,&R1,&REST,&MU,&RM)!=5)return 1;for(int i=0;i<n;i++){dg[i]=0;for(int k=0;k<6;k++){if(fscanf(f,"%d",&al[i][k])!=1)return 1;dg[i]+=al[i][k];}if(fscanf(f,"%lf",&c[i])!=1)return 1;}if(fscanf(f,"%d",&nR)!=1||nR>260)return 1;for(int i=0;i<nR;i++){rd[i]=0;for(int k=0;k<6;k++){if(fscanf(f,"%d",&rl[i][k])!=1)return 1;rd[i]+=rl[i][k];}if(fscanf(f,"%lf",&rc[i])!=1)return 1;}fclose(f);if(RM>0)nR=0;
  double TL=atof(argv[2]);long tot=0;int bad=0;double least=1e9,t0=omp_get_wtime();double wv[7]={0};int wd_=0;
  /* faces: ya=+-1, yxi=1 (the faces of the second point follow by symmetry); first split into tasks */
  static Cell task[4096];int nt=0;for(int fc=0;fc<3;fc++)for(int k=0;k<1024;k++){Cell q;double L[7]={0,-1,0,-1.001,-1,0,-1.001},H[7]={R1,1,1,1.001,1,1,1.001}; /* |dl| <= xi/sqrt(1-2dl^2) <= 1.0002 xi */int fx=fc<2?1:2;double vx=fc==1?-1:1;for(int i=0;i<7;i++){q.lo[i]=L[i];q.hi[i]=H[i];}q.lo[fx]=q.hi[fx]=vx;q.dep=0;int fr[6],m=0;for(int i=1;i<7;i++)if(i!=fx)fr[m++]=i;for(int b=0;b<10;b++){int i=fr[b%5];double md=(q.lo[i]+q.hi[i])/2;if(k>>b&1)q.lo[i]=md;else q.hi[i]=md;}task[nt++]=q;}
  #pragma omp parallel for schedule(dynamic,1) reduction(+:tot)
  for(int t=0;t<nt;t++){Cell*st=malloc(3000*sizeof(Cell));int sp=0;st[sp++]=task[t];double ls=1e9;while(sp&&!bad){Cell q=st[--sp];int d=0;tot++;if(cell(&q,&d,&ls))continue;if(q.dep>90||sp>2990||((tot&63)==0&&omp_get_wtime()-t0>TL)){
        #pragma omp critical
        {if(!bad){bad=1;wd_=q.dep;for(int i=0;i<7;i++)wv[i]=(q.lo[i]+q.hi[i])/2;}}break;}Cell u=q,v=q;u.dep++;v.dep++;u.hi[d]=v.lo[d]=(q.lo[d]+q.hi[d])/2;st[sp++]=u;st[sp++]=v;}free(st);
    #pragma omp critical
    if(ls<least)least=ls;}
  printf("%s cells %ld least %.2e time %.0f",bad?"OPEN":"PROVED",tot,least,omp_get_wtime()-t0);if(bad)printf("  dep %d at rho %.4f a %.3f xi %.3f dl %.3f a' %.3f xi' %.3f dl' %.3f",wd_,wv[0],wv[1],wv[2],wv[3],wv[4],wv[5],wv[6]);printf("\n");return 0;}
