# TLS 加密配置完整指南

## 📋 配置步骤

### 第一步：配置 DNS（必须在阿里云完成）

1. 登录阿里云控制台
2. 进入「域名」→「域名解析」
3. 找到 `example.com` 域名
4. 添加 A 记录：
   - **主机记录**: `@` (或留空)
   - **记录类型**: `A`
   - **记录值**: `1.2.3.4`
   - **TTL**: `600` (或默认值)
5. 保存并等待 DNS 生效（通常几分钟）

### 第二步：验证 DNS 是否生效

在服务器上运行：
```bash
dig +short example.com
```

应该返回: `1.2.3.4`

如果返回空或错误，说明 DNS 还未生效，请等待几分钟后重试。

### 第三步：申请并安装证书

DNS 生效后，运行：
```bash
cd /root/poly-15-mins
./setup-tls.sh
```

这个脚本会：
- ✅ 检查 DNS 配置
- ✅ 申请 SSL 证书
- ✅ 安装证书到 `/usr/local/etc/xray/cert/`
- ✅ 自动配置证书权限

### 第四步：更新 Xray 配置

证书安装成功后，更新 Xray 配置：
```bash
# 备份当前配置
cp /usr/local/etc/xray/config.json /usr/local/etc/xray/config.json.backup

# 使用新的 TLS 配置
cp /root/poly-15-mins/xray-config-tls.json /usr/local/etc/xray/config.json

# 测试配置
xray -test -config /usr/local/etc/xray/config.json

# 重启服务（不会断开连接，只是重新加载配置）
systemctl restart xray
```

### 第五步：更新 Clash 配置

将 `clash-config-tls.yaml` 下载到你的 Mac，替换原来的配置。

或者手动修改 Clash 配置，将：
- `server: 1.2.3.4` 改为 `server: example.com`
- `tls: false` 改为 `tls: true`
- 添加 `servername: example.com`

## 🔍 验证配置

### 检查证书
```bash
ls -la /usr/local/etc/xray/cert/
# 应该看到 example.com.crt 和 example.com.key
```

### 检查服务状态
```bash
systemctl status xray
# 应该显示 active (running)
```

### 测试 TLS 连接
```bash
openssl s_client -connect example.com:443 -servername example.com < /dev/null
# 应该看到证书信息
```

## ⚠️ 注意事项

1. **DNS 必须配置正确**：证书申请需要验证域名所有权
2. **80 端口需要开放**：申请证书时需要使用 80 端口进行验证
3. **证书自动续期**：acme.sh 会自动续期证书，无需手动操作
4. **服务不会断开**：使用 `systemctl restart` 会平滑重启，不会断开现有连接

## 🚨 如果遇到问题

### DNS 未生效
- 等待几分钟让 DNS 传播
- 检查阿里云 DNS 配置是否正确
- 使用 `dig example.com` 检查解析

### 证书申请失败
- 检查 80 端口是否被占用
- 检查防火墙是否开放 80 端口
- 确保 DNS 已正确解析到服务器 IP

### 服务启动失败
- 检查证书文件是否存在
- 检查证书文件权限（key 应该是 600，crt 应该是 644）
- 查看日志：`journalctl -u xray -n 50`

## 📁 相关文件

- `/root/poly-15-mins/setup-tls.sh` - 证书申请脚本
- `/root/poly-15-mins/xray-config-tls.json` - 带 TLS 的 Xray 配置
- `/root/poly-15-mins/clash-config-tls.yaml` - 带 TLS 的 Clash 配置
- `/usr/local/etc/xray/cert/` - 证书存储目录

