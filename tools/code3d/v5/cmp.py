import sys
from PIL import Image
n,t=sys.argv[1],sys.argv[2];a=Image.open(f'/home/user/docker-android/work/modart/{n}.webp').convert('RGBA');a=a.resize((1024,1024),3) if a.width<1024 else a
P=Image.new('RGB',(1024,1024),(40,44,56));P.paste(a,(0,0),a);R=Image.open(f'{n}_{t}.png').convert('RGB').resize((1024,1024),1);bb=a.getchannel('A').point(lambda v:255*(v>40)).getbbox();b=(bb[0]-14,max(0,bb[1]-14),bb[2]+14,min(1024,bb[3]+14))
s=1300/(b[3]-b[1]);w=int((b[2]-b[0])*s);W=Image.new('RGB',(w*2+10,1300));W.paste(P.crop(b).resize((w,1300),3),(0,0));W.paste(R.crop(b).resize((w,1300),3),(w+10,0));W.save(f'{n}_cmp.png')
