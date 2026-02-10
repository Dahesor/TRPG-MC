scoreboard players operation $this room = @s room
execute as @a if score @s room = $this room run tag @s add __in_this_room
tag @a[tag=__in_this_room] add _room_loaded

data modify storage trpgmc:main pl set value {hidden:[""],normal:[""],kp:[""]}

execute as @a[tag=__in_this_room,scores={player_state=1..10}] run function trpgmc:menu/user/pages/gen/player
execute as @a[scores={player_state=-1}] if score @s room = $this room run function trpgmc:menu/user/pages/gen/kp

function trpgmc:core/data/select

data modify storage dialog: dialog.dialog set value {type:"notice",title:["房间：",""," ",{text:"",color:"gray",extra:[""]}],\
    pause:false,can_close_with_escape:false,after_action:"none",\
    action:{label:"",action:{"type":"run_command",command:"/trigger input set -1"}},\
    body:[\
        {type:"plain_message",contents:[""]}\
    ],\
}

data modify storage dialog: dialog.dialog.title[1] set from storage trpgmc:main Rooms[0].display
data modify storage dialog: dialog.dialog.title[-1].extra set from storage trpgmc:main Rooms[0].hash_tag

data modify storage dialog: dialog.dialog.body[0].contents append from storage trpgmc:main pl.kp
data modify storage dialog: dialog.dialog.body[0].contents append from storage trpgmc:main pl.normal

function trpgmc:menu/user/show_player with storage dialog: dialog

tag @a[tag=__in_this_room,scores={player_state=1..10}] remove __in_this_room
execute as @a[tag=__in_this_room] unless score @s screen matches -100 run tag @s remove __in_this_room

data modify storage dialog: dialog.dialog.body[0].contents append from storage trpgmc:main pl.hidden

data modify storage dialog: dialog.dialog merge value {action:{label:"房间列表",action:{"type":"run_command",command:"/trigger input set 1"}},can_close_with_escape:true}
function trpgmc:menu/user/show_spec with storage dialog: dialog
tag @a remove __in_this_room