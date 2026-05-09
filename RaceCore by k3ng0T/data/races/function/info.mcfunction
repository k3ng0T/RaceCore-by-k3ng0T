# Гном
execute as @a[tag=gnome,scores={race_info=1}] run tellraw @s [{"text":"[RaceCore] ","color":"aqua"},{"text":"Dwarf\n","color":"green","bold":true},{"text":"- Smaller size(1.5block)\n","color":"white"},{"text":"- Slower than others(-15% of speed)\n","color":"white"},{"text":"- Haste underground\n","color":"white"},{"text":"    level 4 below y=50\n"},{"text":"    level 6 below y=-25"}]

# Вампир
execute as @a[tag=vampire,scores={race_info=1}] run tellraw @s [{"text":"[RaceCore] ","color":"aqua"},{"text":"Vampire\n","color":"dark_red","bold":true},{"text":"- Day\n","color":"white"},{"text":"    -15% of speed\n"},{"text":"    -20% of strength\n"},{"text":"     18hp(-2 of default)\n"},{"text":"- Night\n","color":"white"},{"text":"    +15% of speed\n"},{"text":"    +20% of strength\n"},{"text":"     24hp(+4 of default)"}]

# Гигант
execute as @a[tag=giant,scores={race_info=1}] run tellraw @s [{"text":"[RaceCore] ","color":"aqua"},{"text":"Giant\n","color":"gray","bold":true},{"text":"- Bigger size(2 block)\n","color":"white"},{"text":"    Jumpes higher(1.5 block)\n"},{"text":"- Damage resistance I\n","color":"white"},{"text":"- Recives less knockback(15%)","color":"white"}]

# Сбрасываем триггер
scoreboard players set @a[scores={race_info=1}] race_info 0

# Включаем триггер снова для всех
scoreboard players enable @a race_info