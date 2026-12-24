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



//
MachineModifier.setMaxThreads("origin_maker",0);

//
val MainInputThreadName = "主机装配器";
val MainInputThread = FactoryRecipeThread.createCoreThread(MainInputThreadName);
MachineModifier.addCoreThread("origin_maker", MainInputThread);

//
val MainOutputThreadName = "主机拆除器";
val MainOutputThread = FactoryRecipeThread.createCoreThread(MainOutputThreadName);
MachineModifier.addCoreThread("origin_maker", MainOutputThread);

//
val CraftThreadName = "始源调律";
val CraftThread = FactoryRecipeThread.createCoreThread(CraftThreadName);
MachineModifier.addCoreThread("origin_maker", CraftThread);

//
val EndInThreadName = "终焉输入主线";
val EndInThread = FactoryRecipeThread.createCoreThread(EndInThreadName);
MachineModifier.addCoreThread("origin_maker", EndInThread);

//
val EternalInThreadName = "永恒输入主线";
val EternalInThread = FactoryRecipeThread.createCoreThread(EternalInThreadName);
MachineModifier.addCoreThread("origin_maker", EternalInThread);

//
val BioInThreadName = "能源输入主线";
val BioInThread = FactoryRecipeThread.createCoreThread(BioInThreadName);
MachineModifier.addCoreThread("origin_maker", BioInThread);

//
val BioInAThreadName = "10倍能源输入主线";
val BioInAThread = FactoryRecipeThread.createCoreThread(BioInAThreadName);
MachineModifier.addCoreThread("origin_maker", BioInAThread);

//
val BioInBThreadName = "200倍能源输入主线";
val BioInBThread = FactoryRecipeThread.createCoreThread(BioInBThreadName);
MachineModifier.addCoreThread("origin_maker", BioInBThread);

//
val BioInCThreadName = "4000倍能源输入主线";
val BioInCThread = FactoryRecipeThread.createCoreThread(BioInCThreadName);
MachineModifier.addCoreThread("origin_maker", BioInCThread);

//
val BioInDThreadName = "80000倍能源输入主线";
val BioInDThread = FactoryRecipeThread.createCoreThread(BioInDThreadName);
MachineModifier.addCoreThread("origin_maker", BioInDThread);


MMEvents.onControllerGUIRender("origin_maker", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
    val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
    val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
    val remainEnd = isNull(map["EndAmount"]) ? 0.0f : map["EndAmount"].asFloat();
	val remainEternal = isNull(map["EternalAmount"]) ? 0.0f : map["EternalAmount"].asFloat();
	val HarmonyRate = ((remainEternal / (remainEternal + remainEnd)) * 100.0f);
    val MainName = isNull(map["MainName"]) ? "无" : map["MainName"].asString();

    var info as string[] = [
        "§3<♦><♦><♦> 始源调律仪 <♦><♦><♦>",
        "§2//////// §aBioTech§2 ////////",
        "§2安装状态：§a" + remainHasMain + "§3(1.0代表已安装主机)",
        "§2主机类型：§a" + MainName + "§3（最大容量" + MainMaxAmount + "§3bio）",
        "§2当前数据：§a" + remainBio + "bio§3/" + MainMaxAmount + "bio", // 补全单位，更规范
        "§2//////// §aBioTech§2 ////////",
		"§9调律占比：§b" + HarmonyRate + "%§3（终焉:" + remainEnd + "丨永恒:" + remainEternal +"）"
    ];

    // 修复3：合理的温度过低判断（针对remainBio，而非remainHasMain）
    if (remainHasMain < 1.0f) { 
        info += "§c 当前未安装主机！";
    } 

    event.extraInfo = info;
});
		
//
function registerMainRecipe(recipeIdSuffix as string, MainItem as IItemStack, MainTemp as float, MainName as string, MainID as float) {
    RecipeBuilder.newBuilder("origin_makerring_" + recipeIdSuffix, "origin_maker",100)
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
		
    RecipeBuilder.newBuilder("origin_makerring_Out_" + recipeIdSuffix, "origin_maker",100)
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

// ===================== 物质输入 =====================
RecipeBuilder.newBuilder("origin_makerEndIn", "origin_maker",5)
    .addFluidInput(<liquid:end>*1000)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainEnd = isNull(map["EndAmount"]) ? 0.0f : map["EndAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }

		
        if (remainEnd >= 1000000000.0) {
            event.setFailed("终焉已满！"); 
            return;
        }
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainEnd = isNull(map["EndAmount"]) ? 0.0f : map["EndAmount"].asFloat();
        
        val newEnd = Math.min(remainEnd + 1000.0f, 1000000000.0f);
		
        map["EndAmount"] = newEnd;
        ctrl.customData = data;
		
    })
	
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("输入终焉中...");
	})
	
    .addRecipeTooltip("终焉输入主线运行。")
    .addRecipeTooltip("将终焉输入到机器中。")
    .addRecipeTooltip("最多存储1000000000.0mb终焉。")
    .setThreadName("终焉输入主线")
    .build();
	
RecipeBuilder.newBuilder("origin_makerEternalIn", "origin_maker",5)
    .addFluidInput(<liquid:eternity>*1000)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainEternal = isNull(map["EternalAmount"]) ? 0.0f : map["EternalAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }

		
        if (remainEternal >= 1000000000.0) {
            event.setFailed("永恒已满！"); 
            return;
        }
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainEternal = isNull(map["EternalAmount"]) ? 0.0f : map["EternalAmount"].asFloat();
        
        val newEternal = Math.min(remainEternal + 1000.0f, 1000000000.0f);
		
        map["EternalAmount"] = newEternal;
        ctrl.customData = data;
		
    })
	
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("输入永恒中...");
	})
	
    .addRecipeTooltip("永恒输入主线运行。")
    .addRecipeTooltip("将永恒输入到机器中。")
    .addRecipeTooltip("最多存储1000000000.0mb永恒。")
    .setThreadName("永恒输入主线")
    .build();
	
// ===================== 能源输入 =====================
RecipeBuilder.newBuilder("origin_makerIn", "origin_maker",1)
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
	
RecipeBuilder.newBuilder("origin_makerIn10", "origin_maker",1)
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
	
RecipeBuilder.newBuilder("origin_makerIn200", "origin_maker",1)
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
	
RecipeBuilder.newBuilder("origin_makerIn4000", "origin_maker",1)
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
	
RecipeBuilder.newBuilder("origin_makerIn80000", "origin_maker",1)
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
	
// ===================== 始源调律 =====================

//
RecipeBuilder.newBuilder("origin_maker1", "origin_maker",20)
    .addItemInput(<stlpigmod:ethereal_lunar_ingot>*10)
    .addItemInput(<contenttweaker:photon>*64)
    .addFluidOutput(<liquid:origin_liquids>*5000)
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
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
        val remainEnd = isNull(map["EndAmount"]) ? 0.0f : map["EndAmount"].asFloat();
	    val remainEternal = isNull(map["EternalAmount"]) ? 0.0f : map["EternalAmount"].asFloat();
	    val HarmonyRate = ((remainEternal / (remainEternal + remainEnd)) * 100.0f);
	
        if (remainEnd < 10000.0f && remainEternal < 10000.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
   		 val world = ctrl.world;
   		 val pos = ctrl.pos;
   		 val lightapos = pos.up(8); 
   		 val lightbpos = pos.up(-8); 
		 
		   Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightapos); 
       		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightbpos); 
   		 });
		 
    	event.preventProgressing("终焉或永恒含量不足!！");
		
		} else if (HarmonyRate < 45.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
   		 val world = ctrl.world;
   		 val pos = ctrl.pos;
   		 val lightapos = pos.up(-8); 
   		 val lightbpos = pos.up(8); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightapos); 
       		    world.setBlockState(<blockstate:minecraft:glass>, lightbpos); 
   		 });
		 
    	event.preventProgressing("终焉比例过高!！"); 

		
		} else if (HarmonyRate > 55.0f) {


  		  val ctrl = event.controller;
   		  val data = ctrl.customData;
   		  val map = data.asMap();
   		  val world = ctrl.world;
   		  val pos = ctrl.pos;
   		  val lightapos = pos.up(-8); 
   		  val lightbpos = pos.up(8); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:glass>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightbpos); 
   		 });
		 
  		  event.preventProgressing("永恒比例过高！"); 
	

		} else if(remainBio < 3500.0f){

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
		  val world = ctrl.world;
   		  val pos = ctrl.pos;
   		  val lightapos = pos.up(-8); 
   		  val lightbpos = pos.up(8); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:glass>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:glass>, lightbpos); 
   		 });
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		  val world = ctrl.world;
   		  val pos = ctrl.pos;
   		  val lightapos = pos.up(-8); 
   		  val lightbpos = pos.up(8); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:glass>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:glass>, lightbpos); 
   		 });        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 3500.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
.addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
    val ctrl = event.controller;
    val data = ctrl.customData;
    val map = data.asMap();
    val world = ctrl.world;
    val random = world.random;

    // ========== 1. 终焉(End)消耗逻辑 ==========
    // 基础固定消耗5000mb（用Math.max(float, float)保护下限）
    val remainEnd = isNull(map["EndAmount"]) ? 0.0f : map["EndAmount"].asFloat();
    var newEnd = Math.max(remainEnd - 5000.0f, 0.0f); // 适配Math.max(float, float)

    // 随机额外消耗：50的倍数、最多2000mb（仅用支持的函数实现）
    val maxExtraEnd = 2000.0f;
    val stepEnd = 50.0f;
    // 步骤1：计算最大步数（float转int：先round转成整数，再强转）
    val maxStepEndFloat = Math.round(maxExtraEnd / stepEnd); // Math.round(float) 官方支持
    val maxStepEnd = maxStepEndFloat as int; // 转成int用于random.nextInt
    // 步骤2：生成0~maxStepEnd的随机数，计算额外消耗
    val randomStepEnd = random.nextInt(maxStepEnd);
    val extraEnd = randomStepEnd * stepEnd;
    // 步骤3：扣减额外消耗（再次用Math.max(float, float)保护）
    newEnd = Math.max(newEnd - extraEnd, 0.0f);
    map["EndAmount"] = newEnd;

    // ========== 2. 永恒(Eternal)消耗逻辑（独立随机） ==========
    // 基础固定消耗5000mb
    val remainEternal = isNull(map["EternalAmount"]) ? 0.0f : map["EternalAmount"].asFloat();
    var newEternal = Math.max(remainEternal - 5000.0f, 0.0f); // 适配Math.max(float, float)

    // 随机额外消耗：50的倍数、最多2000mb
    val maxExtraEternal = 2000.0f;
    val stepEternal = 50.0f;
    val maxStepEternalFloat = Math.round(maxExtraEternal / stepEternal); // 官方支持的Math.round(float)
    val maxStepEternal = maxStepEternalFloat as int;
    val randomStepEternal = random.nextInt(maxStepEternal);
    val extraEternal = randomStepEternal * stepEternal;
    newEternal = Math.max(newEternal - extraEternal, 0.0f);
    map["EternalAmount"] = newEternal;

    // ========== 3. 保存数据 ==========
    ctrl.customData = data;
})
	
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("调律终焉与永恒,产出始源中...");
	})
	
    .addRecipeTooltip("始源调律运行。")
    .addRecipeTooltip("能量消耗：3500.0Bio/t。")
    .addRecipeTooltip("调律占比＝（永恒含量 / （终焉含量 + 永恒含量）） %。")
    .addRecipeTooltip("当且仅当调律占比处于45% ~ 55%并含量大于10000.0mb才可继续运行。")
    .addRecipeTooltip("每次配方完成后会固定消耗5000.0mb的终焉和永恒。")
    .addRecipeTooltip("并随机额外多消耗以50.0的倍数最多2000.0mb的终焉与永恒。")
    .addRecipeTooltip("终焉和始源的额外消耗随机性独立。")
    .addRecipeTooltip("调律占比过低时会亮起控制器下方红石信号灯。")
    .addRecipeTooltip("调律占比过高时会亮起控制器上方红石信号灯。")
	.addRecipeTooltip("终焉或永恒含量不足10000.0mb时会亮起控制器上下两盏红石信号灯。")
    .setThreadName("始源调律")
    .build();
	