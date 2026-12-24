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
MachineModifier.setMaxThreads("neverium_eye",0);

//
val RingInputThreadName = "线圈装配器";
val RingInputThread = FactoryRecipeThread.createCoreThread(RingInputThreadName);
MachineModifier.addCoreThread("neverium_eye", RingInputThread);

//
val RingOutputThreadName = "线圈拆除器";
val RingOutputThread = FactoryRecipeThread.createCoreThread(RingOutputThreadName);
MachineModifier.addCoreThread("neverium_eye", RingOutputThread);

//
val MainInputThreadName = "主机装配器";
val MainInputThread = FactoryRecipeThread.createCoreThread(MainInputThreadName);
MachineModifier.addCoreThread("neverium_eye", MainInputThread);

//
val MainOutputThreadName = "主机拆除器";
val MainOutputThread = FactoryRecipeThread.createCoreThread(MainOutputThreadName);
MachineModifier.addCoreThread("neverium_eye", MainOutputThread);

//
val ControlInputThreadName = "总控导入器";
val ControlInputThread = FactoryRecipeThread.createCoreThread(ControlInputThreadName);
MachineModifier.addCoreThread("neverium_eye", ControlInputThread);

//
val ControlOutputThreadName = "总控拆除器";
val ControlOutputThread = FactoryRecipeThread.createCoreThread(ControlOutputThreadName);
MachineModifier.addCoreThread("neverium_eye", ControlOutputThread);

//
val ModAThreadName = "模块导入器 #0";
val ModAThread = FactoryRecipeThread.createCoreThread(ModAThreadName);
MachineModifier.addCoreThread("neverium_eye", ModAThread);

//
val ModBThreadName = "模块导入器 #1";
val ModBThread = FactoryRecipeThread.createCoreThread(ModBThreadName);
MachineModifier.addCoreThread("neverium_eye", ModBThread);

//
val ModCThreadName = "模块导入器 #2";
val ModCThread = FactoryRecipeThread.createCoreThread(ModCThreadName);
MachineModifier.addCoreThread("neverium_eye", ModCThread);

//
val ModDThreadName = "模块导入器 #3";
val ModDThread = FactoryRecipeThread.createCoreThread(ModDThreadName);
MachineModifier.addCoreThread("neverium_eye", ModDThread);

//
val ModFinalThreadName = "模块拆除器";
val ModFinalThread = FactoryRecipeThread.createCoreThread(ModFinalThreadName);
MachineModifier.addCoreThread("neverium_eye", ModFinalThread);

//
val StarThreadName = "星图展开装置";
val StarThread = FactoryRecipeThread.createCoreThread(StarThreadName);
MachineModifier.addCoreThread("neverium_eye", StarThread);

//
val BioInThreadName = "能源输入主线";
val BioInThread = FactoryRecipeThread.createCoreThread(BioInThreadName);
MachineModifier.addCoreThread("neverium_eye", BioInThread);

//
val BioInAThreadName = "10倍能源输入主线";
val BioInAThread = FactoryRecipeThread.createCoreThread(BioInAThreadName);
MachineModifier.addCoreThread("neverium_eye", BioInAThread);

//
val BioInBThreadName = "200倍能源输入主线";
val BioInBThread = FactoryRecipeThread.createCoreThread(BioInBThreadName);
MachineModifier.addCoreThread("neverium_eye", BioInBThread);

//
val BioInCThreadName = "4000倍能源输入主线";
val BioInCThread = FactoryRecipeThread.createCoreThread(BioInCThreadName);
MachineModifier.addCoreThread("neverium_eye", BioInCThread);

//
val BioInDThreadName = "80000倍能源输入主线";
val BioInDThread = FactoryRecipeThread.createCoreThread(BioInDThreadName);
MachineModifier.addCoreThread("neverium_eye", BioInDThread);

//
val BioInEThreadName = "1600000倍能源输入主线";
val BioInEThread = FactoryRecipeThread.createCoreThread(BioInEThreadName);
MachineModifier.addCoreThread("neverium_eye", BioInEThread);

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

// 获取温度等级对应的能量值 输出：0.0f / 1000.0f / 2000.0f / 3000.0f / 4000.0f
function getTierByHeat(heat as float) as int {
    if (heat < 8500.0f) {
        return 0;
    }
    else if (heat < 13000.0f) {
        return 1;
    }
    else if (heat < 18000.0f) {
        return 2;
    }
    else if (heat < 22000.0f) {
        return 3;
    }
    else {
        return 4;
    }
}

MMEvents.onControllerGUIRender("neverium_eye", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
    val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();


    // 修复2：线圈名称读取小写coilName（和配方赋值一致）
    val coilName = isNull(map["coilName"]) ? "无" : map["coilName"].asString();
	
    val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
    val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
    val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();

    val MainName = isNull(map["MainName"]) ? "无" : map["MainName"].asString();

    // ===================== 总控模块 =====================
    val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
    val MainControlType = isNull(map["MainControlType"]) ? 0.0f : map["MainControlType"].asFloat();
    val ControlName = isNull(map["MainControlName"]) ? "无" : map["MainControlName"].asString();
    // ===================== 采矿模块 =====================
    val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();
    val remainHasB = isNull(map["HasB"]) ? 0.0f : map["HasB"].asFloat();
    val remainHasC = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();
    val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
    val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
    val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
    val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
    val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();


// 自动判断T级
var tierDisplay as string = "§7Null";
if (RingTAmount >= 22000.0f) {
    tierDisplay = "§eTier 4";
} else if (RingTAmount >= 18000.0f) {
    tierDisplay = "§dTier 3";
} else if (RingTAmount >= 13000.0f) {
    tierDisplay = "§5Tier 2";
} else if (RingTAmount >= 8500.0f) {
    tierDisplay = "§aTier 1";
} 

    var info as string[] = [
        "§5<♦><♦><♦> 虚无之眼 <♦><♦><♦>",
        "§f安装线圈，导入模块进行产矿",
        "§2//////// §aBioTech§2 ////////",
        "§2安装状态：§a" + remainHasMain + "§3(1.0代表已安装主机)",
        "§2主机类型：§a" + MainName + "§3（最大容量" + MainMaxAmount + "§3bio）",
        "§2当前数据：§a" + remainBio + "bio§3/" + MainMaxAmount + "bio", // 补全单位，更规范
        "§2//////// §aBioTech§2 ////////",
        "§9安装状态：§b" + remainHasRing + "§3(1.0代表已安装线圈)",
        "§9已装线圈：§b" + coilName + "§3（" + RingTAmount + "§3℃）§9丨等级：§b" + tierDisplay,
        "§9总控状态：§b" + remainHasControl + "§3(1.0代表已安装总控)",
        "§9已装总控：§b" + ControlName ,
        "§9模块序列：§b" + remainA + "§9丨§b" + remainB + "§9丨§b" + remainC + "§9丨§b" + remainD + "§9丨§b",
    ];

    // 修复3：合理的温度过低判断（针对remainHeat，而非remainHasRing）
	    // 修复3：合理的温度过低判断（针对remainBio，而非remainHasMain）
    if (remainHasMain < 1.0f) { 
        info += "§c 当前未安装主机！";
    } else if (remainHasRing < 1.0f) { // 未装线圈提示
        info += "§c 未安装线圈，无法升温！";
    } else if (remainHasControl < 1.0f) { // 未装总控 → 无法使用模块
        info += "§c 未安装总控，无法执行维度模块！";
    }
    event.extraInfo = info;
});
	
//
function registerMainRecipe(recipeIdSuffix as string, MainItem as IItemStack, MainTemp as float, MainName as string, MainID as float) {
    RecipeBuilder.newBuilder("neverium_eyemainring_" + recipeIdSuffix, "neverium_eye",100)
        .addItemInput(MainItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();

            if (remainHasMain > 0.9f) {
                event.setFailed("已安装主机，无法再投入主机！"); 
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

        .addRecipeTooltip("主机装配器运行。")
        .addRecipeTooltip("仅未安装主机时可运作。")
        .addRecipeTooltip("安装" + MainName + "，存储上限" + MainTemp + "bio")
		.setThreadName("主机装配器")
        .build();
		
    RecipeBuilder.newBuilder("neverium_eyemainring_Out_" + recipeIdSuffix, "neverium_eye",100)
        .addItemInput(<enderio:item_yeta_wrench> * 1)
        .addItemOutput(MainItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainMain = isNull(map["MainAmount"]) ? 0.0f : map["MainAmount"].asFloat();
			
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机，无法拆除！"); 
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
			
			val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
			map["BioAmount"] = 0.0f;
            ctrl.customData = data; 
        })

        .addRecipeTooltip("主机拆除器运行。")
        .addRecipeTooltip("仅安装拆除时可运作。")
        .addRecipeTooltip("弹出" + MainName)
		.setThreadName("主机拆除器")
        .build();
}
	
    
// ===================== 注册线圈 =====================
registerMainRecipe("001", <contenttweaker:base_main>, 200000.0f, "集成电路主机", 1.0f);
registerMainRecipe("002", <contenttweaker:cesium_main>, 1060000.0f, "铯原子钟主机", 2.0f);
registerMainRecipe("003", <contenttweaker:arcana_main>, 480000.0f, "奥术主机", 3.0f);
registerMainRecipe("004", <contenttweaker:zero_main>, 24000000.0f, "零点能主机", 4.0f);
registerMainRecipe("005", <contenttweaker:quantum_main>, 6000000.0f, "量子主机", 5.0f);
registerMainRecipe("006", <contenttweaker:colorful_main>, 1800000.0f, "彩虹钢主机", 6.0f);
registerMainRecipe("007", <contenttweaker:bio_main>, 45000000.0f, "生物主机", 7.0f);
registerMainRecipe("008", <contenttweaker:crystal_main>, 360000000.0f, "晶体维度主机", 8.0f);


// ===================== 能源输入 =====================
RecipeBuilder.newBuilder("neverium_eyeIn", "neverium_eye",1)
    .addFluidInput(<liquid:stlpig_bio>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }

		
        if (remainBio >= MainMaxAmount) {
            event.setFailed("Bio已满！"); 
            return;
        }
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
        
        val newBio = Math.min(remainBio + 1.0f, MainMaxAmount);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data;
		
    })
	
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("能源转换中...");
	})
	
    .addRecipeTooltip("能源输入主线运行。")
    .addRecipeTooltip("将神经信号转换为内置Bio。")
    .setThreadName("能源输入主线")
    .build();
	
RecipeBuilder.newBuilder("neverium_eyeIn10", "neverium_eye",1)
    .addFluidInput(<liquid:stlpig_bio>*10)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }

		
        if (remainBio >= MainMaxAmount) {
            event.setFailed("Bio已满！"); 
            return;
        }

        if (!ctrl.hasMachineUpgrade("plugin_a")) {
            event.setFailed("缺少升级： §6一层速度升级！");
            return;
        }
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
        
        val newBio = Math.min(remainBio + 10.0f, MainMaxAmount);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data;
		
    })
	
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("能源转换中...");
	})
	
    .addRecipeTooltip("10倍能源输入主线运行。")
    .addRecipeTooltip("将神经信号转换为内置Bio。")
	.addRecipeTooltip("需要升级 §6一层速度升级。")
    .setThreadName("10倍能源输入主线")
    .build();
	
RecipeBuilder.newBuilder("neverium_eyeIn200", "neverium_eye",1)
    .addFluidInput(<liquid:stlpig_bio>*200)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }

		
        if (remainBio >= MainMaxAmount) {
            event.setFailed("Bio已满！"); 
            return;
        }

        if (!ctrl.hasMachineUpgrade("plugin_a")) {
            event.setFailed("缺少升级： §6一层速度升级！");
            return;
        }
		
        if (!ctrl.hasMachineUpgrade("plugin_b")) {
            event.setFailed("缺少升级： §a二层速度升级！");
            return;
        }
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
        
        val newBio = Math.min(remainBio + 200.0f, MainMaxAmount);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data;
		
    })
	
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("能源转换中...");
	})
	
    .addRecipeTooltip("200倍能源输入主线运行。")
    .addRecipeTooltip("将神经信号转换为内置Bio。")
	.addRecipeTooltip("需要升级 §6一层速度升级。")
	.addRecipeTooltip("需要升级 §a二层速度升级。")
    .setThreadName("200倍能源输入主线")
    .build();
	
RecipeBuilder.newBuilder("neverium_eyeIn4000", "neverium_eye",1)
    .addFluidInput(<liquid:stlpig_bio>*4000)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }

		
        if (remainBio >= MainMaxAmount) {
            event.setFailed("Bio已满！"); 
            return;
        }

        if (!ctrl.hasMachineUpgrade("plugin_a")) {
            event.setFailed("缺少升级： §6一层速度升级！");
            return;
        }
		
        if (!ctrl.hasMachineUpgrade("plugin_b")) {
            event.setFailed("缺少升级： §a二层速度升级！");
            return;
        }
		
        if (!ctrl.hasMachineUpgrade("plugin_c")) {
            event.setFailed("缺少升级： §b三层速度升级！");
            return;
        }
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
        
        val newBio = Math.min(remainBio + 4000.0f, MainMaxAmount);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data;
		
    })
	
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("能源转换中...");
	})
	
    .addRecipeTooltip("4000倍能源输入主线运行。")
    .addRecipeTooltip("将神经信号转换为内置Bio。")
	.addRecipeTooltip("需要升级 §6一层速度升级。")
	.addRecipeTooltip("需要升级 §a二层速度升级。")
	.addRecipeTooltip("需要升级 §b三层速度升级。")
    .setThreadName("4000倍能源输入主线")
    .build();
	
RecipeBuilder.newBuilder("neverium_eyeIn80000", "neverium_eye",1)
    .addFluidInput(<liquid:stlpig_bio>*80000)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }

		
        if (remainBio >= MainMaxAmount) {
            event.setFailed("Bio已满！"); 
            return;
        }

        if (!ctrl.hasMachineUpgrade("plugin_a")) {
            event.setFailed("缺少升级： §6一层速度升级！");
            return;
        }
		
        if (!ctrl.hasMachineUpgrade("plugin_b")) {
            event.setFailed("缺少升级： §a二层速度升级！");
            return;
        }
		
        if (!ctrl.hasMachineUpgrade("plugin_c")) {
            event.setFailed("缺少升级： §b三层速度升级！");
            return;
        }

        if (!ctrl.hasMachineUpgrade("plugin_d")) {
            event.setFailed("缺少升级： §b四层速度升级！");
            return;
        }
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
        
        val newBio = Math.min(remainBio + 80000.0f, MainMaxAmount);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data;
		
    })
	
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("能源转换中...");
	})
	
    .addRecipeTooltip("80000倍能源输入主线运行。")
    .addRecipeTooltip("将神经信号转换为内置Bio。")
	.addRecipeTooltip("需要升级 §6一层速度升级。")
	.addRecipeTooltip("需要升级 §a二层速度升级。")
	.addRecipeTooltip("需要升级 §b三层速度升级。")
	.addRecipeTooltip("需要升级 §4四层速度升级。")
    .setThreadName("80000倍能源输入主线")
    .build();
	
RecipeBuilder.newBuilder("neverium_eyeIn1600000", "neverium_eye",1)
    .addFluidInput(<liquid:stlpig_bio>*1600000)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }

		
        if (remainBio >= MainMaxAmount) {
            event.setFailed("Bio已满！"); 
            return;
        }

        if (!ctrl.hasMachineUpgrade("plugin_a")) {
            event.setFailed("缺少升级： §6一层速度升级！");
            return;
        }
		
        if (!ctrl.hasMachineUpgrade("plugin_b")) {
            event.setFailed("缺少升级： §a二层速度升级！");
            return;
        }
		
        if (!ctrl.hasMachineUpgrade("plugin_c")) {
            event.setFailed("缺少升级： §b三层速度升级！");
            return;
        }
		
        if (!ctrl.hasMachineUpgrade("plugin_d")) {
            event.setFailed("缺少升级： §b四层速度升级！");
            return;
        }
		
        if (!ctrl.hasMachineUpgrade("plugin_e")) {
            event.setFailed("缺少升级： §8五层速度升级！");
            return;
        }
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
        
        val newBio = Math.min(remainBio + 1600000.0f, MainMaxAmount);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data;
		
    })
	
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("能源转换中...");
	})
	
    .addRecipeTooltip("1600000倍能源输入主线运行。")
    .addRecipeTooltip("将神经信号转换为内置Bio。")
	.addRecipeTooltip("需要升级 §6一层速度升级。")
	.addRecipeTooltip("需要升级 §a二层速度升级。")
	.addRecipeTooltip("需要升级 §b三层速度升级。")
	.addRecipeTooltip("需要升级 §4四层速度升级。")
	.addRecipeTooltip("需要升级 §8五层速度升级。")
    .setThreadName("1600000倍能源输入主线")
    .build();
		
//
function registerCoilRecipe(recipeIdSuffix as string, coilItem as IItemStack, coilTemp as float, coilName as string, coilID as float) {
		
		
    RecipeBuilder.newBuilder("neverium_eyering_" + recipeIdSuffix, "neverium_eye",100)
        .addItemInput(coilItem * 64)
        .addItemInput(coilItem * 64)
        .addItemInput(coilItem * 64)
        .addItemInput(coilItem * 64)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();

            if (remainHasRing > 0.9f) {
                event.setFailed("已安装线圈，无法再投入线圈材料！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();



            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            val newHasRing = "1.0f";
            val newRingT = coilTemp as string;
            val coilNameStr = coilName;
			
            val remainCoil = isNull(map["CoilAmount"]) ? 0.0f : map["CoilAmount"].asFloat();

            map["HasRingAmount"] = newHasRing;
            map["RingTAmount"] = newRingT;
            map["coilName"] = coilNameStr;
            map["CoilAmount"] = coilID;
            ctrl.customData = data; 
        })

        .addRecipeTooltip("线圈选择装置运行。")
        .addRecipeTooltip("仅未安装线圈时可运作。")
        .addRecipeTooltip("安装" + coilName + "，温度上限" + coilTemp + "℃")
		.setThreadName("线圈装配器")
        .build();
		
		
    RecipeBuilder.newBuilder("neverium_eyering_Out_" + recipeIdSuffix, "neverium_eye",100)
        .addItemInput(<contenttweaker:coil_out> * 1)
        .addItemOutput(coilItem * 64)
        .addItemOutput(coilItem * 64)
        .addItemOutput(coilItem * 64)
        .addItemOutput(coilItem * 64)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainCoil = isNull(map["CoilAmount"]) ? 0.0f : map["CoilAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法拆除！"); 
                return;
            }
			if (remainCoil != coilID) {
                event.setFailed("！"); 
                return;
            }
			
        })
        .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();



            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            val newHasRing = "0.0f";
            val newRingT = coilTemp as string;
            val coilNameStr = coilName;

            map["HasRingAmount"] = newHasRing;
            map["RingTAmount"] = 0.0f;
            map["coilName"] = "无";
			map["CoilAmount"] = 0.0f;
			
		    val HeatAmount = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
			map["HeatAmount"] = 0.0f;
            ctrl.customData = data; 
        })

        .addRecipeTooltip("线圈拆除装置运行。")
        .addRecipeTooltip("仅安装线圈时可运作。")
        .addRecipeTooltip("弹出" + coilName)
		.setThreadName("线圈拆除器")
        .build();

}
	
    
// ===================== 注册线圈 =====================
registerCoilRecipe("001", <ic2:ingot:5>, 800.0f, "钢线圈", 1.0f);
registerCoilRecipe("002", <enderio:item_alloy_ingot:6>, 900.0f, "玄钢线圈", 2.0f);
registerCoilRecipe("003", <aoa3:emberstone_ingot>, 1150.0f, "余烬线圈", 3.0f);
registerCoilRecipe("004", <avaritia:resource:1>, 2000.0f, "水晶矩阵线圈", 4.0f);
registerCoilRecipe("005", <stellarlightresurrection:netherite_ingot>, 1800.0f, "下界合金线圈", 5.0f);
registerCoilRecipe("006", <nuclearcraft:alloy:1>, 1200.0f, "高强合金线圈", 6.0f);
registerCoilRecipe("007", <nuclearcraft:alloy:10>, 1900.0f, "极端合金线圈", 7.0f);
registerCoilRecipe("008", <nuclearcraft:alloy:11>, 2100.0f, "导热合金线圈", 8.0f);
registerCoilRecipe("009", <enderio:item_alloy_endergy_ingot:3>, 11000.0f, "恒星合金线圈", 9.0f);
registerCoilRecipe("010", <contenttweaker:ingot_xeraphinite>, 10500.0f, "绿龙晶线圈", 10.0f);
registerCoilRecipe("011", <contenttweaker:sky_metal>, 9000.0f, "天空金属线圈", 11.0f);
registerCoilRecipe("012", <draconicevolution:draconic_ingot>, 3400.0f, "觉醒龙线圈", 12.0f);
registerCoilRecipe("013", <avaritia:resource:6>, 7500.0f, "无尽线圈", 13.0f);
registerCoilRecipe("014", <botanicadds:gaiasteel_ingot>, 3300.0f, "盖亚钢线圈", 14.0f);
registerCoilRecipe("015", <deepmoblearning:glitch_infused_ingot>, 3000.0f, "故障灌注线圈", 15.0f);
registerCoilRecipe("016", <extrabotany:material:1>, 3600.0f, "奥利哈刚线圈", 16.0f);
registerCoilRecipe("017", <contenttweaker:ender_ingot>, 2400.0f, "末地合金线圈", 17.0f);
registerCoilRecipe("018", <contenttweaker:abyssal_ingot>, 2700.0f, "深渊金属线圈", 18.0f);
registerCoilRecipe("019", <twilightforest:fiery_ingot>, 1400.0f, "炽铁线圈", 19.0f);
registerCoilRecipe("020", <stlpigmod:tiger_ingot>, 5000.0f, "老虎合金线圈", 20.0f);
registerCoilRecipe("021", <thermalfoundation:material:165>, 950.0f, "信素线圈", 21.0f);
registerCoilRecipe("022", <thermalfoundation:material:167>, 1200.0f, "末影线圈", 22.0f);
registerCoilRecipe("023", <enderio:item_alloy_endergy_ingot:2>, 1750.0f, "旋律合金线圈", 23.0f);
registerCoilRecipe("024", <contenttweaker:time_ingot>, 13500.0f, "时空线圈", 24.0f);
registerCoilRecipe("025", <contenttweaker:earth_metal>, 5200.0f, "大地金属线圈", 25.0f);
registerCoilRecipe("026", <mets:niobium_titanium_ingot>, 1550.0f, "铌钛合金线圈", 26.0f);
registerCoilRecipe("027", <stlpigmod:rit_alloy>, 5500.0f, "钌铱钛合金线圈", 27.0f);
registerCoilRecipe("028", <stlpigmod:br_alloy>, 5700.0f, "钯铑合金线圈", 28.0f);
registerCoilRecipe("029", <contenttweaker:rainbow_metal>, 6750.0f, "彩虹铁线圈", 29.0f);
registerCoilRecipe("030", <contenttweaker:au_alloy>, 2250.0f, "极光铁线圈", 30.0f);
registerCoilRecipe("031", <contenttweaker:zero_metal>, 14500.0f, "零点金属线圈", 31.0f);
registerCoilRecipe("032", <contenttweaker:super_stone>, 5250.0f, "超压缩石线圈", 32.0f);
registerCoilRecipe("033", <stlpigmod:zero_ele_ingot>, 10250.0f, "零素线圈", 33.0f);
registerCoilRecipe("034", <stlpigmod:doublelunar_metal_ingot>, 20000.0f, "双月合金线圈", 34.0f);
registerCoilRecipe("035", <stlpigmod:ebbtide_ingot>, 22500.0f, "退潮钢线圈", 35.0f);
registerCoilRecipe("036", <contenttweaker:selenadium>, 32500.0f, "月神金属线圈", 36.0f);
registerCoilRecipe("037", <enderio:item_alloy_ingot:8>, 1500.0f, "末地钢线圈", 37.0f);
registerCoilRecipe("038", <botania:manaresource:4>, 1850.0f, "泰拉钢线圈", 38.0f);
registerCoilRecipe("039", <botania:manaresource:14>, 2800.0f, "盖亚之魂线圈", 39.0f);
registerCoilRecipe("040", <thaumcraft:ingot>, 1000.0f, "神秘铁线圈", 40.0f);
registerCoilRecipe("041", <thaumcraft:ingot:1>, 2000.0f, "虚空金属线圈", 41.0f);
registerCoilRecipe("042", <thaumkraftu:shadow_ingot>, 2650.0f, "暗影线圈", 42.0f);
registerCoilRecipe("043", <thaumadditions:mithrillium_ingot>, 3500.0f, "秘银线圈", 43.0f);
registerCoilRecipe("044", <thaumadditions:adaminite_ingot>, 4350.0f, "精金线圈", 44.0f);
registerCoilRecipe("045", <thaumadditions:mithminite_ingot>, 6800.0f, "秘金线圈", 45.0f);
registerCoilRecipe("046", <theaurorian:auroriansteel>, 3500.0f, "极光钢线圈", 46.0f);
registerCoilRecipe("047", <contenttweaker:wyvern_metal>, 2900.0f, "飞龙线圈", 47.0f);
registerCoilRecipe("048", <contenttweaker:draconic_metal>, 5750.0f, "神龙线圈", 48.0f);
registerCoilRecipe("049", <contenttweaker:chaotic_metal>, 8000.0f, "混沌线圈", 49.0f);
registerCoilRecipe("050", <contenttweaker:primal_metal>, 4000.0f, "元金线圈", 50.0f);
registerCoilRecipe("051", <contenttweaker:memories_ingot>, 5350.0f, "记忆线圈", 51.0f);
registerCoilRecipe("052", <ichoriumkit:resourcekami:3>, 5100.0f, "灵宝线圈", 52.0f);
registerCoilRecipe("053", <extrautils2:ingredients:17>, 925.0f, "恶魔灌注铁线圈", 53.0f);
registerCoilRecipe("054", <extrautils2:unstableingots>, 850.0f, "不稳定金属线圈", 54.0f);
registerCoilRecipe("055", <contenttweaker:uu_metal>, 3200.0f, "UU金属线圈", 55.0f);
registerCoilRecipe("056", <contenttweaker:origin_ingot>, 24800.0f, "始源线圈", 56.0f);
registerCoilRecipe("057", <stellarlightresurrection:bedrockium_ingot>, 2850.0f, "基岩线圈", 57.0f);
registerCoilRecipe("058", <contenttweaker:stainless_steel>, 2300.0f, "不锈钢线圈", 58.0f);
registerCoilRecipe("059", <contenttweaker:prismarine_steel>, 7700.0f, "海晶钢线圈", 59.0f);
registerCoilRecipe("060", <stlpigmod:marrow_steel>, 10200.0f, "骨髓钢线圈", 60.0f);
registerCoilRecipe("061", <stlpigmod:hyper_pressure_blazing_rock>, 11500.0f, "超压炽岩线圈", 61.0f);
registerCoilRecipe("062", <stlpigmod:duke_alloy>, 16400.0f, "公爵合金线圈", 62.0f);
registerCoilRecipe("063", <stlpigmod:hyper_crystallized_alloy>, 17250.0f, "超晶化合金线圈", 63.0f);
registerCoilRecipe("064", <stlpigmod:mixed_crystal>, 16200.0f, "混合晶线圈", 64.0f);
registerCoilRecipe("065", <stlpigmod:dual_dimension_gold>, 18900.0f, "双维金线圈", 65.0f);
registerCoilRecipe("066", <stlpigmod:toxic_pattern_gold>, 20150.0f, "毒纹金线圈", 66.0f);
registerCoilRecipe("067", <stlpigmod:ethereal_lunar_ingot>, 19250.0f, "虚化月线圈", 67.0f);
registerCoilRecipe("068", <stlpigmod:ghost_aluminum>, 22800.0f, "幽魂铝线圈", 68.0f);
registerCoilRecipe("069", <contenttweaker:bedrock_magnetic_shaft_ingot>, 7200.0f, "基岩磁轴线圈", 69.0f);
registerCoilRecipe("070", <contenttweaker:hyper_transit_metal_ingot>, 8750.0f, "超穿越合金线圈", 70.0f);
registerCoilRecipe("071", <stlpigmod:burial_alloy>, 11200.0f, "埋葬合金线圈", 71.0f);
registerCoilRecipe("072", <stlpigmod:celestial_ruthenium>, 13200.0f, "飞升钌线圈", 72.0f);
registerCoilRecipe("073", <stlpigmod:mercury_dew_ingot>, 12400.0f, "水银露线圈", 73.0f);
registerCoilRecipe("074", <stlpigmod:blast_silver>, 13050.0f, "爆破银线圈", 74.0f);
registerCoilRecipe("075", <stlpigmod:dual_realm_wood>, 13650.0f, "双界木线圈", 75.0f);
registerCoilRecipe("076", <stlpigmod:sweetener_crystal_ingot>, 15500.0f, "甜蜜素晶体线圈", 76.0f);
registerCoilRecipe("077", <stlpigmod:tentacle_copper>, 18200.0f, "触手铜线圈", 77.0f);
registerCoilRecipe("078", <stlpigmod:flourish_scandium>, 18450.0f, "繁花钪线圈", 78.0f);
registerCoilRecipe("079", <stlpigmod:spore_carbon>, 16500.0f, "孢子碳线圈", 79.0f);
registerCoilRecipe("080", <stlpigmod:coral_condensed_stone>, 20600.0f, "珊瑚凝聚石线圈", 80.0f);
registerCoilRecipe("081", <stlpigmod:rune_aggregate_ingot>, 23200.0f, "符文聚合线圈", 81.0f);
registerCoilRecipe("082", <stlpigmod:melting_spirit>, 22000.0f, "融化灵线圈", 82.0f);
registerCoilRecipe("083", <stlpigmod:displaced_particle_ingot>, 24250.0f, "错位粒子线圈", 83.0f);
registerCoilRecipe("084", <stlpigmod:holy_ingot>, 25100.0f, "神圣线圈", 84.0f);
registerCoilRecipe("085", <contenttweaker:titanium_platinum_vanadium_alloy_ingot>, 3950.0f, "钛铂钒线圈", 85.0f);
registerCoilRecipe("086", <contenttweaker:high_speed_steel_ingot>, 4600.0f, "高速钢线圈", 86.0f);
registerCoilRecipe("087", <stlpigmod:shirabon_ingot>, 16600.0f, "调律源金线圈", 87.0f);
registerCoilRecipe("088", <stlpigmod:hypogen_ingot>, 12900.0f, "海珀珍线圈", 88.0f);
registerCoilRecipe("089", <stlpigmod:cosmic_ingot>, 16250.0f, "寰宇线圈", 89.0f);
registerCoilRecipe("090", <contenttweaker:magnetohydrodynamically_constrained_starmatter_ingot>, 17900.0f, "磁约束恒星物质线圈", 90.0f);
registerCoilRecipe("091", <contenttweaker:crystal_blue_carbon_nano_lanthanum_alloy>, 7450.0f, "蓝晶碳纳米镧合金线圈", 91.0f);
registerCoilRecipe("092", <contenttweaker:enriched_silicate_naquadah_alloy>, 8350.0f, "富集硅岩线圈", 92.0f);
registerCoilRecipe("093", <stlpigmod:aluminum_honeycomb_ingot>, 7000.0f, "铝蜂窝线圈", 93.0f);
registerCoilRecipe("094", <contenttweaker:timekeeping_metal>, 7600.0f, "计时金属线圈", 94.0f);
registerCoilRecipe("095", <stlpigmod:blackhole_alloy_ingot>, 15700.0f, "黑洞合金线圈", 95.0f);
registerCoilRecipe("096", <contenttweaker:dark_matter_ingot>, 3150.0f, "暗物质线圈", 96.0f);
registerCoilRecipe("097", <contenttweaker:red_matter_ingot>, 5800.0f, "红物质线圈", 97.0f);
registerCoilRecipe("098", <contenttweaker:end_constrained_nebulium_ingot>, 25700.0f, "终焉约束星云素线圈", 98.0f);
registerCoilRecipe("099", <contenttweaker:anti_entity_dark_energy_ingot>, 26800.0f, "反实体暗能量金属线圈", 99.0f);
registerCoilRecipe("100", <stlpigmod:purepower_matter_ingot>, 27950.0f, "纯力物质线圈", 100.0f);
registerCoilRecipe("101", <stlpigmod:iridescent_alloy_ingot>, 29200.0f, "虹彩合金线圈", 101.0f);

// ==============================================================================================
// 【维度模块系统 - 编码规则总表】
// ==============================================================================================
// ■ 基础分类模块（核心插件）编码：1~5
// 1 = 主线模块       所有主线维度可装
// 2 = 金属模块       仅金属支线维度可装
// 3 = 植物模块       仅植物支线维度可装
// 4 = 灵异模块       仅灵异支线维度可装
// 5 = 神圣模块       仅神圣支线维度可装
//
// ■ 子模块编码格式：T级 + 分类 + 序号
// 第一位：T等级 (1=T1 / 2=T2 / 3=T3 / 4=T4)
// 第二位：分类   (1主线 / 2金属 / 3植物 / 4灵异 / 5神圣)
// 第三位：该分类下第几个
// 例子：211 = T2级 - 主线 - 第1个


// ===================== 总控维度模块 注册函数 =====================
// 结构、格式、逻辑 100% 对齐线圈配方
// 条件：已安装主机 + 已安装线圈 → 可安装总控
// 线程：总控导入器 / 总控拆除器
// ==========================================================================================
function registerMainControlRecipe(
    recipeIdSuffix as string,        // 配方ID后缀
    controlItem as IItemStack,       // 总控物品
    controlType as float,            // 1主线 2金属 3植物 4灵异 5神圣
    controlName as string,           // 总控名称
    controlID as float               // 唯一ID
) {

    // ===================== 安装 总控 =====================
    RecipeBuilder.newBuilder("neverium_eyecontrol_" + recipeIdSuffix, "neverium_eye",100)
        .addItemInput(controlItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();

            // 已安装则阻止
            if (remainHasControl > 0.9f) {
                event.setFailed("已安装总控，无法再投入！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val newHasControl = 1.0f;
            val controlNameStr = controlName;

            map["HasMainControl"] = newHasControl;
            map["MainControlType"] = controlType;
            map["MainControlName"] = controlNameStr;
            map["MainControlID"] = controlID;
            ctrl.customData = data; 
        })

        .addRecipeTooltip("总控导入器运行。")
        .addRecipeTooltip("仅未安装总控时可运作。")
        .addRecipeTooltip("安装" + controlName)
        .setThreadName("总控导入器")
        .build();


    // ===================== 拆除 总控 =====================
    RecipeBuilder.newBuilder("neverium_eyecontrol_Out_" + recipeIdSuffix, "neverium_eye",100)
        .addItemInput(<matteroverdrive:tritanium_wrench> * 1) // 占位拆除物品
        .addItemOutput(controlItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val remainControlID = isNull(map["MainControlID"]) ? 0.0f : map["MainControlID"].asFloat();
			
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控，无法拆除！"); 
                return;
            }
            if (remainControlID != controlID) {
                event.setFailed("总控不匹配！"); 
                return;
            }
        })
        .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            map["HasMainControl"] = 0.0f;
            map["MainControlType"] = 0.0f;
            map["MainControlName"] = "无";
            map["MainControlID"] = 0.0f;

            ctrl.customData = data; 
        })

        .addRecipeTooltip("总控拆除器运行。")
        .addRecipeTooltip("仅安装总控时可运作。")
        .addRecipeTooltip("弹出" + controlName)
        .setThreadName("总控拆除器")
        .build();

}

registerMainControlRecipe("001", <contenttweaker:control_a>, 1.0f, "主线维度总控", 1.0f);
registerMainControlRecipe("002", <contenttweaker:control_b>, 2.0f, "金属维度总控", 2.0f);
registerMainControlRecipe("003", <contenttweaker:control_c>, 3.0f, "植物维度总控", 3.0f);
registerMainControlRecipe("004", <contenttweaker:control_d>, 4.0f, "灵异维度总控", 4.0f);
registerMainControlRecipe("005", <contenttweaker:control_e>, 5.0f, "神圣维度总控", 5.0f);


// ===================== 渲染 ====================
RecipeBuilder.newBuilder("neverium_eye_tear", "neverium_eye", 5) 
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
		
            val posSet_above14 as IBlockPos[] = [
                IBlockPos.create(0, 14, 0)
            ];
            val targetBlock = <stlpigmod:eye_of_empty>;
            val FlameNum = getBlocksInPattern(targetBlock, posSet_above14, ctrl);
            map["FlameNum"] = FlameNum;
			
            if (FlameNum > 1 ) {
                event.setFailed("已展开星空！"); 
                return;
            }

    })
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
	    val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
		
        if (remainHasRing < 1.0f ) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
   		 val world = ctrl.world;
   		 val pos = ctrl.pos;
   		 val lightapos = pos.up(14); 
		 
		   Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:glass>, lightapos); 
   		 });
		 
    	event.preventProgressing("缺少线圈！");
		
		} else if (remainHasMain < 1.0f ) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
   		 val world = ctrl.world;
   		 val pos = ctrl.pos;
   		 val lightapos = pos.up(14); 
		 
		   Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:glass>, lightapos); 
   		 });
		 
    	event.preventProgressing("缺少主机！");
		
		} else if (remainHasControl < 1.0f ) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
   		 val world = ctrl.world;
   		 val pos = ctrl.pos;
   		 val lightapos = pos.up(14); 
		 
		   Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:glass>, lightapos); 
   		 });
		 
    	event.preventProgressing("缺少总控！");
		
		}
	})
		
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        // 新增：补全控制器和map上下文
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
	    val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
        
		
		        val posSet_above14 as IBlockPos[] = [
                IBlockPos.create(0, 14, 0)
            ];
            val targetBlock = <stlpigmod:eye_of_empty>;
            val FlameNum = getBlocksInPattern(targetBlock, posSet_above14, ctrl);
            map["FlameNum"] = FlameNum;
			
        if (remainHasRing > 0.9f && remainHasMain > 0.9f && remainHasControl > 0.9f && FlameNum < 1 ) {

	    val ctrl = event.controller;
        val world = ctrl.world;
        val data = ctrl.customData;
        val map = data.asMap();

   		  val pos = ctrl.pos;
   		  val lightapos = pos.up(14); 
   
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:stlpigmod:eye_of_empty>, lightapos); 
   		 }); 
		 	
        ctrl.customData = data;
    }
	})
		
		
	   
    .setThreadName("星图展开装置") 
    .addRecipeTooltip("星图展开装置运行")
    .addRecipeTooltip("成功装载线圈，主机，总控后会展开星图")
    .build();
	
// ==============================================================================================

// ==============================================================================================
// 【T1 维度组 DimA】 需求线圈温度 ≥ 8500℃
// ==============================================================================================
// 主线分类 (11x) - 任意基础模块可安装
// 111 = 传说宇宙       | 物品ID: <stlpigmod:neverium_miner_plugin_16>
// 112 = 深层宇宙       | 物品ID: <stlpigmod:neverium_miner_plugin_6>
// 113 = 天堂宇宙       | 物品ID: <stlpigmod:neverium_miner_plugin_10>
//
// 金属分类 (12x) - 必须安装【金属模块】
// 121 = 蠕变宇宙       | 物品ID: <stlpigmod:neverium_miner_plugin_4>
//
// 植物分类 (13x) - 必须安装【植物模块】
// 131 = 赫尔维蒂宇宙   | 物品ID: <stlpigmod:neverium_miner_plugin_13>
// ==============================================================================================

// ==============================================================================================
// 【T2 维度组 DimB】 需求线圈温度 ≥ 13000℃
// ==============================================================================================
// 主线分类 (21x) - 任意基础模块可安装
// 211 = 深渊宇宙       | 物品ID: <stlpigmod:neverium_miner_plugin_0>
// 212 = 糖果宇宙       | 物品ID: <stlpigmod:neverium_miner_plugin_2>
// 213 = 晶体宇宙       | 物品ID: <stlpigmod:neverium_miner_plugin_5>
//
// 金属分类 (22x) - 必须安装【金属模块】
// 221 = 爵士宇宙       | 物品ID: <stlpigmod:neverium_miner_plugin_1>
// 222 = 黄金宇宙       | 物品ID: <stlpigmod:neverium_miner_plugin_11>
//
// 植物分类 (23x) - 必须安装【植物模块】
// 231 = 花园宇宙       | 物品ID: <stlpigmod:neverium_miner_plugin_8>
// 232 = 秘境宇宙       | 物品ID: <stlpigmod:neverium_miner_plugin_15>
//
// 灵异分类 (24x) - 必须安装【灵异模块】
// 241 = 玩具宇宙       | 物品ID: <stlpigmod:neverium_miner_plugin_3>
// ==============================================================================================

// ==============================================================================================
// 【T3 维度组 DimC】 需求线圈温度 ≥ 18000℃
// ==============================================================================================
// 主线分类 (31x) - 任意基础模块可安装
// 311 = 月球宇宙       | 物品ID: <stlpigmod:neverium_miner_plugin_14>
// 312 = 暴风宇宙       | 物品ID: <stlpigmod:neverium_miner_plugin_12>
//
// 灵异分类 (34x) - 必须安装【灵异模块】
// 341 = 未知宇宙       | 物品ID: <stlpigmod:neverium_miner_plugin_19>
// 342 = 格瑞克宇宙     | 物品ID: <stlpigmod:neverium_miner_plugin_9>
//
// 神圣分类 (35x) - 必须安装【神圣模块】
// 351 = 符境宇宙       | 物品ID: <stlpigmod:neverium_miner_plugin_17>
// ==============================================================================================

// ==============================================================================================
// 【T4 维度组 DimD】 需求线圈温度 ≥ 22000℃
// ==============================================================================================
// 主线分类 (41x) - 任意基础模块可安装
// 411 = 异位宇宙       | 物品ID: <stlpigmod:neverium_miner_plugin_7>
//
// 神圣分类 (45x) - 必须安装【神圣模块】
// 451 = 塞尔瑞宇宙     | 物品ID: <stlpigmod:neverium_miner_plugin_18>
// ==============================================================================================

// ==============================================================================================
// 【物品ID → 汉化名称 快速对照】
// 0  = 深渊宇宙    1 = 爵士宇宙    2 = 糖果宇宙    3 = 玩具宇宙    4 = 蠕变宇宙
// 5  = 晶体宇宙    6 = 深层宇宙    7 = 异位宇宙    8 = 花园宇宙    9 = 格瑞克宇宙
// 10 = 天堂宇宙   11 = 黄金宇宙   12 = 暴风宇宙   13 = 赫尔维蒂宇宙
// 14 = 月球宇宙   15 = 秘境宇宙   16 = 传说宇宙   17 = 符境宇宙
// 18 = 塞尔瑞宇宙 19 = 未知宇宙
// ==============================================================================================

function registerModControlRecipe(
    recipeIdSuffix as string,        // 配方ID后缀
    modItem as IItemStack,       // 总控物品
    modName as string,           // 总控名称
    modID as float               // 唯一ID
) {

    // ===================== 安装一号模块 =====================
    RecipeBuilder.newBuilder("neverium_eyemodA_" + recipeIdSuffix, "neverium_eye",100)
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
                event.setFailed("正在拆除最后一个模块，无法投入！"); 
                return;
            }
			
            if (remainA == modID || remainB == modID || remainC == modID || remainD == modID) {
                event.setFailed("已有相同模块！"); 
                return;
            }
			
            // 已安装则阻止
            if (remainHasA > 0.9f) {
                event.setFailed("已安装一号模块，无法再投入！"); 
                return;
            }
			
        })
		
        .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			
            val remainHasStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();
			
            map["StartAmount"] = 1.0f;
            ctrl.customData = data; 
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
			
            val remainHasStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();
			
            map["StartAmount"] = 0.0f;
			
            ctrl.customData = data; 
        })

        .addRecipeTooltip("模块装载器运行。")
        .addRecipeTooltip("仅未安装一号模块时可运作。")
        .addRecipeTooltip("安装模块不允许重复。")
        .addRecipeTooltip("模块拆除时无法安装新的模块。")
        .addRecipeTooltip("安装" + modName)
        .addRecipeTooltip("模块识别码：" + modID)
        .setThreadName("模块导入器 #0")
        .build();

    // ===================== 安装二号模块 =====================
    RecipeBuilder.newBuilder("neverium_eyemodB_" + recipeIdSuffix, "neverium_eye",100)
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
                event.setFailed("正在拆除最后一个模块，无法投入！"); 
                return;
            }
			
            if (remainHasA < 1.0f) {
                event.setFailed("未安装一号模块，无法投入！"); 
                return;
            }
			
            if (remainA == modID || remainB == modID || remainC == modID || remainD == modID) {
                event.setFailed("已有相同模块！"); 
                return;
            }
			
            // 已安装则阻止
            if (remainHasB > 0.9f) {
                event.setFailed("已安装二号模块，无法再投入！"); 
                return;
            }
        })
		
        .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			
            val remainHasStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();
			
            map["StartAmount"] = 1.0f;
            ctrl.customData = data; 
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
			
            val remainHasStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();
			
            map["StartAmount"] = 0.0f;
			
            ctrl.customData = data; 
        })

        .addRecipeTooltip("模块装载器运行。")
        .addRecipeTooltip("仅未安装二号模块时可运作。")
        .addRecipeTooltip("安装模块不允许重复。")
        .addRecipeTooltip("模块拆除时无法安装新的模块。")
        .addRecipeTooltip("安装" + modName)
        .addRecipeTooltip("模块识别码：" + modID)
        .setThreadName("模块导入器 #1")
        .build();


    // ===================== 安装三号模块 =====================
    RecipeBuilder.newBuilder("neverium_eyemodC_" + recipeIdSuffix, "neverium_eye",100)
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
                event.setFailed("正在拆除最后一个模块，无法投入！"); 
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
			
            if (remainA == modID || remainB == modID || remainC == modID || remainD == modID) {
                event.setFailed("已有相同模块！"); 
                return;
            }
			
            // 已安装则阻止
            if (remainHasC > 0.9f) {
                event.setFailed("已安装三号模块，无法再投入！"); 
                return;
            }
        })
		
        .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			
            val remainHasStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();
			
            map["StartAmount"] = 1.0f;
            ctrl.customData = data; 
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
			
            val remainHasStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();
			
            map["StartAmount"] = 0.0f;
			
            ctrl.customData = data; 
        })

        .addRecipeTooltip("模块装载器运行。")
        .addRecipeTooltip("仅未安装三号模块时可运作。")
        .addRecipeTooltip("安装模块不允许重复。")
        .addRecipeTooltip("模块拆除时无法安装新的模块。")
        .addRecipeTooltip("安装" + modName)
        .addRecipeTooltip("模块识别码：" + modID)
        .setThreadName("模块导入器 #2")
        .build();
		
    // ===================== 安装四号模块 =====================
    RecipeBuilder.newBuilder("neverium_eyemodD_" + recipeIdSuffix, "neverium_eye",100)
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
                event.setFailed("正在拆除最后一个模块，无法投入！"); 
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
			
            if (remainA == modID || remainB == modID || remainC == modID || remainD == modID) {
                event.setFailed("已有相同模块！"); 
                return;
            }
					
            // 已安装则阻止
            if (remainHasD > 0.9f) {
                event.setFailed("已安装四号模块，无法再投入！"); 
                return;
            }
        })
		
        .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			
            val remainHasStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();
			
            map["StartAmount"] = 1.0f;
            ctrl.customData = data; 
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
			
            val remainHasStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();
			
            map["StartAmount"] = 0.0f;
			
            ctrl.customData = data; 
        })

        .addRecipeTooltip("模块装载器运行。")
        .addRecipeTooltip("仅未安装四号模块时可运作。")
        .addRecipeTooltip("安装模块不允许重复。")
        .addRecipeTooltip("模块拆除时无法安装新的模块。")
        .addRecipeTooltip("安装" + modName)
        .addRecipeTooltip("模块识别码：" + modID)
        .setThreadName("模块导入器 #3")
        .build();
		
    // ——————————————— 拆除四号模块 D ———————————————
    RecipeBuilder.newBuilder("neverium_eyemod_Uninstall_D_" + recipeIdSuffix, "neverium_eye", 100)
        .addItemInput(<draconicevolution:crystal_binder> * 1)
        .addItemOutput(modItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();
            val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
            val remainTypeD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            if (remainHasStart > 0.9f) {
                event.setFailed("安装中，无法拆除！");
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
            ctrl.customData = data;
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            map["HasD"] = 0.0f;
            map["TypeD"] = 0.0f;
            map["FinalAmount"] = 0.0f;

            ctrl.customData = data;
        })
        .addRecipeTooltip("逐步拆除：四号模块")
        .addRecipeTooltip("返还：" + modName)
        .addRecipeTooltip("安装中无法拆除")
        .setThreadName("模块拆除器")
        .build();

    // ——————————————— 拆除三号模块 C ———————————————
    RecipeBuilder.newBuilder("neverium_eyemod_Uninstall_C_" + recipeIdSuffix, "neverium_eye", 100)
        .addItemInput(<draconicevolution:crystal_binder> * 1)
        .addItemOutput(modItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();
            val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
            val remainHasC = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();
            val remainTypeC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();

            if (remainHasStart > 0.9f) {
                event.setFailed("安装中，无法拆除！");
                return;
            }
            if (remainHasD > 0.9f) {
                event.setFailed("请先拆除四号模块！");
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
            ctrl.customData = data;
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            map["HasC"] = 0.0f;
            map["TypeC"] = 0.0f;
            map["FinalAmount"] = 0.0f;

            ctrl.customData = data;
        })
        .addRecipeTooltip("逐步拆除：三号模块")
        .addRecipeTooltip("返还：" + modName)
        .addRecipeTooltip("安装中无法拆除")
        .setThreadName("模块拆除器")
        .build();

    // ——————————————— 拆除二号模块 B ———————————————
    RecipeBuilder.newBuilder("neverium_eyemod_Uninstall_B_" + recipeIdSuffix, "neverium_eye", 100)
        .addItemInput(<draconicevolution:crystal_binder> * 1)
        .addItemOutput(modItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();
            val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
            val remainHasC = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();
            val remainHasB = isNull(map["HasB"]) ? 0.0f : map["HasB"].asFloat();
            val remainTypeB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();

            if (remainHasStart > 0.9f) {
                event.setFailed("安装中，无法拆除！");
                return;
            }
            if (remainHasD > 0.9f || remainHasC > 0.9f) {
                event.setFailed("请先拆除三、四号模块！");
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
            ctrl.customData = data;
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            map["HasB"] = 0.0f;
            map["TypeB"] = 0.0f;
            map["FinalAmount"] = 0.0f;

            ctrl.customData = data;
        })
        .addRecipeTooltip("逐步拆除：二号模块")
        .addRecipeTooltip("返还：" + modName)
        .addRecipeTooltip("安装中无法拆除")
        .setThreadName("模块拆除器")
        .build();

    // ——————————————— 拆除一号模块 A ———————————————
    RecipeBuilder.newBuilder("neverium_eyemod_Uninstall_A_" + recipeIdSuffix, "neverium_eye", 100)
        .addItemInput(<draconicevolution:crystal_binder> * 1)
        .addItemOutput(modItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();
            val remainHasD = isNull(map["HasD"]) ? 0.0f : map["HasD"].asFloat();
            val remainHasC = isNull(map["HasC"]) ? 0.0f : map["HasC"].asFloat();
            val remainHasB = isNull(map["HasB"]) ? 0.0f : map["HasB"].asFloat();
            val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();
            val remainTypeA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();

            if (remainHasStart > 0.9f) {
                event.setFailed("安装中，无法拆除！");
                return;
            }
            if (remainHasD > 0.9f || remainHasC > 0.9f || remainHasB > 0.9f) {
                event.setFailed("请先拆除所有后置模块！");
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
            ctrl.customData = data;
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            map["HasA"] = 0.0f;
            map["TypeA"] = 0.0f;
            map["FinalAmount"] = 0.0f;

            ctrl.customData = data;
        })
        .addRecipeTooltip("逐步拆除：一号模块")
        .addRecipeTooltip("返还：" + modName)
        .addRecipeTooltip("安装中无法拆除")
        .setThreadName("模块拆除器")
        .build();
		
}


// ==============================================================================================
// 【T1 维度组 DimA】 需求线圈温度 ≥ 8500℃
// ==============================================================================================
registerModControlRecipe("001", <stlpigmod:neverium_miner_plugin:16>, "传说宇宙采矿模块", 111.0);
registerModControlRecipe("002", <stlpigmod:neverium_miner_plugin:6>,  "深层宇宙采矿模块", 112.0);
registerModControlRecipe("003", <stlpigmod:neverium_miner_plugin:10>, "天堂宇宙采矿模块", 113.0);
registerModControlRecipe("004", <stlpigmod:neverium_miner_plugin:4>,  "蠕变宇宙采矿模块", 121.0);
registerModControlRecipe("005", <stlpigmod:neverium_miner_plugin:13>, "赫尔维蒂宇宙采矿模块", 131.0);

// ==============================================================================================
// 【T2 维度组 DimB】 需求线圈温度 ≥ 13000℃
// ==============================================================================================
registerModControlRecipe("006", <stlpigmod:neverium_miner_plugin>,  "深渊宇宙采矿模块", 211.0);
registerModControlRecipe("007", <stlpigmod:neverium_miner_plugin:2>,  "糖果宇宙采矿模块", 212.0);
registerModControlRecipe("008", <stlpigmod:neverium_miner_plugin:5>,  "晶体宇宙采矿模块", 213.0);
registerModControlRecipe("009", <stlpigmod:neverium_miner_plugin:1>,  "爵士宇宙采矿模块", 221.0);
registerModControlRecipe("010", <stlpigmod:neverium_miner_plugin:11>, "黄金宇宙采矿模块", 222.0);
registerModControlRecipe("011", <stlpigmod:neverium_miner_plugin:8>,  "花园宇宙采矿模块", 231.0);
registerModControlRecipe("012", <stlpigmod:neverium_miner_plugin:15>, "秘境宇宙采矿模块", 232.0);
registerModControlRecipe("013", <stlpigmod:neverium_miner_plugin:3>,  "玩具宇宙采矿模块", 241.0);

// ==============================================================================================
// 【T3 维度组 DimC】 需求线圈温度 ≥ 18000℃
// ==============================================================================================
registerModControlRecipe("014", <stlpigmod:neverium_miner_plugin:14>, "月球宇宙采矿模块", 311.0);
registerModControlRecipe("015", <stlpigmod:neverium_miner_plugin:12>, "暴风宇宙采矿模块", 312.0);
registerModControlRecipe("016", <stlpigmod:neverium_miner_plugin:19>, "未知宇宙采矿模块", 341.0);
registerModControlRecipe("017", <stlpigmod:neverium_miner_plugin:9>,  "格瑞克宇宙采矿模块", 342.0);
registerModControlRecipe("018", <stlpigmod:neverium_miner_plugin:17>, "符境宇宙采矿模块", 351.0);

// ==============================================================================================
// 【T4 维度组 DimD】 需求线圈温度 ≥ 22000℃
// ==============================================================================================
registerModControlRecipe("019", <stlpigmod:neverium_miner_plugin:7>,  "异位宇宙采矿模块", 411.0);
registerModControlRecipe("020", <stlpigmod:neverium_miner_plugin:18>, "塞尔瑞宇宙采矿模块", 451.0);



// ==============================================================================================
// ==============================================================================================
// ========================================= 配方 ===============================================
// ==============================================================================================
// 采矿生产线 - 4线程 对应4个模块槽位 A B C D
// 线程0 → 只看A槽
// 线程1 → 只看B槽
// 线程2 → 只看C槽
// 线程3 → 只看D槽
// ==============================================================================================
function registerForgeRecipe(threadId as string, Slot as float) {
    val threadDisplayName = "采矿线程 #" + threadId; 
    val HotNumThreadName = threadDisplayName;
    val HotNumThread = FactoryRecipeThread.createCoreThread(HotNumThreadName);
    MachineModifier.addCoreThread("neverium_eye", HotNumThread); 



    //传说宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_111_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:high_precasia_stone> * 256)
        .addItemOutput(<aoa3:low_precasia_stone> * 256)
        .addItemOutput(<aoa3:skullbone_fragments_ore> * 64)
        .addItemOutput(<aoa3:chestbone_fragments_ore> * 64)
        .addItemOutput(<aoa3:footbone_fragments_ore> * 64)
        .addItemOutput(<aoa3:legbone_fragments_ore> * 64)
        .addItemOutput(<aoa3:stranglewood_sapling> * 32)
        .addItemOutput(<aoa3:lucalus_sapling> * 32)
        .addItemOutput(<aoa3:tangle_thorns> * 32)
        .addItemOutput(<aoa3:jungle_thorns> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 2500)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
            if (EOETier < 1) {
                event.setFailed("机器等级至少需要T1！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 111.0f) {
                    event.setFailed("未安装传说宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 111.0f) {
                    event.setFailed("未安装传说宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 111.0f) {
                    event.setFailed("未安装传说宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 111.0f) {
                    event.setFailed("未安装传说宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 75.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 75.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产传说宇宙物质中...");
        })
        .addRecipeTooltip("需要传说宇宙采矿模块（识别码：111.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（75.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //深层宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_112_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:deeplands_stone> * 256)
        .addItemOutput(<aoa3:charged_runium_ore> * 64)
        .addItemOutput(<stlpigmod:deepium_ore> * 64)
        .addItemOutput(<aoa3:deep_case> * 64)
        .addItemOutput(<aoa3:deep_crystal> * 64)
        .addItemOutput(<aoa3:decayed_glass> * 64)
        .addItemOutput(<aoa3:skeletal_block> * 64)
        .addItemOutput(<aoa3:deep_blooms> * 32)
        .addItemOutput(<aoa3:deep_grass> * 32)	
        .addItemOutput(<aoa3:dense_rock> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 2500)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
            if (EOETier < 1) {
                event.setFailed("机器等级至少需要T1！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 112.0f) {
                    event.setFailed("未安装深层宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 112.0f) {
                    event.setFailed("未安装深层宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 112.0f) {
                    event.setFailed("未安装深层宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 112.0f) {
                    event.setFailed("未安装深层宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 75.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 75.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产深层宇宙物质中...");
        })
        .addRecipeTooltip("需要深层宇宙采矿模块（识别码：112.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（75.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build(); 

    //天堂宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_113_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:haven_stone> * 256)
        .addItemOutput(<aoa3:haven_dirt> * 256)
        .addItemOutput(<aoa3:crystallite_ore> * 64)
        .addItemOutput(<aoa3:haven_glass> * 32)
        .addItemOutput(<aoa3:blue_haven_sapling> * 32)
        .addItemOutput(<aoa3:pink_haven_sapling> * 32)
        .addItemOutput(<aoa3:purple_haven_sapling> * 32)
        .addItemOutput(<aoa3:red_haven_sapling> * 32)
        .addItemOutput(<aoa3:turquoise_haven_sapling> * 32)
        .addItemOutput(<aoa3:yellow_haven_sapling> * 32)
        .addItemOutput(<aoa3:haven_grass_plant> * 32)
        .addItemOutput(<aoa3:floating_stone> * 8)
        .addItemOutput(<aoa3:voliant_heart> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 2500)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
            if (EOETier < 1) {
                event.setFailed("机器等级至少需要T1！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 113.0f) {
                    event.setFailed("未安装天堂宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 113.0f) {
                    event.setFailed("未安装天堂宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 113.0f) {
                    event.setFailed("未安装天堂宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 113.0f) {
                    event.setFailed("未安装天堂宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 75.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 75.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产天堂宇宙物质中...");
        })
        .addRecipeTooltip("需要天堂宇宙采矿模块（识别码：113.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（75.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //蠕变宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_121_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:creep_stone> * 256)
        .addItemOutput(<aoa3:creeponia_dirt> * 256)
        .addItemOutput(<aoa3:gemenyte_ore> * 64)
        .addItemOutput(<aoa3:jewelyte_ore> * 64)
        .addItemOutput(<aoa3:ornamyte_ore> * 64)
        .addItemOutput(<aoa3:creep_crystal> * 32)
        .addItemOutput(<aoa3:creep_sapling> * 32)
        .addItemOutput(<aoa3:creep_flowers> * 32)
        .addItemOutput(<aoa3:unstable_gunpowder> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 2500)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
			
            val MainControlType = isNull(map["MainControlType"]) ? 0.0f : map["MainControlType"].asFloat();
		    val ControlName = isNull(map["MainControlName"]) ? "无" : map["MainControlName"].asString();
            if (MainControlType != 2.0f) {
                event.setFailed("总控类型不对应！需要金属维度总控！当前总控类型：" + ControlName);
                return;
            }
			
            if (EOETier < 1) {
                event.setFailed("机器等级至少需要T1！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 121.0f) {
                    event.setFailed("未安装蠕变宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 121.0f) {
                    event.setFailed("未安装蠕变宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 121.0f) {
                    event.setFailed("未安装蠕变宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 121.0f) {
                    event.setFailed("未安装蠕变宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 75.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 75.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产蠕变宇宙物质中...");
        })
        .addRecipeTooltip("需要蠕变宇宙采矿模块（识别码：121.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（75.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //赫尔维蒂宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_131_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:lelyetia_stone> * 256)
        .addItemOutput(<aoa3:lelyetian_glass> * 32)
        .addItemOutput(<aoa3:lelyetia_bricks> * 32)
        .addItemOutput(<aoa3:churry_sapling> * 32)
        .addItemOutput(<aoa3:achony_sapling> * 32)
        .addItemOutput(<aoa3:orange_spores> * 8)
        .addItemOutput(<aoa3:yellow_spores> * 8)
        .addItemOutput(<aoa3:zhinx_dust> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 2500)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
			
            val MainControlType = isNull(map["MainControlType"]) ? 0.0f : map["MainControlType"].asFloat();
		    val ControlName = isNull(map["MainControlName"]) ? "无" : map["MainControlName"].asString();
            if (MainControlType != 3.0f) {
                event.setFailed("总控类型不对应！需要植物维度总控！当前总控类型：" + ControlName);
                return;
            }
			
            if (EOETier < 1) {
                event.setFailed("机器等级至少需要T1！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 131.0f) {
                    event.setFailed("未安装赫尔维蒂宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 131.0f) {
                    event.setFailed("未安装赫尔维蒂宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 131.0f) {
                    event.setFailed("未安装赫尔维蒂宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 131.0f) {
                    event.setFailed("未安装赫尔维蒂宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 75.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 75.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产赫尔维蒂宇宙物质中...");
        })
        .addRecipeTooltip("需要赫尔维蒂宇宙采矿模块（识别码：131.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（75.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //深渊宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_211_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:abyss_stone> * 256)
        .addItemOutput(<aoa3:bloodstone_ore> * 64)
        .addItemOutput(<aoa3:tentacles> * 32)
        .addItemOutput(<aoa3:eyebush_sapling> * 32)
        .addItemOutput(<aoa3:eye_hanger_sapling> * 32)
        .addItemOutput(<aoa3:shadow_sapling> * 32)
        .addItemOutput(<aoa3:bloodtwister_sapling> * 32)
        .addItemOutput(<aoa3:nightmare_flakes> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 5000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
            if (EOETier < 2) {
                event.setFailed("机器等级至少需要T2！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 211.0f) {
                    event.setFailed("未安装深渊宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 211.0f) {
                    event.setFailed("未安装深渊宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 211.0f) {
                    event.setFailed("未安装深渊宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 211.0f) {
                    event.setFailed("未安装深渊宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 150.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 150.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产深渊宇宙物质中...");
        })
        .addRecipeTooltip("需要深渊宇宙采矿模块（识别码：211.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（150.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //糖果宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_212_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:candyland_dirt> * 256)
        .addItemOutput(<aoa3:chocolate_block> * 64)
        .addItemOutput(<aoa3:white_chocolate_block> * 64)
        .addItemOutput(<aoa3:dark_chocolate_block> * 64)
        .addItemOutput(<aoa3:white_candy> * 64)
        .addItemOutput(<aoa3:red_candy> * 64)
        .addItemOutput(<aoa3:green_candy> * 64)
        .addItemOutput(<aoa3:plastic_stick> * 32)
        .addItemOutput(<aoa3:candy_tube> * 32)
        .addItemOutput(<aoa3:plastic> * 32)
        .addItemOutput(<aoa3:aqua_cotton_candy> * 32)
        .addItemOutput(<aoa3:pink_cotton_candy> * 32)
        .addItemOutput(<aoa3:sour_gummy> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 5000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
            if (EOETier < 2) {
                event.setFailed("机器等级至少需要T2！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 212.0f) {
                    event.setFailed("未安装糖果宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 212.0f) {
                    event.setFailed("未安装糖果宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 212.0f) {
                    event.setFailed("未安装糖果宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 212.0f) {
                    event.setFailed("未安装糖果宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 150.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 150.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产糖果宇宙物质中...");
        })
        .addRecipeTooltip("需要糖果宇宙采矿模块（识别码：212.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（150.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //晶体宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_213_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:crystevia_stone> * 256)
        .addItemOutput(<aoa3:crystevia_bricks> * 64)
        .addItemOutput(<aoa3:blue_crystal_ore> * 64)
        .addItemOutput(<aoa3:red_crystal_ore> * 64)
        .addItemOutput(<aoa3:white_crystal_ore> * 64)
        .addItemOutput(<aoa3:green_crystal_ore> * 64)
        .addItemOutput(<aoa3:yellow_crystal_ore> * 64)
        .addItemOutput(<aoa3:purple_crystal_ore> * 64)
        .addItemOutput(<aoa3:blue_crystal_block> * 64)
        .addItemOutput(<aoa3:red_crystal_block> * 64)
        .addItemOutput(<aoa3:white_crystal_block> * 64)
        .addItemOutput(<aoa3:green_crystal_block> * 64)
        .addItemOutput(<aoa3:yellow_crystal_block> * 64)
        .addItemOutput(<aoa3:purple_crystal_block> * 64)
        .addItemOutput(<aoa3:blue_druse> * 32)
        .addItemOutput(<aoa3:red_druse> * 32)
        .addItemOutput(<aoa3:white_druse> * 32)
        .addItemOutput(<aoa3:green_druse> * 32)
        .addItemOutput(<aoa3:yellow_druse> * 32)
        .addItemOutput(<aoa3:purple_druse> * 32)
        .addFluidOutput(<liquid:raw_starmatter> * 5000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
            if (EOETier < 2) {
                event.setFailed("机器等级至少需要T2！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 213.0f) {
                    event.setFailed("未安装晶体宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 213.0f) {
                    event.setFailed("未安装晶体宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 213.0f) {
                    event.setFailed("未安装晶体宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 213.0f) {
                    event.setFailed("未安装晶体宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 150.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 150.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产晶体宇宙物质中...");
        })
        .addRecipeTooltip("需要晶体宇宙采矿模块（识别码：213.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（150.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //爵士宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_221_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:baron_stone> * 256)
        .addItemOutput(<aoa3:barathos_hellstone> * 256)
        .addItemOutput(<aoa3:varsium_ore> * 64)
        .addItemOutput(<aoa3:baronyte_ore> * 64)
        .addItemOutput(<aoa3:blazium_ore> * 64)
        .addItemOutput(<aoa3:baron_glass> * 64)
        .addItemOutput(<aoa3:baron_bricks> * 32)
        .addItemOutput(<aoa3:hive_chunk> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 5000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
			
            val MainControlType = isNull(map["MainControlType"]) ? 0.0f : map["MainControlType"].asFloat();
		    val ControlName = isNull(map["MainControlName"]) ? "无" : map["MainControlName"].asString();
            if (MainControlType != 2.0f) {
                event.setFailed("总控类型不对应！需要金属维度总控！当前总控类型：" + ControlName);
                return;
            }
			
            if (EOETier < 2) {
                event.setFailed("机器等级至少需要T2！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 221.0f) {
                    event.setFailed("未安装爵士宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 221.0f) {
                    event.setFailed("未安装爵士宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 221.0f) {
                    event.setFailed("未安装爵士宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 221.0f) {
                    event.setFailed("未安装爵士宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 150.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 150.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产爵士宇宙物质中...");
        })
        .addRecipeTooltip("需要爵士宇宙采矿模块（识别码：221.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（150.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //黄金宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_222_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:iromine_stone> * 256)
        .addItemOutput(<aoa3:lyon_ore> * 64)
        .addItemOutput(<aoa3:iro_glass> * 64)
        .addItemOutput(<aoa3:lurchians> * 32)
        .addItemOutput(<aoa3:irodust_sapling> * 32)
        .addItemOutput(<aoa3:lurchians> * 32)
        .addItemOutput(<aoa3:irogold_sapling> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 5000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
			
            val MainControlType = isNull(map["MainControlType"]) ? 0.0f : map["MainControlType"].asFloat();
		    val ControlName = isNull(map["MainControlName"]) ? "无" : map["MainControlName"].asString();
            if (MainControlType != 2.0f) {
                event.setFailed("总控类型不对应！需要金属维度总控！当前总控类型：" + ControlName);
                return;
            }
			
            if (EOETier < 2) {
                event.setFailed("机器等级至少需要T2！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 222.0f) {
                    event.setFailed("未安装黄金宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 222.0f) {
                    event.setFailed("未安装黄金宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 222.0f) {
                    event.setFailed("未安装黄金宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 222.0f) {
                    event.setFailed("未安装黄金宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 150.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 150.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产黄金宇宙物质中...");
        })
        .addRecipeTooltip("需要黄金宇宙采矿模块（识别码：222.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（150.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //花园宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_231_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:gardencia_stone> * 256)
        .addItemOutput(<aoa3:gardencia_dirt> * 256)
        .addItemOutput(<aoa3:gardencian_glass> * 64)
        .addItemOutput(<aoa3:gardencia_bricks> * 64)
        .addItemOutput(<aoa3:garden_grass> * 32)
        .addItemOutput(<aoa3:daileers> * 32)
        .addItemOutput(<aoa3:lylips> * 32)
        .addItemOutput(<aoa3:rosid_root> * 8)
        .addItemOutput(<aoa3:small_blue_petal> * 8)
        .addItemOutput(<aoa3:small_red_petal> * 8)
        .addItemOutput(<aoa3:small_green_petal> * 8)
        .addItemOutput(<aoa3:small_purple_petal> * 8)
        .addItemOutput(<aoa3:small_orange_petal> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 5000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
			
            val MainControlType = isNull(map["MainControlType"]) ? 0.0f : map["MainControlType"].asFloat();
		    val ControlName = isNull(map["MainControlName"]) ? "无" : map["MainControlName"].asString();
            if (MainControlType != 3.0f) {
                event.setFailed("总控类型不对应！需要植物维度总控！当前总控类型：" + ControlName);
                return;
            }
			
            if (EOETier < 2) {
                event.setFailed("机器等级至少需要T2！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 231.0f) {
                    event.setFailed("未安装花园宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 231.0f) {
                    event.setFailed("未安装花园宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 231.0f) {
                    event.setFailed("未安装花园宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 231.0f) {
                    event.setFailed("未安装花园宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 150.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 150.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产花园宇宙物质中...");
        })
        .addRecipeTooltip("需要花园宇宙采矿模块（识别码：231.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（150.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //秘境宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_232_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:mysterium_stone> * 256)
        .addItemOutput(<aoa3:mysterium_dirt> * 256)
        .addItemOutput(<aoa3:mystite_ore> * 64)
        .addItemOutput(<aoa3:blue_shroom> * 32)
        .addItemOutput(<aoa3:green_shroom> * 32)
        .addItemOutput(<aoa3:orange_shroom> * 32)
        .addItemOutput(<aoa3:purple_shroom> * 32)
        .addItemOutput(<aoa3:yellow_shroom> * 32)
        .addItemOutput(<aoa3:shroom_stem> * 32)
        .addItemOutput(<aoa3:mushroom_spores> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 5000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
			
            val MainControlType = isNull(map["MainControlType"]) ? 0.0f : map["MainControlType"].asFloat();
		    val ControlName = isNull(map["MainControlName"]) ? "无" : map["MainControlName"].asString();
            if (MainControlType != 3.0f) {
                event.setFailed("总控类型不对应！需要植物维度总控！当前总控类型：" + ControlName);
                return;
            }
			
            if (EOETier < 2) {
                event.setFailed("机器等级至少需要T2！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 232.0f) {
                    event.setFailed("未安装秘境宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 232.0f) {
                    event.setFailed("未安装秘境宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 232.0f) {
                    event.setFailed("未安装秘境宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 232.0f) {
                    event.setFailed("未安装秘境宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 150.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 150.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产秘境宇宙物质中...");
        })
        .addRecipeTooltip("需要秘境宇宙采矿模块（识别码：232.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（150.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //玩具宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_241_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:celeve_dirt> * 256)
        .addItemOutput(<aoa3:blue_celevus_sapling> * 32)
        .addItemOutput(<aoa3:yellow_celevus_sapling> * 32)
        .addItemOutput(<aoa3:red_celevus_sapling> * 32)
        .addItemOutput(<aoa3:green_celevus_sapling> * 32)
        .addItemOutput(<aoa3:purple_celevus_sapling> * 32)
        .addItemOutput(<aoa3:circus_coin> * 8)
        .addItemOutput(<aoa3:confetti_pile> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 5000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
			
            val MainControlType = isNull(map["MainControlType"]) ? 0.0f : map["MainControlType"].asFloat();
		    val ControlName = isNull(map["MainControlName"]) ? "无" : map["MainControlName"].asString();
            if (MainControlType != 4.0f) {
                event.setFailed("总控类型不对应！需要灵异维度总控！当前总控类型：" + ControlName);
                return;
            }
			
            if (EOETier < 2) {
                event.setFailed("机器等级至少需要T2！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 241.0f) {
                    event.setFailed("未安装玩具宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 241.0f) {
                    event.setFailed("未安装玩具宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 241.0f) {
                    event.setFailed("未安装玩具宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 241.0f) {
                    event.setFailed("未安装玩具宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 150.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 150.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产玩具宇宙物质中...");
        })
        .addRecipeTooltip("需要玩具宇宙采矿模块（识别码：241.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（150.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //月球宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_311_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:lunasole_dirt> * 256)
        .addItemOutput(<aoa3:lunalyte_dirt> * 256)
        .addItemOutput(<stlpigmod:lunasole_floatium_ore> * 64)
        .addItemOutput(<stlpigmod:lunalyte_floatium_ore> * 64)
        .addItemOutput(<aoa3:lunar_orb> * 64)
        .addItemOutput(<aoa3:moonlight_orb> * 64)
        .addItemOutput(<aoa3:lunar_bricks> * 64)
        .addItemOutput(<aoa3:lunar_glass> * 64)
        .addItemOutput(<aoa3:lunicia_sapling> * 32)
        .addItemOutput(<aoa3:lunosso_sapling> * 32)
        .addItemOutput(<aoa3:orbulon> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 10000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
            if (EOETier < 3) {
                event.setFailed("机器等级至少需要T3！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 311.0f) {
                    event.setFailed("未安装月球宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 311.0f) {
                    event.setFailed("未安装月球宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 311.0f) {
                    event.setFailed("未安装月球宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 311.0f) {
                    event.setFailed("未安装月球宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 300.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 300.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产月球宇宙物质中...");
        })
        .addRecipeTooltip("需要月球宇宙采矿模块（识别码：311.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（300.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //暴风宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_312_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:borean_stone> * 256)
        .addItemOutput(<aoa3:borean_dirt> * 256)	
        .addItemOutput(<stlpigmod:quantum_ore> * 64)
        .addItemOutput(<aoa3:coral_bricks> * 64)
        .addItemOutput(<aoa3:aquatic_glass> * 64)
        .addItemOutput(<aoa3:white_coral> * 64)
        .addItemOutput(<aoa3:blue_coral> * 64)
        .addItemOutput(<aoa3:pink_coral> * 64)
        .addItemOutput(<aoa3:green_coral> * 64)
        .addItemOutput(<aoa3:yellow_coral> * 64)
        .addItemOutput(<aoa3:orange_coral> * 64)
        .addItemOutput(<aoa3:coral_stone> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 10000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
            if (EOETier < 3) {
                event.setFailed("机器等级至少需要T3！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 312.0f) {
                    event.setFailed("未安装暴风宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 312.0f) {
                    event.setFailed("未安装暴风宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 312.0f) {
                    event.setFailed("未安装暴风宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 312.0f) {
                    event.setFailed("未安装暴风宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 300.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 300.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产暴风宇宙物质中...");
        })
        .addRecipeTooltip("需要暴风宇宙采矿模块（识别码：312.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（300.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //未知宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_341_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:toxic_stone> * 256)
        .addItemOutput(<aoa3:toxic_dirt> * 256)
        .addItemOutput(<aoa3:vox_log> * 64)
        .addItemOutput(<aoa3:vox_glass> * 64)
        .addItemOutput(<aoa3:vox_shroom> * 32)
        .addItemOutput(<aoa3:dead_grass> * 32)
        .addItemOutput(<aoa3:toxic_lump> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 10000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
			
            val MainControlType = isNull(map["MainControlType"]) ? 0.0f : map["MainControlType"].asFloat();
		    val ControlName = isNull(map["MainControlName"]) ? "无" : map["MainControlName"].asString();
            if (MainControlType != 4.0f) {
                event.setFailed("总控类型不对应！需要灵异维度总控！当前总控类型：" + ControlName);
                return;
            }
			
            if (EOETier < 3) {
                event.setFailed("机器等级至少需要T3！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 341.0f) {
                    event.setFailed("未安装未知宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 341.0f) {
                    event.setFailed("未安装未知宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 341.0f) {
                    event.setFailed("未安装未知宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 341.0f) {
                    event.setFailed("未安装未知宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 300.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 300.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产未知宇宙物质中...");
        })
        .addRecipeTooltip("需要未知宇宙采矿模块（识别码：341.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（300.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();

    //格瑞克宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_342_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:greckon_stone> * 256)
        .addItemOutput(<aoa3:greckon_dirt> * 256)
        .addItemOutput(<aoa3:ghastly_ore> * 64)
        .addItemOutput(<aoa3:ghoulish_ore> * 64)
        .addItemOutput(<aoa3:haunted_sapling> * 32)
        .addItemOutput(<aoa3:ghoulasm> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 10000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
			
            val MainControlType = isNull(map["MainControlType"]) ? 0.0f : map["MainControlType"].asFloat();
		    val ControlName = isNull(map["MainControlName"]) ? "无" : map["MainControlName"].asString();
            if (MainControlType != 4.0f) {
                event.setFailed("总控类型不对应！需要灵异维度总控！当前总控类型：" + ControlName);
                return;
            }
			
            if (EOETier < 3) {
                event.setFailed("机器等级至少需要T3！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 342.0f) {
                    event.setFailed("未安装格瑞克宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 342.0f) {
                    event.setFailed("未安装格瑞克宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 342.0f) {
                    event.setFailed("未安装格瑞克宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 342.0f) {
                    event.setFailed("未安装格瑞克宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 300.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 300.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产格瑞克宇宙物质中...");
        })
        .addRecipeTooltip("需要格瑞克宇宙采矿模块（识别码：342.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（300.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();

    //符境宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_351_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:runic_stone> * 256)
        .addItemOutput(<aoa3:elecanium_ore> * 64)
        .addItemOutput(<aoa3:runic_construct_bricks> * 64)
        .addItemOutput(<aoa3:runic_glass> * 64)
        .addItemOutput(<aoa3:runic_sapling> * 32)
        .addItemOutput(<aoa3:runic_bush> * 32)
        .addItemOutput(<aoa3:magias> * 32)
        .addItemOutput(<aoa3:rune_bulbs> * 32)
        .addItemOutput(<aoa3:mega_rune_fragment_blue> * 8)
        .addItemOutput(<aoa3:mega_rune_fragment_red> * 8)
        .addItemOutput(<aoa3:mega_rune_fragment_yellow> * 8)
        .addItemOutput(<aoa3:mega_rune_fragment_green> * 8)
        .addItemOutput(<aoa3:runic_energy> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 10000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
			
            val MainControlType = isNull(map["MainControlType"]) ? 0.0f : map["MainControlType"].asFloat();
		    val ControlName = isNull(map["MainControlName"]) ? "无" : map["MainControlName"].asString();
            if (MainControlType != 5.0f) {
                event.setFailed("总控类型不对应！需要神圣维度总控！当前总控类型：" + ControlName);
                return;
            }
			
            if (EOETier < 3) {
                event.setFailed("机器等级至少需要T3！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 351.0f) {
                    event.setFailed("未安装符境宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 351.0f) {
                    event.setFailed("未安装符境宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 351.0f) {
                    event.setFailed("未安装符境宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 351.0f) {
                    event.setFailed("未安装符境宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 300.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 300.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产符境宇宙物质中...");
        })
        .addRecipeTooltip("需要符境宇宙采矿模块（识别码：351.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（300.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();

    //异位宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_411_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:dustopia_stone> * 256)
        .addItemOutput(<aoa3:dustopia_dirt> * 256)	
        .addItemOutput(<stlpigmod:final_catalyze_ore> * 64)	
        .addItemOutput(<aoa3:dawnwood_sapling> * 32)
        .addItemOutput(<aoa3:dawn_bush> * 32)
        .addItemOutput(<aoa3:dawn_flower> * 32)
        .addItemOutput(<aoa3:dawn_grass> * 32)
        .addItemOutput(<aoa3:darkly_powder> * 8)
        .addItemOutput(<aoa3:primordial_skull> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 20000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
            if (EOETier < 4) {
                event.setFailed("机器等级至少需要T4！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 411.0f) {
                    event.setFailed("未安装异位宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 411.0f) {
                    event.setFailed("未安装异位宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 411.0f) {
                    event.setFailed("未安装异位宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 411.0f) {
                    event.setFailed("未安装异位宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 600.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 600.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产异位宇宙物质中...");
        })
        .addRecipeTooltip("需要异位宇宙采矿模块（识别码：411.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（600.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //塞尔瑞宇宙
    RecipeBuilder.newBuilder("neverium_eyemod_Miner_451_" + threadId, "neverium_eye", 3200)
        .addFluidInput(<liquid:sun_out_liquids> * 10000)
        .addFluidInput(<liquid:nv_liquids> * 5000)
        .addItemOutput(<aoa3:shyrelands_stone> * 256)
        .addItemOutput(<aoa3:shyregem_ore> * 64)
        .addItemOutput(<aoa3:shyrestone_ore> * 64)
        .addItemOutput(<aoa3:yellow_shyre_bricks> * 64)
        .addItemOutput(<aoa3:white_shyre_bricks> * 64)
        .addItemOutput(<aoa3:shyre_glass> * 64)
        .addItemOutput(<aoa3:shyre_weed> * 32)
        .addItemOutput(<aoa3:shyre_sapling> * 32)
        .addItemOutput(<aoa3:bright_shyre_sapling> * 32)
        .addItemOutput(<aoa3:whitewashing_solution> * 8)
        .addFluidOutput(<liquid:raw_starmatter> * 20000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainHasControl = isNull(map["HasMainControl"]) ? 0.0f : map["HasMainControl"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
            val remainA = isNull(map["TypeA"]) ? 0.0f : map["TypeA"].asFloat();
            val remainB = isNull(map["TypeB"]) ? 0.0f : map["TypeB"].asFloat();
            val remainC = isNull(map["TypeC"]) ? 0.0f : map["TypeC"].asFloat();
            val remainD = isNull(map["TypeD"]) ? 0.0f : map["TypeD"].asFloat();

            val EOETier = getTierByHeat(RingTAmount);
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
            }
            if (remainHasControl < 1.0f) {
                event.setFailed("未安装总控！");
                return;
            }
			
            val MainControlType = isNull(map["MainControlType"]) ? 0.0f : map["MainControlType"].asFloat();
		    val ControlName = isNull(map["MainControlName"]) ? "无" : map["MainControlName"].asString();
            if (MainControlType != 5.0f) {
                event.setFailed("总控类型不对应！需要神圣维度总控！当前总控类型：" + ControlName);
                return;
            }
			
            if (EOETier < 4) {
                event.setFailed("机器等级至少需要T4！当前线圈耐热：" + RingTAmount + "/℃，等级：Tier" + EOETier);
                return;
            }

            // ====================== 核心：每个线程只检查自己的槽 ======================
            if (Slot == 0.0f) {
                // 线程0 → 只看A槽
                if (remainA != 451.0f) {
                    event.setFailed("未安装塞尔瑞宇宙模块");
                    return;
                }
            } 
            else if (Slot == 1.0f) {
                // 线程1 → 只看B槽
                if (remainB != 451.0f) {
                    event.setFailed("未安装塞尔瑞宇宙模块");
                    return;
                }
            }
            else if (Slot == 2.0f) {
                // 线程2 → 只看C槽
                if (remainC != 451.0f) {
                    event.setFailed("未安装塞尔瑞宇宙模块");
                    return;
                }
            }
            else if (Slot == 3.0f) {
                // 线程3 → 只看D槽
                if (remainD != 451.0f) {
                    event.setFailed("未安装塞尔瑞宇宙模块");
                    return;
                }
            }

        })

    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
		
        val speedEOE = (1.0f / EOETier);
    
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedEOE , 1, false).build());
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 600.0f;
		
		if (remainBio < NeedBio) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val EOETier = getTierByHeat(RingTAmount);
	    val NeedBio = EOETier * EOETier * 600.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("生产塞尔瑞宇宙物质中...");
        })
        .addRecipeTooltip("需要塞尔瑞宇宙采矿模块（识别码：451.0）")
        .addRecipeTooltip("所需时间：（3200 ÷ 机器等级） t ")
        .addRecipeTooltip("能量消耗：（600.0Bio * 机器等级²）/t。")
        .setThreadName(threadDisplayName) 
        .build();
} 

registerForgeRecipe("0",0.0f);
registerForgeRecipe("1",1.0f);
registerForgeRecipe("2",2.0f);
registerForgeRecipe("3",3.0f);