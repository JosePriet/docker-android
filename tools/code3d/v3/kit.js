// Traced-hull kit: real 3D meshes, exported as float buffers (normal+depth, position+id); shade.py paints them.
import * as THREE from 'three';
export const MAT={red:1,iron:2,gun:3,gold:4,well:5,silver:6,glow:7,fire:8,navR:9,navG:10,dark:11,studS:12,studG:13,rubber:14,crack:15};
let part=0;
export function rng(s){return()=>{s=(s*1664525+1013904223)>>>0;return s/4294967296;};}
const STUD=new THREE.SphereGeometry(1,8,6);
export class Kit{
  constructor(){this.g=new THREE.Group();part=0;}
  mesh(geo,mat){part++;const m=new THREE.Mesh(geo);m.userData={mat:MAT[mat],part};this.g.add(m);return m;}
  // polygon (hull coords, y down) -> chamfered solid; edges lying on x=0 get no chamfer so mirrored halves meet in a crease
  poly(p,z,h,mat,{bev=2,tx=0,ty=0,cx,cy,box=0,rivets=(mat==='red'?11:mat==='iron'&&p.length<9?8:0)}={}){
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
  tube(pts,r,mat){for(const e of [1,-1])this.mesh(new THREE.TubeGeometry(new THREE.CatmullRomCurve3(pts.map(p=>new THREE.Vector3(e*p[0],-p[1],p[2]))),40,r,10),mat);}
  cyl(x,y0,y1,r0,r1,z,mat,s=1){for(const k of s?[1,-1]:[1]){const m=this.mesh(new THREE.CylinderGeometry(r0,r1,Math.abs(y1-y0),28),mat);m.position.set(k*x,-(y0+y1)/2,z);}}
  lathe(x,y,prof,z,mat,s=1){for(const k of s?[1,-1]:[1]){const g=new THREE.LatheGeometry(prof.map(v=>new THREE.Vector2(...v)),64);g.rotateX(Math.PI/2);const m=this.mesh(g,mat);m.position.set(k*x,-y,z);}}
  ball(x,y,r,z,mat,s=1){for(const k of s?[1,-1]:[1]){const m=this.mesh(new THREE.SphereGeometry(r,20,14),k<0&&mat==='navG'?'navR':mat);m.position.set(k*x,-y,z);}}
  turret(x,y,r,z,s=1){
    this.lathe(x,y,[[r*.99,-4],[r*.99,4],[r*.95,6],[r*.87,5]],z,'rubber',s);
    this.lathe(x,y,[[r*.875,3],[r*.865,6.6],[r*.745,6.6],[r*.74,5]],z,'gold',s);
    this.lathe(x,y,[[r*.745,6.4],[r*.735,7.2],[r*.71,7.2],[r*.7,1]],z,'silver',s);
    this.lathe(x,y,[[r*.71,1.5],[.01,1.5]],z,'well',s);
    for(let i=0;i<12;i++){const a=i*Math.PI/6;for(const k of s?[1,-1]:[1]){const c=Math.cos(a),e=Math.sin(a);this.poly([[-2.6,-.7],[2.6,-.7],[2.6,.7],[-2.6,.7]].map(([u,v])=>[k*x+c*(r*.92+u)-e*v,y+e*(r*.92+u)+c*v]),z+5,2.6,'studS',{bev:.4,rivets:0});this.stud(k*x+c*r*.92,y+e*r*.92,1.5,z+7.4,'silver');this.stud(k*x+Math.cos(a+.26)*r*.8,y+Math.sin(a+.26)*r*.805,.9,z+6.4,'crack');}}
  }
  nozzle(x,y0,y1,r,z,tilt=-.62){for(const k of x?[1,-1]:[1]){const G=new THREE.Group(),L=y1-y0;G.position.set(k*x,-y0,z);G.rotation.x=tilt;
    const add=(prof,mat)=>{const m=this.mesh(new THREE.LatheGeometry(prof.map(v=>new THREE.Vector2(v[0]*r,-v[1]*L)),64),mat);this.g.remove(m);m.userData.noz=1;G.add(m);};
    add([[.7,-.25],[.74,-.05],[.74,.02],[.8,.03],[.8,.09],[.73,.1],[.73,.2],[.79,.21],[.79,.3],[.74,.31]],'gun');add([[.78,.32],[.84,.335],[.84,.36],[.87,.38],[.95,.72],[.95,.75]],'gun');
    add([[.93,.76],[.99,.775],[1.0,.79],[.97,.805]],'gold');add([[.94,.8],[.95,.87]],'dark');add([[.96,.865],[1.01,.88],[1.01,.9],[.97,.91]],'gold');add([[.97,.9],[1.02,.93],[1.02,.96]],'gun');add([[1.02,.96],[1.0,.99],[.95,1.0],[.9,1]],'dark');add([[.91,.985],[.895,1.01],[.87,.99],[.86,.95]],'gold');add([[.87,.96],[.62,.84],[.01,.74]],'fire');
    const at=(a,rr,t,w,l,h,mat)=>{const m=this.mesh(new THREE.BoxGeometry(w,l,h),mat);this.g.remove(m);m.position.set(Math.sin(a)*rr*r,-t*L,Math.cos(a)*rr*r);m.rotation.y=a;m.userData.noz=1;G.add(m);};
    for(let i=-5;i<=5;i++){at(i*.3,.875,.4,1.2,1.2,1.2,'studS');at(i*.3+.15,.945,.705,1.2,1.2,1.2,'studG');at(i*.27,.955,.835,1.2,5,1.6,'silver');}
    for(const a of [-.95,-.3,.3,.95])at(a,.77,.15,1.6,7,2,'crack');for(const a of [-.62,0,.62])at(a,.905,.55,.7,L*.33,1.2,'crack');this.g.add(G);}}
}
