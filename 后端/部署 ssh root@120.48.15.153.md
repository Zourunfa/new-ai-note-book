⏺

了解，百度云的实例。你的关键配置： ┌──────┬───────────────┬────────────────────────┐ │ 项目 │ 值 │ 备注 │ ├──────┼───────────────┼────────────────────────┤ │ IP │ 120.48.15.153 │ 公网 IP │ ├──────┼───────────────┼────────────────────────┤ │ 带宽 │

1Mbps

│ 偏慢，下载视频会比较久 │ ├──────┼───────────────┼────────────────────────┤ │ 配置 │ 2核2G │ 需加 swap │ ├──────┼───────────────┼────────────────────────┤ │ 系统 │ Ubuntu 22.04 │ OK │ └──────┴───────────────┴────────────────────────┘ ---

百度云部署方案

第一步：SSH 登录

ssh root@120.48.15.153 输入创建实例时设置的密码。如果没设密码，在百度云控制台重置密码后重启实例 。

第二步：加 Swap（2G 内存必做）

fallocate -l 2G /swapfile chmod 600 /swapfile mkswap /swapfile swapon /swapfile

echo

'/swapfile none swap sw 0 0'

>> /etc/fstab free -h

# 确认 Swap: 2.0G

第三步：安装基础依赖

apt update && apt upgrade -y apt install -y curl git nginx ffmpeg python3 python3-pip python3-venv

第四步：安装 Node.js 20

curl -fsSL https://deb.nodesource.com/setup_20.x | bash - apt install -y nodejs node -v

# 确认 v20.x

第五步：安装 PM2 + VideoCaptioner

npm install -g pm2 pip3 install videocaptioner videocaptioner --

help

# 验证

第六步：部署项目

先把项目推到 GitHub（如果还没推的话），然后在服务器上：

cd

/opt git

clone

https://github.com/你的用户名/bilibili-subtitle-analyzer.git

cd

bilibili-subtitle-analyzer npm install --registry=https://registry.npmmirror.com npm run build

第七步：配置环境变量

cat > /opt/bilibili-subtitle-analyzer/.env.local <<

'EOF'

DASHSCOPE_API_KEY=sk-d2705e3b0ddb48e2a0fd26fbcd1e1535 BILIBILI_SESSDATA=9a93e540%2C1790512938%2C3d75b%2A32CjACcDFjs-IMdKeu-OrS RCdgd2FdpYoRy-jcB7k79Xjwz7vKqZCtB_GkDv6KMnbVoewSVmFIeWcyOFZtcDVHSlZvTGJn eGhxRk9IODZRdy1WR05aVzMwYm1RSW01X25RYzVKMTh3RjRzTTJCdnVpUC0yUU0wbmNsSkhr X2U1RUdfQ1QtOG02dnVRIIEC EOF

第八步：PM2 启动

cd

/opt/bilibili-subtitle-analyzer pm2 start npm --name

"subtitle"

-- start pm2 save pm2 startup

# 按提示执行输出的命令，设置开机自启

第九步：Nginx 反向代理

cat > /etc/nginx/sites-available/subtitle <<

'EOF'

server { listen 80; server_name _; client_max_body_size 50m; location / { proxy_pass http://127.0.0.1:3000; proxy_http_version 1.1; proxy_set_header Host $host; proxy_set_header X-Real-IP $remote_addr; proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for; proxy_set_header X-Forwarded-Proto $scheme; proxy_read_timeout 300s; proxy_send_timeout 300s; } } EOF ln -sf /etc/nginx/sites-available/subtitle /etc/nginx/sites-enabled/ rm -f /etc/nginx/sites-enabled/default nginx -t && systemctl restart nginx

第十步：百度云安全组放行 80 端口

1. 百度云控制台 → 云服务器 → 安全组 2. 找到实例绑定的安全组 → 添加入站规则： -

协议

：TCP -

端口

：80 -

源地址

：0.0.0.0/0 -

策略

：允许 3. 如果安全组是默认的，可能已经放行了，检查一下

验证

浏览器访问

http://120.48.15.153

---

带宽问题

你的带宽只有

1Mbps

（~128KB/s），下载视频会比较慢。对于一个 10 分钟的视频： - 音频大约 10-20MB - 1Mbps 下载需要

1-3 分钟

这个可以接受，用户等待时会看到"正在下载视频..."的进度提示。如果以后觉得 慢，可以在百度云控制台升级带宽。

运维命令

pm2 status

# 查看状态

pm2 logs subtitle

# 查看日志

pm2 restart subtitle

# 重启

# 更新代码

cd

/opt/bilibili-subtitle-analyzer git pull npm install --registry=https://registry.npmmirror.com npm run build pm2 restart subtitle --- 你可以先 SSH 上去试试，遇到任何问题发给我。

✻ Crunched for 45s

❯

怎么查看自己的云服务器的连接密码 连接密码 就是百度的登录密码吗

⏺

不是，服务器密码和百度云账号密码是

分开的

。

查看或重置服务器密码

1. 登录百度云控制台 →

云服务器 BCC

2. 找到你的实例

instance-b895n4mw

3. 点击实例名称进入详情页 4. 右上角或操作栏找到

「重置密码」

5. 设置一个新密码（需要包含大小写字母+数字，8-30位） 6. 重置后需要

重启实例

才能生效

然后连接

ssh root@120.48.15.153

# 输入你刚设置的密码

▎

第一次连接会提示

Are you sure you want to continue connecting?

，输入

yes

回车即可。