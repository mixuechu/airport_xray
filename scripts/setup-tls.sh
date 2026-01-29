#!/bin/bash

# TLS 证书配置脚本
# 域名: example.com
# 服务器 IP: 1.2.3.4

DOMAIN="example.com"
EMAIL="admin@example.com"
CERT_DIR="/usr/local/etc/xray/cert"

echo "=========================================="
echo "开始配置 TLS 证书"
echo "域名: $DOMAIN"
echo "=========================================="

# 1. 检查 DNS 是否生效
echo "检查 DNS 配置..."
DNS_IP=$(dig +short $DOMAIN | tail -1)
SERVER_IP="1.2.3.4"

if [ "$DNS_IP" != "$SERVER_IP" ]; then
    echo "⚠️  DNS 尚未配置或未生效！"
    echo "当前 DNS 解析: $DNS_IP"
    echo "服务器 IP: $SERVER_IP"
    echo ""
    echo "请先在阿里云配置 A 记录："
    echo "  域名: $DOMAIN"
    echo "  记录类型: A"
    echo "  主机记录: @"
    echo "  记录值: $SERVER_IP"
    echo ""
    echo "配置完成后，等待几分钟让 DNS 生效，然后重新运行此脚本。"
    exit 1
fi

echo "✅ DNS 配置正确: $DOMAIN -> $DNS_IP"

# 2. 创建证书目录
mkdir -p $CERT_DIR

# 3. 申请证书（使用 standalone 模式，需要临时使用 80 端口）
echo ""
echo "申请 SSL 证书..."
echo "注意：将使用 80 端口进行验证，Xray 服务不会停止"

# 使用 standalone 模式，但指定使用 80 端口（Xray 用的是 443）
~/.acme.sh/acme.sh --issue -d $DOMAIN --standalone --httpport 80

if [ $? -ne 0 ]; then
    echo "❌ 证书申请失败"
    echo "可能原因："
    echo "1. DNS 未生效"
    echo "2. 80 端口被占用"
    echo "3. 防火墙阻止了 80 端口"
    exit 1
fi

# 4. 安装证书
echo ""
echo "安装证书到 $CERT_DIR ..."
~/.acme.sh/acme.sh --installcert -d $DOMAIN \
    --key-file $CERT_DIR/$DOMAIN.key \
    --fullchain-file $CERT_DIR/$DOMAIN.crt \
    --reloadcmd "systemctl reload xray"

if [ $? -ne 0 ]; then
    echo "❌ 证书安装失败"
    exit 1
fi

# 5. 设置证书权限
chmod 600 $CERT_DIR/$DOMAIN.key
chmod 644 $CERT_DIR/$DOMAIN.crt

echo ""
echo "=========================================="
echo "✅ TLS 证书配置完成！"
echo "证书位置:"
echo "  私钥: $CERT_DIR/$DOMAIN.key"
echo "  证书: $CERT_DIR/$DOMAIN.crt"
echo "=========================================="

