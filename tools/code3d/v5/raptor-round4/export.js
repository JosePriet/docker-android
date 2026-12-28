import * as THREE from 'three';import {raptor} from './raptor.js';const SHIPS={raptor};
window.geo=async name=>{const g=SHIPS[name]();g.updateMatrixWorld(true);const V=[],meta=[];let n=0;const v=new THREE.Vector3();
 g.traverse(m=>{if(!m.isMesh)return;const p=m.geometry.attributes.position,I=m.geometry.index,c=I?I.count:p.count;const f=m.matrixWorld.determinant()<0;
  for(let i=0;i<c;i++){v.fromBufferAttribute(p,I?I.getX(i):i).applyMatrix4(m.matrixWorld);V.push(v.x,v.y,v.z);}
  meta.push([m.userData.mat,m.userData.part,n,c,m.userData.poly||null,m.userData.box?1:0,m.userData.noz?1:0,m.geometry.type,m.userData.top||null]);n+=c;});
 await fetch('/save/'+name+'_v',{method:'POST',body:new Float32Array(V).buffer});await fetch('/save/'+name+'_m',{method:'POST',body:JSON.stringify(meta)});return {tris:n/3,parts:meta.length};};window.ready=1;
