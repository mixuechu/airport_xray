# Xray 代理服务器配置包

这是一个完整的 Xray 代理服务器配置包，包含所有必要的配置、脚本和文档。

## 📁 目录结构

```
/opt/xray-proxy/
├── config/          # 配置文件
│   ├── xray-config-tls.json      # Xray 服务器配置（TLS 版本）
│   ├── xray-config.json           # Xray 服务器配置（无 TLS 版本）
│   ├── clash-config-tls.yaml     # Clash 客户端配置（TLS 版本）
│   └── clash-config.yaml         # Clash 客户端配置（无 TLS 版本）
├── scripts/         # 安装和配置脚本
│   └── setup-tls.sh              # TLS 证书申请脚本
├── certs/           # SSL 证书存储（软链接到实际位置）
└── docs/            # 文档
    ├── README.md                  # 本文件
    ├── USAGE_GUIDE.md             # 使用指南
    ├── TLS_SETUP_GUIDE.md         # TLS 配置指南
    ├── SECURITY_DETAILS.md        # 安全说明
    ├── SECURITY_RISKS.md          # 风险评估
    ├── CLASH_SETUP.md             # Clash 配置说明
    ├── DNS_SETUP.md               # DNS 配置说明
    └── QUICK_START.txt            # 快速开始
```

## 🚀 快速开始

### 在新服务器上部署

1. **复制整个目录到新服务器**
   ```bash
   scp -r /opt/xray-proxy user@new-server:/opt/
   ```

2. **安装 Xray**
   ```bash
   bash -c "$(curl -L https://github.com/XTLS/Xray-install/raw/main/install-release.sh)" @ install
   ```

3. **配置 DNS**（如果使用 TLS）
   - 将域名 A 记录指向服务器 IP

4. **申请证书**（如果使用 TLS）
   ```bash
   cd /opt/xray-proxy/scripts
   # 编辑 setup-tls.sh 修改域名
   ./setup-tls.sh
   ```

5. **部署配置**
   ```bash
   # 使用 TLS 版本
   cp /opt/xray-proxy/config/xray-config-tls.json /usr/local/etc/xray/config.json
   
   # 或使用无 TLS 版本
   cp /opt/xray-proxy/config/xray-config.json /usr/local/etc/xray/config.json
   ```

6. **启动服务**
   ```bash
   systemctl restart xray
   systemctl status xray
   ```

## 📋 配置文件说明

### Xray 服务器配置

- **xray-config-tls.json**: 启用 TLS 加密的配置（推荐）
- **xray-config.json**: 无 TLS 的基础配置

### Clash 客户端配置

- **clash-config-tls.yaml**: 对应 TLS 版本的服务器配置
- **clash-config.yaml**: 对应无 TLS 版本的服务器配置

## 🔧 自定义配置

### 修改 UUID

1. **生成新 UUID**
   ```bash
   xray uuid
   ```

2. **更新服务器配置**
   ```bash
   # 编辑配置文件
   nano /opt/xray-proxy/config/xray-config-tls.json
   # 替换 UUID
   ```

3. **更新 Clash 配置**
   ```bash
   # 编辑配置文件
   nano /opt/xray-proxy/config/clash-config-tls.yaml
   # 替换 UUID
   ```

4. **重启服务**
   ```bash
   systemctl restart xray
   ```

### 修改端口

1. **编辑 Xray 配置**
   ```bash
   nano /opt/xray-proxy/config/xray-config-tls.json
   # 修改 "port": 443 为你想要的端口
   ```

2. **编辑 Clash 配置**
   ```bash
   nano /opt/xray-proxy/config/clash-config-tls.yaml
   # 修改 port: 443 为你想要的端口
   ```

3. **更新防火墙规则**
   ```bash
   ufw allow <新端口>/tcp
   ```

4. **重启服务**
   ```bash
   systemctl restart xray
   ```

### 修改域名

1. **更新 DNS 记录**
   - 在域名服务商处修改 A 记录

2. **重新申请证书**
   ```bash
   cd /opt/xray-proxy/scripts
   # 编辑 setup-tls.sh 修改域名
   ./setup-tls.sh
   ```

3. **更新配置文件中的域名**
   ```bash
   # 编辑 Xray 配置
   nano /opt/xray-proxy/config/xray-config-tls.json
   # 编辑 Clash 配置
   nano /opt/xray-proxy/config/clash-config-tls.yaml
   ```

## 📚 文档说明

- **README.md**: 本文件，总体说明
- **USAGE_GUIDE.md**: 详细使用指南
- **TLS_SETUP_GUIDE.md**: TLS 配置完整指南
- **SECURITY_DETAILS.md**: 安全配置详细说明
- **SECURITY_RISKS.md**: 风险评估和建议
- **CLASH_SETUP.md**: Clash 客户端配置说明
- **DNS_SETUP.md**: DNS 配置说明
- **QUICK_START.txt**: 快速开始指南

## 🔄 服务管理

```bash
# 查看状态
systemctl status xray

# 启动服务
systemctl start xray

# 停止服务
systemctl stop xray

# 重启服务
systemctl restart xray

# 查看日志
tail -f /var/log/xray/access.log
tail -f /var/log/xray/error.log
```

## 🔐 安全建议

1. **保护 UUID**：不要分享配置文件
2. **使用 TLS**：推荐使用 TLS 加密版本
3. **定期更新**：保持 Xray 到最新版本
4. **监控日志**：定期检查访问日志

## 📝 当前配置信息

- **服务器地址**: www.example.com (1.2.3.4)
- **端口**: 443
- **协议**: VMess
- **UUID**: YOUR_UUID_HERE
- **TLS**: 已启用

## 🆘 故障排除

### 服务启动失败

1. 检查配置文件语法
   ```bash
   xray -test -config /usr/local/etc/xray/config.json
   ```

2. 检查证书文件权限
   ```bash
   ls -la /usr/local/etc/xray/cert/
   ```

3. 查看错误日志
   ```bash
   journalctl -u xray -n 50
   ```

### 无法连接

1. 检查防火墙
   ```bash
   ufw status
   ss -tlnp | grep 443
   ```

2. 检查 DNS 解析
   ```bash
   dig www.example.com
   ```

3. 测试 TLS 连接
   ```bash
   openssl s_client -connect www.example.com:443
   ```

## 📦 备份和恢复

### 备份配置

```bash
tar -czf xray-proxy-backup-$(date +%Y%m%d).tar.gz /opt/xray-proxy/
```

### 恢复配置

```bash
tar -xzf xray-proxy-backup-YYYYMMDD.tar.gz -C /
```

---

**版本**: 1.0  
**最后更新**: 2025-12-11  
**维护者**: 用户


