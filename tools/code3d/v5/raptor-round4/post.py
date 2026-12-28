# tone map + bloom. post.py in.exr out.png [size]
import os,bpy,cv2,numpy as np,sys
def post(i,o,size=None,bg=None):
    im=bpy.data.images.load(os.path.abspath(i));w,h=im.size;a=np.empty(w*h*4,np.float32);im.pixels.foreach_get(a);bpy.data.images.remove(im);a=a.reshape(h,w,4)[::-1];al=np.clip(a[...,3:],0,1);x=np.maximum(a[...,:3],0);k=a.shape[0]/1024
    hot=np.clip(x-1.3,0,8);bl=sum(cv2.GaussianBlur(hot,(0,0),s*k)*w for s,w in((2,.22),(6,.16),(16,.10)));x=x+bl
    x=x*1.1;lum=x.max(2,keepdims=True);c=np.where(lum>.6,.6+.4*(1-np.exp(-(lum-.6)/.4)),lum);y=x*c/np.maximum(lum,1e-6);y=y+(np.clip(lum-1.6,0,6)/6)**.8*.8*(1-y)*np.array([1,.8,.35])
    y=np.where(y<=.0031308,12.92*y,1.055*np.clip(y,1e-6,1)**(1/2.4)-.055);y=np.clip(y,0,1)
    if bg is not None:y=y*al+np.array(bg)/255*(1-al);al=np.ones_like(al)
    r=np.dstack([y[...,::-1],al])
    if size and size!=r.shape[0]:p=np.dstack([r[...,:3]*r[...,3:],r[...,3:]]);p=cv2.resize(p,(size,size),interpolation=cv2.INTER_AREA);r=np.dstack([p[...,:3]/np.maximum(p[...,3:],1e-4),p[...,3:]])
    cv2.imwrite(o,(np.clip(r,0,1)*255+.5).astype(np.uint8))
if __name__=='__main__':post(sys.argv[1],sys.argv[2],int(sys.argv[3]) if len(sys.argv)>3 else None,(40,44,56) if len(sys.argv)>4 else None)
