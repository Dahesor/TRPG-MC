execute unless score $new_id room matches 1.. run scoreboard players set $new_id room 1
data modify storage trpgmc:main pos_to set value {id:0,func:"trpgmc:room/__init"}
execute store result storage trpgmc:main pos_to.id int 1 run scoreboard players get $new_id room
function trpgmc:core/to_room/call