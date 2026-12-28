import * as THREE from 'three';import {raptor} from './raptor.js';const SHIPS={raptor};
window.gbuf=async(name,S,pitch,yaw,tag)=>{const R=new THREE.WebGLRenderer();const T=new THREE.WebGLRenderTarget(S,S,{type:THREE.FloatType,minFilter:THREE.NearestFilter,magFilter:THREE.NearestFilter});
 const HM={value:new THREE.Matrix4()},PS={value:0};const root=new THREE.Group(),g=SHIPS[name]();g.position.y=512;root.add(g);const o=new THREE.Group();o.add(root);root.rotation.z=yaw;o.rotation.x=-pitch;const sc=new THREE.Scene();sc.add(o);
 g.traverse(m=>{if(m.isMesh)m.material=new THREE.RawShaderMaterial({glslVersion:THREE.GLSL3,side:THREE.DoubleSide,uniforms:{ps:PS,HM,id:{value:m.userData.mat+m.userData.part*16}},
  vertexShader:'in vec3 position,normal;uniform mat4 modelMatrix,viewMatrix,modelViewMatrix,projectionMatrix;uniform mat3 normalMatrix;uniform mat4 HM;out vec3 n,w,o;void main(){n=normalMatrix*normal;o=(HM*modelMatrix*vec4(position,1.)).xyz;w=(modelViewMatrix*vec4(position,1.)).xyz;gl_Position=projectionMatrix*vec4(w,1.);}',
  fragmentShader:'precision highp float;in vec3 n,w,o;uniform float id,ps;out vec4 A;void main(){vec3 k=normalize(n);if(k.z<0.)k=-k;A=ps<.5?vec4(k,w.z+1000.):vec4(o.xy,o.z,id);}'});});
 sc.updateMatrixWorld(true);HM.value.copy(g.matrixWorld).invert();const c=new THREE.OrthographicCamera(-512,512,512,-512,1,3000);c.position.z=1000;R.setRenderTarget(T);R.setClearColor(0,0);
 for(const i of [0,1]){PS.value=i;R.setRenderTarget(T);R.clear();R.render(sc,c);const d=new Float32Array(S*S*4);R.readRenderTargetPixels(T,0,0,S,S,d);await fetch('/save/'+tag+i,{method:'POST',body:d.buffer});}
 const e=R.getContext().getError();R.dispose();return {e,meshes:g.children.length};};window.ready=1;
