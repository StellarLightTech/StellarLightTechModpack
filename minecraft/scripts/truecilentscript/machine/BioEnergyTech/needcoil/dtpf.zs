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
MachineModifier.setMaxThreads("dimensionplasmaforge",0);

//
val RingInputThreadName = "线圈装配器";
val RingInputThread = FactoryRecipeThread.createCoreThread(RingInputThreadName);
MachineModifier.addCoreThread("dimensionplasmaforge", RingInputThread);

//
val RingOutputThreadName = "线圈拆除器";
val RingOutputThread = FactoryRecipeThread.createCoreThread(RingOutputThreadName);
MachineModifier.addCoreThread("dimensionplasmaforge", RingOutputThread);

//
val MainInputThreadName = "主机装配器";
val MainInputThread = FactoryRecipeThread.createCoreThread(MainInputThreadName);
MachineModifier.addCoreThread("dimensionplasmaforge", MainInputThread);

//
val MainOutputThreadName = "主机拆除器";
val MainOutputThread = FactoryRecipeThread.createCoreThread(MainOutputThreadName);
MachineModifier.addCoreThread("dimensionplasmaforge", MainOutputThread);

//
val BioInThreadName = "能源输入主线";
val BioInThread = FactoryRecipeThread.createCoreThread(BioInThreadName);
MachineModifier.addCoreThread("dimensionplasmaforge", BioInThread);

//
val BioInAThreadName = "10倍能源输入主线";
val BioInAThread = FactoryRecipeThread.createCoreThread(BioInAThreadName);
MachineModifier.addCoreThread("dimensionplasmaforge", BioInAThread);

//
val BioInBThreadName = "200倍能源输入主线";
val BioInBThread = FactoryRecipeThread.createCoreThread(BioInBThreadName);
MachineModifier.addCoreThread("dimensionplasmaforge", BioInBThread);

//
val BioInCThreadName = "4000倍能源输入主线";
val BioInCThread = FactoryRecipeThread.createCoreThread(BioInCThreadName);
MachineModifier.addCoreThread("dimensionplasmaforge", BioInCThread);

//
val BioInDThreadName = "80000倍能源输入主线";
val BioInDThread = FactoryRecipeThread.createCoreThread(BioInDThreadName);
MachineModifier.addCoreThread("dimensionplasmaforge", BioInDThread);

MMEvents.onControllerGUIRender("dimensionplasmaforge", function(event as ControllerGUIRenderEvent) {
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

    var info as string[] = [
        "§b<♦><♦><♦> 超等离子维度锻炉 <♦><♦><♦>",
        "§f安装线圈后才可进行锻造",
        "§f拥有十条只能分配的线程",
        "§2//////// §aBioTech§2 ////////",
        "§2安装状态：§a" + remainHasMain + "§3(1.0代表已安装主机)",
        "§2主机类型：§a" + MainName + "§3（最大容量" + MainMaxAmount + "§3bio）",
        "§2当前数据：§a" + remainBio + "bio§3/" + MainMaxAmount + "bio", // 补全单位，更规范
        "§2//////// §aBioTech§2 ////////",
        "§9安装状态：§b" + remainHasRing + "§3(1.0代表已安装线圈)",
        "§9已装线圈：§b" + coilName + "§3（" + RingTAmount + "§3℃）",
    ];

    // 修复3：合理的温度过低判断（针对remainHeat，而非remainHasRing）
	    // 修复3：合理的温度过低判断（针对remainBio，而非remainHasMain）
    if (remainHasMain < 1.0f) { 
        info += "§c 当前未安装主机！";
    } else if (remainHasRing < 1.0f) { // 未装线圈提示
        info += "§c 未安装线圈，无法升温！";
    }

    event.extraInfo = info;
});
	
//
function registerMainRecipe(recipeIdSuffix as string, MainItem as IItemStack, MainTemp as float, MainName as string, MainID as float) {
    RecipeBuilder.newBuilder("dimensionplasmaforgemainring_" + recipeIdSuffix, "dimensionplasmaforge",100)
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
		
    RecipeBuilder.newBuilder("dimensionplasmaforgemainring_Out_" + recipeIdSuffix, "dimensionplasmaforge",100)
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
RecipeBuilder.newBuilder("dimensionplasmaforgeIn", "dimensionplasmaforge",1)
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
	
RecipeBuilder.newBuilder("dimensionplasmaforgeIn10", "dimensionplasmaforge",1)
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
	
RecipeBuilder.newBuilder("dimensionplasmaforgeIn200", "dimensionplasmaforge",1)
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
	
RecipeBuilder.newBuilder("dimensionplasmaforgeIn4000", "dimensionplasmaforge",1)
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
	
RecipeBuilder.newBuilder("dimensionplasmaforgeIn80000", "dimensionplasmaforge",1)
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
		
//
function registerCoilRecipe(recipeIdSuffix as string, coilItem as IItemStack, coilTemp as float, coilName as string, coilID as float) {
		
		
    RecipeBuilder.newBuilder("dimensionplasmaforgering_" + recipeIdSuffix, "dimensionplasmaforge",100)
        .addItemInput(coilItem * 64)
        .addItemInput(coilItem * 64)
        .addItemInput(coilItem * 20)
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
		
		
    RecipeBuilder.newBuilder("dimensionplasmaforgering_Out_" + recipeIdSuffix, "dimensionplasmaforge",100)
        .addItemInput(<contenttweaker:coil_out> * 1)
        .addItemOutput(coilItem * 64)
        .addItemOutput(coilItem * 64)
        .addItemOutput(coilItem * 20)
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
// ===================== 合成 =====================

function registerForgeRecipe(threadId as string, Slot as float) {
    val threadDisplayName = "超等离子维度锻造线程 #" + threadId; 
    val HotNumThreadName = threadDisplayName;
    val HotNumThread = FactoryRecipeThread.createCoreThread(HotNumThreadName);
    MachineModifier.addCoreThread("dimensionplasmaforge", HotNumThread); 
	
    //量子反常
    RecipeBuilder.newBuilder("dimensionplasmaforge_1_" + threadId, "dimensionplasmaforge", 10)
        .addFluidInput(<liquid:ultima_catalyst_t1> * 1000)
        .addFluidInput(<liquid:molten_lighturanium> * 1440)
        .addFluidInput(<liquid:molten_tritanium> * 1440)
        .addItemInput(<draconicevolution:particle_generator:2> * 1)
        .addItemInput(<mets:diamond_lens> * 1)
        .addItemOutput(<contenttweaker:quantum_anomaly> * 1)
		.addFluidOutput(<liquid:ultimate_residue> * 1000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 10000.0f) {
                event.setFailed("线圈耐热至少达到10000.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到10000.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //彩色玻璃
    RecipeBuilder.newBuilder("dimensionplasmaforge_2_" + threadId, "dimensionplasmaforge", 10)
        .addFluidInput(<liquid:ultima_catalyst_t3> * 2000)
        .addItemInput(<contenttweaker:quantum_anomaly> * 1)
        .addItemInput(<ore:blockGlass> * 64)
		.addFluidOutput(<liquid:molten_chromatic_glass> * 3600)
		.addFluidOutput(<liquid:ultimate_residue> * 2000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 10000.0f) {
                event.setFailed("线圈耐热至少达到10000.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到10000.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //海珀珍
    RecipeBuilder.newBuilder("dimensionplasmaforge_3_" + threadId, "dimensionplasmaforge", 10)
        .addFluidInput(<liquid:ultima_catalyst_t1> * 1000)
        .addFluidInput(<liquid:dragon_blood> * 8000)
        .addFluidInput(<liquid:molten_rhugnor> * 576)
        .addFluidInput(<liquid:neutron> * 400)
		.addFluidOutput(<liquid:molten_hypogen> * 144)
		.addFluidOutput(<liquid:ultimate_residue> * 1000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 10200.0f) {
                event.setFailed("线圈耐热至少达到10200.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到10200.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //调律源金
    RecipeBuilder.newBuilder("dimensionplasmaforge_4_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:ultimate_residue> * 5000)
        .addFluidInput(<liquid:metastable_oganesson> * 1152)
        .addFluidInput(<liquid:rainbow_metal_liquids> * 2304)
        .addFluidInput(<liquid:space_liquids> * 288)
		.addFluidOutput(<liquid:molten_shirabon> * 144)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 13500.0f) {
                event.setFailed("线圈耐热至少达到13500.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到13500.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //六相铜
    RecipeBuilder.newBuilder("dimensionplasmaforge_5_" + threadId, "dimensionplasmaforge", 10)
	    .addItemInput(<avaritia:singularity:5> * 8)
		.addFluidInput(<liquid:titanium_plasma> * 4320)
        .addFluidInput(<liquid:rainbow_metal_liquids> * 5184)
        .addFluidInput(<liquid:molten_chromatic_glass> * 20736)
        .addFluidInput(<liquid:molten_rhugnor> * 2592)
        .addFluidInput(<liquid:molten_crystalline_alloy> * 10368)
        .addFluidInput(<liquid:stellar_colloid> * 10000)
		.addFluidOutput(<liquid:molten_six_phased_copper> * 10368)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 12600.0f) {
                event.setFailed("线圈耐热至少达到12600.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到12600.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //始源超导粗胚
    RecipeBuilder.newBuilder("dimensionplasmaforge_6_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:ultima_catalyst_t5> * 32000)
		.addFluidInput(<liquid:oxygen_plasma> * 2592)
        .addFluidInput(<liquid:space_liquids> * 15552)
        .addFluidInput(<liquid:saccharin_fluid> * 5184)
        .addFluidInput(<liquid:molten_rhugnor> * 5760)
        .addFluidInput(<liquid:polychrome_crystalline> * 2592)
		.addItemInput(<stlpigmod:transcendent_metal_ingot> * 40)
		.addItemOutput(<stlpigmod:superconductor_base_c9> * 40)
		.addFluidOutput(<liquid:ultimate_residue> * 32000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 20000.0f) {
                event.setFailed("线圈耐热至少达到20000.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到20000.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //永恒循环
    RecipeBuilder.newBuilder("dimensionplasmaforge_7_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:primordial_matter> * 1152)
		.addItemInput(<stlpigmod:voidhush_singularity> * 1)
		.addItemInput(<stlpigmod:tesseract> * 1)
		.addItemInput(<contenttweaker:forever_clock> * 1)
		.addItemOutput(<contenttweaker:time_piece> * 1)
		.addFluidOutput(<liquid:molten_shirabon> * 4608)
		.addFluidOutput(<liquid:eternity> * 2304)
		.addFluidOutput(<liquid:temporal_fluid> * 4608)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 16600.0f) {
                event.setFailed("线圈耐热至少达到16600.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到16600.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //时间空间
    RecipeBuilder.newBuilder("dimensionplasmaforge_8_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:space_liquids> * 2880)
		.addItemInput(<stlpigmod:crude_tesseract> * 1)
		.addItemInput(<contenttweaker:quantum_anomaly> * 1)
		.addFluidOutput(<liquid:spatial_fluid> * 1440)
		.addFluidOutput(<liquid:temporal_fluid> * 1440)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 15500.0f) {
                event.setFailed("线圈耐热至少达到15500.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到15500.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //时间
    RecipeBuilder.newBuilder("dimensionplasmaforge_9_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:ultima_catalyst_t5> * 100000)
		.addFluidInput(<liquid:spatial_fluid> * 147456)
		.addItemInput(<matteroverdrive:dilithium_crystal> * 64)
		.addItemInput(<extraplanets:neptune:7> * 4)
		.addItemOutput(<contenttweaker:time_piece> * 3)
		.addFluidOutput(<liquid:temporal_fluid> * 147456)
		.addFluidOutput(<liquid:ultimate_residue> * 100000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 15500.0f) {
                event.setFailed("线圈耐热至少达到15500.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到15500.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //空间
    RecipeBuilder.newBuilder("dimensionplasmaforge_10_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:ultima_catalyst_t5> * 1000)
		.addFluidInput(<liquid:temporal_fluid> * 589824)
		.addFluidInput(<liquid:space_liquids> * 147456)
		.addItemInput(<stlpigmod:tesseract> * 2)
		.addItemInput(<contenttweaker:quantum_anomaly> * 16)
		.addItemOutput(<stlpigmod:crude_tesseract> * 1)
		.addFluidOutput(<liquid:spatial_fluid> * 589824)
		.addFluidOutput(<liquid:ultimate_residue> * 1000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 15500.0f) {
                event.setFailed("线圈耐热至少达到15500.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到15500.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //终焉
    RecipeBuilder.newBuilder("dimensionplasmaforge_11_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:ultima_catalyst_t5> * 1000)
		.addFluidInput(<liquid:dystopia> * 2880)
		.addItemInput(<stlpigmod:final_catalyze> * 1)
		.addFluidOutput(<liquid:end> * 2880)
		.addFluidOutput(<liquid:ultimate_residue> * 1000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 18500.0f) {
                event.setFailed("线圈耐热至少达到18500.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到18500.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //声子
    RecipeBuilder.newBuilder("dimensionplasmaforge_12_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:phonon_crystal_solution> * 4000)
		.addItemInput(<contenttweaker:metastable_oganesson_ingot> * 6)
		.addItemInput(<stlpigmod:superconductor_base_c9> * 6)
		.addItemInput(<contenttweaker:praseodymium_dust> * 45)
		.addFluidOutput(<liquid:phonon_medium> * 1000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 18400.0f) {
                event.setFailed("线圈耐热至少达到18400.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到18400.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //超立方体
    RecipeBuilder.newBuilder("dimensionplasmaforge_13_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:ultima_catalyst_t4> * 1000)
		.addItemInput(<contenttweaker:hyper_pressure_blazing_rock_rod> * 8)
		.addItemInput(<contenttweaker:octiron_rod> * 8)
		.addItemInput(<contenttweaker:time_stick> * 8)
		.addItemInput(<contenttweaker:zero_metal_stick> * 8)
		.addItemInput(<stlpigmod:neutron_plate> * 24)
		.addItemInput(<contenttweaker:sweetener_crystal_screw> * 16)
		.addItemOutput(<stlpigmod:crude_tesseract> * 1)
		.addFluidOutput(<liquid:ultimate_residue> * 1000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 17700.0f) {
                event.setFailed("线圈耐热至少达到17700.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到17700.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //八角铁
    RecipeBuilder.newBuilder("dimensionplasmaforge_14_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:ultima_catalyst_t1> * 1000)
		.addItemInput(<matteroverdrive:tritanium_dust> * 32)
		.addItemInput(<nuclearcraft:compound:8> * 8)
		.addItemInput(<ic2:dust:6> * 20)
		.addItemInput(<extraplanets:tier8_items:5> * 16)
		.addItemInput(<galacticraftcore:item_basic_moon> * 60)
		.addFluidOutput(<liquid:molten_octiron> * 2880)
		.addFluidOutput(<liquid:ultimate_residue> * 1000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 10200.0f) {
                event.setFailed("线圈耐热至少达到10200.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到10200.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();

    //终焉催化剂
    RecipeBuilder.newBuilder("dimensionplasmaforge_15_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:ultima_catalyst_t5> * 1000)
		.addFluidInput(<liquid:polychrome_crystalline> * 4000)
		.addItemInput(<contenttweaker:crude_final_catalyze> * 4)
		.addItemInput(<contenttweaker:neverium_dust> * 16)
		.addItemInput(<contenttweaker:quantum_anomaly> * 1)
		.addItemInput(<contenttweaker:tier_four_singularity> * 1)
		.addItemInput(<extraplanets:tier8_items:4> * 60)
		.addItemOutput(<stlpigmod:final_catalyze> * 4)
		.addFluidOutput(<liquid:ultimate_residue> * 1000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 19100.0f) {
                event.setFailed("线圈耐热至少达到19100.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到19100.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();

    //珊瑚凝聚胚
    RecipeBuilder.newBuilder("dimensionplasmaforge_16_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:ultima_catalyst_t3> * 2000)
		.addFluidInput(<liquid:coral_essence> * 2880)
		.addItemInput(<aoa3:blue_coral> * 64)
		.addItemInput(<aoa3:green_coral> * 64)
		.addItemInput(<aoa3:orange_coral> * 64)
		.addItemInput(<aoa3:pink_coral> * 64)
		.addItemInput(<aoa3:white_coral> * 64)
		.addItemInput(<aoa3:yellow_coral> * 64)
		.addItemOutput(<stlpigmod:coral_condensed_embryo> * 1)
		.addFluidOutput(<liquid:ultimate_residue> * 2000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 16350.0f) {
                event.setFailed("线圈耐热至少达到16350.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到16350.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();

    //量子泡沫
    RecipeBuilder.newBuilder("dimensionplasmaforge_17_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:quantum_matter_slurry> * 5760)
		.addItemInput(<contenttweaker:tennessine_ingot> * 5)		
		.addItemInput(<contenttweaker:quantum_anomaly> * 1)
		.addItemOutput(<stlpigmod:quantum_foam_ingot> * 20)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 15300.0f) {
                event.setFailed("线圈耐热至少达到15300.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到15300.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();

    //超晶化玻璃
    RecipeBuilder.newBuilder("dimensionplasmaforge_18_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:ultima_catalyst_t3> * 1000)
		.addItemInput(<botania:managlass> * 64)
		.addItemInput(<stlpigmod:hyper_crystallized_alloy> * 1)
		.addItemOutput(<stlpigmod:hypercrystallized_glass> * 8)
		.addFluidOutput(<liquid:ultimate_residue> * 1000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 12400.0f) {
                event.setFailed("线圈耐热至少达到12400.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到12400.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //特种导热浆
    RecipeBuilder.newBuilder("dimensionplasmaforge_19_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:redstone> * 10000)
		.addFluidInput(<liquid:molten_thermoconducting_alloy> * 69120)
		.addItemInput(<astralsorcery:itemcraftingcomponent:4> * 32)
		.addFluidOutput(<liquid:special_thermoconducting_slurry> * 1000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 14000.0f) {
                event.setFailed("线圈耐热至少达到14000.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到14000.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();

    //充能逃逸金属超立方体
    RecipeBuilder.newBuilder("dimensionplasmaforge_20_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:ultima_catalyst_t5> * 5000)
		.addItemInput(<stlpigmod:crude_escape_tesseract> * 1)
		.addItemInput(<stlpigmod:amorphous_sweetener> * 4)
		.addItemInput(<contenttweaker:main_sequence_star_crystal_ingot> * 8)
		.addItemOutput(<stlpigmod:escape_tesseract> * 1)
		.addFluidOutput(<liquid:ultimate_residue> * 5000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 251000.0f) {
                event.setFailed("线圈耐热至少达到25100.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到25100.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //半固化约束逃逸金属超立方体
    RecipeBuilder.newBuilder("dimensionplasmaforge_21_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:light_constant_domain> * 2500)
		.addItemInput(<stlpigmod:escape_tesseract> * 1)
		.addItemInput(<contenttweaker:doublelunar_metal_stabilizer_core> * 1)
		.addItemOutput(<stlpigmod:semicured_escape_tesseract> * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 25100.0f) {
                event.setFailed("线圈耐热至少达到25100.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到25100.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //晶质超导粗胚
    RecipeBuilder.newBuilder("dimensionplasmaforge_22_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:ultima_catalyst_t5> * 32000)
		.addFluidInput(<liquid:black_hole_crystal> * 5000)
		.addFluidInput(<liquid:white_hole_crystal> * 5000)
        .addFluidInput(<liquid:spacetime_static_fluid> * 5000)
        .addFluidInput(<liquid:molten_shirabon> * 5760)
        .addFluidInput(<liquid:dystopia> * 5760)
		.addItemInput(<contenttweaker:main_sequence_star_crystal_ingot> * 40)
		.addItemOutput(<stlpigmod:superconductor_base_cx> * 40)
		.addFluidOutput(<liquid:ultimate_residue> * 32000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 24400.0f) {
                event.setFailed("线圈耐热至少达到24400.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到24400.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //超引力晶体
    RecipeBuilder.newBuilder("dimensionplasmaforge_23_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:ultima_catalyst_t5> * 1000)
		.addFluidInput(<liquid:gravitational_matter> * 2000)
		.addItemInput(<stlpigmod:sweetener_crystal_ingot> * 2)
		.addItemInput(<stlpigmod:mixed_crystal> * 2)
		.addItemOutput(<stlpigmod:supergravity_crystal> * 1)
		.addFluidOutput(<liquid:ultimate_residue> * 1000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 24500.0f) {
                event.setFailed("线圈耐热至少达到24500.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到24500.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //空间水晶
    RecipeBuilder.newBuilder("dimensionplasmaforge_24_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:ultima_catalyst_t5> * 1000)
		.addFluidInput(<liquid:spatial_fluid> * 1440)
		.addFluidInput(<liquid:space_fluid> * 1000)
		.addItemInput(<contenttweaker:space_block> * 40)
		.addItemInput(<stlpigmod:mixed_crystal> * 2)
		.addItemInput(<contenttweaker:origin_dust> * 16)
		.addItemOutput(<contenttweaker:spatial_crystal> * 1)
		.addFluidOutput(<liquid:ultimate_residue> * 1000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 24500.0f) {
                event.setFailed("线圈耐热至少达到24500.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到24500.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
    //康威生命时间载体
    RecipeBuilder.newBuilder("dimensionplasmaforge_25_" + threadId, "dimensionplasmaforge", 10)
		.addFluidInput(<liquid:ultima_catalyst_t5> * 1000)
		.addFluidInput(<liquid:temporal_fluid> * 1440)
		.addFluidInput(<liquid:time_fluid> * 1000)
		.addItemInput(<stlpigmod:superconductor_base_cx> * 16)
		.addItemInput(<contenttweaker:forever_clock> * 16)
		.addItemInput(<stlpigmod:condensed_singularity> * 4)
		.addItemInput(<stlpigmod:quantum_foam_block> * 28)		
		.addItemOutput(<stlpigmod:conway_life_time_carrier> * 1)
		.addFluidOutput(<liquid:ultimate_residue> * 1000)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            
		
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈！");
                return;
            }
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装主机！");
                return;
			}
            if (RingTAmount < 24500.0f) {
                event.setFailed("线圈耐热至少达到24500.0℃！当前线圈耐热：" + RingTAmount + "/℃");
                return;
            }

        })

	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
	    val NeedBio = 80.0f;
		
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
	    val NeedBio = 80.0f;
        
        val newBio = Math.max(remainBio - NeedBio, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("进行超等离子维度锻造中...");
        })
        .addRecipeTooltip("线圈耐热温度至少需要达到24500.0℃")
        .addRecipeTooltip("能量消耗：80.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
}


registerForgeRecipe("0",0.0f);
registerForgeRecipe("1",1.0f);
registerForgeRecipe("2",2.0f);
registerForgeRecipe("3",3.0f);
registerForgeRecipe("4",4.0f);
registerForgeRecipe("5",5.0f);
registerForgeRecipe("6",6.0f);
registerForgeRecipe("7",7.0f);
registerForgeRecipe("8",8.0f);
registerForgeRecipe("9",9.0f);