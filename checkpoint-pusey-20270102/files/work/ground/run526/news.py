import sys; sys.path.insert(0,sys.argv[1])
import math, numpy as np, numpy.fft as ft, matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
from matplotlib.colors import LinearSegmentedColormap
n=128; q=2*np.pi*ft.fftfreq(n); K=np.meshgrid(q,q,q,indexing='ij',sparse=True); x0,x1=np.arange(n)[:,None,None],np.arange(n)[None,:,None]; sgn=[1,(-1.)**x0,(-1.)**(x0+x1)]
act=lambda f: sum(s*(np.roll(f,-1,d)-np.roll(f,1,d)) for d,s in enumerate(sgn)); c=n//2; f=np.zeros((n,)*3); den=(1+4*sum(np.sin(k)**2 for k in K))[:,:,:c+1]; undo=lambda b: ft.irfftn(ft.rfftn(b)/den,s=b.shape,axes=(0,1,2))
film={}; old=f
for t in range(1,14):
    b=f+act(f); b[c,c,c]+=math.sin(math.pi/2*min(t/6,1))**2; old=f; f=undo(b+act(b))
    if t in (5,9,13):
        g=(f+old)**2; lay=g[:,:,c-1:c+2].sum(2); film[t]=np.sqrt(lay.reshape(c,2,c,2).sum((1,3))) # all that is on links, by blocks of two points
cm=LinearSegmentedColormap.from_list('b',['#fcfcfb','#b7d3f6','#3987e5','#0d366b']); fig,ax=plt.subplots(1,3,figsize=(12.5,5.2),facecolor='#fcfcfb'); y=np.arange(c)*2-c+.5; X,Y=np.meshgrid(y,y,indexing='ij'); R=np.hypot(X,Y)+1
m=(R>10)&(R<16); S=2.2*float((film[13]*R**2)[m].mean()); print('plateau spread',[round(float((film[13]*R**2)[(R>a)&(R<a+4)].mean()/S*2.2),2) for a in (6,10,14,18,22,30,40,48,52,56)])
for a,(t,im) in zip(ax,film.items()):
    a.imshow(np.minimum(im*R**2/S,1).T,origin='lower',extent=[-c,c,-c,c],cmap=cm,interpolation='bilinear'); a.add_patch(plt.Circle((0,0),4*t,fill=False,ec='#52514e',lw=1,ls=(0,(4,4)))); a.set_title('after %d rounds'%t,fontsize=13,color='#0b0b0b',pad=8); a.set_xlim(-60,60); a.set_ylim(-60,60); a.set_xticks([-50,0,50]); a.set_yticks([-50,0,50]); a.tick_params(colors='#52514e',length=0,labelsize=10); a.set_xlabel('points from the source',color='#52514e',fontsize=10.5)
    for s in a.spines.values(): s.set_color('#d9d8d4')
fig.text(.5,.035,'A source in the middle is switched on. Shade: strength of the pull times the distance squared, so one even shade means "falls with the distance squared".\nDashed: where the first news is at the speed of light. Computed, not drawn.',ha='center',color='#52514e',fontsize=10)
fig.subplots_adjust(left=.045,right=.99,top=.92,bottom=.2,wspace=.14); fig.savefig('news.png',dpi=150); print(float((film[13]*R**2/S).max()))
