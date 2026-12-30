# FakeLocation iOS（IPA 云编译）

Windows/Linux 本地无法编译 IPA，必须用 macOS + Xcode。
本项目用 GitHub Actions 的 macOS 机器云编译，不需要黑苹果，也不需要自己的 Mac。

## 出 IPA 步骤
1. 在 GitHub 新建仓库，把本文件夹全部文件推上去（或用 GitHub 网页上传）。
2. 打开仓库 Actions 页，运行 Build IPA（推送后自动跑）。
3. 跑完在 Artifacts 下载 FakeLocation-unsigned.ipa。
4. 未签名 IPA 用 AltStore / Sideloadly 用自己的 Apple ID 签名后装到 iPhone（免费签名 7 天过期）。

## 重要限制
iOS 沙盒：普通 IPA 改不了系统 GPS，装上也只能在 App 内显示模拟位置，
其他 App 读到的还是真实位置。全系统模拟位置只能走电脑 USB 开发者通道，
就是桌面 iPhone-Location-Sim 那个工具。越狱机另说。
