param(
  [string]$Base    = 'D:\.minecraft\versions\导入包 幸运方块大全2.0',
  [string]$Work    = 'D:\幸运方块大全整合包汉化',
  [string]$Stage   = 'D:\幸运方块大全整合包汉化\modbuild',
  [string]$OutDir  = 'D:\幸运方块大全整合包汉化'
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$utf8 = New-Object Text.UTF8Encoding($false)

# ---------- 0. 清空舞台 ----------
if (Test-Path -LiteralPath $Stage) { Remove-Item -LiteralPath $Stage -Recurse -Force }
New-Item -ItemType Directory -Force -Path $Stage | Out-Null

# ---------- 1. 收集幸运方块命名空间 ----------
$modsDir = Join-Path $Base 'mods'
$rpDir   = Join-Path $Base '_汉化补丁\rp\assets'
$nsSet = [System.Collections.Generic.HashSet[string]]::new()

foreach ($j in Get-ChildItem -LiteralPath $modsDir -Filter '*.jar') {
  if ($j.Name -notmatch 'lucky|幸运|lbu2|drop-') { continue }
  $z = [IO.Compression.ZipFile]::OpenRead($j.FullName)
  # 只收这个 jar 自己带的 assets 命名空间，不会把 JEI/等价交换之类的外部命名空间带进来
  foreach ($en in $z.Entries) {
    if ($en.FullName -match '^assets/([^/]+)/lang/(zh_cn|en_us)\.json$') { [void]$nsSet.Add($Matches[1]) }
  }
  $z.Dispose()
}
if (Test-Path -LiteralPath $rpDir) {
  foreach ($d in Get-ChildItem -LiteralPath $rpDir -Directory) { [void]$nsSet.Add($d.Name) }
}
[void]$nsSet.Remove('minecraft'); [void]$nsSet.Remove('forge')
Write-Output "目标命名空间 $($nsSet.Count) 个"

# ---------- 2. 按命名空间合并 zh_cn ----------
function Read-JsonFile([string]$path) {
  $t = [IO.File]::ReadAllText($path, [Text.Encoding]::UTF8)
  return $t
}

$merged = @{}     # ns -> ordered hashtable
$srcCount = @{}   # ns -> 来源数

function Merge-Into([string]$ns, [string]$jsonText) {
  $o = $jsonText | ConvertFrom-Json
  if (-not $merged.ContainsKey($ns)) { $merged[$ns] = [ordered]@{}; $srcCount[$ns] = 0 }
  $srcCount[$ns]++
  foreach ($p in $o.PSObject.Properties) {
    if (-not $merged[$ns].Contains($p.Name)) { $merged[$ns][$p.Name] = [string]$p.Value }
  }
}

# 2a. jar 内（大的先，条目更全）
$jarSources = @()
foreach ($j in Get-ChildItem -LiteralPath $modsDir -Filter '*.jar') {
  $z = [IO.Compression.ZipFile]::OpenRead($j.FullName)
  foreach ($e in $z.Entries) {
    if ($e.FullName -match '^assets/([^/]+)/lang/zh_cn\.json$' -and $nsSet.Contains($Matches[1])) {
      $r = [IO.StreamReader]::new($e.Open()); $t = $r.ReadToEnd(); $r.Dispose()
      $jarSources += [pscustomobject]@{ ns = $Matches[1]; len = $t.Length; text = $t }
    }
  }
  $z.Dispose()
}
foreach ($s in ($jarSources | Sort-Object ns, len -Descending)) { Merge-Into $s.ns $s.text }

# 2b. 资源包补丁目录补漏
if (Test-Path -LiteralPath $rpDir) {
  foreach ($ns in $nsSet) {
    $f = Join-Path $rpDir "$ns\lang\zh_cn.json"
    if (Test-Path -LiteralPath $f) { Merge-Into $ns (Read-JsonFile $f) }
  }
}

Write-Output "已合并 $($merged.Count) 个命名空间，词条合计 $(($merged.Values | ForEach-Object {$_.Count} | Measure-Object -Sum).Sum) 条"

# 2c. 本地自译文件补漏（jar 被还原成英文原版时也能用）
foreach ($pair in @(@{ns='lbu2'; f="$Work\lbu2_zh_cn.json"}, @{ns='drop'; f="$Work\drop_zh_cn.json"})) {
  if (Test-Path -LiteralPath $pair.f) { Merge-Into $pair.ns (Read-JsonFile $pair.f) }
}

# 2d. 强制覆盖：overrides.json 里的词条优先级最高（补掉残留英文）
$ovFile = Join-Path $Work 'overrides.json'
if (Test-Path -LiteralPath $ovFile) {
  $ov = (Read-JsonFile $ovFile) | ConvertFrom-Json
  $n = 0
  foreach ($p in $ov.PSObject.Properties) {
    $ns = $p.Name
    if (-not $merged.ContainsKey($ns)) { $merged[$ns] = [ordered]@{} }
    foreach ($k in $p.Value.PSObject.Properties) { $merged[$ns][$k.Name] = [string]$k.Value; $n++ }
  }
  Write-Output "已强制覆盖 $n 条残留英文词条"
}

# ---------- 3. 写文件 ----------
foreach ($ns in $merged.Keys) {
  $dir = Join-Path $Stage "assets\$ns\lang"
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  $json = ConvertTo-Json -InputObject $merged[$ns] -Depth 3
  [IO.File]::WriteAllText((Join-Path $dir 'zh_cn.json'), $json, $utf8)
}

# pack.mcmeta
[IO.File]::WriteAllText((Join-Path $Stage 'pack.mcmeta'), @'
{
  "pack": {
    "pack_format": 15,
    "description": "幸运方块大全整合包汉化"
  }
}
'@, $utf8)

# MANIFEST
New-Item -ItemType Directory -Force -Path (Join-Path $Stage 'META-INF') | Out-Null
[IO.File]::WriteAllText((Join-Path $Stage 'META-INF\MANIFEST.MF'), "Manifest-Version: 1.0`r`n`r`n", $utf8)

# mods.toml
$toml = @'
modLoader="lowcodefml"
loaderVersion="[47,)"
license="All Rights Reserved"

[[mods]]
modId="lucky_pack_cn"
version="1.0.0"
displayName="幸运方块大全整合包汉化"
authors="lanmao"
description='''专为「导入包 幸运方块大全2.0」制作的幸运方块汉化模组：一个 jar 内含全部幸运方块模组的简体中文翻译，装进 mods 即生效，删掉即还原，不修改任何模组本体。'''

[[dependencies.lucky_pack_cn]]
    modId="minecraft"
    mandatory=true
    versionRange="[1.20.1]"
    ordering="AFTER"
    side="CLIENT"
'@
[IO.File]::WriteAllText((Join-Path $Stage 'META-INF\mods.toml'), $toml, $utf8)

# 自带命名空间（让模组列表里也有中文说明）
$ownDir = Join-Path $Stage 'assets\lucky_pack_cn\lang'
New-Item -ItemType Directory -Force -Path $ownDir | Out-Null
[IO.File]::WriteAllText((Join-Path $ownDir 'zh_cn.json'), '{"mod.lucky_pack_cn.name":"幸运方块大全整合包汉化"}', $utf8)

# ---------- 4. 打包 ----------
$out = Join-Path $OutDir '幸运方块大全整合包汉化-1.0.0.jar'
if (Test-Path -LiteralPath $out) { Remove-Item -LiteralPath $out -Force }
[IO.Compression.ZipFile]::CreateFromDirectory($Stage, $out, [IO.Compression.CompressionLevel]::Optimal, $false)
Write-Output "已打包 → $out  ($([math]::Round((Get-Item -LiteralPath $out).Length/1KB,1)) KB)"

# ---------- 5. 校验 ----------
$z = [IO.Compression.ZipFile]::OpenRead($out)
$all = $z.Entries.Count
$langs = $z.Entries | Where-Object { $_.FullName -match '^assets/[^/]+/lang/zh_cn\.json$' }
$bad = 0
foreach ($e in $langs) {
  $r = [IO.StreamReader]::new($e.Open()); $t = $r.ReadToEnd(); $r.Dispose()
  try { $null = $t | ConvertFrom-Json } catch { $bad++; Write-Output "  JSON错误: $($e.FullName)" }
}
Write-Output "校验：条目 $all，中文语言文件 $($langs.Count) 个，JSON解析失败 $bad 个"
Write-Output "mods.toml 存在 = $([bool]($z.GetEntry('META-INF/mods.toml')))  pack.mcmeta 存在 = $([bool]($z.GetEntry('pack.mcmeta')))"
$z.Dispose()

# ---------- 6. 安装 ----------
$dst = Join-Path $modsDir '幸运方块大全整合包汉化-1.0.0.jar'
Copy-Item -LiteralPath $out -Destination $dst -Force
Write-Output "已安装 → $dst"
Write-Output "mods 目录 jar 总数: $((Get-ChildItem -LiteralPath $modsDir -Filter '*.jar').Count)"
