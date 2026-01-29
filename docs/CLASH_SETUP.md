# Clash 代理服务器配置说明

## 服务器信息

- **服务器地址**: 1.2.3.4
- **端口**: 443
- **协议**: VMess
- **UUID**: YOUR_UUID_HERE
- **加密方式**: auto
- **传输协议**: TCP

## 使用方法

### 方法一：使用提供的 Clash 配置文件

1. 将 `clash-config.yaml` 文件复制到你的 Clash 客户端配置目录
2. 在 Clash 客户端中导入或选择此配置文件
3. 启动代理即可

### 方法二：手动添加节点

在 Clash 客户端中添加以下节点信息：

```yaml
proxies:
  - name: "Xray-VMess"
    type: vmess
    server: 1.2.3.4
    port: 443
    uuid: YOUR_UUID_HERE
    alterId: 0
    cipher: auto
    network: tcp
    tls: false
```

## 服务管理

### 查看服务状态
```bash
systemctl status xray
```

### 重启服务
```bash
systemctl restart xray
```

### 查看日志
```bash
tail -f /var/log/xray/access.log
tail -f /var/log/xray/error.log
```

### 停止服务
```bash
systemctl stop xray
```

### 启动服务
```bash
systemctl start xray
```

## 防火墙配置（如果需要）

如果服务器启用了防火墙，需要开放 443 端口：

```bash
# UFW
sudo ufw allow 443/tcp

# iptables
sudo iptables -A INPUT -p tcp --dport 443 -j ACCEPT
```

## 注意事项

1. 确保服务器防火墙已开放 443 端口
2. 如果 443 端口被占用，可以修改配置文件中的端口号
3. 建议定期更新 Xray 到最新版本
4. 为了安全，可以考虑启用 TLS 加密（需要域名和证书）

## 测试连接

可以使用以下命令测试服务是否正常运行：

```bash
# 检查端口是否监听
netstat -tlnp | grep 443
# 或
ss -tlnp | grep 443

# 检查服务状态
systemctl status xray
```

