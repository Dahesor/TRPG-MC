data modify storage trpgmc:main Rooms[0].init set value true
data modify storage trpgmc:main loading append from storage trpgmc:main Rooms[0].id
schedule function trpgmc:core/load_room 5t append