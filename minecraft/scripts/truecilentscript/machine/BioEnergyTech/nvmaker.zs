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
MachineModifier.setMaxThreads("nvmaker",0);

//
val MainInputThreadName = "主机装配器";
val MainInputThread = FactoryRecipeThread.createCoreThread(MainInputThreadName);
MachineModifier.addCoreThread("nvmaker", MainInputThread);

//
val MainOutputThreadName = "主机拆除器";
val MainOutputThread = FactoryRecipeThread.createCoreThread(MainOutputThreadName);
MachineModifier.addCoreThread("nvmaker", MainOutputThread);

//
val CraftAThreadName = "高温加热线程";
val CraftAThread = FactoryRecipeThread.createCoreThread(CraftAThreadName);
MachineModifier.addCoreThread("nvmaker", CraftAThread);

//
val CraftBThreadName = "低温冷却线程";
val CraftBThread = FactoryRecipeThread.createCoreThread(CraftBThreadName);
MachineModifier.addCoreThread("nvmaker", CraftBThread);

//
val HCraftHAThreadName = "温控升温线程";
val HCraftHAThread = FactoryRecipeThread.createCoreThread(HCraftHAThreadName);
MachineModifier.addCoreThread("nvmaker", HCraftHAThread);

//
val HCraftHBThreadName = "温控降温线程";
val HCraftHBThread = FactoryRecipeThread.createCoreThread(HCraftHBThreadName);
MachineModifier.addCoreThread("nvmaker", HCraftHBThread);

//
val BioInThreadName = "能源输入主线";
val BioInThread = FactoryRecipeThread.createCoreThread(BioInThreadName);
MachineModifier.addCoreThread("nvmaker", BioInThread);

//
val BioInAThreadName = "10倍能源输入主线";
val BioInAThread = FactoryRecipeThread.createCoreThread(BioInAThreadName);
MachineModifier.addCoreThread("nvmaker", BioInAThread);

//
val BioInBThreadName = "200倍能源输入主线";
val BioInBThread = FactoryRecipeThread.createCoreThread(BioInBThreadName);
MachineModifier.addCoreThread("nvmaker", BioInBThread);

//
val BioInCThreadName = "4000倍能源输入主线";
val BioInCThread = FactoryRecipeThread.createCoreThread(BioInCThreadName);
MachineModifier.addCoreThread("nvmaker", BioInCThread);

//
val CheckAThreadName = "检查线程 #0";
val CheckAThread = FactoryRecipeThread.createCoreThread(CheckAThreadName);
MachineModifier.addCoreThread("nvmaker", CheckAThread);

//
val CheckBThreadName = "检查线程 #1";
val CheckBThread = FactoryRecipeThread.createCoreThread(CheckBThreadName);
MachineModifier.addCoreThread("nvmaker", CheckBThread);


MMEvents.onControllerGUIRender("nvmaker", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
    val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
    val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
    val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
    val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();

    val MainName = isNull(map["MainName"]) ? "无" : map["MainName"].asString();

    var info as string[] = [
        "§d<♦><♦><♦> 虚素制造机 <♦><♦><♦>",
        "§f温度超过机器耐热会导致融毁",
        "§f处于降温步骤时会亮起红石灯",
        "§2//////// §aBioTech§2 ////////",
        "§2安装状态：§a" + remainHasMain + "§3(1.0代表已安装主机)",
        "§2主机类型：§a" + MainName + "§3（最大容量" + MainMaxAmount + "§3bio）",
        "§2当前数据：§a" + remainBio + "bio§3/" + MainMaxAmount + "bio",
        "§2//////// §aBioTech§2 ////////",
        "§9机器耐热：§b17500.0℃",
        "§9制造状态：§b" + remainType,
        "§9当前温度：§b" + remainHeat + "§3℃/17500.0℃",
        "§e§l丨丨§e0.0代表需要执行升温步骤§e§l丨丨",
        "§e§l丨丨§e1.0代表需要执行降温步骤§e§l丨丨",
    ];

    // 修复3：合理的温度过低判断（针对remainBio，而非remainHasMain）
    if (remainHasMain < 1.0f) { 
        info += "§c 当前未安装主机！";
    } 

    event.extraInfo = info;
});
		
//
function registerMainRecipe(recipeIdSuffix as string, MainItem as IItemStack, MainTemp as float, MainName as string, MainID as float) {
    RecipeBuilder.newBuilder("nvmakerring_" + recipeIdSuffix, "nvmaker",100)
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
		
    RecipeBuilder.newBuilder("nvmakerring_Out_" + recipeIdSuffix, "nvmaker",100)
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
RecipeBuilder.newBuilder("nvmakerIn", "nvmaker",1)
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
	
RecipeBuilder.newBuilder("nvmakerIn10", "nvmaker",1)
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
	
RecipeBuilder.newBuilder("nvmakerIn200", "nvmaker",1)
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
	
RecipeBuilder.newBuilder("nvmakerIn4000", "nvmaker",1)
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
	

	
// ===================== 合成 =====================

//
RecipeBuilder.newBuilder("nvmakerR1", "nvmaker",5)
    .addFluidInput(<liquid:hot_stellar_colloid>*40000)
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
		
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
	
	        if (remainType != 0.0f) {
            event.setFailed("当前应进行冷却步骤！"); 
            return;
			
			if (remainHeat < 10000.0f) {
            event.setFailed("当前温度过低！"); 
            return;
        }
    }
	})
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
	    val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
		
        if (remainHeat < 10000.0f) {
		
   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("温度过低！"); 
		
		} else if (remainBio < 22.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 22.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {

	    val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
        val newType = 1.0f;
		
        map["TypeAmount"] = newType;
        ctrl.customData = data; 
	})
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("高温激发星能胶体中...");
	})
	
    .addRecipeTooltip("高温加热线程运行。")
    .addRecipeTooltip("需要温度大于10000.0℃。")
    .addRecipeTooltip("完成加热后会亮起红石灯")
    .addRecipeTooltip("能量消耗：22.0Bio/t。")
    .setThreadName("高温加热线程")
    .build();
	
RecipeBuilder.newBuilder("nvmakerR2", "nvmaker",5)
    .addFluidOutput(<liquid:nv_liquids>*40000)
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
		
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
	
	        if (remainType != 1.0f) {
            event.setFailed("当前应进行加热步骤！"); 
            return;
			
			if (remainHeat < 10000.0f) {
            event.setFailed("当前温度过低！"); 
            return;
        }
    }
	})
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
	    val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
		
        if (remainHeat > 0.0f) {
		
   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("温度过低！"); 
		
		} else if (remainBio < 22.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 22.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {

	    val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
        val newType = 0.0f;
		
        map["TypeAmount"] = newType;
        ctrl.customData = data; 
	})
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("低温制造虚素中...");
	})
	
    .addRecipeTooltip("低温冷却线程运行。")
    .addRecipeTooltip("需要降低温度至0.0℃。")
    .addRecipeTooltip("完成冷却后会关闭红石灯")
    .addRecipeTooltip("能量消耗：22.0Bio/t。")
    .setThreadName("低温冷却线程")
    .build();
// ===================== 温控 =====================

RecipeBuilder.newBuilder("nvmakerHeatR", "nvmaker",2)
    .addFluidInput(<liquid:oxygen_plasma>*10)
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
	
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {

	    val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val newHeat = remainHeat + 100.0f;
		
        map["HeatAmount"] = newHeat;
        ctrl.customData = data; 
	})
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("升温中...");
	})
	
    .addRecipeTooltip("温控升温线程运行。")
    .addRecipeTooltip("输入氧等离子体提升机器温度100℃。")
    .setThreadName("温控升温线程")
    .build();
	
RecipeBuilder.newBuilder("nvmakerColdR", "nvmaker",2)
    .addFluidInput(<liquid:acid_mixedliquids>*1000)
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
	
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {

	    val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val newHeat = Math.max(remainHeat - 100.0f, 0.0f);
		
        map["HeatAmount"] = newHeat;
        ctrl.customData = data; 
	})
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("降温中...");
	})
	
    .addRecipeTooltip("温控降温线程运行。")
    .addRecipeTooltip("输入强酸性冷却混合液降低机器温度100℃。")
    .setThreadName("温控降温线程")
    .build();
	
// ===================== 检查 =====================

RecipeBuilder.newBuilder("nvmakerCheck1", "nvmaker",2)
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
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		
	    val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		
        if (remainType == 0.0f) {
			 
   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
   		 val world = ctrl.world;
   		 val pos = ctrl.pos;
   		 val lightapos = pos.up(5); 
		 
		   Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:glass>, lightapos); 
   		 });
		
		} else if (remainType == 1.0f){
	   
   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
   		 val world = ctrl.world;
   		 val pos = ctrl.pos;
   		 val lightapos = pos.up(5); 
		 
		   Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightapos); 
   		 });
	   
	   
	   }
    })

	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("检查中...");
	})
	
    .addRecipeTooltip("检查线程运行。")
    .setThreadName("检查线程 #0")
    .build();
	
// ===================== 检查 =====================

RecipeBuilder.newBuilder("nvmakerCheck2", "nvmaker",2)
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
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		
	    val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
	    val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		
        if (remainHeat > 17500.0f) {
			 
   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
   		 val world = ctrl.world;
   		 val pos = ctrl.pos;
   		 val lightbpos = pos.up(1); 
   		 val lightcpos = pos.up(2); 
   		 val lightdpos = pos.up(3); 
   		 val lightepos = pos.up(4); 
		 
		   Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:nuclearcraft:fluid_plasma>, lightbpos); 
      		    world.setBlockState(<blockstate:nuclearcraft:fluid_plasma>, lightcpos); 
      		    world.setBlockState(<blockstate:nuclearcraft:fluid_plasma>, lightdpos); 
      		    world.setBlockState(<blockstate:nuclearcraft:fluid_plasma>, lightepos); 
   		 });
		
		
        val newHeat = 0.0f;
        val newType = 0.0f;
		
		map["HeatAmount"] = newHeat;
		map["TypeAmount"] = newType;
        ctrl.customData = data; 
		
		}
	   
    })

	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("检查中...");
	})
	
    .addRecipeTooltip("检查线程运行。")
    .setThreadName("检查线程 #1")
    .build();