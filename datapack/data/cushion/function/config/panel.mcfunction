#! set legacy = version == "1.21.2-1.21.4"

#! macro click(command)
#! if legacy
"clickEvent":{"action":"run_command","value":"/{{ command }}"}
#! else
"click_event":{"action":"run_command","command":"{{ command }}"}
#! endif
#! endmacro

#! macro hover(key)
#! if legacy
"hoverEvent":{"action":"show_text","contents":{"translate":"{{ key }}"}}
#! else
"hover_event":{"action":"show_text","value":{"translate":"{{ key }}"}}
#! endif
#! endmacro

tellraw @a [{"text":"{{ '\\n' * 32 }}","color":"green"},\
{"translate":"options.cushion.title","fallback":"Cushions Revived Config","color":"gold","bold":true},{"text":"\n"},\
{"translate":"options.cushion.reset",\
    {{ click("function cushion:config/set/reset") | trim }}\
},{"text":"\n--------------\n"},\
{"translate":"options.cushion.simple_support_detect",\
    "with":[{"score":{"name":"#simple_support_detect","objective":"cushion.config"}}],\
    {{ hover("options.cushion.simple_support_detect.tooltip") | trim }},\
    {{ click("function cushion:config/set/simple_support_detect") | trim }}\
},{"text":"\n"},\
{"translate":"options.cushion.fuel",\
    "with":[{"score":{"name":"#fuel","objective":"cushion.config"}}],\
    {{ hover("options.cushion.fuel.tooltip") | trim }},\
    {{ click("function cushion:config/set/fuel") | trim }}\
},{"text":"\n"}]