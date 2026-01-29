# 🚀 梯子服务使用指南

## ✅ 服务状态

- **服务状态**: ✅ 运行中（已启用 TLS 加密）
- **服务器地址**: `www.example.com` (或 `1.2.3.4`)
- **端口**: `443`
- **协议**: `VMess`
- **TLS 加密**: ✅ 已启用
- **安全性**: ⭐⭐⭐⭐⭐ (高安全性)

## 📱 在 ClashX 中使用（Mac）

### 方法一：直接导入配置文件（推荐）

1. **下载配置文件**
   - 将 `/root/poly-15-mins/clash-config-tls.yaml` 下载到你的 Mac
   - 或者直接复制下面的配置内容

2. **导入到 ClashX**
   - 打开 ClashX
   - 点击菜单栏 ClashX 图标 → **配置** → **打开配置文件夹**
   - 将配置文件复制进去，重命名为 `config.yaml`（或替换现有的）
   - 在 ClashX 中点击 **配置** → **重新加载配置**

3. **选择节点并启用**
   - 在 ClashX 菜单栏图标中，选择 **出站模式** → **规则判断**
   - 选择节点：**Proxy** → **Xray-VMess-TLS**
   - 点击 **设置为系统代理**（可选，如果使用规则模式则不需要）

4. **测试连接**
   - 打开浏览器访问：https://www.google.com
   - 如果能够访问，说明配置成功！🎉

### 方法二：手动添加节点

如果你已经有 Clash 配置，只需要添加这个节点：

```yaml
proxies:
  - name: "Xray-VMess-TLS"
    type: vmess
    server: www.example.com
    port: 443
    uuid: YOUR_UUID_HERE
    alterId: 0
    cipher: auto
    network: tcp
    tls: true
    servername: www.example.com
```

然后在 `proxy-groups` 中添加：

```yaml
proxy-groups:
  - name: "Proxy"
    type: select
    proxies:
      - "Xray-VMess-TLS"
      - "DIRECT"
```

## 🔧 服务器连接信息

```
服务器地址: www.example.com (或 1.2.3.4)
端口: 443
UUID: YOUR_UUID_HERE
协议: VMess
传输: TCP
TLS: 已启用
```

## 📋 配置文件内容

完整的 Clash 配置文件内容：

```yaml
port: 7890
socks-port: 7891
allow-lan: false
mode: rule
log-level: info
external-controller: 127.0.0.1:9090

proxies:
  - name: "Xray-VMess-TLS"
    type: vmess
    server: www.example.com
    port: 443
    uuid: YOUR_UUID_HERE
    alterId: 0
    cipher: auto
    network: tcp
    tls: true
    servername: www.example.com

proxy-groups:
  - name: "Proxy"
    type: select
    proxies:
      - "Xray-VMess-TLS"
      - "DIRECT"

  - name: "Auto"
    type: url-test
    proxies:
      - "Xray-VMess-TLS"
    url: 'http://www.gstatic.com/generate_204'
    interval: 300

rules:
  - DOMAIN-SUFFIX,local,DIRECT
  - IP-CIDR,127.0.0.0/8,DIRECT
  - IP-CIDR,172.16.0.0/12,DIRECT
  - IP-CIDR,192.168.0.0/16,DIRECT
  - IP-CIDR,10.0.0.0/8,DIRECT
  - GEOIP,CN,DIRECT
  - MATCH,Proxy
```

## 🎯 使用建议

1. **使用规则模式**（已配置）
   - 国内网站自动直连，速度快
   - 国外网站自动走代理，无需手动切换

2. **测试连接**
   - 访问 https://www.google.com
   - 访问 https://www.youtube.com
   - 如果都能访问，说明一切正常

3. **如果连接失败**
   - 检查 ClashX 是否已启动
   - 检查是否选择了正确的节点
   - 检查网络连接是否正常
   - 查看 ClashX 日志

## 🔒 安全性说明

- ✅ **TLS 加密已启用**：流量完全加密，看起来像正常的 HTTPS 连接
- ✅ **使用域名连接**：更安全，证书自动续期
- ✅ **443 端口**：标准 HTTPS 端口，不易被检测
- ✅ **VMess 协议**：成熟的代理协议，稳定可靠

## 📊 服务管理（服务器端）

如果需要管理服务器：

```bash
# 查看服务状态
systemctl status xray

# 查看日志
tail -f /var/log/xray/access.log
tail -f /var/log/xray/error.log

# 重启服务（不会断开连接）
systemctl restart xray
```

---

**现在就可以开始使用了！** 🎉

