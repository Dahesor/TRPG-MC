scoreboard objectives add player_state dummy
scoreboard objectives add room dummy
scoreboard objectives add data dummy
scoreboard objectives add input trigger
scoreboard objectives add port trigger
scoreboard objectives add target_room trigger
scoreboard objectives add uid dummy
scoreboard objectives add sending_player dummy
scoreboard objectives add screen dummy
scoreboard objectives add last_room dummy

team add player
team modify player color white
team modify player deathMessageVisibility never
team modify player collisionRule never
team modify player friendlyFire false
team modify player seeFriendlyInvisibles false
team modify player nametagVisibility never
gamerule send_command_feedback false

data modify storage run: uid set value {id:0}

execute in trpgmc:lobby run setworldspawn 0 20 0 ~ ~
kill 0-0-0-0-0
execute in trpgmc:lobby positioned 0 14.5 0 run summon marker ~ ~ ~ {Tags:["trpgmc_spawn_point"],UUID:[I;0,0,0,0],CustomName:"Root"}
kill 0-0-0-0-1
execute in trpgmc:lobby positioned 0 200 0 run summon text_display ~ ~ ~ {Tags:["trpgmc_text"],UUID:[I;0,0,0,1]}
execute in trpgmc:lobby positioned 0 0 0 run forceload add ~ ~

gamerule immediate_respawn true
gamerule advance_time false
gamerule advance_weather false
weather clear
time set 1000
difficulty peaceful
gamerule spawn_mobs false
gamerule spawn_monsters false
gamerule spawn_patrols false
gamerule spawn_phantoms false
gamerule fall_damage false
gamerule locator_bar false
gamerule max_entity_cramming 9999
gamerule random_tick_speed 0
gamerule immediate_respawn true
gamerule pvp false
gamerule max_command_sequence_length 655350
gamerule max_command_forks 655350
gamerule command_block_output false
gamerule command_blocks_work true
gamerule block_drops false