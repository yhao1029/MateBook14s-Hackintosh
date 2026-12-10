# 实机功能状态（截至 2026-12-10）

| 子系统 | 实测状态 | 限制/复核事项 |
|---|---|---|
| Intel Iris Xe A7A0 | WhateverXe 图形加速已运行，窗口/视频/Metal 有实机确认 | 当前版本及 EFI 要启动后复核；升级需按 WhateverXe 上游兼容矩阵 |
| Wi-Fi | AX211 已经通过 itlwm 路线获得 macOS 系统网络接口，可连接无线网络 | 不是 Apple 原生 Airport 驱动；隔空投送/AWDL 功能与系统菜单能力依赖当前 kext/补丁组合 |
| 蓝牙 | Intel 蓝牙固件与 Apple 蓝牙栈组合可用，设备可配对连接 | 睡眠唤醒、BLE 特例及双系统密钥同步需分别验证 |
| 音频 | SN6140 路径下内置扬声器、内置麦克风、3.5mm 输出曾实机清晰工作 | 插拔瞬态杂音曾残留；睡眠后各路径与麦克风增益需复核 |
| 睡眠 | S0ixStandby 进入 S0i2 并成功唤醒；合盖/开盖曾成功 | S0i3 未进入；睡眠时长和外围组合样本有限；偶发唤醒/电池识别问题还需继续观察 |
| 键盘亮度键 | 已修复并实测响应 | 当前 EFI/ACPI 补丁需复核 |
| 静音/音量键 | 已修复静音后音量键不响应问题 | 睡眠/重启后需回归检查 |
| 摄像头 | UVC 摄像头可用于普通视频采集 | 可用不等于支持人脸登录 |
| 电池 | 最近一次交接状态重启后恢复识别 | 曾有电池图标消失/容量 0 的情况，根因不明 |
| 触摸板 | Goodix I2C 设备通过 VoodooI2C 路线配置 | 多系统启动后曾偶发失灵；未确认根因 |
| Goodix GXFP5130 指纹 | 硬件可枚举 | macOS 驱动与认证实现未完成 |
| Windows Hello 类人脸登录 | IR 摄像头采集和实验性特征匹配已研究 | 系统登录/锁屏链未完成；sudo PAM 原型仅可选，不等同强认证 |
| USB4 外接 RX 7600M XT | 可识别外设 | 不纳入稳定图形加速保证；睡眠测试需记录连接状态 |

## 关键睡眠设置的交接依据

最近快照使用 S0ixStandby 0.6.17、WhateverXe-S0 睡眠修正和 `-s0ixhdapm` 等参数。交接摘要记录为 S0i2、不是 S0i3；必须从当前 EFI 重新核实启动参数、kext/SSDT 文件及 `pmset -g`，不可将历史快照盲目覆盖到实机。

## 参考来源

- B站参考视频：<https://www.bilibili.com/video/BV1Cx4w67EAh/>
- 同机型研究：<https://github.com/linecodesxx/Huawei-MateBook-14s-2023-Hackintosh>
- WhateverXe：<https://github.com/b00t0x/WhateverXe>
- VoodooI2C：<https://github.com/VoodooI2C/VoodooI2C>
- OpenIntelWireless：<https://github.com/OpenIntelWireless>
- SN6140 AppleALC 参考：<https://github.com/chenhggu6475/Senary-SN6140-AppleALC-Hackintosh>
