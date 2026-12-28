# Path-traced hull. usage: scene.py ship out.png size samples pitch yaw [frames]   (pitch 0 = straight down)
import bpy,sys,json,math,numpy as np
from mathutils import Vector
from mathutils.geometry import delaunay_2d_cdt
import cv2
ship,out,size,spp=sys.argv[1],sys.argv[2],int(sys.argv[3]),int(sys.argv[4]);pitch,yaw=float(sys.argv[5]),float(sys.argv[6]);frames=int(sys.argv[7]) if len(sys.argv)>7 else 0;f0=int(sys.argv[8]) if len(sys.argv)>8 else 0;step=int(sys.argv[9]) if len(sys.argv)>9 else 1
V=np.fromfile(ship+'_v.f32',np.float32).reshape(-1,3).astype(np.float64);M=json.load(open(ship+'_m.f32'))
CF=json.load(open(ship+'.json'));SZ=1.5;SL=.5;W=CF.get('W',9.);YM=(CF['y0']+CF['y1'])/2;RELIEF=(1,2,20,23,24)
def edist(P,poly):
    d=np.full(len(P),1e9)
    for i in range(len(poly)):
        a=np.array(poly[i][:2]);b=np.array(poly[(i+1)%len(poly)][:2])
        if not poly[i][2]:continue
        ab=b-a;t=np.clip(((P-a)@ab)/max(ab@ab,1e-9),0,1);d=np.minimum(d,np.hypot(*(P-a-t[:,None]*ab).T))
    return d
relief=lambda P,pl:SL*np.clip(edist(P,pl['poly'])-pl['bev'],0,W)
def crown(P):
    x,y=P[:,0],-P[:,1];h=CF['y1']-CF['y0'];return CF.get('dome',52)*(1-(x/CF['hw'])**2)-22*(np.clip(CF['y0']+.23*h-y,0,None)/(.23*h))**2-10*(np.clip(y-CF['y1']+.17*h,0,None)/(.17*h))**2
bins={};plates=[]
def add(mat,tri,smooth,t=None):bins.setdefault((mat,smooth),[]).append((tri,t))
for mat,part,n,c,poly,box,noz,typ,top in M:
    P=V[n:n+c].copy()
    if mat==2 and box:mat=22
    if poly and not box and mat in RELIEF:
        q=np.array([p[:2] for p in poly]);area=abs(np.dot(q[:,0],np.roll(q[:,1],1))-np.dot(q[:,1],np.roll(q[:,0],1)))/2
        if area>CF.get('amin',350):
            ins,z0,tx,ty,bev,nt=top;pl=dict(poly=poly,z0=z0,tx=tx,ty=ty,bev=bev,cn=cv2.UMat(np.float32(q)).get());plates.append(pl)
            P=P[:len(P)-nt*3];P[:,2]*=SZ;add(mat,P,0)
            ins=np.array(ins);lo,hi=ins.min(0),ins.max(0);g=1.5;gx,gy=np.meshgrid(np.arange(lo[0],hi[0],g),np.arange(lo[1],hi[1],g));gy[:, ::2]+=g/2
            C=np.c_[gx.ravel(),gy.ravel()];cn=np.float32(ins);C=np.array([p for p in C if cv2.pointPolygonTest(cn,(float(p[0]),float(p[1])),True)>.5]).reshape(-1,2)
            # boundary points as dense as the grid
            B=[]
            for i in range(len(ins)):
                a,b=ins[i],ins[(i+1)%len(ins)];m=max(1,int(np.hypot(*(b-a))/g));B+= [a+(b-a)*j/m for j in range(m)]
            B=np.array(B);A=np.vstack([B,C]);vv,_,ff,*_r=delaunay_2d_cdt([Vector(p) for p in A],[(i,(i+1)%len(B)) for i in range(len(B))],[],1,1e-4)
            vv=np.array([v[:] for v in vv]);z=(z0+tx*vv[:,0]+ty*vv[:,1])*SZ+relief(vv,pl);T3=np.c_[vv[:,0],-vv[:,1],z];F=np.array([f for f in ff if len(f)==3]);T=T3[F]
            nz=np.cross(T[:,1]-T[:,0],T[:,2]-T[:,0])[:,2];T[nz<0]=T[nz<0][:,::-1];add(mat,T.reshape(-1,3),1);continue
    if poly:P[:,2]*=SZ
    elif not noz:
        zc=(P[:,2].min()+P[:,2].max())/2;d=zc*(SZ-1)
        if mat in(12,13,15):
            ctr=np.array([[P[:,0].mean(),-P[:,1].mean()]])
            for pl in plates:
                z=pl['z0']+pl['tx']*ctr[0,0]+pl['ty']*ctr[0,1]
                if abs(z-zc)<2.2 and cv2.pointPolygonTest(pl['cn'],tuple(map(float,ctr[0])),False)>0:d+=relief(ctr,pl)[0]+(.05 if mat==15 else 0);break
        P[:,2]+=d
    t=None
    if mat==8:
        c0=(P.min(0)+P.max(0))/2;r=np.linalg.norm(P-P[np.linalg.norm(P-c0,axis=1).argmin()],axis=1);t=1-np.clip(r/r.max(),0,1)
    add(mat,P,0 if poly or mat==5 else 1,t)
sc=bpy.context.scene
for o in list(bpy.data.objects):bpy.data.objects.remove(o)
# ---------------- materials
def nt(m):m.use_nodes=True;t=m.node_tree;t.nodes.clear();return t
class B:
    def __init__(s,t):s.t=t
    def n(s,typ,inp={},**a):
        x=s.t.nodes.new(typ)
        for k,v in a.items():setattr(x,k,v)
        for k,v in inp.items():
            i=x.inputs[k]
            if hasattr(v,'is_output') or isinstance(v,bpy.types.NodeSocket):s.t.links.new(v,i)
            else:i.default_value=v
        return x
    def m(s,op,a,b=0.,c=0.):return s.n('ShaderNodeMath',{0:a,1:b,2:c},operation=op).outputs[0]
    def rng(s,v,a,b,c=0.,d=1.):return s.n('ShaderNodeMapRange',{'Value':v,'From Min':a,'From Max':b,'To Min':c,'To Max':d},interpolation_type='SMOOTHSTEP').outputs[0]
    def noise(s,sc_,det=4.,rough=.55,dist=0.,co=None):return s.n('ShaderNodeTexNoise',{'Vector':co or s.co,'Scale':sc_,'Detail':det,'Roughness':rough,'Distortion':dist}).outputs[0]
    def mix(s,f,a,b):
        x=s.t.nodes.new('ShaderNodeMix');x.data_type='RGBA'
        for i,v in((0,f),(6,a),(7,b)):
            if isinstance(v,bpy.types.NodeSocket):s.t.links.new(v,x.inputs[i])
            else:x.inputs[i].default_value=v if i==0 else (*v,1)
        return x.outputs[2]
def metal(name,col,met,rough,chips=0,rust=0,wear=.8,bump=.25,edge=(.62,.55,.50),coat=0,grime=.75):
    m=bpy.data.materials.new(name);t=nt(m);b=B(t);b.co=b.n('ShaderNodeTexCoord').outputs['Object'];g=b.n('ShaderNodeNewGeometry')
    big,mid,fine=b.noise(.035,5),b.noise(.16,6,.6,.4),b.noise(.9,3)
    bev=b.n('ShaderNodeBevel',{'Radius':1.3},samples=6);dot=b.n('ShaderNodeVectorMath',{0:bev.outputs[0],1:g.outputs['Normal']},operation='DOT_PRODUCT').outputs['Value']
    ed=b.m('MULTIPLY',b.rng(dot,.995,.90),b.rng(b.m('ADD',b.m('MULTIPLY',mid,.6),b.m('MULTIPLY',fine,.4)),.42,.56));ed=b.m('MULTIPLY',ed,wear)
    base=b.mix(b.rng(big,.35,.68),tuple(c*.62 for c in col),tuple(min(1,c*1.25) for c in col));base=b.mix(b.rng(mid,.42,.72,0,.35),base,tuple(c*.45 for c in col))
    mask=ed
    if chips:
        cl=b.noise(.03,2);ch=b.m('ADD',b.noise(.21,7,.68,.8),b.m('MULTIPLY',cl,.35));mask=b.m('MAXIMUM',ed,b.rng(ch,.772+CF.get('clean',0),.787+CF.get('clean',0)));pit=b.rng(ch,.745+CF.get('clean',0),.78+CF.get('clean',0))
    ro=b.m('ADD',b.rng(mid,.3,.7,rough-.10,rough+.12),b.m('MULTIPLY',b.m('SUBTRACT',fine,.5),.18))
    c=b.mix(mask,base,(.20,.18,.175) if chips else edge);c=b.mix(ed,c,edge)
    if rust:
        ru=b.rng(b.noise(.13,8,.7,.5),.60,.72,0,rust);c=b.mix(ru,c,(.30,.085,.022));ro=b.m('ADD',ro,b.m('MULTIPLY',ru,.35))
    ao=b.n('ShaderNodeAmbientOcclusion',{'Distance':14.},samples=6).outputs['AO'];c=b.mix(b.m('MULTIPLY',b.rng(ao,.75,.25),grime),c,(.012,.009,.007));
    mt=b.m('MAXIMUM',mask,met)
    # hammered plate + scratches
    h=b.m('ADD',b.m('MULTIPLY',b.noise(.28,3,.5,.6),1.),b.m('MULTIPLY',fine,.25));mp=b.n('ShaderNodeMapping',{'Vector':b.co,'Rotation':(0,0,.6),'Scale':(1.6,.05,1)}).outputs[0]
    sc_=b.rng(b.noise(1.,3,.6,0.,mp),.62,.68);h=b.m('SUBTRACT',h,b.m('MULTIPLY',sc_,.12))
    if chips:h=b.m('SUBTRACT',h,b.m('MULTIPLY',pit,.45))
    bp=b.n('ShaderNodeBump',{'Strength':bump,'Distance':1.6,'Height':h,'Normal':bev.outputs[0]}).outputs[0]
    p=b.n('ShaderNodeBsdfPrincipled',{'Base Color':c,'Metallic':mt,'Roughness':ro,'Normal':bp,'Coat Weight':coat,'Coat Roughness':.18});o=b.n('ShaderNodeOutputMaterial',{'Surface':p.outputs[0]});return m
def emit(name,col,s,ramp=False):
    m=bpy.data.materials.new(name);t=nt(m);b=B(t)
    if ramp:
        v=b.n('ShaderNodeAttribute',attribute_name='t').outputs['Fac'];r=b.n('ShaderNodeValToRGB',{'Fac':v});e=r.color_ramp.elements;e[0].position=0;FR=CF.get('fire',[[.35,.02,0],[1,.13,.005],[1,.38,.04],[1,.75,.3]]);e[0].color=(*FR[0],1);e[1].position=1;e[1].color=(*FR[3],1)
        x=e.new(.35);x.color=(*FR[1],1);x=e.new(.7);x.color=(*FR[2],1);E=b.n('ShaderNodeEmission',{'Color':r.outputs[0],'Strength':b.rng(v,0,1,.7,s)})
    elif len(col)==2:
        f=b.rng(b.n('ShaderNodeLayerWeight',{'Blend':.5}).outputs['Facing'],.0,.32);E=b.n('ShaderNodeEmission',{'Color':b.mix(f,tuple(col[0]),tuple(col[1])),'Strength':b.rng(f,0,1,s,s*.35)})
    else:E=b.n('ShaderNodeEmission',{'Color':(*col,1),'Strength':s})
    b.n('ShaderNodeOutputMaterial',{'Surface':E.outputs[0]});return m
steel=(.62,.56,.50)
MT={1:metal('red',(.41,.043,.014),.78,.34,chips=1,wear=1.,bump=.42,edge=(.85,.62,.52),coat=.3),2:metal('iron',(.135,.135,.142),1,.38,rust=.7,edge=steel,bump=.32),
3:metal('gun',(.20,.19,.185),1,.30,rust=.45,edge=steel,bump=.12),4:metal('gold',(.80,.40,.10),1,.27,wear=.4,bump=.08,edge=(1,.75,.4)),5:metal('well',(.075,.076,.08),.8,.55,bump=.25,wear=0),
6:metal('silver',(.50,.44,.37),1,.30,rust=.35,bump=.12,edge=(.9,.82,.72)),7:emit('glow',(1.,.31,.02),6.5),8:emit('fire',0,5,True),9:emit('nr',(1,.02,.03),14),10:emit('ng',(.03,1,.12),14),
11:metal('dark',(.085,.08,.078),1,.42,rust=.3,edge=(.4,.36,.32),bump=.15),14:metal('rubber',(.02,.02,.021),.1,.45,wear=.25,bump=.05)}
MT[22]=MT[2];MT[2]=metal('plate',(.042,.042,.046),.75,.62,rust=.35,wear=.55,edge=(.26,.24,.22),bump=.32);MT[12]=MT[6];MT[13]=MT[4];MT[15]=metal('crack',(.012,.008,.007),0,.9,wear=0)
for i,v in CF['mats'].items():
    MT[int(i)]=emit('e'+i,v[1],v[2]) if v[0]=='emit' else emit('f'+i,v[1],v[2],True) if v[0]=='fire' else metal('m'+i,tuple(v[1]),v[2],v[3],**{k:tuple(x) if isinstance(x,list) else x for k,x in v[4].items()})
root=bpy.data.objects.new('ship',None);sc.collection.objects.link(root)
for (mat,smooth),L in bins.items():
    P=np.vstack([l[0] for l in L]);P[:,2]+=crown(P);co,inv=np.unique(np.round(P,3),axis=0,return_inverse=True);F=inv.reshape(-1,3);ok=(F[:,0]!=F[:,1])&(F[:,1]!=F[:,2])&(F[:,0]!=F[:,2]);F=F[ok]
    me=bpy.data.meshes.new(f'm{mat}_{smooth}');me.from_pydata((co+[0,CF.get('yc',512),0]).tolist(),[],F.tolist());me.materials.append(MT[mat])
    if L[0][1] is not None:
        t=np.concatenate([l[1] for l in L]);tv=np.zeros(len(co));tv[inv.ravel()]=t;me.attributes.new('t','FLOAT','POINT').data.foreach_set('value',tv)
    if smooth:me.polygons.foreach_set('use_smooth',[True]*len(me.polygons));me.set_sharp_from_angle(angle=math.radians(38)) if mat not in RELIEF else None
    ob=bpy.data.objects.new(me.name,me);sc.collection.objects.link(ob);ob.parent=root
# ---------------- light: warm key low from the upper left, long shadows; cool kicker opposite; softbox environment for reflections
def sun(rot_from,s,col,ang):
    l=bpy.data.lights.new('s','SUN');l.energy=s;l.color=col;l.angle=math.radians(ang);o=bpy.data.objects.new('s',l);sc.collection.objects.link(o);o.rotation_euler=Vector(rot_from).to_track_quat('Z','Y').to_euler()
sun((-.72,.62,.50),6.2,(1,.90,.78),2.5);sun((.8,-.45,.35),.8,(.45,.62,1),8)
h,w=512,1024;yy,xx=np.mgrid[:h,:w];el=np.pi/2-np.pi*(yy+.5)/h;az=2*np.pi*(xx+.5)/w-np.pi;D=np.dstack([np.cos(az)*np.cos(el),np.sin(az)*np.cos(el),np.sin(el)])
def lobe(d,p,c,s):d=np.array(d)/np.linalg.norm(d);return (np.exp((np.clip(D@d,-1,1)-1)*p)*s)[...,None]*np.array(c)
E=np.full((h,w,3),.03)*np.array([.8,.9,1.1])+lobe((-.7,.65,.55),9,(1,.9,.78),2.6)+lobe((-.2,.9,.5),30,(1,.95,.9),2.2)+lobe((.85,-.4,.4),14,(.4,.58,1),.9)+lobe((0,0,1),4,(.9,.95,1),.10)
im=bpy.data.images.new('env',w,h,float_buffer=True);im.pixels.foreach_set(np.dstack([E,np.ones((h,w))])[::-1].astype(np.float32).ravel())
wd=bpy.data.worlds.new('w');sc.world=wd;t=nt(wd);b=B(t);e=b.n('ShaderNodeTexEnvironment');e.image=im;bg=b.n('ShaderNodeBackground',{'Color':e.outputs[0],'Strength':.85});b.n('ShaderNodeOutputWorld',{'Surface':bg.outputs[0]})
# ---------------- camera
cam=bpy.data.cameras.new('c');co=bpy.data.objects.new('c',cam);sc.collection.objects.link(co);sc.camera=co;D0=1700;ZM=(1.0 if frames else 1.03) if pitch>.3 else 1;cam.sensor_width=36;cam.lens=36*D0/1024*ZM;cam.clip_end=9000;cam.clip_start=10
def look(p,yw):
    root.rotation_euler=(0,0,0);tgt=Vector((0,0,10));d=Vector((math.sin(yw)*math.sin(p),-math.cos(yw)*math.sin(p),math.cos(p)));co.location=tgt+d*D0;up=Vector((-math.sin(yw)*math.cos(p),math.cos(yw)*math.cos(p),math.sin(p)))
    z=d;x=up.cross(z).normalized();y=z.cross(x)
    from mathutils import Matrix
    co.matrix_world=Matrix.Translation(co.location)@Matrix((x,y,z)).transposed().to_4x4()
r=sc.render;r.engine='CYCLES';c=sc.cycles;c.device='CPU';c.samples=spp;c.use_denoising=True;c.denoiser='OPENIMAGEDENOISE';c.max_bounces=5;c.use_adaptive_sampling=True;c.adaptive_threshold=.03;c.sample_clamp_indirect=6
r.resolution_x=r.resolution_y=size;r.film_transparent=True;r.image_settings.file_format='OPEN_EXR';r.image_settings.color_mode='RGBA';r.use_persistent_data=True;sc.view_settings.view_transform='Raw'
from os.path import splitext
for _o in list(bpy.data.objects):
    if _o.type=='LIGHT':bpy.data.objects.remove(_o)
for _n in sc.world.node_tree.nodes:
    if _n.type=='BACKGROUND':
        for _l in list(_n.inputs['Strength'].links):sc.world.node_tree.links.remove(_l)
        _n.inputs['Strength'].default_value=0
sc.cycles.max_bounces=0
def go(o):r.filepath=o;bpy.ops.render.render(write_still=True)
if frames:
    for i in range(f0,frames,step):look(pitch,2*math.pi*i/frames+yaw);go(f'{splitext(out)[0]}{i:03d}.exr')
else:look(pitch,yaw);go(splitext(out)[0]+'.exr')
