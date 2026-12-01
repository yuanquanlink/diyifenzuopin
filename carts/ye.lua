-- title:  night
-- script: lua
-- input:  gamepad

t=0
show=70
step=1
gap=28
px=64
py=104
lx=188
ly=90
lit=false
miss=false
missT=0
told=0
paused=false
wasA=false
ox=64
oy=104

function TIC()
 local dx,dy,near,far
 local body,cap,sx,arrow
 t=t+1
 if t==1 then trace("~boot") end
 if keyp(16) then
  paused=not paused
  if paused then
   trace("~pause")
  else
   trace("~go")
  end
 end
 if paused and t>=show then
  cls(0)
  print("II",112,64,12)
  return
 end
 if t<show then
  cls(t%16<8 and 0 or 15)
  rect(104,46,32,26,12)
  rect(116,34,8,14,4)
  return
 end

 -- if held(2) then px=px-step end
 -- if held(3) then px=px+step end
 -- if held(0) then py=py-step end
 -- if held(1) then py=py+step end

 if px<18 then px=18 end
 if px>224 then px=224 end
 if py<80 then py=80 end
 if py>116 then py=116 end

 dx=lx-px
 if dx<0 then dx=-dx end
 dy=ly-py
 if dy<0 then dy=-dy end
 near=dx<gap and dy<gap

 -- if tap(4) then
 --  if near then
 --   lit=true
 --  else
 --   miss=true
 --   missT=0
 --  end
 -- end

 far=dx+dy
 if far>64 then far=64 end

 arrow=key(58) or key(59)
 arrow=arrow or key(60)
 arrow=arrow or key(61)
 pad=peek(0xFF80)
 if pad%16>0 then arrow=true end
 sx=0
 if arrow and px==ox and py==oy then
  if t%8<4 then sx=2 else sx=-2 end
  if not wasA then
   trace("~stuck")
  end
  wasA=true
 else
  wasA=false
 end

 cls(0)
 rect(0,112,240,24,15)
 rect(0,108,240,4,14)
 body=9
 cap=14
 if lit then
  body=4
  cap=12
 elseif near and t%24<12 then
  cap=4
 end
 if lit then
  circ(lx+1,ly+8,16,4)
 end
 rect(lx-8,ly,18,26,body)
 rect(lx-3,ly-12,8,14,cap)
 if lit then
  print("OK",lx-6,ly-24,4)
 end
 circ(px+sx,py-16,5,12)
 rect(px+sx-4,py-10,8,12,3)
 if px==64 and py==104 then
  print("?",px-2,py-28,12)
 end
 rect(8,8,64,4,14)
 rect(8,8,64-far,4,lit and 4 or 11)

 if px~=ox or py~=oy then
  if t%8==0 then trace("~step") end
 end
 ox=px
 oy=py

 if miss then
  missT=missT+1
  if missT<48 then
   print("x",8,16,2)
  else
   miss=false
   missT=0
  end
 end
 if lit and told~=1 then
  told=1
  trace("~on")
 elseif miss and missT==1 then
  trace("~miss")
 elseif near and not lit then
  if told~=3 then
   told=3
   trace("~cold")
  end
 end
end
