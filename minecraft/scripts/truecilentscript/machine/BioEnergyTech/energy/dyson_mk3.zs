#priority 5501
#loader crafttweaker reloadable

import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.block.IBlockState;
import crafttweaker.data.IData;
import crafttweaker.util.Math;
import crafttweaker.world.IBlockPos;
import crafttweaker.world.IWorld;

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
import mods.modularmachinery.Sync;

import mods.modularmachinery.MachineUpgradeHelper;
import mods.modularmachinery.MachineUpgradeBuilder;
import mods.modularmachinery.RecipeAdapterBuilder;
 
import crafttweaker.entity.IEntity;
import crafttweaker.entity.IEntityDefinition;

import crafttweaker.block.IBlock;
import crafttweaker.item.IItemDefinition;

import mods.modularmachinery.MachineStructureFormedEvent;
import mods.modularmachinery.MachineController;
import mods.modularmachinery.BlockArrayBuilder;
import mods.modularmachinery.BlockArray;
import mods.modularmachinery.MachineRegistry;
import mods.modularmachinery.MultiBlockModifierReplacement;
import mods.modularmachinery.MachineBuilder;
import mods.modularmachinery.MultiblockModifierBuilder;
import mods.modularmachinery.RecipeEvent;
import mods.modularmachinery.RecipeTickEvent;



//
MachineModifier.setMaxThreads("dyson_mk3",0);

//
val ModAThreadName = "模块导入器 #0";
val ModAThread = FactoryRecipeThread.createCoreThread(ModAThreadName);
MachineModifier.addCoreThread("dyson_mk3", ModAThread);

//
val ModBThreadName = "模块导入器 #1";
val ModBThread = FactoryRecipeThread.createCoreThread(ModBThreadName);
MachineModifier.addCoreThread("dyson_mk3", ModBThread);

//
val ModCThreadName = "模块导入器 #2";
val ModCThread = FactoryRecipeThread.createCoreThread(ModCThreadName);
MachineModifier.addCoreThread("dyson_mk3", ModCThread);

//
val ModDThreadName = "模块导入器 #3";
val ModDThread = FactoryRecipeThread.createCoreThread(ModDThreadName);
MachineModifier.addCoreThread("dyson_mk3", ModDThread);

//
val ModFinalThreadName = "模块拆除器";
val ModFinalThread = FactoryRecipeThread.createCoreThread(ModFinalThreadName);
MachineModifier.addCoreThread("dyson_mk3", ModFinalThread);

//
val CraftThreadName = "戴森球接收线程";
val CraftThread = FactoryRecipeThread.createCoreThread(CraftThreadName);
MachineModifier.addCoreThread("dyson_mk3", CraftThread);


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

MMEvents.onControllerGUIRender("dyson_mk3", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();

    // ===================== 采矿模块 =====================
    val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();
    val remainHasB = isNull(map["HasB"]) ? 0.0f : map["HasB"].asFloat();
    val remainHasC = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();
    val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
    val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
    val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
    val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
    val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

    val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();
	
    val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
    val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();

    val DysonSpeed = 2000.0f;
	
    var info as string[] = [
        "§5<♦><♦><♦> 戴森球基站 <♦><♦><♦>",
        "§f安装戴森球板",
        "§9基础产能系数：§b" + DysonSpeed,
        "§9产能类型：§bbio",
        "§9加算系数：§b" + remainPlus,
        "§9乘算系数：§b" + remainMulti,
        "§9剩余运行周期：§b" + remainTime,
        "§9模块序列：§b" + remainA + "§9丨§b" + remainB + "§9丨§b" + remainC + "§9丨§b" + remainD + "§9丨§b",
    ];

    event.extraInfo = info;
});
	

function registerModControlRecipe(
    recipeIdSuffix as string,        // 配方ID后缀
    modItem as IItemStack,       // 总控物品
    modbreakItem as IItemStack,       // 破损戴森球板
    modName as string,           // 戴森球板名称
    modID as float,               // 唯一ID
	addNum as float,             //加算系数
	mulNum as float             // 乘算系数

) {

    // ===================== 安装一号模块 =====================
    RecipeBuilder.newBuilder("dyson_mk3modA_" + recipeIdSuffix, "dyson_mk3",100)
        .addItemInput(modItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
    // ===================== 采矿模块 =====================
        val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();
        val remainHasB = isNull(map["HasB"]) ? 0.0f : map["HasB"].asFloat();
        val remainHasC = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();
        val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
        val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
        val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
        val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
        val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val remainHasFinal = isNull(map["FinalAmount"]) ? 0.0f : map["FinalAmount"].asFloat();
            if (remainHasFinal > 0.9f) {
                event.setFailed("正在拆除模块，无法投入！"); 
                return;
            }
			
			
            // 已安装则阻止
            if (remainHasA > 0.9f || remainHasB > 0.9f  || remainHasC > 0.9f || remainHasD > 0.9f) {
                event.setFailed("已安装一号模块或后续废弃模块未拆除，无法再投入！"); 
                return;
            }
			
        })
		
		
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

    // ===================== 采矿模块 =====================
        val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();
        val remainHasB = isNull(map["HasB"]) ? 0.0f : map["HasB"].asFloat();
        val remainHasC = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();
        val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
        val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
        val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
        val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
        val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();
		
            val newHasA = 1.0f;

            map["HasA"] = newHasA;
            map["TypeA"] = modID;
			
            val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
            val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();

            val NewPlus = remainPlus + addNum;
            val NewMulti = remainMulti + mulNum;
            map["PlusAmount"] = NewPlus;			
            map["MultiAmount"] = NewMulti;
			
            ctrl.customData = data; 
        })

        .addRecipeTooltip("模块装载器运行。")
        .addRecipeTooltip("仅未安装一号模块时可运作。")
        .addRecipeTooltip("模块拆除时无法安装新的模块。")
        .addRecipeTooltip("安装" + modName)
        .addRecipeTooltip("加算系数：" + addNum)
        .addRecipeTooltip("乘算系数：" + mulNum)
        .addRecipeTooltip("模块识别码：" + modID)
        .setThreadName("模块导入器 #0")
        .build();

    // ===================== 安装二号模块 =====================
    RecipeBuilder.newBuilder("dyson_mk3modB_" + recipeIdSuffix, "dyson_mk3",100)
        .addItemInput(modItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
    // ===================== 采矿模块 =====================
        val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();
        val remainHasB = isNull(map["HasB"]) ? 0.0f : map["HasB"].asFloat();
        val remainHasC = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();
        val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
        val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
        val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
        val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
        val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val remainHasFinal = isNull(map["FinalAmount"]) ? 0.0f : map["FinalAmount"].asFloat();
            if (remainHasFinal > 0.9f) {
                event.setFailed("正在拆除模块，无法投入！"); 
                return;
            }
			
            if (remainHasA < 1.0f) {
                event.setFailed("未安装一号模块，无法投入！"); 
                return;
            }
			
			
            // 已安装则阻止
            if (remainHasB > 0.9f || remainHasC > 0.9f || remainHasD > 0.9f) {
                event.setFailed("已安装二号模块或后续废弃模块未拆除，无法再投入！"); 
                return;
            }
        })
		
		
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

    // ===================== 采矿模块 =====================
        val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();
        val remainHasB = isNull(map["HasB"]) ? 0.0f : map["HasB"].asFloat();
        val remainHasC = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();
        val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
        val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
        val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
        val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
        val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();
		
            val newHasB = 1.0f;

            map["HasB"] = newHasB;
            map["TypeB"] = modID;
				
            val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
            val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();

            val NewPlus = remainPlus + addNum;
            val NewMulti = remainMulti + mulNum;
            map["PlusAmount"] = NewPlus;			
            map["MultiAmount"] = NewMulti;
			
            ctrl.customData = data; 
        })

        .addRecipeTooltip("模块装载器运行。")
        .addRecipeTooltip("仅未安装二号模块时可运作。")
        .addRecipeTooltip("模块拆除时无法安装新的模块。")
        .addRecipeTooltip("安装" + modName)
        .addRecipeTooltip("加算系数：" + addNum)
        .addRecipeTooltip("乘算系数：" + mulNum)
        .addRecipeTooltip("模块识别码：" + modID)
        .setThreadName("模块导入器 #1")
        .build();


    // ===================== 安装三号模块 =====================
    RecipeBuilder.newBuilder("dyson_mk3modC_" + recipeIdSuffix, "dyson_mk3",100)
        .addItemInput(modItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
    // ===================== 采矿模块 =====================
        val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();
        val remainHasB = isNull(map["HasB"]) ? 0.0f : map["HasB"].asFloat();
        val remainHasC = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();
        val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
        val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
        val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
        val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
        val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val remainHasFinal = isNull(map["FinalAmount"]) ? 0.0f : map["FinalAmount"].asFloat();
            if (remainHasFinal > 0.9f) {
                event.setFailed("正在拆除模块，无法投入！"); 
                return;
            }
			
            if (remainHasA < 1.0f) {
                event.setFailed("未安装一号模块，无法投入！"); 
                return;
            }
			
            if (remainHasB < 1.0f) {
                event.setFailed("未安装二号模块，无法投入！"); 
                return;
            }
			
			
            // 已安装则阻止
            if (remainHasC > 0.9f || remainHasD > 0.9f) {
                event.setFailed("已安装三号模块或后续废弃模块未拆除，无法再投入！"); 
                return;
            }
        })
		
		
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

    // ===================== 采矿模块 =====================
        val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();
        val remainHasB = isNull(map["HasB"]) ? 0.0f : map["HasB"].asFloat();
        val remainHasC = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();
        val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
        val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
        val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
        val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
        val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();
		
            val newHasC = 1.0f;

            map["HasC"] = newHasC;
            map["TypeC"] = modID;
			
            val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
            val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();

            val NewPlus = remainPlus + addNum;
            val NewMulti = remainMulti + mulNum;
            map["PlusAmount"] = NewPlus;			
            map["MultiAmount"] = NewMulti;
			
            ctrl.customData = data; 
        })

        .addRecipeTooltip("模块装载器运行。")
        .addRecipeTooltip("仅未安装三号模块时可运作。")
        .addRecipeTooltip("模块拆除时无法安装新的模块。")
        .addRecipeTooltip("安装" + modName)
        .addRecipeTooltip("加算系数：" + addNum)
        .addRecipeTooltip("乘算系数：" + mulNum)
        .addRecipeTooltip("模块识别码：" + modID)
        .setThreadName("模块导入器 #2")
        .build();
		
    // ===================== 安装四号模块 =====================
    RecipeBuilder.newBuilder("dyson_mk3modD_" + recipeIdSuffix, "dyson_mk3",100)
        .addItemInput(modItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
    // ===================== 采矿模块 =====================
        val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();
        val remainHasB = isNull(map["HasB"]) ? 0.0f : map["HasB"].asFloat();
        val remainHasC = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();
        val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
        val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
        val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
        val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
        val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val remainHasFinal = isNull(map["FinalAmount"]) ? 0.0f : map["FinalAmount"].asFloat();
            if (remainHasFinal > 0.9f) {
                event.setFailed("正在拆除模块，无法投入！"); 
                return;
            }
			
            if (remainHasA < 1.0f) {
                event.setFailed("未安装一号模块，无法投入！"); 
                return;
            }
			
            if (remainHasB < 1.0f) {
                event.setFailed("未安装二号模块，无法投入！"); 
                return;
            }
			
            if (remainHasC < 1.0f) {
                event.setFailed("未安装三号模块，无法投入！"); 
                return;
            }
			
					
            // 已安装则阻止
            if (remainHasD > 0.9f) {
                event.setFailed("已安装四号模块或后续废弃模块未拆除，无法再投入！"); 
                return;
            }
        })
		
		
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

    // ===================== 采矿模块 =====================
        val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();
        val remainHasB = isNull(map["HasB"]) ? 0.0f : map["HasB"].asFloat();
        val remainHasC = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();
        val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
        val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
        val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
        val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
        val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();
		
            val newHasD = 1.0f;

            map["HasD"] = newHasD;
            map["TypeD"] = modID;
			
            val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
            val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();

            val NewPlus = remainPlus + addNum;
            val NewMulti = remainMulti + mulNum;
            map["PlusAmount"] = NewPlus;			
            map["MultiAmount"] = NewMulti;
			
			val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();
			
			map["TimeAmount"] = 12000.0f;
		
			val remainStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();
			
			map["StartAmount"] = 1.0f;		
            ctrl.customData = data; 
        })

        .addRecipeTooltip("模块装载器运行。")
        .addRecipeTooltip("仅未安装四号模块时可运作。")
        .addRecipeTooltip("模块拆除时无法安装新的模块。")
        .addRecipeTooltip("安装" + modName)
        .addRecipeTooltip("加算系数：" + addNum)
        .addRecipeTooltip("乘算系数：" + mulNum)
        .addRecipeTooltip("模块识别码：" + modID)
        .setThreadName("模块导入器 #3")
        .build();
		
    // ——————————————— 拆除四号模块 D ———————————————
    RecipeBuilder.newBuilder("dyson_mk3mod_D_" + recipeIdSuffix, "dyson_mk3", 5)
        .addItemOutput(modbreakItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

			val remainStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();
			val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();
			
            val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
            val remainTypeD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            if (remainStart < 0.9f || remainTime > 0.0f) {
                event.setFailed("当前戴森球板仍继续运作中！");
                return;
            }
			
            if (remainHasD < 0.9f) {
                event.setFailed("未安装四号模块！");
                return;
            }
            if (remainTypeD != modID) {
                event.setFailed("模块不匹配！");
                return;
            }
        })
        .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            map["FinalAmount"] = 1.0f;
			
            val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
            val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();

            map["PlusAmount"] = 0.0f;			
            map["MultiAmount"] = 0.0f;
            ctrl.customData = data;
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            map["HasD"] = 0.0f;
            map["TypeD"] = 0.0f;

            ctrl.customData = data;
        })
        .addRecipeTooltip("逐步拆除：四号模块")
        .addRecipeTooltip("返还：" + modName)
        .addRecipeTooltip("安装中无法拆除")
        .setThreadName("模块拆除器")
        .build();
		
    // ——————————————— 拆除三号模块 C ———————————————
    RecipeBuilder.newBuilder("dyson_mk3mod_C_" + recipeIdSuffix, "dyson_mk3", 5)
        .addItemOutput(modbreakItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

			val remainStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();
			val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();
			
            val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
            val remainHasC = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();
            val remainTypeC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();

            if (remainStart < 0.9f || remainTime > 0.0f) {
                event.setFailed("当前戴森球板仍继续运作中！");
                return;
            }
            if (remainHasD > 0.9f) {
                event.setFailed("拆除四号模块中！");
                return;
            }
            if (remainHasC < 0.9f) {
                event.setFailed("未安装三号模块！");
                return;
            }
            if (remainTypeC != modID) {
                event.setFailed("模块不匹配！");
                return;
            }
        })
        .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            map["FinalAmount"] = 1.0f;
			
            val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
            val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();

            map["PlusAmount"] = 0.0f;			
            map["MultiAmount"] = 0.0f;
            ctrl.customData = data;
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            map["HasC"] = 0.0f;
            map["TypeC"] = 0.0f;

            ctrl.customData = data;
        })
        .addRecipeTooltip("逐步拆除：三号模块")
        .addRecipeTooltip("返还：" + modName)
        .addRecipeTooltip("安装中无法拆除")
        .setThreadName("模块拆除器")
        .build();
		
    // ——————————————— 拆除二号模块 B ———————————————
    RecipeBuilder.newBuilder("dyson_mk3mod_B_" + recipeIdSuffix, "dyson_mk3", 5)
        .addItemOutput(modbreakItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

			val remainStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();
			val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();
			
            val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
            val remainHasC = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();
            val remainHasB = isNull(map["HasB"]) ? 0.0f : map["HasB"].asFloat();
            val remainTypeB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();

            if (remainStart < 0.9f || remainTime > 0.0f) {
                event.setFailed("当前戴森球板仍继续运作中！");
                return;
            }
            if (remainHasD > 0.9f) {
                event.setFailed("拆除四号模块中！");
                return;
            }
            if (remainHasC > 0.9f) {
                event.setFailed("拆除三号模块中！");
                return;
            }
            if (remainHasB < 0.9f) {
                event.setFailed("未安装二号模块！");
                return;
            }
            if (remainTypeB != modID) {
                event.setFailed("模块不匹配！");
                return;
            }
        })
        .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            map["FinalAmount"] = 1.0f;
			
            val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
            val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();

            map["PlusAmount"] = 0.0f;			
            map["MultiAmount"] = 0.0f;
            ctrl.customData = data;
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            map["HasB"] = 0.0f;
            map["TypeB"] = 0.0f;

            ctrl.customData = data;
        })
        .addRecipeTooltip("逐步拆除：二号模块")
        .addRecipeTooltip("返还：" + modName)
        .addRecipeTooltip("安装中无法拆除")
        .setThreadName("模块拆除器")
        .build();
		
    // ——————————————— 拆除一号模块 A ———————————————
    RecipeBuilder.newBuilder("dyson_mk3mod_A_" + recipeIdSuffix, "dyson_mk3", 5)
        .addItemOutput(modbreakItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

			val remainStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();
			val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();
			
            val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
            val remainHasC = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();
            val remainHasB = isNull(map["HasB"]) ? 0.0f : map["HasB"].asFloat();
            val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();
            val remainTypeA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();

            if (remainStart < 0.9f || remainTime > 0.0f) {
                event.setFailed("当前戴森球板仍继续运作中！");
                return;
            }
            if (remainHasD > 0.9f) {
                event.setFailed("拆除四号模块中！");
                return;
            }
            if (remainHasC > 0.9f) {
                event.setFailed("拆除三号模块中！");
                return;
            }
            if (remainHasB > 0.9f) {
                event.setFailed("拆除二号模块中！");
                return;
            }
            if (remainHasA < 0.9f) {
                event.setFailed("未安装一号模块！");
                return;
            }
            if (remainTypeA != modID) {
                event.setFailed("模块不匹配！");
                return;
            }
        })
        .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            map["FinalAmount"] = 1.0f;
			
            val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
            val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();

            map["PlusAmount"] = 0.0f;			
            map["MultiAmount"] = 0.0f;
            ctrl.customData = data;
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            map["HasA"] = 0.0f;
            map["TypeA"] = 0.0f;

            map["FinalAmount"] = 0.0f;
            map["StartAmount"] = 0.0f;
            ctrl.customData = data;
        })
        .addRecipeTooltip("逐步拆除：一号模块")
        .addRecipeTooltip("返还：" + modName)
        .addRecipeTooltip("安装中无法拆除")
        .setThreadName("模块拆除器")
        .build();
}


registerModControlRecipe("001", <contenttweaker:dyson_sphere_a>, <contenttweaker:dyson_sphere_e>, "高能戴森球板", 100.0f, 2.0f, 0.0f);
registerModControlRecipe("002", <contenttweaker:dyson_sphere_b>, <contenttweaker:dyson_sphere_f>, "汇聚戴森球板", 200.0f, 0.0f, 1.0f);
registerModControlRecipe("003", <contenttweaker:dyson_sphere_c>, <contenttweaker:dyson_sphere_g>, "反射戴森球板", 300.0f, -0.5f, 1.5f);
registerModControlRecipe("004", <contenttweaker:dyson_sphere_d>, <contenttweaker:dyson_sphere_h>, "大型戴森球板", 400.0f, 0.5f, 0.5f);



    // ——————————————— 发电 ———————————————
    RecipeBuilder.newBuilder("dyson_mk3mod_energy", "dyson_mk3", 1000)
        .addFluidInput(<liquid:plasma> * 2000)
        .addFluidPerTickOutput(<liquid:stlpig_bio> * 1)
		
		//environment
        .setDimension([816])
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

			val remainStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();
			val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();
			
            val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
            val remainHasC = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();
            val remainHasB = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();
            val remainHasA = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();

            if (remainStart < 0.9f || remainTime == 0.0f) {
                event.setFailed("当前戴森球板不可运作中！");
                return;
            }
            if (remainHasA < 0.9f || remainHasB < 0.9f || remainHasB < 0.9f || remainHasD < 0.9f) {
                event.setFailed("当前未导入四个模块！");
                return;
            }
        })
    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();
		
        val DysonSpeed = 2000.0f;
		
		val outX = (2.5f + remainPlus) * (1.0f + remainMulti) * DysonSpeed;
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:fluid", "output", outX , 1, false).build());
    })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();
            val newTime = Math.max(remainTime - 1.0f, 0.0f);
            map["TimeAmount"] = newTime;
            ctrl.customData = data;
        })
        .addRecipeTooltip("戴森球接收线程运行")
        .addRecipeTooltip("需要在[虚无世界]月球上运行")
        .addRecipeTooltip("发电公式：（2.5 + 加算系数）* （1.0 + 乘算系数） * 基础产能系数")
        .setThreadName("戴森球接收线程")
        .build();



