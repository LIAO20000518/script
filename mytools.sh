#!/bin/bash

# ==============================
# Linux 项目一键管理脚本1
# ==============================

cat << 'MENU'
=====================================
Linux 项目一键管理脚本
1. 创建虚拟环境
2. 激活虚拟环境
3. 退出虚拟环境
4. 安装 flask
5. 杀死所有 Python 进程
6. 安装 net-tools
7. 查看 82 端口
8. 重启 Nginx
9. 查看运行中的 Python
10. 后台启动项目
=====================================
MENU

read -p "请输入功能编号：" num

case "$num" in
    1)
        python3 -m venv venv
        echo "✅ 虚拟环境创建完成"
        ;;
    2)
        source venv/bin/activate
        echo "✅ 虚拟环境已激活"
        ;;
    3)
        deactivate
        echo "✅ 已退出虚拟环境"
        ;;
    4)
        pip install flask
        echo "✅ flask 安装成功"
        ;;
    5)
        pkill -f python
        echo "✅ 已杀死所有 Python 进程"
        ;;
    6)
        apt update && apt install -y net-tools
        echo "✅ net-tools 安装成功"
        ;;
    7)
        netstat -tulnp | grep 82
        ;;
    8)
        systemctl restart nginx
        echo "✅ Nginx 重启成功"
        ;;
    9)
        ps aux | grep python
        ;;
    10)
        nohup python3 app.py > output.log 2>&1 &
        echo "✅ 项目已后台启动"
        ps aux | grep python
        ;;
    *)
        echo "❌ 输入错误，请输入 1-10 之间的数字"
        ;;
esac 
