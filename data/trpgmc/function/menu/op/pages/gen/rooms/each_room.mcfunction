execute unless data storage trpgmc:main proc_view[0] run return fail

data modify storage dialog: dialog.dialog.body append value {type:"plain_message",contents:[""],width:400}
data modify storage dialog: dialog.dialog.body[-1].contents append from storage trpgmc:main proc_view[0].display
data modify storage dialog: dialog.dialog.body[-1].contents[-1] merge value {underlined:true,hover_event:{action:"show_text",value:"?"},extra:[{text:"                                              ",underlined:false},{text:"❌",color:"red",click_event:{action:"run_command",command:"/trigger target_room set -1"}}],click_event:{action:"run_command",command:"/trigger target_room set -1"}}
data modify storage dialog: dialog.dialog.body[-1].contents[-1].hover_event.value set string storage trpgmc:main proc_view[0].id

execute store result score $this room run data get storage trpgmc:main proc_view[0].id

# run: uid -> {id:0}
execute store result storage run: uid.id int 1 run scoreboard players get $this room
function trpgmc:menu/op/pages/gen/rooms/__room_id with storage run: uid


scoreboard players set #slot data 1
execute as @a[scores={player_state=-1..10}] if score @s room = $this room run function trpgmc:menu/op/pages/gen/rooms/each_player

data remove storage trpgmc:main proc_view[0]
execute if data storage trpgmc:main proc_view[0] run return run function trpgmc:menu/op/pages/gen/rooms/each_room

execute if entity @s[tag=!hidden] run data modify storage dialog: dialog.dialog.body append value {type:"plain_message",contents:["",{text:'[📝]',color:"aqua",bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger input set -6"}},"         ",{text:'[+]',color:"green",bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger input set -10"}},"         ",{text:'[👁]',color:"yellow",bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger input set -2"}},"         ",{text:'[❌]',color:"gold",bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger input set -3"}}],width:400}

execute if entity @s[tag=hidden] run data modify storage dialog: dialog.dialog.body append value {type:"plain_message",contents:["",{text:'[📝]',color:"aqua",bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger input set -6"}},"         ",{text:'[+]',color:"green",bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger input set -10"}},"         ",{text:'[🫥]',color:"red",bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger input set -2"}},"         ",{text:'[❌]',color:"gold",bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger input set -3"}}],width:400}