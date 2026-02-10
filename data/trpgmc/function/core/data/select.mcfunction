data modify storage run: run set value {id:0}
execute store result storage run: run.id int 1 run scoreboard players get $this room
function trpgmc:core/data/__rotate with storage run: run