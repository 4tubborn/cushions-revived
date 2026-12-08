# Snap the hit point's Y coordinate to the nearest 1/32-block increment
# to accommodate hitboxes with half-pixel precision, such as those of
# chains and opening or closing shulker boxes.
execute store result score #y cushion.tmp run data get storage bs:lambda raycast.hit_point[1] 64

scoreboard players add #y cushion.tmp 1
scoreboard players operation #y cushion.tmp /= #2 cushion.tmp

execute store result storage cushion:tmp pos.y double 0.03125 run scoreboard players get #y cushion.tmp