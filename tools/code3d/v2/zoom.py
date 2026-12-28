from PIL import Image
import sys
a=Image.open('/home/user/docker-android/work/modart/raptor.webp').convert('RGBA');b=Image.open(sys.argv[1] if len(sys.argv)>1 else 'raptor.png')
for n,(x,y) in enumerate([(505,130),(505,330),(505,530),(505,775)]):
    W=Image.new('RGB',(1640,816),(40,44,56))
    for i,m in enumerate((a,b)):
        c=m.crop((x,y,x+204,y+204)).resize((816,816),3) if 0 else m.crop((x,y,x+252,y+204)).resize((1008,816),3);c=c.crop((0,0,816,816));W.paste(c,(i*824,0),c)
    W.save(f'z{n}.png')
