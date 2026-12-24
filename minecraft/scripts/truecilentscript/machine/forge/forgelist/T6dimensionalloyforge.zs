#priority 5501
#loader crafttweaker reloadable

import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.MMEvents;
import mods.modularmachinery.ControllerGUIRenderEvent;
import mods.modularmachinery.MachineTickEvent;
import mods.modularmachinery.RecipeStartEvent;
import mods.modularmachinery.RecipeThread;
import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.IMachineController;
import mods.modularmachinery.RecipeCheckEvent;
import mods.modularmachinery.RecipeTickEvent;
import mods.modularmachinery.RecipeEvent;
import mods.modularmachinery.FactoryRecipeThread;
import mods.modularmachinery.MachineStructureUpdateEvent;
import crafttweaker.block.IBlock;

import crafttweaker.item.IItemStack;
import crafttweaker.util.Math;
import crafttweaker.world.IBlockPos;
import crafttweaker.event.BlockBreakEvent;
import mods.modularmachinery.SmartInterfaceType;
import mods.modularmachinery.RecipeModifier;
import crafttweaker.item.IIngredient;
import mods.modularmachinery.RecipeModifierBuilder;
import mods.modularmachinery.RecipeFinishEvent;
import crafttweaker.world.IFacing;
import mods.modularmachinery.Sync;
import mods.modularmachinery.MachineController;
import crafttweaker.liquid.ILiquidStack;

import crafttweaker.data.IData;
import mods.zenutils.DataUpdateOperation.MERGE;
import mods.modularmachinery.FactoryRecipeTickEvent;
import mods.modularmachinery.FactoryRecipeFinishEvent;
import mods.modularmachinery.FactoryRecipeStartEvent;


//
MachineModifier.setMaxThreads("dimensionalloyforge",0);

//
val RingInputThreadName = "线圈装配器";
val RingInputThread = FactoryRecipeThread.createCoreThread(RingInputThreadName);
MachineModifier.addCoreThread("dimensionalloyforge", RingInputThread);

//
val RingOutputThreadName = "线圈拆除器";
val RingOutputThread = FactoryRecipeThread.createCoreThread(RingOutputThreadName);
MachineModifier.addCoreThread("dimensionalloyforge", RingOutputThread);

//
val MainInputThreadName = "主机装配器";
val MainInputThread = FactoryRecipeThread.createCoreThread(MainInputThreadName);
MachineModifier.addCoreThread("dimensionalloyforge", MainInputThread);

//
val MainOutputThreadName = "主机拆除器";
val MainOutputThread = FactoryRecipeThread.createCoreThread(MainOutputThreadName);
MachineModifier.addCoreThread("dimensionalloyforge", MainOutputThread);

//
val UpThreadName = "锻炉升级树";
val UpThread = FactoryRecipeThread.createCoreThread(UpThreadName);
MachineModifier.addCoreThread("dimensionalloyforge", UpThread);

//
val HeatInputThreadName = "升温装置";
val HeatInputThread = FactoryRecipeThread.createCoreThread(HeatInputThreadName);
MachineModifier.addCoreThread("dimensionalloyforge", HeatInputThread);

//
val ExtraHeatInputThreadName = "热源输入装置";
val ExtraHeatInputThread = FactoryRecipeThread.createCoreThread(ExtraHeatInputThreadName);
MachineModifier.addCoreThread("dimensionalloyforge", ExtraHeatInputThread);

//
val dimensionInputThreadName = "晶体星图约束装置";
val dimensionInputThread = FactoryRecipeThread.createCoreThread(dimensionInputThreadName);
MachineModifier.addCoreThread("dimensionalloyforge", dimensionInputThread);

//
val SignThreadName = "信号检测器";
val SignThread = FactoryRecipeThread.createCoreThread(SignThreadName);
MachineModifier.addCoreThread("dimensionalloyforge", SignThread);

//
val ExtraOutThreadName = "磁物质生产总线";
val ExtraOutThread = FactoryRecipeThread.createCoreThread(ExtraOutThreadName);
MachineModifier.addCoreThread("dimensionalloyforge", ExtraOutThread);

//
val SpecialOutThreadName = "逃逸素生产总线";
val SpecialOutThread = FactoryRecipeThread.createCoreThread(SpecialOutThreadName);
MachineModifier.addCoreThread("dimensionalloyforge", SpecialOutThread);

//
val UnknownOutThreadName = "纯力物质生产总线";
val UnknownOutThread = FactoryRecipeThread.createCoreThread(UnknownOutThreadName);
MachineModifier.addCoreThread("dimensionalloyforge", UnknownOutThread);

//
val BioInThreadName = "能源输入主线";
val BioInThread = FactoryRecipeThread.createCoreThread(BioInThreadName);
MachineModifier.addCoreThread("dimensionalloyforge", BioInThread);

//
val BioInAThreadName = "10倍能源输入主线";
val BioInAThread = FactoryRecipeThread.createCoreThread(BioInAThreadName);
MachineModifier.addCoreThread("dimensionalloyforge", BioInAThread);

//
val BioInBThreadName = "200倍能源输入主线";
val BioInBThread = FactoryRecipeThread.createCoreThread(BioInBThreadName);
MachineModifier.addCoreThread("dimensionalloyforge", BioInBThread);

//
val BioInCThreadName = "4000倍能源输入主线";
val BioInCThread = FactoryRecipeThread.createCoreThread(BioInCThreadName);
MachineModifier.addCoreThread("dimensionalloyforge", BioInCThread);

//
val BioInDThreadName = "80000倍能源输入主线";
val BioInDThread = FactoryRecipeThread.createCoreThread(BioInDThreadName);
MachineModifier.addCoreThread("dimensionalloyforge", BioInDThread);

//
val BioInEThreadName = "1600000倍能源输入主线";
val BioInEThread = FactoryRecipeThread.createCoreThread(BioInEThreadName);
MachineModifier.addCoreThread("dimensionalloyforge", BioInEThread);

//线程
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
registerForgeRecipe("10",10.0f);
registerForgeRecipe("11",11.0f);
registerForgeRecipe("12",12.0f);
registerForgeRecipe("13",13.0f);


function registerForgeRecipe(threadId as string, Need as float) {
    val threadDisplayName = "高温锻造 #" + threadId; 
    val HotNumThreadName = threadDisplayName;
    val HotNumThread = FactoryRecipeThread.createCoreThread(HotNumThreadName);
    MachineModifier.addCoreThread("dimensionalloyforge", HotNumThread); 
}

MMEvents.onControllerGUIRender("dimensionalloyforge", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
    val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
    val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
    val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
    val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
    val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
    val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();
    val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();
    val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
    val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat();
    val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
    val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
    val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();
    val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
    val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat();
    val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat();
    val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat();
    val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat();
    val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat();
	
    val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
	
    val remainStep = isNull(map["StepAmount"]) ? 0.0f : map["StepAmount"].asFloat();
	
    val MainName = isNull(map["MainName"]) ? "无" : map["MainName"].asString();
	
    val remainA = isNull(map["SavedSignalANum"]) ? 0.0f : map["SavedSignalANum"].asFloat();
    val remainB = isNull(map["SavedSignalBNum"]) ? 0.0f : map["SavedSignalBNum"].asFloat();
	
    // 修复1：直接计算True上限，不用绕map赋值（避免读取旧值）
    val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);

    // 修复2：线圈名称读取小写coilName（和配方赋值一致）
    val coilName = isNull(map["coilName"]) ? "无" : map["coilName"].asString();

    val TrueTNum = remainMax;
	
    var info as string[] = [
        "§7<♦><♦><♦> 晶体深层维度锻炉 <♦><♦><♦>",
        "§f安装线圈后才可进行熔炼操作",
        "§f熔炼需要达到指定温度",
        "§2//////// §aBioTech§2 ////////",
        "§2安装状态：§a" + remainHasMain + "§3(1.0代表已安装主机)",
        "§2主机类型：§a" + MainName + "§3（最大容量" + MainMaxAmount + "§3bio）",
        "§2当前数据：§a" + remainBio + "bio§3/" + MainMaxAmount + "bio",
        "§2//////// §aBioTech§2 ////////",
        "§9高炉耐热：§b42000.0℃§9丨额外线程：§b" + TrueTNum + "§8+1.0",
        "§9安装状态：§b" + remainHasRing + "§3(1.0代表已安装线圈)",
        "§9最高温度：§b" + trueMaxTempAmount + "§3/42000.0℃", // 直接用计算后的True上限
        "§9已装线圈：§b" + coilName + "§3（" + RingTAmount + "§3℃）",
        "§9当前温度：§b" + remainHeat + "§3℃/" + trueMaxTempAmount + "℃§9丨步骤：§b" + remainStep, // 补全单位，更规范
        "§9里程碑：§b" + remainTime + "§9丨当前最新节点：§b" + remainUpNum,
        "§9虚无信号A：§b" + remainA + "§9丨虚无信号B：§b" + remainB,		
    ];

    // 修复3：合理的温度过低判断（针对remainHeat，而非remainHasRing）
    if (remainHasMain < 1.0f) { 
        info += "§c 当前未安装主机！";
    } else if (remainHasRing >= 1.0f && remainHeat < 400.0f) { // 已装线圈但温度<400℃才提示
        info += "§c 当前温度过低！";
    } else if (remainHasRing < 1.0f) { // 未装线圈提示
        info += "§c 未安装线圈，无法升温！";
    }

    event.extraInfo = info;
});

//
function registerMainRecipe(recipeIdSuffix as string, MainItem as IItemStack, MainTemp as float, MainName as string, MainID as float) {
    RecipeBuilder.newBuilder("dimensionalloyforgering_" + recipeIdSuffix, "dimensionalloyforge",100)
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
		
    RecipeBuilder.newBuilder("dimensionalloyforgering_Out_" + recipeIdSuffix, "dimensionalloyforge",100)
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
RecipeBuilder.newBuilder("dimensionalloyforgeIn", "dimensionalloyforge",1)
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
	
RecipeBuilder.newBuilder("dimensionalloyforgeIn10", "dimensionalloyforge",1)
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
	
RecipeBuilder.newBuilder("dimensionalloyforgeIn200", "dimensionalloyforge",1)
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
	
RecipeBuilder.newBuilder("dimensionalloyforgeIn4000", "dimensionalloyforge",1)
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
	
RecipeBuilder.newBuilder("dimensionalloyforgeIn80000", "dimensionalloyforge",1)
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
	
RecipeBuilder.newBuilder("dimensionalloyforgeIn1600000", "dimensionalloyforge",1)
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

	
//
function registerCoilRecipe(recipeIdSuffix as string, coilItem as IItemStack, coilTemp as float, coilName as string, coilID as float) {
		
		
    RecipeBuilder.newBuilder("dimensionalloyforgering_" + recipeIdSuffix, "dimensionalloyforge",100)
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
		
		
    RecipeBuilder.newBuilder("dimensionalloyforgering_Out_" + recipeIdSuffix, "dimensionalloyforge",100)
        .addItemInput(<contenttweaker:coil_out> * 1)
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

// 
RecipeBuilder.newBuilder("dimensionalloyforgeheat", "dimensionalloyforge",10)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }
		
        if (remainHeat >= trueMaxTempAmount ) {
            event.setFailed("温度已到线圈或煅炉上限,请重装线圈或更换煅炉！");
            return;
        }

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
		
		if (remainBio < 2.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 2.0f, 0.0f);
		
        map["BioAmount"] = newBio;
		
        ctrl.customData = data; 
	   
	   
	   }
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        // 新增：补全控制器和map上下文
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat();
		val UpHeat = 10.0f + remainWarmUpAdd;
        val newHeat = Math.min(remainHeat + UpHeat, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
		
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();
		
        val newTime = Math.min(remainTime + 1.0f, 2100000000.0f);
		
        map["TimeAmount"] = newTime;
        ctrl.customData = data;
    })
	
    .addRecipeTooltip("升温装置运行。")
    .addRecipeTooltip("通过电力加热提升高炉温度10℃。")
    .addRecipeTooltip("每次运行成功增加1.0点里程碑")
    .addRecipeTooltip("能量消耗：2.0Bio/t。")
    .setThreadName(HeatInputThreadName)
    .build();
	
// ===================== 外置燃料 ====================

//
function registerHotRecipe(recipeIdSuffix as string, HotFluid as ILiquidStack, FluidTemp as float, FluidName as string) {
    RecipeBuilder.newBuilder("dimensionalloyfluidheat_" + recipeIdSuffix, "dimensionalloyforge",200)
    .addFluidInput(HotFluid * 2500)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }
		
        if (remainHeat >= trueMaxTempAmount ) {
            event.setFailed("温度已到线圈或煅炉上限,请重装线圈或更换煅炉！");
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("外置燃料加热中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        // 新增：补全控制器和map上下文
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        

        val newHeat = Math.min(remainHeat + FluidTemp, trueMaxTempAmount);
		

        map["HeatAmount"] = newHeat;
		
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();
		
        val newTime = Math.min(remainTime + 1.0f, 2100000000.0f);
		
        map["TimeAmount"] = newTime;
        ctrl.customData = data;
    })

        .addRecipeTooltip("热源输入装置运行。")
        .addRecipeTooltip("每次运行成功增加5.0点里程碑")
        .addRecipeTooltip("输入" + FluidName + "提高锻炉温度" + FluidTemp + "℃")
		.setThreadName("热源输入装置")
        .build();
}

// ===================== 升温配方 ====================
registerHotRecipe("001", <liquid:lava>, 120.0f, "熔岩");
registerHotRecipe("002", <liquid:pyrotheum>, 200.0f, "烈焰之炽焱");
registerHotRecipe("003", <liquid:molten_thermoconducting_alloy>, 370.0f, "熔融导热合金");
registerHotRecipe("004", <liquid:hot_stellar_colloid>, 410.0f, "热星能胶体");
registerHotRecipe("005", <liquid:plasma>, 1000.0f, "等离子体");
registerHotRecipe("006", <liquid:sun_out_liquids>, 3000.0f, "恒星光球层流体");
registerHotRecipe("007", <liquid:sun_liquids>, 4250.0f, "恒星色球层流体");
registerHotRecipe("008", <liquid:siriusb_lava_fluid>, 5000.0f, "天狼星熔岩");
registerHotRecipe("009", <liquid:eternity>, 6400.0f, "永恒");
registerHotRecipe("010", <liquid:structure_fluid>, 12000.0f, "结构");
// ===================== 星图展开 ====================
RecipeBuilder.newBuilder("dimensionalloy_tear", "dimensionalloyforge", 200) 
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
		
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法维护晶体星图！"); 
            return;
        }

    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
   		val world = ctrl.world;
   		val pos = ctrl.pos;

        val redapos = pos.up(14);
        val redbpos = pos.up(-14);
		
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
		 
		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:stlpigmod:eye_of_crystevia>,redapos);
      		    world.setBlockState(<blockstate:stlpigmod:eye_of_crystevia>,redbpos);
   		 });  

        if (remainHeat < trueMaxTempAmount) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;
	    var newHeat = remainHeat; 
			
		val triggerChance = 0.725f; 
		
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = 100.0f; 
        val maxReduce = 250.0f; 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
		
        newHeat = Math.min(remainHeat + randomReduce, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }		 
		
		}	 
	})
    .setThreadName("晶体星图约束装置") 
    .addRecipeTooltip("晶体星图约束装置运行")
    .addRecipeTooltip("投入线圈后量子精密锻炉会自动展开约束晶体星图")
    .addRecipeTooltip("并且定期重置约束晶体星图")
    .addRecipeTooltip("每次重置约束晶体星图时有72.5%概率提高100℃-250℃。")
    .build();
	
// ===================== 信号检测 ====================
//
RecipeBuilder.newBuilder("dimensionalloyforgesigncheck", "dimensionalloyforge",5)
    // 两个数据输入仓：分别绑定两个不同维度的虚无信号塔
    .setMapInput("SignalFreqAmount", "SavedSignalA", "voidsignaltower", "虚无信号塔A")
    .setMapInput("SignalFreqAmount", "SavedSignalB", "voidsignaltower", "虚无信号塔B")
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

	    val remainA = SavedSignalA;
        val remainB = SavedSignalB;
		
        map["SavedSignalANum"] = remainA;
        map["SavedSignalBNum"] = remainB;
        ctrl.customData = data; 
    })
	

		
    .addRecipeTooltip("信号检测器运行。")
    .setThreadName("信号检测器")
    .build();
	
// ===================== 磁物质 ====================
// 
RecipeBuilder.newBuilder("dimensionalloyforgemagnet", "dimensionalloyforge",50)
    .addItemInput(<contenttweaker:compressed_neutron_ingot>*1)
    .addItemInput(<contenttweaker:bedrock_magnetic_shaft_ingot>*2)
    .addItemInput(<draconicevolution:draconic_block>*8)
    .addItemInput(<contenttweaker:super_tritanium_ingot>*12)
    .addFluidInput(<liquid:iron_plasma>*10000)
    .addFluidOutput(<liquid:magnetic_matter_fluid>*2880)
	.setComputingCheck(100.0)	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }
		
        if (remainMagnet < 1.0f ) {
            event.setFailed("未解锁升级树：磁单极子聚合化！");
            return;
        }
		
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
		val MagnetHeat = Math.max(1.0f - (remainWarmMulti / 100), 0.0f);
		val MagnetNeed = 12500.0f * MagnetHeat;
        if (remainHeat < MagnetNeed ) {
            event.setFailed("锻炉温度不足以产生磁物质，需要" + MagnetNeed + "℃！");
            return;
        }
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("产生磁物质中...");
	})
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 720.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 720.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   }
    })

	
    .addRecipeTooltip("磁物质生产总线运行。")
    .addRecipeTooltip("基础温度需求：12500.0℃。")
    .addRecipeTooltip("能量消耗：720.0Bio/t。")
	.addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("磁物质生产总线")
    .build();
	
// ===================== 逃逸物质 ====================
// 
RecipeBuilder.newBuilder("dimensionalloyforgeescape", "dimensionalloyforge",5)
    .addItemInput(<stlpigmod:crude_tesseract>*1)
    .addItemInput(<contenttweaker:origin_dust>*8)
    .addItemInput(<contenttweaker:floatium_gem>*52)
    .addFluidInput(<liquid:black_hole_crystal>*1000)
    .addFluidInput(<liquid:white_hole_crystal>*1000)
    .addItemOutput(<stlpigmod:fugitium_dust>*4)
	.setComputingCheck(100.0)	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }
		
        if (remainEscape < 1.0f ) {
            event.setFailed("未解锁升级树：逃逸物质收集！");
            return;
        }
		
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
		val MagnetHeat = Math.max(1.0f - (remainWarmMulti / 100), 0.0f);
		val MagnetNeed = 23500.0f * MagnetHeat;
        if (remainHeat < MagnetNeed ) {
            event.setFailed("锻炉温度不足以产生磁物质，需要" + MagnetNeed + "℃！");
            return;
        }
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("收集逃逸物质中...");
	})
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 720.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 720.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   }
    })

	
    .addRecipeTooltip("逃逸素生产总线运行。")
    .addRecipeTooltip("基础温度需求：23500.0℃。")
    .addRecipeTooltip("能量消耗：720.0Bio/t。")
	.addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("逃逸素生产总线")
    .build();
	
// ===================== 纯力物质产线 ====================
function registerPowerRecipe(recipeIdSuffixPower as string, StepNum as float, StepName as string) {
    val CrystalNum = Math.min(50.0f + StepNum, 59.0f);
	val DeepNum = Math.max(69.0f - StepNum, 60.0f);
	val LittleStepNum = Math.min(StepNum, 9.0f);
	val BigStepNum = Math.max(9.0f - StepNum, 0.0f);
RecipeBuilder.newBuilder("dimensionalloyforgepower" + recipeIdSuffixPower, "dimensionalloyforge",5)
    .addItemInput(<contenttweaker:gluon>*64).setChance(0.0)
    .addItemInput(<contenttweaker:gluon>*64).setChance(0.0)
    .addItemInput(<contenttweaker:gluon>*64).setChance(0.0)
    .addItemInput(<contenttweaker:gluon>*64).setChance(0.0)
    .addItemInput(<contenttweaker:gluon>*64).setChance(0.0)
    .addItemInput(<contenttweaker:gluon>*64).setChance(0.0)
    .addItemInput(<contenttweaker:gluon>*64).setChance(0.0)
    .addItemInput(<contenttweaker:gluon>*64).setChance(0.0)
    .addItemInput(<contenttweaker:strong_gluon_binder_box>*2).setChance(0.0)
	.setComputingCheck(100.0)	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }
		
        val remainStep = isNull(map["StepAmount"]) ? 0.0f : map["StepAmount"].asFloat();
        val remainCrystalNum = Math.min(50.0f + remainStep, 59.0f);
	    val remainDeepNum = Math.max(69.0f - remainStep, 60.0f);
        if (remainStep != StepNum) {
            event.setFailed("当前应进行" + remainStep + "对应的变频：需晶体信号(" + remainCrystalNum + ")深层信号(" + remainDeepNum + ")"); 
            return;
        }
		
        if (remainPower < 0.0f ) {
            event.setFailed("未解锁升级树：基本力具象化实验！");
            return;
        }
		
        // ========== 变频双信号校验(不分AB顺序) ==========
	    val remainA = isNull(map["SavedSignalANum"]) ? 0.0f : map["SavedSignalANum"].asFloat();
        val remainB = isNull(map["SavedSignalBNum"]) ? 0.0f : map["SavedSignalBNum"].asFloat();
        
        val isCrystalTrueA = (remainA == CrystalNum);
        val isDeepTrueA = (remainA == DeepNum);
        val isCrystalTrueB = (remainB == CrystalNum);
        val isDeepTrueB = (remainB == DeepNum);
        
        if (!((isCrystalTrueA && isDeepTrueB) || (isDeepTrueA && isCrystalTrueB))) {
            event.setFailed(StepName + "校验失败：需要晶体信号(" + CrystalNum + ")深层信号(" + DeepNum + ")！当前信号A=" + remainA + " 信号B=" + remainB);
            return;
        }
        // ========== 校验结束 ==========
		
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
		val MagnetHeat = Math.max(1.0f - (remainWarmMulti / 100), 0.0f);
		val MagnetNeed = 28000.0f * MagnetHeat;
        if (remainHeat < MagnetNeed ) {
            event.setFailed("锻炉温度不足以产生纯力物质，需要" + MagnetNeed + "℃！");
            return;
        }
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo(StepName + "校验中...");
	})
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 720.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 720.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   }
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainStep = isNull(map["StepAmount"]) ? 0.0f : map["StepAmount"].asFloat();
        val nextID = Math.min(remainStep + 1.0f, 9.0f);
        map["StepAmount"] = nextID;
        ctrl.customData = data; 
    })

	
    .addRecipeTooltip("纯力物质生产总线运行。")
    .addRecipeTooltip("从第零变频开始推进到第九变频。")
    .addRecipeTooltip("完成第九变频后可以完成配方。")
    .addRecipeTooltip("§b" + StepName + "需求：")	
    .addRecipeTooltip("§b晶体信号小频" + LittleStepNum + "(频率" + CrystalNum + ")")
    .addRecipeTooltip("§b深层信号小频" + BigStepNum + "(频率" + DeepNum + ")")
    .addRecipeTooltip("基础温度需求：28000.0℃。")
    .addRecipeTooltip("能量消耗：720.0Bio/t。")
	.addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("纯力物质生产总线")
    .build();
}

RecipeBuilder.newBuilder("dimensionalloyforgepower" + "009", "dimensionalloyforge",5)
    .addItemInput(<contenttweaker:gluon>*64)
    .addItemInput(<contenttweaker:gluon>*64)
    .addItemInput(<contenttweaker:gluon>*64)
    .addItemInput(<contenttweaker:gluon>*64)
    .addItemInput(<contenttweaker:gluon>*64)
    .addItemInput(<contenttweaker:gluon>*64)
    .addItemInput(<contenttweaker:gluon>*64)
    .addItemInput(<contenttweaker:gluon>*64)
    .addItemInput(<contenttweaker:strong_gluon_binder_box>*2)
    .addItemOutput(<stlpigmod:purepower_matter>*64)
    .addItemOutput(<stlpigmod:purepower_matter>*64)
	.setComputingCheck(100.0)	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }
		
        val remainStep = isNull(map["StepAmount"]) ? 0.0f : map["StepAmount"].asFloat();
        val remainCrystalNum = Math.min(50.0f + remainStep, 59.0f);
	    val remainDeepNum = Math.max(69.0f - remainStep, 60.0f);
        if (remainStep != 9.0f) {
            event.setFailed("当前应进行" + remainStep + "对应的变频：需晶体信号(" + remainCrystalNum + ")深层信号(" + remainDeepNum + ")"); 
            return;
        }
		
        if (remainPower < 1.0f ) {
            event.setFailed("未解锁升级树：基本力具象化实验！");
            return;
        }
		
        // ========== 变频双信号校验(不分AB顺序) ==========
	    val remainA = isNull(map["SavedSignalANum"]) ? 0.0f : map["SavedSignalANum"].asFloat();
        val remainB = isNull(map["SavedSignalBNum"]) ? 0.0f : map["SavedSignalBNum"].asFloat();
        
        val isCrystalTrueA = (remainA == 59.0f);
        val isDeepTrueA = (remainA == 60.0f);
        val isCrystalTrueB = (remainB == 59.0f);
        val isDeepTrueB = (remainB == 60.0f);
        
        if (!((isCrystalTrueA && isDeepTrueB) || (isDeepTrueA && isCrystalTrueB))) {
            event.setFailed("第九变频" + "校验失败：需要晶体信号(" + "59.0" + ")深层信号(" + "60.0" + ")！当前信号A=" + remainA + " 信号B=" + remainB);
            return;
        }
        // ========== 校验结束 ==========
		
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
		val MagnetHeat = Math.max(1.0f - (remainWarmMulti / 100), 0.0f);
		val MagnetNeed = 28000.0f * MagnetHeat;
        if (remainHeat < MagnetNeed ) {
            event.setFailed("锻炉温度不足以产生纯力物质，需要" + MagnetNeed + "℃！");
            return;
        }
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("第九变频" + "校验中...");
	})
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 720.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 720.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   }
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainStep = isNull(map["StepAmount"]) ? 0.0f : map["StepAmount"].asFloat();
        val nextID = 0.0f;
        map["StepAmount"] = nextID;
        ctrl.customData = data; 
    })

	
    .addRecipeTooltip("纯力物质生产总线运行。")
    .addRecipeTooltip("从第零变频开始推进到第九变频。")
    .addRecipeTooltip("完成第九变频后可以完成配方。")
    .addRecipeTooltip("§b" + "第九变频" + "需求：")	
    .addRecipeTooltip("§b晶体信号小频" + "9.0" + "(频率" + "59.0" + ")")
    .addRecipeTooltip("§b深层信号小频" + "0.0" + "(频率" + "60.0" + ")")
    .addRecipeTooltip("基础温度需求：28000.0℃。")
    .addRecipeTooltip("能量消耗：720.0Bio/t。")
	.addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("纯力物质生产总线")
    .build();

registerPowerRecipe("000", 0.0f, "第零变频");
registerPowerRecipe("001", 1.0f, "第一变频");
registerPowerRecipe("002", 2.0f, "第二变频");
registerPowerRecipe("003", 3.0f, "第三变频");
registerPowerRecipe("004", 4.0f, "第四变频");
registerPowerRecipe("005", 5.0f, "第五变频");
registerPowerRecipe("006", 6.0f, "第六变频");
registerPowerRecipe("007", 7.0f, "第七变频");
registerPowerRecipe("008", 8.0f, "第八变频");

	
// ===================== 基础数值 ====================
// 额外线程：1 消耗：40.0bio 降温概率：30% 降温幅度：10℃-50℃
// 量子补偿概率: 20% 量子补偿幅度：15℃ 配方速度：4tick
// ===================== 升级节点 ====================
//改进的引力对流线圈
//炉温降低幅度减少20%
RecipeBuilder.newBuilder("dimensionalloyforgeupdate1_1", "dimensionalloyforge",100)
    .addItemInput(<contenttweaker:zero>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法运行！"); 
            return;
        }
		
        if (remainUpNum != 0.0f) {
            event.setFailed("当前不满足该节点升级条件或已升级过该节点！"); 
            return;
        }		
		
        if (remainTime < 10000.0f) {
            event.setFailed("当前里程碑不满足条件，需求:10000.0，当前里程碑" + remainTime + "！"); 
            return;
        }		
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("升级中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
	
		val newMulHeat = remainMulHeat + 20.0f;
        map["MulHeatAmount"] = newMulHeat;
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        map["UpNumAmount"] = 11.0f;
        ctrl.customData = data;
		
    })

    .addRecipeTooltip("锻炉升级树运行。")
    .addRecipeTooltip("里程碑达到10000.0可投入信号0以解锁此节点。")
    .addRecipeTooltip("§a1-1 改进的引力对流线圈：")
    .addRecipeTooltip("§2炉温降低幅度减少20%")
    .addRecipeTooltip("§e前置节点：")
    .addRecipeTooltip("§e无")
    .addRecipeTooltip("§d后续节点：")
    .addRecipeTooltip("§d2-1 拓扑膨胀调节器")
    .setThreadName("锻炉升级树")
    .build();
	
//拓扑膨胀调节器
//电力加热提升高炉温度再增加5℃
RecipeBuilder.newBuilder("dimensionalloyforgeupdate2_1", "dimensionalloyforge",100)
    .addItemInput(<contenttweaker:zero>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法运行！"); 
            return;
        }
		
        if (remainUpNum != 11.0f) {
            event.setFailed("当前不满足该节点升级条件或已升级过该节点！"); 
            return;
        }		
		
        if (remainTime < 20000.0f) {
            event.setFailed("当前里程碑不满足条件，需求:20000.0，当前里程碑" + remainTime + "！"); 
            return;
        }		
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("升级中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val newWarmUpAdd = remainWarmUpAdd + 5.0f;
        map["WarmUpAddAmount"] = newWarmUpAdd;
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        map["UpNumAmount"] = 21.0f;
        ctrl.customData = data;
		
    })

    .addRecipeTooltip("锻炉升级树运行。")
    .addRecipeTooltip("里程碑达到20000.0可投入信号0以解锁此节点。")
    .addRecipeTooltip("§a2-1 拓扑膨胀调节器：")
    .addRecipeTooltip("§2电力加热提升高炉温度再增加5℃")
    .addRecipeTooltip("§e前置节点：")
    .addRecipeTooltip("§e1-1 改进的引力对流线圈")
    .addRecipeTooltip("§d后续节点：")
    .addRecipeTooltip("§d3-1 超级电子电容器")
    .addRecipeTooltip("§d或")
    .addRecipeTooltip("§d3-2 闭合曲线干扰装置")
    .setThreadName("锻炉升级树")
    .build();
	
//超级电子电容器
//合金熔炼耗能降低7.0bio
RecipeBuilder.newBuilder("dimensionalloyforgeupdate3_1", "dimensionalloyforge",100)
    .addItemInput(<contenttweaker:zero>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法运行！"); 
            return;
        }
		
        if (remainUpNum != 21.0f) {
            event.setFailed("当前不满足该节点升级条件或已升级过该节点！"); 
            return;
        }		
		
        if (remainTime < 40000.0f) {
            event.setFailed("当前里程碑不满足条件，需求:40000.0，当前里程碑" + remainTime + "！"); 
            return;
        }		
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("升级中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val newPlus = remainPlus + 7.0f;
        map["PlusAmount"] = newPlus;
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        map["UpNumAmount"] = 31.0f;
        ctrl.customData = data;
		
    })

    .addRecipeTooltip("锻炉升级树运行。")
    .addRecipeTooltip("里程碑达到40000.0可投入信号0以解锁此节点。")
    .addRecipeTooltip("§a3-1 超级电子电容器：")
    .addRecipeTooltip("§2合金熔炼耗能降低30%")
    .addRecipeTooltip("§e前置节点：")
    .addRecipeTooltip("§e2-1 拓扑膨胀调节器")
    .addRecipeTooltip("§d后续节点：")
    .addRecipeTooltip("§d4-1 无尽流动理论")
    .setThreadName("锻炉升级树")
    .build();
	
//闭合曲线干扰装置
//开放多一条额外熔炼线程
RecipeBuilder.newBuilder("dimensionalloyforgeupdate3_2", "dimensionalloyforge",100)
    .addItemInput(<contenttweaker:one>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法运行！"); 
            return;
        }
		
        if (remainUpNum != 21.0f) {
            event.setFailed("当前不满足该节点升级条件或已升级过该节点！"); 
            return;
        }		
		
        if (remainTime < 40000.0f) {
            event.setFailed("当前里程碑不满足条件，需求:40000.0，当前里程碑" + remainTime + "！"); 
            return;
        }		
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("升级中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val newMax = remainMax + 1.0f;
        map["MaxAmount"] = newMax;
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        map["UpNumAmount"] = 32.0f;
        ctrl.customData = data;
		
    })

    .addRecipeTooltip("锻炉升级树运行。")
    .addRecipeTooltip("里程碑达到40000.0可投入信号1以解锁此节点。")
    .addRecipeTooltip("§a3-2 闭合曲线干扰装置：")
    .addRecipeTooltip("§2开放多一条额外熔炼线程")
    .addRecipeTooltip("§e前置节点：")
    .addRecipeTooltip("§e2-1 拓扑膨胀调节器")
    .addRecipeTooltip("§d后续节点：")
    .addRecipeTooltip("§d4-2 超限构造术")
    .setThreadName("锻炉升级树")
    .build();
	
//无尽流动理论
//量子补偿效果增加100%
RecipeBuilder.newBuilder("dimensionalloyforgeupdate4_1", "dimensionalloyforge",100)
    .addItemInput(<contenttweaker:zero>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法运行！"); 
            return;
        }
		
        if (remainUpNum != 31.0f) {
            event.setFailed("当前不满足该节点升级条件或已升级过该节点！"); 
            return;
        }		
		
        if (remainTime < 70000.0f) {
            event.setFailed("当前里程碑不满足条件，需求:70000.0，当前里程碑" + remainTime + "！"); 
            return;
        }		
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("升级中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val newQuanMulti = remainQuanMulti + 100.0f;
        map["QuanMultiAmount"] = newQuanMulti;
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        map["UpNumAmount"] = 41.0f;
        ctrl.customData = data;
		
    })

    .addRecipeTooltip("锻炉升级树运行。")
    .addRecipeTooltip("里程碑达到70000.0可投入信号0以解锁此节点。")
    .addRecipeTooltip("§a4-1 无尽流动理论：")
    .addRecipeTooltip("§2量子补偿效果增加100%")
    .addRecipeTooltip("§e前置节点：")
    .addRecipeTooltip("§e3-1 超级电子电容器")
    .addRecipeTooltip("§d后续节点：")
    .addRecipeTooltip("§d5-1 中子伴星系统")
    .setThreadName("锻炉升级树")
    .build();
	
//超限构造术
//量子补偿概率增加15%
RecipeBuilder.newBuilder("dimensionalloyforgeupdate4_2", "dimensionalloyforge",100)
    .addItemInput(<contenttweaker:zero>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法运行！"); 
            return;
        }
		
        if (remainUpNum != 32.0f) {
            event.setFailed("当前不满足该节点升级条件或已升级过该节点！"); 
            return;
        }		
		
        if (remainTime < 70000.0f) {
            event.setFailed("当前里程碑不满足条件，需求:70000.0，当前里程碑" + remainTime + "！"); 
            return;
        }		
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("升级中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val newQuanAdd = remainQuanAdd + 15.0f;
        map["QuanAddAmount"] = newQuanAdd;
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        map["UpNumAmount"] = 42.0f;
        ctrl.customData = data;
		
    })

    .addRecipeTooltip("锻炉升级树运行。")
    .addRecipeTooltip("里程碑达到70000.0可投入信号0以解锁此节点。")
    .addRecipeTooltip("§a4-2 超限构造术：")
    .addRecipeTooltip("§2量子补偿概率增加15%")
    .addRecipeTooltip("§e前置节点：")
    .addRecipeTooltip("§e3-2 闭合曲线干扰装置")
    .addRecipeTooltip("§d后续节点：")
    .addRecipeTooltip("§d5-1 中子伴星系统")
    .setThreadName("锻炉升级树")
    .build();
	
//中子伴星系统
//熔炼额外线程数x2
RecipeBuilder.newBuilder("dimensionalloyforgeupdate5_1", "dimensionalloyforge",100)
    .addItemInput(<contenttweaker:zero>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法运行！"); 
            return;
        }
		
        if (remainUpNum != 41.0f && remainUpNum != 42.0f) {
            event.setFailed("当前不满足该节点升级条件或已升级过该节点！"); 
            return;
        }		
		
        if (remainTime < 125000.0f) {
            event.setFailed("当前里程碑不满足条件，需求:125000.0，当前里程碑" + remainTime + "！"); 
            return;
        }		
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("升级中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val newMax = remainMax * 2;
        map["MaxAmount"] = newMax;
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        map["UpNumAmount"] = 51.0f;
        ctrl.customData = data;
		
    })

    .addRecipeTooltip("锻炉升级树运行。")
    .addRecipeTooltip("里程碑达到125000.0可投入信号0以解锁此节点。")
    .addRecipeTooltip("§a5-1 中子伴星系统：")
    .addRecipeTooltip("§2熔炼额外线程数x2")
    .addRecipeTooltip("§e前置节点：")
    .addRecipeTooltip("§e4-1 超级电子电容器")
    .addRecipeTooltip("§e或")
    .addRecipeTooltip("§e4-2 超限构造术")
    .addRecipeTooltip("§d后续节点：")
    .addRecipeTooltip("§d6-1 引力时空加速装置")
    .addRecipeTooltip("§d或")
    .addRecipeTooltip("§d6-2 三体混沌理论")
    .setThreadName("锻炉升级树")
    .build();
	
//引力时空加速装置
//合金熔炼速率翻倍
RecipeBuilder.newBuilder("dimensionalloyforgeupdate6_1", "dimensionalloyforge",100)
    .addItemInput(<contenttweaker:zero>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法运行！"); 
            return;
        }
		
        if (remainUpNum != 51.0f) {
            event.setFailed("当前不满足该节点升级条件或已升级过该节点！"); 
            return;
        }		
		
        if (remainTime < 200000.0f) {
            event.setFailed("当前里程碑不满足条件，需求:200000.0，当前里程碑" + remainTime + "！"); 
            return;
        }		
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("升级中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val newSpeed = remainSpeed + 1.0f;
        map["SpeedAmount"] = newSpeed;
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        map["UpNumAmount"] = 61.0f;
        ctrl.customData = data;
		
    })

    .addRecipeTooltip("锻炉升级树运行。")
    .addRecipeTooltip("里程碑达到200000.0可投入信号0以解锁此节点。")
    .addRecipeTooltip("§a6-1 引力时空加速装置：")
    .addRecipeTooltip("§2合金熔炼速率翻倍")
    .addRecipeTooltip("§e前置节点：")
    .addRecipeTooltip("§e5-1 中子伴星系统")
    .addRecipeTooltip("§d后续节点：")
    .addRecipeTooltip("§d7-1 大规模节能理论")
    .setThreadName("锻炉升级树")
    .build();
	
//三体混沌理论
//再开放多三条额外熔炼线程
RecipeBuilder.newBuilder("dimensionalloyforgeupdate6_2", "dimensionalloyforge",100)
    .addItemInput(<contenttweaker:one>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法运行！"); 
            return;
        }
		
        if (remainUpNum != 51.0f) {
            event.setFailed("当前不满足该节点升级条件或已升级过该节点！"); 
            return;
        }		
		
        if (remainTime < 200000.0f) {
            event.setFailed("当前里程碑不满足条件，需求:200000.0，当前里程碑" + remainTime + "！"); 
            return;
        }		
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("升级中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val newMax = remainMax + 3.0f;
        map["MaxAmount"] = newMax;
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        map["UpNumAmount"] = 62.0f;
        ctrl.customData = data;
		
    })

    .addRecipeTooltip("锻炉升级树运行。")
    .addRecipeTooltip("里程碑达到200000.0可投入信号1以解锁此节点。")
    .addRecipeTooltip("§a6-2 三体混沌理论：")
    .addRecipeTooltip("§2再开放多三条额外熔炼线程")
    .addRecipeTooltip("§e前置节点：")
    .addRecipeTooltip("§e5-1 中子伴星系统")
    .addRecipeTooltip("§d后续节点：")
    .addRecipeTooltip("§d8-1 磁单极子聚合化")
    .setThreadName("锻炉升级树")
    .build();

//大规模节能理论
//合金熔炼耗能降低30%
RecipeBuilder.newBuilder("dimensionalloyforgeupdate7_1", "dimensionalloyforge",100)
    .addItemInput(<contenttweaker:zero>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法运行！"); 
            return;
        }
		
        if (remainUpNum != 61.0f) {
            event.setFailed("当前不满足该节点升级条件或已升级过该节点！"); 
            return;
        }		
		
        if (remainTime < 250000.0f) {
            event.setFailed("当前里程碑不满足条件，需求:250000.0，当前里程碑" + remainTime + "！"); 
            return;
        }		
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("升级中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val newMulti = remainMulti + 30.0f;
        map["MultiAmount"] = newMulti;
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        map["UpNumAmount"] = 71.0f;
        ctrl.customData = data;
		
    })

    .addRecipeTooltip("锻炉升级树运行。")
    .addRecipeTooltip("里程碑达到250000.0可投入信号0以解锁此节点。")
    .addRecipeTooltip("§a7-1 大规模节能理论：")
    .addRecipeTooltip("§2合金熔炼耗能降低30%")
    .addRecipeTooltip("§e前置节点：")
    .addRecipeTooltip("§e6-1 引力时空加速装置")
    .addRecipeTooltip("§d后续节点：")
    .addRecipeTooltip("§d8-1 磁单极子聚合化")
    .setThreadName("锻炉升级树")
    .build();
	
//磁单极子聚合化
//允许锻炉合成磁物质
RecipeBuilder.newBuilder("dimensionalloyforgeupdate8_1", "dimensionalloyforge",100)
    .addItemInput(<contenttweaker:zero>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法运行！"); 
            return;
        }
		
        if (remainUpNum != 71.0f && remainUpNum != 62.0f) {
            event.setFailed("当前不满足该节点升级条件或已升级过该节点！"); 
            return;
        }		
		
        if (remainTime < 300000.0f) {
            event.setFailed("当前里程碑不满足条件，需求:300000.0，当前里程碑" + remainTime + "！"); 
            return;
        }		
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("升级中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val newMagnet = remainMagnet + 1.0f;
        map["MagnetAmount"] = newMagnet;
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        map["UpNumAmount"] = 81.0f;
        ctrl.customData = data;
		
    })

    .addRecipeTooltip("锻炉升级树运行。")
    .addRecipeTooltip("里程碑达到300000.0可投入信号0以解锁此节点。")
    .addRecipeTooltip("§a8-1 磁单极子聚合化：")
    .addRecipeTooltip("§2允许锻炉合成磁物质")
    .addRecipeTooltip("§e前置节点：")
    .addRecipeTooltip("§e7-1 大规模节能理论")
    .addRecipeTooltip("§e或")
    .addRecipeTooltip("§e6-2 三体混沌理论")
    .addRecipeTooltip("§d后续节点：")
    .addRecipeTooltip("§d9-1 宇宙热寂理论")
    .setThreadName("锻炉升级树")
    .build();
	
//宇宙热寂理论
//合成磁物质所需温度降低40%
RecipeBuilder.newBuilder("dimensionalloyforgeupdate9_1", "dimensionalloyforge",100)
    .addItemInput(<contenttweaker:zero>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法运行！"); 
            return;
        }
		
        if (remainUpNum != 81.0f) {
            event.setFailed("当前不满足该节点升级条件或已升级过该节点！"); 
            return;
        }		
		
        if (remainTime < 800000.0f) {
            event.setFailed("当前里程碑不满足条件，需求:800000.0，当前里程碑" + remainTime + "！"); 
            return;
        }		
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("升级中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val newWarmMulti = remainWarmMulti + 40.0f;
        map["WarmMultiAmount"] = newWarmMulti;
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        map["UpNumAmount"] = 91.0f;
        ctrl.customData = data;
		
    })

    .addRecipeTooltip("锻炉升级树运行。")
    .addRecipeTooltip("里程碑达到800000.0可投入信号0以解锁此节点。")
    .addRecipeTooltip("§a9-1 宇宙热寂理论：")
    .addRecipeTooltip("§2合成磁物质所需温度降低40%")
    .addRecipeTooltip("§e前置节点：")
    .addRecipeTooltip("§e8-1 磁单极子聚合化")
    .addRecipeTooltip("§d后续节点：")
    .addRecipeTooltip("§d10-1 卡拉比丘流形维度理论")
    .setThreadName("锻炉升级树")
    .build();
	
//卡拉比丘流形维度理论
//再开放多六条额外熔炼线程
RecipeBuilder.newBuilder("dimensionalloyforgeupdate10_1", "dimensionalloyforge",100)
    .addItemInput(<contenttweaker:zero>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法运行！"); 
            return;
        }
		
        if (remainUpNum != 91.0f) {
            event.setFailed("当前不满足该节点升级条件或已升级过该节点！"); 
            return;
        }		
		
        if (remainTime < 1500000.0f) {
            event.setFailed("当前里程碑不满足条件，需求:1500000.0，当前里程碑" + remainTime + "！"); 
            return;
        }		
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("升级中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val newMax = remainMax + 6.0f;
        map["MaxAmount"] = newMax;
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        map["UpNumAmount"] = 101.0f;
        ctrl.customData = data;
		
    })

    .addRecipeTooltip("锻炉升级树运行。")
    .addRecipeTooltip("里程碑达到1500000.0可投入信号0以解锁此节点。")
    .addRecipeTooltip("§a10-1 卡拉比丘流形维度理论：")
    .addRecipeTooltip("§2再开放多六条额外熔炼线程")
    .addRecipeTooltip("§e前置节点：")
    .addRecipeTooltip("§e9-1 宇宙热寂理论")
    .addRecipeTooltip("§d后续节点：")
    .addRecipeTooltip("§d11-1 逃逸物质收集")
    .setThreadName("锻炉升级树")
    .build();
	
//逃逸物质收集
//允许合成逃逸素相关配方
RecipeBuilder.newBuilder("dimensionalloyforgeupdate11_1", "dimensionalloyforge",100)
    .addItemInput(<contenttweaker:zero>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法运行！"); 
            return;
        }
		
        if (remainUpNum != 101.0f) {
            event.setFailed("当前不满足该节点升级条件或已升级过该节点！"); 
            return;
        }		
		
        if (remainTime < 3000000.0f) {
            event.setFailed("当前里程碑不满足条件，需求:3000000.0，当前里程碑" + remainTime + "！"); 
            return;
        }		
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("升级中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val newEscape = remainEscape + 1.0f;
        map["EscapeAmount"] = newEscape;
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        map["UpNumAmount"] = 111.0f;
        ctrl.customData = data;
		
    })

    .addRecipeTooltip("锻炉升级树运行。")
    .addRecipeTooltip("里程碑达到3000000.0可投入信号0以解锁此节点。")
    .addRecipeTooltip("§a11-1 逃逸物质收集：")
    .addRecipeTooltip("§2允许合成逃逸素相关配方")
    .addRecipeTooltip("§e前置节点：")
    .addRecipeTooltip("§e10-1 卡拉比丘流形维度理论")
    .addRecipeTooltip("§d后续节点：")
    .addRecipeTooltip("§d12-1 基本力具象化实验")
    .setThreadName("锻炉升级树")
    .build();
	
//基本力具象化实验
//允许合成纯力物质
RecipeBuilder.newBuilder("dimensionalloyforgeupdate12_1", "dimensionalloyforge",100)
    .addItemInput(<contenttweaker:zero>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法运行！"); 
            return;
        }
		
        if (remainUpNum != 111.0f) {
            event.setFailed("当前不满足该节点升级条件或已升级过该节点！"); 
            return;
        }		
		
        if (remainTime < 10000000.0f) {
            event.setFailed("当前里程碑不满足条件，需求:10000000.0，当前里程碑" + remainTime + "！"); 
            return;
        }		
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("升级中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val newPower = remainPower + 1.0f;
        map["PowerAmount"] = newPower;
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        map["UpNumAmount"] = 121.0f;
        ctrl.customData = data;
		
    })

    .addRecipeTooltip("锻炉升级树运行。")
    .addRecipeTooltip("里程碑达到10000000.0可投入信号0以解锁此节点。")
    .addRecipeTooltip("§a12-1 基本力具象化实验：")
    .addRecipeTooltip("§2允许合成纯力物质")
    .addRecipeTooltip("§e前置节点：")
    .addRecipeTooltip("§e11-1 逃逸物质收集")
    .addRecipeTooltip("§d后续节点：")
    .addRecipeTooltip("§d无")
    .setThreadName("锻炉升级树")
    .build();
	
//节点重置
RecipeBuilder.newBuilder("dimensionalloyforgeupdate0_0", "dimensionalloyforge",100)
    .addItemInput(<draconicevolution:crystal_binder>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法运行！"); 
            return;
        }
		
        if (remainUpNum == 0.0f) {
            event.setFailed("当前无节点升级，无需重置！"); 
            return;
        }		
		
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("重置升级树中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
        map["MultiAmount"] = 0.0f;
        map["PlusAmount"] = 0.0f;
        map["MaxAmount"] = 0.0f;
        map["MagnetAmount"] = 0.0f;
        map["PowerAmount"] = 0.0f;
        map["EscapeAmount"] = 0.0f;
        map["MulHeatAmount"] = 0.0f;
        map["WarmUpAddAmount"] = 0.0f;
        map["QuanAddAmount"] = 0.0f;
        map["QuanMultiAmount"] = 0.0f;
        map["SpeedAmount"] = 0.0f;
		
        val remainUpNum = isNull(map["UpNumAmount"]) ? 0.0f : map["UpNumAmount"].asFloat();
        map["UpNumAmount"] = 0.0f;
        ctrl.customData = data;
		
    })

    .addRecipeTooltip("锻炉升级树运行。")
    .addRecipeTooltip("投入水晶扳手重置升级树节点。")
    .addRecipeTooltip("并保留里程碑进度。")
    .setThreadName("锻炉升级树")
    .build();
	
// ===================== 熔炉函数 ====================
function registerForge(recipeId as string, inputs as IIngredient[], outputs as IIngredient[], needTemp as float) {
RecipeBuilder.newBuilder("dimensionalloyforge" + recipeId + "_" + "0", "dimensionalloyforge",4)
        .addItemInputs(inputs)       
        .addItemOutputs(outputs)  
        .setComputingCheck(100.0) 
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }

		val TrueN = Math.max(0.0f - 1.0f , 0.0f);
        if (remainMax < TrueN) {
            event.setFailed("该线程未开放！"); 
            return;
        }
		
        if (remainHeat < needTemp) {
            event.setFailed("煅炉温度不足！"); 
            return;
        }
    })
	
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;
        val bl = event.factoryRecipeThread;

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val speedMul = (1 / (remainSpeed + 1));
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedMul , 1, false).build());

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        var newHeat = remainHeat; 
		
        val triggerChance = (0.2f + (remainQuanAdd / 100)); 
    if (random.nextFloat() <= triggerChance) { 
        
		val QuanEffect = ((1 + (remainQuanMulti / 100)) * 15.0f);
        newHeat = Math.min(remainHeat + QuanEffect, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数

        val triggerChance = 0.25f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = 2.0f * (1 - (remainMulHeat / 100)); 
        val maxReduce = 20.0f * (1 - (remainMulHeat / 100)); 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }
	
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();	
        val newTime = Math.min(remainTime + 4.0f, 2100000000.0f);
		
        map["TimeAmount"] = newTime;
		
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
        
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat();
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat();
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat();
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat();
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat();
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		val PlusBio = Math.max((720.0f - remainPlus), 0.0f);
		val NeedBio = PlusBio * (1 - (remainMulti / 100));
		if (remainBio < PlusBio) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            event.preventProgressing("Bio不足！"); 
	   } else {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
            val newBio = Math.max(remainBio - PlusBio, 0.0f);
            map["BioAmount"] = newBio;
            ctrl.customData = data; 
	   }
    })
	
    .addRecipeTooltip("高温锻造运行。")
    .addRecipeTooltip("需要至少" + needTemp + "℃以锻造。")
	.addRecipeTooltip("锻造结束有20%概率降低10℃-50℃。")
	.addRecipeTooltip("锻造开始时有20%概率触发量子熔炼补偿提高15℃。")
    .addRecipeTooltip("熔炼成功增加4.0点里程碑")
    .addRecipeTooltip("能量消耗：720.0Bio/t。")
	.addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("高温锻造 #0") 
    .build();
	
RecipeBuilder.newBuilder("dimensionalloyforge" + recipeId + "_" + "1", "dimensionalloyforge",4)
        .addItemInputs(inputs)       
        .addItemOutputs(outputs)  
		.setComputingCheck(100.0)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }

		val TrueN = Math.max(1.0f - 1.0f , 0.0f);
        if (remainMax < TrueN) {
            event.setFailed("该线程未开放！"); 
            return;
        }
		
        if (remainHeat < needTemp) {
            event.setFailed("煅炉温度不足！"); 
            return;
        }
    })
	
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;
        val bl = event.factoryRecipeThread;

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val speedMul = (1 / (remainSpeed + 1));
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedMul , 1, false).build());

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        var newHeat = remainHeat; 
		
        val triggerChance = (0.2f + (remainQuanAdd / 100)); 
    if (random.nextFloat() <= triggerChance) { 
        
		val QuanEffect = ((1 + (remainQuanMulti / 100)) * 15.0f);
        newHeat = Math.min(remainHeat + QuanEffect, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数

        val triggerChance = 0.25f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = 2.0f * (1 - (remainMulHeat / 100)); 
        val maxReduce = 20.0f * (1 - (remainMulHeat / 100)); 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }
	
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();	
        val newTime = Math.min(remainTime + 4.0f, 2100000000.0f);
		
        map["TimeAmount"] = newTime;
		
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
        
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat();
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat();
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat();
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat();
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat();
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		val PlusBio = Math.max((720.0f - remainPlus), 0.0f);
		val NeedBio = PlusBio * (1 - (remainMulti / 100));
		if (remainBio < PlusBio) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            event.preventProgressing("Bio不足！"); 
	   } else {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
            val newBio = Math.max(remainBio - PlusBio, 0.0f);
            map["BioAmount"] = newBio;
            ctrl.customData = data; 
	   }
    })
	
    .addRecipeTooltip("高温锻造运行。")
    .addRecipeTooltip("需要至少" + needTemp + "℃以锻造。")
	.addRecipeTooltip("锻造结束有20%概率降低10℃-50℃。")
	.addRecipeTooltip("锻造开始时有20%概率触发量子熔炼补偿提高15℃。")
    .addRecipeTooltip("熔炼成功增加4.0点里程碑")
    .addRecipeTooltip("能量消耗：720.0Bio/t。")
	.addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("高温锻造 #1") 
    .build();

RecipeBuilder.newBuilder("dimensionalloyforge" + recipeId + "_" + "2", "dimensionalloyforge",4)
        .addItemInputs(inputs)       
        .addItemOutputs(outputs)  
		.setComputingCheck(100.0)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }

		val TrueN = Math.max(2.0f - 1.0f , 0.0f);
        if (remainMax < TrueN) {
            event.setFailed("该线程未开放！"); 
            return;
        }
		
        if (remainHeat < needTemp) {
            event.setFailed("煅炉温度不足！"); 
            return;
        }
    })
	
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;
        val bl = event.factoryRecipeThread;

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val speedMul = (1 / (remainSpeed + 1));
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedMul , 1, false).build());

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        var newHeat = remainHeat; 
		
        val triggerChance = (0.2f + (remainQuanAdd / 100)); 
    if (random.nextFloat() <= triggerChance) { 
        
		val QuanEffect = ((1 + (remainQuanMulti / 100)) * 15.0f);
        newHeat = Math.min(remainHeat + QuanEffect, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数

        val triggerChance = 0.25f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = 2.0f * (1 - (remainMulHeat / 100)); 
        val maxReduce = 20.0f * (1 - (remainMulHeat / 100)); 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }
	
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();	
        val newTime = Math.min(remainTime + 4.0f, 2100000000.0f);
		
        map["TimeAmount"] = newTime;
		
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
        
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat();
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat();
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat();
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat();
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat();
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		val PlusBio = Math.max((720.0f - remainPlus), 0.0f);
		val NeedBio = PlusBio * (1 - (remainMulti / 100));
		if (remainBio < PlusBio) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            event.preventProgressing("Bio不足！"); 
	   } else {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
            val newBio = Math.max(remainBio - PlusBio, 0.0f);
            map["BioAmount"] = newBio;
            ctrl.customData = data; 
	   }
    })
	
    .addRecipeTooltip("高温锻造运行。")
    .addRecipeTooltip("需要至少" + needTemp + "℃以锻造。")
	.addRecipeTooltip("锻造结束有20%概率降低10℃-50℃。")
	.addRecipeTooltip("锻造开始时有20%概率触发量子熔炼补偿提高15℃。")
    .addRecipeTooltip("熔炼成功增加4.0点里程碑")
    .addRecipeTooltip("能量消耗：720.0Bio/t。")
	.addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("高温锻造 #2") 
    .build();

RecipeBuilder.newBuilder("dimensionalloyforge" + recipeId + "_" + "3", "dimensionalloyforge",4)
        .addItemInputs(inputs)       
        .addItemOutputs(outputs)  
		.setComputingCheck(100.0)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }
		
		val TrueN = Math.max(3.0f - 1.0f , 0.0f);
        if (remainMax < TrueN) {
            event.setFailed("该线程未开放！"); 
            return;
        }

        if (remainHeat < needTemp) {
            event.setFailed("煅炉温度不足！"); 
            return;
        }
    })
	
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;
        val bl = event.factoryRecipeThread;

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val speedMul = (1 / (remainSpeed + 1));
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedMul , 1, false).build());

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        var newHeat = remainHeat; 
		
        val triggerChance = (0.2f + (remainQuanAdd / 100)); 
    if (random.nextFloat() <= triggerChance) { 
        
		val QuanEffect = ((1 + (remainQuanMulti / 100)) * 15.0f);
        newHeat = Math.min(remainHeat + QuanEffect, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数

        val triggerChance = 0.25f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = 2.0f * (1 - (remainMulHeat / 100)); 
        val maxReduce = 20.0f * (1 - (remainMulHeat / 100)); 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }
	
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();	
        val newTime = Math.min(remainTime + 4.0f, 2100000000.0f);
		
        map["TimeAmount"] = newTime;
		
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
        
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat();
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat();
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat();
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat();
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat();
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		val PlusBio = Math.max((720.0f - remainPlus), 0.0f);
		val NeedBio = PlusBio * (1 - (remainMulti / 100));
		if (remainBio < PlusBio) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            event.preventProgressing("Bio不足！"); 
	   } else {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
            val newBio = Math.max(remainBio - PlusBio, 0.0f);
            map["BioAmount"] = newBio;
            ctrl.customData = data; 
	   }
    })
	
    .addRecipeTooltip("高温锻造运行。")
    .addRecipeTooltip("需要至少" + needTemp + "℃以锻造。")
	.addRecipeTooltip("锻造结束有20%概率降低10℃-50℃。")
	.addRecipeTooltip("锻造开始时有20%概率触发量子熔炼补偿提高15℃。")
    .addRecipeTooltip("熔炼成功增加4.0点里程碑")
    .addRecipeTooltip("能量消耗：720.0Bio/t。")
	.addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("高温锻造 #3") 
    .build();

RecipeBuilder.newBuilder("dimensionalloyforge" + recipeId + "_" + "4", "dimensionalloyforge",4)
        .addItemInputs(inputs)       
        .addItemOutputs(outputs)  
		.setComputingCheck(100.0)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }

		val TrueN = Math.max(4.0f - 1.0f , 0.0f);
        if (remainMax < TrueN) {
            event.setFailed("该线程未开放！"); 
            return;
        }
		
        if (remainHeat < needTemp) {
            event.setFailed("煅炉温度不足！"); 
            return;
        }
    })
	
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;
        val bl = event.factoryRecipeThread;

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val speedMul = (1 / (remainSpeed + 1));
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedMul , 1, false).build());

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        var newHeat = remainHeat; 
		
        val triggerChance = (0.2f + (remainQuanAdd / 100)); 
    if (random.nextFloat() <= triggerChance) { 
        
		val QuanEffect = ((1 + (remainQuanMulti / 100)) * 15.0f);
        newHeat = Math.min(remainHeat + QuanEffect, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数

        val triggerChance = 0.25f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = 2.0f * (1 - (remainMulHeat / 100)); 
        val maxReduce = 20.0f * (1 - (remainMulHeat / 100)); 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }
	
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();	
        val newTime = Math.min(remainTime + 4.0f, 2100000000.0f);
		
        map["TimeAmount"] = newTime;
		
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
        
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat();
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat();
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat();
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat();
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat();
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		val PlusBio = Math.max((720.0f - remainPlus), 0.0f);
		val NeedBio = PlusBio * (1 - (remainMulti / 100));
		if (remainBio < PlusBio) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            event.preventProgressing("Bio不足！"); 
	   } else {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
            val newBio = Math.max(remainBio - PlusBio, 0.0f);
            map["BioAmount"] = newBio;
            ctrl.customData = data; 
	   }
    })
	
    .addRecipeTooltip("高温锻造运行。")
    .addRecipeTooltip("需要至少" + needTemp + "℃以锻造。")
	.addRecipeTooltip("锻造结束有20%概率降低10℃-50℃。")
	.addRecipeTooltip("锻造开始时有20%概率触发量子熔炼补偿提高15℃。")
    .addRecipeTooltip("熔炼成功增加4.0点里程碑")
    .addRecipeTooltip("能量消耗：720.0Bio/t。")
	.addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("高温锻造 #4") 
    .build();
	
RecipeBuilder.newBuilder("dimensionalloyforge" + recipeId + "_" + "5", "dimensionalloyforge",4)
        .addItemInputs(inputs)       
        .addItemOutputs(outputs)  
		.setComputingCheck(100.0)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }

		val TrueN = Math.max(5.0f - 1.0f , 0.0f);
        if (remainMax < TrueN) {
            event.setFailed("该线程未开放！"); 
            return;
        }
		
        if (remainHeat < needTemp) {
            event.setFailed("煅炉温度不足！"); 
            return;
        }
    })
	
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;
        val bl = event.factoryRecipeThread;

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val speedMul = (1 / (remainSpeed + 1));
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedMul , 1, false).build());

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        var newHeat = remainHeat; 
		
        val triggerChance = (0.2f + (remainQuanAdd / 100)); 
    if (random.nextFloat() <= triggerChance) { 
        
		val QuanEffect = ((1 + (remainQuanMulti / 100)) * 15.0f);
        newHeat = Math.min(remainHeat + QuanEffect, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数

        val triggerChance = 0.25f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = 2.0f * (1 - (remainMulHeat / 100)); 
        val maxReduce = 20.0f * (1 - (remainMulHeat / 100)); 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }
	
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();	
        val newTime = Math.min(remainTime + 4.0f, 2100000000.0f);
		
        map["TimeAmount"] = newTime;
		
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
        
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat();
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat();
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat();
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat();
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat();
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		val PlusBio = Math.max((720.0f - remainPlus), 0.0f);
		val NeedBio = PlusBio * (1 - (remainMulti / 100));
		if (remainBio < PlusBio) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            event.preventProgressing("Bio不足！"); 
	   } else {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
            val newBio = Math.max(remainBio - PlusBio, 0.0f);
            map["BioAmount"] = newBio;
            ctrl.customData = data; 
	   }
    })
	
    .addRecipeTooltip("高温锻造运行。")
    .addRecipeTooltip("需要至少" + needTemp + "℃以锻造。")
	.addRecipeTooltip("锻造结束有20%概率降低10℃-50℃。")
	.addRecipeTooltip("锻造开始时有20%概率触发量子熔炼补偿提高15℃。")
    .addRecipeTooltip("熔炼成功增加4.0点里程碑")
    .addRecipeTooltip("能量消耗：720.0Bio/t。")
	.addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("高温锻造 #5") 
    .build();
	
RecipeBuilder.newBuilder("dimensionalloyforge" + recipeId + "_" + "6", "dimensionalloyforge",4)
        .addItemInputs(inputs)       
        .addItemOutputs(outputs)  
		.setComputingCheck(100.0)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }

		val TrueN = Math.max(6.0f - 1.0f , 0.0f);
        if (remainMax < TrueN) {
            event.setFailed("该线程未开放！"); 
            return;
        }
		
        if (remainHeat < needTemp) {
            event.setFailed("煅炉温度不足！"); 
            return;
        }
	
    })
	
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;
        val bl = event.factoryRecipeThread;

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val speedMul = (1 / (remainSpeed + 1));
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedMul , 1, false).build());

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        var newHeat = remainHeat; 
		
        val triggerChance = (0.2f + (remainQuanAdd / 100)); 
    if (random.nextFloat() <= triggerChance) { 
        
		val QuanEffect = ((1 + (remainQuanMulti / 100)) * 15.0f);
        newHeat = Math.min(remainHeat + QuanEffect, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数

        val triggerChance = 0.25f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = 2.0f * (1 - (remainMulHeat / 100)); 
        val maxReduce = 20.0f * (1 - (remainMulHeat / 100)); 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }
	
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();	
        val newTime = Math.min(remainTime + 4.0f, 2100000000.0f);
		
        map["TimeAmount"] = newTime;
		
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
        
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat();
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat();
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat();
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat();
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat();
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		val PlusBio = Math.max((720.0f - remainPlus), 0.0f);
		val NeedBio = PlusBio * (1 - (remainMulti / 100));
		if (remainBio < PlusBio) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            event.preventProgressing("Bio不足！"); 
	   } else {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
            val newBio = Math.max(remainBio - PlusBio, 0.0f);
            map["BioAmount"] = newBio;
            ctrl.customData = data; 
	   }
    })
	
    .addRecipeTooltip("高温锻造运行。")
    .addRecipeTooltip("需要至少" + needTemp + "℃以锻造。")
	.addRecipeTooltip("锻造结束有20%概率降低10℃-50℃。")
	.addRecipeTooltip("锻造开始时有20%概率触发量子熔炼补偿提高15℃。")
    .addRecipeTooltip("熔炼成功增加4.0点里程碑")
    .addRecipeTooltip("能量消耗：720.0Bio/t。")
	.addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("高温锻造 #6") 
    .build();
	
RecipeBuilder.newBuilder("dimensionalloyforge" + recipeId + "_" + "7", "dimensionalloyforge",4)
        .addItemInputs(inputs)       
        .addItemOutputs(outputs)  
		.setComputingCheck(100.0)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }

		val TrueN = Math.max(7.0f - 1.0f , 0.0f);
        if (remainMax < TrueN) {
            event.setFailed("该线程未开放！"); 
            return;
        }
		
        if (remainHeat < needTemp) {
            event.setFailed("煅炉温度不足！"); 
            return;
        }
    })
	
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;
        val bl = event.factoryRecipeThread;

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val speedMul = (1 / (remainSpeed + 1));
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedMul , 1, false).build());

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        var newHeat = remainHeat; 
		
        val triggerChance = (0.2f + (remainQuanAdd / 100)); 
    if (random.nextFloat() <= triggerChance) { 
        
		val QuanEffect = ((1 + (remainQuanMulti / 100)) * 15.0f);
        newHeat = Math.min(remainHeat + QuanEffect, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数

        val triggerChance = 0.25f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = 2.0f * (1 - (remainMulHeat / 100)); 
        val maxReduce = 20.0f * (1 - (remainMulHeat / 100)); 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }
	
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();	
        val newTime = Math.min(remainTime + 4.0f, 2100000000.0f);
		
        map["TimeAmount"] = newTime;
		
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
        
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat();
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat();
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat();
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat();
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat();
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		val PlusBio = Math.max((720.0f - remainPlus), 0.0f);
		val NeedBio = PlusBio * (1 - (remainMulti / 100));
		if (remainBio < PlusBio) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            event.preventProgressing("Bio不足！"); 
	   } else {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
            val newBio = Math.max(remainBio - PlusBio, 0.0f);
            map["BioAmount"] = newBio;
            ctrl.customData = data; 
	   }
    })
	
    .addRecipeTooltip("高温锻造运行。")
    .addRecipeTooltip("需要至少" + needTemp + "℃以锻造。")
	.addRecipeTooltip("锻造结束有20%概率降低10℃-50℃。")
	.addRecipeTooltip("锻造开始时有20%概率触发量子熔炼补偿提高15℃。")
    .addRecipeTooltip("熔炼成功增加4.0点里程碑")
    .addRecipeTooltip("能量消耗：720.0Bio/t。")
	.addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("高温锻造 #7") 
    .build();

RecipeBuilder.newBuilder("dimensionalloyforge" + recipeId + "_" + "8", "dimensionalloyforge",4)
        .addItemInputs(inputs)       
        .addItemOutputs(outputs)  
		.setComputingCheck(100.0)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }

		val TrueN = Math.max(8.0f - 1.0f , 0.0f);
        if (remainMax < TrueN) {
            event.setFailed("该线程未开放！"); 
            return;
        }
		
        if (remainHeat < needTemp) {
            event.setFailed("煅炉温度不足！"); 
            return;
        }
    })
	
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;
        val bl = event.factoryRecipeThread;

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val speedMul = (1 / (remainSpeed + 1));
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedMul , 1, false).build());

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        var newHeat = remainHeat; 
		
        val triggerChance = (0.2f + (remainQuanAdd / 100)); 
    if (random.nextFloat() <= triggerChance) { 
        
		val QuanEffect = ((1 + (remainQuanMulti / 100)) * 15.0f);
        newHeat = Math.min(remainHeat + QuanEffect, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数

        val triggerChance = 0.25f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = 2.0f * (1 - (remainMulHeat / 100)); 
        val maxReduce = 20.0f * (1 - (remainMulHeat / 100)); 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }
	
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();	
        val newTime = Math.min(remainTime + 4.0f, 2100000000.0f);
		
        map["TimeAmount"] = newTime;
		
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
        
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat();
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat();
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat();
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat();
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat();
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		val PlusBio = Math.max((720.0f - remainPlus), 0.0f);
		val NeedBio = PlusBio * (1 - (remainMulti / 100));
		if (remainBio < PlusBio) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            event.preventProgressing("Bio不足！"); 
	   } else {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
            val newBio = Math.max(remainBio - PlusBio, 0.0f);
            map["BioAmount"] = newBio;
            ctrl.customData = data; 
	   }
    })
	
    .addRecipeTooltip("高温锻造运行。")
    .addRecipeTooltip("需要至少" + needTemp + "℃以锻造。")
	.addRecipeTooltip("锻造结束有20%概率降低10℃-50℃。")
	.addRecipeTooltip("锻造开始时有20%概率触发量子熔炼补偿提高15℃。")
    .addRecipeTooltip("熔炼成功增加4.0点里程碑")
    .addRecipeTooltip("能量消耗：720.0Bio/t。")
	.addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("高温锻造 #8") 
    .build();

RecipeBuilder.newBuilder("dimensionalloyforge" + recipeId + "_" + "9", "dimensionalloyforge",4)
        .addItemInputs(inputs)       
        .addItemOutputs(outputs)  
		.setComputingCheck(100.0)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }

		val TrueN = Math.max(9.0f - 1.0f , 0.0f);
        if (remainMax < TrueN) {
            event.setFailed("该线程未开放！"); 
            return;
        }
		
        if (remainHeat < needTemp) {
            event.setFailed("煅炉温度不足！"); 
            return;
        }
    })
	
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;
        val bl = event.factoryRecipeThread;

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val speedMul = (1 / (remainSpeed + 1));
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedMul , 1, false).build());

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        var newHeat = remainHeat; 
		
        val triggerChance = (0.2f + (remainQuanAdd / 100)); 
    if (random.nextFloat() <= triggerChance) { 
        
		val QuanEffect = ((1 + (remainQuanMulti / 100)) * 15.0f);
        newHeat = Math.min(remainHeat + QuanEffect, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数

        val triggerChance = 0.25f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = 2.0f * (1 - (remainMulHeat / 100)); 
        val maxReduce = 20.0f * (1 - (remainMulHeat / 100)); 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }
	
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();	
        val newTime = Math.min(remainTime + 4.0f, 2100000000.0f);
		
        map["TimeAmount"] = newTime;
		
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
        
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat();
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat();
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat();
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat();
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat();
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		val PlusBio = Math.max((720.0f - remainPlus), 0.0f);
		val NeedBio = PlusBio * (1 - (remainMulti / 100));
		if (remainBio < PlusBio) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            event.preventProgressing("Bio不足！"); 
	   } else {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
            val newBio = Math.max(remainBio - PlusBio, 0.0f);
            map["BioAmount"] = newBio;
            ctrl.customData = data; 
	   }
    })
	
    .addRecipeTooltip("高温锻造运行。")
    .addRecipeTooltip("需要至少" + needTemp + "℃以锻造。")
	.addRecipeTooltip("锻造结束有20%概率降低10℃-50℃。")
	.addRecipeTooltip("锻造开始时有20%概率触发量子熔炼补偿提高15℃。")
    .addRecipeTooltip("熔炼成功增加4.0点里程碑")
    .addRecipeTooltip("能量消耗：720.0Bio/t。")
	.addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("高温锻造 #9") 
    .build();

RecipeBuilder.newBuilder("dimensionalloyforge" + recipeId + "_" + "10", "dimensionalloyforge",4)
        .addItemInputs(inputs)       
        .addItemOutputs(outputs)  
		.setComputingCheck(100.0)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }

		val TrueN = Math.max(10.0f - 1.0f , 0.0f);
        if (remainMax < TrueN) {
            event.setFailed("该线程未开放！"); 
            return;
        }
		
        if (remainHeat < needTemp) {
            event.setFailed("煅炉温度不足！"); 
            return;
        }
    })
	
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;
        val bl = event.factoryRecipeThread;

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val speedMul = (1 / (remainSpeed + 1));
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedMul , 1, false).build());

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        var newHeat = remainHeat; 
		
        val triggerChance = (0.2f + (remainQuanAdd / 100)); 
    if (random.nextFloat() <= triggerChance) { 
        
		val QuanEffect = ((1 + (remainQuanMulti / 100)) * 15.0f);
        newHeat = Math.min(remainHeat + QuanEffect, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数

        val triggerChance = 0.25f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = 2.0f * (1 - (remainMulHeat / 100)); 
        val maxReduce = 20.0f * (1 - (remainMulHeat / 100)); 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }
	
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();	
        val newTime = Math.min(remainTime + 4.0f, 2100000000.0f);
		
        map["TimeAmount"] = newTime;
		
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
        
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat();
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat();
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat();
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat();
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat();
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		val PlusBio = Math.max((720.0f - remainPlus), 0.0f);
		val NeedBio = PlusBio * (1 - (remainMulti / 100));
		if (remainBio < PlusBio) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            event.preventProgressing("Bio不足！"); 
	   } else {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
            val newBio = Math.max(remainBio - PlusBio, 0.0f);
            map["BioAmount"] = newBio;
            ctrl.customData = data; 
	   }
    })
	
    .addRecipeTooltip("高温锻造运行。")
    .addRecipeTooltip("需要至少" + needTemp + "℃以锻造。")
	.addRecipeTooltip("锻造结束有20%概率降低10℃-50℃。")
	.addRecipeTooltip("锻造开始时有20%概率触发量子熔炼补偿提高15℃。")
    .addRecipeTooltip("熔炼成功增加4.0点里程碑")
    .addRecipeTooltip("能量消耗：720.0Bio/t。")
	.addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("高温锻造 #10") 
    .build();

RecipeBuilder.newBuilder("dimensionalloyforge" + recipeId + "_" + "11", "dimensionalloyforge",4)
        .addItemInputs(inputs)       
        .addItemOutputs(outputs)  
		.setComputingCheck(100.0)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }

		val TrueN = Math.max(11.0f - 1.0f , 0.0f);
        if (remainMax < TrueN) {
            event.setFailed("该线程未开放！"); 
            return;
        }
		
        if (remainHeat < needTemp) {
            event.setFailed("煅炉温度不足！"); 
            return;
        }
    })
	
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;
        val bl = event.factoryRecipeThread;

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val speedMul = (1 / (remainSpeed + 1));
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedMul , 1, false).build());

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        var newHeat = remainHeat; 
		
        val triggerChance = (0.2f + (remainQuanAdd / 100)); 
    if (random.nextFloat() <= triggerChance) { 
        
		val QuanEffect = ((1 + (remainQuanMulti / 100)) * 15.0f);
        newHeat = Math.min(remainHeat + QuanEffect, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数

        val triggerChance = 0.25f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = 2.0f * (1 - (remainMulHeat / 100)); 
        val maxReduce = 20.0f * (1 - (remainMulHeat / 100)); 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }
	
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();	
        val newTime = Math.min(remainTime + 4.0f, 2100000000.0f);
		
        map["TimeAmount"] = newTime;
		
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
        
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat();
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat();
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat();
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat();
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat();
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		val PlusBio = Math.max((720.0f - remainPlus), 0.0f);
		val NeedBio = PlusBio * (1 - (remainMulti / 100));
		if (remainBio < PlusBio) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            event.preventProgressing("Bio不足！"); 
	   } else {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
            val newBio = Math.max(remainBio - PlusBio, 0.0f);
            map["BioAmount"] = newBio;
            ctrl.customData = data; 
	   }
    })
	
    .addRecipeTooltip("高温锻造运行。")
    .addRecipeTooltip("需要至少" + needTemp + "℃以锻造。")
	.addRecipeTooltip("锻造结束有20%概率降低10℃-50℃。")
	.addRecipeTooltip("锻造开始时有20%概率触发量子熔炼补偿提高15℃。")
    .addRecipeTooltip("熔炼成功增加4.0点里程碑")
    .addRecipeTooltip("能量消耗：720.0Bio/t。")
	.addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("高温锻造 #11") 
    .build();

RecipeBuilder.newBuilder("dimensionalloyforge" + recipeId + "_" + "12", "dimensionalloyforge",4)
        .addItemInputs(inputs)       
        .addItemOutputs(outputs)  
		.setComputingCheck(100.0)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }

		val TrueN = Math.max(12.0f - 1.0f , 0.0f);
        if (remainMax < TrueN) {
            event.setFailed("该线程未开放！"); 
            return;
        }
		
        if (remainHeat < needTemp) {
            event.setFailed("煅炉温度不足！"); 
            return;
        }
    })
	
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;
        val bl = event.factoryRecipeThread;

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val speedMul = (1 / (remainSpeed + 1));
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedMul , 1, false).build());

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        var newHeat = remainHeat; 
		
        val triggerChance = (0.2f + (remainQuanAdd / 100)); 
    if (random.nextFloat() <= triggerChance) { 
        
		val QuanEffect = ((1 + (remainQuanMulti / 100)) * 15.0f);
        newHeat = Math.min(remainHeat + QuanEffect, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数

        val triggerChance = 0.25f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = 2.0f * (1 - (remainMulHeat / 100)); 
        val maxReduce = 20.0f * (1 - (remainMulHeat / 100)); 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }
	
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();	
        val newTime = Math.min(remainTime + 4.0f, 2100000000.0f);
		
        map["TimeAmount"] = newTime;
		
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
        
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat();
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat();
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat();
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat();
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat();
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		val PlusBio = Math.max((720.0f - remainPlus), 0.0f);
		val NeedBio = PlusBio * (1 - (remainMulti / 100));
		if (remainBio < PlusBio) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            event.preventProgressing("Bio不足！"); 
	   } else {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
            val newBio = Math.max(remainBio - PlusBio, 0.0f);
            map["BioAmount"] = newBio;
            ctrl.customData = data; 
	   }
    })
	
    .addRecipeTooltip("高温锻造运行。")
    .addRecipeTooltip("需要至少" + needTemp + "℃以锻造。")
	.addRecipeTooltip("锻造结束有20%概率降低10℃-50℃。")
	.addRecipeTooltip("锻造开始时有20%概率触发量子熔炼补偿提高15℃。")
    .addRecipeTooltip("熔炼成功增加4.0点里程碑")
    .addRecipeTooltip("能量消耗：720.0Bio/t。")
	.addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("高温锻造 #12") 
    .build();

RecipeBuilder.newBuilder("dimensionalloyforge" + recipeId + "_" + "13", "dimensionalloyforge",4)
        .addItemInputs(inputs)       
        .addItemOutputs(outputs)  
		.setComputingCheck(100.0)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
		
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }

		val TrueN = Math.max(13.0f - 1.0f , 0.0f);
        if (remainMax < TrueN) {
            event.setFailed("该线程未开放！"); 
            return;
        }
		
        if (remainHeat < needTemp) {
            event.setFailed("煅炉温度不足！"); 
            return;
        }
    })
	
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;
        val bl = event.factoryRecipeThread;

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数
		
		val speedMul = (1 / (remainSpeed + 1));
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:duration", "input", speedMul , 1, false).build());

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 42000.0f);
        var newHeat = remainHeat; 
		
        val triggerChance = (0.2f + (remainQuanAdd / 100)); 
    if (random.nextFloat() <= triggerChance) { 
        
		val QuanEffect = ((1 + (remainQuanMulti / 100)) * 15.0f);
        newHeat = Math.min(remainHeat + QuanEffect, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat(); //配方耗能降低乘数
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat(); //配方耗能降低加数
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat(); //最大线程
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat(); //是否允许合成磁物质
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat(); //是否允许合成纯力物质
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat(); //是否允许合成逃逸素
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat(); //磁物质热需求降低乘数
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat(); //降温降低乘数
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat(); //电热升温增加加数
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat(); //量子补偿概率加数
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat(); //量子补偿效果乘数
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat(); //熔炼加速乘数

        val triggerChance = 0.25f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = 2.0f * (1 - (remainMulHeat / 100)); 
        val maxReduce = 20.0f * (1 - (remainMulHeat / 100)); 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }
	
        val remainTime = isNull(map["TimeAmount"]) ? 0.0f : map["TimeAmount"].asFloat();	
        val newTime = Math.min(remainTime + 4.0f, 2100000000.0f);
		
        map["TimeAmount"] = newTime;
		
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
        
        val remainMulti = isNull(map["MultiAmount"]) ? 0.0f : map["MultiAmount"].asFloat();
        val remainPlus = isNull(map["PlusAmount"]) ? 0.0f : map["PlusAmount"].asFloat();
        val remainMax = isNull(map["MaxAmount"]) ? 0.0f : map["MaxAmount"].asFloat();
        val remainMagnet = isNull(map["MagnetAmount"]) ? 0.0f : map["MagnetAmount"].asFloat();
        val remainPower = isNull(map["PowerAmount"]) ? 0.0f : map["PowerAmount"].asFloat();
        val remainEscape = isNull(map["EscapeAmount"]) ? 0.0f : map["EscapeAmount"].asFloat();
        val remainWarmMulti = isNull(map["WarmMultiAmount"]) ? 0.0f : map["WarmMultiAmount"].asFloat();
        val remainMulHeat = isNull(map["MulHeatAmount"]) ? 0.0f : map["MulHeatAmount"].asFloat();
        val remainWarmUpAdd = isNull(map["WarmUpAddAmount"]) ? 0.0f : map["WarmUpAddAmount"].asFloat();
        val remainQuanAdd = isNull(map["QuanAddAmount"]) ? 0.0f : map["QuanAddAmount"].asFloat();
        val remainQuanMulti = isNull(map["QuanMultiAmount"]) ? 0.0f : map["QuanMultiAmount"].asFloat();
        val remainSpeed = isNull(map["SpeedAmount"]) ? 0.0f : map["SpeedAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
		val PlusBio = Math.max((720.0f - remainPlus), 0.0f);
		val NeedBio = PlusBio * (1 - (remainMulti / 100));
		if (remainBio < PlusBio) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            event.preventProgressing("Bio不足！"); 
	   } else {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
			val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
            val newBio = Math.max(remainBio - PlusBio, 0.0f);
            map["BioAmount"] = newBio;
            ctrl.customData = data; 
	   }
    })
	
    .addRecipeTooltip("高温锻造运行。")
    .addRecipeTooltip("需要至少" + needTemp + "℃以锻造。")
	.addRecipeTooltip("锻造结束有20%概率降低10℃-50℃。")
	.addRecipeTooltip("锻造开始时有20%概率触发量子熔炼补偿提高15℃。")
    .addRecipeTooltip("熔炼成功增加4.0点里程碑")
    .addRecipeTooltip("能量消耗：720.0Bio/t。")
	.addRecipeTooltip("§a所需算力：100.0。")
    .setThreadName("高温锻造 #13") 
    .build();

}

// ===================== 熔炼配方 ====================
registerForge("1",[<ore:ingotSteel>*1, <ore:itemSilicon>*1],[<enderio:item_alloy_ingot>*1],700.0f);
registerForge("2",[<nuclearcraft:ingot:6>*1, <nuclearcraft:alloy:6>*1],[<nuclearcraft:alloy:1>*1],700.0f);
registerForge("3",[<nuclearcraft:alloy:2>*1, <nuclearcraft:alloy:1>*1],[<nuclearcraft:alloy:10>*1],1200.0f);
registerForge("4",[<nuclearcraft:alloy:10>*1, <nuclearcraft:gem:5>*1, <enderio:item_alloy_ingot>*1],[<nuclearcraft:alloy:11>*1],1400.0f);
registerForge("5",[<enderio:item_alloy_ingot:6>*1, <minecraft:obsidian>*1, <minecraft:end_stone>*2],[<enderio:item_alloy_ingot:8>*1],1300.0f);
registerForge("6",[<stellarlightresurrection:ancient_debris>*1, <minecraft:gold_ingot>*24, <projecte:item.pe_fuel>*1], [<stellarlightresurrection:netherite_scrap>*1], 1600.0f);
registerForge("7",[<stellarlightresurrection:netherite_scrap>*2, <minecraft:nether_brick>*6, <ore:ingotPlatinum>*1], [<stellarlightresurrection:netherite_ingot>*1], 1600.0f);
registerForge("8",[<stellarlightresurrection:netherite_ingot>*1, <contenttweaker:ender_shard>*6, <minecraft:end_rod>*2], [<contenttweaker:ender_ingot>*1],1800.0f);
registerForge("9",[<ore:plateIron>*3, <ore:plateBronze>*3, <ic2:plate:8>*3],[<ic2:ingot>*3],1000.0f);
registerForge("10",[<enderio:item_alloy_ingot:8>*1, <minecraft:chorus_fruit_popped>*3],[<enderio:item_alloy_endergy_ingot:2>*1],1700.0f);
registerForge("11",[<ore:ingotMagnesium>*1, <ore:dustBoron>*2],[<nuclearcraft:alloy:3>*1],1000.0f);
registerForge("12", [<botania:manaresource:4>*1, <botania:manaresource:5>*4], [<botania:manaresource:14>*1], 2500.0f);
registerForge("13", [<contenttweaker:colorful_dye>*2, <thaumcraft:primordial_pearl>*1], [<contenttweaker:primal_metal>*1], 2900.0f);
registerForge("14", [<draconicevolution:wyvern_core>*1, <nuclearcraft:alloy:1>*2, <enderio:item_alloy_endergy_ingot:2>*2, <avaritia:resource:1>*1], [<contenttweaker:wyvern_metal>*1], 2500.0f);
registerForge("15", [<draconicevolution:awakened_core>*1, <enderio:item_alloy_ingot:1>*2, <nuclearcraft:alloy:10>*2, <avaritia:resource:1>*1], [<contenttweaker:draconic_metal>*1], 3800.0f);
registerForge("16", [<nuclearcraft:alloy:15>*8, <ic2:misc_resource:3>*4], [<contenttweaker:uu_metal>*1], 2300.0f);
registerForge("17", [<contenttweaker:memories>*3, <moreplates:crystal_matrix_plate>*3], [<contenttweaker:memories_ingot>*1], 4000.0f);
registerForge("18", [<ore:ingotSteel>*4, <contenttweaker:chromium_ingot>*6], [<contenttweaker:stainless_steel>*1], 2100.0f);
registerForge("19", [<aoa3:emberstone_ingot>*36, <minecraft:gold_ingot>*20, <draconicevolution:draconium_block>*4, <draconicevolution:dragon_heart>*1], [<draconicevolution:draconic_ingot>*36], 2750.0f);
registerForge("20", [<contenttweaker:au_crystal>*2, <theaurorian:aurorianiteingot>*1, <ore:ingotCerulean>*1, <ore:ingotMoonstone>*1, <theaurorian:crystal>*1, <theaurorian:umbraingot>*1, <theaurorian:crystallineingot>*1, <contenttweaker:au_alloy>*1], [<theaurorian:auroriansteel>*1], 2600.0f);
registerForge("21", [<mets:titanium_dust>*3, <ore:ingotPlatinum>*3, <contenttweaker:vanadium_dust>*1], [<contenttweaker:titanium_platinum_vanadium_alloy_ingot>*1], 3200.0f);
registerForge("22", [<contenttweaker:nidavellir_rune>*1, <contenttweaker:alfheim_rune>*1, <contenttweaker:midgard_rune>*1, <contenttweaker:helheim_rune>*1, <contenttweaker:muspelheim_rune>*1, <contenttweaker:joetunheim_rune>*1, <contenttweaker:niflheim_rune>*1, <contenttweaker:vanaheim_rune>*1, <contenttweaker:asgard_rune>*1], [<contenttweaker:earth_metal_p>*1], 4000.0f);
registerForge("23", [<thermalfoundation:material:165>*64, <contenttweaker:abyssal_ingot>*32, <draconicevolution:draconic_ingot>*20, <avaritia:resource:4>*12], [<stlpigmod:tiger_ingot>*1], 4350.0f);
registerForge("24", [<stlpigmod:tiger_ingot>*2, <contenttweaker:colorful_dye>*20, <contenttweaker:kevlar_plate>*8], [<contenttweaker:rainbow_metal>*1], 5600.0f);
registerForge("25", [<galacticraftplanets:item_basic_asteroids>*30, <thermalfoundation:material:135>*30, <stlpigmod:ruthenium_ingot>*30], [<stlpigmod:rit_alloy>*1], 4600.0f);
registerForge("26", [<stlpigmod:palladium_alloy>*2, <stlpigmod:rhodium_ingot>*30], [<stlpigmod:br_alloy>*1], 4750.0f);
registerForge("27", [<stlpigmod:tiger_ingot>*1, <avaritia:block_resource>*4, <avaritia:resource:5>*4], [<avaritia:resource:6>*1], 6000.0f);
registerForge("28", [<stellarlightresurrection:bedrockium_ingot>*4, <contenttweaker:stainless_steel>*2, <stlpigmod:tungsten_dust>*5, <contenttweaker:vanadium_dust>*2, <contenttweaker:chromium_ingot>*1, <contenttweaker:molybdenum_dust>*1], [<contenttweaker:high_speed_steel_ingot>*1], 3925.0f);
registerForge("29", [<ore:ingotAluminum>*32, <nuclearcraft:alloy:15>*8, <stlpigmod:zinc_ingot>*8, <nuclearcraft:ingot:7>*2, <galacticraftcore:basic_block_core:13>*4, <contenttweaker:abyssal_ingot>*4], [<contenttweaker:aluminum_3003_anti_rust>*1], 5475.0f);
registerForge("30", [<contenttweaker:rainbow_metal>*2, <contenttweaker:prismarine_steel>*4, <matteroverdrive:dilithium_crystal>*64], [<contenttweaker:rainbow_metal_super>*1], 7500.0f);
registerForge("31", [<bigreactors:blockcyanite>*64, <contenttweaker:lanthanum_ingot>*30, <matteroverdrive:tritanium_ingot>*48, <contenttweaker:carbon_nanotube>*6], [<contenttweaker:crystal_blue_carbon_nano_lanthanum_alloy>*1], 6800.0f);
registerForge("32", [<stellarlightresurrection:bedrockium_ingot>*24, <contenttweaker:neodymium_ingot>*52, <enderio:block_infinity:2>*1], [<contenttweaker:bedrock_magnetic_shaft_ingot>*1], 6650.0f);
registerForge("33", [<extraplanets:tier10_items:3>*64, <extraplanets:tier10_items:3>*64], [<contenttweaker:sky_metal>*1], 7400.0f);
registerForge("34", [<draconicevolution:chaotic_core>*1, <stlpigmod:tiger_ingot>*2, <contenttweaker:high_speed_steel_ingot>*2, <avaritia:resource:1>*1], [<contenttweaker:chaotic_metal>*1], 7100.0f);
registerForge("35", [<contenttweaker:super_tritanium_ingot>*30, <contenttweaker:moscovium_ingot>*64, <contenttweaker:rainbow_metal_super>*2, <contenttweaker:compressed_neutron_ingot>*2], [<contenttweaker:hyper_transit_metal_ingot>*1], 7650.0f);
registerForge("36", [<contenttweaker:naquadah_ingot>*8, <contenttweaker:super_tritanium_ingot>*3, <contenttweaker:californium_dust>*3, <ore:dustBlutonium>*2], [<contenttweaker:enriched_silicate_naquadah_alloy>*1], 7500.0f);
registerForge("37", [<avaritia:singularity>*4, <contenttweaker:high_speed_steel_block>*16, <nuclearcraft:alloy:15>*32, <aoa3:skeletal_ingot_block>*18, <contenttweaker:holmium_dust>*12, <aoa3:stranglewood_leaves>*64, <aoa3:lucalus_log>*64, <aoa3:jungle_thorns>*1], [<stlpigmod:marrow_steel>*1], 8400.0f);
registerForge("38", [<contenttweaker:enriched_silicate_naquadah_alloy>*40, <contenttweaker:tier_four_singularity>*2, <aoa3:deep_case>*64, <aoa3:charged_runium_chunk>*64, <avaritia:block_resource>*16, <aoa3:skeletal_block>*48, <aoa3:dense_rock>*1], [<stlpigmod:burial_alloy>*1], 8800.0f);
registerForge("39", [<avaritia:resource:6>*2, <stlpigmod:zero_dust_ore>*12, <avaritia:resource:5>*15, <avaritiaddons:avaritiaddons_chest:1>*1], [<stlpigmod:zero_ele_ingot>*1], 8600.0f);
registerForge("40", [<avaritia:singularity:4>*2, <minecraft:nether_star>*20, <enderio:block_alloy_endergy:2>*40, <contenttweaker:colorful_block>*32], [<enderio:item_alloy_endergy_ingot:3>*1], 8750.0f);
registerForge("41", [<stlpigmod:six_phased_copper_block>*2, <aoa3:blood_strands>*64, <aoa3:tentacles>*48, <aoa3:eye_block>*10, <aoa3:nightmare_flakes>*1], [<stlpigmod:tentacle_copper>*1], 15600.0f);
registerForge("42", [<stlpigmod:amorphous_sweetener>*8, <contenttweaker:lichtenberg_ingot>*30, <aoa3:candy_tube>*52, <contenttweaker:neverium_ingot>*8, <aoa3:sour_gummy>*1], [<stlpigmod:sweetener_crystal_ingot>*1], 12000.0f);
registerForge("43", [<aoa3:emberium>*60, <aoa3:emberstone_block>*32, <contenttweaker:super_stone>*10, <thermalfoundation:material:1024>*56, <avaritia:singularity:3>*2, <extraplanets:tier8_items:3>*16, <stlpigmod:deepium_ingot>*60], [<stlpigmod:hyper_pressure_blazing_rock>*1], 10200.0f);
registerForge("44", [<stlpigmod:rhugnor_ingot>*4, <contenttweaker:celestic_acid_oganesson_plate>*8, <stlpigmod:rit_alloy>*64, <stlpigmod:ruthenium_dust>*56, <aoa3:crystallanium>*24, <aoa3:floating_stone>*1, <aoa3:voliant_heart>*1], [<stlpigmod:celestial_ruthenium>*1], 11000.0f);
registerForge("45", [<stlpigmod:rhugnor_ingot>*12, <contenttweaker:lichtenberg_ingot>*20, <stlpigmod:zero_dust_ore>*64, <stlpigmod:chromatic_glass_ingot>*4], [<contenttweaker:zero_metal>*1], 12800.0f);
registerForge("46", [<stlpigmod:sweetener_crystal_ingot>*1, <stlpigmod:transcendent_metal_dust>*1, <stlpigmod:six_phased_copper_ingot>*3, <matteroverdrive:dilithium_crystal>*60, <stlpigmod:shirabon_dust>*8], [<contenttweaker:phononic_crystal>*1], 17000.0f);
registerForge("47", [<contenttweaker:hyper_transit_metal_ingot>*1, <contenttweaker:crystal_blue_carbon_nano_lanthanum_alloy>*4, <extraplanets:uranus:4>*64, <aoa3:rainbow_druse>*16, <aoa3:blue_gemstones>*8, <aoa3:green_gemstones>*8, <aoa3:purple_gemstones>*8, <aoa3:red_gemstones>*8, <aoa3:white_gemstones>*8, <aoa3:yellow_gemstones>*8], [<stlpigmod:mixed_crystal>*1], 14000.0f);
registerForge("48", [<aoa3:blue_crystal_block>*64, <aoa3:green_crystal_block>*64, <aoa3:purple_crystal_block>*64, <aoa3:red_crystal_block>*64, <aoa3:white_crystal_block>*64, <aoa3:yellow_crystal_block>*64, <stlpigmod:palladium_alloy_glass>*16, <avaritia:singularity:10>*8, <stlpigmod:chromatic_glass_ingot>*12], [<stlpigmod:hyper_crystallized_alloy>*1], 14000.0f);
registerForge("49", [<aoa3:lunar_block>*8, <aoa3:orbulon>*2, <stlpigmod:shirabon_ingot>*6, <stlpigmod:tungsten_ingot>*24, <contenttweaker:neodymium_ingot>*32, <aoa3:lunide_log>*60], [<stlpigmod:ethereal_lunar_ingot>*1], 17700.0f);
registerForge("50", [<stlpigmod:coral_condensed_embryo>*1, <contenttweaker:super_stone>*12, <contenttweaker:bedrock_magnetic_shaft_ingot>*8, <stlpigmod:tungsten_ingot>*24, <contenttweaker:neodymium_ingot>*32, <moreplates:crystalline_alloy_plate>*56], [<stlpigmod:coral_condensed_stone>*1], 19200.0f);
registerForge("51", [<aoa3:coral_stone>*4, <stlpigmod:quantum_foam_ingot>*32, <contenttweaker:rainbow_metal_super_block>*8, <contenttweaker:galvanized_square_steel>*48, <contenttweaker:neodymium_ingot>*32, <stlpigmod:aluminum_honeycomb_ingot>*12, <nuclearcraft:water_source_dense>*60, <extraplanets:neptune:11>*28], [<stlpigmod:ebbtide_ingot>*1], 20200.0f);
registerForge("52", [<contenttweaker:floatium_gem>*44, <ore:aoaMoonOrb>*56, <stlpigmod:meteoric_iron_singularity>*2, <contenttweaker:crystal_blue_carbon_nano_lanthanum_alloy>*8, <galacticraftcore:item_basic_moon:2>*64, <aoa3:lunar_ingot>*64], [<stlpigmod:doublelunar_metal_ingot>*1], 18050.0f);
registerForge("53", [<contenttweaker:bedrock_magnetic_shaft_ingot>*12, <aoa3:dawn_log>*64, <aoa3:dawn_leaves>*64, <stlpigmod:decay_crystal>*64, <contenttweaker:compressed_neutron_ingot>*8, <contenttweaker:crude_final_catalyze>*12, <stlpigmod:transcendent_metal_ingot>*2], [<stlpigmod:displaced_particle_ingot>*1], 21800.0f);
registerForge("54", [<enderio:item_alloy_endergy_ingot:3>*2, <extraadventure:tier12_items_rocket:5>*64, <extraadventure:siriusb:4>*20, <extraadventure:blackium_block>*20, <contenttweaker:super_naquadah_chunk>*30, <stlpigmod:chromatic_glass_ingot>*2], [<stlpigmod:blackhole_alloy_ingot>*1], 10900.0f);
registerForge("55", [<extrautils2:decorativesolid:4>*64, <stlpigmod:chromatic_glass_ingot>*12, <contenttweaker:eternity_dust>*20], [<avaritiaddons:infinity_glass>*12], 20000.0f);
registerForge("56", [<stlpigmod:zero_ele_ingot>*4, <stellarlightresurrection:stellar_zinc_frame>*16, <contenttweaker:metastable_oganesson_ingot>*40, <eternalsingularity:eternal_singularity>*1, <avaritia:cosmic_meatballs>*12], [<stlpigmod:cosmic_ingot>*1], 11400.0f);
registerForge("57", [<stlpigmod:tesseract>*1, <stlpigmod:fugitium_stick>*16, <stlpigmod:fugitium_nugget>*16, <contenttweaker:strange_quark_fragment>*1], [<stlpigmod:crude_escape_tesseract>*1, <stlpigmod:amorphous_sweetener>*1], 24200.0f);
registerForge("58", [<contenttweaker:zero_metal>*4, <stlpigmod:final_catalyze>*4, <contenttweaker:main_sequence_star_crystal_ingot>*2, <contenttweaker:antiup_quark>*32, <contenttweaker:antidown_quark>*32], [<contenttweaker:anti_entity_dark_energy_ingot>*1], 25000.0f);
registerForge("59", [<stlpigmod:purepower_matter>*2, <enderio:block_infinity:2>*8, <stlpigmod:ethereal_lunar_ingot>*4], [<stlpigmod:purepower_matter_ingot>*1], 25600.0f);


