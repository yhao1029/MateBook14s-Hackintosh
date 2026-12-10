# 安装与实机验证计划

仓库当前包含从实机提取并清理身份字段的 `EFI/BOOT + EFI/OC` 样例。它不是全盘 EFI 分区镜像；首次启动前必须为 `PlatformInfo -> Generic` 生成自己的 SystemSerialNumber、MLB、ROM 和 SystemUUID。不要复用或公开自己的标识。

## 当前机器重新核对

1. 备份当前能启动的 EFI 到独立介质，并记录 EFI 分区 UUID。
2. 在 OpenCore Picker 选择测试 EFI 启动；先确认键盘、内屏和 USB 输入可用。
3. 安装完成后运行 `scripts/collect-state.sh`。采集报告不要直接公开，可能含硬件序列信息。
4. 逐项检查 Metal、Wi-Fi 连接、蓝牙、扬声器、麦克风、耳机、亮度键、音量/静音键、合盖睡眠和电源键唤醒。
5. 睡眠测试记录 AC/电池、USB4 外接显卡、睡眠时间、唤醒方式，以及 SLP_S0 / S0i2 / S0i3 状态。

## 非 EFI 组件

图形加速、Intel Wi-Fi/蓝牙及 SN6140 音频部分依赖 macOS 内加载的第三方 kext / 配套组件。安装器应以对应版本的官方发布页为来源，并与 EFI 配置版本一致；不要把多个版本混装。当前仓库没有可安全通用化的一键提权安装脚本，待校验当前 EFI 和每个依赖后再补。

## 恢复

测试失败时通过 OpenCore Picker 启动原 EFI。不要在系统内用不匹配的脚本覆盖 EFI。内置 EFI 的挂载点和磁盘编号每次启动都可能变化，必须按 UUID 识别。
