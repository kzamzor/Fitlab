local rows={"Glutes","Hips","Thighs","Calves","Bust size","Cleavage","Bust lift","Waist","Abdomen","Upper back width","Upper arms","Forearms"}
for _,name in ipairs({"Torso and arm bulk","Torso fullness","Waist and ab taper","Outer hip width","Glute roundness","Glute projection","Bust roundness","Bust fullness","Bust bounce","Glute bounce"}) do rows[#rows+1]=name end
local builds={
{"Natural",0,0,0,0,0,0,0,0,0,0,0,0},
{"Lean",-6,-4,-10,-6,0,0,0,-12,-12,-5,-4,-4},
{"Runner",8,5,10,14,0,0,0,-6,-10,5,4,2},
{"Athletic",16,10,18,12,5,0,3,-8,-14,9,10,6},
{"Power",22,12,28,20,8,2,4,4,-8,14,14,10},
{"Curvy",28,19,20,8,16,6,6,-10,-4,2,2,0},
{"Full",25,21,26,18,20,4,0,10,10,8,8,6},
{"Extra Curvy",42,30,30,12,30,10,8,-14,-4,3,4,2},
{"Pear",36,32,36,16,2,0,0,-8,0,0,0,0},
{"Strong Legs",20,12,34,32,4,0,2,-4,-8,6,8,4},
{"Soft Curves",20,15,16,6,12,2,-4,0,6,0,0,0},
{"Power Curves",38,28,40,26,22,6,4,-6,-8,12,12,8},
{"Extreme BBL",50,38,28,10,0,0,0,-12,-6,0,0,0,0,0,0,22,16,0,0,0}
}
local busts={{"Default",0,0,0},{"Subtle",8,0,4},{"Rounded",18,6,8},{"Full",28,6,4},{"Extra full",40,8,6},{"Reduced",-16,0,0},{"Lifted",10,2,26},{"Relaxed",12,-8,-12},
{"Petite lift",-12,2,14},{"Soft natural",14,-4,-4},{"Wide set",22,-20,2},{"Close set",20,22,6},
{"High round",26,10,20},{"Full relaxed",34,-8,-10},{"Full lift",38,12,18},{"High volume",50,6,2},{"Extreme fullness",50,14,18}}
for _,e in ipairs({{"Low profile",-80,0,0},{"Compact",-48,-6,6},{"Wide silhouette",34,-74,-8},{"Close contour",48,76,14},{"Sculpted",68,22,18},{"Ultra volume",92,12,8}}) do busts[#busts+1]=e end
local actor=1
local profiles={{rows=rows,builds=builds,busts=busts},{
rows={"Glutes","Hips","Thighs","Calves","Torso and arm bulk","Torso fullness","Waist and ab taper","Waist","Abdomen","Back width","Upper arms","Forearms"},
builds={
{"Natural",0,0,0,0,0,0,0,0,0,0,0,0},
{"Skinny",-12,-8,-14,-10,-14,-20,-6,-12,-12,-10,-8,-6},
{"Lean",-4,-4,-4,2,6,-14,10,-8,-10,2,2,2},
{"Swimmer",6,0,6,6,16,-8,12,-8,-6,18,6,4},
{"Athletic",10,4,12,10,20,-8,16,-4,-6,10,8,6},
{"Shredded",10,2,16,12,26,-20,36,-8,-10,14,10,8},
{"Fighter",12,4,18,14,24,-4,18,4,0,16,10,10},
{"Bodybuilder",20,6,28,20,38,-8,24,0,-6,22,16,12},
{"Powerlifter",24,12,32,24,34,14,6,14,10,22,14,12},
{"Bulky",20,12,22,16,20,22,0,16,14,16,12,8},
{"Dad Bod",8,6,8,4,2,20,-6,12,18,6,4,2},
{"Heavyweight",22,16,26,18,18,34,-8,20,24,16,10,8},
{"Extreme Bodybuilder",28,12,42,36,48,-6,16,6,-6,36,20,18}},
busts={{"Default",0,0,0},{"Lean",6,-14,10},{"Toned",12,-8,16},{"Defined",20,-14,30},{"Muscular",32,0,12},{"Stocky",20,18,0},{"Soft",0,18,-6},{"Heavy",8,30,-8}}
}}
for id,q in ipairs(profiles) do
local additions={
{"Very Slim",-20,-15,-24,-18,-12,-18,-6,-18,-20,-12,-16,-12},
{"Soft Heavy",16,20,20,12,10,18,-6,20,26,12,10,8},
{"Ultra Heavy",28,34,32,25,22,32,-10,32,40,25,18,14},
{"Broad & Bulky",20,16,34,26,26,0,10,6,0,28,20,18},
{"Extreme Skinny",-28,-22,-32,-25,-22,-12,0,-25,-28,-18,-18,-15},
{"Extreme Heavy",36,40,42,30,26,18,0,42,48,30,20,18}
}
for _,entry in ipairs(additions) do q.builds[#q.builds+1]=entry end
if id==1 then
q.busts[#q.busts+1]={"Minimal Volume",-28,0,0}
q.busts[#q.busts+1]={"Full & Wide",42,-14,2}
else
q.busts[#q.busts+1]={"Slim Torso",-24,-20,0}
q.busts[#q.busts+1]={"Heavy Torso",22,38,-8}
end
end
local show,original,gamepad,ps=false,false,false,false
local cursor,build,chest,edited=54,1,1,false
local v,owner={},nil
local controls={frame=0,axes={},mode=0,grace=0}
function controls.reader(name)
local stamps,values={},{}
local pad=name=="pad_is_down" or name=="pad_just_pressed"
local analog=name=="pad_axis"
return function(k)
if stamps[k]~=controls.frame then
values[k]=vise.input[name](k)
stamps[k]=controls.frame
if show and values[k] then
if analog then
if math.abs(values[k])>.38 and math.abs(values[k]-(controls.axes[k] or 0))>.08 then controls.motionFrame=controls.frame end
controls.axes[k]=values[k]
elseif pad then controls.padFrame=controls.frame
if name=="pad_just_pressed" then controls.edge=k end
elseif k~=16 and k~=17 then controls.keyFrame=controls.frame end
end
end
return values[k]
end
end
controls.held=controls.reader("pad_is_down")
controls.pad=controls.reader("pad_just_pressed")
controls.axis=controls.reader("pad_axis")
controls.key=controls.reader("is_key_down")
local press=controls.reader("just_pressed")
local function log(s) vise.log("[Character Atelier] "..s) end
local function preset(n,resetMotion)
build=n
chest=n==1 and 1 or 0
for i=1,#rows do if i<=20 or resetMotion or v[i]==nil then v[i]=builds[n][i+1] or 0 end end
edited=false
end
preset(1)
local function stepSlider(value,delta,minimum,maximum,jump)
if jump then return delta<0 and minimum or maximum end
if value>=maximum and delta>0 then return minimum end
if value<=minimum and delta<0 then return maximum end
return math.max(minimum,math.min(maximum,value+delta))
end
local function capFor(i,id)
if i==11 or i==12 then return 32 end
if i==3 or i==4 or i==2 or i==9 then return 64 end
if (id or actor)==1 then
if i==5 or i==6 then return 100 end
if i==7 then return 70 end
end
return 50
end
local store={saved={},pending={},timer=0}
function store.put(key,value)
if store.saved[key]==value then store.pending[key]=nil return end
local ok,wrote=pcall(vise.storage.set,key,value)
if ok and wrote then store.saved[key],store.pending[key]=value,nil
else store.pending[key]=value store.timer=1 end
end
function store.retry(dt)
if not next(store.pending) then return end
store.timer=store.timer-dt
if store.timer>0 then return end
for k,data in pairs(store.pending) do store.put(k,data) end
end
local function restore(id,raw)
local q=profiles[id]
local ok,s=pcall(vise.storage.get,"profile"..id)
if raw then ok,s=true,raw end
if not ok or type(s)~="string" or #s>150 or not s:match("^v2,") then return end
local fields={}
for part in s:sub(4):gmatch("[^,]+") do
if not part:match("^%-?%d+$") then return end
fields[#fields+1]=tonumber(part)
end
if #fields~=#q.rows+3 then return end
local b,c,e=fields[1],fields[2],fields[3]
if not q.builds[b] or (c~=0 and not q.busts[c]) or e>1 or e<0 then return end
local values={}
for i=1,#q.rows do
local n=fields[i+3]
if math.abs(n)>capFor(i,id) or (i>20 and n<0) then return end
values[i]=n
end
if not raw then store.saved["profile"..id]=s end
q.v,q.build,q.chest,q.edited=values,b,c,e==1
return true
end
local physNames={"Physique","All muscles","Body fat (whole body)","Abs","Pecs","Back","Waist muscle","Neck","Shoulders",
"Upper arms","Biceps","Triceps","Forearms","Hips","Glutes","Thighs","Calves"}
local mixes={{"Neutral",0,0},{"Lean",15,-35,15},{"Athletic",35,-20,15,5},
{"Defined",45,-40,35,10},{"Powerful",65,10,5,10},{"Bodybuilder",80,-25,15,15},
{"Heavy",20,55},{"Extreme",95,-35,5,5},
{"Extreme Bodybuilder",100,-70,100,100,100,-25,55,100,100,100,100,90,25,55,100,100},{"Extreme Weight",20,100,-25,-10,0,15,0,5,0,0,0,0,25,30,30,15}}
mixes[#mixes+1]={"Low Muscle",-50,-10,-20,-20}
mixes[#mixes+1]={"Wiry",-20,-45,10,0}
mixes[#mixes+1]={"Soft Build",-40,45,-15,-15}
mixes[#mixes+1]={"Ultra Heavy",-20,100,-25,-15,0,10,0,0,0,0,0,0,30,40,30,20}
mixes[#mixes+1]={"Super Bulky",100,35,75,100,100,55,80,100,100,100,95,60,65,100,100}
mixes[#mixes+1]={"Extreme Skinny",-85,-100}
mixes[#mixes+1]={"Extreme Heavy",-15,100}
controls.orders={}
function controls.order(list,ids)
local rank={}
assert(#list==#ids)
for i,k in ipairs(ids) do assert(list[k] and not rank[k]) rank[k]=i end
controls.orders[list]={ids,rank}
end
function controls.cycle(list,index,d)
local o=controls.orders[list]
return o[1][(o[2][index]-1+d)%#o[1]+1]
end
function controls.rank(list,index) return controls.orders[list][2][index] end
for id,set in ipairs({
{{"BBL",34,26,18,6,6,2,0,-12,-4,0,0,0},{"Slim Pear",16,18,12,4,-18,-4,2,-10,-6,-6,-4,-4},{"Athletic Curves",20,12,24,16,8,0,4,-6,-6,6,6,4},{"Hourglass",18,16,12,4,32,12,4,-16,-6,2,2,0},{"Full Figure",16,16,18,10,24,4,-6,8,10,2,6,4}},
{{"Distance Runner",-4,-4,2,10,-6,-10,8,-8,-10,-4,-6,-4},{"Swimmer Build",4,-2,6,8,16,-6,10,-8,-8,18,8,6},{"Rugby Build",16,10,22,16,20,10,0,10,6,18,12,10},{"V Taper",6,-4,10,6,22,-4,12,-12,-8,22,12,8},{"Stocky Build",12,12,18,12,10,16,-4,16,20,12,12,10}}
}) do for i,b in ipairs(set) do profiles[id].builds[19+i]=b end end
controls.order(profiles[1].builds,{18,14,2,21,1,3,4,11,22,5,10,23,6,9,20,13,8,12,17,24,7,15,16,19})
controls.order(profiles[2].builds,{18,14,2,3,20,1,4,21,5,6,23,7,8,22,17,13,11,9,24,10,12,15,16,19})
controls.order(profiles[1].busts,{20,21,18,6,9,1,2,7,8,10,3,12,11,13,4,14,22,15,5,19,23,16,17,24,25})
controls.order(profiles[2].busts,{9,1,2,3,4,5,6,7,8,10})
controls.order(mixes,{16,12,11,2,1,3,4,5,6,8,9,15,13,7,14,10,17})
local function physique(id,index)
local q={}
for i=1,17 do q[i]=i==1 and index or mixes[index][i] or 0 end
profiles[id].phys=q
end
local skin={ready=0,wait=0,choice={1,1},names={"Native","Smooth","Athletic","Six-Pack","Heavy","Ripped","Bodybuilder"}}
if vise.events and vise.events.on and vise.events.emit then
pcall(vise.events.on,"fitlab.skin.ready.v1",function(v)
if v==1 or v==2 then
if v==2 and not skin.dual then
skin.dual=true
skin.last=nil
if skin.job then skin.job.sent=false skin.ack=nil end
end
if skin.ready==0 then skin.wait=0 end
skin.ready=5
end
end)
end
skin.messages={[0]="Native skin selected",[1]="Waiting for torso lookup",[2]="Torso lookup / check visually",[3]="Unavailable on this build",[4]="Paused by Modmee",[6]="Torso lookup / Six-Pack fallback"}
skin.pending={}
function skin.count(id)
return id==1 and #skin.names or 5
end
function skin.browsed(id)
return skin.pending[id] or skin.choice[id]
end
function skin.browse(id,tier)
skin.pending[id]=tier
if not skin.job then skin.result=nil end
end
function skin.requestTier()
local j=skin.job
if j and j.id==actor then return j.nativeFirst and 1 or j.tier end
return skin.choice[actor]
end
function skin.select(i)
skin.result=nil
skin.pending[actor]=nil
skin.choice[actor]=i
store.put("surface"..actor,tostring(i))
end
if vise.events and vise.events.on then
pcall(vise.events.on,"fitlab.skin.status.v1",function(n)
if type(n)=="number" and n%1==0 then
local code=math.floor(n/10)
if code==actor*10+skin.requestTier() then
if skin.job and skin.job.sent and (n%10==7 or n%10==3 or n%10==4) then skin.ack=n%10 end
skin.status=n%10==2 and (skin.names[code%10].." / torso lookup matched") or skin.messages[n%10]
skin.age=0
end
end
end)
end
local function skinTick(dt,off)
if skin.ready<=0 then return end
if skin.openDelay then
skin.openDelay=skin.openDelay-dt
if skin.openDelay<=0 then skin.openDelay=nil end
end
if not skin.requested and not skin.openDelay and vise.events and ((show and cursor==48) or (skin.job and skin.job.background) or (not off and (skin.choice[1]>1 or skin.choice[2]>1))) then
local ok,accepted=pcall(vise.events.emit,"fitlab.skin.open.v1",1)
if ok and accepted~=false then skin.requested=true else skin.openDelay=.5 end
end
skin.age=(skin.age or 0)+dt
skin.ready=math.max(0,skin.ready-dt)
if skin.ready==0 then
skin.dual,skin.requested=nil,nil
skin.last,skin.status=nil,nil
if cursor==48 then cursor=47 framed=nil end
return
end
local i=skin.requestTier()
local code=off and 0 or (skin.pin and 100 or 0)+actor*10+i
if skin.dual and not skin.closing then
local tier=off and (original and 1 or skin.choice[actor]) or i
local l=actor==1 and tier or skin.choice[1]
local j=actor==2 and tier or skin.choice[2]
code=(skin.pin and 3000 or 1000)+actor*100+l*10+j
end
skin.wait=skin.wait-dt
if code~=skin.last then skin.status=nil end
if code~=skin.last or (code~=0 and skin.wait<=0) then
skin.wait,skin.last=skin.dual and 2 or 1,code
if not off and skin.job and skin.job.id==actor and (not skin.job.sent or (skin.job.background and not skin.ack)) and not skin.pin then
skin.job.sent=true
code=code+(skin.dual and 1000 or 200)
end
local ok,accepted=pcall(vise.events.emit,"fitlab.skin.select.v1",code)
if not ok or accepted==false then
if skin.job then skin.job.sent=false end
skin.wait,skin.status=.35,nil
end
end
end
local function changePhys(d,jump)
if cursor==48 then
skin.browse(actor,d==0 and 1 or (skin.browsed(actor)-1+d)%skin.count(actor)+1)
return
end
local i=cursor-30
local q=profiles[actor].phys
if i==1 then
physique(actor,d==0 and 1 or controls.cycle(mixes,q[1],d))
else
q[i]=d==0 and (mixes[q[1]][i] or 0) or stepSlider(q[i],d*5,-100,100,jump)
end
end
local function restorePhys(id,raw)
if not raw then physique(id,1) end
local ok,s=pcall(vise.storage.get,"physique"..id)
if raw then ok,s=true,raw end
if not ok or type(s)~="string" or #s>100 then return false end
local q={}
for part in s:gmatch("[^,]+") do
if not part:match("^%-?%d+$") or math.abs(tonumber(part))>100 then return false end
q[#q+1]=tonumber(part)
end
if #q~=17 or not mixes[q[1]] or table.concat(q,",")~=s then return false end
if not raw then store.saved["physique"..id]=s end
profiles[id].phys=q
return true
end
local loaded=restore(1)
for id=1,2 do
local ok,raw=pcall(vise.storage.get,"surface"..id)
if ok and type(raw)=="string" and raw:match("^[1-7]$") and tonumber(raw)<=skin.count(id) then
skin.choice[id]=tonumber(raw)
store.saved["surface"..id]=raw
loaded=true
end
end
for id=1,2 do if restorePhys(id) then loaded=true end end
if restore(2) then loaded=true end
if profiles[1].v then
local q=profiles[1]
v,build,chest,edited=q.v,q.build,q.chest,q.edited
end
local function save()
local s="v2,"..build..","..chest..","..(edited and 1 or 0)..","..table.concat(v,",")
store.put("profile"..actor,s)
store.put("physique"..actor,table.concat(profiles[actor].phys,","))
controls.remember(actor,v)
end

local function adjust(dir,jump)
if cursor==1 then preset(controls.cycle(builds,build,dir))
elseif cursor==2 then
chest=controls.cycle(busts,chest==0 and 1 or chest,dir)
for i=5,7 do v[i]=busts[chest][i-3] end
edited=true
else
local i=cursor-2
local cap=capFor(i)
v[i]=stepSlider(v[i],dir*2,i>20 and 0 or -cap,cap,jump)
edited=true
end
end
local function resetOne()
if cursor==1 then preset(1)
elseif cursor==2 then
chest=1
for i=5,7 do v[i]=0 end
edited=true
else
local i=cursor-2
local bust=busts[chest]
v[i]=(i>=5 and i<=7 and bust and bust[i-3]) or builds[build][i+1] or 0
edited=false
for k=1,math.min(20,#rows) do
if v[k]~=(builds[build][k+1] or 0) then edited=true break end
end
end
end
local last,age,serial,writeFailed="",0,0,false
local function output(i,v,actor)
local bulk=v[actor==1 and 13 or 5]
local taper=v[actor==1 and 15 or 7]
local n=v[i]
if i==10 then n=n+bulk*.48
elseif i==11 then n=n+bulk*.22
elseif i==12 then n=n+bulk*.14
elseif i==8 then n=n-taper*.52
elseif i==9 then n=n-taper*.72 end
local excess=math.max(0,v[1]-26)
local volume=math.min(34,v[1]-excess*.6)
if i==1 then n=volume
elseif i==2 then n=n+excess*.32
elseif actor==1 then
if i==16 then n=n+excess*.42
elseif i==17 then n=math.min(n,(36-volume)/.8)
elseif i==18 then n=math.min(n,(36-volume)/.75) end
end
local cap=capFor(i,actor)
return math.max(-cap,math.min(cap,math.floor(n+.5)))
end
local lastOff,lastAny=nil,false
local fields={}
local function strength(q,i)
local base=q[2]*.6
local trim=q[i]
return math.floor(base+trim*(1+(trim<0 and base or -base)/100)+.5)
end
function controls.pack(actor,v,off)
local any=false
for i=1,10 do
local n=off and 0 or output(i,v,actor)
any=any or n~=0
fields[i]=tostring(n)
end
fields[11]=tostring(actor)
for i=11,20 do
local n=(off or (actor==2 and i>12)) and 0 or output(i,v,actor)
fields[i+1]=tostring(n)
any=any or n~=0
end
local q=profiles[actor].phys
for i=1,15 do
local n=off and 0 or i==15 and q[3] or strength(q,i+3)
fields[21+i]=tostring(n)
any=any or n~=0
end
return table.concat(fields,",")..",",any
end
function controls.remember(id,values)
local data,any=controls.pack(id,values,false)
local key="recovery"..id
local old=store.saved[key]
if not old then
local ok,s=pcall(vise.storage.get,key)
if ok then old=s store.saved[key]=s end
end
if old or any or store.pending[key] then store.put(key,"FR"..id..":"..data.."1") end
end
for id,q in ipairs(profiles) do
if q.v then controls.remember(id,q.v) end
end
local function publish(dt,off,force,keepLease)
if not keepLease then skinTick(dt,off) end
age=age+dt
if not force and off==lastOff and not writeFailed and (not lastAny or age<3) then return end
if writeFailed and not force and age<.5 then return end
local packet=last
if force or off~=lastOff or writeFailed or last=="" then
local data,any=controls.pack(actor,v,off)
packet="CA3:"..data
lastOff,lastAny=off,any
if packet==last and not writeFailed and (not any or age<3) then return end
end
serial=serial+1
local live=packet..tostring(serial)
if vise.events and vise.events.emit then pcall(vise.events.emit,"fitlab.body.v1",live) end
local ok,wrote=pcall(vise.storage.set,"atelier",live)
age=0
if ok and wrote then
last=packet
writeFailed=false
else
if not writeFailed then log("VISE storage unavailable") end
writeFailed=true
end
end
local camera,framed,failed,rendering
local orbit,height,distance=0,0,2
local views={{0,0,3.35},{0,0.36,1.8},{math.pi,-0.08,1.75},{0.6,-0.1,2.1},{0.45,-0.30,1.86},{2.53,-0.65,1.78},
{0,0.38,1.7},{0,0.38,1.7},{0.8,0.38,1.7},{0,0.1,2.1},{1.0,0.1,2.1},{0,0.32,2.25},{0.77,0.38,1.94},{0.94,0.08,2.1}}

for i,k in ipairs({12,11,11,4,3,3,7,7,7,3}) do views[14+i]=views[k] end
local call = vise.native.call
local renderSig = "b,b,i32,b,b,i32->"
local pendingStop = false
local function stopCamera()
if not camera and not rendering then return end
pendingStop = true
if not vise.native.available() then return end
if rendering then
if not pcall(call,"CAMERA::RENDER_SCRIPT_CAMS",renderSig,false,false,0,true,false,0) then return end
rendering = nil
end
if camera then
pcall(call,"CAMERA::SET_CAM_ACTIVE","i32,b->",camera,false)
if not pcall(call,"CAMERA::DESTROY_CAM","i32,b->",camera,false) then return end
end
camera,framed,rendering,pendingStop = nil,nil,nil,false
end
local function limit(x,a,b) return math.max(a,math.min(b,x)) end
local function axis(k)
local v = controls.axis(k) or 0
return math.abs(v)>0.12 and v or 0
end
local function key(k) return controls.key(k) and 1 or 0 end
local inputs = {}
for _,k in ipairs({"ATTACK","ATTACK2","AIM","MELEE_ATTACK","JUMP","RELOAD","ENTER",
"MOVE_LR","MOVE_UD","LOOK_LR","LOOK_UD","MOVE_UP_ONLY","MOVE_DOWN_ONLY",
"MOVE_LEFT_ONLY","MOVE_RIGHT_ONLY","DUCK","COVER","SELECT_WEAPON",
"HUD_QUICK_SELECT_PREV_ITEM","HUD_QUICK_SELECT_NEXT_ITEM","SELECT_PREV_WEAPON","SELECT_NEXT_WEAPON",
"WEAPON_WHEEL","SELECT_WEAPON_WHEEL","SHOW_WEAPON_WHEEL","ITEM_WHEEL","SELECT_ITEM_WHEEL",
"DRAW_WEAPON","HOLSTER_WEAPON","TOGGLE_HOLSTER","SELECT_WEAPON_UNARMED",
"WEAPON_WHEEL_NEXT","WEAPON_WHEEL_PREV","FRONTEND_PAUSE","FRONTEND_PAUSE_ALTERNATE","MAP","FRONTEND_MAP"}) do
inputs[k] = vise.joaat("INPUT_"..k)
end
local menuActions = {
vise.joaat("INPUT_SHOW_SWITCH_CHARACTER"),vise.joaat("INPUT_SWITCH_CHARACTER"),vise.joaat("INPUT_PHONE_CAMERA"),
0x4CF871D0, -- phone
0x0F39B3D4, -- radar mode
0x972F8D1E, -- character wheel
0xE8342FF2, -- multiplayer info
0x580C4473, -- HUD special
0xF1301666, -- vehicle headlight
0xAC4BD4F1, -- wheel menu
0xD9D0E1C0, -- jump
0x8FFC75D6, -- sprint
0xCEFD9220, -- enter vehicle
0x07CE1E61, -- attack
0xF84FA74F, -- aim
0xB2F377E8, -- melee
0xE30CD707, -- reload
0xDE794E3E, -- cover
0xDB096B85, -- duck
0x06052D11, -- dive
0x7DCA9C75, -- talk
vise.joaat("INPUT_CONTEXT_Y"),vise.joaat("INPUT_FRONTEND_Y"),
0xB73BCA77, -- context
0xF19BE385, -- context secondary
0x9469BE68, -- draw weapon
0xCEE12B50, -- special ability
0xD0842EDF, -- next weapon
0xF78D7337, -- previous weapon
0x7F8D09B8, -- next camera
0x9959A6F0, -- look behind
0xF8982F00, -- lock-on
0xF63A17F9, 0x26A18F47, 0x09A92B8B, -- lock-on options
0xF6BB7378, 0x424BD2D2, -- interact
0xFEFAB9B4, -- vehicle exit
0x63A0D258, -- horn
0x65D24C98, -- handbrake
0x22E0F7E7, 0x9785CE13, -- radio
0x889A626F, -- vehicle weapon
0x4D8FB4C1, 0xFDA83190, -- move
}
do
local unique={}
local seen={}
for _,hash in ipairs(menuActions) do
if not seen[hash] then unique[#unique+1]=hash end
seen[hash]=true
end
for _,hash in pairs(inputs) do
if not seen[hash] then unique[#unique+1]=hash end
seen[hash]=true
end
menuActions=unique
end
inputs.secondary={inputs.FRONTEND_PAUSE,inputs.FRONTEND_PAUSE_ALTERNATE,inputs.MAP,inputs.FRONTEND_MAP,
vise.joaat("INPUT_CONTEXT_Y"),vise.joaat("INPUT_FRONTEND_Y"),
0xB73BCA77,0xF19BE385,0xCEFD9220,0xF6BB7378,0x424BD2D2}
for name in string.gmatch("GAME_MENU_UP GAME_MENU_DOWN GAME_MENU_LEFT GAME_MENU_RIGHT GAME_MENU_ACCEPT GAME_MENU_CANCEL GAME_MENU_OPTION GAME_MENU_TAB_LEFT GAME_MENU_TAB_RIGHT FRONTEND_UP FRONTEND_DOWN FRONTEND_LEFT FRONTEND_RIGHT FRONTEND_ACCEPT FRONTEND_CANCEL FRONTEND_X PHONE CELLPHONE_DOWN CELLPHONE_UP CELLPHONE_LEFT CELLPHONE_RIGHT CELLPHONE_CANCEL HUD_SPECIAL RADAR_MODE MULTIPLAYER_INFO CHARACTER_WHEEL OPEN_WHEEL_MENU","%S+") do
local hash=vise.joaat("INPUT_"..name)
menuActions[#menuActions+1]=hash
inputs.secondary[#inputs.secondary+1]=hash
end
-- Keep all menu, interaction and wheel guards on both input groups.
-- Only skip locomotion and combat when the player lock is confirmed.
do
local skip={}
for name in string.gmatch("ATTACK ATTACK2 AIM MELEE_ATTACK JUMP RELOAD MOVE_LR MOVE_UD LOOK_LR LOOK_UD MOVE_UP_ONLY MOVE_DOWN_ONLY MOVE_LEFT_ONLY MOVE_RIGHT_ONLY DUCK COVER","%S+") do
skip[inputs[name]]=true
end
for _,h in ipairs({0xD9D0E1C0,0x8FFC75D6,0x07CE1E61,0xF84FA74F,0xB2F377E8,0xE30CD707,0xDE794E3E,0xDB096B85,0x06052D11,0xCEE12B50,0xF8982F00,0xF63A17F9,0x26A18F47,0x09A92B8B,0x4D8FB4C1,0xFDA83190}) do skip[h]=true end
local all,locked,seen={},{},{}
for _,h in ipairs(inputs.secondary) do skip[h]=nil end
for _,h in ipairs(menuActions) do
if not seen[h] then
seen[h]=true
all[#all+1]=h
if not skip[h] then locked[#locked+1]=h end
end
end
menuActions,inputs.lockedActions=all,locked
end
local blockWarning=false
function inputs.guard(actions)
for i=1,#inputs.secondary do
call("PAD::DISABLE_CONTROL_ACTION","i32,u32,b->",2,inputs.secondary[i],true)
end
for i=1,#actions do
call("PAD::DISABLE_CONTROL_ACTION","i32,u32,b->",0,actions[i],true)
end
end
function controls.unlock()
if controls.locked and vise.native.available() then
local ok=pcall(call,"PLAYER::SET_PLAYER_CONTROL","i32,b,i32->",0,true,0)
if ok then controls.locked=nil end
end
end
local function guardMenu(npcEditor)
if not show then return end
if not controls.locked and (npcEditor or controls.key(40) or controls.key(38) or controls.key(37) or controls.key(39) or controls.key(9) or controls.key(13) or controls.key(46) or not gamepad) then
local ok,on=pcall(call,"PLAYER::IS_PLAYER_CONTROL_ON","i32->b",0)
if ok and on==true then controls.locked=pcall(call,"PLAYER::SET_PLAYER_CONTROL","i32,b,i32->",0,false,0) end
end
local actions=menuActions
if controls.locked then
local ok,on=pcall(call,"PLAYER::IS_PLAYER_CONTROL_ON","i32->b",0)
if ok and on==false then actions=inputs.lockedActions
elseif ok and on==true then controls.locked=nil end
end
if not blockWarning and pcall(inputs.guard,actions) then return end
for _,hash in ipairs(inputs.secondary) do
pcall(call,"PAD::DISABLE_CONTROL_ACTION","i32,u32,b->",2,hash,true)
end
for i,hash in ipairs(menuActions) do
local ok,err = pcall(call,"PAD::DISABLE_CONTROL_ACTION","i32,u32,b->",0,hash,true)
if not ok and not blockWarning then
blockWarning=true
log("Control guard failed: "..tostring(err))
end
end
end
local function wheel(k)
local ok,hit = pcall(call,"PAD::IS_CONTROL_JUST_PRESSED","i32,u32->b",0,inputs[k])
return ok and hit==true and 1 or 0
end
local function checkBlocked(player)
local a,cut = pcall(call,"ANIMSCENE::_IS_CUTSCENE_PLAYING","->b")
if a and cut==true then return true end
local b,vehicle = pcall(call,"PED::IS_PED_IN_ANY_VEHICLE","h,b,b,b->b",player,false,false,false)
if b and vehicle==true then return true end
local c,dead = pcall(call,"ENTITY::IS_ENTITY_DEAD","h->b",player)
return c and dead==true
end
local blockedNow=nil
local function blocked(p)
if blockedNow==nil then blockedNow=checkBlocked(p) end
return blockedNow
end
local camState={}
local function orbitTick(p,dt)
local resetView = (not controls.held("BACK") and not controls.held("LB") and controls.pad("RS")) or press(82)
if failed and not resetView then return end
failed = false
local x,y,z = call("ENTITY::GET_ENTITY_COORDS","h,b->v3",p,true)
local heading = call("ENTITY::GET_ENTITY_HEADING","h->f32",p)
if not z or not heading then error("Missing player transform") end
local frameKey=camState.npc and 1 or camState.dance and (cursor==55 or cursor==23 or cursor==24) and 1 or cursor
dt=limit(dt or .016,0,.06)
local scroll=camState.scroll or 0
local horizontal=axis("RX")+key(68)-key(65)
local vertical=axis("RY")+key(87)-key(83)
local zoom=axis("RT")-axis("LT")+key(187)-key(189)+key(107)-key(109)
if framed~=frameKey or resetView then
local target=views[frameKey] or views[1]
camState.ease=nil
if camera and framed and not resetView then
local delta=(target[1]-orbit+math.pi)%(2*math.pi)-math.pi
camState.ease={elapsed=0,a=orbit,h=height,d=distance,delta=delta,target=target}
else orbit,height,distance=target[1],target[2],target[3] end
framed=frameKey
end
local e=camState.ease
if e then
if math.abs(horizontal)+math.abs(vertical)+math.abs(zoom)>.04 or scroll~=0 then
camState.ease=nil
else
e.elapsed=e.elapsed+dt
local f=math.min(1,e.elapsed/.28)
f=f*f*(3-2*f)
orbit=e.a+e.delta*f
height=e.h+(e.target[2]-e.h)*f
distance=e.d+(e.target[3]-e.d)*f
if f>=1 then camState.ease=nil end
end
end
orbit=orbit+dt*2.35*horizontal
height=limit(height+dt*vertical,-.77,1)
distance=limit(distance-1.6*dt*zoom-.15*scroll,.85,4.4)
local a = heading + orbit
local cx,cy,cz = x-math.sin(a)*distance,y+math.cos(a)*distance,z+height
local yaw = (a % (2*math.pi))-math.pi
if not camera then
local c = call("CAMERA::CREATE_CAMERA_WITH_PARAMS","u32,v3,v3,f32,b,i32->i32",
vise.joaat("DEFAULT_SCRIPTED_CAMERA"),cx,cy,cz,0,0,yaw,39,false,2)
if not c or c==0 or c==-1 then error("Camera creation failed") end
camera=c
camState={}
call("CAMERA::SET_CAM_ACTIVE","i32,b->",c,true)
rendering=true
call("CAMERA::RENDER_SCRIPT_CAMS",renderSig,true,true,180,true,false,0)
else
local t=camState
t.checkIn=(t.checkIn or 0)-dt
local moving=t.x~=cx or t.y~=cy or t.z~=cz or t.yaw~=yaw
if moving or resetView or t.checkIn<=0 then
if not call("CAMERA::DOES_CAM_EXIST","i32->b",camera) then error("Camera lost") end
t.checkIn=.125
end
if t.x~=cx or t.y~=cy or t.z~=cz then
call("CAMERA::SET_CAM_COORD","i32,v3,b->",camera,cx,cy,cz,false)
t.x,t.y,t.z=cx,cy,cz
end
if t.yaw~=yaw then
call("CAMERA::SET_CAM_ROT","i32,v3,i32,b->",camera,0,0,yaw,2,false)
t.yaw=yaw
end
end
end

local previous,timer,neutral=0,0,false
local function heldDirection(k,v) return key(v)==1 or controls.held(k) end
local function readDirection(dt)
local held=heldDirection
local x,y=axis("LX"),axis("LY")

local d=0
if held("DPAD_UP",38) then d=-2
elseif held("DPAD_DOWN",40) then d=2
elseif held("DPAD_LEFT",37) then d=-1
elseif held("DPAD_RIGHT",39) then d=1
elseif math.abs(x)>0.34 and math.abs(x)>math.abs(y)*1.1 then d=x>0 and 1 or -1
elseif math.abs(y)>0.58 and math.abs(y)>math.abs(x)*1.1 then d=y>0 and -2 or 2 end
if d==0 then previous,timer,neutral=0,0,false return 0 end
if neutral then return 0 end
if d~=previous then previous,timer=d,0.36 return d end
timer=timer-dt
if timer>0 then return 0 end
timer=math.abs(d)==2 and 0.18 or (cursor<=2 and 0.29 or (0.15-0.09*math.abs(x)))
return d
end
local function player()
local ok,p=pcall(call,"PLAYER::PLAYER_PED_ID","->h")
if not ok or not vise.native.handle_valid(p) then return nil end
local okId,id=pcall(call,"PLAYER::_GET_PLAYER_CHARACTER_HASH","u32->u32",0)
id=okId and type(id)=="number" and id%4294967296 or 0
local got,m=pcall(call,"ENTITY::GET_ENTITY_MODEL","h->u64",p)
if not got or type(m)~="string" then return nil end
local model=m:upper()
if not model:match("^0X[%dA-F]+$") or #model>18 or model:match("^0X0+$") then return end
local lead=id==3495461279 and 1 or id==120274932 and 2 or 3
local lucia=model=="0X6B13B6B43F959856" or model=="0XA6B910D64A400959"
local jason=model=="0XFBF1DAE41545B75D" or model=="0XB7431D4F0C0A634F"
if controls.override and (controls.override.model~=model or controls.override.id~=lead) then controls.override=nil end
if show and press(113) and controls.toggleFrame~=controls.frame then
controls.toggleFrame=controls.frame
if controls.override then controls.override=nil else controls.override={model=model,id=lead} end
end
if not controls.override then
if lucia and lead==1 then return p,1 end
if jason and lead==2 then return p,2 end
if (lucia or jason) and lead==3 then return end
end
return p,lead,model
end
local fit={enabled=false,counts={},key="",levels={0,0,0,0,0,0},status="Off",timer=0}
local function fitClear()
if fit.list then
for _,r in ipairs(fit.list) do
if r.sent and vise.anim and vise.anim.pose then pcall(vise.anim.pose.clear,fit.ped,r.name) end
end
end

fit.batch=nil
if fit.list then fit.counts={} end
fit.list=nil
fit.phase=0
fit.wait=0
fit.retry=0
end
local function outfit(p)
local ok,id=pcall(call,"PED::_GET_EQUIPPED_OUTFIT_FOR_PED","h->u32",p)
return ok and type(id)=="number" and id>0 and id<4294967295 and ("fit1_"..tostring(id)) or ""
end
local sessionLevels={0,0,0,0,0,0}
do
local ok,raw=pcall(vise.storage.get,"fitEpoch1")
fit.epoch=ok and type(raw)=="string" and raw:match("^%d+$") and #raw<=9 and tonumber(raw) or 0
end
function fit.storageKey(key)
return fit.epoch==0 and key or key.."_e"..fit.epoch
end
local function flushFit()
if fit.saveKey then
store.put(fit.saveKey,fit.saveValue)
fit.saveKey,fit.saveValue=nil,nil
end
end
local function fitBind(p,key)
flushFit()
fitClear()
fit.key,fit.ped,fit.levels,fit.timer=key,p,{0,0,0,0,0,0},show and .15 or .35
fit.amounts=nil
fit.status="Off"

if p then log(key=="" and "No outfit ID. Using temporary fit." or "Outfit "..key) end
if key=="" then fit.levels=sessionLevels return end
key=fit.storageKey(key)
local ok,s=pcall(vise.storage.get,key)
if store.pending[key] then ok,s=true,store.pending[key] end
if ok and type(s)=="string" and (s:match("^%d+,%d+,%d+,%d+,%d+$") or s:match("^%d+,%d+,%d+,%d+,%d+,%d+$")) then
local a={}
for n in s:gmatch("%d+") do a[#a+1]=tonumber(n) end
for i,k in ipairs(a) do if k>(i==1 and 100 or 20) then return end end
a[6]=a[6] or 0
if not store.pending[key] then store.saved[key]=s end
fit.levels=a
end
end
function fit.enable(on)
if fit.enabled==on then return end
if not on then fitBind(nil,"") end
fit.enabled=on
fit.timer=0
end
local function fitChange(p,i,dir,jump)
if not fit.enabled then return end
local key=outfit(p)
if key~=fit.key or fit.ped~=p then fitBind(p,key) end
local a=fit.levels
fit.amounts,fit.batch=nil,nil
fit.retry=0
if i==0 then for j=1,6 do a[j]=0 end
else a[i]=dir==0 and 0 or stepSlider(a[i],dir*(i==1 and 10 or 1),0,i==1 and 100 or 20,jump) end
if key=="" then return end
fit.saveKey,fit.saveValue,fit.saveIn=fit.storageKey(key),table.concat(a,",",1,a[6]==0 and 5 or 6),.32
end
local function bone(p,name)
local ok,n=pcall(call,"ENTITY::GET_ENTITY_BONE_INDEX_BY_NAME","h,u32->i32",p,vise.joaat(name))
if ok and type(n)=="number" and n>0 and n<65535 then return n end
end
local function point(p,i)
local ok,x,y,z=pcall(call,"ENTITY::GET_WORLD_POSITION_OF_ENTITY_BONE","h,i32->v3",p,i)
if ok and type(x)=="number" and type(y)=="number" and type(z)=="number" then return x,y,z end
end
local function radius(p,r)
local x,y,z=point(p,r.index)
local a,b,c=point(p,r.anchor)
if x and a then
local d=math.sqrt((x-a)^2+(y-b)^2+(z-c)^2)
if d>0.02 and d<0.55 then return d end
end
end
local function scanFit(p)
local list={}
local function ring(group,parent,prefix,suffixes)
local anchor=bone(p,parent)
if not anchor then return end
for suffix in suffixes:gmatch("%S+") do
local name=prefix..suffix
local index=bone(p,name)
if index and index~=anchor then
list[#list+1]={index=index,anchor=anchor,name=name,group=group,samples={},
rear=(suffix=="cb" and (prefix:find("thighbutt_",1,true) or prefix:find("thigh01_",1,true))) or (parent=="skel_spine1" or parent=="skel_pelvis") and
(suffix=="cb" or suffix=="lb" or suffix=="rb")}
end
end
end
ring(2,"skel_spine4","gm_u01_c_spine4_","cf lf rf")
ring(2,"skel_spine5","gm_u01_c_spine5_","cf lf rf")
ring(3,"skel_spine1","gm_u01_c_spine1_","cf lf rf l r cb lb rb")
ring(4,"skel_pelvis","gm_l01_c_pelvis_","cb lb rb l r")
for _,side in ipairs({"l","r"}) do
local thigh="skel_"..side.."_thigh"
local prefix="gm_l01_"..side.."_thigh"
ring(4,thigh,prefix.."butt_","cb")
ring(4,thigh,"gm_u01_"..side.."_thigh01_","cb")
for _,k in ipairs({"01","02"}) do ring(5,thigh,prefix..k.."_","cb cf o") end
end
return list
end
local function fitAmounts()
if fit.amounts then return fit.amounts end
local a=fit.levels
local function pos(i) return math.max(0,output(i,v,actor)) end
local q=profiles[1].phys
local function extra(i) return math.max(0,strength(q,i)) end
local fat=math.max(0,q[3])
local function mm(i,n) return math.min(20,a[i]+a[1]*n/100)*0.001 end
fit.amounts={0,mm(2,.24*pos(5)+.12*pos(19)+.1*pos(20)+.04*extra(5)),
mm(3,.14*pos(8)+.12*pos(9)+.09*pos(14)+.04*fat+.02*extra(7)),
mm(4,.25*pos(1)+.09*pos(2)+.09*pos(16)+.1*pos(17)+.14*pos(18)+.03*extra(15)+.02*extra(14)),
mm(5,.22*pos(3)+.04*pos(1)+.04*extra(16)),
mm(6,.10*pos(1)+.05*pos(2)+.05*pos(18)+.02*extra(15)+.02*fat)}
return fit.amounts
end
local probes={{1,0},{-1,0},{0,1},{0,-1},{0,-1},{0,1},{-1,0},{1,0}}
local function direction(t)
for i=1,8 do if not t[i] then return end end
local y,z=(t[1]-t[2])/.008,(t[3]-t[4])/.008
local b,c=(t[8]-t[7])/.008,(t[6]-t[5])/.008
if math.abs(y-b)>.28 or math.abs(z-c)>.28 then return end
y,z=(y+b)/2,(z+c)/2
local n=math.sqrt(y*y+z*z)
if n>.48 and n<1.17 then return y/n,z/n end
end
local function fitTick(p,dt,off)
if not p or actor~=1 then
if fit.ped then fitBind(nil,"") end
return
end
fit.timer=fit.timer-dt
if fit.ped~=p or fit.timer<=0 then
fit.timer=show and .15 or (fit.list and .35 or .5)
local key=outfit(p)
if fit.ped~=p or key~=fit.key then fitBind(p,key) end
end
local m=fitAmounts()
if not off and not fit.list and math.max(m[2],m[3],m[4],m[5],m[6])==0 then
fit.status="Idle"
return
end
if off or math.max(m[2],m[3],m[4],m[5],m[6])==0 or blocked(p) then
fitClear()
fit.status=off and "Paused" or "Idle"
return
end
if not (vise.anim and vise.anim.pose and vise.anim.pose.set_many) then fitClear() fit.status="Playback unavailable" return end
if fit.batch then
fit.refresh=fit.refresh-dt
if fit.refresh>.002 then return end
local ok,done=pcall(vise.anim.pose.set_many,p,fit.batch,fit.options)
if ok and done then fit.refresh=.045 return end
fitClear()
fit.status="Fit lost. Press retry"
fit.retry=math.huge
return
end
if fit.retry>0 then fit.retry=fit.retry-dt return end
if fit.phase<9 and not show then if fit.list then fitClear() end fit.status="Open to calibrate" return end
if not fit.list then
fit.list=scanFit(p)
if #fit.list==0 then fitClear() fit.status="No garment bones found" fit.retry=math.huge return end
end
if fit.phase<9 then
if fit.wait>=3 then
for _,r in ipairs(fit.list) do r.samples[fit.phase]=radius(p,r) end
fit.wait=0
end
if fit.wait==0 then fit.phase=fit.phase+1 end
fit.wait=fit.wait+1
end
local probe=probes[fit.phase]
local batch={}
for _,r in ipairs(fit.list) do
local y,z
if probe then y,z=.004*probe[1],.004*probe[2]
else
if not r.checked then
r.y,r.z=direction(r.samples)
r.checked=true
if r.y then
fit.counts[r.group]=(fit.counts[r.group] or 0)+1
if r.rear then fit.counts[6]=(fit.counts[6] or 0)+1 end
end
end
local gap=math.min(.020,m[r.group]+(r.rear and m[6] or 0))
if r.y and gap>0 then y,z=r.y*gap,r.z*gap end
end
if y then
batch[#batch+1]={bone=r.name,pos={x=0,y=y,z=z}}
r.sent=true
elseif r.sent and vise.anim and vise.anim.pose then pcall(vise.anim.pose.clear,p,r.name) r.sent=false end
end
if #batch>0 then
local ok,done=pcall(vise.anim.pose.set_many,p,batch,{ttl=100,additive=true,weight=1})
if ok and done then
if not probe then
fit.batch,fit.refresh=batch,.045
fit.options={ttl=100,additive=true,weight=1}
end
fit.status=probe and "Calibrating" or (#batch.." responsive bones")
return
end
end
fitClear()
fit.status="No stable fit"
log("No stable fit for active region")
fit.retry=math.huge
end

for i,index in ipairs({1,7,10,3,5}) do views[24+i]=views[index] end
views[30]={math.pi,0.04,1.52}
for i,k in ipairs({1,1,1,10,7,12,10,7,13,13,13,13,14,4,3,5,6}) do views[30+i]=views[k] end
views[48]=views[10]
for i=49,55 do views[i]=views[1] end
views[36]={math.pi,0.32,2.1}
views[38]={0.6,0.55,1.65}
local demo={status="Ready"}
demo.groups={"Club","Club leans","Slow dance","Techno","Hands up","Rock","Fitness & cheer","Pole dance","Pole poses","Experimental Club"}
demo.savedClips={}
demo.clips={
{"Club A","dance@twerk@female_a"},
{"Club B","dance@twerk@female_b"},
{"Stage lean A","dance@twerk@female_a","stage"},
{"Stage lean B","dance@twerk@female_b","stage"},
{"Booth A","dance@twerk@female_a","booth"},
{"Booth B","dance@twerk@female_b","booth"},
{"Railing A","dance@twerk@female_a","railing"},
{"Railing B","dance@twerk@female_b","railing"},
{"Dancer idle A","dance@sexy@waiting@dancer@female_a"},
{"Dancer idle B","dance@sexy@waiting@dancer@female_b"},
{"Dancer idle C","dance@sexy@waiting@dancer@female_c"},
{"Groove low","dance@techno@sexy@low@female_a"},
{"Techno high","dance@techno@high@female_a"},
{"Techno max","dance@techno@max@female_a"},
{"Groove high","dance@techno@sexy@high@female_a"},
{"Groove max","dance@techno@sexy@max@female_a"},
{"Hands up low","dance@techno@handsinair@low@female_a"},
{"Hands up mid","dance@techno@handsinair@med@female_a"},
{"Hands up high","dance@techno@handsinair@high@female_a"},
{"Hands up max","dance@techno@handsinair@max@female_a"},
{"Rock high","dance@rock@high@female_a"},
{"Rock max","dance@rock@max@female_a"},
{"Rock sway high","dance@rock@sexy@high@female_a"},
{"Rock sway max","dance@rock@sexy@max@female_a"},
{"Cheer A","cheer@female_a"},
{"Cheer B","cheer@female_b"},
{"Squats","squats@male_a"},
{"Stretch","stretch@female_a"},
{"Pole front","ambient@scenarios@prop@stripperpole@front@dance@twerk@dancer@female_a@average@base",nil,"base"},
{"Pole back","ambient@scenarios@prop@stripperpole@onback@dance@twerk@dancer@female_a@average@base",nil,"base"},
{"Delights A","scripted@non_interactive_events@club@delights@pole_dancer@clockwise",nil,"base_idle_01_ped_00"},
{"Delights B","scripted@non_interactive_events@club@delights@pole_dancer@clockwise",nil,"base_idle_02_ped_00"},
{"C high","scripted@businesses@strip_club@joh@pole_dancer@pose_c_and_d",nil,"c_high_idle_01_ped_00"},
{"D high","scripted@businesses@strip_club@joh@pole_dancer@pose_c_and_d",nil,"d_high_idle_02_ped_00"},
{"E low","scripted@businesses@strip_club@joh@pole_dancer@pose_e_and_f",nil,"e_low_idle_01_ped_00"},
{"F low","scripted@businesses@strip_club@joh@pole_dancer@pose_e_and_f",nil,"f_low_idle_02_ped_00"},
{"Showoff A","scripted@non_interactive_events@ped_twerk@showoff_twerk_group",nil,"loop_1m_2f_ped_01"},
{"Showoff B","scripted@non_interactive_events@ped_twerk@showoff_twerk_group",nil,"loop_1m_2f_ped_02"},
{"Delights front","scripted@non_interactive_events@club@delights@private_dance@dancer_private_dance",nil,"loop_front_2f_ped_00"},
{"Delights rear","scripted@non_interactive_events@club@delights@private_dance@dancer_private_dance",nil,"loop_rear_2f_ped_00"}}
for index,entry in ipairs(demo.clips) do
local prefix=entry[3] and ("lean@"..entry[3].."@") or "stand@"
if entry[4] then entry.tip="Experimental / no pole placed"
else entry[2]="ambient@scenarios@"..prefix..entry[2].."@average@base" end
entry.group=math.floor((index-1)/4)+1
entry.label="ANIMATION   "..((index-1)%4+1).."/4"
entry.heading="CATEGORY   "..entry.group.."/"..#demo.groups
entry.groupText="< "..demo.groups[entry.group].." >"
entry.clipText="< "..entry[1].." >"
if entry.group==10 then entry.tip="Experimental / single performer track" end
if entry[3] then entry.tip="May need a "..entry[3].." to lean on" end
end
demo.choice,demo.speed=1,100
camState.dance=true
function demo.playDance(p)
local api=vise.anim
if not (api and api.play and api.stop and api.is_playing) then demo.status="Playback unavailable" return end
local entry=demo.clips[demo.choice]
local dict,clip=entry[2],entry[4] or "base"
local ok,x,y,z=pcall(call,"ENTITY::GET_ENTITY_COORDS","h,b->v3",p,true)
if not ok or type(x)~="number" or type(y)~="number" or type(z)~="number" then demo.status="Position unavailable" return end
local checked,busy=pcall(api.is_playing,p,dict,clip)
if not checked or busy~=false then demo.status=busy==true and "Already playing" or "Playback unavailable" return end
local sent,result=pcall(api.play,p,dict,clip,{loop=true,rate=demo.speed/100,blend_in=.45,blend_out=.3,timeout=4,upper_body=false,secondary=false})
local status=type(result)=="table" and result.status
if not sent or result==false or status=="unavailable" or status=="failed" then demo.status="Clip unavailable" return end
demo.live={p=p,speed=demo.speed,dict=dict,clip=clip,api=api,time=0,nextCheck=0,x=x,y=y,z=z}
demo.status="Waiting for playback"
end
function demo.checkDance(s,dt)
s.time=s.time+dt
if s.time<s.nextCheck then return end
s.nextCheck=s.time+.1
local x,y,z=call("ENTITY::GET_ENTITY_COORDS","h,b->v3",s.p,true)
if not z or math.abs(x-s.x)>2 or math.abs(y-s.y)>2 or math.abs(z-s.z)>2 then return demo.stop("Stopped / character moved") end
if s.api.is_playing(s.p,s.dict,s.clip)==true then
if not s.started then s.started=true s.time=0 s.nextCheck=.1 demo.status="Playing  /  "..demo.clips[demo.choice][1] end
elseif s.started then demo.stop("Playback ended")
elseif s.time>=4 then demo.stop("Clip unavailable / try another") end
end

function demo.stop(reason)
local s=demo.live
demo.live=nil
demo.status=reason or "Ready"
if s and s.dict then
local ok,done=pcall(s.api.stop,s.p,s.dict,s.clip,.3)
if not ok or done==false then demo.status="Stop unconfirmed" end
end
end

local category={1,1,1,5,4,2,2,3,6,1}
local pages={{10,1,2,3,6,7,5,4,9},{10,1,2,6,7,9},{10,1,2,3,6,7,8,5,4,9},{10,1,2,6,7,8,9}}
local firstRow={1,7,15,55,25,31,40,48,49,54}
local finalRow={6,14,22,24,30,39,47,48,53,54}
local function page()
if cursor==55 then return 4 end
if cursor==54 then return 10 end
if cursor>=49 then return 9 end
if cursor==48 then return 8 end
if cursor>=40 then return 7 end
if cursor>=31 then return 6 end
if cursor<=6 then return 1 end
if cursor<=14 then return 2 end
if cursor<=22 then return 3 end
if cursor<=24 then return 4 end
return 5
end

local function currentPage()
local order=pages[actor+(skin.ready>0 and 2 or 0)]
local tab=page()
for i,k in ipairs(order) do if tab==k then return order,i end end
return order,1
end
local function turnPage(dir)
local order,index=currentPage()
local dest=order[(index-1+dir)%#order+1]
cursor=dir==1 and firstRow[dest] or finalRow[dest]
end

local tryOn={saved={},notice="",timer=0}
for i=1,2 do
local ok,raw=pcall(vise.storage.get,"fittingLook"..i)
if ok and type(raw)=="string" and raw:match("^%d+$") then
local id=tonumber(raw)
if id and id>0 and id<4294967295 then tryOn.saved[i]=id end
end
end
local function note(msg)
tryOn.notice,tryOn.timer=msg,3
log(msg)
end
local function outfitId(p)
local n=tonumber(outfit(p):sub(6))
if n and n>0 and n<4294967295 and n%1==0 then return n end
end
local function wear(p,id)
local ok,accepted=pcall(call,"PED::_SET_PRESET_OUTFIT_FOR_PED","h,u32->b",p,id)
if ok and accepted==true then
fitClear()
fit.timer=0
return true
end
return false
end
local function restoreLook()
local t=tryOn.active
if not t then return true end
if not vise.native.handle_valid(t.p) then
note("Original outfit unavailable")
tryOn.active=nil
return false
end
local now=outfitId(t.p)
if now and now~=t.target and now~=t.old then
tryOn.active=nil
note("Kept new outfit")
return true
end
if wear(t.p,t.old) then
tryOn.active=nil
note("Original outfit requested")
return true
end
note("Restore failed. Retry on Body")
return false
end
local function changeLook(p,remember)
if tryOn.active then
if remember then note("Restore your outfit before saving") else restoreLook() end
return
end
local now=outfitId(p)
if not now then note("Preview requires a preset outfit") return end
if remember then
tryOn.saved[actor]=now
local ok,wrote=pcall(vise.storage.set,"fittingLook"..actor,tostring(now))
note(ok and wrote and "Fitting look saved" or "Save failed. Session only")
return
end
local id=tryOn.saved[actor]
if not id then note("Save a fitted look first") return end
if id==now then note("Already wearing fitting look") return end
if not wear(p,id) then note("Outfit change refused") return end
tryOn.active={p=p,old=now,target=id,age=0}
note("Fitting look requested")
end
local function updateLook(p,dt)
tryOn.timer=math.max(0,tryOn.timer-dt)
local t=tryOn.active
if not t then return end
if not show or t.p~=p then
if not t.tried then t.tried=true restoreLook() end
return
end
t.tried=false
t.age=t.age+dt
if t.age>1.5 and not t.checked then
t.checked=true
if outfitId(p)~=t.target then note("Preview unconfirmed. Restore on Body") end
end
end

local started=loaded or false
local function switch(id)
local old=profiles[actor]
old.v,old.build,old.chest,old.edited=v,build,chest,edited
actor=id
local q=profiles[id]
rows,builds,busts=q.rows,q.builds,q.busts
cursor=1
v=q.v or {}
if q.v then build,chest,edited=q.build,q.chest,q.edited else preset(1) end

end
local unavailable=false
local forcePublish=false
local function focusPresets()
cursor=1
original=false
previous,timer,neutral=0,0,true
framed=nil
end
local idleTime,saveDelay=0,nil
local function flush()
if saveDelay then save() saveDelay=nil end
end
local vice={time=0,progress=0,help=false,resetUntil=0,scale=1,opacity=.98,openKey=75}
do
local ok,raw=pcall(vise.storage.get,"vice_ui")
if ok and type(raw)=="string" then
local a,b,c=raw:match("^(%d+),(%d+),(%d+)$")
vice.scale=limit((tonumber(a) or 100)/100,.75,1.12)
vice.opacity=limit((tonumber(b) or 98)/100,.65,1)
local k=tonumber(c)
if k and k>=65 and k<=90 then vice.openKey=k end
end
end
vice.shareKit={alpha="0123456789ABCDEFGHIJKLMNOPQRSTUV",names="ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789 -",actions={"Rename","Show share code","Import code"}}
do
local kit=vice.shareKit
kit.titles={list="MANAGE PRESET",name="RENAME",code="ENTER CODE",export="SHARE CODE",confirm="IMPORT PRESET"}
function kit.lines(m,s)
if m.last==s then return end
m.last,m.lines=s,{}
for i=1,#s,20 do m.lines[#m.lines+1]=(s:sub(i,i+19):gsub("(%w%w%w%w%w)","  %1")) end
end
local function pack(n)
if n<0 or n>31 then error("Invalid symbol") end
return kit.alpha:sub(n+1,n+1)
end
local function triplet(n)
return pack(math.floor(n/1024))..pack(math.floor(n/32)%32)..pack(n%32)
end
local function seal(s)
local n=17
for i=1,#s do n=(n*131+s:byte(i))%32749 end
return s..triplet(n)
end
local function bases(id,b,c,e,m,t)
local q=profiles[id]
if not q.builds[b] or (c~=0 and not q.busts[c]) or not mixes[m] or t>skin.count(id) then return end
local body={b,c,e}
for i=1,#q.rows do body[i+3]=q.builds[b][i+1] or 0 end
local phys={m}
for i=2,17 do phys[i]=mixes[m][i] or 0 end
return body,phys
end
local function valid(i,n,rowsCount,id)
if i>rowsCount then return n>=-100 and n<=100 end
return math.abs(n)<=capFor(i,id) and (i<=20 or n>=0)
end
function kit.cap(i)
if i<=6 then return 12 end
if i==15 then return 70 end
if i==14 or i>=19 then return 100 end
return 50
end
function kit.extra(v)
local last=6
for i=7,#v do if v[i]~=0 then last=33 break end end
if last==6 then return "" end
local parts={}
for i=7,33 do parts[i-6]=string.format("%02X",v[i]+100) end
return table.concat(parts)
end
function kit.npcValues(s)
if type(s)~="string" or #s>164 then return end
local values={}
for part in s:gmatch("[^,]+") do
local x=tonumber(part)
if not x or x%1~=0 or math.abs(x)>kit.cap(#values+1) then return end
values[#values+1]=x
end
if (#values==6 or #values==33) and table.concat(values,",")==s then return values end
end
local function modelTag(m)
return string.rep("0",18-#m)..m:sub(3)
end
function kit.decode(s,id,model)
if s:sub(1,3)=="F1N" then
if not model then return nil,"Switch to the matching NPC first" end
if (#s~=28 and #s~=82) or not s:match("^F1N[0-9A-V]+$") or seal(s:sub(1,-4))~=s then return nil,"Invalid NPC code" end
if s:sub(4,19)~=modelTag(model) then return nil,"Different NPC model / "..s:sub(12,19) end
local values={}
for i=20,25 do
local x=kit.alpha:find(s:sub(i,i),1,true)-13
if math.abs(x)>12 then return nil,"Invalid NPC scale" end
values[#values+1]=x
end
if #s==82 then
for pos=26,78,2 do
local x=tonumber(s:sub(pos,pos+1),16)
if not x or math.abs(x-100)>kit.cap(#values+1) then return nil,"Invalid NPC detail" end
values[#values+1]=x-100
end
end
return table.concat(values,",")
end
if model then return nil,"Use an NPC share code (F1N)" end
if #s<10 or #s>124 or (#s-10)%3~=0 or not s:match("^F1[LJ][0-9A-V]+$") then return nil,"Check code length and spelling" end
if seal(s:sub(1,-4))~=s then return nil,"Code mismatch / check spelling" end
if s:sub(3,3)~=(id==1 and "L" or "J") then return nil,id==1 and "Switch to Jason first" or "Switch to Lucia first" end
local function get(i) return kit.alpha:find(s:sub(i,i),1,true)-1 end
local t=get(6)%16
local body,phys=bases(id,get(4),get(5),math.floor(get(6)/16),get(7),t)
if not body then return nil,"Unsupported preset" end
local count,last=#body-3,0
for k=8,#s-3,3 do
local x=get(k)*1024+get(k+1)*32+get(k+2)
local i,n=math.floor(x/201)+1,x%201-100
if i<=last or i>count+16 or not valid(i,n,count,id) then return nil,"Invalid slider data" end
if i<=count then body[i+3]=n else phys[i-count+1]=n end
last=i
end
for i=1,count do if not valid(i,body[i+3],count,id) then return nil,"Invalid base" end end
return "v2,"..table.concat(body,",").."|"..table.concat(phys,",")..(t==0 and "" or "|"..t)
end
function kit.encode(entry)
if entry.model then
local values=kit.npcValues(entry.raw)
if not values then return end
local code="F1N"..modelTag(entry.model)
for i=1,6 do code=code..pack(values[i]+12) end
return seal(code..kit.extra(values))
end
local s=entry.raw
if not s or #s>255 then return end
local a,b,t=s:match("^v2,([^|]+)|([^|]+)|?(%d*)$")
if not a then return end
local data={}
for n in (a..","..b):gmatch("[^,]+") do
if not n:match("^%-?%d+$") then return end
data[#data+1]=tonumber(n)
end
local id=entry.id
local count=#profiles[id].rows
if #data~=count+20 then return end
local shape,ch,edit,mix=data[1],data[2],data[3],data[count+4]
t=tonumber(t) or 0
local body,phys=bases(id,shape,ch,edit,mix,t)
if not body or (edit~=0 and edit~=1) or shape>31 or mix>31 or ch>31 then return end
local code=(id==1 and "F1L" or "F1J")..pack(shape)..pack(ch)..pack(edit*16+t)..pack(mix)
for i=1,count+16 do
local n=data[i+(i<=count and 3 or 4)]
if not valid(i,n,count,id) then return end
if n~=(i<=count and body[i+3] or phys[i-count+1]) then
code=code..triplet((i-1)*201+n+100)
end
end
code=seal(code)
if kit.decode(code,id)==s then return code end
end
function kit.rename(entry,name)
entry.name=name:match("^%s*(.-)%s*$")
store.put(entry.key.."_name",entry.name)
end
end

vice.slots={{},{}}
function vice.describe(entry)
local raw=entry.raw
entry.title,entry.detail="Empty",""
if not raw then return end
if entry.model then
local values=vice.shareKit.npcValues(raw)
if not values then entry.title="Unreadable" return end
local total=0
for _,v in ipairs(values) do if v~=0 then total=total+1 end end
entry.title=total==0 and "Native" or "NPC shape"
entry.detail=total.." sliders adjusted"
return
end
local buildId,custom,mix,tier=raw:match("^v2,(%d+),%d+,(%d),[^|]+|(%d+),[^|]+|?(%d*)$")
local base=profiles[entry.id].builds[tonumber(buildId)]
local muscle=mixes[tonumber(mix)]
if not base or not muscle then entry.title="Unreadable" return end
entry.title=custom=="1" and "Custom" or buildId=="1" and "Base shape" or base[1]
entry.detail=muscle[1].." / "..(skin.names[tonumber(tier)] or "Keep skin")
end
for id=1,2 do
for i=1,5 do
local key="vice_custom"..id..(i==1 and "" or "_"..i)
local ok,raw=pcall(vise.storage.get,key)
local entry={id=id,key=key,raw=ok and type(raw)=="string" and raw~="" and raw or nil,number=i}
vice.describe(entry)
local has,name=pcall(vise.storage.get,key.."_name")
entry.name=has and type(name)=="string" and #name<=16 and name:match("^[A-Z0-9 %-]*$") or ""
vice.slots[id][i]=entry
end
end
local function customPreset(saveSlot,index)
if not saveSlot then vice.history=nil end
local entry=vice.slots[actor][index or 1]
local slot=entry.key
local raw=entry.raw
if saveSlot then
if skin.job then note("Wait for Surface before saving") return end
if original then note("Exit Compare to save") return end
if raw and (vice.confirm~=slot or vice.time>=vice.untilSave) then
vice.confirm,vice.untilSave=slot,vice.time+3
note("Press save again to replace slot "..entry.number)
return
end
vice.confirm=nil
raw="v2,"..build..","..chest..","..(vice.matchesShape(build) and 0 or 1)..","..table.concat(v,",").."|"..table.concat(profiles[actor].phys,",").."|"..skin.choice[actor]
store.put(slot,raw)
entry.raw=raw
vice.describe(entry)
note(store.pending[slot] and "Preset save pending" or "Saved slot "..entry.number)
return
end
vice.confirm=nil
if not raw then note("Empty slot") return end
if #raw>255 then note("Invalid preset") return end
local body,muscle,tier=raw:match("^([^|]+)|([^|]+)|(%d)$")
if not body then body,muscle=raw:match("^([^|]+)|([^|]+)$") end
tier=tonumber(tier)
local q=profiles[actor]
local oldPhys=q.phys
if not body or (tier and (tier<1 or tier>skin.count(actor))) or
not restorePhys(actor,muscle) or not restore(actor,body) then
q.phys=oldPhys
note("Invalid preset")
return
end
v,build,chest,edited=q.v,q.build,q.chest,q.edited
for i,pair in ipairs(profiles[actor].pairs) do
if vice.fullBodyMatches(vice.fullBodyIndices(pair)) then
q.fullBody=i
store.put("fullBody"..actor,tostring(i))
break
end
end
if skin.job then skin.finish(nil) end
vice.padCompare=false
if tier then
skin.browse(actor,tier)
skin.start(owner,entry.number)
note("Slot "..entry.number.." / applying "..skin.names[tier])
else
note("Loaded slot "..entry.number.." / skin unchanged")
end
return true
end
local function resetSection(p)
vice.history=nil
local tab=page()
if tab==9 or tab==10 then return end
if tab==4 then demo.stop() demo.savedClips={} demo.choice,demo.speed=1,100 return end
if tab==5 then fitChange(p,0,0) return end
if tab==8 then skin.browse(actor,1) return end
if tab==6 or tab==7 then
local q=profiles[actor].phys
for i=tab==6 and 2 or 10,tab==6 and 9 or 17 do q[i]=0 end
else
local first=tab==1 and 3 or firstRow[tab]
for row=first,finalRow[tab] do v[row-2]=0 end
edited=true
if tab==2 then chest=0 end
end
saveDelay=.45
forcePublish=true
fit.amounts,fit.batch=nil,nil
end
vice.fullBodies={
{"Natural","Natural","Neutral"},
{"Very Slim","Very Slim","Low Muscle"},
{"Wiry","Very Slim","Wiry"},
{"Athletic",{"Runner","Athletic"},"Athletic"},
{"Strong & Curvy",{"Power Curves","Fighter"},"Powerful"},
{"Powerlifter",{"Power","Powerlifter"},"Heavy"},
{"Super Bulky","Broad & Bulky","Super Bulky"},
{"Ultra Heavy","Ultra Heavy","Ultra Heavy"},
{"Extreme Skinny","Extreme Skinny","Extreme Skinny"},
{"Extreme Heavy","Extreme Heavy","Extreme Heavy"}
}
for id=1,2 do
local list={}
profiles[id].pairs=list
for i,e in ipairs(vice.fullBodies) do list[i]=e end
local mix=id==1 and {1,2,3,1,7} or {2,3,5,4,7}
for j,m in ipairs(mix) do
local name=profiles[id].builds[j+19][1]
list[10+j]={name,name,mixes[m][1]}
end
controls.order(list,id==1 and {9,2,3,12,1,4,13,14,11,5,15,6,7,8,10} or {9,2,3,11,1,12,4,14,5,13,6,15,7,8,10})
local ok,raw=pcall(vise.storage.get,"fullBody"..id)
local i=ok and tonumber(raw)
if i and list[i] then profiles[id].fullBody=i end
end
vice.pairCache={{},{}}
function vice.fullBodyIndices(entry)
local cached=vice.pairCache[actor][entry]
if cached then return cached.body,cached.muscle end
local shape=type(entry[2])=="table" and entry[2][actor] or entry[2]
local body,muscle
for i,item in ipairs(builds) do if item[1]==shape then body=i break end end
for i,item in ipairs(mixes) do if item[1]==entry[3] then muscle=i break end end
vice.pairCache[actor][entry]={body=body,muscle=muscle}
return body,muscle
end
function vice.matchesShape(body)
if not body or build~=body then return false end
for i=1,math.min(20,#rows) do
if v[i]~=(builds[body][i+1] or 0) then return false end
end
return true
end
function vice.matchesMuscle(muscle)
local q=profiles[actor].phys
if not muscle or q[1]~=muscle then return false end
for i=2,17 do if q[i]~=(mixes[muscle][i] or 0) then return false end end
return true
end
function vice.fullBodyMatches(body,muscle)
return vice.matchesShape(body) and vice.matchesMuscle(muscle)
end
function vice.activePair()
if build>=20 and vice.fullBodyMatches(vice.fullBodyIndices(profiles[actor].pairs[build-9])) then return build-9 end
return profiles[actor].fullBody or 1
end
function vice.selectFullBody(direction)
local i=vice.activePair()
i=direction==0 and 1 or controls.cycle(profiles[actor].pairs,i,direction)
local body,muscle=vice.fullBodyIndices(profiles[actor].pairs[i])
if not body or not muscle then return false end
preset(body)
physique(actor,muscle)
profiles[actor].fullBody=i
store.put("fullBody"..actor,tostring(i))
return true
end
function skin.finish(msg)
local j=skin.job
skin.job=nil
if j and j.c then
local ok=pcall(call,"MISC::_RELEASE_OUTFIT_COLLECTION","u32->",j.c)
if not ok then msg="Collection release failed" end
end
skin.result=msg
if j and j.reset and msg then note("Surface / "..msg) end
if j and j.slot and msg then note("Slot "..j.slot.." / "..msg) end
end
function skin.start(p,slot,reset)
if skin.job then return end
local tier=skin.browsed(actor)
skin.job={background=slot or reset,reset=reset,slot=slot,p=p,id=actor,tier=tier,age=0,wait=0,nativeFirst=actor==2 and (tier==2 or tier==3)}
skin.result="Waiting for Surface"
skin.last=nil
skin.status=nil
skin.ack=nil
end
function skin.step(dt)
local j=skin.job
if not j then return end
j.age=j.age+dt
j.wait=j.wait-dt
if (not j.background and (not show or vice.help or cursor~=48 or skin.ready<=0)) or original or actor~=j.id or
skin.browsed(actor)~=j.tier or tryOn.active or j.age>4 then
return skin.finish(j.age>4 and "Refresh timed out" or "Refresh cancelled")
end
if j.background and skin.ready<=0 then return end
if j.wait>0 then return end
if j.settling then
j.settling,j.nativeFirst,j.sent=false,false,false
skin.last,skin.ack,skin.status=nil,nil,nil
skin.result="Requesting "..skin.names[j.tier]
return
end
if skin.ack==nil then return end
if skin.ack==3 or skin.ack==4 then return skin.finish("Surface unavailable") end
j.wait=.08
local p=owner
if p~=j.p or blocked(p) then return skin.finish("Player changed") end
local worn=call("PED::_GET_EQUIPPED_OUTFIT_FOR_PED","h->u32",p)
if type(worn)~="number" or (j.worn~=nil and worn~=j.worn) then return skin.finish("Outfit changed") end
if not j.c then
j.worn=worn
local c=call("MISC::_REQUEST_OUTFIT_COLLECTION","->u32")
if type(c)~="number" or c%65536==65535 then return skin.finish("No outfit collection") end
j.c=c
if call("MISC::_COPY_PED_OUTFIT_TO_COLLECTION","h,u32->b",p,c)~=true or
call("VISE::_LOAD_OUTFIT_COLLECTION","u32->b",c)~=true then
return skin.finish("Outfit stream refused")
end
skin.result=j.nativeFirst and "Refreshing native torso" or "Streaming "..skin.names[j.tier]
return
end
local req=call("MISC::_GET_APPEARANCE_OF_OUTFIT_COLLECTION","u32->h",j.c)
if not req or req==0 or not vise.native.handle_valid(req) then return end
if j.req and req~=j.req then return skin.finish("Request changed") end
j.req=req
if call("MISC::_HAS_OUTFIT_REQUEST_LOADED","h->b",req)~=true then return end
if call("MISC::_GET_APPEARANCE_OF_OUTFIT_COLLECTION","u32->h",j.c)~=req then
return skin.finish("Request changed")
end
local accepted=call("INVENTORY::_APPLY_INVENTORY_ITEM_TO_PED","h,h,b->b",p,req,false)
if accepted==true and j.nativeFirst then
local c=j.c
j.c,j.req=nil,nil
call("MISC::_RELEASE_OUTFIT_COLLECTION","u32->",c)
j.settling,j.wait=true,.25
skin.result="Clearing previous definition"
return
end
if accepted==true then skin.select(j.tier) end
skin.finish(accepted==true and (skin.names[j.tier].." requested / verify visually") or "Refresh refused")
end

function vice.numericRow()
return (cursor>=3 and cursor<=22) or cursor==24 or
(cursor>=25 and cursor<=30 and fit.enabled) or (cursor>=32 and cursor<=47)
end
vice.visits={{},{}}
function vice.skipGroup(dir)
local order,index=currentPage()
local current=category[page()]
local memory=vice.visits[actor]
memory[current]=cursor
for step=1,#order do
local tab=order[(index-1+step*dir)%#order+1]
local group=category[tab]
if group~=current then
for _,id in ipairs(order) do
if category[id]==group then cursor=memory[group] or firstRow[id] break end
end
previous,timer,neutral=0,0,true
vice.confirm=nil
return
end
end
end
function vice.mark(i)
if i>=3 and i<=22 then
local k=i-2
local bust=busts[chest]
return (k>=5 and k<=7 and bust and bust[k-3]) or builds[build][k+1] or 0
elseif i>=32 and i<=47 then return mixes[profiles[actor].phys[1]][i-30] or 0
elseif i==24 then return 50 end
return 0
end
vice.snapshot={shape={},phys={}}
function vice.capture()
local h=vice.snapshot
h.actor,h.row,h.build,h.chest,h.edited=actor,cursor,build,chest,edited
h.full=profiles[actor].fullBody or 1
h.speed,h.key,h.level=nil,nil,nil
for i=1,#rows do h.shape[i]=v[i] end
for i=1,17 do h.phys[i]=profiles[actor].phys[i] end
if cursor==24 then h.speed=demo.speed
elseif cursor>=25 and cursor<=30 then h.key,h.level=fit.key,fit.levels[cursor-24] end
vice.history=h
end
function vice.undo(p)
local h=vice.history
if not h or h.actor~=actor then note("No adjustment to undo") return end
vice.history=nil
if h.speed then demo.speed=h.speed
elseif h.level then
if not fit.enabled or fit.ped~=p or outfit(p)~=h.key or fit.key~=h.key then
note("Outfit changed") return
end
fit.levels[h.row-24]=h.level
fit.amounts,fit.batch,fit.retry=nil,nil,0
if h.key~="" then
fit.saveKey,fit.saveValue,fit.saveIn=fit.storageKey(h.key),table.concat(fit.levels,",",1,fit.levels[6]==0 and 5 or 6),.32
end
else
for i=1,#rows do v[i]=h.shape[i] end
build,chest,edited=h.build,h.chest,h.edited
for i=1,17 do profiles[actor].phys[i]=h.phys[i] end
profiles[actor].fullBody=h.full
store.put("fullBody"..actor,tostring(h.full))
forcePublish,saveDelay=true,.45
fit.amounts,fit.batch=nil,nil
end
note("Last adjustment undone")
end
do
local kit=vice.shareKit
local serial=0
local function result(value)
local m=vice.manage
if not show or not m or not m.ticket or m.entry.id~=(vice.npc.p and vice.npc.id or actor) or type(value)~="string" or
#value>130 or value:sub(1,6)~=m.ticket then return end
m.ticket=nil
local code=value:sub(7)
if m.mode=="export" then
m.error=code=="+" and "Copied to clipboard" or "Copy failed / try again"
elseif m.mode=="code" then
if code=="" then m.error="No valid code or clipboard busy" return end
local raw,reason=kit.decode(code,m.entry.id,m.entry.model)
if not raw then m.error=reason return end
m.value,m.error=code,"Pasted / check to continue"
end
end
if vise.events and vise.events.on and vise.events.emit then
local ok,registered=pcall(vise.events.on,"fitlab.clip.result.v1",result)
kit.clip=ok and registered~=false
end
function kit.request(m)
if not kit.clip then m.error="Clipboard unavailable / enter manually" return end
serial=(serial+1)%100000
m.ticket=string.format("%05d:",serial)
m.deadline,m.error=vice.time+1.5,"Waiting for clipboard"
local ok,sent=pcall(vise.events.emit,"fitlab.clip.v1",m.ticket..(m.mode=="export" and m.code or ""))
if not ok or sent==false then m.ticket,m.error=nil,"Clipboard unavailable / enter manually" end
end
end

function vice.manageInput(pad,dt)
local m=vice.manage
local kit=vice.shareKit
local e=m.entry
local ok=pad("A") or press(13)
local d=readDirection(dt)
vice.lbDown=false
if pad("B") or press(27) then
m.ticket=nil
if m.mode=="list" then vice.manage=nil
else m.mode,m.error="list",nil end
neutral=true
return
end
if m.mode=="list" then
if d~=0 then m.index=(m.index-1+(d>0 and 1 or -1))%3+1 m.error=nil end
if not ok then return end
if m.index~=3 and not e.raw then m.error="Save a look first" return end
m.error=nil
if m.index==2 then
m.code=kit.encode(e)
if not m.code then m.error="Cannot share this slot" return end
m.mode="export"
else
m.mode=m.index==1 and "name" or "code"
m.value=m.index==1 and e.name or ""
m.pos=1
end
return
end
if m.ticket then
if vice.time<m.deadline then return end
m.ticket,m.error=nil,"Update FitLabRow or enter manually"
end
if m.mode=="code" or m.mode=="export" then
if pad("LS") or (key(17)==1 and press(m.mode=="code" and 86 or 67)) then kit.request(m) return end
if key(17)==1 then return end
end
if m.mode=="export" then if ok then m.mode,m.error="list",nil end return end
if m.mode=="confirm" then
if ok then
if store.pending[e.key] then m.error="Wait for pending save" return end
store.put(e.key,m.raw)
e.raw=m.raw
vice.describe(e)
kit.rename(e,"")
vice.manage=nil
note(store.pending[e.key] and "Import pending" or "Imported / select Load to apply")
end
return
end
local naming=m.mode=="name"
local chars=naming and kit.names or kit.alpha
if d~=0 then
if math.abs(d)==1 then m.pos=(m.pos-1+d)%#chars+1
else
local row=math.floor((m.pos-1)/8)
m.pos=((row+(d>0 and 1 or -1))%math.ceil(#chars/8))*8+(m.pos-1)%8+1
if m.pos>#chars then m.pos=d>0 and m.pos-32 or m.pos-8 end
end
end
if pad("X") or press(8) then m.value=m.value:sub(1,-2) m.error=nil return end
if pad("Y") or press(13) then
if naming then
kit.rename(e,m.value)
vice.manage=nil
note(store.pending[e.key.."_name"] and "Name pending" or "Slot name updated")
else
m.raw,m.error=kit.decode(m.value,e.id,e.model)
if m.raw then
m.preview={id=e.id,model=e.model,raw=m.raw}
vice.describe(m.preview)
m.mode="confirm"
end
end
return
end
local char
if pad("A") then char=chars:sub(m.pos,m.pos)
elseif press(32) and naming then char=" "
elseif press(189) and naming then char="-"
else
for k=48,90 do
if (k<=57 or k>=65) and press(k) then
char=string.char(k)
if not chars:find(char,1,true) then m.error="Codes use 0-9 and A-V" return end
break
end
end
end
if char then
if #m.value>=(naming and 16 or 124) then m.error="Maximum length reached" return end
m.error=nil
m.value=m.value..char
end
end

local function menuInput(p,dt,pad,held,combo)
if vice.manage then
if vice.manage.entry.id~=actor or page()~=9 then vice.manage=nil return end
vice.manageInput(pad,dt)
return
end
if page()==9 and not vice.hidden and not vice.help and not original and not combo and not held("LB") and (pad("DPAD_RIGHT") or press(39) or press(77)) then
local entry=vice.slots[actor][cursor-48]
vice.manage={entry=entry,index=entry.raw and 1 or 3,mode="list"}
vice.confirm,vice.lbDown,neutral=nil,false,true
return
end
if vice.padCompare and not held("X") then vice.padCompare,original=false,false end
if vice.hidden then
if pad("BACK") or press(72) then vice.hidden=false neutral=true end
vice.lbDown=false
return
end
if not vice.help and not combo and ((held("LB") and pad("BACK")) or press(72)) then
vice.hidden,vice.lbUsed,vice.lbDown=true,true,false
vice.padCompare,original=false,false
return
end
if cursor==48 and not skin.job and not vice.help and not original and not combo and not held("LB")
and not held("RB") and (pad("LS") or press(84)) then
skin.pin=actor
skin.remaining=90
skin.last,skin.status=nil,nil
show=false
stopCamera()
return
end
local direction=readDirection(dt)
local dirty=false
local y=pad("Y")
if direction~=0 or pad("RB") or held("LB") or pad("BACK") or y then vice.confirm=nil end
local lb=held("LB")
local backPage=vice.lbDown and not lb and not vice.lbUsed
if lb and not vice.lbDown then vice.lbUsed=false end
if lb and (combo or held("RB") or y or pad("A") or pad("X") or direction~=0 or pad("DPAD_LEFT") or pad("DPAD_RIGHT") or pad("LS")) then
vice.lbUsed=true
end
vice.lbDown=lb
local resetRequested=press(36)
local resetAll=(y and lb) or (resetRequested and vice.time<vice.resetUntil)
if resetRequested then
vice.resetUntil=resetAll and 0 or vice.time+3
end
if not vice.help and not combo and not resetAll and not original then
if (lb and pad("LS")) or (key(17)==1 and press(90)) then
vice.lbUsed,neutral=true,true
vice.undo(p)
return
end
local jumpGroup=not held("RB") and ((lb and pad("DPAD_UP") or press(33)) and -1 or
(lb and pad("DPAD_DOWN") or press(34)) and 1)
if jumpGroup then
vice.lbUsed=true
vice.skipGroup(jumpGroup)
return
end
end
local helpChord=lb and pad("RS") and not held("RB") and not combo
if helpChord or (pad("BACK") and not combo and not held("RS")) or press(112) then
if lb then vice.lbUsed=true end
vice.padCompare,original=false,false
vice.help=not vice.help
return
end
if vice.help and not resetAll then
if page()~=9 and page()~=10 and (page()~=5 or fit.enabled) and (pad("LS") or press(84)) then
resetSection(p)
note("Section reset")
elseif (pad("A") and not lb) or press(83) then customPreset(true)
elseif pad("X") or press(76) then
if customPreset(false) then
saveDelay=.45
forcePublish=true
fit.amounts,fit.batch=nil,nil
original=false
end
elseif direction~=0 then
if math.abs(direction)==2 then
vice.opacity=limit(vice.opacity-direction*.025,.65,1)
else
vice.scale=limit(vice.scale+direction*.05,.75,1.12)
end
store.put("vice_ui",string.format("%d,%d,%d",math.floor(vice.scale*100+.5),math.floor(vice.opacity*100+.5),vice.openKey))
end
return
end

if previous==0 then vice.gesture=nil end
if resetAll then vice.history=nil
elseif not original and (vice.numericRow() or cursor==1 or cursor==2 or cursor==31 or cursor==54) then
local reset=y or press(46)
local jump=lb and vice.numericRow() and (pad("DPAD_LEFT") or pad("DPAD_RIGHT"))
if reset or jump or (math.abs(direction)==1 and (not vice.gesture or
vice.gesture~=cursor or vice.gestureDir~=direction)) then
vice.capture()
vice.gesture,vice.gestureDir=cursor,direction
end
end
if not resetAll and (y or press(46)) and vice.numericRow() then
local value,unit=nil,"%"
if cursor==24 then
demo.speed=100
value=100
elseif cursor>=32 then
changePhys(0)
value=profiles[actor].phys[cursor-30]
elseif cursor>=25 then
fitChange(p,cursor-24,0)
value=0
if cursor>25 then unit=" mm" end
else
resetOne()
value=v[cursor-2]
end
if cursor<=22 or cursor>=32 then
forcePublish,saveDelay=true,.45
fit.amounts,fit.batch=nil,nil
end
neutral,original,vice.padCompare=true,false,false
tryOn.notice,tryOn.timer="Reset to "..value..unit,1.25
return
end
if page()==4 and not resetAll and not lb and not held("RB") and not original then
local reset=y or press(46)
if reset or math.abs(direction)==1 then
local group=demo.clips[demo.choice].group
local choice=demo.choice
if cursor==55 then
local target=reset and 1 or (group-1+direction)%#demo.groups+1
choice=demo.savedClips[target] or (target-1)*4+1
elseif cursor==23 then
choice=(group-1)*4+1+(reset and 0 or (demo.choice-1+direction)%4)
demo.savedClips[group]=choice
else
demo.speed=reset and 100 or stepSlider(demo.speed,direction*5,50,150)
end
if choice~=demo.choice then demo.stop() demo.choice=choice end
if reset then neutral=true end
return
end
if pad("A") or press(13) then if demo.live then demo.stop() else demo.playDance(p) end return end
end
if page()==5 and not lb and not held("RB") and not original and not resetAll
and not y and (pad("A") or press(13)) then
fit.enable(not fit.enabled)
cursor=25
neutral=true
return
end
if cursor==48 and not lb and not held("RB") and not original and not resetAll and
(pad("A") or press(13)) then skin.start(p) return end
local jump=lb and not resetAll and not original and not combo and not held("RB") and
vice.numericRow() and (pad("DPAD_LEFT") and -1 or pad("DPAD_RIGHT") and 1)
if jump then
vice.lbUsed,neutral=true,true
if cursor==24 then
demo.speed=jump<0 and 50 or 150
elseif cursor>=32 then
changePhys(jump,true)
dirty=true
elseif cursor>=25 then
fitChange(p,cursor-24,jump,true)
else
adjust(jump,true)
dirty=true
end
elseif resetAll then
vice.help,vice.padCompare,vice.resetUntil=false,false,0
if tryOn.active then restoreLook() end
demo.stop()
if actor==1 then
fit.enable(false)
fit.epoch=fit.epoch+1
store.put("fitEpoch1",tostring(fit.epoch))
for i=1,6 do sessionLevels[i]=0 end
end
profiles[actor].fullBody=1
store.put("fullBody"..actor,"1")
preset(1,true)
physique(actor,1)
local refresh=skin.choice[actor]~=1 or skin.job~=nil or skin.requested
if skin.job then skin.finish(nil) end
skin.select(1)
if refresh then skin.start(p,nil,true) end
skin.last,skin.status=nil,nil
saveDelay=nil
save()
flushFit()
last=""
dirty,neutral,original=true,true,false
note(next(store.pending) and "Reset save pending" or refresh and "Native body / refreshing Surface" or "Native body")
elseif page()==1 and ((held("LB") and pad("X")) or press(85)) then
if tryOn.active then restoreLook() else note("Already in original outfit") end
elseif page()==1 and not original and not combo and not held("RB") and ((held("LB") and pad("A")) or (key(16)==1 and press(84))) then
changeLook(p,true)
elseif page()==1 and not original and ((cursor<=2 and held("LB") and pad("DPAD_LEFT")) or (key(16)==1 and press(76))) then
changeLook(p,false)
neutral=true
elseif page()==9 and not lb and not combo and (pad("LS") or press(83)) then
customPreset(true,cursor-48)
elseif page()==9 and not lb and not combo and (pad("A") or press(13)) then
if customPreset(false,cursor-48) then
dirty,neutral,original=true,true,false
end
elseif press(13) and cursor<49 then focusPresets()
elseif not combo and (backPage or (pad("RB") and not held("LB")) or press(9)) then
local backward=backPage or (press(9) and key(16)==1)
vice.visits[actor][category[page()]]=cursor
turnPage(backward and -1 or 1)
if backward then cursor=firstRow[page()] end
previous,timer,neutral=0,0,true
elseif page()==1 and not original and not combo and not held("LB") and (pad("LS") or press(84)) then
changeLook(p,false)
elseif page()==4 and (y or press(46) or math.abs(direction)==1) then return
elseif page()==5 and not fit.enabled and (direction~=0 or y or press(46)) then
return
elseif fit.enabled and (pad("LS") or press(84)) and not original and page()==5 then
fitClear()
elseif (cursor==54) and ((y and not resetRequested) or press(46) or (math.abs(direction)==1 and not original)) then
local reset=y or press(46)
dirty=vice.selectFullBody(reset and 0 or direction)
original=false
elseif cursor<49 and ((y and not resetRequested) or press(46)) then if cursor>30 then dirty=true changePhys(0) elseif cursor>24 then fitChange(p,cursor-24,0) else dirty=true resetOne() end neutral=true original=false
elseif press(66) then original=not original vice.padCompare=false neutral=true
elseif pad("X") and not held("LB") then vice.padCompare=true original=true neutral=true
elseif math.abs(direction)==2 then
local d=direction/2
local tab=page()
if tab==4 then
if d>0 then cursor=cursor==55 and 23 or 24
else cursor=cursor==24 and 23 or 55 end
else cursor=limit(cursor+d,firstRow[tab],finalRow[tab]) end
elseif cursor<49 and direction~=0 and not original then if cursor>30 then dirty=true changePhys(direction) elseif cursor>24 then fitChange(p,cursor-24,direction) else
dirty=true
adjust(direction)
end
end
if dirty and (cursor~=48 or resetAll) then
if not resetAll then saveDelay=.45 end
forcePublish=true
fit.amounts,fit.batch=nil,nil
end
end
function skin.matches(h,p,model,strict)
if type(h)~="string" or #h~=16 or h==p or not vise.native.handle_valid(h) then return false end
local m=call("ENTITY::GET_ENTITY_MODEL","h->u64",h)
if type(m)~="string" then return false end
m=string.upper(m)
if m~=model and not (not strict and actor==1 and (m=="0X6B13B6B43F959856" or m=="0XA6B910D64A400959")) then return false end
return call("ENTITY::DOES_ENTITY_EXIST","h->b",h)==true
and call("ENTITY::IS_ENTITY_ON_SCREEN","h->b",h)==true
and call("ENTITY::IS_ENTITY_VISIBLE","h->b",h)==true
end
function skin.probe(p,strict)
local gameplay=call("CAMERA::IS_GAMEPLAY_CAM_RENDERING","->b")
if gameplay~=false and (gameplay~=true or call("ENTITY::IS_ENTITY_VISIBLE","h->b",p)~=false
or call("CAMERA::IS_FIRST_PERSON_CAMERA_ACTIVE","->b")~=false) then return end
if call("ANIMSCENE::_IS_CUTSCENE_PLAYING","->b")~=false then return end
local model=call("ENTITY::GET_ENTITY_MODEL","h->u64",p)
if type(model)~="string" or model:match("^0[xX]0+$") then return end
model=string.upper(model)
if strict and model~=vice.npc.model then return end
if strict and vice.npc.candidate then
local h=vice.npc.candidate
if skin.matches(h,p,model,true) then return h end
return
end
if skin.candidate then
if call("ENTITY::DOES_ENTITY_EXIST","h->b",skin.candidate)==true and skin.matches(skin.candidate,p,model) then return skin.candidate end
return
end
local x,y,z=call("CAMERA::GET_FINAL_RENDERED_CAM_COORD","->v3")
if type(x)=="number" and type(y)=="number" and type(z)=="number" then
local h=call("VISE::_POOL_FIND_NEAREST","i32,f32,f32,f32,f32,h->h",0,x,y,z,4.5,p)
if skin.matches(h,p,model,strict) then return h end
end
local count=call("VISE::_POOL_SNAPSHOT","i32->i32",0)
if type(count)~="number" or count<=0 then return end
local first=(skin.poolIndex or 0)%count
local stop=math.min(first+12,count)
skin.poolIndex=stop%count
for i=first,stop-1 do
local h=call("VISE::_POOL_SNAPSHOT_AT","i32,i32->h",0,i)
if skin.matches(h,p,model,strict) then return h end
end
return nil,true
end
function skin.releaseCopy()
if skin.sent then pcall(vise.events.emit,"fitlab.wardrobe.copy.v1",0) end
skin.sent,skin.candidate,skin.payload,skin.scan=false,nil,nil,0
end
function skin.watchCopy(p,dt)
if show or not lastAny or lastOff or writeFailed or camera or rendering or pendingStop or tryOn.active
or not vise.events or not vise.events.emit then
if skin.candidate then skin.releaseCopy() end
return
end
skin.scan=(skin.scan or 0)-dt
if skin.scan>0.000001 then return end
local ok,h,scanning=pcall(skin.probe,p)
if not ok or not h then
if skin.candidate then skin.releaseCopy() end
skin.scan=ok and (scanning and .25 or .5) or 3
return
end
if h~=skin.candidate then
skin.releaseCopy()
skin.candidate=h
skin.payload=tostring(actor)..h:gsub(".",function(b) return string.format("%02x",string.byte(b)) end)
else
local sent,result=pcall(vise.events.emit,"fitlab.wardrobe.copy.v1",skin.payload)
skin.sent=sent and result~=false
end
skin.scan=.25
end
if vise.events and vise.events.on then
pcall(vise.events.on,"fitlab.body.ready.v1",function(state)
controls.bodyWait=nil
controls.bodyIssue=state==2 and "Body plugin / unsupported game build" or state==3 and "Body plugin / game controls unavailable" or nil
end)
pcall(vise.events.on,"fitlab.pad.kind.v1",function(k)
if k==0 or k==2 or k==5 or k==6 then controls.sdl=k end
end)
pcall(vise.events.on,"fitlab.pause.open.v1",function(value)
if value==1 and not show and not vice.resumeWait then
vice.pauseKeyboard=false
vice.resumeWait=15
controls.sdl=nil
if controls.mode==0 and vise.events.emit then pcall(vise.events.emit,"fitlab.pad.query.v1",2) end
vice.resumeAt=nil
end
end)
end
function vice.resumeRequested(dt,held)
vice.resumeWait=vice.resumeWait-dt
if vice.resumeWait<=0 or show then vice.resumeWait=nil return false end
if not vise.native.available() then return false end
local ok,now=pcall(call,"MISC::GET_GAME_TIMER","->i32")
if not ok or type(now)~="number" then
vice.resumeWait=nil
vise.log("Fit Lab: game timer unavailable, use shortcut")
return false
end
if not vice.atlas and not vice.pauseKeyboard and controls.mode~=3 then vice.fetchIcons() end
if not vice.resumeAt or now<vice.resumeAt then vice.resumeAt=now end
if now-vice.resumeAt<100 or held("A") or held("B") or key(13)==1 or key(27)==1 then return false end
vice.resumeWait=nil
return true
end
controls.modes={"Auto","PlayStation","Xbox","Keyboard"}
do
local ok,m=pcall(vise.storage.get,"guideMode")
if ok and controls.modes[tonumber(m)] then controls.mode=tonumber(m)-1 end
end
function controls.updateGuide()
if press(114) then
controls.mode=(controls.mode+1)%4
controls.padPoll=nil
store.put("guideMode",tostring(controls.mode+1))
note("Prompts / "..controls.modes[controls.mode+1])
end
for _,k in ipairs(controls.guideKeys) do if controls.key(k) then break end end
if controls.keyFrame==controls.frame then
gamepad=false
controls.grace=vice.time+.30
elseif controls.edge or controls.motionFrame==controls.frame or (vice.time>=controls.grace and controls.padFrame==controls.frame) then gamepad=true end
if controls.mode~=0 then gamepad=controls.mode~=3 end
if not gamepad then ps=false return end
if controls.mode==0 and vise.events and vise.events.emit then
local now=vice.time
if not controls.padPoll or now>=controls.padPoll or ((controls.edge or controls.motionFrame==controls.frame) and now>=controls.fastPoll) then
local initial=not controls.padPoll
controls.padPoll,controls.fastPoll=now+1,now+.12
pcall(vise.events.emit,"fitlab.pad.query.v1",initial and 2 or 1)
end
end
local family=vise.input.pad_type and vise.input.pad_type() or "none"
local sdk=controls.mode==0 and controls.sdl
if sdk==6 then family="dualsense" elseif sdk==5 then family="dualshock" elseif sdk==2 and family=="none" then family="xbox" end
if family=="none" and controls.mode==0 then gamepad,ps=false,false return end
if controls.family~=family or not controls.nextName or vice.time>=controls.nextName then
controls.family,controls.nextName=family,vice.time+2
local name=vise.input.pad_name and vise.input.pad_name() or ""
name=string.lower(name)
controls.sony=name:find("dualsense",1,true) or name:find("dualshock",1,true) or name:find("playstation",1,true) or name:find("ps5",1,true) or name:find("ps4",1,true)
controls.ds4=name:find("dualshock",1,true) or name:find("ps4",1,true)
end
ps=controls.mode==1 or (controls.mode==0 and (family=="dualsense" or family=="dualshock" or controls.sony~=nil))
vice.share=family=="dualshock" or (family~="dualsense" and controls.ds4)
if not vice.atlas then vice.fetchIcons() end
end
controls.guideKeys={37,38,39,40,13,9,27,46,36,112,66,83,65,68,87,84,82,72,76,77,8}
vice.npc={groups={{"Glutes","glute"},{"Thighs","thigh"},{"Calves","calf"},{"Upper arms","upperarm"},{"Forearms","forearm"},{"Bust","breast"}},opts={ttl=240,additive=true,weight=1}}
do
local n=vice.npc
n.saved={{},{},{}}
for _,label in ipairs({"Hips","Waist","Abdomen","Upper back width","Outer hip width","Glute roundness","Glute projection","Cleavage","Bust lift","Bust roundness","Bust fullness","Torso bulk","Abs","Pecs","Back muscles","Waist muscle","Neck","Shoulders","Upper arm muscle","Biceps","Triceps","Forearm muscle","Hip muscle","Glute muscle","Quads","Calf muscle","Body fat"}) do
n.groups[#n.groups+1]={label}
end
function n.expand(v)
for i=#v+1,33 do v[i]=0 end
return v
end
function n.raw(v)
return table.concat(v,",",1,vice.shareKit.extra(v)=="" and 6 or 33)
end
local function readValues(key)
local ok,s=pcall(vise.storage.get,key)
if store.pending[key] then ok,s=true,store.pending[key] end
if ok and s~="0,0,0,0,0,0" then return vice.shareKit.npcValues(s) end
end
if vise.storage.keys then
local ok,keys=pcall(vise.storage.keys)
if ok and type(keys)=="table" then
for _,k in ipairs(keys) do
local id,m=k:match("^npc_scale1_([123])_(0X[%dA-F]+)$")
if id and #m<=18 and readValues(k) then
n.saved[tonumber(id)][m]=true
started=true
end
end
end
end
local function remove(which)
local s=n[which]
if s then
n.clear(s)
n[which]=nil
end
end
local function directPartner(hash)
if call("PLAYER::_GET_PARTNER_PLAYER_CHARACTER_HASH","->u32")~=hash then return end
local h=call("PLAYER::_GET_PARTNER_PED","->h")
if h and vise.native.handle_valid(h) and call("ENTITY::DOES_ENTITY_EXIST","h->b",h)==true then
local m=call("ENTITY::GET_ENTITY_MODEL","h->u64",h)
if type(m)=="string" then return h,m:upper() end
end
end
local function partnerPed(id,selected)
local hash=id==1 and 3495461279 or 120274932
local ok,d,m=pcall(directPartner,hash)
if ok and d and d~=selected and (not selected or n.saved[id][m]) then return d,m end
if call("PERSCHAR::_IS_PERSISTENT_CHARACTER_ENTITY_READY","u32->b",hash)~=true then return end
local pc=call("PERSCHAR::_QUERY_PERSCHAR_INDEX_FROM_HASH","u32->h",hash)
if not pc or not vise.native.handle_valid(pc) then return end
local h=call("PERSCHAR::_GET_PERSCHAR_PED_INDEX","h->h",pc)
if not h or not vise.native.handle_valid(h) or call("ENTITY::DOES_ENTITY_EXIST","h->b",h)~=true then return end
local m=call("ENTITY::GET_ENTITY_MODEL","h->u64",h)
if type(m)=="string" then return h,m:upper() end
end
function n.partner(p,id,dt)
local other=id and id<3 and 3-id
if not p or not other or not next(n.saved[other]) then
remove("peer")
n.peerWait=nil
return
end
if n.peer and (n.peer.id~=other or n.peer.p==p) then remove("peer") n.peerWait=nil end
n.peerWait=(n.peerWait or 0)-dt
if n.peerWait>.000001 and n.peerOwner==p then return end
n.peerOwner,n.peerWait=p,1.25
local ok,h,m=pcall(partnerPed,other,p)
if not ok or not h or h==p or not n.saved[other][m] then remove("peer") return end
if n.preview and h==n.preview.p then remove("preview") end
if not n.peer or n.peer.p~=h or n.peer.model~=m then
remove("peer")
local values=readValues("npc_scale1_"..other.."_"..m)
if not values then return end
n.peer={id=other,p=h,model=m,values=values}
n.scan(n.peer)
end
local s=n.peer
if s.rescanAt and vice.time>=s.rescanAt then n.scan(s) end
s.delay=0
n.apply(0,s)
if s.batch then n.peerWait=.12 else remove("peer") end
end
function n.stopPreview()
remove("preview")
n.copyWait,n.candidate=nil,nil
end
local function wardrobe()
local h=skin.probe(n.p,true)
if not h or (n.peer and h==n.peer.p) then return end
if n.id==3 then
if h==partnerPed(1) or h==partnerPed(2) then return end
elseif (not n.peer or n.peer.id~=3-n.id) and h==partnerPed(3-n.id) then return end
local x,y,z=call("CAMERA::GET_FINAL_RENDERED_CAM_COORD","->v3")
local a,b,c=call("ENTITY::GET_ENTITY_COORDS","h,b->v3",h,true)
if (x-a)^2+(y-b)^2+(z-c)^2<=4.5^2 then return h end
end
function n.watch(dt)
if show or not n.batch or camera or rendering or pendingStop then
if n.candidate or n.preview then n.stopPreview() end
return
end
n.copyWait=(n.copyWait or 0)-dt
if n.copyWait>.000001 then return end
local ok,h=pcall(wardrobe)
if not ok or not h then
n.stopPreview()
n.copyWait=ok and .5 or 2
return
end
n.copyWait=.10
if h~=n.candidate then
remove("preview")
n.candidate=h
return
end
if not n.preview then
n.preview={p=h,values=n.values}
n.scan(n.preview)
end
if n.preview.rescanAt and vice.time>=n.preview.rescanAt then n.scan(n.preview) end
n.preview.delay=0
n.apply(0,n.preview)
if not n.preview.batch then n.stopPreview() n.copyWait=.5 end
end

function n.save()
if n.dirty then
local raw=n.raw(n.values)
store.put(n.key,raw)
n.saved[n.id][n.model]=raw~="0,0,0,0,0,0" or nil
n.dirty=nil
end
end
function n.clear(ctx)
local n=ctx or n
if n.batch then
for _,r in ipairs(n.batch) do pcall(vise.anim.pose.clear,n.p,r.bone) end
n.batch=nil
end
end
function n.send()
if not n.addr then return end
local v=n.values
local s=n.compare and "MMMMMM" or string.char(77+v[1],77+v[2],77+v[3],77+v[4],77+v[5],77+v[6])
if not n.compare then s=s..vice.shareKit.extra(v) end
pcall(vise.events.emit,"fitlab.npc.body.v1",n.addr..s)
n.due=s~="MMMMMM" and vice.time+1 or nil
end
if vise.events and vise.events.on then
pcall(vise.events.on,"fitlab.npc.mask.v1",function(s)
if not n.addr or type(s)~="string" or s:sub(1,17)~=n.addr:sub(33)..":" then return end
local m=tonumber(s:sub(18))
if m and m>=0 and m%1==0 and m<8589934592 and m~=n.mask then n.mask=m n.changed=true end
end)
end
function n.leave()
if not n.p then return end
if n.addr then pcall(vise.events.emit,"fitlab.npc.body.v1",0) end
n.addr,n.due,n.mask,n.changed,n.list,n.test=nil,nil,nil,nil,nil,nil
n.prevLB,n.usedLB=false,false
n.slot,n.slots,n.confirm,vice.manage=nil,nil,nil,nil
tryOn.timer=0
n.save()
n.stopPreview()
n.clear()
n.p,n.model,n.compare,camState.npc=nil,nil,nil,nil
stopCamera()
cursor,framed,neutral=54,nil,true
last,forcePublish="",true
end
n.sections={
{1,"Lower Body",1,2,3,7,11,12,13},
{1,"Torso & Arms",8,9,10,18,4,5},
{1,"Bust",6,14,15,16,17},
{2,"Torso",19,20,21,22,23,24},
{2,"Arms",25,26,27,28},
{2,"Legs",29,30,31,32},
{2,"Body Fat",33},
{6,"Slots"}
}
function n.paginate()
local lookup,nav={},{main={},sub={},order={},rows={},names={},category={}}
for i,r in ipairs(n.list) do lookup[r.index]=i end
n.page=1
for id,def in ipairs(n.sections) do
local rows,k={},def[1]
for j=3,#def do
local i=lookup[def[j]]
if i then
rows[#rows+1]=i
if i==n.selected then n.page=id end
end
end
if #rows>0 or k==6 or (id==1 and #n.list==0) then
if not nav.sub[k] then nav.main[#nav.main+1]=k nav.sub[k]={} end
nav.sub[k][#nav.sub[k]+1]=id
nav.order[#nav.order+1]=id
nav.rows[id],nav.names[id],nav.category[id]=rows,def[2],k
end
end
n.nav=nav
end
function n.turn(dir)
local order=n.nav.order
local active=n.slot and #n.sections or n.page
for i,id in ipairs(order) do
if id==active then
local target=order[(i-1+dir)%#order+1]
n.confirm,tryOn.timer,neutral=nil,0,true
if target==#n.sections then n.openSlots()
else
n.slot,n.page=nil,target
n.selected=n.nav.rows[target][1] or 1
end
return
end
end
end
function n.scan(ctx)
local n=ctx or n
local prev=n.list and n.list[n.selected]
n.list,n.selected,n.problem={},1,nil
n.checkOpen=not ctx and not show
local api=vise.anim and vise.anim.pose
local pose=api and api.set_many and api.clear
local used={}
for i,g in ipairs(vice.npc.groups) do
if n.mask and math.floor(n.mask/2^(i-1))%2==1 then
n.list[#n.list+1]={index=i,label=g[1],native=true}
elseif pose and i<=6 then
local l,r="skel_l_"..g[2],"skel_r_"..g[2]
local a,b=bone(n.p,l),bone(n.p,r)
local paired=a and b and a~=b and not used[a] and not used[b]
if (not a or not b) and (show or n.values[i]~=0) then
local ok,accepted=pcall(api.set_many,n.p,{{bone=l,scale=0},{bone=r,scale=0}},{weight=0,ttl=1,additive=true})
if ok and accepted==true then paired,a,b=true,l,r end
end
if paired then
used[a],used[b]=true,true
n.list[#n.list+1]={index=i,label=g[1],l=l,r=r,parent=type(a)=="number" and a or nil}
end
end
end
if prev then for k,r in ipairs(n.list) do if r.index==prev.index then n.selected=k end end end
if not ctx then n.paginate() end
if #n.list>=6 then n.checkOpen=nil end
n.rescanAt=nil
for i,v in ipairs(n.values) do
if ctx and i>6 then break end
if v~=0 then
local found=false
for _,r in ipairs(n.list) do if r.index==i then found=true break end end
if not found then n.rescanAt=vice.time+2 break end
end
end
n.rebuild=true
end
function n.enter(p,id,model)
n.leave()
if demo.live then demo.stop() end
if skin.job then skin.finish("Player model changed") end
skin.pin=nil
skin.releaseCopy()
if fit.ped then fitBind(nil,"") end
if tryOn.active and tryOn.active.p~=p then restoreLook() end
tryOn.active=nil
flush()
stopCamera()
owner,original,vice.padCompare,vice.manage,vice.help,vice.hidden=nil,false,false,nil,false,false
vice.confirm,vice.history,vice.lbDown,vice.resetUntil=nil,nil,false,0
if skin.requested or skin.ready>0 then pcall(vise.events.emit,"fitlab.skin.select.v1",0) end
skin.last,skin.requested,skin.wait=nil,nil,0
publish(0,true,true,true)
forcePublish=false
n.p,n.model,n.id,n.key=p,model,id,"npc_scale1_"..id.."_"..model
n.values,n.delay,n.retry=n.expand(readValues(n.key) or {}),0,1
if type(p)=="string" and #p==16 and vise.events and vise.events.emit then
n.addr=p:gsub(".",function(b)return string.format("%02x",b:byte()) end)..string.rep("0",18-#model)..model:sub(3)
end
n.retryCount=0
camState.npc,framed,neutral,failed=true,nil,true,false
n.scan()
end
function n.apply(dt,ctx)
local n=ctx or n
if n.rebuild then
local old=n.batch
n.batch=nil
n.rebuild,n.delay=nil,0
if n.compare then n.batch=old vice.npc.clear(n) return end
local batch={}
for _,r in ipairs(n.list) do
local v=n.values[r.index]
if v~=0 and not r.native then
local scale=v/100
batch[#batch+1]={bone=r.l,scale=scale}
batch[#batch+1]={bone=r.r,scale=scale}
end
end
if old then
local kept={}
for _,r in ipairs(batch) do kept[r.bone]=true end
for _,r in ipairs(old) do
if not kept[r.bone] then pcall(vise.anim.pose.clear,n.p,r.bone) end
end
end
if #batch>0 then n.batch=batch end
end
if not n.batch then return end
n.delay=n.delay-dt
if n.delay>.000001 then return end
local ok,done,why=pcall(vise.anim.pose.set_many,n.p,n.batch,vice.npc.opts)
if ok and done then n.delay=.10 n.problem=nil
else vice.npc.clear(n) n.problem=why=="bone_not_found" and "Bone unavailable / rescan model" or "Pose rejected / press Confirm to retry" end
end
function n.openSlots()
n.slot,n.confirm=1,nil
tryOn.timer=0
if n.slots then return end
n.slots={}
for i=1,5 do
local key="npc_slot1_"..n.id.."_"..n.model.."_"..i
local ok,raw=pcall(vise.storage.get,key)
local e={id=n.id,model=n.model,key=key,number=i,raw=store.pending[key] or (ok and type(raw)=="string" and raw~="" and raw or nil)}
local has,name=pcall(vise.storage.get,key.."_name")
name=store.pending[key.."_name"] or (has and name)
e.name=type(name)=="string" and #name<=16 and name:match("^[A-Z0-9 %-]*$") or ""
vice.describe(e)
n.slots[i]=e
end
end
function n.slotInput(dt)
local pad=controls.pad
if vice.manage then vice.manageInput(pad,dt) return end
if pad("B") or press(27) then
n.slot,n.confirm,neutral=nil,nil,true
return
end
local d=readDirection(dt)
local e=n.slots[n.slot]
if math.abs(d)==2 then
n.slot=(n.slot-1+d/2)%5+1
n.confirm=nil
tryOn.timer=0
elseif pad("DPAD_RIGHT") or press(39) or press(77) then
n.confirm,neutral=nil,true
vice.manage={entry=e,index=e.raw and 1 or 3,mode="list"}
elseif pad("LS") or press(83) then
if store.pending[e.key] then note("Wait for pending save") return end
if e.raw and (n.confirm~=e or vice.time>=n.untilSave) then
n.confirm,n.untilSave=e,vice.time+3
note("Save again to replace NPC slot "..n.slot)
return
end
n.confirm=nil
e.raw=n.raw(n.values)
store.put(e.key,e.raw)
vice.describe(e)
note(store.pending[e.key] and "Save pending" or "Saved NPC slot "..n.slot)
elseif pad("A") or press(13) then
n.confirm=nil
local v=vice.shareKit.npcValues(e.raw)
if not v then note(e.raw and "Invalid preset" or "Empty slot") return end
n.values,n.dirty,n.retry,n.retryCount=n.expand(v),true,1,0
n.scan()
n.save()
note(n.rescanAt and "Some regions unavailable" or "Selected NPC slot "..n.slot)
end
end
n.ends={[2]="calf",[3]="foot",[4]="forearm",[5]="hand"}
function n.measure(r)
if not r.parent then return end
local child=bone(n.p,"skel_l_"..n.ends[r.index])
if child then return radius(n.p,{index=r.parent,anchor=child}) end
end
function n.tick(p,id,model,dt)
tryOn.timer=math.max(0,tryOn.timer-dt)
if n.p~=p or n.model~=model or n.id~=id then n.enter(p,id,model) end
unavailable=false
if n.changed or show and n.checkOpen then n.changed=nil n.scan() end
if writeFailed then publish(dt,true,false,true) end
if n.retry<=0 and n.rescanAt and vice.time>=n.rescanAt then
n.scan()
if n.rescanAt then n.rescanAt=vice.time+5 end
end
if n.retry>0 then
n.retry=n.retry-dt
if n.retry<=0 then
local missing=n.problem~=nil or #n.list==0
for i,v in ipairs(n.values) do
if v~=0 then
local found=false
for _,r in ipairs(n.list) do if r.index==i then found=true break end end
if not found then missing=true end
end
end
if missing then
n.scan()
n.retryCount=n.retryCount+1
n.retry=n.retryCount<4 and 1 or 0
end
end
end
if show and blocked(p) then show=false stopCamera() end
if not show then n.slot,n.confirm,vice.manage,n.prevLB=nil,nil,nil,false end
local compare=show and not n.slot and (controls.held("X") or key(66)==1)
if n.compare~=compare then n.compare=compare n.rebuild=true end
if show then
guardMenu(true)
local lb=controls.held("LB")
local back=n.prevLB and not lb and not n.usedLB
if lb and not n.prevLB then n.usedLB=false end
n.prevLB=lb
if lb and (compare or vice.manage or controls.pad("Y") or controls.pad("RB")) then n.usedLB=true end
if not compare and not vice.manage and (back or (controls.pad("RB") and not lb) or press(9)) then
n.turn((back or (press(9) and key(16)==1)) and -1 or 1)
elseif n.slot then n.slotInput(dt)
else
local d=readDirection(dt)
local y=controls.pad("Y")
if lb and (d~=0 or y) then n.usedLB=true end
local r=n.list[n.selected]
if not compare then
if (lb and y) or press(36) then
for i=1,33 do n.values[i]=0 end
n.dirty,n.rebuild,n.problem,n.rescanAt=true,true,nil,nil
n.test=nil for _,row in ipairs(n.list) do row.status=nil end
elseif controls.pad("A") or press(13) then n.scan()
elseif r and math.abs(d)==2 then
local rows=n.nav.rows[n.page]
for j,k in ipairs(rows) do
if k==n.selected then n.selected=rows[(j-1+d/2)%#rows+1] break end
end
elseif r and (y or press(46) or math.abs(d)==1) then
local i=r.index
n.test=nil r.status=nil
if not r.native and n.ends[i] then
if n.values[i]==0 then r.base=n.measure(r) end
if r.base then n.test={r,vice.time+.35} end
end
local cap=vice.shareKit.cap(i)
n.values[i]=(y or press(46)) and 0 or stepSlider(n.values[i],d*(i<=6 and 1 or 2),-cap,cap,lb)
n.dirty,n.rebuild=true,true
end
end
end
camState.scroll=0
if not pendingStop and not pcall(orbitTick,p,dt) then stopCamera() failed=true end
controls.updateGuide()
else n.save() end
if n.rebuild or n.due and vice.time>=n.due then n.send() end
n.apply(dt)
if n.test and vice.time>=n.test[2] then
local r=n.test[1]
n.test=nil
if show and not n.compare and not n.slot and r==n.list[n.selected] and math.abs(n.values[r.index])>=5 then
local v=n.measure(r)
if v then r.status=math.abs(v/r.base-1)<.015 and "No limb length change measured" or "Limb length changed / check width visually" end
end
end
if n.problem and n.retry<=0 then
if n.retryCount<4 then n.retry=1
elseif not n.rescanAt and n.saved[id][model] then n.rescanAt=vice.time+5 end
end
n.watch(dt)
if not show and vice.progress<=0 and not n.batch and n.retry<=0 and not pendingStop and not writeFailed and not next(store.pending) then
vice.sleeping,vice.watch=true,.625
end
end
end

local function tick(dt)
controls.frame=controls.frame+1
controls.edge=nil
blockedNow=nil
dt=limit(dt or 0.016,0,0.1)
local pad,held=controls.pad,controls.held
local combo=false -- set only by a resumed pause selection
vice.time=vice.time+dt
local keyboard=key(17)==1 and key(16)==1 and press(vice.openKey)
if vice.resumeWait then
if key(13)==1 or press(13) then vice.pauseKeyboard=true end
if combo or keyboard then vice.resumeWait=nil
elseif vice.resumeRequested(dt,held) then combo=true end
end
if skin.pin then
skin.remaining=skin.remaining-dt
if combo or keyboard or skin.remaining<=0 or skin.ready<=0 then
skin.pin=nil
skin.last=nil
vice.sleeping=false
elseif owner and key(17)==1 and key(16)==1 then
local d=press(39) and 1 or press(37) and -1 or 0
if d~=0 then
local p,id=player()
if p and id==skin.pin then
skin.browse(id,(skin.browsed(id)-1+d)%skin.count(id)+1)

end
end
end
end

if combo or keyboard then
vice.manage=nil
show=not show
if show then vice.hidden=false vice.gesture=nil original=false framed=nil vice.confirm=nil vice.help=false vice.resetUntil=0 vice.padCompare=false vice.lbDown=false vice.lbUsed=false end
if show then
if vise.events and vise.events.emit then
controls.bodyWait,controls.bodyIssue=vice.time+2,nil
pcall(vise.events.emit,"fitlab.body.v1",0)
end
if combo then controls.padPoll,controls.fastPoll=vice.time+1,vice.time+.12
else controls.padPoll,controls.sdl=nil,nil end
end
gamepad=combo and not vice.pauseKeyboard
vice.pauseKeyboard=false
failed=false
neutral=true
elseif show and not vice.manage and not vice.npc.slot and (pad("B") or press(27)) then
if vice.hidden then vice.hidden=false neutral=true elseif vice.help then vice.help=false else show=false end
end
if demo.live and (not show or vice.help) then demo.stop() end
if not show and vice.sleeping and not skin.job and not vice.npc.peer then
if not started then return end
vice.watch=vice.watch-dt
if vice.watch>0 then return end
dt=.625-vice.watch
end
vice.sleeping=false
vice.progress=limit(vice.progress+dt*(show and 1/.18 or -1/.14),0,1)
store.retry(dt)
if fit.saveKey then
fit.saveIn=fit.saveIn-dt
if not show or fit.saveIn<=0 then flushFit() end
end
if saveDelay then
saveDelay=saveDelay-dt
if not show or saveDelay<=0 then flush() end
end
if not show then original=false vice.padCompare=false end
if pendingStop or (not show and (camera or rendering)) then stopCamera() end
if not started and not show and not writeFailed and not next(store.pending) then
vice.sleeping=true
return
end
if vice.npc.p and not show and not pendingStop and not writeFailed and not vice.npc.dirty and not vice.npc.compare then
idleTime=idleTime+dt
local wait=vice.npc.batch and vice.npc.delay or .20
if vice.npc.peer then wait=math.min(wait,.12) end
if idleTime+.000001<wait then return end
dt=idleTime
end
if not vice.npc.p and vice.time>.5 and not skin.job and not tryOn.active and not show and (not lastOff or not owner) and not forcePublish and not writeFailed then
local interval=vice.npc.peer and .12 or .25
if fit.enabled and fit.list then interval=.043 end
idleTime=idleTime+dt
if idleTime+.000001<interval then return end
dt=idleTime
end
idleTime=0
if not vise.native.available() then
vice.npc.leave()
vice.npc.partner(nil)
if demo.live then demo.stop() end
if skin.job then skin.finish("Game unavailable") end
skin.releaseCopy()
if owner then skin.pin=nil if fit.enabled then fitBind(nil,"") end owner=nil publish(0,true,true) end
unavailable=true
stopCamera()
return
end
if show then started=true end
if not started then return end
local p,id,replacement=player()
if show and not p then guardMenu() controls.updateGuide() end
if vice.npc.p and (vice.npc.p~=p or vice.npc.id~=id or vice.npc.model~=replacement) then vice.npc.leave() end
vice.npc.partner(p,id,dt)
if replacement then vice.npc.tick(p,id,replacement,dt) return end
updateLook(p,dt)
if owner~=p or (id and actor~=id) then
vice.history,vice.hidden,vice.gesture=nil,false,nil
if demo.live then demo.stop() end
skin.releaseCopy()
flush()
if owner then
if fit.enabled then fitBind(nil,"") end
stopCamera()
end
owner=p
vice.padCompare,original=false,false
if id and id~=actor then
skin.pin=nil
vice.confirm=nil
vice.manage=nil
switch(id)
cursor=54
framed=nil
failed=false
previous,timer,neutral=0,0,true
log("Restored "..(id==1 and "Lucia" or "Jason").." preset "..builds[build][1])
end
last=""
if not p and skin.pin then
publish(dt,true,true,true)
else
publish(dt,not p,true)
end
forcePublish=true
end
unavailable=not p
if not p and skin.job then skin.finish("Player unavailable") end
if not p then vice.manage=nil forcePublish=false return end
if show and blocked(p) then restoreLook() show=false original=false stopCamera() end
if show then
guardMenu()
menuInput(p,dt,pad,held,combo)
camState.scroll=gamepad and 0 or wheel("HUD_QUICK_SELECT_PREV_ITEM")-wheel("HUD_QUICK_SELECT_NEXT_ITEM")
if not pendingStop then
local ok,err=pcall(orbitTick,p,dt)
if not ok then stopCamera() failed=true log("Camera error "..tostring(err)) end
end
if show then controls.updateGuide() end
end
if demo.live then
local s=demo.live
if not show or vice.help or original or page()~=4 or actor~=1 or p~=s.p then
demo.stop()
elseif not pcall(demo.checkDance,s,dt) then demo.stop("Playback unavailable") end
end
if skin.job then
local ok=pcall(skin.step,dt)
if not ok then skin.finish("Refresh API unavailable") end
end
if fit.enabled and actor==1 then fitTick(p,dt,original) end
publish(dt,original,forcePublish)
if not show or skin.candidate then skin.watchCopy(p,dt) end
forcePublish=false
if not show and vice.progress<=0 and not lastAny and not lastOff and not writeFailed
and not tryOn.active and not pendingStop and not camera and not rendering
and not fit.list and not fit.saveKey and not saveDelay and not next(store.pending)
and not skin.job and not skin.pin and skin.choice[actor]==1 then
vice.sleeping,vice.watch=true,.625
end
end
vise.on_tick(function(dt)
local ok,reason=pcall(tick,dt)
if not ok or not show or unavailable then controls.unlock() end
if not ok then error(reason) end
end)
local function bind(x,s,k)
if not gamepad then return k end
return ps and s or x
end
local tabNames={"Lower Body","Torso","Details","Animations","Clothing","Build","Limbs","Skin","Slots","Overview"}
local titles={"LOWER BODY","TORSO & ARMS","SHAPE DETAILS","ANIMATIONS","CLOTHING FIT","MUSCLE & BODY FAT","LIMB MUSCLES","SKIN DEFINITION","SAVED PRESETS","FULL BODY PRESETS"}
local groups={"Shape","Muscle","Surface","Fit","Animations","Presets"}

local tips={"","Volume, proportions and arm size","Torso, hips, glutes and bust","Choose a category, then an animation.","Adjust this outfit without changing shape","Muscle base with Shape adjustments","Fine adjustments over your muscle base","Saved separately for Lucia and Jason","Shape, muscle and skin  /  No outfit changes","Matched Shape and Muscle presets"}
local fitNames={"Auto strength","Chest","Waist","Glutes","Thighs","Rear waistband"}
local firstRows,lastRows={1,5,13},{4,12,20}
local Theme={
background={.045,.042,.062}, dark={.090,.083,.118}, panel={.118,.104,.146},
pink={.98,.965,.925}, rose={.88,.84,.96}, orange={.99,.89,.65},
white={1,.99,.97}, muted={.77,.76,.81}, line={.24,.23,.28},
track={.32,.31,.36}, ink={.06,.05,.08}, negative={.76,.66,.98},
}
Theme.defaultDark={.55,.23,.04}
local ui=vise.ui
local fontPath="fitlab_vice/"
local fonts={}
local scale,offsetX,offsetY,opacity=1,0,0,1
local function font(size,display)
if not ui.load_font then return nil end
local pixels=math.max(6,math.floor(size*scale+.5))
local id=pixels+(display and 128 or 0)
if not fonts[id] then
local name=display and "BarlowCondensed-ExtraBoldItalic.ttf" or "BarlowCondensed-SemiBold.ttf"
fonts[id]=ui.load_font(fontPath..name,pixels)
end
return fonts[id]
end
local function rect(x,y,w,h,r,g,b,a,round)
ui.draw_rect(offsetX+x*scale,offsetY+y*scale,w*scale,h*scale,r,g,b,a*opacity,(round or 0)*scale)
end
local function box(x,y,w,h,c,round,a)
rect(x,y,w,h,c[1],c[2],c[3],a or 1,round)
end
local function text(x,y,s,c,size,display)
ui.draw_text(offsetX+x*scale,offsetY+y*scale,s,c[1],c[2],c[3],opacity,font(size or 16,display))
end
vice.widths={}
vice.upper={}

function vice.measure(s,f,size)
local id=f or size or 16
local widths=vice.widths[id]
if not widths then widths={} vice.widths[id]=widths end
local w=widths[s]
if not w and ui.measure_text then
w=ui.measure_text(s,f)
if w and w>0 then widths[s]=w end
end
return w
end
local function right(x,y,s,c,size,display)
local f=font(size or 16,display)
local w=vice.measure(s,f,size)
if not w or w<=0 then w=#s*(size or 16)*scale*.47 end
ui.draw_text(offsetX+x*scale-w,offsetY+y*scale,s,c[1],c[2],c[3],opacity,f)
end
local white,muted,mint,gold=Theme.white,Theme.muted,Theme.rose,Theme.orange
local function rule(y) box(40,y,424,1,Theme.line) end
local function hot(i,y)
if cursor==i then box(38,y-4,428,29,Theme.pink,6) end
end
local percent={[0]="0%"}
for i=-100,100 do if i~=0 then percent[i]=string.format("%+d%%",i) end end
local function ease(t) return 1-(1-t)^3 end
local sliderVisual={}
local selection={page=0,cursor=0,from=0,to=0,start=0,lastY=0}
local function selectedRow(i,y)
if i~=(vice.npc.p and 100+vice.npc.selected or cursor) then return end
local yNow=y
if selection.page==vice.renderPage then
if selection.cursor~=i then
selection.from,selection.to,selection.start=selection.lastY,y,vice.time
end
yNow=selection.from+(selection.to-selection.from)*ease(math.min(1,(vice.time-selection.start)/.10))
else
selection.from,selection.to,selection.start=y,y,vice.time
end
selection.page,selection.cursor,selection.lastY=vice.renderPage,i,yNow
box(38,yNow-5,428,29,Theme.pink,5)
end
local function slider(i,y,name,n,cap,positive,value)
local selected=(vice.npc.p and 100+vice.npc.selected or cursor)==i
if selected then selectedRow(i,y) end
local c=selected and Theme.ink or white
if not vice.upper[name] then vice.upper[name]=name:upper() end
text(50,y-4,vice.upper[name],c,17,true)
right(447,y-4,value,selected and Theme.ink or gold,17,true)
local target=positive and n/cap or .5+n/cap*.5
local v=sliderVisual[i]
if not v then v={target,target,target,vice.time} sliderVisual[i]=v end
local elapsed=vice.time-v[4]
local shown=elapsed>=.08 and v[2] or v[1]+(v[2]-v[1])*ease(elapsed/.08)
if target~=v[3] then
if math.abs(target-v[3])>.9 then shown=target end
v[1],v[2],v[3],v[4]=shown,target,target,vice.time
end
local zero=positive and 0 or .5
local left,rightEdge=math.min(zero,shown),math.max(zero,shown)
local x,w=50,397
box(x,y+15,w,3,selected and muted or Theme.track,1)
if rightEdge>left then
box(x+w*left,y+15,w*(rightEdge-left),3,selected and Theme.ink or (shown<zero and Theme.negative or white),1)
end

local base=i>=100 and 0 or vice.mark(i)
if not positive and math.abs(shown-zero)*w>1 and (base~=0 or n==0) then
box(x+w*.5-1,y+13,2,7,c,1)
end
if base~=n then
local pos=positive and base/cap or .5+base/cap*.5
box(x+w*limit(pos,0,1)-1.5,y+11,3,11,selected and Theme.defaultDark or gold,1)
end
box(x+w*shown-2,y+12,4,9,c,2)
end
vice.nav={}
vice.icons={}
for i=1,#groups do vice.icons[i]=fontPath.."tab-"..(i-1)..".png" end
for _,order in ipairs(pages) do
local nav={main={},sub={}}
for _,id in ipairs(order) do
local group=category[id]
if not nav.sub[group] then
nav.main[#nav.main+1]=group
nav.sub[group]={}
end
local list=nav.sub[group]
list[#list+1]=id
end
vice.nav[order]=nav
end
function vice.centerLabel(cx,y,label,size,c)
local f=font(size,false)
local width=vice.measure(label,f,size)
if not width or width<=0 then width=#label*size*scale*.43 end
ui.draw_text(offsetX+cx*scale-width*.5,offsetY+y*scale,label,c[1],c[2],c[3],opacity,f)
end
function vice.tabs(order,tab,custom)
local nav=custom or vice.nav[order]
local group=(custom and custom.category or category)[tab]
local cell=436/#nav.main
for i,k in ipairs(nav.main) do
local x=34+(i-1)*cell
local cx=x+cell*.5
local active=k==group
local c=active and Theme.ink or muted
if active then box(x+1,66,cell-2,58,white,5) end
local drawn=ui.draw_image and ui.draw_image(vice.icons[k],offsetX+(cx-12)*scale,
offsetY+72*scale,24*scale,24*scale,c[1],c[2],c[3],opacity)
vice.centerLabel(cx,(drawn==false or not ui.draw_image) and 86 or 98,groups[k],14,c)
end
rule(132)
local list=nav.sub[group]
local width=428/#list
for i,id in ipairs(list) do
local cx=38+(i-.5)*width
vice.centerLabel(cx,141,(custom and custom.names or tabNames)[id],16,id==tab and white or muted)
if id==tab then box(cx-34,165,68,2,Theme.rose,1) end
end
end
local function header()
box(24,0,456,58,Theme.panel,2)
text(44,4,"FIT LAB",white,39,true)
right(456,6,actor==1 and "Lucia" or "Jason",muted,21)
right(456,32,gamepad and (ps and "PLAYSTATION" or "XBOX") or "KEYBOARD",white,14,true)
box(24,56,456,2,Theme.rose)
end
vice.iconsAt=0
function vice.fetchIcons()
if vice.time<vice.iconsAt then return end
local get=vise.gameui and vise.gameui.game_atlas
if not get or not ui.draw_game_atlas then vice.iconsAt=math.huge return end
local ok,a,why=pcall(get)
vice.loadingIcons=why=="building"
vice.iconsAt=vice.time+(vice.loadingIcons and .08 or 10)
if not ok or type(a)~="table" or type(a.icons)~="table" or
type(a.width)~="number" or type(a.height)~="number" or a.width<=0 or a.height<=0 then return end
local cache={}
for name,r in pairs(a.icons) do
if type(name)=="string" and name:sub(1,4)=="btn_" and type(r)=="table" then
local x,y,w,h=r[1],r[2],r[3],r[4]
if type(x)=="number" and type(y)=="number" and type(w)=="number" and type(h)=="number"
and w>0 and h>0 and x>=0 and y>=0 and x+w<=a.width and y+h<=a.height then
cache[name]={x/a.width,y/a.height,(x+w)/a.width,(y+h)/a.height,w,h}
end
end
end
if next(cache) then vice.atlas=cache vice.loadingIcons=false end
end
vice.xkeys={A="btn_a",B="btn_b",X="btn_x",Y="btn_y",LB="btn_lb",RB="btn_rb",LT="btn_lt",RT="btn_rt",
LS="btn_ls",RS="btn_rs",L3="btn_l3",R3="btn_r3",VIEW="btn_view",PAD="btn_dpad",UP="btn_dpad_up",
LEFT="btn_dpad_left",RIGHT="btn_dpad_right"}
vice.pkeys={A="btn_cross",B="btn_circle",X="btn_square",Y="btn_triangle",LB="btn_l1",RB="btn_r1",
LT="btn_l2",RT="btn_r2",VIEW="btn_create"}
vice.ptext={A="Cross",B="Circle",X="Square",Y="Triangle",LB="L1",RB="R1",LT="L2",RT="R2",VIEW="Create",LS="LS",RS="RS",L3="L3",R3="R3"}
vice.common={L3="LS",R3="RS",PAD="D-pad",UP="Up",LEFT="Left",RIGHT="Right",VIEW="View"}
function vice.glyph(x,y,k,size)
local atlas=vice.atlas
if not atlas then return false end
local icon=ps and vice.pkeys[k] or nil
if not ps or k=="PAD" or k=="LEFT" or k=="RIGHT" or k=="UP" then icon=vice.xkeys[k] end
local r=icon and atlas[icon]
if ps and k=="VIEW" and vice.share then r=atlas.btn_share end
if not r and not ps and k=="L3" then r=atlas.btn_ls end
if not r and not ps and k=="R3" then r=atlas.btn_rs end
if not r then return false end
local factor=size*scale/math.max(r[5],r[6])
local w,h=r[5]*factor,r[6]*factor
local ok,drawn=pcall(ui.draw_game_atlas,offsetX+(x+size*.5)*scale-w*.5,offsetY+(y+size*.5)*scale-h*.5,
w,h,r[1],r[2],r[3],r[4],1,1,1,opacity)
return ok and drawn==true
end
function vice.key(x,y,k,size)
size=size or 21
if vice.glyph(x,y,k,size) then return x+size+6 end
if vice.loadingIcons and vice.progress<1 then return x+size+6 end
local label=ps and k=="VIEW" and vice.share and "Share" or ps and vice.ptext[k] or vice.common[k] or k
local width=math.max(size,#label*7+9)
box(x,y,width,size,Theme.panel,4)
text(x+4,y,label,white,15,true)
return x+width+6
end
function vice.action(x,y,k,label,color,size,bold)
text(vice.key(x,y,k,size),y,label,color or white,size or 17,bold)
end
function vice.combo(x,y,k1,k2,sep)
local nx=vice.key(x,y,k1,19)
text(nx,y,sep or "+",white,16,true)
return vice.key(nx+13,y,k2,19)
end
local function footerButton(x,y,glyph,label)
text(vice.key(x,y,glyph),y,label,white,17,true)
end
local function drawHelp()
if vice.help then
box(38,194,428,303,Theme.dark,7)
text(51,203,"CONTROLS",white,27,true)
if gamepad then
vice.action(51,244,"PAD","Up/down selects   Left/right adjusts")
text(vice.combo(51,272,"LB","RB","/"),272,"Previous / next page",white,17)
vice.action(51,300,"RS","Orbit")
text(vice.combo(155,300,"LT","RT","/"),300,"Zoom",white,17)
vice.action(313,300,"R3","Centre")
if page()~=9 and page()~=10 and (page()~=5 or fit.enabled) then vice.action(51,328,"L3","Reset section") end
text(51,356,"Full reset",muted,17)
text(vice.combo(223,356,"LB","Y"),356,"Native body",white,17)
footerButton(51,384,"A","Save slot 1")
footerButton(220,384,"X","Load slot 1")
text(51,412,ps and (vice.share and "L1 + L3   Undo       L1 + Share   Hide UI" or "L1 + L3   Undo       L1 + Create   Hide UI") or "LB + LS   Undo       LB + View   Hide UI",white,17,true)
else
text(51,244,"Arrows   Select / adjust",white)
text(51,272,"Tab / Shift + Tab   Next / previous page",white)
text(51,300,"WASD   Orbit    + / -   Zoom    R   Centre",white)
if page()~=9 and page()~=10 and (page()~=5 or fit.enabled) then text(51,328,"T   Reset section",white) end
text(51,356,"Home twice   Native body",white)
text(51,384,"S   Save slot 1    L   Load slot 1",white)
text(51,412,"Ctrl + Z   Undo         H   Hide UI",muted)
end 
text(51,467,gamepad and (ps and "L1 + D-pad up/down   Jump category" or "LB + D-pad up/down   Jump category") or "Page Up / Down   Jump category",white,16)
text(51,440,string.format("L/R   Scale %d%%    U/D   Opacity %d%%",vice.scale*100+.5,vice.opacity*100+.5),muted)
end
end
vice.closeLabel="CTRL + SHIFT + "..string.char(vice.openKey)
local function drawFooter(tab,order,index,bottom)
box(39,533,426,2,Theme.pink,1)
if tab==5 and not fit.enabled and not vice.help then
if gamepad then footerButton(48,547,"A","ENABLE") footerButton(333,547,"B","CLOSE")
else text(47,548,"ENTER   ENABLE",white,17,true) text(333,548,vice.closeLabel,white,17,true) end
elseif gamepad then
text(vice.key(48,547,"X"),547,vice.help and "LOAD" or "COMPARE",white,15,true)
if not vice.help and tab~=9 then footerButton(191,547,"Y",tab==8 and "SELECT NATIVE" or "RESET ROW") end
footerButton(333,547,"B",vice.help and "BACK" or "CLOSE")
else
text(47,548,vice.help and "L   LOAD CUSTOM" or "B   COMPARE",white,17,true)
text(192,548,(vice.help or tab==9) and "HOME x2   NATIVE" or tab==8 and "DEL   NATIVE" or "DELETE   RESET",white,17,true)
text(333,548,vice.help and "F1   BACK" or vice.closeLabel,white,17,true)
end
if not vice.help then
if gamepad then text(vice.combo(202,614,"LB","Y"),616,"NATIVE BODY",muted,15,true)
elseif tab~=9 then text(202,616,"HOME x2   NATIVE BODY",white,15,true) end
end
rule(580)
local px=47
if gamepad then
px=vice.combo(px,586,"LB","RB","/")
text(vice.combo(323,586,"LB","R3"),587,"HELP",muted,16,true)
if vice.help then vice.action(232,615,"VIEW","ALT HELP",muted,16,true) end
else right(454,587,"F1  HELP",white,15,true) end
text(px,587,(gamepad and "" or "TAB  ").."PAGE  "..index.."/"..#order.."   "..tabNames[tab]:upper(),gamepad and muted or white,15,true) 
if vice.help then
if gamepad then footerButton(47,615,"A","SAVE SLOT 1") else text(47,617,"S   SAVE SLOT 1",white,15,true) end
elseif tab==5 and fit.enabled then
if gamepad then vice.action(47,615,"L3","RECHECK FIT",gold,16,true) else text(47,617,"T  RECHECK FIT",white,15,true) end
end
right(454,bottom-19,"DETAIL LAB",muted,13,true)
end
function vice.outfitButtons()
if gamepad then
text(vice.combo(48,405,"LB","A"),405,"Save current fitting outfit",white,17,true)
text(vice.combo(48,453,"LB","X"),453,"Restore outfit",white,17,true) 
else
text(48,406,bind("LB + A","L1 + Cross","Shift + T").."   Save current fitting outfit",muted)
text(48,454,bind("LB + X","L1 + Square","U").."   Restore outfit",tryOn.active and mint or muted)
end
end
function vice.npc.draw()
local n=vice.npc
box(24,0,456,686,Theme.background,4,.94)
box(24,0,456,58,Theme.panel,2)
text(44,4,"FIT LAB",white,39,true)
right(456,10,n.model=="0X95460BFDB3907738" and "MANDY" or n.model=="0X63073D1EE4A0783A" and "VICKI" or "NPC  /  LAB",gold,19,true)
box(24,56,456,2,Theme.rose)
right(456,32,gamepad and (ps and "PLAYSTATION" or "XBOX") or "KEYBOARD",white,14,true)
local active=n.slot and #n.sections or n.page
vice.tabs(nil,active,n.nav)
offsetY=offsetY+40*scale
if vice.manage then vice.drawManage() return end
local pos=1
for i,k in ipairs(n.nav.order) do if k==active then pos=i break end end
rule(566)
text(46,581,gamepad and (ps and "L1 / R1   Change page" or "LB / RB   Change page") or "Shift + Tab / Tab   Change page",white,16,true)
right(450,581,"PAGE  "..pos.."/"..#n.nav.order,muted,16,true)
text(46,612,n.slot and (n.id==1 and "Lucia replacement" or n.id==2 and "Jason replacement" or "Custom player model") or "F2   NPC mode     /     Native skin",muted,15)
right(450,612,n.model:sub(-8),muted,15)
if n.slot then
text(46,151,"NPC PRESETS",white,24,true)
right(450,156,n.slot.."/5",muted,16)
text(46,194,gamepad and "D-pad right   Rename / share / import" or "M   Rename / share / import",gold,17,true)
rule(223)
vice.drawSlots(n.slots,n.slot)
text(47,531,tryOn.timer>0 and tryOn.notice or bind("B","Circle","Esc").."   Back to sliders",mint,17)
return
end
local rows=n.nav.rows[active]
text(46,151,(active==7 and "BODY FAT" or (n.nav.category[active]==2 and "MUSCLE  /  " or "")..n.nav.names[active]:upper()),white,24,true)
vice.renderPage=100+active
for j,i in ipairs(rows) do
if i==n.selected then right(450,156,j.."/"..#rows,muted,16) end
local r=n.list[i]
local value=n.values[r.index]
slider(100+i,195+(j-1)*37,r.label,value,vice.shareKit.cap(r.index),false,string.format("%+d%%",value))
end
if #n.list==0 then text(46,202,"No compatible controls detected",muted,19) end
rule(448)
text(46,451,store.pending[n.key] and "Save pending" or n.problem or n.compare and "Comparing with native model" or (n.list[n.selected] and (n.list[n.selected].status or n.list[n.selected].native and "Native shape control") or "Skeleton / effect depends on animation"),gold,16)
if gamepad then
footerButton(47,475,"X","Compare")
footerButton(195,475,"Y","Reset")
footerButton(344,475,"B","Close")
text(47,522,ps and "L1 + Triangle   Reset model      Cross   Rescan" or "LB + Y   Reset model       A   Rescan",white,16)
else
text(47,475,"Hold B   Compare     Delete   Reset     Esc   Close",white,16)
text(47,522,"Home   Reset model      Enter   Rescan",white,16)
end
end

function vice.drawManage()
local m,kit=vice.manage,vice.shareKit
local e=m.entry
local editing=m.mode=="name" or m.mode=="code"
local title=kit.titles[m.mode]
text(46,156,title,white,25,true)
right(451,162,(e.model and "NPC" or actor==1 and "LUCIA" or "JASON").." / 0"..e.number,gold,16,true)
rule(195)
if m.mode=="list" then
text(49,209,e.name~="" and e.name or e.title,white,22,true)
text(49,239,e.detail,muted,17)
for i,s in ipairs(kit.actions) do
local y=289+(i-1)*52
local selected=m.index==i
box(40,y,424,44,selected and Theme.pink or Theme.panel,6)
text(55,y+9,s,selected and Theme.ink or white,19,true)
end
text(49,458,"Share the saved look. Names stay local.",muted,17)
elseif m.mode=="confirm" then
text(49,230,"INCOMING LOOK",muted,16,true)
if e.model then
local values=kit.npcValues(m.raw)
if #values>6 then text(49,342,"Includes detailed NPC settings",gold,15) end
for i=1,6 do
local g=vice.npc.groups[i]
local x=49+((i-1)%2)*203
local y=264+math.floor((i-1)/2)*29
text(x,y,g[1],white,17,true)
right(x+175,y,string.format("%+d%%",values[i]),gold,17,true)
end
else
text(49,265,m.preview.title,white,23,true)
text(49,302,m.preview.detail,gold,19,true)
end
text(49,370,e.raw and "Replace this slot and its name?" or "Save to this empty slot?",white,19,true)
text(49,412,"Choose Load after importing to apply it.",muted,17)
else
local s=m.code and m.mode=="export" and m.code or m.value
if m.mode=="name" then
text(50,232,s=="" and "Automatic name" or s,white,23,true)
text(50,276,"Up to 16 characters. Clear for automatic.",muted,16)
else
kit.lines(m,s)
local start=editing and math.max(1,math.ceil(#s/20)-3) or 1
for i=start,math.ceil(#s/20) do
local line=m.lines[i]
text(42,207+(i-start)*(editing and 23 or 32),line,white,editing and 17 or 21,true)
end
if editing then
if gamepad then vice.action(48,302,"L3","Paste code",gold,17,true)
else text(48,302,"Ctrl + V   Paste code",white,17,true) end
right(450,302,#s.." characters",muted,15)
else
if gamepad then vice.action(48,457,"L3","Copy code",gold,18,true)
else text(48,457,"Ctrl + C   Copy code",white,18,true) end
right(450,457,#s.." characters",muted,16)
end
end
if editing then
local chars=m.mode=="name" and kit.names or kit.alpha
for i=1,#chars do
local x,y=48+((i-1)%8)*52,330+math.floor((i-1)/8)*31
local ch=chars:sub(i,i)
if i==m.pos then box(x,y,43,28,Theme.pink,4) end
text(x+13,y+2,ch==" " and "_" or ch,i==m.pos and Theme.ink or white,18,true)
end
end
end
if m.error then text(49,495,m.error,gold,17,true) end
rule(532)
local action=editing and "Add" or m.mode=="confirm" and "Import" or m.mode=="export" and "Done" or "Select"
if gamepad then
footerButton(47,552,"A",action)
if editing then footerButton(142,552,"X","Erase") footerButton(251,552,"Y",m.mode=="name" and "Save" or "Check") end
footerButton(373,552,"B","Back")
else
text(47,552,editing and "Type   /   Backspace   /   Enter to confirm   /   Esc" or "Enter   "..action.."       Esc   Back",white,16,true)
end
end

function vice.drawSlots(list,selected)
for i,entry in ipairs(list or vice.slots[actor]) do
local y=242+(i-1)*47
local active=selected==i or (not selected and cursor==48+i)
box(39,y-4,426,40,active and Theme.pink or Theme.panel,6)
text(49,y+4,"0"..i,active and Theme.ink or gold,18,true)
text(85,y+(entry.name~="" and -3 or 4),entry.name~="" and entry.name or entry.title,active and Theme.ink or white,16,true)
if entry.name~="" then text(85,y+15,entry.title,active and Theme.ink or muted,14) end
right(450,y+(entry.name~="" and 15 or 4),store.pending[entry.key] and "Save pending" or entry.detail,active and Theme.ink or muted,15)
end
if gamepad then
footerButton(47,475,"A","Load")
vice.action(175,475,"L3","Save current look",gold,17,true)
else text(47,475,bind("A","Cross","Enter").."   Load      "..bind("LS","L3","S").."   Save current look",white,17,true) end
end
function vice.drawFullBody()
local i=vice.activePair()
local entry=profiles[actor].pairs[i]
local body,muscle=vice.fullBodyIndices(entry)
local title=vice.fullBodyMatches(body,muscle) and entry[1] or "Custom"
box(39,246,426,46,Theme.pink,6)
text(57,254,"< "..title:upper().." >",Theme.ink,26,true)
local mix=profiles[actor].phys[1]
text(49,351,"SHAPE    "..builds[build][1]..(vice.matchesShape(build) and "" or "  (edited)"),white,19,true)
text(49,385,"MUSCLE   "..mixes[mix][1]..(vice.matchesMuscle(mix) and "" or "  (edited)"),white,19,true)
text(49,436,"Fine-tune on the Shape and Muscle pages.",muted)
end
function vice.rowIndicator(tab)
local label
if tab==10 then
label=controls.rank(profiles[actor].pairs,vice.activePair()).."/"..#profiles[actor].pairs
elseif tab==8 then
label=skin.browsed(actor).."/"..skin.count(actor)
elseif tab==9 then
label="SLOT "..(cursor-48).."/"..#vice.slots[actor]
elseif tab==4 then
label="ROW "..(cursor==55 and 1 or cursor==23 and 2 or 3).."/3"
else
label="ROW "..(cursor-firstRow[tab]+1).."/"..(finalRow[tab]-firstRow[tab]+1)
end
right(451,205,label,muted,15,true)
end
function vice.confirmAction(x,y,label,c)
if gamepad then vice.action(x,y,"A",label,c,21,true)
else text(x,y,"Enter   "..label,c,21,true) end
end
function vice.drawAnimations()
local entry=demo.clips[demo.choice]

hot(55,235)
text(50,235,entry.heading,cursor==55 and Theme.ink or white,18,true)
right(446,235,entry.groupText,cursor==55 and Theme.ink or gold,18,true)
hot(23,270)
text(50,270,entry.label,cursor==23 and Theme.ink or white,18,true)
right(446,270,entry.clipText,cursor==23 and Theme.ink or gold,18,true)
slider(24,309,"Playback speed",demo.speed-50,100,true,demo.speed.."%")
box(40,351,423,42,Theme.pink,6)
vice.confirmAction(55,360,demo.live and "STOP TEST" or "PLAY TEST",Theme.ink)
text(48,410,demo.status,gold,19,true)
local pending=demo.live and demo.live.speed~=demo.speed
text(48,473,pending and "New speed applies on next play" or (demo.clips[demo.choice].tip or "Loops until stopped or clip changed"),muted,16)
end
function vice.drawHint(tab)
if gamepad and vice.time>=vice.resetUntil and tryOn.timer<=0 and not original and not vice.help then
if vice.lbDown and vice.numericRow() then
local x=vice.key(46,503,"LB",19)
text(x,504,"+",mint,16,true)
x=vice.key(x+14,503,"LEFT",19)
text(x,504,"MIN",mint,16,true)
vice.action(x+52,503,"RIGHT","MAX",mint,19,true)
return
elseif cursor==48 then
vice.action(46,503,"L3","Optional Surface overlay  /  90s",mint,17)
return
elseif tab==5 and fit.enabled then
vice.action(46,503,"A","Disable fit and keep settings",mint,17)
return
end
end
local hint=cursor==1 and "Left / right to browse body presets" or cursor==2 and "Left / right to browse this preset" or "Up / down selects   /   Left / right adjusts"
if cursor==3 then hint="Above 26%, some volume shifts to the sides" end
if cursor==7 and actor==2 or cursor==15 then hint="Adds bulk to the back, waist and arms" end
if cursor==8 and actor==2 or cursor==16 then hint="Adjusts waist, back and abdomen fullness" end
if cursor==9 and actor==2 or cursor==17 then hint="Tightens the waist and flattens the abdomen" end
if cursor==18 then hint="Adjusts width at the sides of the hips" end
if cursor==19 then hint="Changes the curve of the glutes" end
if cursor==20 then hint="Changes how far the glutes extend back" end
if cursor==21 then hint="Changes the curve of the bust" end
if cursor==22 then hint="Adjusts fullness across the bust" end
if cursor==31 then hint="Choose a mix or Neutral to clear physique"
elseif cursor==32 then hint="Global base uses up to 60% per muscle"
elseif cursor==33 then hint="All 12 regions. Fine-tune in Shape."
elseif cursor==48 then hint=bind("LS","L3","T").."   Optional Surface overlay  /  90s"
elseif cursor==54 then hint="Left / right selects a Shape and Muscle pairing"
elseif cursor>=49 then hint=gamepad and "D-pad right   Rename / share / import" or "M   Rename / share / import"
elseif cursor>=34 then
local q=profiles[actor].phys
hint="Combined muscle strength   "..string.format("%+d%%",strength(q,cursor-30))
end
if cursor>=3 and cursor<=22 and v[cursor-2]<0 then
hint="Reduction depends on the game's current body"
end
if cursor==1 then hint="Natural clears Shape only" end
if cursor==54 then hint="Left / right selects a look, smallest to largest." end

if (cursor==40 or cursor==41) and actor==1 then hint="Biceps and upper arms share a control" end
if tab==4 then hint="Up / down selects a row   /   Left or right changes it" end
if tab==5 then hint=fit.enabled and bind("A","Cross","Enter").."   Disable fit and keep settings" or "Starts off each session" end
if vice.lbDown and vice.numericRow() and not vice.help then hint=bind("LB","L1","LB").." + D-pad left / right    MIN / MAX" end
if vice.help then hint=gamepad and (ps and "Hold Square outside help to compare" or "Hold X outside help to compare") or "Esc   Back     B   Toggle Compare outside help" end
if vice.help then hint="F2   NPC mode     F3   Prompts / "..controls.modes[controls.mode+1] end
if not vice.help and (tab<=3 or tab==6 or tab==7 or tab==10) then
if controls.bodyWait and vice.time>controls.bodyWait then hint="No reply / check CharacterAtelier.asi"
elseif controls.bodyIssue then hint=controls.bodyIssue end
end
text(46,504,vice.time<vice.resetUntil and "Press Home again to restore native body" or tryOn.timer>0 and tryOn.notice or original and (vice.padCompare and (ps and "Release Square to return to your edits" or "Release X to return to your edits") or "Press B again to return to your edits") or hint,mint)
end
vise.ui.on_hud(function()
if vice.hidden and show then return end
if vice.progress<=0 and not skin.pin then return end
local tab=page()
vice.renderPage=tab
local w,h=1920,1080
if ui.viewport_size then
local vw,vh=ui.viewport_size()
if vw and vh and vw>0 and vh>0 then w,h=vw,vh end
end
scale=math.min(w/900,h*.90/720,h/1080*vice.scale)
if vice.widthScale~=scale then vice.widthScale=scale vice.widths={} end
local fade=ease(vice.progress)
offsetX=30*scale-24*scale-(1-fade)*28*scale
offsetY=54*scale
opacity=fade*vice.opacity
if vice.npc.p then vice.npc.draw() return end
if skin.pin then
offsetX,offsetY,opacity=w-455*scale,20*scale,vice.opacity
box(0,0,435,122,Theme.background,9)
text(14,8,"FIT LAB   /   "..(actor==1 and "LUCIA" or "JASON").."   /   "..skin.names[skin.choice[actor]],gold,20,true)
text(14,37,owner and (skin.status or "Waiting for torso request") or "Player unavailable / selection paused",white,17)
text(14,91,skin.sent and "Preview candidate found / check shape" or "Body preview detection is automatic",muted,16)
text(14,65,"Browse: "..skin.names[skin.browsed(actor)].." / Confirm in Surface",muted,16)
return
end
local compact=tab==8 or tab==5
local bottom=compact and 660 or 646
box(24,0,456,bottom+40,Theme.background,3,.94)
header()
local alert=unavailable and "No player" or (next(store.pending) or writeFailed) and "Save failed" or original and "Compare" or failed and "No camera"
if alert then text(317,30,alert,gold,16,true) end
if unavailable then text(44,92,"Choose Lucia or Jason in free roam.",muted) return end
local order,index=currentPage()
vice.tabs(order,tab)
offsetY=offsetY+40*scale
if vice.manage and tab==9 then vice.drawManage() return end
if tab==1 then
for i=1,2 do
local y=142+(i-1)*27
if i==cursor then box(39,y-4,426,27,Theme.pink,4) end
box(40,y-3,424,25,Theme.dark,3)
if i==cursor then box(43,y+1,3,19,Theme.pink,1) end
text(50,y,i==1 and "Body shape" or actor==1 and "Breast preset" or "Torso preset",white)
local bust=busts[chest]
local bustCustom=not bust or v[5]~=bust[2] or v[6]~=bust[3] or v[7]~=bust[4]
local title=i==1 and (vice.matchesShape(build) and builds[build][1] or "Custom") or (bustCustom and "Custom" or bust[1])
text(182,y,"< "..title:upper().." >",gold,18,true)
right(448,y,i==1 and (controls.rank(builds,build).."/"..#builds) or (chest==0 and "-" or controls.rank(busts,chest)).."/"..#busts,muted,16,true)
end
else
if tab==6 then
local bulk=v[actor==1 and 13 or 5]
local fat=v[actor==1 and 14 or 6]
text(45,159, "Shape blend   Bulk "..percent[bulk].."   Fullness "..percent[fat],muted)
else text(45,159,tips[tab],muted) end
end
rule(191)
text(46,198,titles[tab],white,26,true)
if tab~=5 or fit.enabled then vice.rowIndicator(tab) end

if tab==10 then
vice.drawFullBody()
elseif tab==9 then
vice.drawSlots()
elseif tab==8 then
local tier=skin.browsed(actor)
hot(48,247)
text(50,247,"Definition",Theme.ink)
text(202,247,"< "..skin.names[tier].." >",Theme.ink)
local status=skin.status
if skin.job then status="Applying "..skin.names[skin.job.tier].."..."
elseif tier~=skin.choice[actor] then status="Pending   /   Current: "..skin.names[skin.choice[actor]] end
if store.pending["surface"..actor] then status="Save pending - retrying" end
text(49,290,status or (tier==1 and "Native skin selected" or "Ready to request refresh"),gold)
rule(335)
vice.confirmAction(49,350,"APPLY & REFRESH",white)
text(49,384,skin.result or "Browse freely. Confirm to apply.",muted)
text(49,417,"If unchanged, open the wardrobe.",muted)
text(49,450,"Confirm a different outfit, then exit.",muted)
elseif tab>=6 then
local q=profiles[actor].phys
local mix=mixes[q[1]]
local changed=not vice.matchesMuscle(q[1])
local first=tab==6 and 1 or 10
for i=first,tab==6 and 9 or 17 do
local y=236+(i-first)*29
if i==1 then
hot(31,y)
text(50,y,"Physique preset",cursor==31 and Theme.ink or white)
text(184,y,"< "..(changed and "CUSTOM" or mix[1]:upper()).." >",cursor==31 and Theme.ink or gold,17,true)
right(447,y,controls.rank(mixes,q[1]).."/"..#mixes,cursor==31 and Theme.ink or muted,16,true)
else
slider(30+i,y,physNames[i],q[i],100,false,percent[q[i]])
end
end
elseif tab==4 then
vice.drawAnimations()
elseif tab==5 and not fit.enabled then
right(450,204,"OFF",muted,18,true)
box(40,245,423,42,Theme.pink,6)
vice.confirmAction(55,254,"ENABLE CLOTHING FIT",Theme.ink)
text(48,310,"Adds room to supported garments.",white,18)
text(48,339,"Saved outfit settings resume when enabled.",muted,17)
rule(380)
text(48,396,"PERFORMANCE",gold,19,true)
text(48,427,"Active fit targets up to 23 script updates/sec",white,17)
text(48,452,"with the menu closed. Actual rate varies by FPS.",muted,16)
elseif tab==5 then
text(240,205,fit.key=="" and "ON  /  Session" or "ON  /  "..fit.key:sub(6),mint,16,true)
for i,k in ipairs(fitNames) do
local n=fit.levels[i]
slider(i+24,235+(i-1)*31,k,n,i==1 and 100 or 20,true,n..(i==1 and "%" or " mm"))
end
text(47,420,fit.status,fit.status=="No stable fit" and gold or mint)
local region=cursor-24
local m=fitAmounts()
if region==6 then
text(47,447,string.format("Rear +%.1f mm   /   %d bones   /   20 mm cap",1000*m[6],fit.counts[6] or 0),muted)
elseif region>1 then
text(47,447,string.format("Target %.1f mm    /    %d responsive bones",1000*m[region],fit.counts[region] or 0),muted)
else text(47,447,"Auto follows the body. Manual adds room.",muted) end
text(47,474,"Menu closed   /   Active fit targets ~23 updates/sec",gold,15,true)
else
local first=firstRows[tab]
local lastIndex=lastRows[tab]
for i=first,lastIndex do
slider(i+2,241+(i-first)*(tab==1 and 44 or 31),rows[i],v[i],capFor(i),false,percent[v[i]])
end
if tab==1 then
rule(394)
vice.outfitButtons()
text(gamepad and vice.key(48,429,"L3",18) or 48,430,(gamepad and "" or "T   ").."Fitting outfit   /   "..(tryOn.active and "Preview on" or tryOn.saved[actor] and "Saved outfit" or "Save outfit first"),tryOn.active and muted or mint)
text(48,478,"Muscle base    "..mixes[profiles[actor].phys[1]][1],mint)
end
end
drawHelp()
rule(498)
vice.drawHint(tab)
drawFooter(tab,order,index,bottom)
end)
vise.on_unload(function()
controls.unlock()
vice.npc.leave()
vice.npc.partner(nil)
skin.closing=true

demo.stop()
skin.pin=nil
skin.releaseCopy()
skin.finish(nil)
flushFit()
flush()
store.retry(2)
if tryOn.active and vise.native.available() then restoreLook() end
stopCamera()
fit.enable(false)
publish(0,true,true)
end)
publish(0,true,true)
log("Fit Lab Detail Lab ready. Open from Pause or the configured keyboard shortcut.")
















