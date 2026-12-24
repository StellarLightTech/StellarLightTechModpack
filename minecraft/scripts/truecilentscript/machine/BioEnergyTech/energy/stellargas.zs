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
MachineModifier.setMaxThreads("stellargas",0);

//
val MainInputThreadName = "空间锚定装置装配器";
val MainInputThread = FactoryRecipeThread.createCoreThread(MainInputThreadName);
MachineModifier.addCoreThread("stellargas", MainInputThread);

//
val MainOutputThreadName = "空间锚定装置拆除器";
val MainOutputThread = FactoryRecipeThread.createCoreThread(MainOutputThreadName);
MachineModifier.addCoreThread("stellargas", MainOutputThread);

//
val CraftInputThreadName = "星体乙烯解压燃烧室";
val CraftInputThread = FactoryRecipeThread.createCoreThread(CraftInputThreadName);
MachineModifier.addCoreThread("stellargas", CraftInputThread);

//
val CraftOutputThreadName = "星体乙烯缓存排放器";
val CraftOutputThread = FactoryRecipeThread.createCoreThread(CraftOutputThreadName);
MachineModifier.addCoreThread("stellargas", CraftOutputThread);

//
val CheckThreadName = "力场检测装置";
val CheckThread = FactoryRecipeThread.createCoreThread(CheckThreadName);
MachineModifier.addCoreThread("stellargas", CheckThread);

MMEvents.onControllerGUIRender("stellargas", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
    val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
    val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
    val remainGas = isNull(map["GasAmount"]) ? 0.0f : map["GasAmount"].asFloat();
	
    val MainName = isNull(map["MainName"]) ? "无" : map["MainName"].asString();

    var info as string[] = [
        "§d<♦><♦><♦> 星体乙烯燃气发电机 <♦><♦><♦>",
        "§f安装空间锚定装置后在黑洞力场范围内",
        "§f解压星体乙烯并燃烧部分产出巨量电量",
        "§9安装状态：§b" + remainHasMain + "§3(1.0代表已安装空间锚定装置)",
        "§9装置类型：§b" + MainName + "§3（解压效率" + MainMaxAmount + "§3%）",
        "§9乙烯存量：§b" + remainGas + "释放单位§3/10.0释放单位",
        "§9力场状态：§b" + remainHole + "§3(范围内黑洞力场数量，需至少1.0)", // 正常显示统计结果
        "§9产能类型：§bbio",
    ];

    // 修复3：合理的温度过低判断（针对remainBio，而非remainHasMain）
    if (remainHasMain < 1.0f) { 
        info += "§c 当前未安装空间锚定装置！";
    } else if (remainHole < 1.0f) { 
        info += "§c 附近没黑洞力场，无法运行！";
    } else if (remainGas >= 9.9f) { 
        info += "§c 乙烯存量以满，无法运行！";
    }

    event.extraInfo = info;
});
		
// ===================== 力场检测 =====================
//
RecipeBuilder.newBuilder("stellargas_check", "stellargas",400)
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
	
//
function registerMainRecipe(recipeIdSuffix as string, MainItem as IItemStack, MainTemp as float, MainName as string, MainID as float) {
    RecipeBuilder.newBuilder("stellargasring_" + recipeIdSuffix, "stellargas",100)
        .addItemInput(MainItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();

            if (remainHasMain > 0.9f) {
                event.setFailed("已安装空间锚定装置，无法再投入空间锚定装置！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();



            
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
            val newHasMain = "1.0f";
            val newMainMax = MainTemp as string;
            val MainNameStr = MainName;
			
            val remainMain = isNull(map["MainAmount"]) ? 0.0f : map["MainAmount"].asFloat();

            map["HasMainAmount"] = newHasMain;
            map["MainMaxAmount"] = newMainMax;
            map["MainName"] = MainNameStr;
            map["MainAmount"] = MainID;
            ctrl.customData = data; 
        })

        .addRecipeTooltip("空间锚定装置装配器运行。")
        .addRecipeTooltip("仅未安装空间锚定装置时可运作。")
        .addRecipeTooltip("安装" + MainName + "，星体乙烯解压效率：" + MainTemp + "%")
		.setThreadName("空间锚定装置装配器")
        .build();
		
    RecipeBuilder.newBuilder("stellargasring_Out_" + recipeIdSuffix, "stellargas",100)
        .addItemInput(<draconicevolution:crystal_binder> * 1)
        .addItemOutput(MainItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainMain = isNull(map["MainAmount"]) ? 0.0f : map["MainAmount"].asFloat();
			
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装空间锚定装置，无法拆除！"); 
                return;
            }
			if (remainMain != MainID) {
                event.setFailed("！"); 
                return;
            }
        })
        .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();



            
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
            val newHasMain = "0.0f";
            val newMainMax = MainTemp as string;
            val MainNameStr = MainName;
			
            val remainMain = isNull(map["MainAmount"]) ? 0.0f : map["MainAmount"].asFloat();
			
            map["HasMainAmount"] = newHasMain;
            map["MainMaxAmount"] = 0.0f;
            map["MainName"] = "无";
            map["MainAmount"] = 0.0f;
			
            val remainGas = isNull(map["GasAmount"]) ? 0.0f : map["GasAmount"].asFloat();
			map["GasAmount"] = 0.0f;
            ctrl.customData = data; 
        })

        .addRecipeTooltip("空间锚定装置拆除器运行。")
        .addRecipeTooltip("仅安装拆除时可运作。")
        .addRecipeTooltip("弹出" + MainName)
		.setThreadName("空间锚定装置拆除器")
        .build();
}
	
    
// ===================== 注册线圈 =====================
registerMainRecipe("001", <contenttweaker:cosmic_neutron_anchor>, 5.0f, "宇宙中子锚定装置", 1.0f);
registerMainRecipe("002", <contenttweaker:rainbow_metal_anchor>, 10.0f, "彩虹钢锚定装置", 2.0f);
registerMainRecipe("003", <contenttweaker:space_time_anchor>, 30.0f, "时空锚定装置", 3.0f);
registerMainRecipe("004", <contenttweaker:doublelunar_metal_anchor>, 95.0f, "双月合金锚定装置", 4.0f);
registerMainRecipe("005", <contenttweaker:end_constrained_nebulium_anchor>, 325.0f, "终焉约束星云素锚定装置", 5.0f);

// ===================== 发电 =====================

//
RecipeBuilder.newBuilder("stellargas_make1", "stellargas",150)
    .addFluidInput(<liquid:stellar_ethylene>*1000)
    .addFluidPerTickOutput(<liquid:stlpig_bio> * 1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装空间锚定装置，无法运行！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }
		
		val remainGas = isNull(map["GasAmount"]) ? 0.0f : map["GasAmount"].asFloat();
        if (remainGas >= 9.9f) {
            event.setFailed("乙烯存量以满，无法运行！"); 
            return;
        }

    })
	
    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        val SGSpeed = MainMaxAmount * 70.0f;
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:fluid", "output", SGSpeed , 1, false).build());
		
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainGas = isNull(map["GasAmount"]) ? 0.0f : map["GasAmount"].asFloat();
        
        val newGas = Math.min(remainGas + 1.0f, 10.0f);
		
        map["GasAmount"] = newGas;
        ctrl.customData = data;
		
    })

        .addRecipeTooltip("星体乙烯解压燃烧室运行")
        .addRecipeTooltip("解压星体乙烯，产生1.0释放单位乙烯以及大量能量")
        .addRecipeTooltip("实际运行流程：")
        .addRecipeTooltip("解压产生3750000.0mb乙烯")
        .addRecipeTooltip("燃烧[解压效率 *3750000.0mb]乙烯")	
        .addRecipeTooltip("产生[解压效率 * 7000.0bio]/tick")
        .addRecipeTooltip("并将剩余的乙烯作为1.0释放单位存入缓存仓")
        .setThreadName("星体乙烯解压燃烧室") 
        .build();

		
// ===================== 释放 =====================

//
RecipeBuilder.newBuilder("stellargas_make2", "stellargas",150)
    .addFluidOutput(<liquid:liquidethene> * 1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装空间锚定装置，无法运行！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }
		
		val remainGas = isNull(map["GasAmount"]) ? 0.0f : map["GasAmount"].asFloat();
        if (remainGas <= 0.0f) {
            event.setFailed("缓存仓内无乙烯存量，无法运行！"); 
            return;
        }

    })
	
    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        val FinalOutGas = Math.max(100.0f - MainMaxAmount, 0.005f);
        val SGFSpeed = FinalOutGas * 37500.0f;
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:fluid", "output", SGFSpeed , 1, false).build());
		
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainGas = isNull(map["GasAmount"]) ? 0.0f : map["GasAmount"].asFloat();
        
        val newGas = Math.max(remainGas - 1.0f, 0.0f);
		
        map["GasAmount"] = newGas;
        ctrl.customData = data;
		
    })

        .addRecipeTooltip("星体乙烯缓存排放器运行")
        .addRecipeTooltip("释放星体乙烯，产生1.0释放单位乙烯以及大量能量")
        .addRecipeTooltip("实际运行流程：")
        .addRecipeTooltip("排出1.0单位星体乙烯")	
        .addRecipeTooltip("即排出缓存仓内[（100% - 解压效率） * 3750000.0mb]乙烯")
        .addRecipeTooltip("解压效率溢出时可能因为宇宙规律仍然产出少量乙烯")
        .setThreadName("星体乙烯缓存排放器") 
        .build();

		
