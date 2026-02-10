execute store result score @s uid run scoreboard players add #new uid 1
team join player
effect give @s invisibility infinite 0 true
effect give @s resistance infinite 10 true
effect give @s saturation infinite 10 true
effect give @s instant_health infinite 10 true
attribute @s block_interaction_range modifier add trpgmc:disable -1000 add_value
attribute @s entity_interaction_range modifier add trpgmc:disable -1000 add_value