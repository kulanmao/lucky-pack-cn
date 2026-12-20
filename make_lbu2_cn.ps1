param(
  [string]$JarPath = 'mods\lbu2-1.3-forge-1.20.1.jar',
  [string]$OutJson = '.\lbu2_zh_cn.json'
)
Add-Type -AssemblyName System.IO.Compression.FileSystem
$z = [IO.Compression.ZipFile]::OpenRead($JarPath)
$e = $z.GetEntry('assets/lbu2/lang/en_us.json')
$r = [IO.StreamReader]::new($e.Open())
$en = $r.ReadToEnd()
$r.Dispose(); $z.Dispose()
$obj = $en | ConvertFrom-Json

# 词组表：英文|中文（长的写前面）
$phraseRaw = @'
Lucky Blocks Ultimate 2|幸运方块终极版2
Crystalizing|结晶化
Crystalized|结晶化
Lucky Block|幸运方块
Material Block|材料块
Team Respawn|队重生点
Lucky Tradingstation|幸运交易所
Nether Reactor Bomb|下界反应堆炸弹
Torch Thrower|火焰喷射器
Battle Axe|战斧
Spawn Egg|生成蛋
Setbonus:|套装加成：
Set Bonus:|套装加成：
IN DEVELOPMENT|开发中
Grands Explosion Resistance|极强爆炸抗性
Grands Fire Resistance|极强火焰抗性
Jump Boost|跳跃提升
Resistance|抗性提升
Inflicts |造成
Confusion|混乱
Removes |清除
whilst trying to escape|试图逃离时被
was slain by|被击杀，凶手：
was killed by|被杀，凶手：
was blown up by|被炸死，凶手：
was impaled by|被刺穿，凶手：
went up in flames|被烧死
died|死亡
Sword|剑
Pickaxe|镐
Shovel|锹
Chestplate|胸甲
Leggings|护腿
Helmet|头盔
Boots|靴子
Katana|武士刀
Scythe|镰刀
Hammer|锤
Gauntlet|护手
Cannon|加农炮
Crossbow|弩
Mace|钉锤
Axe|斧
Hoe|锄
Bow|弓
Cookie|曲奇
Apple|苹果
Potion|药水
Golem|傀儡
Block of Amethyst|紫水晶块
Block of Ruby|红宝石块
Block of Topaz|黄玉块
Block of Jade|翡翠块
Block of Emerald|绿宝石块
Block of Diamond|钻石块
Block of Iron|铁块
Block of Gold|金块
Block of Copper|铜块
Block of Netherite|下界合金块
Block of Crystal|水晶块
Block of Coal|煤炭块
Block of Redstone|红石块
Block of Lapis|青金石块
Block of Obsidian|黑曜石块
'@

$wordRaw = @'
Amethyst|紫水晶
Ruby|红宝石
Topaz|黄玉
Jade|翡翠
Emerald|绿宝石
Diamond|钻石
Lapis|青金石
Obsidian|黑曜石
Copper|铜
Iron|铁
Gold|金
Golden|金
Netherite|下界合金
Crystal|水晶
Quartz|石英
Coal|煤炭
Redstone|红石
Metal|金属
Bronze|青铜
Silver|银
Tin|锡
Bone|骨头
Wood|木
Stone|石
Ice|冰
Frost|霜
Snow|雪
Magma|岩浆
Blaze|烈焰
Fire|火焰
Flame|火焰
Lava|熔岩
Water|水
Wave|潮汐
Ocean|海洋
Sea|海
Storm|风暴
Thunder|雷
Lightning|闪电
Wind|风
Cloud|云
Sky|天空
Star|星
Sun|太阳
Moon|月
Mars|火星
Space|太空
Nebula|星云
Eclipse|日蚀
Cosmic|宇宙
Void|虚空
Soul|灵魂
Spirit|灵魂
Ghost|幽灵
Phantom|幻影
Wither|凋灵
Ender|末影
End|末地
Nether|下界
Sculk|幽匿
Slime|史莱姆
Honey|蜂蜜
Melon|西瓜
Cactus|仙人掌
Pickle|腌黄瓜
Candy|糖果
Cake|蛋糕
Party|派对
Christmas|圣诞
Halloween|万圣节
Bloodmoon|血月
Blood|血
Shadow|暗影
Darkheart|暗心
Dark|黑暗
Nightmare|噩梦
Illuminati|光明会
Ninja|忍者
Knight|骑士
Warrior|战士
King|国王
Queen|女王
Dragon|龙
Warden|监守者
Guardian|守卫者
Guard|守护
Robot|机器人
Machine|机械
Cyber|赛博
Hardlight|硬光
Echo|回响
Entropy|熵
Chaos|混沌
Inverted|反转
Invisible|隐形
Hacker|黑客
Error|错误
Corrupted|腐化
Unstable|不稳定
Console|主机
Dimensional|维度
Limbus|边狱
Etherial|以太
Caro|卡罗
Grimm|格林
Legendary|传说
Rainbow|彩虹
Skeletal|骸骨
Weapon|武器
Gem|宝石
Dungeons|地下城
Desert|沙漠
Forest|森林
Cave|洞穴
Marine|海洋
Speed|迅捷
Squid|鱿鱼
Volcano|火山
Volcanic|火山
Candle|蜡烛
Torch|火把
Moonlight|月光
Sunlight|阳光
Snake|蛇
Spider|蜘蛛
Cobra|眼镜蛇
Anaconda|森蚦
Reptilian|蛇蜥
Shield|盾
Helm|头盔
Glove|手套
Wing|翅膀
Rocket|火箭
Bomb|炸弹
Creeper|苦力怕
Zombie|僵尸
Skeleton|骷髅
Pig|猪
Cow|牛
Chicken|鸡
Wolf|狼
Cat|猫
Bee|蜜蜂
Fox|狐狸
Axolotl|美西螈
Miner|矿工
Hunter|猎人
Ranger|游侠
Wizard|巫师
Mage|法师
Priest|牧师
Monk|武僧
Paladin|圣骑士
Rogue|盗贼
Assassin|刺客
Berserker|狂战士
Tank|坦克
Healer|治疗者
Amulet|护符
Ring|戒指
Talisman|护身符
Charm|符咒
Orb|宝珠
Rune|符文
Scroll|卷轴
Book|书
Tome|典籍
Staff|法杖
Wand|魔杖
Scepter|权杖
Dagger|匕首
Spear|长矛
Trident|三叉戟
Halberd|戟
Club|棍棒
Whip|鞭
Chakram|环刃
Gun|枪
Rifle|步枪
Shotgun|霰弹枪
Pistol|手枪
Drone|无人机
Turret|炮塔
Ultimate|终极
Super|超级
Mega|超强
Mini|迷你
Hyper|超能
Prime|至尊
Ancient|远古
Divine|神圣
Holy|圣
Unholy|邪
Cursed|诅咒
Baleful|凶忽
Blessed|祝福
Pure|纯净
Swift|迅捷
Quick|快速
Slow|缓慢
Frozen|冰封
Burning|燃烧
Toxic|剧毒
Poison|毒
Vampire|吸血鬼
Bloody|血腥
Skull|头骨
Head|头颅
Eye|眼
Heart|心脏
Core|核心
Soulfire|魂火
Hellfire|地狱火
Starfall|星陨
Sunburst|日耀
Moonfall|月陨
Nova|新星
Comet|彗星
Asteroid|陨石
Meteor|流星
Galaxy|银河
Frostbite|霜咬
Blizzard|暴雪
Avalanche|雪崩
Tsunami|海啸
Tide|潮汐
Current|洋流
Vortex|漩涡
Cyclone|气旋
Hurricane|飓风
Tornado|龙卷风
Quake|地震
Eruption|喷发
Furnace|熔炉
Anvil|铁砧
Forge|铁匠台
Table|台
Station|站
Altar|祭坛
Shrine|神龛
Chest|箱子
Barrel|木桶
Pack|背包
Bag|袋
Pouch|袋
Sack|袋
Case|箱
Crate|板条箱
Ticket|门票
Coin|币
Token|代币
Key|钥匙
Portal|传送门
Shard|碎片
Fragment|碎片
Dust|粉
Powder|粉
Ingot|锭
Nugget|粒
Scrap|废料
Essence|精华
Elixir|灵药
Flask|烧瓶
Vial|小瓶
Brew|酿液
Bread|面包
Steak|牛排
Fish|鱼
Soup|汤
Stew|炖菜
Juice|汁
Tea|茶
Coffee|咖啡
Kola|可乐
Soda|汽水
Chocolate|巧克力
Donut|甜甜圈
Pizza|披萨
Burger|汉堡
Fries|薯条
Popcorn|爆米花
Icecream|冰淇淋
Cream|奶油
Armor|护甲
Armour|护甲
Set|套装
Kit|套件
Gear|装备
Tool|工具
Spell|法术
Magic|魔法
Arcane|奥术
Psychic|灵能
Nature|自然
Life|生命
Death|死亡
Time|时间
Clock|时钟
Hourglass|沙漏
Mirror|镜子
Lens|透镜
Prism|棱镜
Beacon|信标
Lamp|灯
Lantern|灯
Glow|辉光
Flash|闪光
Beam|光束
Laser|激光
Plasma|等离子
Ion|离子
Quantum|量子
Nano|纳米
Radio|辐射
Uranium|铀
Plutonium|钚
Nuclear|核
Atomic|原子
Fusion|聚变
Fission|裂变
Lucky|幸运
Unlucky|倒霉
Fortune|财富
Treasure|宝藏
Loot|战利品
Prize|奖品
Reward|奖励
Gift|礼物
Present|礼物
Box|盒
Cube|立方
Sphere|球
Ball|球
Dice|骰子
Card|卡
Wheel|转轮
Totem|图腾
Idol|神像
Statue|雕像
Monument|纪念碑
Tower|塔
Temple|神庙
Throne|王座
Crown|王冠
Cape|披风
Cloak|斗篷
Robe|长袍
Hood|兜帽
Mask|面具
Visor|面甲
Goggles|护目镜
Glasses|眼镜
Belt|腰带
Buckle|扣
Red|红
Blue|蓝
Green|绿
Yellow|黄
Orange|橙
Pink|粉
Purple|紫
Cyan|青
White|白
Black|黑
Gray|灰
Team|队
Grands|极强
Material|材料
Target|目标
Bleeding|流血
Held|手持
Nightmares|噩梦
Ammo|弹药
Levitation|漂浮
Immunity|免疫
Freezing|冰封
Rain|雨
Blindness|失明
Strength|力量
Shock|电击
Blade|刃
Bane|灾厄
Weakness|虚弱
Grenade|手雷
Damage|伤害
Shulker|潜影
Click|点击
Right|右键
Slowness|缓慢
Darkness|黑暗
Hit|击中
Echoing|回响
Virus|病毒
Claymore|阔剑
Frame|框架
Fuel|燃料
Pumpkin|南瓜
Chance|几率
Arrow|箭
Shocked|电击
Ranged|远程
Gives|提供
Plating|装甲板
Player|玩家
Balefire|灾火
Master|大师
Radiation|辐射
Thorned|荆棘
Activate|激活
Sickle|镰刀
Electro|电
Curse|诅咒
Falling|下落
Regeneration|生命恢复
Explosion|爆炸
Slows|减缓
Shoots|发射
Health|生命
Pigling|猪灵
Haste|急迫
Spellbound|咒缚
Monstrosity|巨兽
Murder|杀戮
Drones|无人机
Explosive|爆炸
Poisoned|中毒
Withering|凋零
Mining|挖掘
Looting|抢夺
Nightvision|夜视
Waterbreathing|水下呼吸
Fireresistance|抗火
Speedup|加速
Jumpboost|跳跃提升
Translucent|半透明
Gravity|重力
Magnet|磁力
Teleport|传送
Blink|闪现
Dash|冲刺
Smite|重击
Blast|爆裂
Inferno|炼狱
Soulbound|灵魂绑定
Enderpearl|末影珍珠
Chorus|紫颂
Oceanic|海洋
Coral|珊瑚
Turtle|海龟
Dolphin|海豚
Whale|鲸
Kraken|海妖
Leviathan|利维坦
Serpent|巨蛇
Hydra|九头蛇
Phoenix|凤凰
Griffin|狮鹫
Pegasus|天马
Unicorn|独角兽
Yeti|雪怪
Titan|泰坦
Colossus|巨像
Behemoth|巨兽
Demon|恶魔
Devil|魔鬼
Angel|天使
Celestial|天界
Voidwalker|虚空行者
Abyss|深渊
'@

function Parse-Pairs([string]$raw) {
  $list = [System.Collections.Generic.List[object]]::new()
  $seen = @{}
  foreach ($line in ($raw -split "`n")) {
    $line = $line.Trim()
    if (-not $line -or $line -notmatch '\|') { continue }
    $i = $line.IndexOf('|')
    $k = $line.Substring(0, $i).Trim()
    $v = $line.Substring($i + 1).Trim()
    if (-not $k) { continue }
    if ($seen.ContainsKey($k.ToLower())) {
      # 后来的覆盖前面的
      foreach ($item in $list) { if ($item[0].ToLower() -eq $k.ToLower()) { $item[1] = $v } }
    } else {
      $seen[$k.ToLower()] = $true
      $list.Add(@($k, $v))
    }
  }
  return ,$list
}

$phrasesList = Parse-Pairs $phraseRaw
$wordsList = Parse-Pairs $wordRaw

function Translate-Value([string]$v) {
  if ([string]::IsNullOrWhiteSpace($v)) { return $v }
  $s = $v
  foreach ($p in $phrasesList) {
    $s = [regex]::Replace($s, [regex]::Escape($p[0]), $p[1], 'IgnoreCase')
  }
  foreach ($p in $wordsList) {
    $s = [regex]::Replace($s, "\b$([regex]::Escape($p[0]))\b", $p[1], 'IgnoreCase')
  }
  # 二次补救：处理紧贴数字/中文的英文词（如 §5Ender、Axeblade）
  foreach ($p in $wordsList) {
    $s = [regex]::Replace($s, [regex]::Escape($p[0]), $p[1], 'IgnoreCase')
  }
  $s = $s -replace '\s+of\s+', ''
  $s = $s -replace '\s{2,}', ' '
  $s = $s -replace '(?<=[\u4e00-\u9fa5]) (?=[\u4e00-\u9fa5])', ''
  return $s.Trim()
}

$out = [ordered]@{}
foreach ($p in $obj.PSObject.Properties) {
  $key = $p.Name
  $val = [string]$p.Value
  if ($key -like 'item_group.*' -or $key -like 'itemGroup.*') {
    $out[$key] = '幸运方块终极版2：' + (Translate-Value $val)
  } else {
    $out[$key] = Translate-Value $val
  }
}
$json = $out | ConvertTo-Json -Depth 5
[IO.File]::WriteAllText($OutJson, $json, (New-Object Text.UTF8Encoding($false)))
Write-Output "条目 $($out.Count) → $OutJson"
