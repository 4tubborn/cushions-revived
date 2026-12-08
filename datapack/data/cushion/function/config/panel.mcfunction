tellraw @a [{"text":"\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n","color":"green"},\
{"translate":"options.cushion.title","fallback":"Cushions Revived Config","color":"gold","bold":true},{"text":"\n"},\
{"translate":"options.cushion.reset",\
    "click_event":{"action":"run_command","command":"function cushion:config/set/reset"}\
},{"text":"\n--------------\n"},\
{"translate":"options.cushion.simple_support_detect",\
    "with":[{"score":{"name":"#simple_support_detect","objective":"cushion.config"}}],\
    "hover_event":{"action":"show_text","value":{"translate":"options.cushion.simple_support_detect.tooltip"}},\
    "click_event":{"action":"run_command","command":"function cushion:config/set/simple_support_detect"}\
},{"text":"\n"},\
{"translate":"options.cushion.fuel",\
    "with":[{"score":{"name":"#fuel","objective":"cushion.config"}}],\
    "hover_event":{"action":"show_text","value":{"translate":"options.cushion.fuel.tooltip"}},\
    "click_event":{"action":"run_command","command":"function cushion:config/set/fuel"}\
},{"text":"\n"}]