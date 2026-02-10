scoreboard players operation $this target_room = @s target_room
scoreboard players set @s target_room 0
scoreboard players enable @s target_room
execute if score @s player_state matches 11.. run return run function trpgmc:menu/spec/spectate_room
execute unless score @s player_state matches -1 run return fail

execute if score @s sending_player matches 1.. run return run function trpgmc:menu/op/actions/port_player_to_room

execute if score @s room = $this target_room run return run function trpgmc:menu/op/actions/my_room
scoreboard players operation @s room = $this target_room
execute unless entity @s[tag=hidden] as @a if score @s room = $this target_room run function trpgmc:core/channel_sound

scoreboard players operation $this room = $this target_room
function trpgmc:core/data/select
scoreboard players set $init room 0
execute store result score $init room run data get storage trpgmc:main Rooms[0].init
execute unless score $init room matches 1.. run function trpgmc:menu/op/actions/init_phy_room
execute at @s run playsound ui.button.click ui @s ~ ~ ~ 1 1.2 1

function trpgmc:menu/op/pages/rooms