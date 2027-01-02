import sys; lst=sys.argv[1]; sys.argv=['x']; from free import *; import real, itertools
T=np.load(lst); import free
D=pt(*[x for x in T.T]); lam=real.mats(D)
def vn(k):
    L=np.stack([lam[:,list(c)].prod(1) for c in itertools.combinations(range(4),k)],1); L=np.sort(L,1); return L@L.T,L[:,::-1]@L.T
lim={k:vn(k) for k in (1,2,3)}; A_=np.sort(np.abs(lam),1); Smax=A_@A_.T
src=open('free.py').read(); i=src.index("    return t,worst,inf['gap']"); src=src[:i]+"    globals()['OUT']=(AA,bb,qq,z,t,S,inf)\n"+src[i:]; src=src.replace("A.append(S.row(","META.append((i[ii],j[ii],{k:np.array(v) for k,v in cc.items()},cut[7,ii,mm],s[ii,mm],(0 if sg is None else sg)*np.ones(len(ii)))); A.append(S.row("); META=[]; g=dict(globals()); g['__name__']='y'; src=src.replace(">9000",">90000"); exec(compile(src,'f','exec'),g); g['META']=META
t,w,gp=g['run'](T,verbose=False); AA,bb,qq,z,t,S,inf=g['OUT']; print('kappa',KA,'margin',t); i=np.concatenate([m[0] for m in META]); j=np.concatenate([m[1] for m in META]); c={k:np.concatenate([m[2][k] for m in META]) for k in 'ABCDEF'}; s=np.concatenate([m[4] for m in META]); sl=bb-AA@z-t*qq; o=np.where(sl<2e-5)[0]; o=o[np.argsort(-qq[o])]
e1=c['F']+D['w'][i]*D['w'][j]; e2=c['E']; e3=c['C']; seen={}
for a in o:
    k=(i[a],j[a],round(s[a],2)); 
    if k in seen or i[a]==j[a]==0: continue
    seen[k]=1; x=lambda k,e:(lim[k][0][i[a],j[a]]-e, e-lim[k][1][i[a],j[a]])
    print('pair',T[i[a]].round(2),T[j[a]].round(2),'S %.3f'%s[a],'Smax %.3f (CS %.3f)'%(Smax[i[a],j[a]],((1+D['w'][i[a]]**2)*(1+D['w'][j[a]]**2))**.5),'t/S %.2f'%(e1[a]/s[a]),'room e1 %.4f %.4f  e2 %.4f %.4f  e3 %.5f %.5f'%(x(1,e1[a])+x(2,e2[a])+x(3,e3[a])),'<<<' if min(x(1,e1[a])+x(2,e2[a])+x(3,e3[a]))<-1e-6 or s[a]>Smax[i[a],j[a]]+1e-9 else '')
