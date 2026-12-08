function #bs.hitbox:set_entity {with:{width:1,height:0.015625}}

execute store success score #supported cushion.tmp run function #cushion:is_inside

kill @s

return run scoreboard players get #supported cushion.tmp