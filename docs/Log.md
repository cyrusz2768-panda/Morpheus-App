# 开发日志

## 2026-12-10

- 基于 `e20af6c` 分块开发单日删除和隐私说明，保留现有主题。删除确认明确日期及范围；删除等候在途写入，失败保留记录，数据库成功后清理应用私有图片副本。隐私页说明系统备份、权限及分享边界，不更改系统备份设置。
- 新增删除与隐私相关回归用例，待 Flutter 环境运行；当前 Linux 环境无 Flutter / Dart，未执行资源生成、测试、分析、构建或人工验收。未发布。后续步骤见[开发计划](NEXT_DEVELOPMENT_PLAN.md)。

## 2026-11-14

- 图片导出与分享通过已授权连接器发布为[`0beb8db`](https://github.com/cyrusz2768-panda/Morpheus-App/commit/0beb8db4e2795356b0086eb90aa70dbaac430f0a)，父提交`a5a8010`。完整树`fb8c84ba549c34051da103c46da0ed912caab30a`与本地`f9a9075`一致，188文件逐项SHA/mode匹配；检查预期旧SHA后更新main，未强推/创建PR/命令行推送。[Actions 43565751418](https://github.com/cyrusz2768-panda/Morpheus-App/actions/runs/43565751418)全部通过。本地原历史保留在`codex/dream-image-export`，main已对齐远程准确对象。此后仅补发布记录，再核对最终远程树与CI；未重新构建或操作模拟器，沿用`4becaec`验收证据。

- 用户确认图片导出分享及右侧二维码布局“没问题，上传吧”，记录为`4becaec`的iOS模拟器用户验收通过并授权发布。沿用315项测试、格式、分析及双端调试构建，不扩大Android/真机验收；本轮只补交付文档与文案审校。195条资源无重复、语境齐全，分享23项已接线，仍仅中文。起始工作区干净，连接器确认远程main为`a5a8010`，无新增提交；本地整合main后通过连接器发布一致文件树，核验远程与CI，不使用命令行推送。

- 二维码调整最终检查通过：`flutter --no-version-check gen-l10n`、格式（98文件）、静态分析、完整315项测试（分享12项）及双端调试构建（Android17.9秒、iOS25.1秒）。实际命令同项目状态本轮验证记录。人工PNG的3码由macOS Vision独立成功解码，URL与中文/emoji摘要正确；图片仅在本机临时目录，不入库。没有依赖/schema变化，195条资源均有语境。Android人工验收、真机相机/第三方App仍未执行，不将独立解码或构建当作用户验收。
- iOS查询设备后保留沙盒升级启动，经历史打开原截图日期并进入完整记录分享，实际滚到底部确认链接二维码右置、底部品牌/提示两行与右侧小二维码。停在新版长图底部供用户验收，未改梦境或图片，未实际保存相册或对外发送，仍未整合main/上传/触发CI。

- 根据图片导出验收截图，在`9ffb8e0`上调整二维码：链接140px、底部160px，边长减半、面积为原四分之一，放在文字右侧；底部左侧两行品牌与明确指向右侧的扫码提示，移除原第三行。QR保留四模块白边、至少2px/module，摘要按真实密度缩短，过密URL完整保留并提示。同步资源，仍195条。新增实际PNG像素检查验证右栏位置/尺寸/连续行不重叠，并用人工内容准备独立扫码验证。远程main经连接器确认仍为`a5a8010`；本轮不上传，检查与iOS状态随后补记。

- 图片导出工作区最终资源生成、Drift生成、格式、静态分析与完整314项测试通过，含11项新增分享测试。Android ARM64/iOS模拟器调试构建通过，最终17.8秒/43.2秒（首次Android新依赖构建246.8秒）。实际命令与边界见[项目状态](PROJECT_STATUS.md)本轮验证记录。新增测试含保存竞态/失败保护、真实PNG/原比例图片、容量/缺图、相册权限结果、临时文件/系统取消、320宽和横屏三倍字号；修正解码前真实尺寸检查、离页取消/位图缓存回收、加载/说明区滚动和缓存清理不掩盖保存结果。195条资源语境齐全，最终文案审校待用户验收。
- iOS按实际查询设备保留沙盒升级安装并成功启动，看到新版记录操作入口；随后用户开始操作，最终实际页面为“分享预览”及保存相册/系统分享按钮，停止自动UI操作供用户继续验收。本轮未自动新增/修改/删除梦境与图片，未实际授权相册、保存照片或对外发送；Android仅构建，真机与第三方分享未验收。本地功能分支未整合main、未发布或触发CI，等待用户验收确认。

- 开始图片导出与分享：基于 `a5a8010`，本地分支 `codex/dream-image-export`，工作区干净；连接器确认远程 main 同基线。复用保存等待与导航锁，冻结预览快照；Canvas 完整排版日期/正文/原比例图片/网页音乐链接，限制900×16000像素，失败不静默遗漏内容。二维码是日期与文字摘要，不创建在线梦境页；链接另配二维码，超长URL保留原文。推荐内容未实现，本轮不显示夜行卡片空入口。
- 新增 `share_plus 13.3.1`、`qr 4.0.1`，既有依赖不升级、数据库仍v4。iOS使用Photos addOnly及用途说明，Android10+使用MediaStore，API24–28按需请求写权限；预览/系统分享不申请相册权限。PNG临时文件与数据库/私有原图分离，保存等待原生完成，取消系统分享不宣称成功。新增文案随功能接入ARB，验收后再完成最终审校。实际检查和模拟器状态在完成后补记，本轮未经用户验收不发布。

- 链接附件及正文网址识别通过已授权GitHub连接器发布为[`7640fb2`](https://github.com/cyrusz2768-panda/Morpheus-App/commit/7640fb2adbb1bfe45a33fad5849f28bd4caa5a50)，父提交`56c15e7`。52个变更文件分批构造Git树，全部完成后一次更新main；完整树`9dd0eb3613109932036ca78056a58cbef2e88857`与本地`f02240d`一致，远程递归树180文件，52项blob SHA及mode逐项核对通过。发布前再次检查旧主线SHA，未强推/创建PR，也未尝试命令行推送。
- [GitHub Actions 43552355340](https://github.com/cyrusz2768-panda/Morpheus-App/actions/runs/43552355340)依赖恢复、本地化/Drift生成、格式、分析和测试全部通过。此后只补发布结果与README验收状态，原功能/文档历史保留在`codex/dream-link-attachments`，本地主线以核对过SHA的远程Git提交对象对齐；最终文档补交仍核对远程文件树和CI。303项本机测试和双端构建是11-13验收基线记录，本轮不重复执行或扩大为Android/真机验收。

- 用户确认网页/音乐链接附件及正文网址识别“没有问题”，授权上传；验收基线`8d71ee9`，链接功能`9df7109`。沿用最终303项测试、格式、静态分析及双端调试构建结果，本轮只补验收/交付文档和规则，不重复构建或操作模拟器，不扩大Android/真机验收。复核172条中文资源及链接13项接线、2项修改，语境齐全、无重复，仅交付中文。
- 按用户新规则直接使用已授权GitHub连接器，不再尝试已知缺少HTTPS凭据的命令行推送；AGENTS、README、项目规则和规格书同步更新。起始工作区干净，连接器确认main仍为`56c15e7`，没有远程新增提交；本地整合main后，以远程基线为父提交发布同一文件树，保留原本地功能历史，不创建PR、不强推。实际文件树与CI核验结果另记。

## 2026-11-13

- 在本地链接提交`9df7109`追加正文网址识别，起始干净，继续原功能分支，验收前不合main/上传；fetch遇HTTP/2网络失败，授权连接器核对main仍为`56c15e7`。正文裸域名/完整HTTP(S)显示主题紫色，短按经原有保存保护和内部浏览器打开；无效格式静默，正文原样存储、不生成重复附件。加号表单支持省略协议与www，更新2项中文文案及语境，仍172条资源。无数据库/依赖变更。
- 识别采用本地格式校验，不联网探测网页；保留UTF-16偏移、中文标点、成对路径括号和输入法组合片段。首次可编辑Span手势方案在专项测试触发Flutter语义断言，改为无手势高亮Span + Listener取落点 + TextField自身点击回调/字形盒命中，保留长按/拖动。测试另发现连续点击后按住仍可能回调onTap，增加长按时限与位移排除。旧版显式HTTP链接解码保持兼容，避免新增严格规则破坏旧记录。复核另补Uri延迟解析超长数字端口的FormatException保护。

- 首次全量301项通过、2项测试配置/平台行为断言失败；改用TargetPlatformVariant隔离平台，并按iOS原生长按移动光标行为断言后，最终全量303项通过。2026-11-13最终工作区基于`9df7109`：`flutter --no-version-check gen-l10n`、`dart format --output=none --set-exit-if-changed lib test`、`flutter --no-version-check analyze --no-pub`、`flutter --no-version-check test --no-pub --reporter expanded`全部通过（303项）；172条中文资源无重复、语境齐全，Markdown本地链接及`git diff --check`通过。无依赖或数据库定义变更，未重复pub恢复或Drift生成。

- 最终Android ARM64调试构建`flutter --no-version-check build apk --debug --target-platform android-arm64 --no-pub`通过（17.5秒）；iOS模拟器构建`flutter --no-version-check build ios --simulator --debug --no-pub`通过（29.4秒）。用已查询设备执行`xcrun simctl install`保留沙盒升级，`xcrun simctl launch --terminate-running-process`成功启动并实际显示App首页。验收窗口随后由用户操作进入App内网页，停止自动UI操作以免干扰；本轮未自动新增/修改/删除记录，正文点击、无效格式、长按/拖动由widget测试覆盖，不将其写成人工逐项验收通过。Android仅构建、真机未验收；本轮仍未合main、上传或触发CI。

- 网页/音乐链接附件基于`56c15e7`，起始干净，fetch成功且远程main无更新；本地`codex/dream-link-attachments`开发，先验收不上传。新增类型/URL/可选标题及打开、修改、删除，三行加号菜单保持无框自然排版；仅链接也算记录，原正文搜索范围保持。
- v4追加links JSON，保留v1/v2/v3升级链、文字/图片/UTC时间/反馈；链接共用800ms完整快照及串行保存。表单捕获日期与加载版本，打开前flush并复查，坏JSON与读失败不写入。新增官方url_launcher及平台依赖，原锁定依赖不升级；172条中文资源均随功能维护。
- 系统App内浏览器承载网页，音乐HTTP(S)先尝试非浏览器App后回内部网页，直接商店网址外跳。Android7–10补原生非浏览器候选过滤；模式顺序测试不代表厂商音乐App已实测。无CustomTabs时WebView回退不拦截每次商店HTTP重定向，边界见链接说明。AppleMusic未来可接MusicKit App内播放，本轮不做播放器或音乐授权。
- 原有270项回归通过；新增22项专项首次21项通过、1项在测试结束仍有防抖计时器，已补保存等待后重跑完整检查。最终结果随后记录，不将首次专项失败记为通过。
- 链接本轮最终292项完整测试通过；`dart format --output=none --set-exit-if-changed lib test`、`flutter --no-version-check analyze --no-pub`、`git diff --check`通过。`flutter --no-version-check pub add url_launcher:^6.3.3`、`flutter --no-version-check gen-l10n`、`dart run build_runner build`完成，生成物不提交；172条ARB无重复键、语境齐全，新文档链接有效。
- `flutter --no-version-check build apk --debug --target-platform android-arm64 --no-pub`与`flutter --no-version-check build ios --simulator --debug --no-pub`通过（59.6秒/30.4秒）。iOS使用实际设备查询、`xcrun simctl install`保留沙盒升级、`xcrun simctl launch --terminate-running-process`启动，实际查看三行菜单和表单，并在此前空白的2026-10-01保存人工`Link test`/`https://www.example.com`，看到已保存，点击后在App内浏览器显示网页。模拟器键盘捕获/输入法使自动输入反复纠正，未记录为功能故障；最后关闭键盘捕获，窗口留在内嵌网页供继续验收。
- 本轮人工链接保留，未动既有文字/图片；未在模拟器手工删除或逐项重开持久化，未做音乐软件实际唤起、商店重定向、旧Android及真机测试。相关存储和模式顺序由自动测试覆盖，不扩大为实际平台验收。未收到最终用户验收确认，不合main、不上传GitHub或触发CI。

- 图片附件已通过已授权GitHub连接器发布为 [`821d8d3`](https://github.com/cyrusz2768-panda/Morpheus-App/commit/821d8d33e7038dfe2c39eed3238b8722a48f5b31)，父提交`2a69db0`；完整文件树`8a3c225a974d81202b14b847ee525810b07323d4`与本地`e4484bc`一致，43个文件逐项blob SHA核对通过。首次整树请求被GitHub以处理超时拒绝，改为逐文件对象上传；连接/审批超时的文件逐项重试成功后统一更新main，未上传图片/数据库/构建产物，未强推或创建PR。
- [GitHub Actions 43377967034](https://github.com/cyrusz2768-panda/Morpheus-App/actions/runs/43377967034)依赖恢复、本地化/Drift生成、格式、静态分析及测试全部通过。本地main已校验准确Git提交对象后对齐远程，原本地历史保留于`codex/dream-image-attachments`。本轮此后仅补交付记录，沿用验收基线`53d0236`的270项测试与双端构建，不扩大Android/真机验收。

- 用户确认图片附件和布局“验收通过，没有问题”，授权上传 GitHub；iOS模拟器用户验收基线 `53d0236`。最终270项测试、格式、分析及双端构建已通过，本次源码不变，不重复构建或操作模拟器，不扩大为Android人工验收或真机验证。
- 验收后审校中文文字库159条，JSON无重复键、每条语境齐全，图片相关8项资源在页面/Controller接线完整；iOS系统相册用途说明独立维护，仅交付中文。上传前fetch低速超时，已授权连接器确认远程main仍为`2a69db0`，没有新增提交。按现行约定本地整合main并发布，实际结果随后核验。
- 已快进整合到本地main。实际命令行push因缺少GitHub HTTPS登录凭据失败（禁用终端交互），未上传成功；按仓库已有授权改用GitHub连接器发布同一文件树，保留原本地分支，不创建PR或强推。后续核对远程父提交、完整文件树与CI结果。

- 图片验收反馈继续基于 `3c02ac4` 调整：去除用户截图中的输入区外框；图片按比例自然展开，加号、继续、跳过、梦境状态和保存提示随图片高度往下排版。只保留正文整页滚动，移除图片固定高度及输入区内滚动；无数据库、依赖或用户文案变化。新增横/竖图几何回归，检查所有后续控件下移量与图片高度一致。起始工作区干净，fetch成功且远程main无新增提交，仍不合并或上传。
- 本次针对性18项检查和静态分析通过。首次全量265项通过、5项失败，均为旧测试直接点击已随页面下移的“重试”导致未命中；补齐滚动到可见入口后点击，保留原草稿保护和重试断言，重新执行完整检查，不将首次失败记成通过。
- 本次最终 `flutter --no-version-check test --no-pub --reporter expanded` 全270项通过；保存失败后的草稿、重试、导航保护继续验证。无新增或修改用户可见文案，本次不改ARB或生成本地化。
- `dart format --output=none --set-exit-if-changed lib test`、`flutter --no-version-check analyze --no-pub`、`git diff --check`通过；Android `flutter --no-version-check build apk --debug --target-platform android-arm64 --no-pub`通过（56.3秒），未启动Android或进行人工验收。
- iOS `flutter --no-version-check build ios --simulator --debug --no-pub`通过（45.1秒）；本轮无依赖或数据库变更，未重复pub恢复或Drift生成。升级安装保留原模拟器沙盒，人工查看与用户验收另记。
- 最终 iOS 通过 `xcrun simctl install`、`xcrun simctl launch --terminate-running-process` 保留数据升级运行；窗口实际查看正文外框已消失、既有横图完整呈现，加号与继续按钮移到图片下方。未新增/删除图片，未标记用户验收通过，留在正文图片页供继续验收。仍仅本地功能分支交付，不合main、不上传GitHub。

- 本轮图片附件基于 `2a69db0`，起始干净，使用本地 `codex/dream-image-attachments`；用户要求先测试并打开 iOS 验收，验收前不合 main、不上传 GitHub。fetch 低速超时后由授权连接器核对远程 main 根目录各 SHA 与本地主线一致。
- 相册图片先落私有文件再写 v3 元数据；v1/v2 无损升级。正文框左下加号上方弹单项菜单、等宽原比例缩略图、黑底大图右下垃圾桶、长按移除；共用串行保存与失败草稿保护。按用户补充，仅图片算记录，历史/月历/统计活动按日期去重，清空文字保留图、反馈和完成标记。
- 新增官方 `image_picker` 及平台依赖，原锁定依赖不升级；中文资源同步159条，iOS系统相册用途说明独立配置，无 App 自制相册权限提示。Android Activity 回收按原日期恢复，日志确认匹配已提交图片，确认失败禁止移除；启动恢复加锁，通知切日等候恢复完成。
- 第一轮267项完整测试、格式、分析和双端构建通过；最终补充启动恢复/通知竞态用例后重新验证，结果另记。iOS保留数据升级启动，实际进入正文并查看加号上方菜单；未手工选图/删图，不标记用户验收通过。模拟器显示连接卡住后重启恢复，未删库或重置数据。
- 最终 `dart format --output=none --set-exit-if-changed lib test`、`flutter --no-version-check analyze --no-pub`、`flutter --no-version-check test --no-pub --reporter expanded` 全通过，268项；159条资源无重复键、语境完整，新说明链接有效。Android 最终调试构建通过（31.0秒），未启动 Android 或做真机验收。iOS最终构建和重装结果随后记录。
- 最终 iOS 模拟器调试构建通过（36.0秒）。本轮未上传，GitHub Actions 未触发；验收通过后才整合 main、文案整体收尾和发布。
- 功能保存为本地 `1bf5e66`；最终 iOS 通过 `xcrun simctl install` 保留沙盒安装、`xcrun simctl launch --terminate-running-process` 重新打开并返回进程。窗口交给用户验收，未在模拟器选图或写入测试图片；完整持久化人工验收待用户操作。没有合并 main 或上传 GitHub。

- 统计及图表已通过 GitHub 连接器发布为 [`bca6713`](https://github.com/cyrusz2768-panda/Morpheus-App/commit/bca6713e3988a997849d8e01e5ee7587c939e31c)，父提交 `871725d`，完整文件树 `d14c8ca542f5716075794b8f869c56eff886d06a` 与本地 `d989c14` 完全一致。本地原统计、图表及交付文档提交保留在 `codex/local-sleep-feedback-statistics-20261113`，重建 Git 对象并校验准确 SHA 后将本地主线对齐远程，无内容变更或强推。GitHub Actions [43345986001](https://github.com/cyrusz2768-panda/Morpheus-App/actions/runs/43345986001) 已全部通过，包含依赖恢复、文案／Drift 生成、格式、分析和测试；不替代本机双端构建或人工验收。此后仅补记交付结果，未再改功能或重复构建。
- 本地图表提交为 `ccba4f6`，前一统计提交为 `d436207`。实际 `GIT_TERMINAL_PROMPT=0 git -c http.version=HTTP/1.1 -c http.lowSpeedLimit=1024 -c http.lowSpeedTime=15 push origin main` 遇到 GitHub 443 连接超时，未推送成功；按已有授权改用 GitHub 连接器直接发布同一文件树，保留本地原提交，不强推、不创建 PR。发布前再次核对远程基线，发布后核对完整文件树与 CI。
- 用户确认当前结果并授权上传统计升级及图表调整。核对断连后工作区，12个预期文件完整保留，最终250项测试、静态分析、格式、双端构建与 iOS 图表窗口操作证据齐全；没有新增代码改动，沿用2026-11-12同一代码版本的验证，不重复构建或将断连当作测试失败。
- 发布前命令行 `git -c http.version=HTTP/1.1 -c http.lowSpeedLimit=1024 -c http.lowSpeedTime=15 fetch origin` 成功；连接器及本地远程引用均确认 main 仍为 `871725d`，无远程新增提交。按授权整合本地统计功能提交 `d436207` 与本次图表调整，直接交付 main，不创建 PR；实际远程发布和 CI 在交付时核验。

## 2026-11-12

- 根据本轮统计验收反馈，在本地 `d436207` 上继续调整图表；开始时工作区干净。命令行 fetch 低速超时后，通过授权连接器确认远程 main 仍为 `871725d`。本轮仍先本地完成与 iOS 验收，不上传 GitHub。
- 参考用户提供的图表，将评分月分组改为从1日起固定1–7、8–14、15–21、22–28、29–月底，月尾按28／29／30／31日收尾。周／月／年评分图移除横向滚动和逐列数值堆叠，完整使用卡片宽度，新增1–5纵轴与紧凑日期刻度；完整区间与精确评分保留长按提示及读屏。
- 周状态改为星期一至日的七列、四种状态的四行网格，每天只在对应状态格着色，缺行／跳过状态／旧正文／未来日期均留空；月年环图保持原样，比例和定性分析仍复用原聚合。周回顾入口自动复用周网格。新增逐日状态投影，不改数据库或依赖，不改用户记录。
- 同步中文说明及语境，资源总数为151条；新增固定月分组边界、逐日着色位置、未来排除和320宽普通／两倍／三倍字号无横向滚动检查。超大辅助字号允许状态行高继续增长，避免行标签裁切；页面仍可纵向查看各卡片。
- 实际执行 `flutter --no-version-check gen-l10n`、`dart format --output=none --set-exit-if-changed lib test`、`flutter --no-version-check analyze --no-pub`、`flutter --no-version-check test --no-pub --reporter expanded`，最终全部通过，250项；本地 Markdown 链接及差异检查通过。测试数据均为人工临时数据，不修改模拟器记录。
- 最终双端调试构建通过：`flutter --no-version-check build apk --debug --target-platform android-arm64 --no-pub`（Gradle 25.7秒）、`flutter --no-version-check build ios --simulator --debug --no-pub`（Xcode 38.9秒）。Android 不启动或人工验收；iOS 实际安装与窗口检查另记，不把构建视为用户验收。
- 实际执行 `flutter --no-version-check devices` 和 `flutter --no-version-check run --no-pub --use-application-binary=build/ios/iphonesimulator/Runner.app`（指定当次设备），原 iPhone 18 Pro／iOS 27.2 保留数据升级，Dart VM 连接成功。窗口读取偶发超时，重新连接后恢复；实际查看周着色网格与周评分图、切换月及年并纵向查看评分卡片，确认固定月刻度及全年1–12月完整可见、月年保留环图，无需横向滑动。页面停在全年评分图供用户验收；未修改模拟器记录、未测试真实通知送达或真机，三倍字号为自动测试覆盖，不标为模拟器手工验收。

- 本轮统计升级基于 `871725d`，起始工作区干净，fetch 确认与远程一致。用户要求开发、测试后打开 iOS 模拟器供验收，暂不上传；用户另确认“没做梦”蓝灰色单列，“未填写状态”保留灰色，并追加不展示记录天数、好梦／噩梦次数或做梦次数。
- 新增周／月／年五类状态环图、好梦／噩梦比例与定性总结、睡眠自评平均分及趋势、前三因素摘要；移除旧天数／覆盖率／记录趋势／周末指标界面。反馈与正文独立，不从正文推断状态，不把缺失评分补 0；未来桶标记尚未开始，空评分桶中断折线，“不确定”因素使用专门句式。
- 现有每周回顾继续打开同一统计页，复用新内容，保持草稿保存、冷启动、最新自然周及重复点击保护。使用单一数据库投影，反馈修改与删除实时更新，不新增依赖、表或 schema 迁移。因素频次只用于最多三项的文字摘要，第三位并列按选项顺序稳定取舍。
- 中文资源随功能同步：新增 22 条、移除 17 条旧指标资源，当前 148 条均有语境说明；新增代码保留中文职责和数据流注释。更新统计、每周回顾、每日记录、文案、README 与交接说明。
- 本轮实际执行 `flutter --no-version-check gen-l10n`、`dart format --output=none --set-exit-if-changed lib test`、`flutter --no-version-check analyze --no-pub`、`flutter --no-version-check test --no-pub --reporter expanded`，最终全部通过，235 项。覆盖状态／未填区分、日期截止与跨年闰日、评分加权均值和缺口、因素前三与不确定、真实 SQLite 更新／重开／损坏错误、资源注入、窄屏大字号及回顾通知复用；没有操作真实数据库或模拟器反馈。
- 双端调试构建通过：`flutter --no-version-check build apk --debug --target-platform android-arm64 --no-pub`（Gradle 39.7 秒）、`flutter --no-version-check build ios --simulator --debug --no-pub`（Xcode 98.7 秒）。Android 本轮不启动模拟器或人工验收；iOS 安装启动及用户验收另记，不把构建视为人工验收。
- 使用 `flutter --no-version-check devices` 查询当前设备，并以 `flutter --no-version-check run --no-pub --use-application-binary=build/ios/iphonesimulator/Runner.app`（指定实际设备）在原 iPhone 18 Pro／iOS 27.2 保留数据升级运行。窗口读取一度超时，重新连接窗口后恢复；实际点击底栏统计，确认新版状态总结与五类图例、评分均值／趋势、因素摘要已显示，未直接列记录天数或梦境次数。未修改模拟器记录或反馈，未手工逐项测试月／年、真实通知送达或点击，窗口留给用户验收；本轮未上传 GitHub。

- CI 版本固定修复已发布为 `32304e3`，[GitHub Actions 43187115680](https://github.com/cyrusz2768-panda/Morpheus-App/actions/runs/43187115680) 实际使用 Flutter 3.47.7，依赖恢复、文案／Drift 生成、格式、静态分析和 214 项测试全部通过。此后仅补记交付证据；CI 不包含双端原生构建或人工验收。本地原 CI 修复提交保留在 `codex/local-daily-record-ci`；网络不稳定时通过连接器读取元数据、校验完全相同的 Git 对象 SHA 后对齐本地主线，不强推或改写远程历史。

- 每日记录与验收后文字库经 GitHub 连接器直接发布为 `ab8bbec`，核验父提交 `0c3a00a` 与文件树完全一致；原本地提交 `a5c037c`／`8c87b22` 保留在 `codex/local-daily-record-upgrade`。发布后命令行 fetch 成功，本地主线已对齐远程。
- [GitHub Actions 43186106432](https://github.com/cyrusz2768-panda/Morpheus-App/actions/runs/43186106432) 首次运行失败，实际使用自动更新的 Flutter 3.50.0，分析报 29 条旧 Material 导入及生成本地化类弃用信息，测试被跳过；不是本机 214 项测试失败。固定 CI 为本机已验收 Flutter 3.47.7，不改 App 依赖、界面或降低检查规则；后续运行单独核验，不把首次失败写为通过。

- 用户在 `a5c037c` 的每日记录功能交付后明确确认“ok，没问题”，授权上传 GitHub 并完成新增文字库收尾；记录为本轮 iOS 模拟器用户验收通过，不扩展为 Android／真机验收。以下本日“先不上传”记录是验收前阶段，已被本次授权覆盖。
- 验收后复核新增文案：全部用户可见标题、选项、按钮、动态评分、未填写与历史整句摘要均走 ARB，补齐多项因素分隔符并移除未使用摘要资源；当前 143 条，无重复键且语境说明齐全，中文显示保持不变。新增资源注入回归，验证名称、标点、动态分数及摘要可由资源提供。
- 2026-11-12 在 `a5c037c` 上实际执行 `flutter --no-version-check gen-l10n`、`dart format --output=none --set-exit-if-changed lib test`、`flutter --no-version-check analyze --no-pub`、`flutter --no-version-check test --no-pub --reporter expanded`，全部通过，214 项。仅文案接线和文档收尾，未重复双端构建、未重新操作模拟器，沿用本日下列功能构建与用户验收证据。
- 发布前 `git fetch origin` 遇到 HTTP/2 错误，`git -c http.version=HTTP/1.1 fetch origin` 连接超时；授权 GitHub 连接器确认远程 main 仍为 `0c3a00a`。本次沿用连接器直接同步同一已验证文件树到主线，不创建 PR，不索要凭据；本地原提交保留在备份分支，远程父提交、文件树及 CI 在交付时核验，不将连接器发布说成命令行 push 成功。

- 基于 `0c3a00a` 开发每日记录升级，起始工作区干净，fetch 确认与 `origin/main` 一致。用户明确要求本轮不上传 GitHub，双端测试后只打开 iOS 模拟器供验收；统计升级留后续。
- Android／iOS 共用分类 → 正文 → 1–5 分主观评分 → 因素多选 → 结束回顾流程，支持各步跳过及返回修改。旧正文切换状态前保存并仅收起，睡眠评分未填保持 null，与好梦／噩梦独立。
- 数据库升至 v2，追加可空反馈及完成标记，保留 v1 原文、日期、UTC 时间。无正文但有状态／评分／因素的日期可从历史和日历找回；全跳过只保存完成标记，不进入历史圆点。统计仍只按非空正文计天。
- 新增中文教学注释、同步 ARB 与每日记录指南；修正当前状态、历史/月历/统计及 M1 指南中的过时存储说明。正文与反馈共用串行写入、800ms 防抖、导航等待与失败重试；增加步骤保存与通知切日隔离。
- 2026-11-12 实际执行 `flutter --no-version-check pub get`、`flutter --no-version-check gen-l10n`、`dart run build_runner build`、`dart format --output=none --set-exit-if-changed lib test`、`flutter --no-version-check analyze --no-pub`、`flutter --no-version-check test --no-pub --reporter expanded`，全部通过，213 项。新增真实 v1 临时文件迁移、反馈重开与查询、完成恢复、评分约束、串行/并发保存、状态切换、跳过路径、历史回访、切日竞态与窄屏大字号回归。
- 双端调试构建通过：`flutter --no-version-check build apk --debug --target-platform android-arm64 --no-pub`（Gradle 34.0 秒）、`flutter --no-version-check build ios --simulator --debug --no-pub`（Xcode 24.3 秒）。Android 本轮未启动模拟器或人工验收；iOS 安装启动与用户验收分别记录，不把构建或自动测试视作人工验收。
- 原 iPhone 18 Pro／iOS 27.2 已保留数据升级安装，实际运行 `flutter --no-version-check run --no-pub --use-application-binary=build/ios/iphonesimulator/Runner.app`（指定当前设备），Dart VM 连接成功。Device Hub 实际显示当天“你昨晚做了什么梦？”、四分类及底部跳过，窗口留给用户验收；未填写模拟器反馈或手工完成其余步骤，也未测试实际通知送达／点击。未上传 GitHub。


## 2026-11-11

- 本地功能提交 `88ac881`。推送前 fetch 与连接器均确认远程 main 为 `12703ac`，没有远程新增提交；实际命令 `GIT_TERMINAL_PROMPT=0 git -c http.version=HTTP/1.1 push origin main` 因缺少 GitHub HTTPS 登录失败。按本会话与仓库已有授权，改用 GitHub 连接器提交同一文件树；不索取凭据，不创建 PR，不将命令行 push 记录为成功。远程父提交、内容与 CI 在交付时核验。

- 用户最终明确确认“好的，验收通过”，授权将 Android／iOS 功能与文字库同步 GitHub；记录为统计回顾通知与设置卡片的 iOS 模拟器验收通过，无额外逐项清单，不扩大为 Android／真机验收。开发与验收基线为 `12703ac` 上的同一工作区，原 196 项测试和双端构建证据沿用本日下列实际记录，不因文档收尾重复构建。
- 验收后复核全部 112 条中文 ARB，确认无重复键、语境说明齐全；将消息通知／每周设置、通用通知及导航错误资源归入对应语境，稳定键和已验收文字不变。重新生成本地化资源并检查差异、文档链接及隐私排除，生成目录和构建产物不提交。按授权直接同步主线，实际远程结果在交付时核验。

- 根据用户验收反馈，在 `12703ac` 上的未提交统计回顾工作区继续调整通知设置；保留前轮源码、配置兼容及通知导航。每日提醒／每周回顾标题位于各自白色圆角卡片外，首行统一“消息通知”开关，关闭折叠时间／星期，重新开启恢复选择。关闭保存失败时保持已保存的开关和展开状态，不提前确认。
- 移除首尾说明、开关状态小字、系统通知栏和两个测试按钮；用户尝试开启时仍查询／申请系统权限，被拒绝时只在错误提示旁提供系统设置入口。页面保持原紫色主题，未改数据库、依赖或原生工程。删除 14 条不用的界面资源，新增消息通知标签并更新每周回顾标题及语境，当前 112 条中文 ARB。
- 更新页面交互测试及提醒／回顾／文案说明，最终验证和 iOS 模拟器展示结果待本轮收尾补充；按原约定继续等待用户最终验收后再提交推送。
- `flutter --no-version-check gen-l10n`、`dart format --output=none --set-exit-if-changed lib test`、`flutter --no-version-check analyze --no-pub`、`flutter --no-version-check test --no-pub --reporter expanded` 最终通过，完整 196 项；覆盖折叠后菜单导航、独立开关、时间恢复、关闭写入失败保持原状态、权限拒绝与窄屏大字号。格式、中文资源数量和本地 Markdown 链接已核对。首次 fetch 遇到 HTTP/2 网络错误，HTTP/1.1 重试成功，本地与远程主线无差异；本轮仍不提前推送。
- `flutter --no-version-check build apk --debug --target-platform android-arm64 --no-pub` 与 `flutter --no-version-check build ios --simulator --debug --no-pub` 均通过（47.3 秒、41.2 秒）。使用 `flutter --no-version-check devices` 查询实际设备，并通过已构建 Runner.app 在原 iPhone 18 Pro / iOS 27.2 保留数据升级运行，Dart VM 已连接。实际点击三条杠菜单和通知设置，新卡片、外部标题、开关与原 08:00／周日 21:00 已显示，旧说明、系统栏及测试按钮消失；未改动真实开关/时间，也未人工验收通知送达，页面留给用户继续确认，尚未提交或推送。

## 2026-11-10

- 本轮基于干净主线 `12703ac` 开发 Android / iOS 统计回顾通知，fetch 确认本地与远程一致。用户明确要求 iOS 模拟器验收通过后再提交推送，本轮不提前上传。
- 在同一“通知设置”中新增独立回顾开关、星期与时间，默认关闭、周日 21:00；同一私有 JSON 原子保存，旧配置缺失字段只在内存补默认值，不改数据库、依赖或原生权限。共享系统权限，独立通知 ID/payload，支持关闭取消和失败补偿。新增中文教学注释及 9 条中文 ARB（合计 125 条），同步通用权限说明。
- 用户选择“周日就回顾当周，包含截至点击时的记录”。因此回顾通知打开点击时所在自然周（周一至周日），跨周点击打开最新周；明确起止日期，沿用当前周截至今天的统计分母。点击先 unfocus 并循环保存最新草稿，失败保留输入；冷启动、连续不同目标点击与统计页月／年切回周均走同一导航保护。
- 提供“发送回顾测试通知”，不改变任何开关；无需等待周日即可验证系统通知点击链路。自动测试 194 项已通过，平台构建及 iOS 启动结果继续补充，尚未标记人工验收通过。
- 本轮执行 `flutter --no-version-check gen-l10n`、`dart format --output=none --set-exit-if-changed lib test`、`flutter --no-version-check analyze --no-pub`、`flutter --no-version-check test --no-pub --reporter expanded`，最终全部通过（194 项）。新增用例覆盖真实配置重开、旧字段兼容、独立调度、失败补偿、跨年/DST、Android/iOS 方法通道、冷启动、统计月／年重置及最新通知优先。测试使用人工内容和独立数据。
- `flutter --no-version-check build apk --debug --target-platform android-arm64 --no-pub` 与 `flutter --no-version-check build ios --simulator --debug --no-pub` 通过，分别 32.3 秒和 30.4 秒。Android 未启动或人工验收，iOS 安装启动单独记录。同步提醒／统计／文案说明及新回顾指南，本地 Markdown 链接与 `git diff --check` 通过。
- 使用已构建 Runner.app 执行 `flutter --no-version-check run --no-pub --use-application-binary=build/ios/iphonesimulator/Runner.app`（指定当次实际设备），在原 iPhone 18 Pro / iOS 27.2 保留数据升级启动。Dart VM 连接成功，Device Hub 中实际首页、日期与底栏已显示，窗口留给用户验收；本轮未操作通知设置、系统通知点击或等待实际定时送达，不记录为功能人工验收通过。代码、文案资源与文档保留在本地工作区，待用户确认后提交推送。
- 用户在本对话明确确认“验收成功，没有问题”，记录为周／月／年统计与底栏的 iPhone 18 Pro 模拟器验收通过，基线 `a058b54`。不扩展为 Android 或真机验收，也不补造逐项操作清单。
- 验收后在干净主线 `a058b54` 上完成文字库收尾，fetch 确认无远程新增提交。新增 31 条带语境和占位符说明的 ARB（总计 116 条），统计／底栏统一使用 `context.l10n`；动态日期、数量整句、周期选择、未来分桶及读屏标签由资源生成，复用原月份／星期／重试文案，保留已验收的中文显示与统计行为。
- `flutter --no-version-check gen-l10n`、`dart format --output=none --set-exit-if-changed lib test`、`flutter --no-version-check analyze --no-pub`、`flutter --no-version-check test --no-pub --reporter expanded` 全部通过，完整 173 项。新增资源注入用例覆盖底栏标签、统计动态句式及趋势读屏接线；生成目录不提交。无原生配置或依赖变化，本次未重复双端构建或操作模拟器，沿用下列功能基线的原生构建证据。
- 统计功能远程交付为 `a058b54`，已核验父提交和文件树，GitHub Actions [运行 42656692297](https://github.com/cyrusz2768-panda/Morpheus-App/actions/runs/42656692297) 成功。验收后收尾沿用本会话已确认的 GitHub 连接器主线交付方式；命令行 HTTPS 登录仍未配置，不声称再次执行成功的 push。

- 基于主线 `a234951` 开发周／月／年统计与底部导航，起始工作区干净；已执行 `git fetch origin` 并确认本地主线无落后提交。
- 新增 `IStatisticsRepository`、Drift 有效日期实时投影及独立聚合层。周一开周、自然月／年，统计记录天数、截至今天的覆盖率、双休日／平日占比、趋势及上期天数差；按 dreamDate 归属，补记落入旧周期、同日修改不重复计数、清空删除实时减少。趋势按日／本月裁切周／月分组，未来分组区别显示，空数据与读失败分别处理。无新依赖、数据库迁移或统计缓存。
- 新增实色圆角底栏「记录、统计、日历」，沿用既有紫色主题；顶级日历选日回编辑器，旧快捷选日保留为全屏选择器。顶栏／底栏／选日共用导航令牌，切换前循环 flush 最新草稿，失败留在原页；提醒通知撤销旧意图并持有导航锁，避免异步保存完成后跳回旧目标。
- 用户明确要求新增文字在验收成功后再同步资源，因此本轮新增统计／底栏文字暂不改 ARB，既有资源继续使用。好梦／噩梦记录尚未开发，首版省略该比例。此例外不改变后续默认文案规则。
- `dart format --output=none --set-exit-if-changed lib test`、`flutter --no-version-check analyze --no-pub`、`flutter --no-version-check test --no-pub --reporter expanded` 全部通过，完整 172 项，新增 22 项涵盖跨年周、闰月、当前短月末同期比较、真实 SQLite 补记／修改／删除及重开、页面重试／实时变更／大字号、实际底栏导航及通知竞态。测试均使用人工内容和独立测试数据。
- `flutter --no-version-check build apk --debug --target-platform android-arm64 --no-pub` 通过（Gradle 20.5 秒）；按用户要求，本轮 Android 不启动模拟器人工验收。
- `flutter --no-version-check build ios --simulator --debug --no-pub` 通过（Xcode 55.5 秒）；在原 iPhone 18 Pro 上保留数据升级安装，不卸载或清库。
- 新增 `docs/STATISTICS_GUIDE.md`，同步 README、PROJECT_STATUS 与 CHANGELOG；iOS 安装启动与主线交付结果继续记录如下，不把构建或自动测试标成人工验收完成。
- 使用已构建 Runner.app 在当前 iPhone 18 Pro / iOS 27.2 上保留数据升级启动。安装／启动服务等待后，实际窗口已显示周统计和「记录、统计、日历」底栏，留给用户验收；没有写入人工记录到用户沙盒，也未标记完整人工验收或真机验证完成。
- 本地功能提交 `5583ef1`。推送前再次 fetch 并核对远程 main，命令行 `git push origin main` 因无法读取 GitHub HTTPS 用户名失败；按已有授权改用 GitHub 连接器直接同步同一文件树到主线，不创建 PR。远程父提交、文件树与 CI 在交付时核验；不将本地 push 记为成功。

## 2026-11-09

- 基于最新主线 `66b6b0d` 开始集中管理当前版本文案，含当天新增的正文搜索。工作区起始干净；Git fetch 网络等待后终止，通过已授权 GitHub 连接器确认远程 main 与本地相同。
- 新增 `lib/l10n/app_zh.arb`（85 条带语境说明的中文资源）、`l10n.yaml` 与资源访问辅助代码，接入 Flutter gen-l10n。页面、日期/星期、读屏提示、菜单图标完整句子、Controller 错误与通知渠道/正文统一读取资源。当前保持中文，不宣称完整英文支持或语言选择完成；梦境正文、数据库版本、提醒 JSON、通知 ID/payload 和草稿保护流程不变。
- `intl` 由既有间接依赖改为直接依赖，锁定版本仍为 0.20.3，无依赖升级。生成目录不提交，本机和 CI 显式生成；新增 `docs/LOCALIZATION_GUIDE.md`，将“每次功能同步维护 ARB、每个功能检查遗漏、完整翻译按版本审校”写入 AGENTS.md。
- 本轮 `flutter pub get`、`flutter gen-l10n`、`dart run build_runner build`、`dart format --output=none --set-exit-if-changed lib test`、`flutter analyze --no-pub`、`flutter test --no-pub --reporter expanded` 通过，完整 150 项。Flutter SDK 查新等待超时后实际使用全局 `--no-version-check`。新增 3 项验证英文系统下中文接线、Controller 资源注入、Android 通知/渠道从资源生成；所有数据库测试继续使用独立测试数据。

- 文案集中管理双端调试构建通过：`flutter --no-version-check build apk --debug --target-platform android-arm64 --no-pub`（Gradle 18.6 秒）、`flutter --no-version-check build ios --simulator --debug --no-pub`（Xcode 30.2 秒）。本轮未安装启动或人工验收，不操作现有模拟器数据。

- 本轮命令行 `git push origin main` 因 GitHub HTTPS 低速网络超时失败，改用已授权 GitHub 连接器同步同一文件树到主线，不创建 PR；交付前后核验远程父提交与文件树，本地原提交保留在 `codex/local-l10n` 供追溯。实际远程提交及 CI 结果以 GitHub 核验为准。

- 在主线 `fa51ad5` 上新增双端共用的梦境正文搜索：首页 🔍 打开独立搜索页，自动聚焦并请求键盘，300ms 防抖，中文组词等待确认；结果按日期倒序，预览命中附近文字，点击后复用原编辑器。
- 独立只读搜索接口通过 Drift 查询既有表；绑定参数并转义通配符，不新增依赖、不改 schemaVersion 1、不保存搜索历史或上传正文。保持导航前最新草稿保存、保存失败保留输入、空白删除、通知返回当天及旧异步结果隔离。
- `dart format --output=none --set-exit-if-changed lib test`、`flutter analyze --no-pub`、`flutter test --reporter expanded` 通过；完整 147 项，新增 13 项搜索测试。数据库测试使用独立临时文件/内存，不操作用户数据。
- 新增 `docs/SEARCH_GUIDE.md`，同步项目状态、README 与 CHANGELOG；下列记录区分原生构建、启动画面与待用户验收，不把自动测试视为人工验收。
- 双端调试构建通过：`flutter build apk --debug --target-platform android-arm64 --no-pub`（27.5 秒）、`flutter build ios --simulator --debug --no-pub`（Xcode 99.5 秒）。Android 未启动或人工验收；iOS 的实际安装启动见下条，未卸载或清除原设备数据。
- 原 iPhone 17 的系统桌面/安装服务等待，保留数据重启未立即恢复，改用 iPhone 18 Pro / iOS 27.2。等待备用设备首次初始化与系统索引完成后，安装启动成功；通过 `flutter run --no-pub --use-application-binary=build/ios/iphonesimulator/Runner.app`（指定实际设备）连接 Dart VM，实际首页与 🔍 已显示。窗口留给用户；搜索结果和系统键盘人工验收待确认，原设备数据未改动。
- 命令行 `git push origin main` 仍因缺少 HTTPS 登录失败；使用已授权 GitHub 连接器将相同文件树直接提交到 `main`，功能提交 `a2bb0c1`，未创建 PR。核验远程文件树与本地逐字节一致、fetch 后本地主线对齐；原未发布的本地提交保存在 `codex/local-dream-search`。GitHub Actions [运行 42565723874](https://github.com/cyrusz2768-panda/Morpheus-App/actions/runs/42565723874) 成功。

## 2026-11-08

- 复核本项目 48 轮历史对话、原始 M1 计划、代码及 GitHub 状态；区分 M1 基础本地记录、M2 历史/月历、M3 本地提醒与整个 Version 0.1。M1 核心开发和双平台模拟器基础验收已完成，独立的干净克隆双端完整手工复现记录待补。
- 新增根目录 `AGENTS.md` 与 `docs/PROJECT_STATUS.md`，固化中文教学、双端同步、单 checkout 单写入对话、验证证据、待办与新对话接手提示；现有专案已指向正式仓库，无需重建工程或复制聊天全文入库。
- 用户变更后续交付规则为验证后直接推送 `main`，不再默认创建 PR 或等待 partner；同步修正 README、规格协作说明、工具规则与功能指南。下面的 PR 流程记录保留为当天较早的历史决定。
- 本次仅整理文档与交付主线，不改运行代码；文档差异、链接、隐私排除与线上提交核验作为本轮检查，134 项测试及双端构建结果沿用最近功能验证记录，不声称重新执行。
- 本机命令行 `git push origin main` 因缺少 HTTPS 登录失败；主线同步改用用户已授权的 GitHub 连接器，发布内容仍为已验证功能与交接文档，不新建 PR，实际结果以远程核验为准。
- 补充 Android ARM64 调试 APK 构建检查，通过（98.2 秒）；本轮按用户要求不打开安卓模拟器进行人工验收。
- 用户授权将月历与菜单更新一并提交 GitHub PR。交付包含 134 项测试、格式检查和静态分析通过，以及 iOS 模拟器构建、保留数据升级安装和首次引导画面检查通过。
- 使用 `feature/calendar-markers` 提出改动，交给 partner 审查并手动合并；不直接更新 `main`，不上传设备数据、原生库缓存或构建产物。

## 2026-11-07

- 按验收反馈移除月历非空月份底部的重复说明；新增左上角菜单及占屏幕 82% 宽度的侧边抽屉，通知设置迁入带铃铛图标的菜单项。
- 新增带菜单图标的首次入口引导，独立保存 `menuHintSeen`；兼容旧提醒配置，不改写原来的提醒时间、开关和授权说明状态。格式检查、静态分析及 134 项测试通过，iOS 模拟器调试构建通过，等待人工验收。
- 确认 PR #4 已合并，从最新 `main` 创建本地 `feature/calendar-markers` 分支。
- 新增梦境月历记录圆点、月份切换、回到今天及快速选日，保持原页面风格和编辑器。
- 按月监听既有 SQLite 表，保存/删除后日期投影更新；进入月历前先保存最新草稿，失败时保留输入。无新依赖、无表结构或数据库版本变化。
- 补充中文教学注释、月历说明和数据/页面/导航测试；最终格式检查、静态分析与 117 项自动测试全部通过，覆盖月份边界、实时标记、错误重试、草稿保护及提醒返回当天。
- iPhone 17 模拟器调试构建通过（19.1 秒），保留原数据升级安装并启动。本轮按要求仅打开 iOS 模拟器；月历功能等待用户验收，之后再提交 PR 交给 partner 合并。

## 2026-11-06

- 确认 PR #3 已合并到 `main`；iOS 的 SQLite 官方原生库下载后通过 SHA-256 校验，重新构建、启动成功，开发者确认原有基础功能验收通过。本机构建缓存不上传。
- 从已合并的主分支建立本地 `feature/daily-reminders`，接入 Android/iOS 每日提醒、首次说明、延后授权、系统设置入口与测试通知。
- 使用私有 JSON 保存提醒时间、开关和说明已读状态；梦境数据库结构保持不变。通知点击包含冷启动、旧日期草稿保护和当天记录导航。
- 补充中文教学注释、提醒说明及测试；最终格式检查、静态分析与 90 项自动测试全部通过，包含原生插件方法通道、配置文件重开、权限拒绝、调度补偿、夏令时及通知导航。
- Android ARM64 调试 APK 构建通过（194.2 秒），保留原数据升级安装并启动，未发现该 App 的 Flutter/原生启动错误。iOS 在 iPhone 17 模拟器上构建通过（37.3 秒），升级安装、启动并连接 Dart VM 成功。
- 用户确认本轮每日提醒功能验收通过，并授权提交 PR；本次经 `feature/daily-reminders` 发布，交给 partner 在 GitHub 网页审查并手动合并。真机锁屏、长期后台与重启行为仍需后续验证。

## 2026-11-04

- Android SDK/NDK 已补齐，SQLite 官方 ARM64 原生库下载后通过 SHA-256 校验，调试 APK 已成功构建与启动；模拟器保留数据冷启动后恢复。开发者确认 M1 基本操作与保存重开测试通过。
- 在本地 `feature/date-history` 开发日期选择、历史列表、过去日期补记和回到今天，保留原页面主题与本地数据库结构。
- 切日前等待当前日期最新草稿保存；保存失败时留在原日期并保留草稿。新增存储、控制器与路由交互测试，补充中文教学注释和功能说明。
- 格式化、静态分析和 57 项自动测试通过；回归覆盖切日/打开历史的 await 间隙新输入，避免漏存末尾草稿。错误提示保留可直接点击的重试入口。
- 日期与历史功能 Android ARM64 调试 APK 构建通过，已在原模拟器保留数据升级安装、启动；开发者完成验收，并明确确认“验收通过，可以合并”。
- 本轮在开发者确认后通过 `feature/date-history` 发布，按 PR 和 GitHub Actions 检查流程合并；不上传模拟器数据或本机构建缓存。

## 2026-11-03

- 将本机 M1 Flutter 工程合并到现有仓库根目录，文档沿用 `docs/`，保留原 README、Apache 许可证、规格书、计划与历史日志。
- 接入 Drift / SQLite、自动保存与错误重试保护；新增源码、测试、依赖锁文件和 CI。
- 沿用生成物不提交的约定：`.g.dart` 在本机和 CI 通过 build_runner 生成；不上传 SDK、缓存、私有数据库或增量压缩包。
- 在本仓库副本中重新执行依赖恢复、Drift 代码生成、格式检查、静态分析和测试，28 项全部通过。Android 构建下载失败与双平台重启验收继续保留为待办。
- GitHub 授权已完成；本次改动通过 `feature/m1-sqlite` 分支发布，并提出 PR 供审查与合并。
- 已创建 PR #2；GitHub Actions 的代码生成、格式检查、静态分析与测试通过。复核时修正了源码中与仓库约定不一致的生成文件注释。

## 2026-09-23

- 新增 `LICENSE`（Apache License 2.0），与 README 许可证章节保持一致。
- 新增 `CHANGELOG.md`，按 Keep a Changelog 约定记录变更。
- 完善 `README.md` 项目说明。
- 新增规格书 `docs/Document.md` 与项目规则 `.trae/rules/project_rules.md`。
- 提交：`docs: 新增 LICENSE 与 CHANGELOG`、`docs: 补充开发日志`、`docs: 完善 README 项目说明`、`docs: 新增规格书 Document.md`、`chore: 添加项目规则文件`。
