execute if entity @s[tag=hidden] run return fail

data modify storage trpgmc:main text set value ["§4[KP] ",{object:"player",player:""}," ",{text:"",color:"yellow"},"","\n\n\n"]

tag @s add text_parsing
data modify entity 0-0-0-0-1 text set value {selector:"@a[tag=text_parsing]"}
tag @s remove text_parsing
data modify storage run: name set from entity 0-0-0-0-1 text.insertion

data modify storage trpgmc:main text[1].player set from storage run: name
data modify storage trpgmc:main text[3].text set from storage run: name
execute if entity @s[tag=svc_api.talked] run function trpgmc:menu/user/pages/gen/talking

data modify storage trpgmc:main pl.kp append from storage trpgmc:main text