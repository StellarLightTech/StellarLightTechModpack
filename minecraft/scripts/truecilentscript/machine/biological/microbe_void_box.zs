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

import crafttweaker.block.IBlock;


//范围判定函数
    function pd(ctrl as IMachineController,block as IBlock,pdfw1 as int[],pdfw2 as int[],tag as IData = null) as bool{
        val data = ctrl.customData;
        val pos = ctrl.pos;
        val map = data.asMap();
        val world = ctrl.world;
        if (!isNull(map["ycpos"])){
            val ycpos = map["ycpos"].asIntArray();
            val x = ycpos[0];
            val y = ycpos[1];
            val z = ycpos[2];
            val blockstate = world.getBlock(IBlockPos.create(x,y,z));
            if (blockstate.definition.id == block.definition.id && blockstate.meta == block.meta){
                if (!isNull(tag)){
                    if (!isNull(blockstate.data) && (blockstate.data has tag)){
                        return true;
                    } else {ctrl.customData = (data - ({ycpos : [0,0,0]} as IData));}
                } else {
                    return true;
                }
            } else {ctrl.customData = (data - ({ycpos : [0,0,0]} as IData));}
        }
        var pdjg as bool = false;
        for x in (pos.x + pdfw1[0]) to (pos.x + pdfw2[0] + 1){
            for y in Math.clamp((pos.y + pdfw1[1]),0,255) to (Math.clamp((pos.y + pdfw2[1]),0,255) + 1){
                for z in (pos.z + pdfw1[2]) to (pos.z + pdfw2[2] + 1){
                    val blockstate = world.getBlock(IBlockPos.create(x,y,z));
                    if (blockstate.definition.id == block.definition.id && blockstate.meta == block.meta){
                        if (!isNull(tag)){
                            if (!isNull(blockstate.data)){pdjg = (blockstate.data has tag);}
                        } else {
                            pdjg = true;
                        }
                    }
                    if (pdjg){ctrl.customData = (data + ({ ycpos : [x,y,z] } as IData));break;}}
                if (pdjg){break;}}
            if (pdjg){break;}}
        return pdjg;
    }
function getBlocksInPattern(item as IItemStack,poss as IBlockPos[],ctrl as IMachineController) as int {
    var value = 0;
    for posc in poss {
        val world = ctrl.world;
        val pos = ctrl.pos.add(posc.x,posc.y,posc.z);
        if (world.getBlock(pos).definition.id == item.asBlock().definition.id){
            value += 1;
        }
    }
    return value;
}


//
MachineModifier.setMaxThreads("microbe_void_box",0);

//
val MicroInputThreadName = "接种超净间";
val MicroInputThread = FactoryRecipeThread.createCoreThread(MicroInputThreadName);
MachineModifier.addCoreThread("microbe_void_box", MicroInputThread);

//
val WaterThreadName = "蒸馏水输入仓";
val WaterThread = FactoryRecipeThread.createCoreThread(WaterThreadName);
MachineModifier.addCoreThread("microbe_void_box", WaterThread);

//
val SaltThreadName = "无机盐输入仓";
val SaltThread = FactoryRecipeThread.createCoreThread(SaltThreadName);
MachineModifier.addCoreThread("microbe_void_box", SaltThread);

//
val SaltHighThreadName = "高速无机盐输入仓";
val SaltHighThread = FactoryRecipeThread.createCoreThread(SaltHighThreadName);
MachineModifier.addCoreThread("microbe_void_box", SaltHighThread);

//
val NvThreadName = "虚素输入仓";
val NvThread = FactoryRecipeThread.createCoreThread(NvThreadName);
MachineModifier.addCoreThread("microbe_void_box", NvThread);

//
val NvHighThreadName = "高速虚素输入仓";
val NvHighThread = FactoryRecipeThread.createCoreThread(NvHighThreadName);
MachineModifier.addCoreThread("microbe_void_box", NvHighThread);

//
val MatterThreadName = "营养物质输入仓";
val MatterThread = FactoryRecipeThread.createCoreThread(MatterThreadName);
MachineModifier.addCoreThread("microbe_void_box", MatterThread);

//
val CultivateThreadName = "培养仓";
val CultivateThread = FactoryRecipeThread.createCoreThread(CultivateThreadName);
MachineModifier.addCoreThread("microbe_void_box", CultivateThread);

//
val CraftThreadName = "发酵仓";
val CraftThread = FactoryRecipeThread.createCoreThread(CraftThreadName);
MachineModifier.addCoreThread("microbe_void_box", CraftThread);

//
val CheckThreadName = "力场检测装置";
val CheckThread = FactoryRecipeThread.createCoreThread(CheckThreadName);
MachineModifier.addCoreThread("microbe_void_box", CheckThread);


MMEvents.onControllerGUIRender("microbe_void_box", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
	
    val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
    val MicroTypeAmount = isNull(map["MicroTypeAmount"]) ? 0.0f : map["MicroTypeAmount"].asFloat();
    val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
    val remainWater = isNull(map["WaterAmount"]) ? 0.0f : map["WaterAmount"].asFloat();
    val remainSalt = isNull(map["SaltAmount"]) ? 0.0f : map["SaltAmount"].asFloat();
    val remainNv = isNull(map["NvAmount"]) ? 0.0f : map["NvAmount"].asFloat();
    val remainMatter = isNull(map["MatterAmount"]) ? 0.0f : map["MatterAmount"].asFloat();
    val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
	
    val remainSaltWater = (((remainSalt) / (remainWater + remainSalt)) * 100);
    val remainNvWater = (((remainNv) / (remainWater + remainNv)) * 100);
	
    val MainName = isNull(map["MainName"]) ? "无" : map["MainName"].asString();


    var info as string[] = [
        "§a<♦><♦><♦> 虚无微生物培养仓 <♦><♦><♦>",
        "§f接种菌落后才可进行培养操作",
        "§9接种状态：§b" + remainHasMain + "§3(1.0代表已接种微生物)",	
        "§9接种菌落：§b" + MainName,
        "§9力场状态：§b" + remainHole + "§3(范围内黑洞力场数量，需最少1.0)", // 正常显示统计结果
        "§9菌落数量：§b" + remainBio + "CFU§3/64000CFU" ,
        "§9营养物质：§b" + remainMatter + "§3/50000000",
        "§9蒸馏水含量：§b" + remainWater + "§3/50000000" ,
        "§9无机盐含量：§b" + remainSalt + "§3/50000000" ,
		"§9虚素含量：§b" + remainNv + "§3/50000000" ,
        "§9无机盐浓度：§b" + remainSaltWater + "§3%" ,
        "§9虚素浓度：§b" + remainNvWater + "§3%" ,

    ];

    // 【修复3】调整判断顺序：先判断黑洞力场，再判断菌落数量（逻辑更合理，避免无效提示）
    if (remainHole < 1.0f) { 
        info += "§c 附近没黑洞力场，无法运行！";
    } else if (remainHasMain >= 1.0f && remainBio < 20.0f) { 
        info += "§c 当前菌落数量过少！";
    } else if (remainHasMain < 1.0f) { 
        info += "§c 未接种菌落，无法培养！";
    }

    event.extraInfo = info;
});
		
		
// ===================== 力场检测 =====================
//
RecipeBuilder.newBuilder("microbe_void_box_check", "microbe_void_box",400)
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
        val world = ctrl.world;
        val pos = ctrl.pos;
        val targetBlock = <blockstate:stellarlight:darkhole>.block;
        val dhfw1 as int[] = [-16, -16, -16];
        val dhfw2 as int[] = [16, 16, 16];

        var HoleNum = 0.0f; 
        if (!isNull(targetBlock)) {
            for x in (pos.x + dhfw1[0]) to (pos.x + dhfw2[0]) + 1 {
                for y in Math.clamp((pos.y + dhfw1[1]), 0, 255) to Math.clamp((pos.y + dhfw2[1]), 0, 255) + 1 {
                    for z in (pos.z + dhfw1[2]) to (pos.z + dhfw2[2]) + 1 {
                        val blockPos = IBlockPos.create(x, y, z);
                        val blockstate = world.getBlock(blockPos);
                        if (blockstate.definition.id == targetBlock.definition.id) {
                            HoleNum += 1.0f; 
                        }
                    }
                }
            }
        } 

        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        val newHole = HoleNum;
        map["HoleAmount"] = newHole; 
        ctrl.customData = data;      
    }) 
	
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("检测附近的黑洞力场中...");
    })
    .addRecipeTooltip("力场检测装置运行。")
    .addRecipeTooltip("每个周期检测仪器以控制器为中心的")
    .addRecipeTooltip("32m为棱长的立方体内黑洞力场数量")
    .setThreadName("力场检测装置")
    .build();

// ===================== 下一部分 =====================
//
function registerMainRecipe(recipeIdSuffix as string, MainItem as IItemStack, MainTemp as float, MainName as string) {
    RecipeBuilder.newBuilder("microbe_void_boxring_" + recipeIdSuffix, "microbe_void_box",100)
        .addItemInput(MainItem * 64)
        .addItemInput(MainItem * 32)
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
			
            val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
            if (remainHole < 1.0f) {
                event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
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
registerMainRecipe("001", <contenttweaker:precasia_sclerotinia>, 1.0f, "传说核盘菌");
registerMainRecipe("002", <contenttweaker:deeplands_sclerotinia>, 2.0f, "深层核盘菌");
registerMainRecipe("003", <contenttweaker:haven_sclerotinia>, 3.0f, "天堂核盘菌");
registerMainRecipe("004", <contenttweaker:dustopia_dystopia>, 4.0f, "异位敌托邦菌");
registerMainRecipe("005", <contenttweaker:candyland_saccharin_bacteria>, 5.0f, "糖果甜蜜素菌");
registerMainRecipe("006", <contenttweaker:abyss_compressed_yeast>, 6.0f, "深渊压缩酵母菌");
registerMainRecipe("007", <contenttweaker:crystevia_blue_aspergillus>, 7.0f, "晶体蓝曲酶");
registerMainRecipe("008", <contenttweaker:creeponia_nitrifying_bacteria>, 8.0f, "蠕变硝化菌");
registerMainRecipe("009", <contenttweaker:precasia_bacillus>, 9.0f, "传说芽孢杆菌");
registerMainRecipe("010", <contenttweaker:haven_ascension_fungus>, 10.0f, "天堂飞升菌");
registerMainRecipe("011", <contenttweaker:borean_coral_fungus>, 11.0f, "暴风珊瑚菌");
registerMainRecipe("012", <contenttweaker:lunalus_lunar_mycelium>, 12.0f, "月球玄月菌");
// ===================== 蒸馏水输入 =====================

// 
RecipeBuilder.newBuilder("microbe_void_boxwater", "microbe_void_box",1)
    .addEnergyPerTickInput(3000000)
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
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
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
RecipeBuilder.newBuilder("microbe_void_boxsalt", "microbe_void_box",1)
    .addEnergyPerTickInput(3000000)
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
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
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
RecipeBuilder.newBuilder("microbe_void_boxsalthigh", "microbe_void_box",1)
    .addEnergyPerTickInput(3000000)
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
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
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
	
// ===================== 虚素输入 =====================

// 
RecipeBuilder.newBuilder("microbe_void_boxnv", "microbe_void_box",1)
    .addEnergyPerTickInput(3000000)
    .addItemInput(<contenttweaker:neverium_dust>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainNv = isNull(map["NvAmount"]) ? 0.0f : map["NvAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装接种菌落，无法输入！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }
		
        if (remainNv >= 50000000.0f ) {
            event.setFailed("盐分已到达虚素上限！");
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("注入虚素中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        // 新增：补全控制器和map上下文
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        


        val remainNv = isNull(map["NvAmount"]) ? 0.0f : map["NvAmount"].asFloat(); 

        val newNv = Math.min(remainNv + 1000.0f, 50000000.0f);
		

        map["NvAmount"] = newNv;
        ctrl.customData = data;
    })
	
    .addRecipeTooltip("虚素输入仓运行。")
    .addRecipeTooltip("增加培养仓100.0虚素含量。")
    .setThreadName("虚素输入仓")
    .build();

// 
RecipeBuilder.newBuilder("microbe_void_boxnvhigh", "microbe_void_box",1)
    .addEnergyPerTickInput(3000000)
    .addItemInput(<contenttweaker:neverium_dust>*10)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainNv = isNull(map["NvAmount"]) ? 0.0f : map["NvAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装接种菌落，无法输入！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }
		
        if (remainNv >= 50000000.0f ) {
            event.setFailed("虚素已到达培养仓上限！");
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("注入虚素中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        // 新增：补全控制器和map上下文
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        


        val remainNv = isNull(map["NvAmount"]) ? 0.0f : map["NvAmount"].asFloat(); 

        val newNv = Math.min(remainNv + 1000.0f, 50000000.0f);
		

        map["NvAmount"] = newNv;
        ctrl.customData = data;
    })
	
    .addRecipeTooltip("高速虚素输入仓运行。")
    .addRecipeTooltip("增加培养仓1000.0虚素含量。")
    .setThreadName("高速虚素输入仓")
    .build();
	
// ===================== 营养物质输入 ====================

//
function registerEatRecipe(recipeIdSuffix as string, EatMatter as IItemStack, EatTemp as float, EatName as string) {
    RecipeBuilder.newBuilder("microbe_void_boxmatter_" + recipeIdSuffix, "microbe_void_box",5)
    .addEnergyPerTickInput(3000000)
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
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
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
// 1. 消耗营养物质（remainMatter）、菌落基数（remainBio）、水、盐、Nv虚素
// 2. 盐机制/Nv机制：完全独立、逻辑一致，各自计算凋亡/复制概率，取值可单独配置
// 3. 最优浓度无凋亡，偏离越远凋亡越多（最少剩1）；最优浓度100%复制，偏离越远概率越低
// 4. 复制后菌落数×2，上限32000；盐/Nv消耗规则完全一致，独立计算
// 注册微生物繁衍配方（参考registerEatRecipe格式）
// recipeId 配方ID（字符串，如"5"）
// microType 微生物特征值（浮点数，如5.0f）
// bioName 微生物名字（字符串，如"异位敌托邦菌"）
// optimalSaltCon 最优盐浓度（浮点数，如62.0f）
// optimalNvCon 最优Nv虚素浓度（浮点数，如70.0f）

function registerBioGain(recipeId as string, microType as float, bioName as string, optimalSaltCon as float, optimalNvCon as float) {
    RecipeBuilder.newBuilder("microbe_void_box_reproduce_" + recipeId, "microbe_void_box", 200)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 读取核心参数（Nv替换Void，新增remainNv）
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val MicroTypeAmount = isNull(map["MicroTypeAmount"]) ? 0.0f : map["MicroTypeAmount"].asFloat();
        val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val remainMatter = isNull(map["MatterAmount"]) ? 0.0f : map["MatterAmount"].asFloat();
        val remainWater = isNull(map["WaterAmount"]) ? 0.0f : map["WaterAmount"].asFloat();
        val remainSalt = isNull(map["SaltAmount"]) ? 0.0f : map["SaltAmount"].asFloat();
        val remainNv = isNull(map["NvAmount"]) ? 0.0f : map["NvAmount"].asFloat(); // 替换Void → Nv，读取Nv虚素量

		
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
		
        // 4. 无力场校检
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })
    // 过程状态提示（保留原有）
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo(bioName + "正在繁衍中...");
	})
    // 完成逻辑（核心：盐/Nv完全独立计算偏差，无耦合）
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;
        
        // 读取当前参数（Nv替换Void，全量保留原有参数）
        val remainBio = isNull(map["BioAmount"]) ? 1.0f : map["BioAmount"].asFloat();
        val remainMatter = isNull(map["MatterAmount"]) ? 0.0f : map["MatterAmount"].asFloat();
        val remainWater = isNull(map["WaterAmount"]) ? 0.0f : map["WaterAmount"].asFloat();
        val remainSalt = isNull(map["SaltAmount"]) ? 0.0f : map["SaltAmount"].asFloat();
        val remainNv = isNull(map["NvAmount"]) ? 0.0f : map["NvAmount"].asFloat(); // 替换Void → Nv

        // 盐机制：原有逻辑完全保留，独立计算浓度+偏差（无任何修改）
        val remainSaltWater = (remainWater + remainSalt) <= 0 ? 0.0f : ((remainSalt) / (remainWater + remainSalt)) * 100;
        val saltDeviation = Math.abs(remainSaltWater - optimalSaltCon); // 盐独立偏差值

        // Nv机制：与盐逻辑1:1复刻，仅命名替换（Nv替换Void），独立计算浓度+偏差
        val remainNvWater = (remainWater + remainNv) <= 0 ? 0.0f : ((remainNv) / (remainWater + remainNv)) * 100;
        val nvDeviation = Math.abs(remainNvWater - optimalNvCon); // Nv独立偏差值，与盐无耦合

        var afterApoptosisBio = remainBio;
        // 1. 无水：强制凋亡到只剩1（原有逻辑）
        if (remainWater <= 0.0f) {
            afterApoptosisBio = 1.0f;
        } 
		
        // 2. 营养不足：强制凋亡到只剩1（原有逻辑）
        if (remainMatter <= remainBio * 2.0f) {
            afterApoptosisBio = 1.0f;
        } 
		
        // 3. 无盐 OR 无Nv：任一缺失强制凋亡到1（Nv替换Void，核心约束）
        if (remainSalt <= 0.0f || remainNv <= 0.0f) {
            afterApoptosisBio = 1.0f;
        } 
        // 4. 盐+Nv均存在：盐/Nv各自计算凋亡率，取更严苛结果（凋亡率更高者）
        else {
            // 盐机制凋亡率计算：原有逻辑完全保留，使用盐独立偏差值
            val saltKBaseline = 0.001f;
            val saltKScale = 0.000005f;
            val saltK = saltKBaseline + (saltKScale * remainBio);
            val saltFinalK = Math.clamp(saltK, 0.001f, 0.2f);
            val saltX = -saltFinalK * saltDeviation;
            val saltCoshX = Math.cosh(saltX);
            val saltSinhX = Math.sinh(saltX);
            val saltExpX = saltCoshX + saltSinhX;
            val saltApoptosisRate = Math.clamp(1.0f - saltExpX, 0.0f, 0.99f);

            // Nv机制凋亡率计算：与盐1:1复刻，使用Nv独立偏差值（参数与盐完全一致，仅用nvDeviation）
            val nvKBaseline = 0.001f;
            val nvKScale = 0.000005f;
            val nvK = nvKBaseline + (nvKScale * remainBio);
            val nvFinalK = Math.clamp(nvK, 0.001f, 0.2f);
            val nvX = -nvFinalK * nvDeviation;
            val nvCoshX = Math.cosh(nvX);
            val nvSinhX = Math.sinh(nvX);
            val nvExpX = nvCoshX + nvSinhX;
            val nvApoptosisRate = Math.clamp(1.0f - nvExpX, 0.0f, 0.99f);

            // 取盐/Nv中更高的凋亡率（更严苛，任一机制偏离大则凋亡更多）
            val finalApoptosisRate = Math.max(saltApoptosisRate, nvApoptosisRate);
            
            // 计算凋亡后数量（强制最少剩1，原有兜底逻辑）
            val apoptosisCount = remainBio * finalApoptosisRate;
            afterApoptosisBio = remainBio - apoptosisCount;
            afterApoptosisBio = Math.max(afterApoptosisBio, 1.0f);
        }

        afterApoptosisBio = Math.round(afterApoptosisBio); // 四舍五入取整
        afterApoptosisBio = Math.max(afterApoptosisBio, 1.0f); // 兜底：最低保留1
		
        // 5. 复制逻辑：盐/Nv各自计算复制概率，取更低的概率（更严苛，任一机制偏离大则复制更难）
        val saltReproduceProb = Math.max(1.0f - (saltDeviation / 50.0f), 0.0f); // 盐独立复制概率
        val nvReproduceProb = Math.max(1.0f - (nvDeviation / 50.0f), 0.0f);     // Nv独立复制概率
        val finalReproduceProb = Math.min(saltReproduceProb, nvReproduceProb);  // 取更低概率，双机制管控
        if (random.nextFloat() <= finalReproduceProb) {
            afterApoptosisBio = Math.min(afterApoptosisBio * 2.0f, 64000.0f);
        }
        val afterReproduceBio = afterApoptosisBio;

        // 6. 消耗计算：盐/Nv完全独立，规则与盐原有逻辑1:1，无耦合
        val needMatter = remainBio * 2.0f; // 营养消耗=菌落数×2（原有）
        val needWater = remainBio * 5.0f;  // 水消耗=菌落数×5（原有）
        
        // 盐消耗：原有逻辑完全保留，独立计算
        var saltConsume = 0.0f;
        if (remainSalt > 0.0f && remainWater > 0.0f) {
            val saltToWaterRatio = remainSalt / remainWater;
            saltConsume = needWater * saltToWaterRatio;
        }
        saltConsume = Math.clamp(saltConsume, 0.0f, remainSalt); // 非负+不超现有量

        // Nv消耗：与盐规则1:1复刻，独立计算（仅命名替换，无逻辑修改）
        var nvConsume = 0.0f;
        if (remainNv > 0.0f && remainWater > 0.0f) {
            val nvToWaterRatio = remainNv / remainWater;
            nvConsume = needWater * nvToWaterRatio;
        }
        nvConsume = Math.clamp(nvConsume, 0.0f, remainNv); // 非负+不超现有量

        // 7. 计算新数值：保证≥0，新增Nv更新值
        val newMatter = Math.max(remainMatter - needMatter, 0.0f);
        val newWater = Math.max(remainWater - needWater, 0.0f);
        val newSalt = Math.max(remainSalt - saltConsume, 0.0f);
        val newNv = Math.max(remainNv - nvConsume, 0.0f); // Nv替换Void，更新后虚素量

        // 8. 更新控制器数据：Nv替换Void，形成盐/Nv独立数据闭环
        map["BioAmount"] = afterReproduceBio;
        map["MatterAmount"] = newMatter;
        map["WaterAmount"] = newWater;
        map["SaltAmount"] = newSalt;
        map["NvAmount"] = newNv; // 替换VoidAmount → NvAmount，持久化Nv数据
        ctrl.customData = data;
    })
    // 配方提示：更新为Nv虚素，标注盐/Nv独立取值，规则一一对应
    .addRecipeTooltip(bioName + "培养配方")
    .addRecipeTooltip("最优盐浓度 " + optimalSaltCon + "% | 最优虚素浓度 " + optimalNvCon + "%")
    .addRecipeTooltip("消耗计算规则:")
    .addRecipeTooltip("1.菌落数量与营养消耗比例为1比1 菌落数量与水消耗比例为1比5")
    .addRecipeTooltip("2.盐消耗量等于水消耗量乘以现有盐量与现有水量的比值")
    .addRecipeTooltip("3.虚素消耗量等于水消耗量乘以现有盐量与现有水量的比值")
    .addRecipeTooltip("凋亡计算规则:")
    .addRecipeTooltip("1.无盐，无虚素，无水，营养不足一次繁殖环境下，菌落数量强制保留为1")
    .addRecipeTooltip("2.有盐环境下，盐浓度偏离最优值越大，菌落数量越多，凋亡比例越高")
    .addRecipeTooltip("3.有虚素环境下，盐浓度偏离最优值越大，菌落数量越多，凋亡比例越高")
    .addRecipeTooltip("4.凋亡比例取盐和虚素偏离最大者且上限为99%，凋亡后菌落数量保留整数，且最低为1")
    .addRecipeTooltip("复制计算规则:")
    .addRecipeTooltip("1.盐浓度偏离最优值越小，复制概率越高，偏离值越大，复制概率越低")
    .addRecipeTooltip("2.虚素浓度偏离最优值越小，复制概率越高，偏离值越大，复制概率越低")
    .addRecipeTooltip("3.复制触发后，菌落数量乘以2，且上限为32000")
    .addRecipeTooltip("核心规则：菌落数量与凋亡剧烈程度正相关丨菌落数量最低保留1")
	.setThreadName("培养仓")
    .build();
}

// ===================== 注册生物 =====================
registerBioGain("001", 1.0f, "传说核盘菌", 28.0f, 37.0f);      // 传说核盘菌：配方ID1，特征值1.0f，最优盐浓度28%，最优虚素浓度37%
registerBioGain("002", 2.0f, "深层核盘菌", 29.0f, 34.0f);      // 深层核盘菌：配方ID2，特征值2.0f，最优盐浓度29%，最优虚素浓度34%
registerBioGain("003", 3.0f, "天堂核盘菌", 32.0f, 36.0f);      // 天堂核盘菌：配方ID3，特征值3.0f，最优盐浓度32%，最优虚素浓度36%
registerBioGain("004", 4.0f, "异位敌托邦菌", 66.0f, 50.0f);      // 异位敌托邦菌：配方ID4，特征值4.0f，最优盐浓度66%，最优虚素浓度50%
registerBioGain("005", 5.0f, "糖果甜蜜素菌", 62.0f, 30.0f);      // 糖果甜蜜素菌：配方ID5，特征值5.0f，最优盐浓度62%，最优虚素浓度30%
registerBioGain("006", 6.0f, "深渊压缩酵母菌", 25.0f, 72.0f);      // 深渊压缩酵母菌：配方ID6，特征值6.0f，最优盐浓度25%，最优虚素浓度72%
registerBioGain("007", 7.0f, "晶体蓝曲酶", 29.0f, 66.0f);      // 晶体蓝曲酶：配方ID7，特征值7.0f，最优盐浓度29%，最优虚素浓度66%
registerBioGain("008", 8.0f, "蠕变硝化菌", 75.0f, 20.0f);      // 蠕变硝化菌：配方ID8，特征值8.0f，最优盐浓度75%，最优虚素浓度20%
registerBioGain("009", 9.0f, "传说芽孢杆菌", 34.0f, 12.0f);      // 传说芽孢杆菌：配方ID9，特征值9.0f，最优盐浓度34%，最优虚素浓度12%
registerBioGain("010", 10.0f, "天堂飞升菌", 22.0f, 65.0f);      // 天堂飞升菌：配方ID10，特征值10.0f，最优盐浓度22%，最优虚素浓度65%
registerBioGain("011", 11.0f, "暴风珊瑚菌", 48.0f, 24.0f);      // 暴风珊瑚菌：配方ID11，特征值11.0f，最优盐浓度48%，最优虚素浓度24%
registerBioGain("012", 12.0f, "月球玄月菌", 70.0f, 43.0f);      // 月球玄月菌：配方ID12，特征值12.0f，最优盐浓度70%，最优虚素浓度43%
// ===================== 发酵配方 =====================

//
RecipeBuilder.newBuilder("microbe_void_box_make1", "microbe_void_box",64000)
    .addEnergyPerTickInput(800000000)
    .addItemInput(<ore:precasianBone>*4)
    .addItemInput(<stlpigmod:zero_dust>*4)
    .addItemInput(<immersiveengineering:material:24>*8)
    .addFluidOutput(<liquid:nv_alaninase>*1440)
	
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
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种传说核盘菌,传说核盘菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();
		
//
RecipeBuilder.newBuilder("microbe_void_box_make2", "microbe_void_box",64000)
    .addEnergyPerTickInput(800000000)
    .addItemInput(<aoa3:skeletal_ingot>*4)
    .addItemInput(<stlpigmod:zero_dust>*4)
    .addItemInput(<immersiveengineering:material:24>*8)
    .addFluidOutput(<liquid:nv_caspases>*1440)
	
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
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种传说核盘菌,传说核盘菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();
		
//
RecipeBuilder.newBuilder("microbe_void_box_make3", "microbe_void_box",64000)
    .addEnergyPerTickInput(800000000)
    .addItemInput(<aoa3:deep_crystal>*4)
    .addItemInput(<stlpigmod:zero_dust>*4)
    .addItemInput(<immersiveengineering:material:24>*8)
    .addFluidOutput(<liquid:nv_glutamate>*1440)
	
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
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种深层核盘菌,深层核盘菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();
		
//
RecipeBuilder.newBuilder("microbe_void_box_make4", "microbe_void_box",64000)
    .addEnergyPerTickInput(800000000)
    .addItemInput(<aoa3:deep_case>*4)
    .addItemInput(<stlpigmod:zero_dust>*4)
    .addItemInput(<immersiveengineering:material:24>*8)
    .addFluidOutput(<liquid:nv_prolinase>*1440)
	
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
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种深层核盘菌,深层核盘菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();
		
//
RecipeBuilder.newBuilder("microbe_void_box_make5", "microbe_void_box",64000)
    .addEnergyPerTickInput(800000000)
    .addItemInput(<aoa3:crystallanium>*4)
    .addItemInput(<stlpigmod:zero_dust>*4)
    .addItemInput(<immersiveengineering:material:24>*8)
    .addFluidOutput(<liquid:nv_leucinase>*1440)
	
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
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种天堂核盘菌,天堂核盘菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();
		
//
RecipeBuilder.newBuilder("microbe_void_box_make6", "microbe_void_box",64000)
    .addEnergyPerTickInput(800000000)
    .addItemInput(<aoa3:haven_grass_plant>*4)
    .addItemInput(<stlpigmod:zero_dust>*4)
    .addItemInput(<immersiveengineering:material:24>*8)
    .addFluidOutput(<liquid:nv_valinase>*1440)
	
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
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种天堂核盘菌,天堂核盘菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();
		
//
RecipeBuilder.newBuilder("microbe_void_box_make7", "microbe_void_box",64000)
    .addEnergyPerTickInput(800000000)
    .addItemInput(<aoa3:primordial_skull>*1)
    .addItemInput(<cyberware:tough_as_nails_upgrades:1>*16)
    .addItemInput(<immersiveengineering:material:24>*20)
    .addFluidOutput(<liquid:dystopia>*1440)
	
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
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种异位敌托邦菌,异位敌托邦菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();
		
//
RecipeBuilder.newBuilder("microbe_void_box_make8", "microbe_void_box",64000)
    .addEnergyPerTickInput(800000000)
    .addItemInput(<aoa3:sour_gummy>*1)
    .addItemInput(<aoa3:candy_tube>*16)
    .addItemInput(<immersiveengineering:material:24>*20)
    .addFluidOutput(<liquid:saccharin_fluid>*1440)
	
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
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种糖果甜蜜素菌,糖果甜蜜素菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();
		
//
RecipeBuilder.newBuilder("microbe_void_box_make9", "microbe_void_box",64000)
    .addEnergyPerTickInput(800000000)
    .addItemInput(<ore:havenLeaves>*64)
    .addItemInput(<stlpigmod:peptone>*8)
    .addItemInput(<immersiveengineering:material:24>*16)
    .addFluidOutput(<liquid:ascension_mushroom_broth>*1440)
	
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
	
        if (MicroTypeAmount != 10.0f) {
            event.setFailed("接种菌落不对应此发酵配方！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种天堂飞升菌,天堂飞升菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();
		
//
RecipeBuilder.newBuilder("microbe_void_box_make10", "microbe_void_box",64000)
    .addEnergyPerTickInput(800000000)
    .addItemInput(<bigreactors:blockcyanite>*16)
    .addItemInput(<stlpigmod:peptone>*8)
    .addItemInput(<ore:aoaCrystalblock>*16)
    .addFluidOutput(<liquid:crystal_blue_essence>*1440)
	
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
	
        if (MicroTypeAmount != 7.0f) {
            event.setFailed("接种菌落不对应此发酵配方！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种晶体蓝曲酶,晶体蓝曲酶越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();
		
//
RecipeBuilder.newBuilder("microbe_void_box_make11", "microbe_void_box",64000)
    .addEnergyPerTickInput(800000000)
    .addItemInput(<ore:aoaCoral>*32)
    .addItemInput(<stlpigmod:peptone>*8)
    .addItemInput(<extraplanets:iodide_salt>*8)
    .addFluidOutput(<liquid:coral_essence>*1440)
	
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
	
        if (MicroTypeAmount != 11.0f) {
            event.setFailed("接种菌落不对应此发酵配方！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种暴风珊瑚菌,暴风珊瑚菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();
		
//
RecipeBuilder.newBuilder("microbe_void_box_make12", "microbe_void_box",64000)
    .addEnergyPerTickInput(800000000)
    .addItemInput(<ore:aoaMoonIngot>*24)
    .addItemInput(<stlpigmod:peptone>*8)
    .addItemInput(<galacticraftcore:food:4>*16)
    .addFluidOutput(<liquid:lunar_dissolution>*1440)
	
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
	
        if (MicroTypeAmount != 12.0f) {
            event.setFailed("接种菌落不对应此发酵配方！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种月球玄月菌,月球玄月菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();
		
//
RecipeBuilder.newBuilder("microbe_void_box_make13", "microbe_void_box",64000)
    .addEnergyPerTickInput(800000000)
    .addItemInput(<aoa3:tentacles>*16)
    .addItemInput(<stlpigmod:peptone>*8)
    .addItemInput(<aoa3:vein_leaves>*64)
    .addFluidOutput(<liquid:stellar_ethylene>*1440)
	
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
	
        if (MicroTypeAmount != 6.0f) {
            event.setFailed("接种菌落不对应此发酵配方！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("发酵中...");
	})


        .addRecipeTooltip("发酵仓运行。")
        .addRecipeTooltip("需接种深渊压缩酵母菌,深渊压缩酵母菌越多配方发酵越快")
        .addRecipeTooltip("发酵所需时间＝配方时间×(1.0/菌落数量)")
		.setThreadName("发酵仓")
        .build();