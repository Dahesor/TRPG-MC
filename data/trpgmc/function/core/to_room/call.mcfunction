execute store result score $this room run data get storage trpgmc:main pos_to.id
execute unless score $this room matches 2.. run scoreboard players set $this room 1
execute in trpgmc:lobby positioned 0 10 0 run function trpgmc:core/to_room/it