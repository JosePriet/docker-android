from PIL import Image,ImageDraw,ImageFont
bg=(40,44,56);f=ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf',28)
P=Image.open('/home/user/docker-android/work/modart/raptor.webp').convert('RGBA');R2=Image.open('../v2/raptor2.png').convert('RGBA');T=Image.open('top.png').convert('RGBA')
W=Image.new('RGB',(1560,1060),bg);d=ImageDraw.Draw(W);box=(255,30,769,995)
for i,(t,m) in enumerate([('Painted original',P),('Round 2',R2),('Round 3',T)]):
    c=m.crop(box);W.paste(c,(5+i*520,75),c);d.text((130+i*520,24),t,fill='white',font=f)
W.save('sheet3.png')
z=Image.open('topbg.png').crop((560,500,1040,980)).resize((960,960),3);z.save('zoom3.png')
