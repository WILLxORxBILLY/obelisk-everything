import numpy as np, matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
from matplotlib.colors import LinearSegmentedColormap
N=160; t=12; x=np.arange(N)-N//2; X,Y=np.meshgrid(x,x,indexing='ij'); b=np.exp(-(X**2+Y**2)/(2*4.5**2))*((X%2==0)&(Y%2==0)); k=2*np.pi*np.fft.fftfreq(N); K1,K2=np.meshgrid(k,k,indexing='ij'); F=np.fft.fft2(b)
def A(F,win):
    a=2j*np.sin(K1)*F; c=2j*np.sin(K2)*F
    return a+(np.roll(c,N//2,axis=0) if win else c)
out=[]
for win in (True,False):
    E=2*np.sqrt(np.sin(K1)**2+np.sin(K2)**2) if win else 2*np.abs(np.sin(K1)+np.sin(K2)); ph=2*np.arctan(E)*t; sn=np.where(E>1e-12,np.sin(ph)/np.where(E>1e-12,E,1),2*t)
    f=np.fft.ifft2(np.cos(ph)*F+A(sn*F,win)); assert abs((abs(f)**2).sum()-(b**2).sum())<1e-8; p=abs(f)**2; p=p.reshape(N//2,2,N//2,2).mean((1,3)); out.append(p)
cm=LinearSegmentedColormap.from_list('b',['#fcfcfb','#b7d3f6','#3987e5','#0d366b'])
fig,ax=plt.subplots(1,2,figsize=(10,6.1),facecolor='#fcfcfb')
for a,p,tt in zip(ax,out,('The ring sign that wins by itself:\nthe splash spreads as a circle','All links alike:\nit breaks into lumps along the slants')):
    a.imshow((p/p.max()).T**.6,origin='lower',extent=[-N/2,N/2,-N/2,N/2],cmap=cm,interpolation='bilinear'); a.set_title(tt,fontsize=13,color='#0b0b0b',pad=10); a.plot(0,0,'+',color='#52514e',ms=9); a.set_xlim(-72,72); a.set_ylim(-72,72); a.set_xticks([-48,0,48]); a.set_yticks([-48,0,48]); a.tick_params(colors='#52514e',length=0,labelsize=10)
    for s in a.spines.values(): s.set_color('#d9d8d4')
ax[0].set_xlabel('links from the start',color='#52514e',fontsize=11); ax[1].set_xlabel('links from the start',color='#52514e',fontsize=11)
fig.text(.5,.02,'One splash at the + on a flat net of squares, 12 rounds later. Darker means more of it is there. Computed, not drawn.',ha='center',color='#52514e',fontsize=10)
fig.subplots_adjust(left=.05,right=.985,top=.87,bottom=.16,wspace=.1); fig.savefig('splash2.png',dpi=170)
