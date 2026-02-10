scoreboard players operation $this room = @s room
execute unless score $this room matches 2.. run scoreboard players set $this room 1
function trpgmc:player/tp/iterator

execute if score @s player_state matches 1.. run return 1
execute if score @s room = @s last_room run return 1
scoreboard players operation @s last_room = @s room
execute at @s run playsound block.note_block.harp ui @s ~ ~ ~ 1 0.7 1
execute at @s run playsound entity.experience_orb.pickup ui @s ~ ~ ~ 1 0.9 1