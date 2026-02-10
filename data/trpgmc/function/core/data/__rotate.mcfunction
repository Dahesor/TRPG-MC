$data modify storage run: room set from storage trpgmc:main Rooms[{id:$(id)}]
$data remove storage trpgmc:main Rooms[{id:$(id)}]
data modify storage trpgmc:main Rooms prepend from storage run: room