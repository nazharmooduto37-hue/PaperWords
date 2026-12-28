# 听写本 · PaperWords

适用于 Android 6.0 及以上的英语纸上默写工具。[下载 v1.1 安装包](https://github.com/nazharmooduto37-hue/PaperWords/releases/download/v1.1/PaperWords-1.1.apk)

## 使用方法

1. 选择内置词表、粘贴英文，或点击「拍照导入」。内置 100 个词可离线朗读，其他词需系统英文语音引擎。
2. 选择每词读 1 至 3 遍、朗读速度和顺序。最后一遍读完后，留出 1 至 60 秒书写时间。
3. 在纸上默写，结束后按顺序核对答案。标记写错的词即可单独重练。

![首页、API 设置及模拟识别结果](preview.png)

## 拍照导入

在手机端填写自己的 [DeepSeek API Key](https://platform.deepseek.com/api_keys)。确认拍照或选择图片后，应用会将图片发送到 DeepSeek 官方接口，使用 deepseek-flash 整理词条，可能产生 API 费用。请避开个人信息，核对识别结果后再追加或替换。密钥通过 Android Keystore 加密保存在本机。

已在 Android 15 模拟器上测试拍照和模拟响应导入，尚未使用真实 API Key 验证在线识别。

## 本地构建

Windows 下安装 JDK 21、Android SDK Platform 35 和 Build Tools 34.0.0、35.0.0。SDK 默认目录为 %LOCALAPPDATA%\Android\Sdk。将 JDK 的 bin 目录加入 PATH 后，在仓库根目录用 PowerShell 运行：

```powershell
.\build.ps1
```

生成的 APK 位于 build\PaperWords.apk。首次构建生成独立签名，请妥善保管 signing.p12 和 key.txt，勿上传。自行构建的版本不能直接覆盖 Releases 版。内置发音由 Microsoft Zira 合成，供个人练习。

## 开源许可

项目原创源代码及文档采用 [MIT 许可证](LICENSE)。内置音频由 Microsoft Zira 合成，不在上述源码授权范围内。再分发音频前请确认适用的语音授权，或换用自己有权使用的录音。DeepSeek 服务适用其自身条款。
