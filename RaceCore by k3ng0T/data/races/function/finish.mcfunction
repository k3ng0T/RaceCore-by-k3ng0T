#Removing tags from players
tellraw @a [{"text":"[RaceCore]: ","color":"gold"},{"text":"Удаление тэгов с игроков...","color":"red"}]
tag @a remove gnome
tag @a remove vampire
tag @a remove giant

#Clearing effects from players
tellraw @a [{"text":"[RaceCore]: ","color":"gold"},{"text":"Очищение эффектов от игрока...","color":"red"}]
effect clear @a

#Resetting attributes of players
tellraw @a [{"text":"[RaceCore]: ","color":"gold"},{"text":"Восстановление базовых настроек игрока...","color":"red"}]
execute as @a run attribute @s minecraft:scale base reset
execute as @a run attribute @s minecraft:max_health base reset
execute as @a run attribute @s minecraft:knockback_resistance base reset

tellraw @a [{"text":"[RaceCore]: ","color":"gold"},{"text":"Игра завершена успешно!","color":"green"}]
scoreboard objectives remove random