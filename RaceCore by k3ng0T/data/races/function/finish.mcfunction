#Removing tags from players
tellraw @a [{"text":"[RaceCore]: ","color":"gold"},{"text":"Removing tags from players...","color":"red"}]
tag @a remove gnome
tag @a remove vampire
tag @a remove giant

#Clearing effects from players
tellraw @a [{"text":"[RaceCore]: ","color":"gold"},{"text":"Clearing effects from players...","color":"red"}]
effect clear @a

#Resetting attributes of players
tellraw @a [{"text":"[RaceCore]: ","color":"gold"},{"text":"Resetting attributes of players...","color":"red"}]
execute as @a run attribute @s minecraft:scale base reset
execute as @a run attribute @s minecraft:max_health base reset
execute as @a run attribute @s minecraft:knockback_resistance base reset

tellraw @a [{"text":"[RaceCore]: ","color":"gold"},{"text":"System stopped","color":"red"}]
scoreboard objectives remove random