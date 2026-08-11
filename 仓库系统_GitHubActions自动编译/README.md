# 📦 仓库本地系统 - Android APK 自动编译

本项目已将你的仓库系统网页封装为 Android App，并配置了 GitHub Actions 自动编译。

---

## 🚀 使用步骤（只需 3 步）

### 第 1 步：创建 GitHub 仓库

1. 打开 [github.com/new](https://github.com/new)
2. 仓库名称填写 `warehouse-app`（或其他你喜欢的名字）
3. 选择 **Public**（公开）或 **Private**（私有）都可以
4. **不要勾选** "Add a README file"
5. 点击 **Create repository**

### 第 2 步：上传代码

#### 方式 A：网页上传（最简单，无需命令行）

1. 解压本 ZIP 文件
2. 进入 GitHub 你刚创建的仓库页面
3. 点击 **"uploading an existing file"** 链接
4. 将解压后的所有文件和文件夹拖入上传区域
   - 注意：需要保持文件夹结构，包括 `.github/workflows/`
5. 点击 **Commit changes**

#### 方式 B：命令行上传（推荐）

```bash
# 解压 ZIP 后进入项目目录
cd 仓库系统_GitHubActions自动编译

# 初始化 git
git init
git add .
git commit -m "Initial commit"

# 连接到你的 GitHub 仓库（把下面的 URL 换成你的）
git remote add origin https://github.com/你的用户名/warehouse-app.git

# 推送代码
git branch -M main
git push -u origin main
```

### 第 3 步：下载 APK

1. 进入 GitHub 仓库页面 → 点击上方 **Actions** 标签
2. 你会看到名为 **"Build APK"** 的工作流正在运行（黄色圆点）
3. 等待约 3-5 分钟，直到变成绿色对勾 ✅
4. 点击进入该次运行记录 → 页面底部找到 **Artifacts**
5. 点击 **app-debug-apk** 下载 ZIP，解压后即可得到 `app-debug.apk`

> 💡 以后每次修改 `index.html` 并推送到 GitHub，Actions 都会自动重新编译，你只需回到 Actions 页面下载最新 APK 即可。

---

## 📱 应用功能

- ✅ **扫码入库 / 出库** - 调用摄像头扫描条形码
- ✅ **拍照上传** - 拍摄快递单号照片、产品图
- ✅ **数据本地持久化** - 使用 localStorage，卸载前数据不丢失
- ✅ **离线运行** - 核心页面打包在 App 内，不依赖服务器
- ✅ **热敏打印支持** - 入库确认单、出库凭证可直接打印

---

## ⚙️ 自定义配置

### 修改应用名称
编辑 `app/src/main/res/values/strings.xml` 中的 `app_name`。

### 修改应用图标
1. 准备一张 512×512 的 PNG 图标
2. 使用 [Android Asset Studio](https://romannurik.github.io/AndroidAssetStudio/icons-launcher.html) 生成图标包
3. 替换 `app/src/main/res/mipmap-*` 文件夹中的图标文件

### 更新网页内容
直接替换 `app/src/main/assets/index.html` 文件，然后推送，Actions 会自动重新编译。

---

## 🔧 常见问题

**Q: GitHub Actions 运行失败了怎么办？**
A: 进入 Actions 页面，点击失败的运行记录，查看日志。常见原因是网络问题，点击右上角 **Re-run jobs** 重新运行即可。

**Q: 可以编译 Release 版本吗？**
A: 可以。需要生成签名密钥（jks），然后在 `build.gradle` 中配置 signingConfigs。Release APK 需要签名才能安装。

**Q: 安装时提示"未知来源"？**
A: 安卓设置 → 安全 → 允许安装未知来源应用 → 选择浏览器/文件管理器 → 允许。

---

*由 GitHub Actions 自动构建* 🚀
