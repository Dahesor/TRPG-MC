scoreboard players operation $this input = @s input
scoreboard players set @s input 0

execute if score $this input matches ..-1 run return run function trpgmc:menu/op/dispatch

execute if score $this input matches 1 run return run function trpgmc:menu/op/pages/rooms