from PIL import Image,ImageDraw,ImageFont
f=ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf',15)
# name: axis, unit scale (canvas px per hull unit), y range, half width
for n,ax,u,y0,y1,w in(('viper',512,1,180,845,222),('hornet',255.5,.5,48,975,240),('ironside',512,1,114,910,166),('sunlance',511.5,1,50,975,198)):
    a=Image.open(f'/home/user/docker-android/work/modart/{n}.webp').convert('RGBA');b=Image.new('RGB',a.size,(40,44,56));b.paste(a,(0,0),a)
    step=w;i=0;y=y0
    while y<y1:
        h=w;c=b.crop((ax-6*u,y*u,ax+w*u,(y+h)*u));s=1100/(w+6);c=c.resize((1100,int(h*s)),3);d=ImageDraw.Draw(c,'RGBA')
        for X in range(0,w+1,10):
            q=(X+6)*s;d.line([(q,0),(q,c.height)],fill=(255,255,255,70 if X%50 else 170));
            if X%20==0:d.text((q+2,2),str(X),fill=(0,255,255,255),font=f,stroke_width=2,stroke_fill=(0,0,0,255))
        for Y in range((y+9)//10*10,int(y+h)+1,10):
            q=(Y-y)*s;d.line([(0,q),(1100,q)],fill=(255,255,255,70 if Y%50 else 170))
            if Y%20==0:d.text((2,q+1),str(Y),fill=(255,255,0,255),font=f,stroke_width=2,stroke_fill=(0,0,0,255))
        c.save(f'g_{n}{i}.png');i+=1;y+=h
    print(n,i)
