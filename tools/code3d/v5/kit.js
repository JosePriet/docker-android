// Traced-hull kit: real 3D meshes, exported as float buffers (normal+depth, position+id); shade.py paints them.
import * as THREE from 'three';
export const MAT={red:1,iron:2,gun:3,gold:4,well:5,silver:6,glow:7,fire:8,navR:9,navG:10,dark:11,studS:12,studG:13,rubber:14,crack:15,paint2:20,glow2:21,gplate:23,grey:24,glowRed:25};
let part=0;
export function rng(s){return()=>{s=(s*1664525+1013904223)>>>0;return s/4294967296;};}
const STUD=new THREE.SphereGeometry(1,8,6);
export class Kit{
  constructor(){this.g=new THREE.Group();part=0;}
  mesh(geo,mat){part++;const m=new THREE.Mesh(geo);m.userData={mat:MAT[mat],part};this.g.add(m);return m;}
  // polygon (hull coords, y down) -> chamfered solid; edges lying on x=0 get no chamfer so mirrored halves meet in a crease
  poly(p,z,h,mat,{bev=2,tx=0,ty=0,cx,cy,box=0,rivets=0}={}){
    let a=0;for(let i=0;i<p.length;i++){const q=p[(i+1)%p.length];a+=p[i][0]*q[1]-q[0]*p[i][1];} if(a<0)p=p.slice().reverse();
    const n=p.length;cx??=p.reduce((s,v)=>s+v[0],0)/n;cy??=p.reduce((s,v)=>s+v[1],0)/n;
    const E=p.map((v,i)=>{const w=p[(i+1)%n],dx=w[0]-v[0],dy=w[1]-v[1],l=Math.hypot(dx,dy)||1;
      return{nx:-dy/l,ny:dx/l,o:(Math.abs(v[0])<.05&&Math.abs(w[0])<.05)?0:bev};});
    const ins=p.map((v,i)=>{const e=E[(i+n-1)%n],f=E[i],d=e.nx*f.ny-e.ny*f.nx;
      if(Math.abs(d)<.12)return[v[0]+f.nx*f.o,v[1]+f.ny*f.o];
      let x=(e.o*f.ny-f.o*e.ny)/d,y=(e.nx*f.o-f.nx*e.o)/d;const l=Math.hypot(x,y),M=bev*2.6;if(l>M){x*=M/l;y*=M/l;}return[v[0]+x,v[1]+y];});
    const top=(v)=>z+h+tx*(v[0]-cx)+ty*(v[1]-cy),P=[],V=(v,zz)=>[v[0],-v[1],zz],tri=(a,b,c)=>P.push(...a,...c,...b);
    for(let i=0;i<n;i++){const j=(i+1)%n,a=V(p[i],z-6),b=V(p[j],z-6),c=V(p[j],top(p[j])-bev*.9),d=V(p[i],top(p[i])-bev*.9),e=V(ins[i],top(ins[i])),f=V(ins[j],top(ins[j]));
      tri(a,b,c);tri(a,c,d);tri(d,c,f);tri(d,f,e);}
    for(const t of THREE.ShapeUtils.triangulateShape(ins.map(v=>new THREE.Vector2(...v)),[]))tri(...t.map(i=>V(ins[i],top(ins[i]))));
    const g=new THREE.BufferGeometry();g.setAttribute('position',new THREE.Float32BufferAttribute(P,3));g.computeVertexNormals();const M=this.mesh(g,mat);M.userData.poly=p.map((v,i)=>[v[0],v[1],E[i].o?1:0]);M.userData.box=!!box;M.userData.top=[ins.map(v=>[v[0],v[1]]),top([0,0]),tx,ty,bev,THREE.ShapeUtils.triangulateShape(ins.map(v=>new THREE.Vector2(...v)),[]).length];
    if(rivets)for(let i=0;i<n;i++){if(!E[i].o)continue;const q=p[i],w=p[(i+1)%n],l=Math.hypot(w[0]-q[0],w[1]-q[1]);for(let t=5+(i*3%4);t<l-4;t+=rivets){const v=[q[0]+(w[0]-q[0])*t/l+E[i].nx*(bev+.5),q[1]+(w[1]-q[1])*t/l+E[i].ny*(bev+.5)];this.stud(v[0],v[1],.62,top(v)+.1,'silver');}}
    return M;
  }
  sym(p,z,h,mat,o={}){this.poly(p,z,h,mat,o);if(o.cx===0)part--;this.poly(p.map(([x,y])=>[-x,y]),z,h,mat,{...o,tx:-(o.tx||0),cx:o.cx===undefined?undefined:-o.cx});}
  box(x,y,w,l,z,h,mat,{rot=0,bev=1.2,s=1}={}){const c=Math.cos(rot),d=Math.sin(rot);
    const p=[[-w/2,-l/2],[w/2,-l/2],[w/2,l/2],[-w/2,l/2]].map(([a,b])=>[x+a*c-b*d,y+a*d+b*c]);s?this.sym(p,z,h,mat,{bev,box:1}):this.poly(p,z,h,mat,{bev,box:1});}
  stud(x,y,r,z,mat){const m=this.mesh(STUD,mat==='gold'?'studG':mat==='crack'?mat:'studS');m.scale.setScalar(r);m.position.set(x,-y,z);}
  crack(p,z,w=1){let[s0,seed]=[p,p[0][0]*7+p[0][1]*3];const q=[s0[0]];for(let i=1;i<s0.length;i++){const a=s0[i-1],b=s0[i],l=Math.hypot(b[0]-a[0],b[1]-a[1]),n=Math.max(1,Math.round(l/6));for(let j=1;j<=n;j++){const t=j/n,o=j<n?Math.sin(seed+=2.7)*.7:0;q.push([a[0]+(b[0]-a[0])*t-(b[1]-a[1])/l*o,a[1]+(b[1]-a[1])*t+(b[0]-a[0])/l*o]);}}
    this.g.updateMatrixWorld(true);const C=q.reduce((o,v)=>[o[0]+v[0]/q.length,o[1]-v[1]/q.length],[0,0]),near=this.g.children.filter(m=>{if(!m.geometry||m.geometry.type!=='BufferGeometry')return false;m.geometry.boundingBox||m.geometry.computeBoundingBox();const B=m.geometry.boundingBox;return B.max.x-B.min.x>12&&B.max.y-B.min.y>12&&B.distanceToPoint(new THREE.Vector3(C[0],C[1],B.max.z))<40;}),R=new THREE.Raycaster(),D=new THREE.Vector3(0,0,-1),topZ=(x,y)=>{R.set(new THREE.Vector3(x,y,200),D);const h=R.intersectObjects(near,false)[0];return h?h.point.z:0;};
    for(let i=1;i<q.length;i++){const a=q[i-1],b=q[i],l=Math.hypot(b[0]-a[0],b[1]-a[1]);for(const e of [1,-1]){const m=this.mesh(new THREE.BoxGeometry(w*(.55+.3*Math.sin(i*1.9)),l+.4,.5),'crack');m.position.set(e*(a[0]+b[0])/2,-(a[1]+b[1])/2,topZ((a[0]+b[0])/2,-(a[1]+b[1])/2)+.1);m.rotation.z=e*Math.atan2(b[0]-a[0],b[1]-a[1]);}}}
  // straight bar between two hull points
  rod(x0,y0,x1,y1,r,z,mat,s=1){for(const e of s?[1,-1]:[1]){const L=Math.hypot(x1-x0,y1-y0),m=this.mesh(new THREE.CylinderGeometry(r,r,L,20),mat);m.position.set(e*(x0+x1)/2,-(y0+y1)/2,z);m.rotation.z=e*Math.atan2(x1-x0,y1-y0);}}
  slats(x,y0,y1,n,w,z,a,b,rot=0,s=1){const d=(y1-y0)/n;for(let i=0;i<n;i++){this.box(x,y0+(i+.5)*d,w,d*.5,z,3.5,a,{rot,bev:.4,s});if(b)this.box(x,y0+(i+1)*d-d*.02,w,d*.32,z,2.4,b,{rot,bev:.3,s});}}
  // level engine: profile [radius,y] pairs as separate drums, then rings and a glowing bowl
  bell(x,z,prof,yEnd,ring,fire='fire',drum='gun'){const s=x?1:0;for(let i=0;i<prof.length-1;i++)this.cyl(x,prof[i][1],prof[i+1][1]-.8,prof[i][0],prof[i+1][0],z,drum,s);
    const [R,Y]=prof[prof.length-1],L=yEnd-Y;for(const e of s?[1,-1]:[1]){const G=new THREE.Group();G.position.set(e*x,-Y,z);const add=(pr,mat)=>{const m=this.mesh(new THREE.LatheGeometry(pr.map(v=>new THREE.Vector2(v[0]*R,-v[1]*L)),64),mat);this.g.remove(m);m.userData.noz=1;G.add(m);};
      add([[.94,0],[1.0,.05],[1.0,.22],[.95,.26]],ring);add([[.95,.24],[.96,.40]],'dark');add([[.96,.38],[1.02,.43],[1.02,.56],[.98,.6]],ring);add([[.98,.58],[1.0,.66],[.98,.9],[.93,1],[.86,1]],drum);add([[.88,.98],[.85,.9]],ring);add([[.86,.95],[.6,.55],[.01,.3]],fire);this.g.add(G);}}
  machinery(base,r,inside,x0,x1,ya,yb,zz=1){for(let x=x0;x<x1;){const w=3.4+r()*r()*7,cx=x+w/2,z=zz+r()*5;let y=ya+r()*10;while(y<yb){const l=30+r()*110,y1=Math.min(y+l,yb),ok=q=>inside(cx+w/2+1,q,base)&&inside(Math.max(cx-w/2-.5,.1),q,base);let a0=y;while(a0<y1&&!ok(a0))a0+=3;let a1=y1;while(a1>a0&&!ok(a1))a1-=3;
      if(a1-a0>6&&ok((a0+a1)/2)){if(r()<.7)this.cyl(cx,a0,a1,w*.5,w*.5,z,r()<.75?'gun':'dark');else this.box(cx,(a0+a1)/2,w*.9,a1-a0,z-2,4.5,r()<.5?'iron':'dark',{bev:.6});if(r()<.5){const q=a0+(a1-a0)*r();this.cyl(cx,q-1.4,q+1.4,w*.5+.8,w*.5+.8,z,r()<.3?'gold':'gun');}}y=y1+1;}x+=w+.5;}}
  tube(pts,r,mat){for(const e of [1,-1])this.mesh(new THREE.TubeGeometry(new THREE.CatmullRomCurve3(pts.map(p=>new THREE.Vector3(e*p[0],-p[1],p[2]))),40,r,10),mat);}
  cyl(x,y0,y1,r0,r1,z,mat,s=1){for(const k of s?[1,-1]:[1]){const m=this.mesh(new THREE.CylinderGeometry(r0,r1,Math.abs(y1-y0),28),mat);m.position.set(k*x,-(y0+y1)/2,z);}}
  lathe(x,y,prof,z,mat,s=1){for(const k of s?[1,-1]:[1]){const g=new THREE.LatheGeometry(prof.map(v=>new THREE.Vector2(...v)),64);g.rotateX(Math.PI/2);const m=this.mesh(g,mat);m.position.set(k*x,-y,z);}}
  ball(x,y,r,z,mat,s=1){for(const k of s?[1,-1]:[1]){const m=this.mesh(new THREE.SphereGeometry(r,20,14),k<0&&mat==='navG'?'navR':mat);m.position.set(k*x,-y,z);}}
  turret(x,y,r,z,s=1){
    this.lathe(x,y,[[r*1.02,-4],[r*1.02,4],[r*.99,6],[r*.95,5]],z,'rubber',s);
    this.lathe(x,y,[[r*.97,3],[r*.95,6.8],[r*.76,6.8],[r*.74,5]],z,'gold',s);
    this.lathe(x,y,[[r*.745,6.4],[r*.735,7.2],[r*.71,7.2],[r*.7,1]],z,'silver',s);
    this.lathe(x,y,[[r*.71,1.5],[.01,1.5]],z,'well',s);
    for(let i=0;i<12;i++){const a=i*Math.PI/6;for(const k of s?[1,-1]:[1]){const c=Math.cos(a),e=Math.sin(a);if(0)this.poly([[-2.6,-.7],[2.6,-.7],[2.6,.7],[-2.6,.7]].map(([u,v])=>[k*x+c*(r*.92+u)-e*v,y+e*(r*.92+u)+c*v]),z+5,2.6,'studS',{bev:.4,rivets:0});this.stud(k*x+c*r*.92,y+e*r*.92,.9,z+6.6,'crack');if(0)this.stud(k*x+Math.cos(a+.26)*r*.8,y+Math.sin(a+.26)*r*.805,.9,z+6.4,'crack');}}
  }
  nozzle(x,y0,y1,r,z,tilt=0){for(const k of x?[1,-1]:[1]){const G=new THREE.Group(),L=y1-y0;G.position.set(k*x,-y0,z);G.rotation.x=tilt;
    const add=(prof,mat)=>{const m=this.mesh(new THREE.LatheGeometry(prof.map(v=>new THREE.Vector2(v[0]*r,-v[1]*L)),64),mat);this.g.remove(m);m.userData.noz=1;G.add(m);};
    add([[.7,-.25],[.74,-.05],[.74,.02],[.8,.03],[.8,.09],[.73,.1],[.73,.2],[.79,.21],[.79,.3],[.74,.31]],'gun');add([[.78,.32],[.84,.335],[.84,.36],[.87,.38],[.95,.72],[.95,.75]],'gun');
    add([[.93,.76],[.99,.775],[1.0,.79],[.97,.805]],'gold');add([[.94,.8],[.95,.87]],'dark');add([[.96,.865],[1.01,.88],[1.01,.9],[.97,.91]],'gold');add([[.97,.9],[1.02,.93],[1.02,.96]],'gun');add([[1.02,.96],[1.0,.99],[.95,1.0],[.9,1]],'dark');add([[.91,.985],[.895,1.01],[.87,.99],[.86,.95]],'gold');add([[.87,.96],[.62,.84],[.01,.74]],'fire');
    const at=(a,rr,t,w,l,h,mat)=>{const m=this.mesh(new THREE.BoxGeometry(w,l,h),mat);this.g.remove(m);m.position.set(Math.sin(a)*rr*r,-t*L,Math.cos(a)*rr*r);m.rotation.y=a;m.userData.noz=1;G.add(m);};
    for(let i=-5;i<=5;i++){at(i*.3,.875,.4,1.2,1.2,1.2,'studS');at(i*.3+.15,.945,.705,1.2,1.2,1.2,'studG');at(i*.27,.955,.835,1.2,5,1.6,'silver');}
    for(const a of [-.95,-.3,.3,.95])at(a,.77,.15,1.6,7,2,'crack');for(const a of [-.62,0,.62])at(a,.905,.55,.7,L*.33,1.2,'crack');this.g.add(G);}}
}

export const inside=(x,y,p)=>{let c=false;for(let i=0,j=p.length-1;i<p.length;j=i++)if((p[i][1]>y)!==(p[j][1]>y)&&x<(p[j][0]-p[i][0])*(y-p[i][1])/(p[j][1]-p[i][1])+p[i][0])c=!c;return c;};
// "x,y x,y ..." -> points
export const pts=s=>s.trim().split(/\s+/).map(t=>t.split(',').map(Number));
