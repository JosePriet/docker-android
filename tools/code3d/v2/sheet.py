from PIL import Image,ImageDraw,ImageFont
bg=(40,44,56);f=ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf',26)
P=Image.open('/home/user/docker-android/work/modart/raptor.webp').convert('RGBA');R=Image.open('raptor2.png');A=Image.open('ang.png');B1=Image.open('raptor.png')
W=Image.new('RGB',(2060,1060),bg);d=ImageDraw.Draw(W);box=(255,40,769,985)
for i,(t,m) in enumerate([('Painted original',P),('Round 1',B1),('Round 2 (code)',R)]):
    c=m.crop(box);W.paste(c,(10+i*510,70),c);d.text((40+i*510,20),t,fill='white',font=f)
c=A.crop(A.getbbox());c=c.resize((500,int(c.height*500/c.width)),3);W.paste(c,(1545,110),c);d.text((1560,20),'Round 2, angled',fill='white',font=f)
d.text((1560,600),'Small: painted / round 2',fill='white',font=f)
for i,m in enumerate((P,R)):
    s=m.crop(box).resize((150,276),1);W.paste(s,(1590+i*220,660),s)
W.save('sheet.png')
Z=Image.new('RGB',(1640,816*2+60),bg);d=ImageDraw.Draw(Z);d.text((20,14),'Painted, 4x zoom',fill='white',font=f);d.text((844,14),'Round 2, 4x zoom',fill='white',font=f)
Z.paste(Image.open('z1.png'),(0,60));Z.paste(Image.open('z3.png'),(0,60+816));Z.save('zoomsheet.png')
import base64,io,re
D='/tmp/claude-0/-home-user/e9f46e2a-42e6-5813-a43d-c3111f3e1c40/scratchpad/index.html';h=open(D).read()
def u(n):
    b=io.BytesIO();Image.open(n).save(b,'WEBP',quality=92,method=6);return 'data:image/webp;base64,'+base64.b64encode(b.getvalue()).decode()
i=h.index('<section><h2>Raptor rebuild');j=h.index('</section>',i)
h=h[:i]+'<section><h2>Raptor rebuild <span>round 2</span></h2><img alt="Raptor: painted original, round 1, round 2, and round 2 from another angle" src="'+u('sheet.png')+'"><h2 style="margin-top:20px">Up close</h2><img alt="4x zoom, painted left, round 2 right" src="'+u('zoomsheet.png')+'">'+h[j:]
open(D,'w').write(h)
