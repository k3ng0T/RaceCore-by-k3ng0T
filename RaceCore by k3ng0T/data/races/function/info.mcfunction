# Гном
execute as @a[tag=gnome,scores={race_info=1}] run tellraw @s [{"text":"[RaceCore] ","color":"aqua"},{"text":"Дворф\n","color":"green","bold":true},{"text":"- Уменьшенный размер(1.5блока)\n","color":"white"},{"text":"- Медленнее чем другие(-15% к скорости)\n","color":"white"},{"text":"- Спешка под землей\n","color":"white"},{"text":"    Спешка 4 ниже 50 высоты\n"},{"text":"    Спешка 6 ниже-25 высоты"}]

# Вампир
execute as @a[tag=vampire,scores={race_info=1}] run tellraw @s [{"text":"[RaceCore] ","color":"aqua"},{"text":"Вампир\n","color":"dark_red","bold":true},{"text":"- Днем\n","color":"white"},{"text":"    -15% к скорости\n"},{"text":"    -20% от силы\n"},{"text":"     18hp(на -2 от обычного)\n"},{"text":"- Ночь\n","color":"white"},{"text":"    +15% к скорости\n"},{"text":"    +20% к силе\n"},{"text":"     24hp(+4 от обычного)"}]

# Гигант
execute as @a[tag=giant,scores={race_info=1}] run tellraw @s [{"text":"[RaceCore] ","color":"aqua"},{"text":"Гигант\n","color":"gray","bold":true},{"text":"- Выше размер(2 блока)\n","color":"white"},{"text":"    Прыгает выше(1.5 block)\n"},{"text":"- Сопротивление к урону I\n","color":"white"},{"text":"- Меньше отталкивается(15%)","color":"white"}]

# Сбрасываем триггер
scoreboard players set @a[scores={race_info=1}] race_info 0

# Включаем триггер снова для всех
scoreboard players enable @a race_info