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



//
MachineModifier.setMaxThreads("thirdcosmicfusion",0);

//
val MainInputThreadName = "主机装配器";
val MainInputThread = FactoryRecipeThread.createCoreThread(MainInputThreadName);
MachineModifier.addCoreThread("thirdcosmicfusion", MainInputThread);

//
val MainOutputThreadName = "主机拆除器";
val MainOutputThread = FactoryRecipeThread.createCoreThread(MainOutputThreadName);
MachineModifier.addCoreThread("thirdcosmicfusion", MainOutputThread);

//
val BusThreadName = "微型宇宙三联总线";
val BusThread = FactoryRecipeThread.createCoreThread(BusThreadName);
MachineModifier.addCoreThread("thirdcosmicfusion", BusThread);

//
val AdjustThreadName = "特征调节线程";
val AdjustThread = FactoryRecipeThread.createCoreThread(AdjustThreadName);
MachineModifier.addCoreThread("thirdcosmicfusion", AdjustThread);

//
val LampThreadName = "宇宙特征指示器";
val LampThread = FactoryRecipeThread.createCoreThread(LampThreadName);
MachineModifier.addCoreThread("thirdcosmicfusion", LampThread);

//
val BioInThreadName = "能源输入主线";
val BioInThread = FactoryRecipeThread.createCoreThread(BioInThreadName);
MachineModifier.addCoreThread("thirdcosmicfusion", BioInThread);

//
val BioInAThreadName = "10倍能源输入主线";
val BioInAThread = FactoryRecipeThread.createCoreThread(BioInAThreadName);
MachineModifier.addCoreThread("thirdcosmicfusion", BioInAThread);

//
val BioInBThreadName = "200倍能源输入主线";
val BioInBThread = FactoryRecipeThread.createCoreThread(BioInBThreadName);
MachineModifier.addCoreThread("thirdcosmicfusion", BioInBThread);

//
val BioInCThreadName = "4000倍能源输入主线";
val BioInCThread = FactoryRecipeThread.createCoreThread(BioInCThreadName);
MachineModifier.addCoreThread("thirdcosmicfusion", BioInCThread);

//
val BioInDThreadName = "80000倍能源输入主线";
val BioInDThread = FactoryRecipeThread.createCoreThread(BioInDThreadName);
MachineModifier.addCoreThread("thirdcosmicfusion", BioInDThread);

//
val BioInEThreadName = "1600000倍能源输入主线";
val BioInEThread = FactoryRecipeThread.createCoreThread(BioInEThreadName);
MachineModifier.addCoreThread("thirdcosmicfusion", BioInEThread);

MMEvents.onControllerGUIRender("thirdcosmicfusion", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
    val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
    val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
    val remainEigenvalue = isNull(map["remainEigenvalue"]) ? 0.0f : map["remainEigenvalue"].asFloat();
    val remainTrue = isNull(map["remainTrue"]) ? 0.0f : map["remainTrue"].asFloat();

    val MainName = isNull(map["MainName"]) ? "无" : map["MainName"].asString();

    var info as string[] = [
        "§d<♦><♦><♦> 宇宙三聚化枢纽 <♦><♦><♦>",
        "§f输入材料后会获得1-50的初始特征值",
        "§f调节特征值值1后可以进行合成",
        "§f合成时会亮起红石灯对应四种特征值情况",
        "§2//////// §aBioTech§2 ////////",
        "§2安装状态：§a" + remainHasMain + "§3(1.0代表已安装主机)",
        "§2主机类型：§a" + MainName + "§3（最大容量" + MainMaxAmount + "§3bio）",
        "§2当前数据：§a" + remainBio + "bio§3/" + MainMaxAmount + "bio",
        "§2//////// §aBioTech§2 ////////",
        "§9合成状态：§b" + remainTrue + "§3(1.0代表循环进行中)",
        "§9特征值：§b" + remainEigenvalue,
    ];

    if (remainHasMain < 1.0f) {
        info += "§c 当前未安装主机！";
    } else if (remainTrue > 0.9f && remainEigenvalue == 1.0f) {
        info += "§a 特征值已收敛，可执行宇宙融合！";
    }

    event.extraInfo = info;
});

//
function registerMainRecipe(recipeIdSuffix as string, MainItem as IItemStack, MainTemp as float, MainName as string, MainID as float) {
    RecipeBuilder.newBuilder("thirdcosmicfusionring_" + recipeIdSuffix, "thirdcosmicfusion",100)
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

    RecipeBuilder.newBuilder("thirdcosmicfusionring_Out_" + recipeIdSuffix, "thirdcosmicfusion",100)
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
RecipeBuilder.newBuilder("thirdcosmicfusionIn", "thirdcosmicfusion",1)
    .addFluidInput(<liquid:stlpig_bio>*1)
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

RecipeBuilder.newBuilder("thirdcosmicfusionIn10", "thirdcosmicfusion",1)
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

RecipeBuilder.newBuilder("thirdcosmicfusionIn200", "thirdcosmicfusion",1)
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

RecipeBuilder.newBuilder("thirdcosmicfusionIn4000", "thirdcosmicfusion",1)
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

RecipeBuilder.newBuilder("thirdcosmicfusionIn80000", "thirdcosmicfusion",1)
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

RecipeBuilder.newBuilder("thirdcosmicfusionIn1600000", "thirdcosmicfusion",1)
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

// ===================== 开始配方 =====================
// 输入开始配方，随机特征值1-50
RecipeBuilder.newBuilder("thirdcosmicfusion_start", "thirdcosmicfusion",2)
    .addFluidInput(<liquid:mini_cosmos_crystal>*15000).setChance(0.0)
    .setComputingCheck(100.0)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainTrue = isNull(map["remainTrue"]) ? 0.0f : map["remainTrue"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！");
            return;
        }

        if (remainTrue > 0.9f) {
            event.setFailed("特征值循环未完成，无法开始新配方！");
            return;
        }
    })

    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		val world = ctrl.world;

        // random特征值map值从1-50
        val random = world.random;
        val newEigenvalue = random.nextInt(50) + 1.0f;

        map["remainEigenvalue"] = newEigenvalue;
        map["remainTrue"] = 1.0f;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("特征值激发中...");
	})
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		
        if (remainBio < 9000.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 9000.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })

    .addRecipeTooltip("微型宇宙三联总线运行。")
    .addRecipeTooltip("输入原料开始激活宇宙联会")
    .addRecipeTooltip("随机生成1-50的特征值并锁定循环。")
    .addRecipeTooltip("能量消耗：9000.0Bio/t。")
    .addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("微型宇宙三联总线")
    .build();

// ===================== 奇数调节 =====================
// 特征值为非1奇数时可投入，内部值x3+1
RecipeBuilder.newBuilder("thirdcosmicfusion_odd", "thirdcosmicfusion",2)
    .addItemInput(<contenttweaker:eternity_gear>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainTrue = isNull(map["remainTrue"]) ? 0.0f : map["remainTrue"].asFloat();
        val remainEigenvalue = isNull(map["remainEigenvalue"]) ? 0.0f : map["remainEigenvalue"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！");
            return;
        }

        if (remainTrue < 1.0f) {
            event.setFailed("尚未开始特征值循环！");
            return;
        }

        if (remainEigenvalue == 1.0f) {
            event.setFailed("特征值已收敛为1，循环结束，不允许调节！");
            return;
        }

        if (remainEigenvalue % 2.0f != 1.0f) {
            event.setFailed("当前特征值不是奇数，无法使用奇数调节！");
            return;
        }
    })

    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainEigenvalue = isNull(map["remainEigenvalue"]) ? 0.0f : map["remainEigenvalue"].asFloat();

        // 内部值x3后再+1
        val newEigenvalue = remainEigenvalue * 3.0f + 1.0f;

        map["remainEigenvalue"] = newEigenvalue;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("奇数调节中...");
	})
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		
        if (remainBio < 9000.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 9000.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })

    .addRecipeTooltip("特征调节线程运行。")
    .addRecipeTooltip("特征值为非1奇数时可投入永恒齿轮进行调节。")
    .addRecipeTooltip("将内部特征值乘3后加1。")
    .addRecipeTooltip("能量消耗：9000.0Bio/t。")
    .setThreadName("特征调节线程")
    .build();

// ===================== 偶数调节 =====================
// 特征值为非0偶数时可投入，内部值除2
RecipeBuilder.newBuilder("thirdcosmicfusion_even", "thirdcosmicfusion",2)
    .addItemInput(<contenttweaker:end_gear>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainTrue = isNull(map["remainTrue"]) ? 0.0f : map["remainTrue"].asFloat();
        val remainEigenvalue = isNull(map["remainEigenvalue"]) ? 0.0f : map["remainEigenvalue"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！");
            return;
        }

        if (remainTrue < 1.0f) {
            event.setFailed("尚未开始特征值循环！");
            return;
        }

        if (remainEigenvalue % 2.0f != 0.0f || remainEigenvalue <= 0.0f) {
            event.setFailed("当前特征值不是偶数，无法使用偶数调节！");
            return;
        }
    })

    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainEigenvalue = isNull(map["remainEigenvalue"]) ? 0.0f : map["remainEigenvalue"].asFloat();

        // 内部值除2
        val newEigenvalue = Math.floor(remainEigenvalue / 2.0f);

        map["remainEigenvalue"] = newEigenvalue;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("偶数调节中...");
	})
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		
        if (remainBio < 9000.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 9000.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })

    .addRecipeTooltip("特征调节线程运行。")
    .addRecipeTooltip("特征值为非0偶数时可投入终焉齿轮进行调节。")
    .addRecipeTooltip("将机器内部特征值÷2")
    .addRecipeTooltip("能量消耗：9000.0Bio/t。")
    .setThreadName("特征调节线程")
    .build();

// ===================== 宇宙融合 =====================
RecipeBuilder.newBuilder("thirdcosmicfusion_finish", "thirdcosmicfusion",2)
    .addFluidInput(<liquid:mini_cosmos_crystal>*15000)
    .addFluidOutput(<liquid:cosmic_crystal>*5000)
    .setComputingCheck(100.0)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainTrue = isNull(map["remainTrue"]) ? 0.0f : map["remainTrue"].asFloat();
        val remainEigenvalue = isNull(map["remainEigenvalue"]) ? 0.0f : map["remainEigenvalue"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！");
            return;
        }

        if (remainTrue < 1.0f) {
            event.setFailed("尚未开始特征值循环！");
            return;
        }

        if (remainEigenvalue != 1.0f) {
            event.setFailed("特征值尚未收敛为1，无法执行宇宙融合！");
            return;
        }
    })

    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        // remainTrue变成0，奇数偶数调节不允许执行
        map["remainTrue"] = 0.0f;
        map["remainEigenvalue"] = 0.0f;
        ctrl.customData = data;
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		
        if (remainBio < 9000.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 9000.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("宇宙融合中...");
	})

    .addRecipeTooltip("微型宇宙三联总线运行。")
    .addRecipeTooltip("特征值为1时可融合三份宇宙为一体。")
    .addRecipeTooltip("融合完成后合成状态重置为0.0")
    .addRecipeTooltip("能量消耗：9000.0Bio/t。")
    .addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("微型宇宙三联总线")
    .build();

// ===================== 宇宙特征指示器 ====================
// 双不亮=特征值0　上亮=非1奇数　下亮=非0偶数　双亮=特征值1
RecipeBuilder.newBuilder("thirdcosmicfusion_lamp", "thirdcosmicfusion",2)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！");
            return;
        }

    })
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val pos = ctrl.pos;

        val remainEigenvalue = isNull(map["remainEigenvalue"]) ? 0.0f : map["remainEigenvalue"].asFloat();

        val lightUpPos = pos.up(3);
        val lightDownPos = pos.up(-3);

        if (remainEigenvalue == 0.0f) {

            // 双不亮：特征值为0
            Sync.addSyncTask(function(){
                world.setBlockState(<blockstate:minecraft:glass>, lightUpPos);
                world.setBlockState(<blockstate:minecraft:glass>, lightDownPos);
            });

        } else if (remainEigenvalue == 1.0f) {

            // 双亮：特征值刚好是1
            Sync.addSyncTask(function(){
                world.setBlockState(<blockstate:minecraft:redstone_block>, lightUpPos);
                world.setBlockState(<blockstate:minecraft:redstone_block>, lightDownPos);
            });

        } else if (remainEigenvalue % 2.0f == 1.0f) {

            // 上亮：非1奇数
            Sync.addSyncTask(function(){
                world.setBlockState(<blockstate:minecraft:redstone_block>, lightUpPos);
                world.setBlockState(<blockstate:minecraft:glass>, lightDownPos);
            });

        } else {

            // 下亮：非0偶数
            Sync.addSyncTask(function(){
                world.setBlockState(<blockstate:minecraft:glass>, lightUpPos);
                world.setBlockState(<blockstate:minecraft:redstone_block>, lightDownPos);
            });

        }
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("宇宙特征监控中...");
	})

    .addRecipeTooltip("宇宙特征指示器运行。")
    .addRecipeTooltip("特征值为0时关闭两盏红石灯。")
    .addRecipeTooltip("特征值为非1奇数时亮起上方红石灯。")
    .addRecipeTooltip("特征值为非0偶数时亮起下方红石灯。")
    .addRecipeTooltip("特征值恰好为1时亮起两站红石灯。")
    .setThreadName("宇宙特征指示器")
    .build();
