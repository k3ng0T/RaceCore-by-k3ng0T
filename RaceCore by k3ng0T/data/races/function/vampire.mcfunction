#takin time 0-24000 only
execute store result score #time daytime run time query daytime

#Day (0-12000 tick)
execute if score #time daytime matches 0..12000 as @a[tag=vampire] run attribute @s minecraft:max_health base set 18
execute if score #time daytime matches 0..12000 as @a[tag=vampire] run attribute @s minecraft:attack_damage modifier remove 11111111-1111-1111-1111-111111111111
execute if score #time daytime matches 0..12000 as @a[tag=vampire] run attribute @s minecraft:attack_damage modifier add 11111111-1111-1111-1111-111111111112 -0.2 add_multiplied_base
execute if score #time daytime matches 0 as @a[tag=vampire] run effect clear @s minecraft:speed
execute if score #time daytime matches 0 as @a[tag=vampire] run effect give @s minecraft:slowness infinite 0 true

#Night (12001-24000)
execute if score #time daytime matches 12001..24000 as @a[tag=vampire] run attribute @s minecraft:max_health base set 24
execute if score #time daytime matches 12001..24000 as @a[tag=vampire] run attribute @s minecraft:attack_damage modifier remove 11111111-1111-1111-1111-111111111112
execute if score #time daytime matches 12001..24000 as @a[tag=vampire] run attribute @s minecraft:attack_damage modifier add 11111111-1111-1111-1111-111111111111 0.2 add_multiplied_base
execute if score #time daytime matches 12001 as @a[tag=vampire] run effect clear @s minecraft:slowness
execute if score #time daytime matches 12001 as @a[tag=vampire] run effect give @s minecraft:speed infinite 0 true

#Regeneration (only on 1 tick)
execute if score #time daytime matches 12001 as @a[tag=vampire] run effect give @s minecraft:regeneration 1 255 true