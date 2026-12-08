# 上帝之眼 iOS App 工程

这是一个 Capacitor 原生壳工程，把已经发布上线的「上帝之眼」网页应用（`https://gods-eye-view-24476.app.workbuddy.host/?sharecode=FEAKLFYKAR`）装进 iOS 原生 App。实时数据（航班、船舶、卫星、地震等）由云端站点提供，App 本身只负责显示，所以数据和网页版完全一致。

## 为什么这台 Windows 电脑不能直接产出 App

iOS App 必须在 macOS 上用 Xcode 编译并签名，这是苹果的工具链限制，Windows 无法安装 Xcode。工程本身已经全部准备就绪，最后一步「编译成 IPA + 签名 + 装到手机」有三条路可选。

## 工程现状（已完成）

- `capacitor.config.json`：应用标识 `com.workbuddy.godseyeview`，名称「上帝之眼」，指向云端站点
- `ios/App/App.xcodeproj`：完整 Xcode 工程
- `ios/App/App/Info.plist`：已开启外部站点加载、麦克风、相机权限
- `ios/App/App/Assets.xcassets/AppIcon.appiconset/AppIcon-512@2x.png`：1024×1024 应用图标
- Splash 启动图、启动画面配置
- Bundle ID 已统一为 `com.workbuddy.godseyeview`

## 三条构建路径

### 路径 A：云端构建 + TestFlight（推荐，不需要自己买 Mac）

需要：一个苹果开发者账号（99 美元/年）、一个 GitHub 账号。

1. 把 `gods-eye-view-ios` 整个目录推到你的 GitHub 仓库
2. 用 Codemagic 或 GitHub Actions 的 macOS 运行器构建 iOS
3. 在苹果开发者后台创建 App ID（`com.workbuddy.godseyeview`）和分发证书
4. 构建产物 IPA 上传到 App Store Connect → TestFlight
5. iPhone 安装 TestFlight，添加测试者后即可下载安装

### 路径 B：借一台 Mac 本地构建

需要：一台装有 Xcode 的 Mac（自己的或租的云 Mac）。

```bash
cd gods-eye-view-ios
npm install
npx cap sync ios
open ios/App/App.xcworkspace   # 用 Xcode 打开
```

在 Xcode 里选 Team（苹果开发者账号），连接 iPhone，点 Run 直接安装到手机。这条路最快，适合有 Mac 的情况。

### 路径 C：免费签名侧载（不花钱，但 7 天要重签一次）

需要：一个普通 Apple ID（不用开发者账号）、一台电脑。

用 AltStore 或 Sideloadly 这类工具，把编译好的 IPA 用免费 Apple ID 签名后装到 iPhone。缺点：签名 7 天过期，到期要连电脑重签一次。

## 关于分享码

App 加载的地址里带了分享码（`?sharecode=FEAKLFYKAR`），首次启动会写入访问凭证（有效期 30 天）。如果某天打开显示「链接不完整」，把 capacitor.config.json 里 `server.url` 的分享码更新为最新链接再重新构建即可。

## 关键文件校验

- Bundle ID：`com.workbuddy.godseyeview`（工程与配置一致）
- 云端地址：`https://gods-eye-view-24476.app.workbuddy.host/?sharecode=FEAKLFYKAR`
- 图标：1024×1024 PNG
