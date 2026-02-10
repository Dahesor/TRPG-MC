scoreboard players operation $this port = @s port
scoreboard players set @s port 0
execute if score $this port matches 2147483647 run scoreboard players set @s sending_player 0
execute if score $this port matches 2147483647 run return run function trpgmc:menu/op/pages/rooms
execute unless score @s player_state matches -1 run return fail
scoreboard players set @s screen -1
execute at @s run playsound ui.button.click ui @s ~ ~ ~ 1 1.3 1

scoreboard players operation @s sending_player = $this port
scoreboard players enable @s target_room

execute as @a if score @s uid = $this port run tag @s add text_parsing
data modify entity 0-0-0-0-1 text set value {selector:"@a[tag=text_parsing]"}
tag @a remove text_parsing
data modify storage run: name set from entity 0-0-0-0-1 text.insertion

data modify storage dialog: dialog.dialog set value {type:"confirmation",\
    title:[{color:"green",text:"移动 "},{"object":"player",player:"",color:"white",extra:[""]}," 到……"],\
    pause:false,can_close_with_escape:true,after_action:"none",\
    no:{label:"取消",action:{type:"run_command",command:"/trigger port set 2147483647"}},\
    yes:{label:{text:"切换隐藏",color:"#ff6363"},action:{type:"run_command",command:"/trigger input set -4"}},\
    body:[\
    ],\
}

data modify storage dialog: dialog.dialog.title[1].player set from storage run: name
data modify storage dialog: dialog.dialog.title[1].extra[0] set from storage run: name

data modify storage trpgmc:main proc_view set from storage trpgmc:main list_view
function trpgmc:menu/op/pages/gen/rooms/each_room

function trpgmc:menu/op/show_any with storage dialog: dialog