#$(id)
$execute if data storage trpgmc:main Rooms[{id:$(id)}] run data modify storage trpgmc:main free_rooms append value $(id)
$data remove storage trpgmc:main Rooms[{id:$(id)}]
$data remove storage trpgmc:main list_view[{id:$(id)}]

$scoreboard players set $this room $(id)
execute as @a if score @s room = $this room run scoreboard players set @s room 1

function trpgmc:menu/op/pages/rooms