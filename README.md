# Huawei MateBook 14s (2023, i9-13900H) · macOS Tahoe Hackintosh

> 状态：基于一台 MateBook 14s 2023 实机持续整理。本文记录的是 2026-12-10 前后确认的状态；不是通用 EFI，也不保证其他批次、BIOS、屏幕或硬件配置可直接启动。

本仓库目标是记录完整可复现的配置，并尽量将工作收敛到 OpenCore EFI。当前机器的基础环境已经通过多轮实机调试：Iris Xe 图形加速、Intel 原生 Wi-Fi 接口、蓝牙、内置扬声器/麦克风/3.5mm 音频、S0i2 睡眠及合盖睡眠均有成功记录。各功能的版本、验证方式和边界见 [配置状态](docs/STATUS.md)。

## 重要说明

- 黑苹果需要自行准备合法取得的 macOS 安装器；本仓库不包含 macOS 镜像。
- 直接复制 EFI 不足以完成全部配置。图形加速、Wi-Fi、蓝牙和音频使用的部分组件需要在 macOS 内安装/启用；睡眠补丁也依赖特定版本和启动参数。
- 公开前不会放入本机序列号、MLB、ROM、系统 UUID、Wi-Fi/蓝牙密钥、人脸模板、用户目录、完整诊断日志或原始备份。EFI 样例须先清理 SMBIOS 并逐文件审查。
- 先在独立 U 盘 EFI 上测试。保留原 Windows/Zorin 和现有 EFI；不要直接覆盖唯一可启动配置。
- 目前已验证睡眠进入 S0i2；S0i3 尚未实现/验证，偶有电池识别及多系统重启状态问题，详见状态页。

## 机器信息

- Huawei MateBook 14s 2023，i9-13900H，Intel Iris Xe (A7A0)
- macOS Tahoe 26.7.3（Darwin 25，build 25G342）
- 内屏 2520×1680；Intel AX211 Wi-Fi/蓝牙；Conexant SN6140 音频
- Goodix GXTP7863 触摸板、FTSC1000 触摸屏、Goodix GXFP5130 指纹传感器

硬件识别是本机实测，不代表所有 2023 款 SKU 一致。

## 安装思路

1. 下载并校验发布页提供的、经过 SMBIOS 清理的 EFI 样例（若尚无 EFI release，请先按 [从现有系统恢复配置](docs/RECOVERY.md) 操作，不要猜配置）。
2. 在独立测试 U 盘 EFI 上启用 OpenCore；先用 INSTALL/安全配置启动，再逐项启用图形、无线、蓝牙和音频。
3. 在 macOS 中运行 `scripts/collect-state.sh` 采集只读状态；按 [组件安装与验证步骤](docs/INSTALL.md) 安装需要的第三方组件。
4. 对照状态页逐项实测；每次只改变一个变量。通过后再考虑复制到内置 EFI。

## 可选：sudo 人脸认证原型

本机另有实验性 sudo 人脸授权：终端执行 `sudo` 时可按回车尝试人脸识别，输入 `p` 后回车回退到密码。它不是 Windows Hello，也未完成充分的阈值、活体和攻击测试；不要用于高风险场景。锁屏解锁集成已撤回，桌面通用管理员权限仍使用系统原生认证。人脸模板和 PAM 二进制不随仓库发布。配置和撤回步骤见 [生物识别状态](docs/BIOMETRICS.md)。

## 尚未完成

- Windows Hello 风格的系统登录/锁屏人脸认证未完成。
- Goodix GXFP5130 指纹驱动和认证链未完成；不能作为 Touch ID 使用。
- S0i3 深度省电、所有外设组合下睡眠稳定性仍需继续验证。

## 来源与致谢

- 参考 B 站 UP 主视频及其 EFI： [BV1Cx4w67EAh](https://www.bilibili.com/video/BV1Cx4w67EAh/)。这是参考起点；本仓库配置经过本机硬件识别、调整和实测，不代表原视频作者背书。
- 参考同机型项目 [linecodesxx/Huawei-MateBook-14s-2023-Hackintosh](https://github.com/linecodesxx/Huawei-MateBook-14s-2023-Hackintosh) 及 OpenCore、WhateverXe、VoodooI2C、OpenIntelWireless、AppleALC 等上游文档。具体引用和版本记录见 [状态页](docs/STATUS.md)。

## 许可证

EFI、脚本和文档会分别标明许可与上游来源。Apple 软件及第三方 kext 依各自许可使用。未经清理的个人 EFI 不应公开上传。

## EFI 样例

仓库的 `EFI/` 目录已从本机内置 `NO NAME` EFI 分区的 `EFI/OC` 提取；配置与 2026-12-05 的实测工作快照逐字相同。公开版已清空 `SystemSerialNumber` / `MLB`，将 `ROM` 清零并清空 `SystemUUID`。**首次启动前必须用 GenSMBIOS 等工具生成并写入属于你自己的唯一 SMBIOS 值**；不要复用仓库占位值，也不要把个人 SMBIOS 提交到公开仓库。

源 EFI 的 `EFI/BOOT/BOOTX64.EFI` 与 Windows EFI 的 fallback 文件哈希相同，并非 OpenCore bootstrap。为让这个独立 EFI 样例可通过 UEFI 默认路径启动，仓库中的 `EFI/BOOT/BOOTx64.efi` 取自本机配套 OpenCore 1.0.8 EFI 工作包，且该包的 `OpenCore.efi` 与当前 OC 二进制哈希一致。`EFI/Microsoft` 与 `EFI/Zorin-Migrate` 不放入样例：OpenCore `ScanPolicy=0` 扫描并启动各系统，不需要复制 Windows BCD 或 Zorin 的 GRUB 文件。

该包是可审查的完整 **BOOT + OC** 目录，不是你本机 EFI 分区的逐字镜像。使用前先生成个人 SMBIOS，在 U 盘测试启动，并保留独立恢复介质。
