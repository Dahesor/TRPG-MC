scoreboard players operation $this sending_player = @s sending_player
scoreboard players set @s sending_player 0
execute as @a if score @s uid = $this sending_player run function trpgmc:menu/op/actions/toggle_self_hidden
scoreboard players operation $this input = @s screen
function trpgmc:menu/op/dispatch