# ClashX 使用指南

## 使用场景确认 ✅

- **代理服务器**：1.2.3.4（日本）
- **客户端**：你在国内的 Mac 上使用 ClashX
- **目的**：通过这个服务器访问 Google 等服务

## 配置方法

### 方法一：直接导入配置文件（推荐）

1. 将 `clash-config.yaml` 文件下载到你的 Mac
2. 打开 ClashX
3. 点击菜单栏 ClashX 图标 → **配置** → **打开配置文件夹**
4. 将 `clash-config.yaml` 复制到配置文件夹，重命名为 `config.yaml`
5. 在 ClashX 中点击 **配置** → **重新加载配置**
6. 选择代理节点：**Proxy** → **Xray-VMess**
7. 点击 **设置为系统代理** 或 **出站模式** → **规则判断**

### 方法二：手动添加节点

1. 打开 ClashX
2. 点击菜单栏 ClashX 图标 → **配置** → **打开配置文件夹**
3. 编辑 `config.yaml`，在 `proxies:` 下添加：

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

4. 在 `proxy-groups:` 中添加：

```yaml
proxy-groups:
  - name: "Proxy"
    type: select
    proxies:
      - "Xray-VMess"
      - "DIRECT"
```

5. 重新加载配置

## 测试连接

1. 在 ClashX 中选择 **Xray-VMess** 节点
2. 打开浏览器访问：https://www.google.com
3. 如果能够访问，说明配置成功！

## 服务器信息

- **地址**: 1.2.3.4
- **端口**: 443
- **UUID**: YOUR_UUID_HERE
- **协议**: VMess
- **传输**: TCP

## 注意事项

1. 确保服务器防火墙已开放 443 端口（当前已监听）
2. 如果连接失败，检查：
   - ClashX 是否已启动
   - 是否选择了正确的节点
   - 网络连接是否正常
3. 建议使用规则模式，让国内网站直连，国外网站走代理
