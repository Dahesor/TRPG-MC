execute unless score @s uid matches 1.. run function trpgmc:player/new_uid
scoreboard players enable @s input
scoreboard players enable @s port
execute unless score @s input matches 0 run function trpgmc:menu/mod
execute if score @s port matches 1.. run function trpgmc:menu/op/pages/send_to
execute if score @s target_room matches 1.. run function trpgmc:menu/op/to_room
execute unless score @s room matches 1.. run scoreboard players set @s room 1

execute if entity @s[tag=!_room_loaded,tag=!hidden] if predicate trpgmc:normal_roomer run function trpgmc:menu/user/pages/room
execute if entity @s[tag=hidden,scores={player_state=1..10}] run function trpgmc:menu/user/pages/hiding
execute unless score @s player_state matches 1..10 if predicate trpgmc:any_input run function trpgmc:menu/op/actions/my_room

gamemode adventure