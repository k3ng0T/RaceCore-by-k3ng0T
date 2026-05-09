#checin y pos on gnome
execute as @a at @s store result score @s ypos run data get entity @s Pos[1]

#configin gnome effects 
execute as @a[tag=gnome,scores={ypos=51..}] run effect clear @s haste
execute as @a[tag=gnome,scores={ypos=-24..50}] run effect give @s minecraft:haste 5 3 true
execute as @a[tag=gnome,scores={ypos=-64..-25}] run effect give @s minecraft:haste 5 5 true

#slowness forever
effect give @a[tag=gnome] minecraft:slowness infinite 0 true

#1.5 block size forever
execute as @a[tag=gnome] run attribute @s minecraft:scale base set 0.833333333333333