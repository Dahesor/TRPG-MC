execute if score $this input matches -100 run return run function trpgmc:menu/op/actions/my_room
execute unless score @s player_state matches -1 run return fail

execute if score $this input matches -1 run return run function trpgmc:menu/op/pages/rooms
execute if score $this input matches -2 run return run function trpgmc:menu/op/actions/hide_self
execute if score $this input matches -3 run return run dialog clear @s
execute if score $this input matches -4 run return run function trpgmc:menu/op/actions/hide_player
execute if score $this input matches -6 run return run function trpgmc:menu/op/pages/make_player
execute if score $this input matches -10 run return run function trpgmc:menu/op/pages/new_room