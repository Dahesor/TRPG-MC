function trpgmc:menu/op/actions/toggle_self_hidden
execute at @s run playsound ui.button.click ui @s ~ ~ ~ 1 2 1
scoreboard players operation $this input = @s screen
function trpgmc:menu/op/dispatch