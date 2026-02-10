tag @s add text_parsing
data modify entity 0-0-0-0-1 text set value {selector:"@a[tag=text_parsing]"}
tag @s remove text_parsing
data modify storage run: name set from entity 0-0-0-0-1 text.insertion

data modify storage trpgmc:main text append value [{object:"player",player:""}," ",{text:"",click_event:{action:"run_command",command:"return 1"},color:"white"}]

data modify storage trpgmc:main text[-1][0].player set from storage run: name
data modify storage trpgmc:main text[-1][2].text set from storage run: name

function trpgmc:menu/op/pages/gen/make_player/__add_command with storage run: