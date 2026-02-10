execute unless score @s player_state matches -1 run return fail

data modify storage dialog: dialog.dialog set value {type:"notice",title:"添加玩家……",\
    pause:false,can_close_with_escape:true,after_action:"none",\
    action:{label:"返回",action:{"type":"run_command",command:"/trigger input set -1"}},\
    body:[\
        {type:"plain_message",contents:""},\
    ],\
}

data modify storage trpgmc:main text set value [""]
execute as @a[scores={player_state=11..}] run function trpgmc:menu/op/pages/gen/make_player/self
data modify storage dialog: dialog.dialog.body[0].contents set from storage trpgmc:main text

function trpgmc:menu/op/show_any with storage dialog: dialog