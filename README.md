<div align="center">
  <img src="assets/images/whale_avatar.png" width="112" alt="大肥鱼的收藏箱图标">
  <h1>大肥鱼的收藏箱 · Windows</h1>
  <p><strong>一个桌面收藏箱，收好 AI 工具、开源项目、文章、视频和常用提示词。</strong></p>
  <p><a href="https://github.com/akira399/whale-collection-windows/releases/latest"><strong>下载 Windows 免安装版</strong></a> · <a href="https://github.com/akira399/whale-collection">Android 版</a> · <a href="https://github.com/akira399/whale-collection-windows/issues">反馈问题</a></p>
  <p>Windows 10/11 x64 · 简体中文 · Flutter · 本地收藏</p>
</div>

## 把桌面上的好东西收起来

- **顺手收藏，回来就知道怎么用。** 粘贴 GitHub、工具官网、文章或视频链接，可一次收下最多 30 条。AI 帮你梳理简介、核心功能和标签，找到可验证的官网或下载页时提供直达按钮。
- **收藏箱里有一套提示词模板。** 把经常替换的主题写成 `{{主题}}`，使用时填写、预览并复制。置顶、备注、标签和组合搜索也适用于提示词。
- **桌面好操作，手机端的风格也在。** 宽窗口用左侧导航，窄窗口切回底栏。卡片光晕跟随鼠标，鲸鱼娘会问候、点评新收藏。单击可以闲聊，右键打开互动菜单，可以投喂小鱼、听冷笑话或随机翻一条收藏。主题、字号和背景可自定义。
- **收藏留在本机。** 离线可以收藏、查找和编辑。支持 JSON 备份，以及按选中条目导出 Markdown。

## 开始使用

1. 从 [Releases](https://github.com/akira399/whale-collection-windows/releases/latest) 下载 Windows x64 ZIP，解压后运行 `ai_tool_collection.exe`。请保留同目录的 DLL 与 `data` 文件夹。
2. 按 **Ctrl+N** 添加当前页面对应的链接或提示词，按 **Ctrl+F** 聚焦搜索框。
3. 在「设置 → AI 服务」填入自己的模型 Key 即可启用自动整理。可选 DeepSeek，也可设置兼容 `/chat/completions` 的 HTTPS 模型服务。
4. 更新桌面版时，退出程序并解压新版。收藏数据库保存在 Windows 用户应用数据目录。

## 手机与桌面之间迁移收藏

在两端打开「备份与恢复」。一端导出 JSON，另一端选中该文件导入。预览会列出新增和重复数量，确认后保留已有条目的本机版本。收藏、提示词、分类、标签、置顶和备注随备份交换。API Key 和外观设置保存在各自设备。 [Android 仓库](https://github.com/akira399/whale-collection) · [Android APK 下载](https://github.com/akira399/whale-collection/releases/latest)

## 从源码构建

使用 Flutter 3.47.9、Dart 3.13.7、Visual Studio 2022 的 C++ 桌面开发工作负载，以及 C++ ATL（x86/x64）组件。

```sh
flutter pub get
flutter run -d windows
flutter analyze
flutter build windows --release
```

构建输出位于 `build/windows/x64/runner/Release/`，分发时携带整个目录。SQLite 和运行时 DLL 随程序打包。 [Flutter Windows 构建文档](https://docs.flutter.dev/platform-integration/windows/building)

Windows 版由 Android v1.0.1 的提交派生，共用 Dart 收藏逻辑、数据库结构和备份格式，各自发布平台安装包。桌面窗口、Windows 文件选择和发布包的问题请提交到本仓库。 [共同的 Android 源码基线](https://github.com/akira399/whale-collection/tree/v1.0.1) · [Windows Issues](https://github.com/akira399/whale-collection-windows/issues)

## 许可与致谢

项目代码采用 [MIT 许可证](LICENSE)。字体依照 [SIL Open Font License](assets/fonts/OFL-NotoSerifSC.txt) 分发。鲸鱼娘形象灵感来自中文社区同人创作，角色图、图标及品牌素材独立于代码许可。 [梗鲸同人档案](https://aigengtu.com/)
