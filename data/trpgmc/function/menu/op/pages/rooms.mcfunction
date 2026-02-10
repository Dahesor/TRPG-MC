scoreboard players set @s screen -1
execute if score @s sending_player matches 1.. run scoreboard players operation @s port = @s sending_player
execute if score @s sending_player matches 1.. run return run function trpgmc:menu/op/pages/send_to

data modify storage dialog: dialog.dialog set value {type:"notice",title:"房间列表",\
    pause:false,can_close_with_escape:true,after_action:"none",\
    action:{label:"返回",action:{"type":"run_command",command:"/trigger input set -100"}},\
    body:[\
    ],\
}
scoreboard players enable @s target_room
data modify storage trpgmc:main proc_view set from storage trpgmc:main list_view
function trpgmc:menu/op/pages/gen/rooms/each_room

function trpgmc:menu/op/show_any with storage dialog: dialog