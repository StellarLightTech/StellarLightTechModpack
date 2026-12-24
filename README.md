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

**服务端**：

1. 用 [Forge 安装器](https://files.minecraftforge.net/net/minecraftforge/forge/index_1.12.2.html) 的 Install server 将上述版本装进空目录。不要将服务端覆盖到客户端。
2. 将 `server-curseforge.zip` 内 **overrides 里面的内容** 解压到服务端根目录。在该目录执行 `python ServerSetup.py "客户端游戏目录"`（Python 3.11+，参数指向含 mods 的文件夹）。它只复制清单中缺少且 SHA-256 相符的模组，不启动客户端。使用 `server-full.zip` 时直接解压，可运行 `python ServerSetup.py` 校验。
3. 运行 `StartServer.cmd` 或 `sh StartServer.sh`。默认堆内存 2–8 GiB，可按服务器容量调整。阅读 Minecraft EULA 并同意后再自行修改 `eula.txt`，重新启动。开放联机前先用新世界测试任务、配方、维度与连接。

## 维护与构建

仓库使用 `main` 单一源，参考 [Mystic Star Arcane](https://github.com/Mystic-Star-Arcane/Mystic-Star_Arcane) 的双端分离思路。`minecraft/` 保存发行资源，`mods.lock.json` 记录原始文件名、SHA-256、端别和 CurseForge 项目/文件 ID。`bundled/` 按哈希分片保存随包文件，构建时校验并还原，不要直接复制分片到 mods。这里使用自有锁文件，不是可直接运行 packwiz refresh 的目录。

推送 main、推送 v 开头的标签、PR 或手动运行 Actions 都会分别构建双端清单包，产物保留 14 天。云端不含游戏本体、启动器、账号或存档。构建校验不等于游戏启动测试。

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
- **推送**要求远程与本地提交一致，从实例读取 config、fixResource、resourcepacks、resources、scripts 和顶层有效 JAR。新增或换版的 JAR 默认停止；确认有随包发布权限后，设置 `$env:STL_ALLOW_BUNDLE='1'` 再运行，并在确认前检查端别与暂存差异。输入 `PUSH` 才会提交并推送。取消后保留暂存修改，可在 Git 中继续审核。手动调整端别请直接编辑锁文件并重建双端。
- 不要提交启动器、凭据、日志、地图、存档或个人配置。源实例中名为 `Fix4Log4J-Forge1.12.2-BukkitAny-1.2.3.jar` 的文件为 HTML，不作为模组加载。

## 制作组与授权

littlepea（所有者、脚本与美术）、zjy2580 / FarR（模组开发）、Nyonio（美术与发行）、gao918929（任务）、MTFmiaopas512（测试）。介绍与分工参考上方 MC 百科页面。

允许公益服及联机，禁止分发修改后的整合包。修改版实况需标注【私货版】或类似说明。商业服、资源复用和两项结构及六个模组的禁用范围请阅读[完整协议](LICENSE.md)。
