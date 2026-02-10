scoreboard players add #slot data 1
execute if score #slot data matches 2.. run scoreboard players set #slot data 0

tag @s add text_parsing
data modify entity 0-0-0-0-1 text set value {selector:"@a[tag=text_parsing]"}
tag @s remove text_parsing
data modify storage run: name set from entity 0-0-0-0-1 text.insertion

data modify storage trpgmc:main text set value ["",{object:"player",player:""}," ",{text:"",click_event:{action:"run_command",command:"return 1"},color:"white"}]
data modify storage trpgmc:main text[1].player set from storage run: name
data modify storage trpgmc:main text[3].text set from storage run: name
execute if entity @s[tag=hidden] run data modify storage trpgmc:main text[3].color set value "red"
execute if score @s player_state matches -1 run data modify storage trpgmc:main text[3].color set value "yellow"

# run: uid -> {id:0}
execute store result storage run: uid.id int 1 run scoreboard players get @s uid
function trpgmc:menu/op/pages/gen/rooms/__player_uid with storage run: uid

execute if score #slot data matches 0 run data modify storage dialog: dialog.dialog.body[-1].contents append value ["\n","","        ",""]

execute if score #slot data matches 0 run data modify storage dialog: dialog.dialog.body[-1].contents[-1][1] set from storage trpgmc:main text

execute if score #slot data matches 1 run data modify storage dialog: dialog.dialog.body[-1].contents[-1][3] set from storage trpgmc:main text