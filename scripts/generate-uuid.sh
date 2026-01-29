#!/bin/bash

# 生成新的 UUID 并更新配置文件

set -e

CONFIG_DIR="/opt/xray-proxy/config"
NEW_UUID=$(xray uuid)

echo "=========================================="
echo "生成新 UUID"
echo "=========================================="
echo ""
echo "新 UUID: $NEW_UUID"
echo ""

# 更新 Xray 配置
if [ -f "$CONFIG_DIR/xray-config-tls.json" ]; then
    echo "更新 xray-config-tls.json..."
    sed -i "s/\"id\": \".*\"/\"id\": \"$NEW_UUID\"/" "$CONFIG_DIR/xray-config-tls.json"
fi

if [ -f "$CONFIG_DIR/xray-config.json" ]; then
    echo "更新 xray-config.json..."
    sed -i "s/\"id\": \".*\"/\"id\": \"$NEW_UUID\"/" "$CONFIG_DIR/xray-config.json"
fi

# 更新 Clash 配置
if [ -f "$CONFIG_DIR/clash-config-tls.yaml" ]; then
    echo "更新 clash-config-tls.yaml..."
    sed -i "s/uuid: .*/uuid: $NEW_UUID/" "$CONFIG_DIR/clash-config-tls.yaml"
fi

if [ -f "$CONFIG_DIR/clash-config.yaml" ]; then
    echo "更新 clash-config.yaml..."
    sed -i "s/uuid: .*/uuid: $NEW_UUID/" "$CONFIG_DIR/clash-config.yaml"
fi

echo ""
echo "=========================================="
echo "✅ UUID 已更新！"
echo "=========================================="
echo ""
echo "下一步操作："
echo "1. 更新服务器配置："
echo "   cp $CONFIG_DIR/xray-config-tls.json /usr/local/etc/xray/config.json"
echo "2. 重启服务："
echo "   systemctl restart xray"
echo "3. 更新 Clash 客户端配置"
echo ""
echo "新 UUID: $NEW_UUID"
echo "=========================================="


