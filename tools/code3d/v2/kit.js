// Traced-hull kit: real 3D meshes, exported as float buffers (normal+depth, position+id); shade.py paints them.
import * as THREE from 'three';
export const MAT={red:1,iron:2,gun:3,gold:4,well:5,silver:6,glow:7,fire:8,navR:9,navG:10,dark:11};
let part=0;
export function rng(s){return()=>{s=(s*1664525+1013904223)>>>0;return s/4294967296;};}
export class Kit{
  constructor(){this.g=new THREE.Group();part=0;}
  mesh(geo,mat){part++;const m=new THREE.Mesh(geo);m.userData={mat:MAT[mat],part};this.g.add(m);return m;}
  // polygon (hull coords, y down) -> chamfered solid; edges lying on x=0 get no chamfer so mirrored halves meet in a crease
  poly(p,z,h,mat,{bev=2,tx=0,ty=0,cx,cy}={}){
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
    const g=new THREE.BufferGeometry();g.setAttribute('position',new THREE.Float32BufferAttribute(P,3));g.computeVertexNormals();return this.mesh(g,mat);
  }
  sym(p,z,h,mat,o={}){this.poly(p,z,h,mat,o);this.poly(p.map(([x,y])=>[-x,y]),z,h,mat,{...o,tx:-(o.tx||0),cx:o.cx===undefined?undefined:-o.cx});}
  box(x,y,w,l,z,h,mat,{rot=0,bev=1.2,s=1}={}){const c=Math.cos(rot),d=Math.sin(rot);
    const p=[[-w/2,-l/2],[w/2,-l/2],[w/2,l/2],[-w/2,l/2]].map(([a,b])=>[x+a*c-b*d,y+a*d+b*c]);s?this.sym(p,z,h,mat,{bev}):this.poly(p,z,h,mat,{bev});}
  cyl(x,y0,y1,r0,r1,z,mat,s=1){for(const k of s?[1,-1]:[1]){const m=this.mesh(new THREE.CylinderGeometry(r0,r1,Math.abs(y1-y0),28),mat);m.position.set(k*x,-(y0+y1)/2,z);}}
  lathe(x,y,prof,z,mat,s=1){for(const k of s?[1,-1]:[1]){const g=new THREE.LatheGeometry(prof.map(v=>new THREE.Vector2(...v)),64);g.rotateX(Math.PI/2);const m=this.mesh(g,mat);m.position.set(k*x,-y,z);}}
  ball(x,y,r,z,mat,s=1){for(const k of s?[1,-1]:[1]){const m=this.mesh(new THREE.SphereGeometry(r,20,14),k<0&&mat==='navG'?'navR':mat);m.position.set(k*x,-y,z);}}
  turret(x,y,r,z,s=1){
    this.lathe(x,y,[[r*.99,-4],[r*.99,4],[r*.95,6],[r*.86,6]],z,'dark',s);
    this.lathe(x,y,[[r*.87,3],[r*.85,7.5],[r*.77,7.5],[r*.72,2]],z,'gold',s);
    this.lathe(x,y,[[r*.73,1.5],[.01,1.5]],z,'well',s);
    for(let i=0;i<12;i++){const a=i*Math.PI/6;for(const k of s?[1,-1]:[1])this.ball(k*x+Math.cos(a)*r*.92,y+Math.sin(a)*r*.92,1.5,z+6,'silver',0);}
  }
  nozzle(x,y0,y1,r,z,tilt=-.42){for(const k of x?[1,-1]:[1]){const G=new THREE.Group(),L=y1-y0;G.position.set(k*x,-y0,z);G.rotation.x=tilt;
    const add=(prof,mat)=>{const m=this.mesh(new THREE.LatheGeometry(prof.map(v=>new THREE.Vector2(v[0]*r,-v[1]*L)),64),mat);this.g.remove(m);G.add(m);};
    add([[.72,-.25],[.76,0],[.76,.2],[.8,.21],[.8,.3],[.74,.31]],'gun');add([[.8,.32],[.84,.34],[.93,.4],[.96,.78]],'gun');
    add([[.97,.76],[1.02,.79],[1.02,.84],[.97,.86]],'gold');add([[.94,.85],[.95,.92]],'dark');add([[.97,.91],[1.03,.94],[1.02,1],[.9,1.01],[.86,.96]],'gold');
    add([[.9,.99],[.8,.8]],'dark');add([[.84,.97],[.6,.84],[.01,.72]],'fire');this.g.add(G);}}
}
