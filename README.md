# 星辉科技 · StellarLightTech [STL]

**Minecraft 1.12.2 · Forge 14.23.5.2864 · 专家级科技整合包**

从星辉魔法点亮第一座工厂，到用多方块生产线制造高阶电路，星辉科技把探索、魔法和工业自动化串成一条主线。AE2 的入门成本较低，真正的挑战在于安排工艺顺序、分配产能，以及让不同机器持续协作。

## 第一次游玩

- **C-STAR → C10**：从星辉工程起步，沿十级电路板推进。先熟悉沉浸工程和 AE2，再规划合金、净化水、化工与星际资源产线。
- **探索会改变工厂布局**：暮色森林入口不再用钻石激活；去末地、虚无世界要先搭建对应电力多方块。拿到首批冒险资源后，看看哪些已经能交给机器生产。
- **支线按需选择**：发电、魔法与龙之研究可辅助主线。搭建前先看蓝图注释，注意区分 MMCE 的两类控制器。

[MC 百科介绍、教程与制作组](https://www.mcmod.cn/modpack/1347.html) · [双端构建](https://github.com/StellarLightTech/StellarLightTechModpack/actions/workflows/build.yml) · [混合使用协议](LICENSE.md)

## 安装

从 Actions 选择同一次成功构建的 `client` 和 `server` 产物。解开 GitHub 外层压缩包，核对旁边 `.sha256` 中的校验值。请使用独立新目录和 64 位 Java 8，更新前备份存档、配置及脚本。

**客户端**：将 `client-curseforge.zip` 直接导入支持 CurseForge 清单的启动器，按提示补齐受限下载。若使用本机构建的 `client-full.zip`，先安装指定 Forge，再解压至实例游戏目录。确认已启用「MBD汉化材质丨部分物品重命名」。

**服务端：只需要 64 位 Java 8，不需要 Python、JDK 或手工安装 Forge。**

1. 把 `server-installer.zip` 或 `server-full.zip` 整包解压到独立新目录。Windows 双击根目录的 `StartServer.cmd`；Linux 运行 `sh StartServer.sh`。不要在压缩包内直接运行。
2. 启动器校验并安装 Minecraft 1.12.2、Forge 14.23.5.2864 和依赖，核对服务端模组。安装版优先复用相邻 `../.minecraft/mods` 中哈希一致的客户端文件，缺失时使用 Packwiz 下载；完整版已包含模组，仍需联网安装游戏与 Forge。受限下载按提示补齐，或将 `STL_CLIENT_MODS` 指向同版本客户端的 mods 文件夹再运行。
3. 首次运行用官方原版服务端生成 `eula.txt` 后退出。请阅读 [Minecraft EULA](https://aka.ms/MinecraftEULA)，如果同意，把 `eula=false` 改为 `eula=true` 并保存。再次双击同一个 CMD 即启动 Forge 整合包。看到 `Done (...)!` 后再连接；输入 `stop` 正常停服。不要删除已有世界的 `eula.txt` 来测试安装。

`StartServer.cmd --install-only` 仅安装校验。默认内存 1–6 GiB，可设置 `JAVA_MIN_HEAP`、`JAVA_MAX_HEAP`。优先通过 `STL_JAVA` 指定 Java 8 可执行文件，或设置 `JAVA8_HOME`，否则使用 PATH 中的 `java`。网络代理可设置 `HTTPS_PROXY`。更新请备份存档并解压到新目录，不要用旧的 Python 安装脚本。

专用服兼容：构建时只对已知哈希的 FinalAstra 0.0.1 服务端副本去掉物品提示和创造标签页两个客户端方法，保留知识共享逻辑。客户端及源 JAR 不变。

## 维护与构建

采用与 [Mystic Star Arcane](https://github.com/Mystic-Star-Arcane/Mystic-Star_Arcane) 相同的 Packwiz 目录布局。`main` 是双端共同来源，服务端按端别过滤，避免维护两套配置。

| 位置 | 维护方式 |
| --- | --- |
| `minecraft/pack.toml`、`minecraft/index.toml` | 整合包版本、Forge 版本及 Packwiz 文件索引 |
| `minecraft/mods/*.pw.toml` | 每个 CurseForge 模组一份元数据，`filename` 为游戏文件名，`side` 为 `both` / `client` / `server` |
| `minecraft/mods/submods/common/` | 双端本地 JAR |
| `minecraft/mods/submods/client/`、`server/` | 仅对应端加载的本地 JAR |

本地模组保留原文件名。超过 100 MiB 的 JAR 拆成 `原文件名.part000` 等分片，旁边的 `.sha256` 校验完整 JAR。不要将分片直接放进游戏。`submods/` 与参考包一样从 Packwiz 索引排除；直接执行 `packwiz curseforge export` 不会包含本地模组。发布请使用下方脚本，它在临时目录调用 Packwiz 导出清单，按端别加入本地模组并校验，不移动源文件。

维护者安装 Git、Python 3.11+、Packwiz 和 JDK 8 或 17（构建服务端时用 javac 编译启动器）。Windows 可把 `packwiz.exe` 放在仓库根目录（不提交），其他环境将 `packwiz` 加入 PATH。直接编辑资源或元数据后，先在 `minecraft` 目录执行 `..\packwiz.exe refresh`，再提交索引、元数据和资源。游戏目录推送脚本会自动刷新。当前安装脚本以 CurseForge 元数据为准，不要将未识别的 JAR 放在仓库 `minecraft/mods` 顶层。

推送 main、推送 v 开头的标签、PR 或手动运行 Actions 都会分别构建客户端清单包和可直接解压的服务端安装包，产物保留 14 天。云端不含游戏本体、启动器、账号或存档。构建校验不等于游戏启动测试。

```powershell
# 在仓库根目录，Python 3.11+，无第三方 Python 依赖
python tools/pack.py build client
python tools/pack.py build server
# 附加本地实例路径则从该实例补齐精确版本，生成离线覆盖包
python tools/pack.py build client 'D:\sd\.minecraft'
python tools/pack.py build server 'D:\sd\.minecraft'
```

### 拉取与推送

退出游戏后，在与 `.minecraft` 同级的 `packwiz-dev` 仓库运行 `PullFromPackwiz.cmd` 或 `PushToPackwiz.cmd`，也可以传入游戏目录的绝对路径。需要 Git、Python 3.11+ 和可访问 GitHub 的网络。脚本默认使用 127.0.0.1:7897 代理，可用 HTTP_PROXY / HTTPS_PROXY 覆盖。

- **拉取**只快进 main；仅适用于基于当前提交、保留原包文件名的维护实例，不是全新安装器。本地有差异则停止；更新前将被替换的文件备份到实例上级目录。缺少精确 CurseForge 依赖时先用对应构建安装新客户端，再用新副本建立维护目录。
- **推送**要求远程与本地提交一致，从实例读取 config、fixResource、resourcepacks、resources、scripts 和顶层有效 JAR。新增或换版 JAR 会在临时副本中用 Packwiz 匹配 CurseForge，未匹配时默认停止；确认有随包发布权限后，设置 `$env:STL_ALLOW_BUNDLE='1'` 再运行，并在确认前检查端别与暂存差异。输入 `PUSH` 才会提交并推送。取消后保留暂存修改，可在 Git 中继续审核。手动调整端别请编辑 `.pw.toml` 的 `side` 或移动本地模组到对应子目录，刷新索引后重建双端。
- 不要提交启动器、凭据、日志、地图、存档或个人配置。源实例中名为 `Fix4Log4J-Forge1.12.2-BukkitAny-1.2.3.jar` 的文件为 HTML，不作为模组加载。

## 制作组与授权

littlepea（所有者、脚本与美术）、zjy2580 / FarR（模组开发）、Nyonio（美术与发行）、gao918929（任务）、MTFmiaopas512（测试）。介绍与分工参考上方 MC 百科页面。

允许公益服及联机，禁止分发修改后的整合包。修改版实况需标注【私货版】或类似说明。商业服、资源复用和两项结构及六个模组的禁用范围请阅读[完整协议](LICENSE.md)。
