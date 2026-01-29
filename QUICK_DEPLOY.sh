#!/bin/bash
# 快速部署脚本 - 在新服务器上使用

echo "=========================================="
echo "Xray 代理服务器快速部署"
echo "=========================================="

# 1. 安装 Xray
echo "1. 安装 Xray..."
bash /opt/xray-proxy/scripts/install.sh

# 2. 提示用户配置
echo ""
echo "=========================================="
echo "请完成以下配置："
echo "=========================================="
echo "1. 配置 DNS（如果使用 TLS）"
echo "2. 申请证书（如果使用 TLS）："
echo "   cd /opt/xray-proxy/scripts"
echo "   # 编辑 setup-tls.sh 修改域名"
echo "   ./setup-tls.sh"
echo "3. 部署配置："
echo "   cp /opt/xray-proxy/config/xray-config-tls.json /usr/local/etc/xray/config.json"
echo "4. 启动服务："
echo "   systemctl restart xray"
echo ""
echo "详细说明：/opt/xray-proxy/docs/README.md"
echo "=========================================="
