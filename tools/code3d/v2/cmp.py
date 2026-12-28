from PIL import Image
a=Image.open('/home/user/docker-android/work/modart/raptor.webp').convert('RGBA');b=Image.open('raptor2.png');W=Image.new('RGB',(1100,960),(40,44,56))
for i,m in enumerate((a,b)):
    c=m.crop((240,30,784,990));W.paste(c,(i*552,0),c)
W.resize((1650,1440),3).save('cmp.png')
