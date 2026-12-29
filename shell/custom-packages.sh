#!/bin/sh
# =====================================================================
# 自定义插件清单（编译进固件的 LuCI 插件 / 软件包）
#
# 用法：
#   1. 想要哪个插件，就把对应行前面的 # 删掉；不想要就加回 #。
#   2. 每行都往 CUSTOM_PACKAGES 后面追加包名，空格分隔。
#   3. 支持任意当前软件源里存在的包名，不确定的可以用 -包名 排除。
#   4. 基础项（LuCI 界面、简体中文、dnsmasq-full）由 workflow 固定编入，
#      不用写在这里。
#
# 注意：插件勾得越多固件越大，超过设备分区容量会编译失败或刷不进去；
#       带依赖冲突的插件（例如几个代理/防火墙类）不要全开，按需选。
# =====================================================================

CUSTOM_PACKAGES=""

# ---------------------------------------------------------------------
# 一、OpenClash 代理（默认启用；不想要就在行首加 #）
#   选中后 workflow 会自动补上 kmod-tun / kmod-inet-diag / kmod-nft-tproxy
# ---------------------------------------------------------------------
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-openclash"

# ---------------------------------------------------------------------
# 二、光猫（RTL9617C / RTL9607DM）专用管理界面，来自 rtl9617c 软件源
# ---------------------------------------------------------------------
# 光猫 PON 管理：光功率、LOID/SN 认证、CPU 调频等（默认启用）
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-rtl9617c-pon"
# IPTV 组播融合控制中心（单播代理、组播转单播）（默认启用）
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-rtl9617c-iptv-v2"
# PE 协处理器管理面板：频率/利用率、三态角色切换（默认启用）
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-rtl9617c-pe"
# 多 WAN 管理（默认启用）
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-rtl9617c-multiwan"
# QoS 智能流控（qos 和 qos-v2 二选一，不要同时开）（默认启用 qos-v2）
CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-rtl9617c-qos-v2"

# 首页小挂件（来自 rtl9617c_toys 软件源）
# 首页 SoC 实时温度
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-rtl9617c-status-temp"
# 客户端流量统计
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-rtl9617c-client-stats"
# PON 桥接
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-rtl9617c-pon-bridge"

# 天邑 TYFZA1 系列 FTTR 全光组网机型才需要（其他机型不要开）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES openwrt-fttr luci-app-fttr"

# ---------------------------------------------------------------------
# 三、OpenWrt 官方 LuCI 应用（锁定版本 luci 源里的全部 104 个应用）
# ---------------------------------------------------------------------
# 访问控制（限制 LuCI/SSH 访问来源）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-acl"
# ACME 自动申请 HTTPS 证书
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-acme"
# DNS 广告拦截
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-adblock"
# 快速 DNS 广告拦截
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-adblock-fast"
# AdGuardHome DNS 去广告
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-adguardhome"
# 高级重启（多分区/多系统切换）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-advanced-reboot"
# 反广告拦截
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-antiblock"
# 网络延迟/质量监测（apinger）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-apinger"
# Aria2 下载
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-aria2"
# 在线固件升级（Attended Sysupgrade）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-attendedsysupgrade"
# Babel 路由协议
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-babeld"
# 入侵检测与封禁
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-banip"
# BCP38 入口过滤（防伪造源地址）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-bcp38"
# BMX7 网状网络路由
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-bmx7"
# NTP 时间同步（chrony）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-chrony"
# ClamAV 病毒扫描
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-clamav"
# Cloudflare Tunnel 内网穿透
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-cloudflared"
# 自定义命令快捷按钮
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-commands"
# CoovaChilli 认证门户（Wi-Fi 认证）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-coovachilli"
# CrowdSec 防火墙联动封禁
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-crowdsec-firewall-bouncer"
# 通过 SSH 接入 Tailscale
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-csshnpd"
# 无线漫游（DAWN）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-dawn"
# 动态域名（DDNS）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-ddns"
# Docker 管理
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-dockerman"
# ADS-B 飞机信号接收（dump1090）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-dump1090"
# 邮件通知
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-email"
# EoIP 隧道
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-eoip"
# 官方示例插件（一般不用）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-example"
# 文件浏览器
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-filebrowser"
# 文件管理
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-filemanager"
# 防火墙
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-firewall"
# FRP 内网穿透客户端
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-frpc"
# FRP 内网穿透服务端
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-frps"
# 单包认证（FWKNOP）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-fwknopd"
# 硬盘休眠
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-hd-idle"
# DoH DNS 代理（https-dns-proxy）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-https-dns-proxy"
# 中断负载均衡（irqbalance）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-irqbalance"
# 高可用（Keepalived / VRRP）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-keepalived"
# SMB 文件共享（ksmbd）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-ksmbd"
# LED 按无线信号强度指示
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-ledtrig-rssi"
# LED 按交换机端口指示
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-ledtrig-switch"
# LED 按 USB 端口指示
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-ledtrig-usbport"
# LibreSpeed 测速
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-librespeed"
# IPsec VPN（Libreswan）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-libreswan"
# LLDP 邻居发现
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-lldpd"
# LoRaWAN 基站
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-lorawan-basicstation"
# LXC 容器
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-lxc"
# DLNA 媒体共享（miniDLNA）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-minidlna"
# MQTT 服务器（mosquitto）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-mosquitto"
# 多 WAN 负载均衡（mwan3）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-mwan3"
# NAT 打洞 / 端口映射（natmap）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-natmap"
# NextDNS DNS 过滤
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-nextdns"
# 流量统计（nlbwmon）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-nlbwmon"
# UPS 电源管理（NUT）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-nut"
# OpenConnect VPN
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-ocserv"
# OLSR 路由协议
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-olsr"
# OLSR 服务
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-olsr-services"
# OLSR 可视化
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-olsr-viz"
# IGMP/MLD 组播代理（omcproxy）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-omcproxy"
# OpenList 网盘/列表程序
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-openlist"
# OpenWISP 集中管理客户端
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-openwisp"
# 打印机共享（p910nd）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-p910nd"
# 软件包管理
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-package-manager"
# PageKite 内网穿透
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-pagekitec"
# 策略路由 / 分流（PBR）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-pbr"
# 轻量 HTTP 代理（Privoxy）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-privoxy"
# 旧版 QoS
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-qos-legacy"
# QoSify 限速 / 流分类
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-qosify"
# CalDAV/CardDAV 日历通讯录（Radicale3）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-radicale3"
# PPPoE 服务器
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-rp-pppoe-server"
# RustDesk 远程桌面中继
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-rustdesk-server"
# SMB 文件共享（Samba4）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-samba4"
# 串口转网络（ser2net）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-ser2net"
# SFP 光模块信息
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-sfp-info"
# 流量分流规则（shunt）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-shunt"
# SmartDNS
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-smartdns"
# SNMP 监控
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-snmpd"
# SoftEther VPN
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-softether"
# SQM 智能队列 / 流量整形
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-sqm"
# Squid 缓存代理
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-squid"
# SSH 隧道
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-sshtunnel"
# 系统统计图表（collectd）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-statistics"
# IPsec VPN（strongSwan）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-strongswan-swanctl"
# Tailscale 组网
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-tailscale-community"
# 轻量 HTTP 代理（tinyproxy）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-tinyproxy"
# Tor 匿名网络
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-tor"
# BT 下载（Transmission）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-transmission"
# 旅行伴侣（自动连 Wi-Fi）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-travelmate"
# 网页终端（TTYD）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-ttyd"
# IPTV 组播转单播（udpxy）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-udpxy"
# uhttpd Web 服务器设置
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-uhttpd"
# Unbound DNS 递归解析
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-unbound"
# UPnP 端口映射
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-upnp"
# 无线漫游协调（uSteer）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-usteer"
# USB 摄像头推流（uStreamer）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-ustreamer"
# V2RayA 代理客户端
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-v2raya"
# 网络流量监控（vnStat2）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-vnstat2"
# 网络断线检测并重启
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-watchcat"
# WeeChat IRC 客户端
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-weechat"
# Wi-Fi 连接历史
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-wifihistory"
# 无线定时开关
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-wifischedule"
# 网络唤醒（WOL）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-wol"
# xfrpc 客户端
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-xfrpc"
# xinetd 服务管理
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-xinetd"
# CJDNS 网状网络（来自 routing 源）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-app-cjdns"

# ---------------------------------------------------------------------
# 四、OpenWrt 官方 LuCI 协议插件（27 个）
# ---------------------------------------------------------------------
# 3G 拨号
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-3g"
# AutoIP
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-autoip"
# Batman-adv 网状网
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-batman-adv"
# 外部协议脚本
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-external"
# GRE 隧道
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-gre"
# HNCP 家庭网络配置
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-hnet"
# IPIP 隧道
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-ipip"
# IPv6（基础系统已含）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-ipv6"
# 移动宽带 MBIM
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-mbim"
# ModemManager 拨号
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-modemmanager"
# 移动宽带 NCM
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-ncm"
# Nebula 组网
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-nebula"
# OpenConnect 客户端
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-openconnect"
# FortiVPN 客户端
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-openfortivpn"
# OpenVPN 客户端
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-openvpn"
# PPP / PPPoE（基础系统已含）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-ppp"
# PPP over SSH
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-pppossh"
# 移动宽带 QMI
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-qmi"
# 中继桥
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-relay"
# SSTP VPN
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-sstp"
# UNET 网状网络
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-unet"
# Cisco VPN 客户端（vpnc）
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-vpnc"
# VTI 隧道
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-vti"
# VXLAN
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-vxlan"
# WireGuard VPN
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-wireguard"
# XFRM IPsec
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-xfrm"
# Yggdrasil 网络
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-proto-yggdrasil"

# ---------------------------------------------------------------------
# 五、LuCI 主题（3 个；bootstrap 是基础系统默认主题）
# ---------------------------------------------------------------------
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-theme-bootstrap"
# Footstrap 主题
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-theme-footstrap"
# Material 主题
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES luci-theme-material"

# ---------------------------------------------------------------------
# 六、自由追加 / 排除（可按需修改）
# ---------------------------------------------------------------------
# 想装上面没列出的包，直接写包名，空格分隔，例如：
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES 包名1 包名2"
# 想排除某个包（例如不要某个默认依赖），包名前加减号：
#CUSTOM_PACKAGES="$CUSTOM_PACKAGES -luci-app-xxx"
