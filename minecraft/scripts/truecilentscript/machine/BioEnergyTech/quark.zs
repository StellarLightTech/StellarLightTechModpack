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
import mods.modularmachinery.Sync;

import mods.modularmachinery.MachineUpgradeHelper;
import mods.modularmachinery.MachineUpgradeBuilder;



//
MachineModifier.setMaxThreads("quarkhandle",0);

//
val MainInputThreadName = "主机装配器";
val MainInputThread = FactoryRecipeThread.createCoreThread(MainInputThreadName);
MachineModifier.addCoreThread("quarkhandle", MainInputThread);

//
val MainOutputThreadName = "主机拆除器";
val MainOutputThread = FactoryRecipeThread.createCoreThread(MainOutputThreadName);
MachineModifier.addCoreThread("quarkhandle", MainOutputThread);

//
val CraftThreadName = "夸克分离机";
val CraftThread = FactoryRecipeThread.createCoreThread(CraftThreadName);
MachineModifier.addCoreThread("quarkhandle", CraftThread);

//
val QuarkInThreadName = "夸克调节注入器";
val QuarkInThread = FactoryRecipeThread.createCoreThread(QuarkInThreadName);
MachineModifier.addCoreThread("quarkhandle", QuarkInThread);

//
val QuarkOutThreadName = "夸克调节排空器";
val QuarkOutThread = FactoryRecipeThread.createCoreThread(QuarkOutThreadName);
MachineModifier.addCoreThread("quarkhandle", QuarkOutThread);

//
val FixThreadName = "归零维护线程";
val FixThread = FactoryRecipeThread.createCoreThread(FixThreadName);
MachineModifier.addCoreThread("quarkhandle", FixThread);

//
val BioInThreadName = "能源输入主线";
val BioInThread = FactoryRecipeThread.createCoreThread(BioInThreadName);
MachineModifier.addCoreThread("quarkhandle", BioInThread);

//
val BioInAThreadName = "10倍能源输入主线";
val BioInAThread = FactoryRecipeThread.createCoreThread(BioInAThreadName);
MachineModifier.addCoreThread("quarkhandle", BioInAThread);

//
val BioInBThreadName = "200倍能源输入主线";
val BioInBThread = FactoryRecipeThread.createCoreThread(BioInBThreadName);
MachineModifier.addCoreThread("quarkhandle", BioInBThread);

//
val BioInCThreadName = "4000倍能源输入主线";
val BioInCThread = FactoryRecipeThread.createCoreThread(BioInCThreadName);
MachineModifier.addCoreThread("quarkhandle", BioInCThread);

//
val BioInDThreadName = "80000倍能源输入主线";
val BioInDThread = FactoryRecipeThread.createCoreThread(BioInDThreadName);
MachineModifier.addCoreThread("quarkhandle", BioInDThread);

//
val BioInEThreadName = "1600000倍能源输入主线";
val BioInEThread = FactoryRecipeThread.createCoreThread(BioInEThreadName);
MachineModifier.addCoreThread("quarkhandle", BioInEThread);



MMEvents.onControllerGUIRender("quarkhandle", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
    val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
    val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();

    val MainName = isNull(map["MainName"]) ? "无" : map["MainName"].asString();
	
    val remainQuarkType = isNull(map["QuarkTypeAmount"]) ? 0.0f : map["QuarkTypeAmount"].asFloat();
	
    val remainQuark = isNull(map["QuarkAmount"]) ? 0.0f : map["QuarkAmount"].asFloat();
    val CoolantMaxNum = 32000000.0f;
	
    val remainTypeName = isNull(map["TypeName"]) ? "无" : map["TypeName"].asString();
			
    val remainNeed = isNull(map["NeedAmount"]) ? 0.0f : map["NeedAmount"].asFloat();
	
    var info as string[] = [
        "§d<♦><♦><♦> 夸克缔造者 <♦><♦><♦>",
        "§2//////// §aBioTech§2 ////////",
        "§2安装状态：§a" + remainHasMain + "§3(1.0代表已安装主机)",
        "§2主机类型：§a" + MainName + "§3（最大容量" + MainMaxAmount + "§3bio）",
        "§2当前数据：§a" + remainBio + "bio§3/" + MainMaxAmount + "bio", // 补全单位，更规范
        "§2//////// §aBioTech§2 ////////",
        "§9当前特征码：§b" + remainQuarkType + "§3（" + remainTypeName + "）",
        "§9调节剂含量：§b" + remainQuark + "§bmb§3/" + CoolantMaxNum + "mb",
        "§9所需特征码：§b" + remainNeed,
    ];

    // 修复3：合理的温度过低判断（针对remainBio，而非remainHasMain）
    if (remainHasMain < 1.0f) { 
        info += "§c 当前未安装主机！";
    } 

    event.extraInfo = info;
});
		
//
function registerMainRecipe(recipeIdSuffix as string, MainItem as IItemStack, MainTemp as float, MainName as string, MainID as float) {
    RecipeBuilder.newBuilder("quarkhandlering_" + recipeIdSuffix, "quarkhandle",100)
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
		
    RecipeBuilder.newBuilder("quarkhandlering_Out_" + recipeIdSuffix, "quarkhandle",100)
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
RecipeBuilder.newBuilder("quarkhandleIn", "quarkhandle",1)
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
	
RecipeBuilder.newBuilder("quarkhandleIn10", "quarkhandle",1)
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
	
RecipeBuilder.newBuilder("quarkhandleIn200", "quarkhandle",1)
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
	
RecipeBuilder.newBuilder("quarkhandleIn4000", "quarkhandle",1)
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
	
RecipeBuilder.newBuilder("quarkhandleIn80000", "quarkhandle",1)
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
	
RecipeBuilder.newBuilder("quarkhandleIn1600000", "quarkhandle",1)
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
// ===================== 调节清零 =====================

RecipeBuilder.newBuilder("quarkhandleallow","quarkhandle",1)
        .addItemInput(<contenttweaker:one> * 1)
        .addFluidOutput(<liquid:stable_liquid_base> * 1)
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
		
            val remainQuark = isNull(map["QuarkAmount"]) ? 0.0f : map["QuarkAmount"].asFloat();

            if (remainQuark <= 0.9f) {
                event.setFailed("当前无调节剂含量，无需排空"); 
                return;
            }
        })
    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val remainQuark = isNull(map["QuarkAmount"]) ? 0.0f : map["QuarkAmount"].asFloat();
		
		val outX = 1.0f * remainQuark;
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:fluid", "output", outX , 1, false).build());
    })
        .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainQuarkType = isNull(map["QuarkTypeAmount"]) ? 0.0f : map["QuarkTypeAmount"].asFloat();
            val remainQuark = isNull(map["QuarkAmount"]) ? 0.0f : map["QuarkAmount"].asFloat();
            val remainTypeName = isNull(map["TypeName"]) ? "无" : map["TypeName"].asString();
            val CoolantMaxNum = 32000000.0f;
			val nextID = 0.0f;
			val nextQuark = 0.0f;
			val newName ="无";
            map["QuarkTypeAmount"] = nextID;
            map["QuarkAmount"] = nextQuark;
            map["TypeName"] = newName;
            ctrl.customData = data; 
        })

        .addRecipeTooltip("夸克调节排空器运行。")
        .addRecipeTooltip("仅制造状态特征码不为0.0时可运作。")
        .addRecipeTooltip("输入信号1将夸克调节状态清除")
        .addRecipeTooltip("及排空夸克调节剂含量并以夸克调节剂基底形式输出")
		.setThreadName("夸克调节排空器")
        .build();


// ===================== 夸克调节 =====================

function registerQuarkRecipe(recipeIdSuffix as string, MainItem as ILiquidStack, type as float, QuarkName as string) {
    RecipeBuilder.newBuilder("quarkhandleing_" + recipeIdSuffix, "quarkhandle",5)
        .addFluidInput(MainItem * 1000)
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
			
            val remainQuarkType = isNull(map["QuarkTypeAmount"]) ? 0.0f : map["QuarkTypeAmount"].asFloat();

            if (remainQuarkType != type && remainQuarkType != 0.0f) {
                event.setFailed("当前已有状态且不匹配此调节剂"); 
                return;
            }
        })
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();  

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();	
	    val remainStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();	
		
		val NewStart = 1.0f;
        map["StartAmount"] = NewStart;
		 
        ctrl.customData = data;
	})
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainQuarkType = isNull(map["QuarkTypeAmount"]) ? 0.0f : map["QuarkTypeAmount"].asFloat();
            val remainQuark = isNull(map["QuarkAmount"]) ? 0.0f : map["QuarkAmount"].asFloat();
            val remainTypeName = isNull(map["TypeName"]) ? "无" : map["TypeName"].asString();
            val CoolantMaxNum = 32000000.0f;
			val nextID = type;
			val nextQuark = Math.min(remainQuark + 1000.0f, CoolantMaxNum);
			val newName = QuarkName;
            map["QuarkTypeAmount"] = nextID;
            map["QuarkAmount"] = nextQuark;
            map["TypeName"] = newName;
			
	        val remainStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();	
		
		    val NewStart = 1.0f;
            map["StartAmount"] = NewStart;
		
            ctrl.customData = data; 
        })

        .addRecipeTooltip("夸克调节注入器运行。")
        .addRecipeTooltip("仅制造状态特征码为0.0或" + type + "时可运作。")
        .addRecipeTooltip("输入" + QuarkName + "将夸克调节状态调节为" + type)
        .addRecipeTooltip("并增加1000.0mb夸克调节剂含量")
		.setThreadName("夸克调节注入器")
        .build();
		
}

// ===================== 穷举注册：夸克分离稳定调节剂 001 ~ 016 =====================
registerQuarkRecipe("stable_01", <liquid:stable_liquid_01>, 1.0f, "夸克分离稳定调节剂-001");
registerQuarkRecipe("stable_02", <liquid:stable_liquid_02>, 2.0f, "夸克分离稳定调节剂-002");
registerQuarkRecipe("stable_03", <liquid:stable_liquid_03>, 3.0f, "夸克分离稳定调节剂-003");
registerQuarkRecipe("stable_04", <liquid:stable_liquid_04>, 4.0f, "夸克分离稳定调节剂-004");
registerQuarkRecipe("stable_05", <liquid:stable_liquid_05>, 5.0f, "夸克分离稳定调节剂-005");
registerQuarkRecipe("stable_06", <liquid:stable_liquid_06>, 6.0f, "夸克分离稳定调节剂-006");
registerQuarkRecipe("stable_07", <liquid:stable_liquid_07>, 7.0f, "夸克分离稳定调节剂-007");
registerQuarkRecipe("stable_08", <liquid:stable_liquid_08>, 8.0f, "夸克分离稳定调节剂-008");
registerQuarkRecipe("stable_09", <liquid:stable_liquid_09>, 9.0f, "夸克分离稳定调节剂-009");
registerQuarkRecipe("stable_10", <liquid:stable_liquid_10>, 10.0f, "夸克分离稳定调节剂-010");
registerQuarkRecipe("stable_11", <liquid:stable_liquid_11>, 11.0f, "夸克分离稳定调节剂-011");
registerQuarkRecipe("stable_12", <liquid:stable_liquid_12>, 12.0f, "夸克分离稳定调节剂-012");
registerQuarkRecipe("stable_13", <liquid:stable_liquid_13>, 13.0f, "夸克分离稳定调节剂-013");
registerQuarkRecipe("stable_14", <liquid:stable_liquid_14>, 14.0f, "夸克分离稳定调节剂-014");
registerQuarkRecipe("stable_15", <liquid:stable_liquid_15>, 15.0f, "夸克分离稳定调节剂-015");
registerQuarkRecipe("stable_16", <liquid:stable_liquid_16>, 16.0f, "夸克分离稳定调节剂-016");

// ===================== 维护清零 =====================
RecipeBuilder.newBuilder("quarkhandlefix","quarkhandle",5)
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
		
            val remainQuark = isNull(map["QuarkAmount"]) ? 0.0f : map["QuarkAmount"].asFloat();
	        val remainStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();	
			
            if (remainQuark != 0.0f && remainStart != 0.0f) {
                event.setFailed("当前夸克调节剂含量非空，无需调控"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			
            val remainQuark = isNull(map["QuarkAmount"]) ? 0.0f : map["QuarkAmount"].asFloat();
	        val remainStart = isNull(map["StartAmount"]) ? 0.0f : map["StartAmount"].asFloat();	
            if (remainQuark == 0.0f && remainStart == 0.0f) {
            val remainQuarkType = isNull(map["QuarkTypeAmount"]) ? 0.0f : map["QuarkTypeAmount"].asFloat();
            val remainTypeName = isNull(map["TypeName"]) ? "无" : map["TypeName"].asString();
			val nextID = 0.0f;
			val newName ="无";
            map["QuarkTypeAmount"] = nextID;
            map["TypeName"] = newName;
            ctrl.customData = data; 
            }
        })

        .addRecipeTooltip("归零维护线程运行。")
        .addRecipeTooltip("无夸克调节剂含量时将特征码维护归零。")
		.setThreadName("归零维护线程")
        .build();
		
// ===================== 夸克配方 =====================
function registerForge(recipeId as string, inputs as IIngredient[], outputs as IIngredient[]) {

RecipeBuilder.newBuilder("quarkhandle" + recipeId + "_" + "First", "quarkhandle",10)
        .addItemInputs(inputs)  
        .addItemOutputs(outputs)  		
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
    })
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();  

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();	
		
        val world = ctrl.world;
        val random = world.random;

        val remainNeed = isNull(map["NeedAmount"]) ? 0.0f : map["NeedAmount"].asFloat();
		
        // 生成 1 ~ 16 的随机整数
        val randomNeed = 1 + random.nextInt(16);

        // 存入 map，key = NeedAmount
        map["NeedAmount"] = randomNeed;

   		  val pos = ctrl.pos;
   		  val lightapos = pos.up(-2); 
   		  val lightbpos = pos.up(2); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightbpos); 
   		 });        
		 
        ctrl.customData = data;
	})
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("加热中...");
	})
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		
		val remainNeed = isNull(map["NeedAmount"]) ? 0.0f : map["NeedAmount"].asFloat();
        val remainQuarkType = isNull(map["QuarkTypeAmount"]) ? 0.0f : map["QuarkTypeAmount"].asFloat();
        val remainQuark = isNull(map["QuarkAmount"]) ? 0.0f : map["QuarkAmount"].asFloat();
		
        if (remainQuark < 4000.0f) {
		    val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            event.preventProgressing("夸克调节剂含量不足！"); 
       } else if (remainQuarkType != remainNeed) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

			
		  val world = ctrl.world;
   		  val pos = ctrl.pos;
   		  val lightapos = pos.up(-2); 
   		  val lightbpos = pos.up(2); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:glass>, lightbpos); 
   		 });        
		 
            event.preventProgressing("所使用的调节剂不和当前编码适应！"); 

	   } else {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
	   
	   	  val world = ctrl.world;
   		  val pos = ctrl.pos;
   		  val lightapos = pos.up(-2); 
   		  val lightbpos = pos.up(2); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:glass>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightbpos); 
   		 });        
	   if (remainBio < 145.0f) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            event.preventProgressing("Bio不足！"); 
	   } else {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
            val newBio = Math.max(remainBio - 145.0f, 0.0f);
            map["BioAmount"] = newBio;
            ctrl.customData = data; 
	   }
	}
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();	 
        val remainNeed = isNull(map["NeedAmount"]) ? 0.0f : map["NeedAmount"].asFloat();
		
        val finalNeed = 0.0f;

        map["NeedAmount"] = finalNeed;
		
		
            val remainQuark = isNull(map["QuarkAmount"]) ? 0.0f : map["QuarkAmount"].asFloat();
			val nextQuark = Math.min(remainQuark - 4000.0f, 0.0f);
            map["QuarkAmount"] = nextQuark;
			
			
	   	  val world = ctrl.world;
   		  val pos = ctrl.pos;
   		  val lightapos = pos.up(-2); 
   		  val lightbpos = pos.up(2); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:glass>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:glass>, lightbpos); 
   		 });       
		 
	        ctrl.customData = data; 
	})
	
    .addRecipeTooltip("夸克分离机运行。")
    .addRecipeTooltip("能量消耗：145.0Bio/t。")
    .addRecipeTooltip("开始合成时机器会随机生成1~16随机一个的所需编码")
    .addRecipeTooltip("此时需要消耗对应的4000.0mb的夸克调节剂才能使配方运行成功")
    .addRecipeTooltip("所需编码只能从机器中浏览无法被提取到外界")
    .addRecipeTooltip("红石信号：")
    .addRecipeTooltip("开始合成时亮起两盏红石灯")
    .addRecipeTooltip("调节剂错误时亮起下方红石灯")
    .addRecipeTooltip("调节剂正确时亮起上方红石灯")
    .addRecipeTooltip("合成完成后关闭所有红石灯")
    .addRecipeTooltip("注意事项：有些状态下红石灯被人为破坏后不会自动复原")
    .setThreadName("夸克分离机") 
    .build();

}


registerForge("1", [<contenttweaker:proton>*32, <contenttweaker:sun_liquids_constraint_unit>*1, <contenttweaker:magnetic_matter_ingot>*32], [<contenttweaker:up_quark>*64, <contenttweaker:down_quark>*32]);
registerForge("2", [<contenttweaker:neutron>*32,<contenttweaker:sun_liquids_constraint_unit>*1, <contenttweaker:magnetic_matter_ingot>*32, <stlpigmod:zero_dust>*64], [<contenttweaker:up_quark>*32, <contenttweaker:down_quark>*64]);
registerForge("3", [<contenttweaker:antiproton>*32, <contenttweaker:sun_liquids_constraint_unit>*1, <contenttweaker:magnetic_matter_ingot>*32], [<contenttweaker:antiup_quark>*64, <contenttweaker:antidown_quark>*32]);
registerForge("4", [<contenttweaker:antineutron>*32, <contenttweaker:sun_liquids_constraint_unit>*1, <contenttweaker:magnetic_matter_ingot>*32, <stlpigmod:zero_dust>*64], [<contenttweaker:antiup_quark>*32, <contenttweaker:antidown_quark>*64]);
registerForge("5", [<contenttweaker:lichtenberg_ingot>*4, <stlpigmod:quantum_foam_ingot>*24, <contenttweaker:magnetic_matter_ingot>*32], [<contenttweaker:photon>*64]);
registerForge("6", [<contenttweaker:photon>*64, <stlpigmod:tesseract>*1, <stlpigmod:quantum_foam_ingot>*60, <contenttweaker:magnetic_matter_ingot>*8], [<contenttweaker:gluon>*64]);



