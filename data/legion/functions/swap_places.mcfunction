execute at doppelganger run summon minecraft:armor_stand ~ ~ ~ {Tags:["player_dest"]}
execute rotated as doppelganger positioned as doppelganger run teleport @e[tag=player_dest,type=minecraft:armor_stand] ~ ~ ~ ~ ~

summon minecraft:armor_stand ~ ~ ~ {Tags:["doppelganger_dest"]}
execute rotated as @s positioned as @s run teleport @e[tag=doppelganger_dest,type=minecraft:armor_stand] ~ ~ ~ ~ ~

effect give @s minecraft:blindness 2 0 true
effect give doppelganger minecraft:blindness 2 0 true

teleport @s @e[tag=player_dest,type=minecraft:armor_stand,limit=1,sort=nearest]
teleport doppelganger @e[tag=doppelganger_dest,type=minecraft:armor_stand,limit=1,sort=nearest]

# Fix for head pos packet not being sent on /teleport
# player doppelganger turn back
# player doppelganger turn back

kill @e[type=minecraft:armor_stand,tag=player_dest]
kill @e[type=minecraft:armor_stand,tag=doppelganger_dest]
