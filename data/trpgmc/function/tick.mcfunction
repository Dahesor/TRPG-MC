scoreboard players set #correct_load data 0
function trpgmc:validate
execute unless score #correct_load data matches 1 run return run say 数据包未完成安装。请重启关闭并重进世界，或重启服务器！

execute in trpgmc:lobby positioned 0 10.0 0 as @a run function trpgmc:player/tp/tp_self

execute as @a run function trpgmc:player/self
tag @a remove _room_loaded
tag @a remove svc_api.talked