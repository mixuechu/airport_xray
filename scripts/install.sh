#!/bin/bash

# Xray 代理服务器一键安装脚本

set -e

echo "=========================================="
echo "Xray 代理服务器安装脚本"
echo "=========================================="

# 检查是否为 root
if [ "$EUID" -ne 0 ]; then 
    echo "请使用 root 用户运行此脚本"
    exit 1
fi

# 安装 Xray
echo ""
echo "正在安装 Xray..."
bash -c "$(curl -L https://github.com/XTLS/Xray-install/raw/main/install-release.sh)" @ install

# 安装依赖
echo ""
echo "正在安装依赖..."
apt-get update -qq
apt-get install -y -qq socat curl unzip

# 创建证书目录
echo ""
echo "创建证书目录..."
mkdir -p /usr/local/etc/xray/cert

# 显示下一步操作
echo ""
echo "=========================================="
echo "✅ Xray 安装完成！"
echo "=========================================="
echo ""
echo "下一步操作："
echo "1. 配置 DNS（如果使用 TLS）"
echo "2. 申请证书（如果使用 TLS）："
echo "   cd /opt/xray-proxy/scripts"
echo "   ./setup-tls.sh"
echo "3. 部署配置："
echo "   cp /opt/xray-proxy/config/xray-config-tls.json /usr/local/etc/xray/config.json"
echo "4. 启动服务："
echo "   systemctl restart xray"
echo ""
echo "详细说明请查看：/opt/xray-proxy/docs/README.md"
echo "=========================================="


