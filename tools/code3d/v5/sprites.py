# final game sprites + additive glow masks -> work/modart (lossless WebP)
import sys,os;sys.path.insert(0,'.')
import bpy,numpy as np
from post import post
from PIL import Image
D='/home/user/sc50/work/modart/'
def exr(i):
    im=bpy.data.images.load(os.path.abspath(i));w,h=im.size;a=np.empty(w*h*4,np.float32);im.pixels.foreach_get(a);return a.reshape(h,w,4)[::-1]
W=Image.new('RGB',(5*400,1200),(20,20,25))
for n,s in enumerate(('viper','hornet','raptor','ironside','sunlance')):
    d='../r4a/' if s=='raptor' else './';pre=d+('' if s=='raptor' else s+'_');z=512 if s=='hornet' else 1024
    post(pre+'top.exr','t.png',z);im=Image.open('t.png').convert('RGBA');im.save(D+s+'.webp',lossless=True,quality=100,method=6,exact=True)
    bb=im.getchannel('A').point(lambda v:255*(v>40)).getbbox();print(s,im.size,bb,os.path.getsize(D+s+'.webp'));t=im.resize((400,400),1);W.paste(t,(n*400,0),t)
    if s=='viper':continue   # v50 has no viper masks
    a=exr(f'{d}{s}_emit.exr')[...,:3];m=a.max(2,keepdims=True);c=np.where(m>.05,a/np.maximum(m,1),0);c=np.where(c<=.0031308,12.92*c,1.055*np.clip(c,1e-6,1)**(1/2.4)-.055)
    g=Image.fromarray((np.clip(c,0,1)*255).astype(np.uint8)).resize((z,z),Image.BOX);g=np.array(g);cut=int(bb[1]+.78*(bb[3]-bb[1]))
    for j,(k,sl) in enumerate((('e',slice(0,cut)),('l',slice(cut,None)))):
        q=g.copy();q[sl]=0;Image.fromarray(np.dstack([q,np.full((z,z),255,np.uint8)])).save(f'{D}{s}_glow_{k}.webp',lossless=True,quality=100,method=6,exact=True);W.paste(Image.fromarray(q).resize((400,400),1),(n*400,400*(j+1)))
W.save('final_sheet.png')
