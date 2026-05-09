#scoreboards for races
scoreboard objectives add ypos dummy
scoreboard objectives add daytime dummy

#owner/creater
execute as @a run title @s title {"text":"Welcome to RaceCore", "color":"yellow"}
execute as @a run title @s subtitle [{"text":"How to play?","color":"white"},{"text":" : ", "color":"gold"},{"text":"/function races:faq","color":"aqua"}]

#info for races
scoreboard objectives add race_info trigger
scoreboard players enable @a race_info