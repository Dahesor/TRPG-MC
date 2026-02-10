$data modify storage trpgmc:main Rooms append value {display:{text:"$(display)",color:"$(color)"},hash_tag:["#"],id:-1,init:false}
execute if data storage trpgmc:main free_rooms[0] run data modify storage trpgmc:main Rooms[-1].id set from storage trpgmc:main free_rooms[0]
execute unless data storage trpgmc:main free_rooms[0] store result storage trpgmc:main Rooms[-1].id int 1 run scoreboard players add $back room 1
execute if data storage trpgmc:main free_rooms[0] run data remove storage trpgmc:main free_rooms[0]

data modify storage trpgmc:main list_view append value {display:"",id:0}
data modify storage trpgmc:main list_view[-1].id set from storage trpgmc:main Rooms[-1].id
data modify storage trpgmc:main list_view[-1].display set from storage trpgmc:main Rooms[-1].display

execute store result score #hash room run random value 0..15
function trpgmc:room/new/tag
execute store result score #hash room run random value 0..15
function trpgmc:room/new/tag
execute store result score #hash room run random value 0..15
function trpgmc:room/new/tag
execute store result score #hash room run random value 0..15
function trpgmc:room/new/tag

function trpgmc:menu/op/pages/rooms