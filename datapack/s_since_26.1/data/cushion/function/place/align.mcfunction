scoreboard players operation #y cushion.tmp = $raycast.entry_point.y bs.lambda
scoreboard players operation #y cushion.tmp *= #32 cushion.tmp
scoreboard players add #y cushion.tmp 500
scoreboard players operation #y cushion.tmp /= #1000 cushion.tmp

scoreboard players operation #block_y cushion.tmp = $raycast.targeted_block.y bs.lambda
scoreboard players operation #block_y cushion.tmp *= #32 cushion.tmp
scoreboard players operation #y cushion.tmp += #block_y cushion.tmp

execute store result storage cushion:tmp pos.y double 0.03125 run scoreboard players get #y cushion.tmp