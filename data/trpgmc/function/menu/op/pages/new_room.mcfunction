dialog show @s {type:"confirmation",title:"新房间……",pause:false,can_close_with_escape:true,after_action:"none",inputs:[\
        {key:"display",type:"text",label:"名称",label_visible:true,initial:"未知",max_length:100,width:200},\
        {key:"color",type:"single_option",label:"颜色",options:["white","red","aqua","green","yellow","gold"],label_visible:true}\
    ],\
    no:{label:"取消",action:{type:"run_command",command:"/trigger input set -1"}},\
    yes:{label:"创建",action:{type:"dynamic/run_command",template:"/function trpgmc:room/new/form {display:'$(display)',color:'$(color)'}"}}\
}