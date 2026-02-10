scoreboard players operation $this sending_player = @s sending_player
scoreboard players set @s sending_player 0
execute at @s run playsound ui.button.click ui @s ~ ~ ~ 1 1.2 1
execute as @a if score @s uid = $this sending_player run scoreboard players operation $old room = @s room
execute if score $old room = $this target_room run return run function trpgmc:menu/op/pages/rooms

execute as @a if score @s uid = $this sending_player run tag @s add __to_be_sent
execute unless entity @a[tag=hidden,tag=__to_be_sent] as @a if score @s room = $this target_room run function trpgmc:core/channel_sound
scoreboard players operation @a[tag=__to_be_sent] room = $this target_room
tag @a remove __to_be_sent

scoreboard players operation $this room = $this target_room
function trpgmc:core/data/select
scoreboard players set $init room 0
execute store result score $init room run data get storage trpgmc:main Rooms[0].init
execute unless score $init room matches 1.. run function trpgmc:menu/op/actions/init_phy_room


function trpgmc:menu/op/pages/rooms