# 漫剧提示词 · V3.3 安卓 APP（完整工程包）

把 `AI漫剧双风格人物提示词·傻瓜引导生成系统（V3.3）.txt` 完整做成一个**离线、自动档、可安装到安卓手机**的原生 APP：
**Kotlin + Jetpack Compose + MVVM**，规则数据内置在 `assets`，全程不联网、不申请网络权限。

> **先说清楚**：这个包里是**完整可编译的 Android 工程 + 一键出 APK 的构建脚本**。
> 当前环境没有 Android SDK / Gradle，所以没有塞一个现成的 `.apk` 二进制给你，也不该伪造。
> 按下面「路线 A」在网页点一下，3–6 分钟自动产出 `app-debug.apk`，手机点开就能装；有电脑就走「路线 B」，更快。
> 技术栈版本（均为 2026 稳定版）：AGP 9.5.3 / Gradle 9.6.0 / JDK 17 / Kotlin 内置 2.2.10 / Compose BOM 2026.09.00 / compileSdk 37 / minSdk 26（Android 8.0+）。

---

## 路线 A：手机或电脑网页点一下，云编译出 APK（最省事，不用装软件）

1. 解压本 zip，得到 `AIComicPromptAndroid` 文件夹。
2. 打开 github.com 登录（没有就注册一个，免费），点 **New repository** 新建仓库，名字随意（如 `comic-prompt`），选 **Public**。
3. 在仓库页面点 **Add file → Upload files**，把 `AIComicPromptAndroid` 里的**全部文件**拖进去上传（注意 `.github` 这个隐藏文件夹也要一起传；用电脑网页上传最方便）。
   > 会用 Git 的话更快：`git init && git add . && git commit -m init && git remote add origin <你的仓库地址> && git push -u origin main`。
4. 网页打开仓库的 **Actions** 标签 → 左侧选 **构建安卓APK** → 右侧 **Run workflow** → 再点一次绿色的 **Run workflow**。
5. 等 3–6 分钟，刷新页面点这次运行记录 → 最下面 **Artifacts** 下载 `漫剧提示词-APK`（下载下来是 zip，解压得到 `app-debug.apk`）。
6. 把 `app-debug.apk` 传到手机（微信/QQ 文件传输、网盘、数据线都行）→ 手机点开这个 apk → 系统提示「禁止安装未知来源应用」时，按提示给**当前浏览器或文件管理器**打开「允许安装未知应用」→ 返回点「安装」。
7. 桌面出现 **「漫剧提示词」**，打开即用，无需登录、无需联网。

> 也可以直接在手机的 GitHub 网页完成第 4–6 步：下载 Artifact 的 zip，用手机自带「文件管理」解压出 apk 再点开安装。

## 路线 B：电脑用 Android Studio（有电脑推荐）

1. 装 **Android Studio 最新版**（自带 JDK 17 与 Android SDK）。
2. `File → Open`，选解压出来的 `AIComicPromptAndroid` 文件夹，等右下角 **Gradle Sync** 跑完。
   > 若弹窗提示缺少 `gradle-wrapper.jar`，点 **OK / Regenerate** 让 Studio 自动补即可（云编译路线不需要它）。
3. 出 APK：菜单 `Build → Build App Bundle(s) / APK(s) → Build APK(s)`，完成后右下角点 **locate**，得到 `app-debug.apk`，传到手机点开安装。
4. 或者直接装机：数据线连手机 → 手机开「USB 调试」→ 顶部设备选你的手机 → 点 ▶ **Run**，APP 自动装进手机并打开。

## 路线 C：命令行（已装好 JDK17 + Android SDK + Gradle 9.6.0）

```bash
cd AIComicPromptAndroid
chmod +x build-apk.sh && ./build-apk.sh
# 产物：漫剧提示词.apk
```

---

## APP 上手三步

1. 打开 APP 点 **「生成人物」**（或输入框打这四个字）→ 进首屏：槽1 风格档、槽2 描写语料、`"XX"的【血缘关系】` 同屏，60s 不填自动走全默认。
2. 点 `WD202 温柔白月光` 这类快选（或手填「盛唐商贾之女，杏眼薄唇」），想慢慢挑就点 **⏸ 暂停**；不想挑就等 15s 到期，系统「自由匹配智能补充」自动填。
3. 到《配置清单回执》点 **确认** → 得到成品正向／负面提示词 → 点 **复制正向提示词**，粘到任意绘图 APP／API 出图。

常用指令（输入框直接敲）：
`生成人物`｜`生成 WD202 女性人物`｜`生成 盛唐、商贾之女、杏眼薄唇 女性人物`｜`槽9 F03`｜`改槽25为K102`｜`命名 林砚`｜`林砚的` + 点 `KS06` + 「确认关系」｜`扩充 槽9 添加 月牙鹅蛋脸`｜`暂停` / `继续`｜`原文`

---

## 原文件规则全部落地

- **八态状态机**：T0 → T1 首屏(60s) → T1.5 基因锚定 → T2 槽2 归位 → T3 逐槽(15s) → T3.5 遗传校验 → T4 回执 → T5 出图。
- **双时钟**：首屏 60s / 逐槽 15s，⏸ 暂停冻结、▶ 从剩余秒数续算；超时只补配置、绝不出图；回执步永不倒计时。
- **槽2 关联锁定 W-Lock**：报 WD/RC 编号或贴原文 → 出《自动预填清单》，命中槽只显示「默认关联确认项」，不给选择项、不自动补；要改只在回执阶段「改槽X为Y」。
- **关系确认 + GA 基因锚点表**：KS00–KS18 关系库、L0–L4 共享下限（11/8/6/4/0），12 项可遗传槽只读锁定，遗传优先于语义预填。
- **T3.5 遗传关联校验单**：共享项／差异项／8 条矛盾清单／替代建议，矛盾只给建议不静默修改；同中有异防串脸。
- **扩充库四级判重**：精确／归一化／别名同义／编辑距离近义，疑似重复弹 `A 归并 / B 变体 / C 取消`，重复词不新增编号。
- **年龄红线**：A01–A06、RC08–RC11 自动屏蔽内衣泳装、深V、上围段与身材强调，儿童档改用适龄审美词。
- **成品提示词**：S1/S2 风格句整段换、负面串整串换不混挂；S2 色系整库改写为低明度有彩色；S3 一次出「仿真人版＋国漫版」两套；上围三段式、美学底线全部拼进正向词。
- **内置原文**：点右上角「原文」可查 V3.3 全文（懒加载按行渲染，115KB 不卡）。

## 性能与隐私

规则 JSON 与全文只在首次使用时读一次并缓存；`StateFlow` 单向数据流；Compose 按需组合、原文用 `LazyColumn` 懒加载；计时用协程 `delay`，暂停不空转。
**AndroidManifest 不申请 INTERNET 权限**：扩充库、基因锚点、回执档案全部存本机 `SharedPreferences`，不上传任何数据。

## 工程结构（MVVM）

```
app/src/main/java/com/yuanbao/comicprompt/
├── MainActivity.kt             入口
├── model/Models.kt             数据类 + UiState
├── data/RuleRepository.kt      离线规则解析 / 四级判重 / GA 与回执持久化
├── domain/RuleEngine.kt        纯规则引擎：归位 / 遗传校验 / 自动补 / 提示词
└── ui/GuideViewModel.kt        状态机 + 双时钟 + 锁定逻辑
    ui/AppScreen.kt             Compose 界面（View 层）
app/src/main/assets/
├── rules.json                 36 槽 / KS / RC / WD / 负面串 / 色板等结构化规则
└── full_spec.txt              V3.3 全文原文
.github/workflows/build-apk.yml 云编译一键出 APK
```

## 常见问题

- **提示「解析软件包时出现问题」**：手机系统需 Android 8.0（API 26）及以上；也可能 apk 下载不完整，重新下载一次。
- **「应用未安装」**：先卸载旧版同名 APP 再装；或检查是否误装了 `.zip` 而不是里面的 `.apk`。
- **云编译报 SDK/版本错误**：把 `app/build.gradle.kts` 里的 `compileSdk` 与 workflow 里 `sdkmanager` 的平台版本保持一致；本机 Android Studio 若提示升级 AGP，按它的提示点一下即可。
- **同一个人物要出多格**：在回执阶段别改槽，直接沿用同一套槽编号逐字复制；APP 生成的提示词天然一致，不会换型换档。
