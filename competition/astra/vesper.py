"""Vesper | Astra • run with python3 vesper.py in the entry directory, bpy 5.3.1"""
import os, math, bpy
from math import sin,cos,pi,sqrt,radians,exp
from mathutils import Vector as V, Matrix, Euler
bpy.ops.wm.read_factory_settings(use_empty=True)
S=bpy.context.scene
S.render.engine="CYCLES"
S.render.compositor_device="CPU"
S.cycles.device='CPU'
S.cycles.max_bounces=1
S.cycles.use_adaptive_sampling=False
S.cycles.use_denoising=True
S.render.image_settings.file_format='PNG'
S.render.image_settings.color_mode='RGB'
S.render.resolution_percentage=100
S.view_settings.view_transform='Standard'
S.render.use_persistent_data=True
S.render.film_transparent=False
S.render.use_file_extension=True
S.render.fps=24
S.world=bpy.data.worlds.new('Paper')
S.world.use_nodes=True
root=None
def group(name):
    global C
    C=bpy.data.collections.new(name)
    S.collection.children.link(C)
def obj(n,d):
    o=bpy.data.objects.new(n,d)
    C.objects.link(o)
    if root:o.parent=root
    return o
def rgb(h):
    return tuple(((int(h[i:i+2],16)/255+.055)/1.055)**2.4 for i in (0,2,4))+(1,)
def mat(n,swatches,kind='',power=1.0):
    m=bpy.data.materials.new(n)
    sw=swatches.split()
    m.diffuse_color=rgb(sw[len(sw)//2])
    m.use_nodes=True
    t=m.node_tree
    t.nodes.clear()
    def new(ty,x,y):
        a=t.nodes.new('ShaderNode'+ty);a.location=(x,y);return a
    def link(s,a,k):t.links.new(s,a.inputs[k])
    def mix(a,b,mode,f,x,y=0):
        q=new('MixRGB',x,y);q.blend_type=mode;q.inputs[0].default_value=f;link(a,q,1);link(b,q,2);return q.outputs[0]
    def ramp(s,knots,x,y):
        r=new('ValToRGB',x,y);link(s,r,0);cr=r.color_ramp;cr.elements.remove(cr.elements[1])
        for i,(k,v) in enumerate(knots):
            e=cr.elements.new(k) if i else cr.elements[0];e.position=k;e.color=rgb(v)
        return r.outputs[0]
    out=new('OutputMaterial',950,0)
    emit=new('Emission',740,0);emit.inputs[1].default_value=power;link(emit.outputs[0],out,'Surface')
    if len(sw)==1:emit.inputs[0].default_value=rgb(sw[0]);return m
    geo=new('NewGeometry',-1120,0)
    dot=new('VectorMath',-910,0);dot.operation='DOT_PRODUCT';link(geo.outputs['Normal'],dot,0)
    dot.inputs[1].default_value=V((-.48,-.56,.74)).normalized()
    a=new('Math',-730,0);a.operation='MULTIPLY_ADD';link(dot.outputs['Value'],a,0);a.inputs[1].default_value=.5;a.inputs[2].default_value=.5
    ks=[0,.39,.435,.72,1] if len(sw)==5 else [0,.27,.33,.53,.61,.83,.88,1]
    color=ramp(a.outputs[0],zip(ks,sw),-525,0)
    f=new('LayerWeight',-580,330)
    if kind=='metal':
        h=ramp(f.outputs[1],[(0,'121025'),(.30,'252335'),(.36,'fff0ce'),(.47,'8d7976'),(.5,'2e2833'),(1,'fffbe8')],-300,360)
        color=mix(color,h,'ADD',.32,0)
    else:
        h=ramp(f.outputs[1],[(0,'080616'),(.56,'171128'),(.82,'745886'),(1,'b7c2ff')],-295,355)
        color=mix(color,h,'ADD',.085 if kind!='hair' else .22,0)
    ao=new('AmbientOcclusion',-300,-255);ao.inputs['Distance'].default_value=.24;ao.samples=2
    occ=ramp(ao.outputs['AO'],[(0,'76567a'),(.62,'d4c5da'),(1,'ffffff')],-70,-270)
    color=mix(color,occ,'MULTIPLY',.88,310)
    if kind=='skin':
        at=new('Attribute',-240,-540);at.attribute_name='Rouge'
        blush=new('MixRGB',510,0);link(at.outputs['Fac'],blush,0);link(color,blush,1);blush.inputs[2].default_value=rgb('ff8291');color=blush.outputs[0]
    link(color,emit,0)
    return m
ink=mat('01 | carbon','080820 10102a 181933 232342 32324d')
blue=mat('02 | indigo twill','101028 191b39 292948 373d67 505781')
black=mat('03 | midnight enamel','060717 0d0c24 111633 232445 2b3056 343860 687091 393e5d')
lining=mat('04 | cinnabar','611331 9e213b d5363e f65a39 ff8847')
red=mat('05 | lacquer','8a1a38 ca2e42 ef4937 ff7537 ffad56')
white=mat('06 | dawn porcelain','64638b 9e9bbf d4d8ef f3f5ff fffdfa')
snow=mat('07 | feather','8179a1 b5afcc e5e6f6 fafaff ffffff')
grey=mat('08 | moonstone','454266 65678c 939cc2 bdc8e6 dfe7ff')
hair=mat('09 | spun frost','746d9a a7a4cb d9def6 f7f8ff fffefe','hair')
hair2=mat('10 | periwinkle','554f80 8887b9 b9c5ed e1e6fd f9fbff','hair')
skin=mat('11 | pearl','be7381 e8a7a4 f9d3c8 ffe9df fff5e9','skin')
gold=mat('12 | old sun','57233a 9a4431 e6873e ffd263 a25029 ffc55e fff6bb fff9df','metal')
brass=mat('13 | smoked brass','351831 713238 b36229 ecaa43 8a4534 f1a246 ffe189 ffdf9a','metal')
glass=mat('14 | horizon glass','150a22 2f1434 211331 100d26 17142f 27254b 454877 797ca3')
lip=mat('15 | vermilion','832333 b74151 dc6167 f67776 ffa298')
mouth=mat('16 | smile','551930')
shine=mat('17 | sunshine','ffdc74','',1.85)
flame=mat('18 | hearth','ff692e','',1.35)
ice=mat('19 | opal','94faff','',1.3)
pure=mat('20 | white ink','fffdfa')
twilight=mat('21 | petrol','0c1835 113857 147788 51dad1 ccfff5','metal')
def mesh(n,vs,fs,m,smooth=True,bev=0,th=0,sub=0):
    d=bpy.data.meshes.new(n);d.from_pydata(vs,[],fs);d.update()
    o=obj(n,d);d.materials.append(m)
    if smooth:d.polygons.foreach_set('use_smooth',[True]*len(fs))
    if sub:
        q=o.modifiers.new('Silk','SUBSURF');q.levels=q.render_levels=sub
    if th:
        q=o.modifiers.new('Turned edges','SOLIDIFY');q.thickness=th;q.offset=0
    if bev:
        q=o.modifiers.new('Micro bevel','BEVEL');q.width=bev;q.segments=3
        q=o.modifiers.new('Face normals','WEIGHTED_NORMAL')
    return o
def grid(n,rows,m,loop=False,caps=False,rev=False,**kw):
    w=len(rows[0]);l=len(rows);fs=[]
    for j in range(l-1):
        for i in range(w if loop else w-1):
            a=j*w+i;b=j*w+(i+1)%w;fs.append((a,b,b+w,a+w))
    if caps:fs.extend([tuple(reversed(range(w))),tuple(range((l-1)*w,l*w))])
    return mesh(n,[p for row in rows for p in row],[f[::-1] if rev else f for f in fs],m,**kw)
def seq(k):return [i/k for i in range(k+1)]
def ang(k):return [2*pi*i/k for i in range(k)]
def spline(P,t):
    u=max(0,min(1,t))*(len(P)-1);i=min(int(u),len(P)-2);f=u-i
    A,B,D,E=[P[max(0,min(len(P)-1,i+j))] for j in (-1,0,1,2)]
    return tuple(b+.5*f*(d-a+f*(2*a-5*b+4*d-e+f*(3*(b-d)+e-a))) for a,b,d,e in zip(A,B,D,E))
def smooth(P,k=4):return [spline(P,t) for t in seq(k*(len(P)-1))]
def loft(n,P,m,k=48,steps=3,fn=None,**kw):
    rows=[]
    for z,x,y,w,d in (smooth(P,steps) if steps else P):
        rows.append([fn(z,x,y,w,d,a) if fn else (x+w*sin(a),y-d*cos(a),z) for a in ang(k)])
    return grid(n,rows,m,True,True,**kw)
def ball(n,p,r,m,rot=(0,0,0),k=28):
    if isinstance(r,(float,int)):r=(r,r,r)
    R=Euler(rot).to_matrix()
    return grid(n,[[V(p)+R@V((r[0]*cos(b)*sin(a),-r[1]*cos(b)*cos(a),r[2]*sin(b))) for a in ang(k)] for b in [(u-.5)*(pi-.0001) for u in seq(k//2)]],m,True,True)
def line(n,P,r,m,cy=False,res=2):
    d=bpy.data.curves.new(n,'CURVE');d.dimensions='3D';d.bevel_depth=r;d.bevel_resolution=res;d.use_fill_caps=True
    h=d.splines.new('POLY');h.points.add(len(P)-1)
    for a,p in zip(h.points,P):
        a.co=(*p[:3],1);a.radius=p[3] if len(p)>3 else 1
    h.use_cyclic_u=cy;d.materials.append(m);return obj(n,d)
def stroke(n,P,r,m,**kw):return line(n,smooth(P,6),r,m,**kw)
def tube(n,P,m,ref=(0,-1,0),k=24,steps=4,flute=0,**kw):
    # xyz and two radii in transported cross section
    Q=smooth(P,steps) if steps else P;rows=[]
    for i,p in enumerate(Q):
        T=(V(Q[min(i+1,len(Q)-1)][:3])-V(Q[max(i-1,0)][:3])).normalized()
        A=V(ref).cross(T).normalized();B=T.cross(A).normalized()
        rows.append([V(p[:3])+(A*(cos(a)*p[3])+B*(sin(a)*p[4]))*(1+flute*cos(7*a+i*.08)) for a in ang(k)])
    return grid(n,rows,m,True,True,**kw)
def disk(n,p,axis,r,length,m,bev=.006,k=48):
    D=V(axis).normalized()
    return tube(n,[(*V(V(p)+D*(a*length)),r,r) for a in [-.5,.5]],m,(0,0,1) if abs(D.z)<.9 else (0,-1,0),k,0,bev=bev,smooth=False)
def ring(n,p,r,th,m,X=(1,0,0),Z=(0,0,1),a=0,b=360):
    full=b-a==360
    return line(n,[V(p)+r*(V(X)*cos(t)+V(Z)*sin(t)) for t in [radians(a+(b-a)*f) for f in seq(max(12,int((b-a)*.36)))[:(-1 if full else None)]]],th,m,full)
def plate(n,P,m,th=.02,be=.008):
    return mesh(n,P,[list(range(len(P)))],m,False,be,th)
def star(n,p,w,h,m,X=(1,0,0),Z=(0,0,1),notch=.265,th=.016):
    return plate(n,[V(p)+V(X)*(w*x)+V(Z)*(h*z) for x,z in [(0,1),(notch,notch),(1,0),(notch,-notch),(0,-1),(-notch,-notch),(-1,0),(-notch,notch)]],m,th,min(w*.07,th*.35))
def gem(p,w,h,X=(1,0,0),Z=(0,0,1),color=twilight):
    N=V(X).cross(V(Z))
    star('Gnomon • frame',p,w,h,gold,X,Z,.47,.035)
    q=V(p)+N*.021
    mesh('Gnomon • jewel',[q+V(X)*(.7*w*x)+V(Z)*(.78*h*z) for x,z in [(0,1),(1,0),(0,-1),(-1,0)]]+[q+N*w*.47],[(i,4,(i+1)%4) for i in range(4)],color,False)
def sym(P,s):return [(s*x,*r) for x,*r in P]
group('01   /   The keeper')
pivot=obj('Vesper   •   head tilt',None)
pivot.location=(0,-.035,6.39);pivot.rotation_euler=(.01,.08,.11)
root=obj('Head • origin',None);root.parent=pivot;root.location=(0,0,-6.39)
head=[(5.973,0,-.253,.023,.035),(5.995,0,-.22,.117,.127),(6.076,0,-.107,.262,.30),(6.19,0,-.038,.399,.411),(6.31,0,-.012,.471,.466),(6.44,0,.005,.492,.486),(6.64,0,.016,.509,.49),(6.83,0,.046,.498,.474),(7.01,0,.066,.392,.381),(7.12,0,.061,.218,.22),(7.16,0,.052,.02,.02)]
def facept(z,x,y,w,d,a):
    x=w*sin(a);c=cos(a)
    if c>0:
        y-=d*c**.79
        y-=(.046*exp(-((z-6.302)/.052)**2)+.024*exp(-((z-6.374)/.118)**2))*exp(-(x/.054)**2)
        y-=.014*exp(-((z-6.16)/.069)**2-(x/.118)**2)
    else:y-=d*c
    return x,y,z
face=loft('Porcelain • sculpt',head,skin,128,10,facept)
a=face.data.attributes.new('Rouge','FLOAT','POINT')
for j,v in enumerate(face.data.vertices):
    x,y,z=v.co;a.data[j].value=(.49*exp(-((abs(x)-.272)/.143)**2-((z-6.28)/.071)**2)+.095*exp(-(x/.071)**2-((z-6.30)/.048)**2)+.26*exp(-(x/.132)**2-((z-6.15)/.062)**2))*max(0,min(1,-y*4))
def fy(x,z):
    ps=smooth(head,18);b=next(i for i in range(1,len(ps)) if ps[i][0]>=z)
    p,q=ps[b-1:b+1];f=(z-p[0])/(q[0]-p[0]);r=[u*(1-f)+v*f for u,v in zip(p,q)]
    return facept(*r,math.asin(x/r[3]))[1]
def smile(x):
    return 6.178+.022*(x/.116)**2+.0015*sin(x*32)
grid('A small laugh',[[(x,fy(x,z)-.004,z) for x in [(f-.5)*.221 for f in seq(40)] for z in [smile(x)-h*.034*(1-(x/.111)**2)]] for h in seq(5)],mouth,rev=True)
for dz,rad,ma,wid in [(0,.008,mouth,.126),(-.044,.007,lip,.077),(-.048,.003,pure,.039)]:
    line('Cupid bow',[(x,fy(x,z)-.007,z,sin(pi*f)**.65) for f in seq(30) for x in [wid*(2*f-1)] for z in [smile(x)+dz]],rad,ma)
line('Teeth',[(x,fy(x,z)-.008,z,sin(pi*f)**.4) for f in seq(24) for x in [.077*(2*f-1)] for z in [smile(x)-.009]],.006,pure)
for s in [-1,1]:
    ball('Ear',(s*.487,.016,6.354),(.079,.068,.151),skin)
    for j in range(3):
        x=s*(.241+j*.037);z=6.274+.008*j
        line('Warmth',[(x+s*f*.016,fy(x+s*f*.016,z+f*.03)-.004,z+f*.03) for f in seq(4)],.0038,lip)
group('02   /   Dayglass')
def visor(a,u,add=0):
    t=a*1.51;c=cos(t)
    w=.129+.025*c-.032*exp(-(a/.156)**2)
    return ((.561+add)*sin(t),-.014-(.557+add)*c,6.485+.048*a*a+u*w+.019*(1-u*u)*a*a)
def shield(n,lo,hi,d,ma):
    return grid(n,[[visor(2*a-1,lo+(hi-lo)*u,d) for a in seq(92)] for u in seq(10)],ma,th=.012,bev=.004)
shield('Cast bezel',-1.09,1.09,0,ink)
shield('Top rail',.935,1.045,.012,gold)
shield('Lower rail',-1.05,-.924,.012,gold)
shield('Horizon • midnight violet',-.934,.94,.017,glass)
for s in (-1,1):
    for j in range(3):
        line('Battery',[visor(s*(.647+.046*j+.021*f),-.40+.83*f,.03) for f in seq(5)],.008,flame if j==0 else brass)
    line('Glass glint',[(*visor(s*(.39+.234*f),.626+.086*f,.026),sin(pi*f)**.55) for f in seq(21)],.0075,grey)
    line('Glass glint',[visor(s*(.56+.032*f),.513,.026) for f in seq(5)],.004,snow)
    for j in range(3):
        line('Pink pixels',[visor(s*(.283+.047*j+.019*f),-.527+.221*f,.029) for f in seq(4)],.009,flame)
    side=(s,0,0)
    for x,r,d,m in [(.559,.191,.157,ink),(.635,.179,.035,gold),(.66,.154,.045,black),(.687,.117,.013,brass),(.697,.104,.017,ink)]:
        disk('Receiver',(s*x,.003,6.493),side,r,d,m)
    star('Ear • sun',(s*.712,.003,6.493),.078,.096,shine,(0,1,0))
    line('Piercing',[(s*.595,-.037,6.34),(s*.619,-.077,6.232),(s*.619,-.086,6.12)],.009,gold)
    ring('Piercing',(s*.62,-.086,6.228),.043,.01,gold)
    gem((s*.619,-.09,6.081),.051,.119)
    ball('Droplet',(s*.619,-.095,5.926),.023,gold)
for k,mood in enumerate(['Happy','Curious','Surprised','Thrilled','Sleepy']):
    group('03.%d   /   %s'%(k+1,mood))
    S.timeline_markers.new(mood,frame=k+1)
    for s in (-1,1):
        def pixel(x,z):return visor(s*(.233+x),z,.036)
        def glyph(P,w=.016):
            line(mood,[pixel(*p) for p in P],w,shine)
            for p in [P[0],P[-1]]:ball(mood,pixel(*p),w,shine,k=12)
        if k==0 or k==1 and s<0:
            glyph([(.096*(2*t-1),.311-.428*(2*t-1)**2) for t in seq(20)],.018)
        elif k in (1,2):
            glyph([(.069*cos(a),.376*sin(a)) for a in ang(40)+[0]])
        elif k==3:
            star(mood,pixel(0,0),.082,.099,shine,(.936,.35*s,0),notch=.37)
        else:glyph([(.1*(2*t-1),-.22+.19*(2*t-1)**2) for t in seq(20)])
    for o in C.objects:
        for fr in range(1,6):
            val=fr!=k+1;o.hide_render=val;o.hide_viewport=val
            o.keyframe_insert(data_path='hide_render',frame=fr);o.keyframe_insert(data_path='hide_viewport',frame=fr)
S.frame_end=5;S.frame_set(1)
group('04   /   Frost • crown and fringe')
def scalp(t,a):
    b=(1.115+1.40*(1-cos(a))*.5)*t
    return (.58*sin(b)*sin(a),.058-.559*sin(b)*cos(a),6.594+.635*cos(b))
grid('Crown',[[scalp(.001+.999*f,a) for a in ang(96)] for f in seq(30)],hair,True,rev=True,th=.022)
def lock(P,ma=hair,ref=(0,-1,0),streak=True):
    o=tube('Silk • tapered lock',P,ma,ref,20,6)
    if streak:
        vs=o.data.vertices;q=len(vs)//20
        for ii,w,m in [(4,.006,pure),(1,.0045,grey if ma==hair else hair2)]:
            line('Filament',[(*vs[t*20+ii].co,sin(pi*t/(q-1))**.75) for t in range(q)],w,m)
    return o
lock([(.16,-.113,7.196,.044,.026),(.05,-.355,7.099,.17,.073),(-.06,-.503,6.904,.174,.078),(-.148,-.557,6.728,.102,.049),(-.262,-.571,6.585,.003,.002)])
lock([(.045,-.28,7.16,.051,.035),(.074,-.463,6.986,.111,.057),(.119,-.551,6.82,.103,.068),(.188,-.566,6.706,.064,.042),(.279,-.542,6.635,.002,.002)])
lock([(.014,-.45,7.02,.039,.03),(-.009,-.561,6.85,.049,.045),(-.01,-.602,6.713,.022,.024),(-.069,-.614,6.62,.002,.002)])
for s in (-1,1):
    lock(sym([(.08,-.08,7.207,.035,.026),(.234,-.309,7.104,.145,.075),(.339,-.432,6.913,.147,.087),(.421,-.431,6.742,.096,.064),(.522,-.342,6.558,.002,.003)],s))
    lock(sym([(.10,-.09,7.2,.032,.018),(.321,-.179,7.112,.117,.065),(.466,-.245,6.932,.113,.079),(.562,-.191,6.743,.09,.062),(.618,-.12,6.634,.002,.002)],s),hair2,(s*.76,-.66,0))
    lock(sym([(.336,-.371,6.97,.044,.042),(.443,-.397,6.786,.095,.086),(.504,-.378,6.459,.084,.073),(.477,-.381,6.156,.084,.066),(.431,-.424,5.939,.059,.041),(.474,-.483,5.779,.003,.002)],s))
    lock(sym([(.42,-.284,6.86,.036,.03),(.539,-.293,6.627,.055,.043),(.557,-.271,6.308,.056,.044),(.544,-.313,6.021,.029,.029),(.594,-.316,5.913,.002,.002)],s),hair2)
    stroke('Flyaway',sym([(.21,-.42,7.089,.1),(.399,-.526,6.843,.9),(.455,-.536,6.668,.67),(.563,-.411,6.548,.05)],s),.011,snow)
    for j in range(5):
        a=1.61+j*.342
        P=[(*scalp(t,s*a),w,d) for t,w,d in [(.02,.023,.021),(.41,.116,.038),(.76,.126,.037),(1,.084,.034)]]
        x,y,z=P[-1][:3];P+=[(x*.84,y+.056,z-.123,.003,.003)]
        lock(P,hair if j%2==0 else hair2,(s*sin(a),-cos(a),0))
stroke('Question mark',[(-.19,-.078,7.14,.46),(-.308,-.067,7.348,1),(-.188,-.102,7.423,.8),(.031,-.132,7.336,.04)],.021,hair)
group('05   /   Comet • tied hair')
ball('Topknot',(-.162,.457,7.025),(.271,.248,.236),hair2)
for i in range(3):disk('Gather',(-.218-i*.032,.545+.052*i,7.025+i*.022),(-.52,.81,.3),.226-.018*i,.06,[gold,lining,brass][i])
tail=[(-.254,.6,7.09,.109,.104),(-.524,.805,7.214,.23,.196),(-.924,.894,7.051,.318,.267),(-1.242,.916,6.494,.327,.26),(-1.349,1.048,5.878,.308,.237),(-1.565,1.116,5.336,.232,.194),(-1.952,1.077,5.119,.121,.119),(-2.187,.954,5.324,.003,.003)]
lock(tail,hair2)
for j,a in enumerate(ang(9)):
    P=[]
    for i,(x,y,z,w,d) in enumerate(tail):
        c=cos(a+.46*i);b=sin(a+.46*i);end=max(0,(i-4)/3)
        P.append((x+c*(w*.89+end*.23)+end*.214*sin(a*3),y+b*(d*.91+end*.23),z+.139*c+end*(.345*sin(2*a)-.22),w*.5+.019*sin(pi*i/7),d*.47))
    lock(P,hair if j%3!=1 else hair2)
for j in (-1,1):
    stroke('Loose thread',[(-.32,.55,7.13,.3),(-.85,.61,7.381,.93),(-1.45,.799,6.934,1),(-1.56,.916,6.284,.69),(-1.77,.85,5.82,.01)] if j==1 else [(-1.241,.89,6.581,.03),(-1.08,.735,5.833,.7),(-1.321,.926,5.08,1),(-1.92,1,4.723,.42),(-2.182,.947,4.921,.03)],.019,hair)
# Constellation clips
for j in range(3):
    star('Noon clip',(.364+j*.059,-.526+j*.031,6.91-.061*j),.062 if j==0 else .029,.102 if j==0 else .049,gold,(.83,.53,-.12),(.06,.1,.98))
root=None
group('06   /   Flight suit')
loft('Neck',[(5.41,0,0,.401,.24),(5.57,0,0,.267,.203),(5.758,0,0,.179,.175),(6.02,0,0,.174,.179),(6.176,0,.016,.24,.242)],skin)
torso=[(3.61,-.048,.05,.465,.32),(3.836,-.072,.047,.577,.376),(4.008,-.075,.03,.566,.37),(4.262,-.054,.019,.466,.323),(4.465,-.037,.012,.402,.293),(4.675,-.023,.005,.442,.313),(4.882,-.01,-.023,.506,.37),(5.075,.002,-.079,.583,.444),(5.233,.002,-.068,.599,.43),(5.41,0,-.005,.646,.322),(5.525,0,0,.668,.261),(5.595,0,0,.543,.231),(5.673,0,0,.254,.205),(5.74,0,0,.215,.189)]
def bust(z,x,y,w,d,a):
    return (x+w*sin(a),y-d*cos(a)+.039*exp(-((z-5.082)/.151)**2-(sin(a)/.211)**2)*max(0,cos(a)),z)
loft('Indigo • underdress',torso,blue,80,5,bust)
def at(P,z):
    j=next((i for i in range(1,len(P)) if P[i][0]>=z),len(P)-1)
    return spline(P,(j-1+min(1,max(0,(z-P[j-1][0])/(P[j][0]-P[j-1][0]))))/(len(P)-1))
def bod(a,z,d=.015):
    _,x,y,w,h=at(torso,z)
    return bust(z,x,y,w+d,h+d,a)
def belt(n,P,z1,z2,r,m):
    return loft(n,[(z,x,y,w+r,d+r) for f in seq(6) for z in [z1+(z2-z1)*f] for _,x,y,w,d in [at(P,z)]],m,64,0,bev=.006)
belt('Turtleneck',torso,5.59,5.739,.009,ink)
loft('Choker',[(5.69,0,0,.228,.198),(5.795,0,0,.208,.192)],ink,steps=0)
for z,r,m in [(5.794,.009,gold),(5.763,.005,red)]:
    line('Collar thread',[(.211*sin(a),-.194*cos(a),z) for a in ang(64)],r,m,True)
for s in (-1,1):
    for a,r,m in [(.27,.009,brass),(.335,.012,ink),(.916,.013,gold)]:
        line('Boning',[bod(s*(a+.18*sin(pi*f)),4.38+1.09*f,.007) for f in seq(48)],r,m)
    for j in range(3):
        p=V(bod(s*.27,4.592+.104*j,.04))
        ball('Stud',p,(.034,.024,.034),gold)
group('07   /   Folded collar')
# The cutaway shell and revers are shaped on the same dress form
for s in (-1,1):
    def shell(t,u,h=.039):
        lower=4.37+.27*(1-u)+.163*sin(pi*u)
        z=lower+(5.621-lower)*t
        a=(.274+.65*(1-t)+.125*sin(pi*t))*(1-u)+pi*u
        return bod(s*a,z,h)
    grid('Alabaster • doublet',[[shell(t,u) for u in seq(44)] for t in seq(32)],white,rev=s<0,th=.023)
    for t,m,r in [(0,ink,.022),(.039,brass,.009)]:
        line('Cropped hem',[shell(t,u,.057) for u in seq(64)],r,m)
    line('Princess seam',[shell(t,.332,.053) for t in seq(46)],.008,grey)
    line('Gold lapel',[shell(t,0,.05) for t in seq(44)],.016,gold)
    P=sym([(.147,-.365,5.505),(.366,-.366,5.631),(.641,-.257,5.513),(.494,-.399,5.393),(.571,-.355,5.338),(.308,-.491,5.134),(.155,-.462,4.927),(.108,-.438,4.906)],s)
    plate('Revers • shadow',P,ink,.045,.014)
    ribbon=[(.089,-.446,4.913,.09,-.447,4.913),(.113,-.519,5.076,.311,-.502,5.145),(.138,-.479,5.261,.574,-.369,5.341),(.16,-.445,5.349,.461,-.431,5.394),(.17,-.427,5.429,.655,-.278,5.526),(.179,-.371,5.561,.354,-.365,5.655)]
    rows=[[(s*(x+(a-x)*f),y+(b-y)*f-.049*sin(pi*f)-.021,z+(c-z)*f) for f in seq(10)] for x,y,z,a,b,c in ribbon]
    grid('Lapel • wing',rows,snow,rev=s<0,th=.028,bev=.009)
    line('Lapel gilt',[row[-1] for row in rows],.014,gold)
    line('Lapel inner',[row[0] for row in rows],.009,red)
    for j in range(2):
        line('Rank',sym([(.331+.089*j,-.456+.037*j,5.47+.018*j),(.404+.089*j,-.417+.037*j,5.501+.018*j)],s),.012,brass)
def collar(a,t):
    return ((.446+.111*t)*sin(a),.044-(.31+.082*t)*cos(a),5.458+.376*t+.088*t*(-cos(a)))
for t0,t1,m in [(0,1,white),(.85,.94,ink),(.941,1.009,gold)]:
    grid('Standing collar',[[collar(.661+a*(2*pi-1.322),t0+t*(t1-t0)) for a in seq(72)] for t in seq(5)],m,th=.032 if m==white else .046)
for s in [-1,1]:
    stroke('Cravat • loop',sym([(.005,-.427,5.441),(.178,-.493,5.521),(.259,-.499,5.486),(.207,-.523,5.368),(.022,-.504,5.412)],s),.042,lining)
    P=sym([(.005,-.515,5.428),(.055,-.537,5.232),(.079,-.57,5.12),(.128,-.505,4.93),(.026,-.49,5.006)],s)
    plate('Cravat • split',P,red,.018,.009)
ring('Solar clasp',(0,-.544,5.426),.108,.016,brass)
gem((0,-.554,5.426),.09,.158)
star('Starlight',(0,-.619,5.431),.031,.059,ice)
group('08   /   Origami • box pleats')
def skirt(a,t,r=.0,dl=0):
    wave=sin(9*a+.45*t)
    fl=t**1.35*(.039*wave+.018*sin(18*a+.91*t))
    return (-.068+(.504+.356*t**1.32+fl+r+.068*dl)*sin(a),.032+.054*t-(.351+.281*t**1.29+fl+r+.074*dl)*cos(a),4.208-t*(.962-.105*cos(a)+.064*sin(3*a+.61)+.048*wave+dl))
for m,t0,t1,r,dl in [(lining,.53,1,-.009,.073),(ink,.5,1,-.023,.113),(blue,0,1,0,0),(ink,.843,.979,.009,0),(gold,.911,.928,.017,0),(white,.982,1,.01,0)]:
    grid('Folded silk',[[skirt(a,t0+(t1-t0)*t,r,dl) for a in ang(180)] for t in seq(16)],m,True,rev=True,th=.014 if m==blue else .004)
for j in range(9):
    a=(j-.07)*2*pi/9
    line('Knife pleat',[skirt(a+.04*(1-f),f,.011) for f in seq(24)],.008,ink)
    a+=.134
    x,y,z=skirt(a,.826,.024)
    star('Embroidery',(x,y,z),.034,.055,gold,(cos(a),sin(a),0),(.3*sin(a),-.3*cos(a),-.95))
group('09   /   Meridian • long coat')
def panel(s,t,u,d=0):
    a=.916+2.215*u+(.25*sin(pi*t)+.317*t)*(1-u)-.183*t*t*u
    l=1.419+1.46*sin(pi*u)**.84+.59*u+.18*sin(2*pi*u)+.163*s
    z=4.314-t*l
    flare=t**1.46*(.625+.292*sin(pi*u)+.12*s+.138*sin(pi*3*u+.7*t))+.352*min(1,t*3.64)**1.26
    w=.519+flare+.076*sin(pi*5*u)*t+d;h=.378+.73*flare+.087*t*sin(pi*4*u+.4)+d
    return (-.06+s*w*sin(a),.037-h*cos(a)+t**2*.364,z+.128*sin(4*pi*u)*t)
for s in (-1,1):
    def panelpart(n,t0,t1,u0,u1,m,d,th=0):
        grid(n,[[panel(s,t0+(t1-t0)*f,u0+(u1-u0)*u,d) for u in seq(54)] for f in seq(35 if t1-t0>.2 else 5)],m,rev=(s>0)==(d>=0),th=th)
    panelpart('Persimmon lining',0,1,0,1,lining,-.014,.013)
    panelpart('Swallow • tail',0,1,0,1,white,.008,.019)
    for t0,t1,m in [(.846,.973,ink),(.891,.908,gold),(.979,1,brass)]:
        panelpart('Horizon band',t0,t1,0,1,m,.036 if m==gold else .024)
    for u,m,r in [(0,ink,.036),(.014,gold,.012),(.045,red,.009),(.98,brass,.011),(1,ink,.029),(.67,grey,.009)]:
        line('Welt',[panel(s,f,u,.024) for f in seq(65)],r,m)
    for u in [.064,.935]:
        line('Gilt facing',[panel(s,f,u,-.037) for f in seq(56)],.012,gold)
    for u in [.27,.785]:
        for t0,t1,m,w in [(.08,.66,grey,.009),(.63,.827,brass,.017)]:
            line('Vertical seam',[panel(s,t0+(t1-t0)*f,u,.031) for f in seq(30)],w,m)
        for d,m in [(.042,brass),(-.042,gold)]:
            line('Inlay',[panel(s,t,u+q,d) for t,q in smooth([(.685,0),(.774,-.048),(.864,0),(.774,.048),(.685,0)],7)],.013,m)
            p=V(panel(s,.787,u,d))
            axis=(V(panel(s,.79,u+.025,d))-V(panel(s,.79,u-.025,d))).normalized()
            up=(V(panel(s,.74,u,d))-V(panel(s,.83,u,d))).normalized()
            star('Needle',p,.056,.171,m,axis,up)
    line('Turned hem',[panel(s,1,u,0) for u in seq(72)],.024,ink)
group('10   /   Chronometer • belt')
for z1,z2,d,m in [(4.129,4.41,.076,ink),(4.159,4.386,.082,black),(4.161,4.177,.087,gold),(4.359,4.377,.087,brass),(4.23,4.276,.09,lining)]:
    belt('Waist cinch',torso,z1,z2,d,m)
for s in (-1,1):
    for j in range(3):
        a=s*(.62+.33*j)
        line('Belt keeper',[bod(a,4.128+.27*t,.094) for t in seq(12)],.023,gold if j==0 else ink)
    for j in range(2):
        stroke('Chain',sym([(.015,-.415,4.275),(.177,-.461,4.073-.101*j),(.392,-.409,4.019-.146*j),(.514,-.265,4.165-.057*j),(.517,-.14,4.264)],s),.009,brass)
for y,r,d,m in [(-.396,.19,.058,brass),(-.433,.166,.041,ink),(-.463,.133,.021,gold),(-.483,.115,.027,black)]:
    disk('Pocket sunrise',(-.043,y,4.269),(0,-1,0),r,d,m)
gem((-.043,-.507,4.269),.089,.181)
for j in range(8):
    a=j*pi/4;ball('Dial',(-.043+.15*sin(a),-.463,4.269+.15*cos(a)),.012,shine)
group('11   /   Stride')
for s in (-1,1):
    ax,ay,yaw=((- .346,.163,-.19) if s<0 else (.48,-.415,.239))
    kx,ky=((- .35,.069) if s<0 else (.222,-.421))
    hx,hy=((- .353,.038) if s<0 else (.214,-.042))
    P=[(.297,ax,ay,.151,.171),(.544,ax,ay,.127,.141),(.706,ax,ay,.121,.134),(.906,.77*ax+.23*kx,ay+.02,.142,.157),(1.193,.57*ax+.43*kx,ay+.032,.187,.199),(1.413,.45*ax+.55*kx,ay+.036,.194,.206),(1.632,.25*ax+.75*kx,ky+.061,.169,.185),(1.807,kx,ky+.014,.167,.181),(1.921,kx,ky-.009,.186,.209),(2.05,kx,ky,.191,.211),(2.283,kx+.011*s,.84*ky+.16*hy,.217,.234),(2.676,.74*kx+.26*hx,.57*ky+.43*hy,.267,.285),(3.017,.42*kx+.58*hx,.32*ky+.68*hy,.302,.317),(3.326,hx,.14*ky+.86*hy,.305,.33),(3.653,hx,hy+.02,.276,.285),(3.839,hx,hy,.249,.22)]
    loft('Leg',P,skin,56,4)
    def shin(a,z,d=0):
        _,x,y,w,h=at(P,z)
        return (x+(w+d)*sin(a+yaw),y-(h+d)*cos(a+yaw),z)
    def boot(n,f,g,d,m):
        grid(n,[[shin(a,f(a)+(g(a)-f(a))*u,d) for a in ang(64)] for u in seq(30)],m,True,th=.009)
    # offset stocking lengths
    stop=2.756 if s<0 else 2.341
    boot('Midnight stocking',lambda a:.27,lambda a:stop+.042*cos(a),.008,blue)
    for dz,h,m in [(0,.086,ink),(.012,.009,gold),(.109,.023,ink)]:
        boot('Braid',lambda a:stop+.042*cos(a)-dz-h,lambda a:stop+.042*cos(a)-dz,.017,m)
    if s>0:
        for z,h,sl,m in [(2.81,.091,.112,ink),(2.76,.042,-.111,lining),(2.838,.011,.112,gold)]:
            boot('Sun garter',lambda a:z+sl*sin(a),lambda a:z+sl*sin(a)+h,.017,m)
        gem(shin(.58,2.88,.048),.063,.105,(cos(.82),sin(.82),0))
    edge=lambda a:1.632+.193*cos(a)+.117*cos(2*a)
    boot('Spat',lambda a:.332,edge,.031,black)
    for z,w,m in [(0,.133,white),(.119,.029,gold),(-.018,.024,ink)]:
        boot('Cuff',lambda a:edge(a)-z-w,lambda a:edge(a)-z,.044,m)
    for side in [-1,1]:
        line('Seam',[shin(side*(.33+.64*t),.533+(edge(side*.97)-.64)*t,.043) for t in seq(35)],.011,brass)
        line('Facing',[shin(side*1.93,.46+1.009*t,.041) for t in seq(28)],.016,lining)
    gem(shin(0,1.784,.066),.086,.181,(cos(yaw),sin(yaw),0),color=lining)
    for j in range(4):
        z=.695+.157*j
        line('Lacing',[shin(f*.86-.43,z-.067*sin(pi*f),.049) for f in seq(16)],.013,ink)
        for a in [-.41,.41]:ball('Eyelet',shin(a,z,.052),.019,gold)
    def foot(x,y,z):return (ax+cos(yaw)*x-sin(yaw)*y,ay+sin(yaw)*x+cos(yaw)*y,z)
    def shoe(n,ps,m):
        rows=[[foot(w*sin(a),y,z-d*cos(a)) for a in ang(44)] for y,z,w,d in smooth(ps,4)]
        grid(n,rows,m,True,True,rev=True)
    shoe('Boot • almond toe',[(-.62,.142,.015,.012),(-.564,.146,.111,.066),(-.431,.17,.167,.109),(-.297,.206,.178,.143),(-.151,.308,.166,.181),(-.043,.364,.162,.232),(.086,.381,.155,.202),(.162,.367,.126,.161),(.195,.368,.02,.019)],black)
    shoe('Sole',[(-.632,.098,.019,.021),(-.574,.063,.114,.049),(-.429,.051,.174,.051),(-.294,.059,.18,.05),(-.151,.135,.174,.045),(.021,.22,.17,.047),(.15,.22,.145,.048),(.195,.243,.045,.02)],ink)
    shoe('Welt',[(-.634,.132,.022,.012),(-.574,.102,.116,.016),(-.429,.089,.178,.015),(-.294,.099,.184,.016),(-.151,.164,.178,.015),(.021,.253,.174,.013),(.15,.255,.15,.017),(.2,.264,.05,.013)],gold)
    loft('Heel',[(z,*foot(0,y,z)[:2],w,d) for z,y,w,d in [(0,.113,.069,.065),(.041,.113,.069,.064),(.146,.091,.086,.085),(.219,.072,.131,.114)]],brass)
    for j in range(2):
        line('Ankle cuff',[shin(a,.477+j*.124+.051*sin(a),.051) for a in ang(60)],.021,white if not j else gold,True)
    gem(shin(1.43*s,.555,.073),.067,.131,(cos(1.43*s+yaw),sin(1.43*s+yaw),0))
    star('Toe crest',foot(0,-.425,.282),.075,.133,gold,(cos(yaw),sin(yaw),0),(-sin(yaw),cos(yaw),.333))
group('12   /   Lantern sleeves')
for s in (-1,1):
    shoulder=V((.644*s,0,5.436))
    elbow=V((1.005*s,.081,4.537) if s<0 else (.997,-.015,4.506))
    wrist=V((-1.212,-.421,3.748) if s<0 else (1.448,-.803,4.96))
    down=(elbow-shoulder).normalized();fw=(wrist-elbow).normalized()
    def dress(n,P,m,fl=0):
        tube(n,[(*p,r,r*d) for p,r,d in P],m,(0,-.93,.367),40,5,fl)

    def arm(t):return shoulder.lerp(elbow,t)
    def arm2(t):return elbow.lerp(wrist,t)
    dress('Coat • sleeve',[(arm(-.147),.047,.99),(arm(-.074),.174,1.11),(arm(.102),.231,1.083),(arm(.297),.194,1.024),(arm(.407),.181,1.023),(arm(.625),.235,1.05),(arm(.83),.251,1.01),(elbow,.245,1.04),(arm2(.149),.24,1.04),(arm2(.237),.212,1.02),(arm2(.31),.166,1.02),(arm2(.368),.153,1.0)],white,.043)
    for t,r,l,m in [(.324,.248,.142,ink),(.259,.254,.023,gold),(.387,.253,.024,brass)]:
        disk('Insignia',arm(t),down,r,l,m)
    disk('Sleeve badge',arm(.324)+V((s*.217,-.116,.057)),(s*.82,-.52,.36),.109,.049,gold)
    disk('Sleeve badge',arm(.324)+V((s*.241,-.13,.067)),(s*.82,-.52,.36),.085,.031,lining)
    star('Insignia',arm(.324)+V((s*.264,-.146,.076)),.054,.071,shine,(.5,.84*s,0),-down)
    dress('Glove • vamp',[(arm2(.27),.17,1),(arm2(.543),.161,1.03),(arm2(.8),.114,1.05),(wrist,.096,.975)],ink)
    for t,r,l,m in [(.376,.223,.218,black),(.27,.238,.033,gold),(.475,.23,.031,brass),(.409,.228,.033,lining),(.867,.132,.061,black),(.89,.14,.019,gold),(.965,.112,.032,red)]:
        disk('Cuff',arm2(t),fw,r,l,m)
    if s<0:D=V((-.049,-.421,-.904)).normalized();W=V((.623,.77,-.296)).normalized()
    else:D=V((.913,-.35,.16)).normalized();W=V((.326,.935,.152)).normalized()
    N=D.cross(W).normalized();W=N.cross(D)
    # local hand frame, four independent tapered fingers plus opposed thumb
    def hand(u,v,h):return wrist+D*u+W*v+N*h
    tube('Glove • palm',[(*hand(u,0,h),w,d) for u,w,d,h in [(-.065,.066,.067,0),(.022,.096,.087,0),(.144,.132,.079,.004),(.238,.135,.066,.003),(.283,.111,.043,.001),(.305,.074,.016,0)]],ink,N,28)
    for j in range(4):
        v=(j-1.5)*.063;length=[.238,.265,.249,.19][j];r=[.035,.036,.032,.029][j]
        def finger(t):
            h=(.012+.058*t*t+.037*sin(t*pi)+.033*(j-1.6)*t) if s>0 else (.008+.029*t+.077*t*t*(.3+.22*j))
            return hand(.24+length*t,v*(1+.73*t),h)
        tube('Glove • finger '+str(j+1),[(*finger(t),r*f,r*f) for t,f in [(0,1.08),(.35,.95),(.58,.921),(.78,.832),(.926,.737),(1,.252)]],ink,N,16)
        ball('Finger tip',finger(.952),r*.654,ink,k=14)
        if j==1 or j==3:disk('Knuckle ring',finger(.416),finger(.49)-finger(.39),r*1.056,.028,gold,.003,20)
    tube('Glove • thumb',[(*hand(u,-v,h),w,w*.906) for u,v,h,w in [(.065,.059,.001,.058),(.139,.116,.028,.061),(.213,.166,.068,.046),(.284,.18,.127,.035),(.316,.19,.148,.012)]],ink,N,20)
    if s<0:
        gem(hand(.139,0,-.084),.062,.091,W,D)
group('13   /   The captive sun')
sun=V((1.747,-.961,5.645))
core=mat('22 | daylight','ff5d23 ff862c ffb631 fff186 fffff1','',1.5)
ball('Sol • core',sun,.177,core,k=52)
ring('Inner orbit',sun,.217,.013,gold,(.956,.257,0),(0,0,1),-57,211)
ring('Outer orbit',sun,.292,.012,brass,(.97,.15,.19),(-.193,.121,.97),127,309)
ring('Zenith',sun,.276,.009,shine,(.953,.137,.26),(.021,.994,-.18))
for i in range(8):
    a=pi*i/4;v=V((cos(a),.226*cos(a),sin(a)))
    star('Hour',sun+v*.318,.032,.101 if i%2==0 else .058,gold,(-sin(a),0,cos(a)),v,.398)
star('Hearth',sun+V((.038,-.179,.014)),.076,.124,pure)
for x,y,z,w in [(-.368,.06,.251,.035),(.316,.01,.351,.05),(.445,-.044,-.091,.032),(-.212,-.12,.439,.027),(.146,-.078,-.412,.023)]:
    star('Ember',sun+V((x,y,z)),w,w*1.67,flame)
group('14   /   Fragmented sundial')
X=V((.996,.087,0));Z=V((-.015,.203,.979));O=V((0,.396,6.502))
for a,b in [(-31,54),(61,121),(128,204)]:
    ring('Orbit',O,1.004,.043,black,X,Z,a,b)
    ring('Orbit • edge',O,1.044,.012,gold,X,Z,a,b)
    ring('Orbit • inner rail',O,.968,.016,gold,X,Z,a,b)
    ring('Orbit • filament',O+V((0,-.045,0)),1.002,.008,flame,X,Z,a+4,b-4)
    ring('Orbit • offset',O,.897,.009,brass,X,Z,a+14,b-8)
for j in range(-4,28):
    a=pi*j/24
    if j in [7,8,16,17]:continue
    v=X*cos(a)+Z*sin(a);u=Z*cos(a)-X*sin(a)
    line('Minute',[O+v*.964,O+v*(.821 if j%4==0 else .92)],.014 if j%4==0 else .008,gold)
    if j%4==0:
        star('Hour',O+v*1.019,.057,.109,gold,u,v,.423)
        ball('Time crystal',O+v*1.016+V((0,-.034,0)),.029,shine)
for deg in (57.5,124.5):
    a=radians(deg);v=X*cos(a)+Z*sin(a);u=Z*cos(a)-X*sin(a)
    gem(O+v*1.003,.084,.181,-u,v)
group('15   /   Dorsal clock')
for y,r,l,m in [(.357,.368,.159,ink),(.459,.359,.066,gold),(.507,.314,.047,black),(.535,.246,.048,brass),(.566,.216,.041,ink)]:
    disk('Timepiece',(0,y,5.097),(0,1,0),r,l,m)
for j in range(12):
    a=j*pi/6
    line('Watch index',[(r*sin(a),.543,5.097+r*cos(a)) for r in [.256,.303]],.015,gold)
gem((0,.593,5.097),.143,.241,(-1,0,0))
for s in [-1,1]:
    for j in range(3):
        plate('Brass quill',sym([(.216,.449,5.207-.121*j),(.593-.034*j,.342,5.469-.154*j),(.469-.038*j,.402,5.262-.138*j),(.236,.456,5.115-.135*j)],s),gold,.044,.012)
    stroke('Harness',sym([(.081,.387,4.295),(.187,.374,4.612),(.366,.36,4.961),(.45,.275,5.355),(.42,.18,5.571)],s),.033,ink)
group('16   /   Surveyor • cutaway overskirt')
for s in (-1,1):
    # Small independent front leaves float over the dark skirt.
    def leaf(u,t,r=0):
        a=.566+1.055*u+.164*t+.083*sin(pi*t)
        z=4.148-(.809+.508*sin(pi*u)+.163*u+.081*s)*t
        return (-.064+s*(.616+.569*t+.114*sin(pi*t)+r)*sin(a),.027-(.452+.487*t+.079*sin(pi*t)+r)*cos(a)-.177*t,z)
    def fabric(a,b,d,m):
        grid('Tailored pocket',[[leaf(u,a+(b-a)*f,d) for u in seq(40)] for f in seq(19)],m,rev=s>0,th=.018 if m==snow else .004)
    fabric(0,1,0,snow);fabric(.774,.972,.014,blue);fabric(.814,.837,.022,gold)
    for u,r,m in [(0,.022,ink),(.029,.009,brass),(.133,.009,grey),(1,.027,ink)]:
        line('Bound edge',[leaf(u,f,.013) for f in seq(41)],r,m)
    line('Lower edge',[leaf(u,1,.014) for u in seq(48)],.021,gold)
    line('Pocket',[leaf(.085+.53*f,.373-.102*f,.017) for f in seq(24)],.026,ink)
    line('Pocket inlay',[leaf(.085+.53*f,.339-.102*f,.027) for f in seq(24)],.009,gold)
    for j in range(3):
        line('Graduations',[leaf(.256+.051*j,.564+t*(.113-.022*j),.024) for t in seq(8)],.01,lining)
    for j in [0,1]:
        point=leaf(.085+.53*j,.373-.102*j,.033)
        ball('Brass stud',point,.032,brass)
    for j in range(3):
        a=(j-1)*.27
        # rear waist fasteners
        ball('Stud',bod(pi+s*(.397+.336*j),4.253,.109),.027,gold)
    for j in range(2):
        line('Sash bracket',[bod(s*(1.192+.127*j),4.149+.24*f,.108) for f in seq(10)],.017,brass)
# Vial of daylight on the right hip
p=V((.702,-.665,3.763));axis=V((-.303,-.134,.945)).normalized()
stroke('Lanyard',[(.431,-.236,4.305),(.566,-.532,4.184),(.604,-.711,4.034)],.024,ink)
ring('Lanyard',(.605,-.719,4.04),.065,.013,gold)
for m,r,l,z in [(ink,.097,.354,.0),(twilight,.105,.236,-.034),(gold,.114,.04,-.161),(brass,.115,.04,.099),(black,.088,.067,.145),(gold,.08,.032,.195)]:
    disk('Heliograph',p+axis*z,axis,r,l,m)
for j in [-1,1]:
    line('Vial frame',[p+axis*v+V((.074*j,-.083,.018*j)) for v in [-.167,.107]],.013,gold)
star('Vial light',p+V((.001,-.119,-.043)),.045,.081,ice,(.934,0,.315),axis)
root=None
group('99   /   Portrait studio')
cam=obj('Portrait lens',bpy.data.cameras.new('Studio'));S.camera=cam
def camera(yaw,aim,scale,pitch):
    a=radians(yaw);d=V((sin(a),-cos(a),pitch)).normalized()
    cam.location=V(aim)+d*17;cam.rotation_euler=(-d).to_track_quat('-Z','Y').to_euler()
    cam.data.type='ORTHO';cam.data.ortho_scale=scale
bg=S.world.node_tree.nodes.get('Background')
bg.inputs[0].default_value=rgb('e6e7eb')
pre=int(os.getenv('DRAFT','100'))
S.cycles.samples=3 if pre<100 else 7
def snap(n,x,y,a,c,scale,pitch):
    camera(a,c,scale,pitch)
    light(a)
    S.render.resolution_x=x*pre//100;S.render.resolution_y=y*pre//100
    S.render.filepath=os.path.abspath(n+'.png')
    bpy.ops.render.render(write_still=True)
def light(a):
    for m in bpy.data.materials:
        if not m.node_tree:continue
        for q in m.node_tree.nodes:
            if q.type=='VECT_MATH' and q.operation=='DOT_PRODUCT':
                q.inputs[1].default_value=Matrix.Rotation(radians(a),3,'Z') @ V((-.48,-.56,.74)).normalized()
views=os.getenv('VIEWS','front threequarter side back face hero').split()
if 'face' in views:snap('face',1400,1400,12,(0,0,6.435),2.63,.045)
for n,a in [('front',0),('threequarter',-33),('side',90),('back',180)]:
    if n in views:snap(n,1400,1900,a,(0,0,3.87),8.38,.018)
# Cinematic setup. Flat-shaded graphic elements live on a separate, switchable set.
group('98   /   The first minute • hero stage')
stage=C
import random
rng=random.Random(804)
ha=14
hc=V((-.07,0,5.346))
hs=5.412
camera(ha,hc,hs,.049)
cam.rotation_euler.rotate_axis('Z',radians(-5))
R=cam.rotation_euler.to_matrix()
U=R@V((1,0,0));H=R@V((0,1,0));D=R@V((0,0,1))
def stagepos(x,z,y=-3.65):return hc+x*U+z*H+y*D
def colorfield(n):
    m=mat(n,'0d1831');tree=m.node_tree
    att=tree.nodes.new('ShaderNodeAttribute');att.attribute_name='Radiance';att.location=(430,100)
    tree.links.new(att.outputs[0],next(q for q in tree.nodes if q.type=='EMISSION').inputs[0])
    return m
dawn=colorfield('Dawn • sky')
def field(n,rows,colors):
    o=grid(n,rows,dawn)
    a=o.data.color_attributes.new(name='Radiance',type='FLOAT_COLOR',domain='POINT')
    for i,c in enumerate(colors):a.data[i].color=(*c,1)
    return o
sw=[(-3,'111332'),(-2.2,'232352'),(-1.72,'8b3e64'),(-1.39,'ff8147'),(-1.24,'ffc987'),(-1.13,'fb9a68'),(-.63,'bb5460'),(.29,'473264'),(1.456,'18214b'),(3,'071330')]
def sky(x,z):
    v=z+.093*x-.1*sin(x*1.22)
    i=next((i for i in range(1,len(sw)) if sw[i][0]>v),len(sw)-1)
    a,c=sw[i-1];b,d=sw[i]
    t=max(0,min(1,(v-a)/(b-a)))
    base=V(rgb(c)[:3]).lerp(V(rgb(d)[:3]),t)
    return base*(1-.37*(x/3)**2)+V((1,.39,.117))*(exp(-((x-1.7)**2+(z+.36)**2)*.89)*.36)
coords=[[(6*u-3,6*v-3) for u in seq(68)] for v in seq(110)]
field('Morning gradient',[[stagepos(x,z,-4.44) for x,z in row] for row in coords],[sky(x,z) for row in coords for x,z in row])
haze=mat('Celestial ink','d49879')
dusk=mat('Filigree','876175')
mist=mat('Mist','ffd09a','',1.18)
for x,z,r in [(-.13,.21,2.193),(-.13,.21,2.245),(-.13,.21,2.528),(-.13,.21,2.596),(-.13,.21,3.023)]:
    ring('Ephemeris',stagepos(x,z),r,.004 if r<2.5 else .006,haze if r<2.4 else dusk,U,H)
for i in range(120):
    t=i*pi/60
    p=stagepos(-.13,.21)
    v=U*cos(t)+H*sin(t)
    line('Measure',[p+v*2.245,p+v*(2.368 if i%5==0 else 2.287)],.006 if i%5==0 else .003,haze)
    if i%10==0:
        star('Time',p+v*2.529,.052,.173,mist,U*sin(t)-H*cos(t),v)
for j in range(3):
    m=mat('Distant peaks '+str(j),['b75169','673563','332654'][j])
    for i in range(20):
        x=rng.uniform(-2.932,2.932);z=rng.uniform(-1.93,-1.25)-j*.239-.09*x
        w=rng.uniform(.1,.77)
        plate('Horizon',[stagepos(x+dx*w,z+h,-4.25+j*.081) for dx,h in [(-1,-1.5),(-1,-.652),(-.56,-.236),(-.24,-.174),(0,0),(.176,-.099),(.471,-.124),(1,-.552),(1,-1.5)]],m,.001,0)
for j in range(148):
    x=rng.uniform(-2.59,2.59);z=rng.uniform(-2.59,2.59);w=rng.uniform(.004,.017)
    if j%7==0:
        star('Ember',stagepos(x,z),w*2.4,w*5.46,mist,U,H)
    else:ball('Particle',stagepos(x,z),w,rng.choice([haze,mist,shine]),k=8)
for j in range(11):
    x=rng.uniform(-2.7,2.7);z=rng.uniform(-2.7,2.7);w=rng.uniform(.044,.13)
    if abs(x)<1.62:continue
    v=V((cos(j*1.37),sin(j*1.37)));u=V((-v.y,v.x))
    plate('Falling gold',[stagepos(x+w*(dx*v.x+dy*u.x),z+w*(dx*v.y+dy*u.y),1.96) for dx,dy in [(0,1.63),(.36,0),(0,-1.63),(-.36,0)]],gold,.018,.004)
if 'hero' in views:
    light(ha)
    # Soft halation only for points hotter than paper white.
    nt=bpy.data.node_groups.new('Halation','CompositorNodeTree');S.compositing_node_group=nt
    nt.interface.new_socket(name='Image',in_out='OUTPUT',socket_type='NodeSocketColor')
    a=nt.nodes.new('CompositorNodeRLayers');a.location=(-396,0)
    b=nt.nodes.new('CompositorNodeGlare')
    b.inputs['Type'].default_value='Fog Glow'
    b.inputs['Threshold'].default_value=1.02;b.inputs['Strength'].default_value=1.68
    b.inputs['Size'].default_value=.44
    c=nt.nodes.new('NodeGroupOutput');c.location=(352,0)
    nt.links.new(a.outputs['Image'],b.inputs['Image']);nt.links.new(b.outputs['Image'],c.inputs[0])
    S.render.resolution_x=1880*pre//100;S.render.resolution_y=2000*pre//100
    S.render.filepath=os.path.abspath('hero.png');bpy.ops.render.render(write_still=True)
    S.compositing_node_group=None
stage.hide_render=True;stage.hide_viewport=True
# Store reproducible camera transforms and initial working view.
if pre==100:
    group('97   /   Alternate lenses')
    def lens(n):
        o=obj(n,cam.data.copy());o.location=cam.location;o.rotation_euler=cam.rotation_euler
        o.data.display_size=.34
        return o
    lens('06   /   Hero • 1880 × 2000')
    camera(12,(0,0,6.435),2.63,.045)
    lens('05   /   Face • square')
    for n,a in [('02   /   Three-quarter',-33),('03   /   Profile',90),('04   /   Back',180)]:
        camera(a,(0,0,3.87),8.38,.018);lens(n)
    camera(0,(0,0,3.87),8.38,.018);light(0)
    cam.name='01   /   Front • 1400 × 1900'
    S.render.resolution_x=1400;S.render.resolution_y=1900
    S.render.filepath='//front.png';S.frame_set(1)
    S.cycles.use_denoising=True
    for screen in bpy.data.screens:
        for area in screen.areas:
            if area.type=='VIEW_3D':
                a=area.spaces.active
                a.region_3d.view_location=(0,0,3.87)
                a.region_3d.view_distance=10.4
                a.region_3d.view_perspective='CAMERA'
                a.overlay.show_overlays=False
                a.shading.type='SOLID';a.shading.color_type='MATERIAL'
    info=bpy.data.texts.new('Vesper • read me')
    info.write('Frames 1–5  /  Happy, Curious, Surprised, Thrilled, Sleepy. Use rendered mode to see the custom shading. Hero scenery is in collection 98, disabled in the studio. The script restores the full light and compositing setup for each shot.')
    bpy.context.preferences.filepaths.save_version=0
    bpy.ops.wm.save_as_mainfile(filepath=os.path.abspath('Vesper.blend'),compress=True)
