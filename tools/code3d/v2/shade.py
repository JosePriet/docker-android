# Painted shader for the traced hulls: designed light, ink lines, worn edges, chipped paint, metal bands, glow. usage: shade.py tag out size
import sys,numpy as np,cv2
from PIL import Image
tag,out,size=sys.argv[1],sys.argv[2],int(sys.argv[3]);A=np.fromfile(tag+'0.f32',np.float32);S=int((A.size//4)**.5)
A=A.reshape(S,S,4)[::-1].copy();B=np.fromfile(tag+'1.f32',np.float32).reshape(S,S,4)[::-1].copy();k=S/1024
ID=np.rint(B[...,3]).astype(int);mat=ID%16;part=ID//16;on=ID>0;N=A[...,:3];Z=np.where(on,A[...,3],A[...,3][on].min()-15).astype(np.float32)
G=lambda a,s:cv2.GaussianBlur(a.astype(np.float32),(0,0),s*k)
sm=lambda a,b,x:(lambda t:t*t*(3-2*t))(np.clip((x-a)/(b-a),0,1))
def noise(sx,sy,seed):
    r=np.random.default_rng(seed);n=r.random((max(2,int(1024/sy)),max(2,int(1024/sx)))).astype(np.float32);return cv2.resize(n,(S,S),interpolation=cv2.INTER_CUBIC)
def fbm(s,seed):return sum(noise(s/2**i,s/2**i,seed+i)*.5**i for i in range(4))/1.875
rs=np.random.default_rng(5)
# hammered, dented surface
bump=fbm(9,1)*2.2+fbm(3,9)*.7;gy,gx=np.gradient(G(bump,.5)*k);hard=np.isin(mat,[1,2,3,6,11,5])[...,None]
n=N+np.dstack([-gx,gy,gx*0])*hard*np.where(mat==1,.34,.42)[...,None];n/=np.maximum(np.linalg.norm(n,axis=2,keepdims=True),1e-6)
L=np.array([-.52,.58,.63]);L/=np.linalg.norm(L);d=np.clip(n@L,0,1);H=L+[0,0,1];H/=np.linalg.norm(H);sp=np.clip(n@H,0,1)
# cast shadow (march towards the light) and layered occlusion
sh=np.zeros((S,S),np.float32)
for t in range(1,19):
    st=t*1.5;dx,dy=L[0]/L[2]*st*k*.75,-L[1]/L[2]*st*k*.75
    M=np.float32([[1,0,-dx],[0,1,-dy]]);q=cv2.warpAffine(Z,M,(S,S),borderMode=cv2.BORDER_REPLICATE);sh=np.maximum(sh,sm(.8,3.5,q-Z-st*.75))
sh=G(sh,.6);ao=np.ones((S,S),np.float32)
for s,w in((2,.09),(5,.065),(13,.035)):ao*=np.exp(-np.clip(G(Z,s)-Z,0,14)*w*1.5)
# part borders
hi=cv2.dilate(Z,np.ones((3,3)));K=lambda r:cv2.getStructuringElement(cv2.MORPH_ELLIPSE,(int(2*r*k)|1,)*2)
P=part.astype(np.float32);bd=(cv2.dilate(P,np.ones((3,3)))!=cv2.erode(P,np.ones((3,3))))
drop=cv2.dilate(Z,K(1.3))-Z;ink=G(sm(1.2,4,drop),.35);low=Z-cv2.erode(Z,K(1.5));rim=G(sm(1.2,4,low),.4)*(low>1)
C={0:(0,0,0),1:(170,64,49),2:(64,64,63),3:(54,51,49),4:(158,98,40),5:(40,41,41),6:(126,114,98),7:(255,120,20),8:(255,130,30),9:(255,40,50),10:(60,235,90),11:(35,33,32)}
col=np.array([C.get(i,(0,0,0)) for i in range(16)],np.float32)[mat]/255
r2=np.random.default_rng(3).random(part.max()+1).astype(np.float32)[part];col*=(.88+.24*r2)[...,None]
red=mat==1;f1=fbm(26,21);f2=fbm(7,31);col=np.where(red[...,None],col*(.8+.42*f1)[...,None]+np.dstack([f2*.05-.02,f2*0,f2*0]),col)
# chips down to bare metal, denser towards borders
near=G(bd,4);ch=fbm(5.5,41)*.6+noise(2.2,6,51)*.4+(fbm(40,45)-.5)*.25+near*.3;chip=sm(.675,.70,ch)*red;halo=sm(.62,.675,ch)*red-chip
col=col*(1-.38*halo[...,None]);col=col*(1-chip[...,None])+np.array([92,88,88])/255*(.75+.5*f2)[...,None]*chip[...,None]
seam=np.zeros((S,S),np.float32);r3=np.random.default_rng(8)
for _ in range(420):
    p=r3.random(2)*S;an=r3.choice([.6,2.5,1.57])+r3.normal()*.25;q=[p]
    for _ in range(4):an+=r3.normal()*.35;q.append(q[-1]+np.array([np.cos(an),np.sin(an)])*r3.uniform(3,11)*k)
    cv2.polylines(seam,[np.rint(q).astype(np.int32)],False,float(r3.uniform(.4,1)),2,cv2.LINE_AA)
hl=np.roll(seam,(2,2),(0,1));sf=np.isin(mat,[1,2])[...,None];col=col*(1-.55*seam[...,None]*sf)+.16*hl[...,None]*sf
col*=(.86+.28*noise(1.6,4,91))[...,None]
rust=sm(.6,.8,fbm(15,61))*np.isin(mat,[2,3,6,11]);col=col*(1-.45*rust[...,None])+np.array([104,56,30])/255*.45*rust[...,None]
metal=np.isin(mat,[2,3,4,6,11])|(chip>.5);band=.30+.75*sm(.15,.95,d)+.55*np.exp(-((n[...,0]+.38)/.16)**2)*(np.isin(mat,[3,4]))+.25*np.exp(-((n[...,0]-.62)/.12)**2)
lit=np.where(metal,band,.30+.98*d)*(1-.58*sh)*(.16+.84*ao);im=col*lit[...,None]*np.array([1.05,1,.95])*.98
shade=np.clip(1-lit,0,1)[...,None];im=im*(1-.12*shade)+im*np.array([.8,.85,1.25])*.12*shade
im+=(sp**np.where(mat==4,18,34)*np.select([mat==4,metal,red],[.7,.5,.26],0)*(1-.8*sh)*ao)[...,None]*np.array([1,.93,.82])
# drawn lines: ink under each plate, broken bright worn edge on top
edge=np.clip(rim*1.35,0,1)*np.clip(.05+1.5*noise(5,5,71),0,1)*(.45+.75*np.clip(d,0,1))*(1-.6*sh)
ec=np.where(red[...,None],np.array([1.,.68,.56]),np.array([.74,.67,.58]));ew=(edge*np.select([red,mat==4,metal],[.95,.6,.62],0))[...,None];im=im*(1-ew)+ec*ew
im*=(1-.86*ink)[...,None]
# lights
gl=mat==7;fi=mat==8;y=np.where(gl,1.,0);core=sm(.45,.95,G(gl,1.1))*gl
im=np.where(gl[...,None],np.array([1.,.30,.02])*(1-core)[...,None]+np.array([1.,.74,.20])*core[...,None],im)
fd=np.clip(1-n[...,2],0,1);ff=fbm(6,81)
if fi.any():
    e=np.clip(cv2.distanceTransform(fi.astype(np.uint8),cv2.DIST_L2,5)/(15*k),0,1);q=np.clip(e**1.3*.75+(ff-.5)*.7,0,1)[...,None];im=np.where(fi[...,None],np.array([.62,.13,.01])*(1-q)+np.array([1.,.72,.2])*q,im)
nav=(mat==9)|(mat==10);nc=np.where((mat==9)[...,None],[1.,.1,.12],[.15,1.,.3]);nw=G(nav,1)[...,None];im=np.where(nav[...,None],nc*(1-nw**3)+nw**3,im)
em=np.where((gl|fi)[...,None],np.array([1.,.36,.04]),0)+np.where(nav[...,None],nc*1.6,0)
bloom=sum(np.dstack([G(em[...,c],s) for c in range(3)])*w for s,w in((1.5,.45),(4,.4),(9,.16)));im=im+bloom*(.35+.65*on[...,None])*~(gl|fi|nav)[...,None]
im=np.clip(im,0,None);im=im**1.06;im=np.clip(im,0,1)
al=on.astype(np.float32);ol=np.clip(G(cv2.dilate(al,K(1.6)),.5),0,1);im=im*al[...,None]+np.array([.03,.02,.02])*(1-al[...,None])
pre=cv2.resize(np.dstack([im*ol[...,None],ol]).astype(np.float32),(size,size),interpolation=cv2.INTER_AREA);a=pre[...,3:]
Image.fromarray((np.dstack([np.clip(pre[...,:3]/np.maximum(a,1e-4),0,1),a])*255+.5).astype(np.uint8),'RGBA').save(out)
for nm,m in(('e',fi),('l',gl|nav)):Image.fromarray((cv2.resize((im*m[...,None]).astype(np.float32),(size,size),interpolation=cv2.INTER_AREA)*255).astype(np.uint8)).save(out.replace('.png','_glow_'+nm+'.png'))
