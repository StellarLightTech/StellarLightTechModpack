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
MachineModifier.setMaxThreads("blackmachine",0);

//
val MainInputThreadName = "主机装配器";
val MainInputThread = FactoryRecipeThread.createCoreThread(MainInputThreadName);
MachineModifier.addCoreThread("blackmachine", MainInputThread);

//
val MainOutputThreadName = "主机拆除器";
val MainOutputThread = FactoryRecipeThread.createCoreThread(MainOutputThreadName);
MachineModifier.addCoreThread("blackmachine", MainOutputThread);

//
val CraftThreadName = "黑洞模拟室";
val CraftThread = FactoryRecipeThread.createCoreThread(CraftThreadName);
MachineModifier.addCoreThread("blackmachine", CraftThread);

//
val CheckThreadName = "黑洞构造仓";
val CheckThread = FactoryRecipeThread.createCoreThread(CheckThreadName);
MachineModifier.addCoreThread("blackmachine", CheckThread);

//
val SkillThreadName = "黑洞物质吸收线程";
val SkillThread = FactoryRecipeThread.createCoreThread(SkillThreadName);
MachineModifier.addCoreThread("blackmachine", SkillThread);

//
val TechThreadName = "维护线程";
val TechThread = FactoryRecipeThread.createCoreThread(TechThreadName);
MachineModifier.addCoreThread("blackmachine", TechThread);

//
val BioInThreadName = "能源输入主线";
val BioInThread = FactoryRecipeThread.createCoreThread(BioInThreadName);
MachineModifier.addCoreThread("blackmachine", BioInThread);

//
val BioInAThreadName = "10倍能源输入主线";
val BioInAThread = FactoryRecipeThread.createCoreThread(BioInAThreadName);
MachineModifier.addCoreThread("blackmachine", BioInAThread);

//
val BioInBThreadName = "200倍能源输入主线";
val BioInBThread = FactoryRecipeThread.createCoreThread(BioInBThreadName);
MachineModifier.addCoreThread("blackmachine", BioInBThread);

//
val BioInCThreadName = "4000倍能源输入主线";
val BioInCThread = FactoryRecipeThread.createCoreThread(BioInCThreadName);
MachineModifier.addCoreThread("blackmachine", BioInCThread);

//
val BioInDThreadName = "80000倍能源输入主线";
val BioInDThread = FactoryRecipeThread.createCoreThread(BioInDThreadName);
MachineModifier.addCoreThread("blackmachine", BioInDThread);

//
val BioInEThreadName = "1600000倍能源输入主线";
val BioInEThread = FactoryRecipeThread.createCoreThread(BioInEThreadName);
MachineModifier.addCoreThread("blackmachine", BioInEThread);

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

MMEvents.onControllerGUIRender("blackmachine", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
    val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
    val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
	
    val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
    val remainHasStar = isNull(map["StarNum"]) ? 0.0f : map["StarNum"].asFloat();	
    val remainHasAstra = isNull(map["AstraNum"]) ? 0.0f : map["AstraNum"].asFloat();	
	
    val MainName = isNull(map["MainName"]) ? "无" : map["MainName"].asString();

    var info as string[] = [
        "§7<♦><♦><♦> 黑洞模拟机 <♦><♦><♦>",
        "§2//////// §aBioTech§2 ////////",
        "§2安装状态：§a" + remainHasMain + "§3(1.0代表已安装主机)",
        "§2主机类型：§a" + MainName + "§3（最大容量" + MainMaxAmount + "§3bio）",
        "§2当前数据：§a" + remainBio + "bio§3/" + MainMaxAmount + "bio", // 补全单位，更规范
        "§2//////// §aBioTech§2 ////////",
        "§9模拟状态：§b" + remainType + "§3(0.0为允许物质产出)",
        "§9星辰余料：§b" + remainHasAstra + "§3/12.0",
        "§9堆积星核：§b" + remainHasStar + "§3/6.0",
    ];

    // 修复3：合理的温度过低判断（针对remainBio，而非remainHasMain）
    if (remainHasMain < 1.0f) { 
        info += "§c 当前未安装主机！";
    } 

    event.extraInfo = info;
});
		
//
function registerMainRecipe(recipeIdSuffix as string, MainItem as IItemStack, MainTemp as float, MainName as string, MainID as float) {
    RecipeBuilder.newBuilder("blackmachinering_" + recipeIdSuffix, "blackmachine",100)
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
		
    RecipeBuilder.newBuilder("blackmachinering_Out_" + recipeIdSuffix, "blackmachine",100)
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
RecipeBuilder.newBuilder("blackmachineIn", "blackmachine",1)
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
	
RecipeBuilder.newBuilder("blackmachineIn10", "blackmachine",1)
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
	
RecipeBuilder.newBuilder("blackmachineIn200", "blackmachine",1)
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
	
RecipeBuilder.newBuilder("blackmachineIn4000", "blackmachine",1)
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
	
RecipeBuilder.newBuilder("blackmachineIn80000", "blackmachine",1)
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
            event.setFailed("缺少升级： §4四层速度升级！");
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
	
RecipeBuilder.newBuilder("blackmachineIn1600000", "blackmachine",1)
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
            event.setFailed("缺少升级： §4四层速度升级！");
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
	

	
// ===================== 渲染 ====================
RecipeBuilder.newBuilder("blackmachine_tear", "blackmachine", 5) 
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
		
            val posSet_above6 as IBlockPos[] = [
                IBlockPos.create(0, 6, 0)
            ];
            val targetBlock = <stlpigmod:blackcore>;
            val FlameNum = getBlocksInPattern(targetBlock, posSet_above6, ctrl);
            map["FlameNum"] = FlameNum;
			
            if (FlameNum > 1 ) {
                event.setFailed("已构造出所模拟内容！"); 
                return;
            }

    })
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();		
		
        if (remainHasMain < 1.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
   		 val world = ctrl.world;
   		 val pos = ctrl.pos;
   		 val lightapos = pos.up(6); 
		 
		   Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:glass>, lightapos); 
   		 });
		 
    	event.preventProgressing("缺少主机！");
		
		} else if (remainType > 0.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
   		 val world = ctrl.world;
   		 val pos = ctrl.pos;
   		 val lightapos = pos.up(6); 
		 
		   Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:glass>, lightapos); 
   		 });
		 
    	event.preventProgressing("当前不满足条件不允许模拟星体！");
		
		}		
		})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        // 新增：补全控制器和map上下文
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		
		        val posSet_above6 as IBlockPos[] = [
                IBlockPos.create(0, 6, 0)
            ];
            val targetBlock = <stlpigmod:blackcore>;
            val FlameNum = getBlocksInPattern(targetBlock, posSet_above6, ctrl);
            map["FlameNum"] = FlameNum;
			
        if (remainHasMain > 0.9f && remainType < 1.0f && FlameNum < 1 ) {

	    val ctrl = event.controller;
        val world = ctrl.world;
        val data = ctrl.customData;
        val map = data.asMap();

   		  val pos = ctrl.pos;
   		  val lightapos = pos.up(6); 
   
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:stlpigmod:blackcore>, lightapos); 
   		 }); 
		 	
        ctrl.customData = data;
    }
	})
		
		
	   
    .setThreadName("黑洞构造仓") 
    .addRecipeTooltip("黑洞构造仓运行")
    .addRecipeTooltip("成功装载主机后会展开所模拟的内容")
    .build();

// ===================== 检查 ====================
RecipeBuilder.newBuilder("blackmachine_check", "blackmachine", 2) 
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
    })
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
		
            val posSet_above1 as IBlockPos[] = [
                IBlockPos.create(0, 1, 0)
            ];
            val posSet_above2 as IBlockPos[] = [
                IBlockPos.create(0, 2, 0)
            ];
            val posSet_above3 as IBlockPos[] = [
                IBlockPos.create(0, 3, 0)
            ];
            val posSet_above9 as IBlockPos[] = [
                IBlockPos.create(0, 9, 0)
            ];
            val posSet_above10 as IBlockPos[] = [
                IBlockPos.create(0, 10, 0)
            ];
            val posSet_above11 as IBlockPos[] = [
                IBlockPos.create(0, 11, 0)
            ];
            val targetBlock = <contenttweaker:star_block>;
			
            val StarNum1 = getBlocksInPattern(targetBlock, posSet_above1, ctrl);
            val StarNum2 = getBlocksInPattern(targetBlock, posSet_above2, ctrl);
            val StarNum3 = getBlocksInPattern(targetBlock, posSet_above3, ctrl);
            val StarNum9 = getBlocksInPattern(targetBlock, posSet_above9, ctrl);
            val StarNum10 = getBlocksInPattern(targetBlock, posSet_above10, ctrl);
            val StarNum11 = getBlocksInPattern(targetBlock, posSet_above11, ctrl);
			
            map["StarNum"] = StarNum1 + StarNum2 + StarNum3 + StarNum9 + StarNum10 + StarNum11;
			ctrl.customData = data;
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        // 新增：补全控制器和map上下文
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainHasStar = isNull(map["StarNum"]) ? 0.0f : map["StarNum"].asFloat();	
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
        val remainHasAstra = isNull(map["AstraNum"]) ? 0.0f : map["AstraNum"].asFloat();	
		
        if (remainHasStar <= 5 && remainHasAstra > 0.9f ) {

        map["TypeAmount"] = 0;
	    ctrl.customData = data;	
				
		} else {
		
		map["TypeAmount"] = 1;
	    ctrl.customData = data;	
		
		}
	})
		
		
	   
    .setThreadName("维护线程") 
    .addRecipeTooltip("维护线程运行")
    .addRecipeTooltip("检查模拟核心上下方三格内星辰核心的总数")
    .addRecipeTooltip("星辰核心总数满6后机器无法运行")
    .addRecipeTooltip("机器舱内无星辰余料机器无法运行")
    .build();
	
// ===================== 吸收 ====================
RecipeBuilder.newBuilder("blackmachine_output", "blackmachine", 2) 
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
        val remainHasAstra = isNull(map["AstraNum"]) ? 0.0f : map["AstraNum"].asFloat();
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
        if (remainHasAstra > 11.9f) {
            event.setFailed("当前星辰余料已满，无需无法吸收！"); 
            return;
        }
		
            val posSet_above1 as IBlockPos[] = [
                IBlockPos.create(0, 1, 0)
            ];
            val posSet_above2 as IBlockPos[] = [
                IBlockPos.create(0, 2, 0)
            ];
            val posSet_above3 as IBlockPos[] = [
                IBlockPos.create(0, 3, 0)
            ];
            val posSet_above9 as IBlockPos[] = [
                IBlockPos.create(0, 9, 0)
            ];
            val posSet_above10 as IBlockPos[] = [
                IBlockPos.create(0, 10, 0)
            ];
            val posSet_above11 as IBlockPos[] = [
                IBlockPos.create(0, 11, 0)
            ];
            val targetBlock = <contenttweaker:star_block>;
			
            val StarNum1 = getBlocksInPattern(targetBlock, posSet_above1, ctrl);
            val StarNum2 = getBlocksInPattern(targetBlock, posSet_above2, ctrl);
            val StarNum3 = getBlocksInPattern(targetBlock, posSet_above3, ctrl);
            val StarNum9 = getBlocksInPattern(targetBlock, posSet_above9, ctrl);
            val StarNum10 = getBlocksInPattern(targetBlock, posSet_above10, ctrl);
            val StarNum11 = getBlocksInPattern(targetBlock, posSet_above11, ctrl);
			
        if (StarNum1 < 0.0f || StarNum2 < 0.0f || StarNum3 < 0.0f || StarNum9 < 0.0f || StarNum10 < 0.0f || StarNum11 < 0.0f) {
		
            event.setFailed("当前无星辰核心可吸收！"); 
            return;
        }
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
   		 val world = ctrl.world;
   		 val pos = ctrl.pos;
   		 val outpos1 = pos.up(1); 
		 val outpos2 = pos.up(1); 
   		 val outpos3 = pos.up(1); 
   		 val outpos9 = pos.up(9); 
   		 val outpos10 = pos.up(10); 
   		 val outpos11 = pos.up(11);         
		
            val posSet_above1 as IBlockPos[] = [
                IBlockPos.create(0, 1, 0)
            ];
            val posSet_above2 as IBlockPos[] = [
                IBlockPos.create(0, 2, 0)
            ];
            val posSet_above3 as IBlockPos[] = [
                IBlockPos.create(0, 3, 0)
            ];
            val posSet_above9 as IBlockPos[] = [
                IBlockPos.create(0, 9, 0)
            ];
            val posSet_above10 as IBlockPos[] = [
                IBlockPos.create(0, 10, 0)
            ];
            val posSet_above11 as IBlockPos[] = [
                IBlockPos.create(0, 11, 0)
            ];
            val targetBlock = <contenttweaker:star_block>;
			
            val StarNum1 = getBlocksInPattern(targetBlock, posSet_above1, ctrl);
            val StarNum2 = getBlocksInPattern(targetBlock, posSet_above2, ctrl);
            val StarNum3 = getBlocksInPattern(targetBlock, posSet_above3, ctrl);
            val StarNum9 = getBlocksInPattern(targetBlock, posSet_above9, ctrl);
            val StarNum10 = getBlocksInPattern(targetBlock, posSet_above10, ctrl);
            val StarNum11 = getBlocksInPattern(targetBlock, posSet_above11, ctrl);
        

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainHasStar = isNull(map["StarNum"]) ? 0.0f : map["StarNum"].asFloat();	
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
        val remainHasAstra = isNull(map["AstraNum"]) ? 0.0f : map["AstraNum"].asFloat();
		
        if (remainHasAstra < 12.0f) {
		
		if (StarNum1 > 0.9f) {
		
        val newAstra = Math.min(remainHasAstra + 1, 12.0f);
		map["AstraNum"] = newAstra;
		
	    ctrl.customData = data;	

  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:air>, outpos1); 
   		 }); 
        
		}
		
        if (StarNum2 > 0.9f) {
		
        val newAstra = Math.min(remainHasAstra + 1, 12.0f);
		map["AstraNum"] = newAstra;
		
	    ctrl.customData = data;	

  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:air>, outpos2); 
   		 }); 

		}
		
        if (StarNum3 > 0.9f) {
		
        val newAstra = Math.min(remainHasAstra + 1, 12.0f);
		map["AstraNum"] = newAstra;
		
	    ctrl.customData = data;	

  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:air>, outpos3); 
   		 }); 
		
		}
		
		if (StarNum9 > 0.9f) {
		
        val newAstra = Math.min(remainHasAstra + 1, 12.0f);
		map["AstraNum"] = newAstra;
		
	    ctrl.customData = data;	

  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:air>, outpos9); 
   		 }); 
		
		}
		
		if (StarNum10 > 0.9f) {
		
        val newAstra = Math.min(remainHasAstra + 1, 12.0f);
		map["AstraNum"] = newAstra;
		
	    ctrl.customData = data;	

  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:air>, outpos10); 
   		 }); 
		
		}
		
		if (StarNum11 > 0.9f) {
		
        val newAstra = Math.min(remainHasAstra + 1, 12.0f);
		map["AstraNum"] = newAstra;
		
	    ctrl.customData = data;	

  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:air>, outpos11); 
   		 }); 
		 
		}


        }	 
		
		
		
	})
		
		
	   
    .setThreadName("黑洞物质吸收线程") 
    .addRecipeTooltip("黑洞物质吸收线程运行")
    .addRecipeTooltip("将上下方三格内的星辰核心吸收为星辰余料")
    .build();

// ===================== 合成 ====================
//
RecipeBuilder.newBuilder("blackmachine1", "blackmachine",20)
    .addFluidInput(<liquid:spacetime_static_fluid>*1000)
	.addItemInput(<stlpigmod:zero_dust_ore>*64)
    .addItemInput(<contenttweaker:strange_quark_fragment>*1)
    .addFluidOutput(<liquid:black_hole_crystal>*10000)
    .addFluidOutput(<liquid:light_constant_domain>*5000).setChance(0.2)
    .setComputingCheck(100.0) 
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
   		val remainHasAstra = isNull(map["AstraNum"]) ? 0.0f : map["AstraNum"].asFloat();
		 
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }

        if (remainType > 0.0f) {
            event.setFailed("当前状态无法合成，检查关键位置星辰核心参数！"); 
            return;
        }
		
        if (remainHasAstra < 0.9f) {
            event.setFailed("当前状态无星辰余料，无法合成！"); 
            return;
        }
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();	
		
    if (remainType > 0.0f){

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
	 
    	event.preventProgressing("当前状态无法合成，检查关键位置星辰核心参数！"); 
	   } else if (remainBio < 8000.0f){

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();

    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 8000.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();

   		 val remainHasAstra = isNull(map["AstraNum"]) ? 0.0f : map["AstraNum"].asFloat();	
	
   		 val newAstra = Math.max(remainHasAstra - 1.0f, 0.0f);
   		 map["AstraNum"] = newAstra;
         ctrl.customData = data; 
    })
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("模拟产出黑洞物质中...");
	})
	
    .addRecipeTooltip("黑洞模拟室运行。")
    .addRecipeTooltip("能量消耗：8000.0Bio/t。")
    .addRecipeTooltip("§a所需算力：100.0。")
    .addRecipeTooltip("每次合成成功后将会消耗1点星辰余料")
    .setThreadName("黑洞模拟室")
    .build();
