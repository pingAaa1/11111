#!/bin/sh
if [ "$1" = "build" ];then
    mkdir /home/changsheng/project/project11069/project
    cp -a /home/changsheng/project/project11069/server/. /home/changsheng/project/project11069/project/
    cd /home/changsheng/project/project11069/project
    rm -rf /home/changsheng/project/project11069/server
    echo "执行成功"
fi
