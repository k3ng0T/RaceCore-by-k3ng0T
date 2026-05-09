#startin the system
tellraw @a [{"text":"[RaceCore]: ","color":"gold"},{"text":"System started correctly!","color":"green"}]

#owner/creater
tellraw @a [{"text":"[RaceCore]: ","color":"gold"},{"text":"Welcome to [RaceCore]", "color":"yellow"}]
tellraw @a [{"text":"[RaceCore]: ","color":"gold"},{"text":"Designed and created by ","color":"white"},{"text":"k3ng0T/Gotanda","color":"aqua","clickEvent":{"action":"open_url","value":"https://github.com/k3ng0T"},"hoverEvent":{"action":"show_text","contents":"Author's GitHub"}}]

scoreboard objectives add random dummy