#priority 5501
#loader crafttweaker reloadable

import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.data.IData;
import crafttweaker.util.Math;
import crafttweaker.world.IBlockPos;
import crafttweaker.oredict.IOreDictEntry;

import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.RecipeCheckEvent;
import mods.modularmachinery.FactoryRecipeStartEvent;
import mods.modularmachinery.FactoryRecipeTickEvent;
import mods.modularmachinery.FactoryRecipeFinishEvent;
import mods.modularmachinery.RecipeModifierBuilder;
import mods.modularmachinery.SmartInterfaceUpdateEvent;

import mods.modularmachinery.MMEvents;
import mods.modularmachinery.ControllerGUIRenderEvent;

import mods.modularmachinery.IMachineController;
import mods.modularmachinery.SmartInterfaceData;
import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.SmartInterfaceType;
import mods.modularmachinery.FactoryRecipeThread;

import mods.modularmachinery.MachineUpgradeHelper;
import mods.modularmachinery.MachineUpgradeBuilder;





//
MachineModifier.setMaxThreads("microbe_box",0);

//
val MicroInputThreadName = "接种超净间";
val MicroInputThread = FactoryRecipeThread.createCoreThread(MicroInputThreadName);
MachineModifier.addCoreThread("microbe_box", MicroInputThread);

//
val WaterThreadName = "蒸馏水输入仓";
val WaterThread = FactoryRecipeThread.createCoreThread(WaterThreadName);
MachineModifier.addCoreThread("microbe_box", WaterThread);

//
val SaltThreadName = "无机盐输入仓";
val SaltThread = FactoryRecipeThread.createCoreThread(SaltThreadName);
MachineModifier.addCoreThread("microbe_box", SaltThread);

//
val SaltHighThreadName = "高速无机盐输入仓";
val SaltHighThread = FactoryRecipeThread.createCoreThread(SaltHighThreadName);
MachineModifier.addCoreThread("microbe_box", SaltHighThread);

//
val MatterThreadName = "营养物质输入仓";
val MatterThread = FactoryRecipeThread.createCoreThread(MatterThreadName);
MachineModifier.addCoreThread("microbe_box", MatterThread);

//
val CultivateThreadName = "培养仓";
val CultivateThread = FactoryRecipeThread.createCoreThread(CultivateThreadName);
MachineModifier.addCoreThread("microbe_box", CultivateThread);

//
val CraftThreadName = "发酵仓";
val CraftThread = FactoryRecipeThread.createCoreThread(CraftThreadName);
MachineModifier.addCoreThread("microbe_box", CraftThread);


MMEvents.onControllerGUIRender("microbe_box", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
    val MicroTypeAmount = isNull(map["MicroTypeAmount"]) ? 0.0f : map["MicroTypeAmount"].asFloat();
    val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
    val remainWater = isNull(map["WaterAmount"]) ? 0.0f : map["WaterAmount"].asFloat();
    val remainSalt = isNull(map["SaltAmount"]) ? 0.0f : map["SaltAmount"].asFloat();
    val remainMatter = isNull(map["MatterAmount"]) ? 0.0f : map["MatterAmount"].asFloat();
	
    val remainSaltWater = (((remainSalt) / (remainWater + remainSalt)) * 100);
	
    val MainName = isNull(map["MainName"]) ? "无" : map["MainName"].asString();

    var info as string[] = [
        "§a<♦><♦><♦> 微生物培养仓 <♦><♦><♦>",
        "§f接种菌落后才可进行培养操作",
        "§9接种状态：§b" + remainHasMain + "§3(1.0代表已接种微生物)",	
        "§9接种菌落：§b" + MainName,
        "§9菌落数量：§b" + remainBio + "CFU§3/32000CFU" ,
        "§9营养物质：§b" + remainMatter + "§3/50000000",
        "§9蒸馏水含量：§b" + remainWater + "§3/50000000" ,
        "§9无机盐含量：§b" + remainSalt + "§3/50000000" ,
        "§9无机盐浓度：§b" + remainSaltWater + "§3%"

    ];

    if (remainHasMain >= 1.0f && remainBio < 20.0f) { 
        info += "§c 当前菌落数量过少！";
    } else if (remainHasMain < 1.0f) { 
        info += "§c 未接种菌落，无法培养！";
    }

    event.extraInfo = info;
});
		
//
function registerMainRecipe(recipeIdSuffix as string, MainItem as IItemStack, MainTemp as float, MainName as string) {
    RecipeBuilder.newBuilder("microbe_boxring_" + recipeIdSuffix, "microbe_box",100)
        .addItemInput(MainItem * 20)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
			
            if (remainHasMain > 0.9f) {
                event.setFailed("已接种菌落，无法再投入菌落材料！"); 
                return;
            }
			
            if (remainBio > 0.9f) {
                event.setFailed("已接种菌落，无法再投入菌落材料！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();



            val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();            
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val MicroTypeAmount = isNull(map["MicroTypeAmount"]) ? 0.0f : map["MicroTypeAmount"].asFloat();
            val newHasMain = "1.0f";
			val newBio = "1.0f";
            val newMicroType = MainTemp as string;
            val MainNameStr = MainName;

            map["HasMainAmount"] = newHasMain;
            map["BioAmount"] = newBio;
			
            //newMicroType MainTemp为套另一个机器代码 这里作为识别菌落特征
            map["MicroTypeAmount"] = newMicroType;
            map["MainName"] = MainNameStr;
            ctrl.customData = data; 
        })

        .addRecipeTooltip("接种超净间运行。")
        .addRecipeTooltip("仅未接种菌落时可运作。")
        .addRecipeTooltip("接种" + MainName)
		.setThreadName("接种超净间")
        .build();
}
	
    
// ===================== 注册菌落 =====================
registerMainRecipe("001", <contenttweaker:xylinum_spore>, 1.0f, "木醋杆菌");
registerMainRecipe("002", <contenttweaker:subtilis_spore>, 2.0f, "枯草芽孢杆菌");
registerMainRecipe("003", <contenttweaker:glutamicum_powder>, 3.0f, "谷氨酸棒状杆菌");
registerMainRecipe("004", <contenttweaker:alcaligenes_dry>, 4.0f, "产碱杆菌");
registerMainRecipe("005", <contenttweaker:aspergillus_niger_dry>, 5.0f, "黑曲霉菌");
// ===================== 蒸馏水输入 =====================

// 
RecipeBuilder.newBuilder("microbe_boxwater", "microbe_box",1)
    .addEnergyPerTickInput(150000)
	.addFluidInput(<liquid:sterile_water>*1000)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainWater = isNull(map["WaterAmount"]) ? 0.0f : map["WaterAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装接种菌落，无法输入！"); 
            return;
        }
		
        if (remainWater >= 50000000.0f ) {
            event.setFailed("水分已到达培养仓上限！");
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("注入蒸馏水中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        // 新增：补全控制器和map上下文
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        


        val remainWater = isNull(map["WaterAmount"]) ? 0.0f : map["WaterAmount"].asFloat(); 

        val newWater = Math.min(remainWater + 100.0f, 50000000.0f);
		

        map["WaterAmount"] = newWater;
        ctrl.customData = data;
    })
	
    .addRecipeTooltip("蒸馏水输入仓运行。")
    .addRecipeTooltip("增加培养仓100.0蒸馏水含量。")
    .setThreadName("蒸馏水输入仓")
    .build();
	
// ===================== 无机盐输入 =====================

// 
RecipeBuilder.newBuilder("microbe_boxsalt", "microbe_box",1)
    .addEnergyPerTickInput(150000)
    .addItemInput(<ore:itemSalt>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainSalt = isNull(map["SaltAmount"]) ? 0.0f : map["SaltAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装接种菌落，无法输入！"); 
            return;
        }
		
        if (remainSalt >= 50000000.0f ) {
            event.setFailed("盐分已到达培养仓上限！");
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("注入无机盐中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        // 新增：补全控制器和map上下文
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        


        val remainSalt = isNull(map["SaltAmount"]) ? 0.0f : map["SaltAmount"].asFloat(); 

        val newSalt = Math.min(remainSalt + 1000.0f, 50000000.0f);
		

        map["SaltAmount"] = newSalt;
        ctrl.customData = data;
    })
	
    .addRecipeTooltip("无机盐输入仓运行。")
    .addRecipeTooltip("增加培养仓100.0无机盐含量。")
    .setThreadName("无机盐输入仓")
    .build();

// 
RecipeBuilder.newBuilder("microbe_boxsalthigh", "microbe_box",1)
    .addEnergyPerTickInput(150000)
    .addItemInput(<ore:itemSalt>*10)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainSalt = isNull(map["SaltAmount"]) ? 0.0f : map["SaltAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装接种菌落，无法输入！"); 
            return;
        }
		
        if (remainSalt >= 50000000.0f ) {
            event.setFailed("盐分已到达培养仓上限！");
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("注入无机盐中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        // 新增：补全控制器和map上下文
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        


        val remainSalt = isNull(map["SaltAmount"]) ? 0.0f : map["SaltAmount"].asFloat(); 

        val newSalt = Math.min(remainSalt + 1000.0f, 50000000.0f);
		

        map["SaltAmount"] = newSalt;
        ctrl.customData = data;
    })
	
    .addRecipeTooltip("高速无机盐输入仓运行。")
    .addRecipeTooltip("增加培养仓1000.0无机盐含量。")
    .setThreadName("高速无机盐输入仓")
    .build();
	
// ===================== 营养物质输入 ====================

//
function registerEatRecipe(recipeIdSuffix as string, EatMatter as IItemStack, EatTemp as float, EatName as string) {
    RecipeBuilder.newBuilder("microbe_boxmatter_" + recipeIdSuffix, "microbe_box",5)
    .addEnergyPerTickInput(150000)
    .addItemInput(EatMatter * 1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainMatter = isNull(map["MatterAmount"]) ? 0.0f : map["MatterAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装接种菌落，无法输入！"); 
            return;
        }
		
        if (remainMatter >= 50000000.0f ) {
            event.setFailed("营养物质已到达培养仓上限！");
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("投入营养物质中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        // 新增：补全控制器和map上下文
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainMatter = isNull(map["MatterAmount"]) ? 0.0f : map["MatterAmount"].asFloat();
        

        val newMatter = Math.min(remainMatter + EatTemp, 50000000.0f);
		

        map["MatterAmount"] = newMatter;
        ctrl.customData = data;
    })

        .addRecipeTooltip("营养物质输入仓运行。")
        .addRecipeTooltip("输入" + EatName + "为培养仓增加" + EatTemp + "点营养")
		.setThreadName("营养物质输入仓")
        .build();
}
// ===================== 营养配方 ====================
registerEatRecipe("001", <galacticraftcore:food:7>, 1.0f, "熟牛肉饼");
registerEatRecipe("002", <stlpigmod:peptone_block>, 100.0f, "蛋白胨块");
registerEatRecipe("003", <avaritia:cosmic_meatballs>, 2500.0f, "寰宇肉丸");
// ===================== 生物繁衍 =====================
// 核心逻辑：
// 1. 消耗营养物质（remainMatter）和菌落基数（remainBio）
// 2. 按盐浓度计算凋亡概率（最优浓度无凋亡，偏离越远凋亡越多，最少剩1）
// 3. 按盐浓度计算复制概率（最优浓度100%复制，偏离越远概率越低）
// 4. 复制后菌落数×2，上限32000
// 注册微生物繁衍配方（参考registerEatRecipe格式）
// recipeId 配方ID（字符串，如"1"）
// minWater 最低水分需求（浮点数，如12000.0f）
// microType 微生物特征值（浮点数，如1.0f）
// bioName 微生物名字（字符串，如"木醋杆菌"）
// ptimalSaltCon 最优盐浓度（浮点数，如42.0f）

// 
function registerBioGain(recipeId as string, microType as float, bioName as string, optimalSaltCon as float) {
    RecipeBuilder.newBuilder("microbe_box_reproduce_" + recipeId, "microbe_box", 200)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 读取核心参数
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val MicroTypeAmount = isNull(map["MicroTypeAmount"]) ? 0.0f : map["MicroTypeAmount"].asFloat();
        val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val remainMatter = isNull(map["MatterAmount"]) ? 0.0f : map["MatterAmount"].asFloat();
        val remainWater = isNull(map["WaterAmount"]) ? 0.0f : map["WaterAmount"].asFloat();
        val remainSalt = isNull(map["SaltAmount"]) ? 0.0f : map["SaltAmount"].asFloat();

        // 1. 未接种菌落校验
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装接种菌落，无法进行繁衍！"); 
            return;
        }

        // 2. 菌种特征值不匹配校验
        if (MicroTypeAmount != microType) {
            event.setFailed("当前无法进行繁衍！"); 
            return;
        }

        // 3. 无存活菌落校验
        if (remainBio <= 0.0f) {
            event.setFailed("无存活的" + bioName + "菌落，无法繁衍！"); 
            return;
        }

    })
    // 过程状态提示（参考registerEatRecipe）
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo(bioName + "正在繁衍中...");
	})
    // 完成逻辑（参考registerEatRecipe）
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;
        
        // 读取当前参数
        val remainBio = isNull(map["BioAmount"]) ? 1.0f : map["BioAmount"].asFloat();
        val remainMatter = isNull(map["MatterAmount"]) ? 0.0f : map["MatterAmount"].asFloat();
        val remainWater = isNull(map["WaterAmount"]) ? 0.0f : map["WaterAmount"].asFloat();
        val remainSalt = isNull(map["SaltAmount"]) ? 0.0f : map["SaltAmount"].asFloat();
        val remainSaltWater = (((remainSalt) / (remainWater + remainSalt)) * 100);
        val saltDeviation = Math.abs(remainSaltWater - optimalSaltCon);

        var afterApoptosisBio = remainBio;
        // 1. 无水（remainWater ≤ 0）：强制凋亡到只剩1
        if (remainWater <= 0.0f) {
            afterApoptosisBio = 1.0f;
        } 
		
        // 2. 营养不足（remainMatter ≤ remainBio * 2.0f）：强制凋亡到只剩1
        if (remainMatter <= remainBio * 2.0f) {
            afterApoptosisBio = 1.0f;
        } 
		
        // 3. 无盐（remainSalt ≤ 0）：强制凋亡到只剩1
        if (remainSalt <= 0.0f) {
            afterApoptosisBio = 1.0f;
        } 
        // 4. 有盐：用sinh+cosh还原exp(-k*deviation)，实现指数级急剧凋亡
        else {
            val saltDeviation = Math.abs(remainSaltWater - optimalSaltCon);
            val kBaseline = 0.001f;
            val kScale = 0.000005f;
            val k = kBaseline + (kScale * remainBio);
            val finalK = Math.clamp(k, 0.001f, 0.2f);

            val x = -finalK * saltDeviation;
            val coshX = Math.cosh(x);
            val sinhX = Math.sinh(x);
            val expX = coshX + sinhX;
            val apoptosisRate = Math.clamp(1.0f - expX, 0.0f, 0.99f);
            
            // 计算凋亡后数量（强制最少剩1）
            val apoptosisCount = remainBio * apoptosisRate;
            afterApoptosisBio = remainBio - apoptosisCount;
            afterApoptosisBio = Math.max(afterApoptosisBio, 1.0f);
        }

        afterApoptosisBio = Math.round(afterApoptosisBio); // 四舍五入取整为整数
        afterApoptosisBio = Math.max(afterApoptosisBio, 1.0f); // 兜底：取整后仍保证≥1
		
        // 5. 复制逻辑
        val reproduceProbability = Math.max(1.0f - (saltDeviation / 50.0f), 0.0f);
        if (random.nextFloat() <= reproduceProbability) {
            afterApoptosisBio = Math.min(afterApoptosisBio * 2.0f, 32000.0f);
        }
        val afterReproduceBio = afterApoptosisBio;

        // 6. 消耗计算（精准匹配需求）
        val needMatter = remainBio * 2.0f; // 营养消耗=生物数量×2
        val needWater = remainBio * 5.0f;  // 水消耗=生物数量×5
        // 盐消耗计算（初等表述，核心需求：水扣k则盐扣a%×k，无盐只扣水）
        var saltConsume = 0.0f;
        // 只有当现有盐>0、现有水>0时，才按比例扣盐
        if (remainSalt > 0.0f && remainWater > 0.0f) {
        // 核心公式：盐消耗 = (盐/水) × 水消耗  → 等价于 盐消耗 = 水消耗 × (盐占水的比例)
        // 比如：水10000、盐100 → 盐占水的比例=100/10000=1% → 水扣1000则盐扣1000×1%=10
            val saltToWaterRatio = remainSalt / remainWater; // 盐占水的比例（a%）
            saltConsume = needWater * saltToWaterRatio;
        }
        // 兜底逻辑（保证数值合理）
        if (saltConsume < 0.0f) {
            saltConsume = 0.0f; // 防止负数消耗
        } else if (saltConsume > remainSalt) {
            saltConsume = remainSalt; // 防止扣的盐超过现有盐量
        }

        // 7. 计算新数值（保证不小于0）
        val newMatter = Math.max(remainMatter - needMatter, 0.0f);
        val newWater = Math.max(remainWater - needWater, 0.0f);
        val newSalt = Math.max(remainSalt - saltConsume, 0.0f);

        // 8. 更新到控制器（参考registerEatRecipe）
        map["BioAmount"] = afterReproduceBio;
        map["MatterAmount"] = newMatter;
        map["WaterAmount"] = newWater;
        map["SaltAmount"] = newSalt;
        ctrl.customData = data;
    })
    // 配方提示
    .addRecipeTooltip(bioName + "培养配方")
    .addRecipeTooltip("最优盐浓度 " + optimalSaltCon + "%")
    .addRecipeTooltip("消耗计算规则:")
    .addRecipeTooltip("1.菌落数量与营养消耗比例为1比1 菌落数量与水消耗比例为1比5")
    .addRecipeTooltip("2.盐消耗量等于水消耗量乘以现有盐量与现有水量的比值")
    .addRecipeTooltip("凋亡计算规则:")
    .addRecipeTooltip("1.无盐，无水，营养不足一次繁殖环境下，菌落数量强制保留为1")
    .addRecipeTooltip("2.有盐环境下，盐浓度偏离最优值越大，菌落数量越多，凋亡比例越高")
    .addRecipeTooltip("3.凋亡比例上限为99%，凋亡后菌落数量保留整数，且最低为1")
    .addRecipeTooltip("复制计算规则:")
    .addRecipeTooltip("1.盐浓度偏离最优值越小，复制概率越高，偏离值越大，复制概率越低")
    .addRecipeTooltip("2.复制触发后，菌落数量乘以2，且上限为32000")
    .addRecipeTooltip("核心规则：菌落数量与凋亡剧烈程度正相关丨菌落数量最低保留1")
	.setThreadName("培养仓")
    .build();
}

// ===================== 注册生物 =====================
registerBioGain("001", 1.0f, "木醋杆菌", 42.0f);      // 木醋杆菌：配方ID1，特征值1.0f，最优盐浓度42%
registerBioGain("002", 2.0f, "枯草芽孢杆菌", 34.0f);  // 枯草芽孢杆菌：配方ID2，特征值2.0f，最优盐浓度34%
registerBioGain("003", 3.0f, "谷氨酸棒状杆菌", 25.0f);  // 谷氨酸棒状杆菌：配方ID3，特征值3.0f，最优盐浓度25%
registerBioGain("004", 4.0f, "产碱杆菌", 50.0f);      // 产碱杆菌：配方ID4，特征值4.0f，最优盐浓度50%
registerBioGain("005", 5.0f, "黑曲霉菌", 62.0f);      // 产碱杆菌：配方ID5，特征值5.0f，最优盐浓度62%
// ===================== 发酵配方 =====================

//
RecipeBuilder.newBuilder("microbe_box_make1", "microbe_box",32000)
    .addEnergyPerTickInput(300000)
    .addItemInput(<ore:sugar>*16)
    .addItemInput(<immersiveengineering:material:24>*2)
    .addItemInput(<contenttweaker:apatite_dust>*2)
    .addFluidOutput(<liquid:cellulose_liquids>*1440)
	
	.addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
		
        val remainBio = isNull(map["BioAmount"]) ? 1.0f : map["BioAmount"].asFloat();
        val speedBio = 1.0f / remainBio;
        
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedBio , 1, false).build());
    })
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val MicroTypeAmount = isNull(map["MicroTypeAmount"]) ? 0.0f : map["MicroTypeAmount"].asFloat();
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装接种菌落，无法输入！"); 
            return;
        }
	
        if (MicroTypeAmount != 1.0f) {
            event.setFailed("接种菌落不对应此发酵配方！"); 
            return;
        }
		

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种木醋杆菌,木醋杆菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();

//
RecipeBuilder.newBuilder("microbe_box_make2_1", "microbe_box",32000)
    .addEnergyPerTickInput(300000)
    .addItemInput(<harvestcraft:beanitem>*16)
    .addItemInput(<immersiveengineering:material:24>*2)
	.addItemInput(<ore:dustWheat>*4)
    .addFluidOutput(<liquid:amylase_liquids>*1440)
	
	.addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
		
        val remainBio = isNull(map["BioAmount"]) ? 1.0f : map["BioAmount"].asFloat();
        val speedBio = 1.0f / remainBio;
        
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedBio , 1, false).build());
    })
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val MicroTypeAmount = isNull(map["MicroTypeAmount"]) ? 0.0f : map["MicroTypeAmount"].asFloat();
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装接种菌落，无法输入！"); 
            return;
        }
	
        if (MicroTypeAmount != 2.0f) {
            event.setFailed("接种菌落不对应此发酵配方！"); 
            return;
        }
		

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种枯草芽孢杆菌,枯草芽孢杆菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();

//
RecipeBuilder.newBuilder("microbe_box_make2_2", "microbe_box",32000)
    .addEnergyPerTickInput(300000)
    .addItemInput(<harvestcraft:beanitem>*16)
    .addItemInput(<immersiveengineering:material:24>*2)
	.addItemInput(<stlpigmod:peptone>*2)
    .addFluidOutput(<liquid:protease_liquids>*1440)
	
	.addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
		
        val remainBio = isNull(map["BioAmount"]) ? 1.0f : map["BioAmount"].asFloat();
        val speedBio = 1.0f / remainBio;
        
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedBio , 1, false).build());
    })
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val MicroTypeAmount = isNull(map["MicroTypeAmount"]) ? 0.0f : map["MicroTypeAmount"].asFloat();
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装接种菌落，无法输入！"); 
            return;
        }
	
        if (MicroTypeAmount != 2.0f) {
            event.setFailed("接种菌落不对应此发酵配方！"); 
            return;
        }
		

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种枯草芽孢杆菌,枯草芽孢杆菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();
		
//
RecipeBuilder.newBuilder("microbe_box_make2_3", "microbe_box",32000)
    .addEnergyPerTickInput(300000)
    .addItemInput(<harvestcraft:beanitem>*16)
    .addItemInput(<immersiveengineering:material:24>*2)
	.addItemInput(<contenttweaker:bio_fiber>*1)
    .addFluidOutput(<liquid:cellulase_liquids>*1440)
	
	.addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
		
        val remainBio = isNull(map["BioAmount"]) ? 1.0f : map["BioAmount"].asFloat();
        val speedBio = 1.0f / remainBio;
        
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedBio , 1, false).build());
    })
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val MicroTypeAmount = isNull(map["MicroTypeAmount"]) ? 0.0f : map["MicroTypeAmount"].asFloat();
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装接种菌落，无法输入！"); 
            return;
        }
	
        if (MicroTypeAmount != 2.0f) {
            event.setFailed("接种菌落不对应此发酵配方！"); 
            return;
        }
		

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种枯草芽孢杆菌,枯草芽孢杆菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();
		
//
RecipeBuilder.newBuilder("microbe_box_make3", "microbe_box",32000)
    .addEnergyPerTickInput(300000)
    .addItemInput(<ore:sugar>*16)
    .addItemInput(<immersiveengineering:material:24>*2)
    .addItemInput(<ic2:crop_res:2>*1)
    .addFluidOutput(<liquid:glutamic_acid>*1440)
	
	.addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
		
        val remainBio = isNull(map["BioAmount"]) ? 1.0f : map["BioAmount"].asFloat();
        val speedBio = 1.0f / remainBio;
        
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedBio , 1, false).build());
    })
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val MicroTypeAmount = isNull(map["MicroTypeAmount"]) ? 0.0f : map["MicroTypeAmount"].asFloat();
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装接种菌落，无法输入！"); 
            return;
        }
	
        if (MicroTypeAmount != 3.0f) {
            event.setFailed("接种菌落不对应此发酵配方！"); 
            return;
        }
		

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种谷氨酸棒状杆菌,谷氨酸棒状杆菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();
		
//
RecipeBuilder.newBuilder("microbe_box_make4", "microbe_box",32000)
    .addEnergyPerTickInput(300000)
    .addItemInput(<ore:cropLemon>*4)
    .addItemInput(<cyberware:tough_as_nails_upgrades:1>*2)
    .addItemInput(<immersiveengineering:material:24>*1)
    .addFluidOutput(<liquid:pha_liquids>*1440)
	
	.addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
		
        val remainBio = isNull(map["BioAmount"]) ? 1.0f : map["BioAmount"].asFloat();
        val speedBio = 1.0f / remainBio;
        
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedBio , 1, false).build());
    })
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val MicroTypeAmount = isNull(map["MicroTypeAmount"]) ? 0.0f : map["MicroTypeAmount"].asFloat();
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装接种菌落，无法输入！"); 
            return;
        }
	
        if (MicroTypeAmount != 4.0f) {
            event.setFailed("接种菌落不对应此发酵配方！"); 
            return;
        }
		

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种产碱杆菌,产碱杆菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();
		
//
RecipeBuilder.newBuilder("microbe_box_make5", "microbe_box",32000)
    .addEnergyPerTickInput(300000)
    .addItemInput(<ore:cropCorn>*4)
    .addItemInput(<cyberware:tough_as_nails_upgrades:1>*2)
    .addItemInput(<immersiveengineering:material:24>*1)
    .addFluidOutput(<liquid:glycine_oxidase>*1440)
	
	.addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
		
        val remainBio = isNull(map["BioAmount"]) ? 1.0f : map["BioAmount"].asFloat();
        val speedBio = 1.0f / remainBio;
        
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedBio , 1, false).build());
    })
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val MicroTypeAmount = isNull(map["MicroTypeAmount"]) ? 0.0f : map["MicroTypeAmount"].asFloat();
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装接种菌落，无法输入！"); 
            return;
        }
	
        if (MicroTypeAmount != 5.0f) {
            event.setFailed("接种菌落不对应此发酵配方！"); 
            return;
        }
		

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种黑曲霉菌,黑曲霉菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();