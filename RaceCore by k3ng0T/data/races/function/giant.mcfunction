#1.99 block size
execute as @a[tag=giant] run attribute @s minecraft:scale base set 1.105

#1.5 block height jump
execute as @a[tag=giant] run attribute @s minecraft:jump_strength base set 0.5

#resistance 1 level
execute as @a[tag=giant] run effect give @s minecraft:resistance infinite 0 true

#knockback resistance 15%
execute as @a[tag=giant] run attribute @s minecraft:knockback_resistance base set 0.15