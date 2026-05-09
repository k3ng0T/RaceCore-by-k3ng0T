
# ONLY for no race players
execute as @a[tag=!gnome,tag=!vampire,tag=!giant] store result score @s random run random value 1..3
execute as @a[tag=!gnome,tag=!vampire,tag=!giant,scores={random=1}] run tag @s add gnome
execute as @a[tag=!gnome,tag=!vampire,tag=!giant,scores={random=2}] run tag @s add vampire
execute as @a[tag=!gnome,tag=!vampire,tag=!giant,scores={random=3}] run tag @s add giant

# tellraw abt race
execute as @a[tag=gnome,scores={random=1}] run tellraw @s [{"text":"[RaceCore]: ","color":"aqua"},{"text":"Your race is ","color":"white"},{"text":"Dwarf","color":"green"}]
execute as @a[tag=vampire,scores={random=2}] run tellraw @s [{"text":"[RaceCore]: ","color":"aqua"},{"text":"Your race is ","color":"white"},{"text":"Vampire","color":"green"}]
execute as @a[tag=giant,scores={random=3}] run tellraw @s [{"text":"[RaceCore]: ","color":"aqua"},{"text":"Your race is ","color":"white"},{"text":"Giant","color":"green"}]
tellraw @a [{"text":"[RaceCore]: ","color":"aqua"},{"text":"more info about your race in","color":"white"},{"text":" /trigger race_info","color":"green"}]

# random to 0
execute as @a run scoreboard players set @s random 0