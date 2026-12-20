# 幸运方块大全整合包汉化

一个**纯资源**的 Minecraft Forge 模组，把「导入包 幸运方块大全 2.0」整合包里 27 个幸运方块模组的英文全部翻成简体中文。

- 游戏版本：**Minecraft 1.20.1**
- 加载器：**Forge 47.x**（`lowcodefml` 低代码加载器，jar 内没有任何 Java 类）
- 适用侧：**仅客户端**（`side="CLIENT"`）
- 汉化范围：**27 个资源命名空间、4266 条词条**
- 运行期行为：只读取语言文件，不修改任何模组本体、存档或配置

## 这个模组干什么

Minecraft 显示文字靠的是 `assets/<命名空间>/lang/<语言>.json` 里的 `key → 文本` 对照表。整合包里大部分幸运方块模组只带了 `en_us.json`，没有 `zh_cn.json`，所以界面永远是英文。

本模组在 jar 内提供与被汉化模组**同名命名空间**的 `zh_cn.json`。Minecraft 的语言管理器会把所有资源来源里的同语言文件**全部读入并合并**（不是“谁优先用谁”），因此这些中文词条会和原模组无缝合表，无需改动原 jar。

## 安装

1. 把 `幸运方块大全整合包汉化-1.0.0.jar` 丢进 `mods` 文件夹
2. 游戏内语言选「简体中文」
3. 重启游戏

卸载：直接删掉 jar，语言自动回退英文，无残留。

> 注意：不要同时放多个同名模组（`modId` 均为 `lucky_pack_cn`），否则会报重复模组。

## 覆盖的命名空间

```
lbu2, celestialgods, ruby_lucky, luckycraft, drop, wtf_item_lucky_block,
path_lucky_block, better_lucky_block_byctoilcha, cheese_lucky_block,
halloween_luckyblock, weeble_lucky_blocks, shade_vivanti_mod,
cosmic_lucky_block_by_ctoilcha, grims_lucky_blocks_reimagined,
lucky_block_exotic, lucky_block_world_by_ctoilcha, lucky_block_cheat,
ultimate_lucky_block_byctoilcha, magma_lucky_block,
lucky_block_christmas_byctoilcha, lucky_block, stoneluckyblock, lucky,
kayrongamer_luckyblock, shrek_lucky_block, structurelucky, lucky_pack_cn
```

## 构建

```powershell
# 1) 生成 lbu2 主语言文件（从原模组 jar 的 en_us.json 逐条按词典翻译）
pwsh -NoProfile -File .\make_lbu2_cn.ps1 -JarPath "路径\mods\lbu2-1.3-forge-1.20.1.jar" -OutJson ".\lbu2_zh_cn.json"

# 2) 合并所有幸运方块模组的中文，打包并安装
pwsh -NoProfile -File .\build_mod.ps1 -Base "D:\.minecraft\versions\导入包 幸运方块大全2.0" -Work "." -OutDir "."
```

`build_mod.ps1` 的合并优先级（后面的覆盖前面的）：

1. 各模组 jar 内自带的 `zh_cn.json`（取条目最多的一份）
2. `_汉化补丁\rp\assets\<ns>\lang\zh_cn.json` 补漏目录
3. 本地 `lbu2_zh_cn.json` / `drop_zh_cn.json` 自译文件
4. `overrides.json` 强制覆盖（清残留英文、修专有名词）

构建完成后会自动校验条目数、JSON 合法性、`mods.toml` 与 `pack.mcmeta`，并把成品复制进实例的 `mods`。

> 仓库不包含 `lbu2_zh_cn.json`（128 KB 生成产物），用步骤 1 可一条命令重建；人工修订全部沉淀在 `overrides.json` 里。

## 关于结构幸运方块

`structurelucky` 的结构掉落表里，`infinity_tower`（需 Avaritia）与 `rm_tower`（需 ProjectE）的权重已从 10 提到 50，单塔出现率大约由 4.1% 提到 15.4%（总权重 245 → 325）。这是本整合包侧的调整，不属于语言模组的一部分，仅作说明。

## 翻译约定

- 专有名词保留原文：`Kayrongamer`、`Weeble`、`Melio`、`Vito`、`Tralalero Tralala`、`iPhone 16`
- 音效字幕不译（`wadawdawd` 等）
- 原模组自带的 `§` 颜色代码原样保留，不破坏渐变与彩色物品名

## 许可

模组本体发布为 All Rights Reserved（与 `mods.toml` 一致）。本仓库代码可自由阅读、参考、修改用于自己的整合包；二次分发请注明来源。

## 致谢

- 各幸运方块模组的原作者（Lucky Blocks Ultimate 2、Legend of the Lucky Blocks、Celestial Gods 等）
- CFPA「Minecraft-Mod-Language-Modpack-Converted」翻译资源包（本模组未与其冲突：`lbu2` / `drop` / `structurelucky` 在该资源包内为 0 条）

---

作者：蓝猫（lanmao） · 版本 1.0.0
