# Painted shader for the traced hulls. usage: shade.py tag out size
import sys,numpy as np,cv2
from PIL import Image
tag,out,size=sys.argv[1],sys.argv[2],int(sys.argv[3]);A=np.fromfile(tag+'0.f32',np.float32);S=int((A.size//4)**.5)
A=A.reshape(S,S,4)[::-1].copy();B=np.fromfile(tag+'1.f32',np.float32).reshape(S,S,4)[::-1].copy();k=S/1024
ID=np.rint(B[...,3]).astype(int);mat=ID%16;part=ID//16;on=ID>0;N=A[...,:3];Z=np.where(on,A[...,3],A[...,3][on].min()-15).astype(np.float32)
# rivets are paint-level detail: lift them out of the part map so they get no outlines
stud=(mat==12)|(mat==13)|(mat==15);sg=mat==13;crk=mat==15
if stud.any():
    lb=cv2.distanceTransformWithLabels(stud.astype(np.uint8),cv2.DIST_L2,5,labelType=cv2.DIST_LABEL_PIXEL)[1];ys,xs=np.nonzero(~stud);iy=np.zeros(lb.max()+1,int);ix=iy.copy();iy[lb[ys,xs]]=ys;ix[lb[ys,xs]]=xs
    sy,sx=iy[lb[stud]],ix[lb[stud]]
    for v in(mat,part,Z,N):v[stud]=v[sy,sx]
G=lambda a,s:cv2.GaussianBlur(a.astype(np.float32),(0,0),s*k)
sm=lambda a,b,x:(lambda t:t*t*(3-2*t))(np.clip((x-a)/(b-a),0,1))
K=lambda r:cv2.getStructuringElement(cv2.MORPH_ELLIPSE,(int(2*r*k)|1,)*2)
# textures live in hull space (T px per hull unit), so they stick to the model from any angle
T=2;F=1024*T;mu=((B[...,0]+512)*T).astype(np.float32);mv=((-B[...,1]-B[...,2]*.8)*T+20).astype(np.float32)
lay=lambda t:cv2.remap(t.astype(np.float32),mu,mv,cv2.INTER_LINEAR,borderMode=cv2.BORDER_REFLECT)
def ns(sx,sy,seed):
    r=np.random.default_rng(seed);return cv2.resize(r.random((int(1024/sy)+2,int(1024/sx)+2)).astype(np.float32),(F,F),interpolation=cv2.INTER_CUBIC)
fb=lambda s,seed,o=4:sum(ns(max(s/2**i,.5),max(s/2**i,.5),seed+i)*.5**i for i in range(o))/(2-.5**(o-1))
red,iron,gun,gold,well,silver,dark=[(mat==i)|((i==11)&(mat==14)) for i in(1,2,3,4,5,6,11)];rub=mat==14;gl=mat==7;fi=mat==8;nav=(mat==9)|(mat==10);metal=iron|gun|gold|silver|dark|well
# ---- hammered skin: short curved dents plus fine grain
ridge=1-np.abs(2*fb(6,1,3)-1)*2.2;hm=ridge*.75+fb(2.2,9,2)*.55;hy,hx=np.gradient(hm*T);bx,by=lay(hx),lay(hy)
n=N+np.dstack([-bx,by,bx*0])*np.select([red,iron|dark,gun,well,silver],[.20,.22,.12,.13,.14],.05)[...,None];n/=np.maximum(np.linalg.norm(n,axis=2,keepdims=True),1e-6)
L=np.array([-.50,.60,.62]);L/=np.linalg.norm(L);d=np.clip(n@L,0,1);H=L+[0,0,1];H/=np.linalg.norm(H);sp=np.clip(n@H,0,1)
sh=np.zeros((S,S),np.float32)
for t in range(1,15):
    st=t*1.4;q=cv2.warpAffine(Z,np.float32([[1,0,-L[0]/L[2]*st*k*.6],[0,1,L[1]/L[2]*st*k*.6]]),(S,S),borderMode=cv2.BORDER_REPLICATE);sh=np.maximum(sh,sm(.8,3.5,q-Z-st*.8))
sh=G(sh,.6);ao=np.ones((S,S),np.float32)
for s,w in((1.6,.10),(4,.06),(11,.03)):ao*=np.exp(-np.clip(G(Z,s)-Z,0,12)*w*1.5)
# ---- borders
P=part.astype(np.float32);bd=cv2.dilate(P,np.ones((3,3)))!=cv2.erode(P,np.ones((3,3)));dt=cv2.distanceTransform((~bd).astype(np.uint8),cv2.DIST_L2,5)/k
top=Z>=cv2.dilate(Z,K(1.6))-3.2;big=np.bincount(part.ravel())[part]>260*k*k
ng=cv2.dilate(gl.astype(np.uint8),K(1.6))>0;frame=dark|gun|(iron&~big);line=sm(.15,.45,dt)*(1-sm(.9,1.4,dt))*top*~ng;ink=G(sm(1.2,4,cv2.dilate(Z,K(1.2))-Z)*np.where(frame,.62,1),.3)*~ng;seamd=(dt<.3)*np.where(frame,.4,1.)
# ---- colour
C={1:(176,73,55),2:(58,59,60),3:(56,54,53),4:(176,112,40),5:(47,48,49),6:(122,111,97),11:(41,39,38),14:(36,36,37)}
col=np.array([C.get(i,(0,0,0)) for i in range(16)],np.float32)[mat]/255;rp=np.random.default_rng(3).random(part.max()+1).astype(np.float32)[part];col=col*(.9+.2*rp)[...,None]
f1,f2,f3=lay(fb(30,21)),lay(fb(8,31)),lay(ns(1.1,1.1,33))
col=np.where(red[...,None],col*((.58+.52*f1+.40*f2)[...,None])*np.array([1,1,1])+(f2-.5)[...,None]*np.array([.05,.045,.03]),col*(.72+.5*f2)[...,None]);br_=sm(.52,.7,lay(cv2.warpAffine(fb(5,81,4),np.float32([[.8,.6,-600],[-.6,.8,800]]),(F,F),borderMode=cv2.BORDER_REFLECT)))*red
col=col*(1-.2*br_)[...,None]+np.array([.05,.055,.06])*(.2*br_)[...,None]
col*=np.where(red|iron|silver|gold|well|rub|(part>=part[mat==8].min()-60)&big&gun,1,.45+.95*sm(.3,.7,lay(fb(40,85,3))))[...,None];col*=(.88+.24*f3)[...,None]
# paint chips: small torn flecks in loose clusters, a few big scabs, denser on edges; slate metal with a dark lip and a lit lower lip
an=fb(4.2,41,4)*.72+ns(1.5,3.6,51)*.28;cl=fb(34,45,2);ct=an+(cl-.5)*.42;c1=lay(ct)+.10*np.exp(-dt/1.6);big2=lay(fb(13,47,4))
chip=.82*np.maximum(sm(.725,.745,c1),sm(.775,.79,big2+.12*(lay(an)-.5)))*red;lip=np.clip(np.maximum(sm(.69,.73,c1),sm(.755,.78,big2+.12*(lay(an)-.5)))*red-chip,0,1)
col*=(1-.32*lip)[...,None];col=col*(1-chip[...,None])+np.array([84,78,77])/255*(.6+.8*f2)[...,None]*chip[...,None]
ch_e=np.clip(chip-np.roll(chip,int(k),0),0,1);col+=ch_e[...,None]*np.array([.16,.14,.13])
# scratches and crazing: thin dark cut with a pale lower edge
cut=np.zeros((F,F),np.float32);r=np.random.default_rng(8)
for i in range(1500):
    p=r.random(2)*F;a=r.choice([.75,2.4,1.5,.2])+r.normal()*.3;q=[p];m=r.uniform(1.5,5) if i%6 else r.uniform(5,12)
    for _ in range(r.integers(2,6)):a+=r.normal()*.55;q.append(q[-1]+np.array([np.cos(a),np.sin(a)])*m*T)
    cv2.polylines(cut,[np.rint(np.array(q)*8).astype(np.int32)],False,float(r.uniform(.35,1)),1,cv2.LINE_AA,3)
cu,cv_=lay(cut),lay(np.roll(cut,(2,1),(0,1)));sf=(red*1.+iron*.9+gun*.5)*big;col=col*(1-.6*(cu*sf))[...,None]+(cv_*sf)[...,None]*np.array([.24,.20,.19])
# rust: brown wash and orange flecks, along edges first
ru=lay(fb(12,61))+.16*np.exp(-dt/1.5);rm=(iron*1+gun*.45+dark*.6+silver*.7)*(1-.5*(~big))*~rub;rw=sm(.58,.8,ru)*rm;fl=sm(.76,.82,lay(fb(3,65,3))+.12*np.exp(-dt/2))*rm
col=col*(1-.55*rw)[...,None]+np.array([92,48,26])/255*(.55*rw)[...,None];col=col*(1-.5*fl)[...,None]+np.array([176,82,30])/255*(.5*fl)[...,None]
# ---- light
nx=n[...,0];band=.34+.72*sm(.2,.95,d)+(gun|gold)*(1.35*np.exp(-((nx+.30)/.10)**2)+.5*np.exp(-((nx-.55)/.09)**2)-.35*np.exp(-((nx-.1)/.2)**2))*(np.abs(N[...,0])+np.abs(N[...,1])>.05)
lit=np.where(metal|(chip>.5),band,.40+.70*d)*(1-.55*sh)*(np.where(dark|gun,.34,.2)+np.where(dark|gun,.66,.8)*ao);deep=np.where(red|silver|gold,1,.42+.58*sm(3,17,B[...,2]));lit=lit*deep;lit=np.where(gold&(N[...,2]>.9),np.maximum(lit,1.0),lit);im=col*np.clip(lit,.03,None)[...,None]*np.array([1.05,1,.96])*1.1
im+=(sp**np.where(gold|silver,16,40)*np.select([gold,silver,gun,iron|dark|well,red],[.42,.55,.35,.26,.30],0)*(1-.8*sh)*ao)[...,None]*np.array([1,.94,.86])
# ---- drawn edges: crisp pale line broken by nicks, warm rust line on the frame, ink below
nk=lay(ns(2.2,2.2,71))*.6+lay(ns(9,9,72))*.6;br=np.clip(-.12+1.5*nk,0,1)*(.5+.7*d)*(1-.55*sh)
hot=sm(.55,.75,lay(fb(20,75)))[...,None];ec=np.where(red[...,None],(np.array([.93,.42,.31])*(1-sm(.5,.72,nk))[...,None]+np.array([1.,.86,.78])*sm(.5,.72,nk)[...,None]),np.array([.80,.74,.66])*(1-hot)+np.array([.86,.48,.2])*hot)
ew=(line*br*np.where(big,.9,.3)*np.select([red,iron,silver,gold,gun|dark],[.74,.8,.7,.5,.4],0))[...,None];im=im*(1-ew)+ec*ew
im*=(1-.88*ink)[...,None];im*=(1-.75*seamd*(~gl)*(~fi))[...,None]
# ---- cracks and rivets
ck=G(crk,.4);cl_=np.clip(np.roll(ck,(int(1.1*k),int(.9*k)),(0,1))-ck,0,1);im=im*(1-.72*np.clip(ck*1.2,0,1))[...,None]+(cl_*.38*(.3+nk))[...,None]*np.array([1,.86,.80])
stud=stud&~crk;sd=G(stud,.35)*np.clip(1.15-.6*sh,0,1)*(.45+.75*lay(ns(5,5,77)));sc=np.where(sg[...,None],[.86,.56,.24],np.where(red[...,None],[.80,.72,.70],[.62,.58,.54]));im=im*(1-.75*np.clip(sd,0,1))[...,None]+sc*(.75*np.clip(sd,0,1))[...,None]
# ---- lamps: yellow-white heart, orange body, red spill
di=cv2.distanceTransform(gl.astype(np.uint8),cv2.DIST_L2,5)/k;c=sm(.2,1.5,di)[...,None];im=np.where(gl[...,None],np.array([1.,.42,.03])*(1-c)+np.array([1.,.86,.34])*c,im)
if fi.any():
    m=cv2.dilate(fi.astype(np.uint8),K(1));cnt,lb,st,ce=cv2.connectedComponentsWithStats(m);yy,xx=np.mgrid[:S,:S].astype(np.float32);q=np.zeros((S,S),np.float32)
    for i in range(1,cnt):
        w=lb==i;u=(xx-ce[i][0])/(st[i][2]/2);v=(yy-ce[i][1]-st[i][3]*.12)/(st[i][3]/2);an_=np.arctan2(v,u);rr=np.hypot(u,v);sk=np.interp(an_,np.linspace(-np.pi,np.pi,90),np.random.default_rng(i).random(90));q=np.where(w,1-rr*(.8+.35*sk),q)
    q=q[...,None];f=np.array([.42,.07,.01])+np.array([.62,.30,.02])*sm(.0,.4,q)+np.array([.0,.52,.12])*sm(.35,.75,q)+np.array([0,.1,.5])*sm(.7,1,q);im=np.where(fi[...,None],f,im)
nc=np.where((mat==9)[...,None],[1.,.08,.12],[.1,.95,.25]);nd=cv2.distanceTransform(nav.astype(np.uint8),cv2.DIST_L2,5)[...,None]/k;im=np.where(nav[...,None],nc*(1-sm(.8,2.6,nd))+sm(.8,2.6,nd),im)
em=np.where((gl|fi)[...,None],np.array([1.,.30,.03]),0)+np.where(nav[...,None],nc*2.2,0)
bl=sum(np.dstack([G(em[...,i],s) for i in range(3)])*w for s,w in((1.3,.8),(3.4,1.1),(9,.8)));im=im+bl*(.55+2.2*np.clip(im,0,.4))*~(gl|fi|nav)[...,None]
# ---- grade: deeper blacks, small sharpen on the way down
im=np.clip(im,0,1);im=im**1.08
al=on.astype(np.float32);ol=np.clip(G(cv2.dilate(al,K(1.4)),.4),0,1);im=im*al[...,None]+np.array([.05,.025,.02])*(1-al[...,None])
pre=cv2.resize(np.dstack([im*ol[...,None],ol]).astype(np.float32),(size,size),interpolation=cv2.INTER_AREA);a=pre[...,3:];rgb=np.where(a>1e-3,pre[...,:3]/np.maximum(a,1e-3),0)
rgb=np.clip(rgb+.55*(rgb-cv2.GaussianBlur(rgb,(0,0),.9)),0,1);Image.fromarray((np.dstack([rgb,np.clip(a,0,1)])*255+.5).astype(np.uint8),'RGBA').save(out)
for nm,m in(('e',fi),('l',gl|nav)):Image.fromarray((np.clip(cv2.resize((im*m[...,None]).astype(np.float32),(size,size),interpolation=cv2.INTER_AREA),0,1)*255).astype(np.uint8)).save(out.replace('.png','_glow_'+nm+'.png'))
