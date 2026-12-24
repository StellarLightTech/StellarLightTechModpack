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
MachineModifier.setMaxThreads("specialpartmaker",0);

//
val MainInputThreadName = "主机装配器";
val MainInputThread = FactoryRecipeThread.createCoreThread(MainInputThreadName);
MachineModifier.addCoreThread("specialpartmaker", MainInputThread);

//
val MainOutputThreadName = "主机拆除器";
val MainOutputThread = FactoryRecipeThread.createCoreThread(MainOutputThreadName);
MachineModifier.addCoreThread("specialpartmaker", MainOutputThread);

//
val CoolantThreadName = "冷却存储装置";
val CoolantThread = FactoryRecipeThread.createCoreThread(CoolantThreadName);
MachineModifier.addCoreThread("specialpartmaker", CoolantThread);

//
val BioInThreadName = "能源输入主线";
val BioInThread = FactoryRecipeThread.createCoreThread(BioInThreadName);
MachineModifier.addCoreThread("specialpartmaker", BioInThread);

//
val BioInAThreadName = "10倍能源输入主线";
val BioInAThread = FactoryRecipeThread.createCoreThread(BioInAThreadName);
MachineModifier.addCoreThread("specialpartmaker", BioInAThread);

//
val BioInBThreadName = "200倍能源输入主线";
val BioInBThread = FactoryRecipeThread.createCoreThread(BioInBThreadName);
MachineModifier.addCoreThread("specialpartmaker", BioInBThread);

//
val BioInCThreadName = "4000倍能源输入主线";
val BioInCThread = FactoryRecipeThread.createCoreThread(BioInCThreadName);
MachineModifier.addCoreThread("specialpartmaker", BioInCThread);

//
val BioInDThreadName = "80000倍能源输入主线";
val BioInDThread = FactoryRecipeThread.createCoreThread(BioInDThreadName);
MachineModifier.addCoreThread("specialpartmaker", BioInDThread);

//
val CheckThreadName = "力场检测装置";
val CheckThread = FactoryRecipeThread.createCoreThread(CheckThreadName);
MachineModifier.addCoreThread("specialpartmaker", CheckThread);

MMEvents.onControllerGUIRender("specialpartmaker", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
    val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
    val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
    val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
    val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();

    val MainName = isNull(map["MainName"]) ? "无" : map["MainName"].asString();

    var info as string[] = [
        "§d<♦><♦><♦> 部件铸造 <♦><♦><♦>",
        "§f拥有6条铸造线程",
        "§2//////// §aBioTech§2 ////////",
        "§2安装状态：§a" + remainHasMain + "§3(1.0代表已安装主机)",
        "§2主机类型：§a" + MainName + "§3（最大容量" + MainMaxAmount + "§3bio）",
        "§2当前数据：§a" + remainBio + "bio§3/" + MainMaxAmount + "bio",
        "§2//////// §aBioTech§2 ////////",
        "§9力场状态：§b" + remainHole + "§3(范围内黑洞力场数量，需至少2.0)", // 正常显示统计结果
    ];

    // 修复3：合理的温度过低判断（针对remainBio，而非remainHasMain）
    if (remainHasMain < 1.0f) { 
        info += "§c 当前未安装主机！";
    } else if (remainHole < 1.0f) { 
        info += "§c 附近没黑洞力场，无法运行！";
    }

    event.extraInfo = info;
});
		
// ===================== 力场检测 =====================
//
RecipeBuilder.newBuilder("specialpartmaker_check", "specialpartmaker",400)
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
    RecipeBuilder.newBuilder("specialpartmakerring_" + recipeIdSuffix, "specialpartmaker",100)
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
		
    RecipeBuilder.newBuilder("specialpartmakerring_Out_" + recipeIdSuffix, "specialpartmaker",100)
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
RecipeBuilder.newBuilder("specialpartmakerIn", "specialpartmaker",1)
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
	
RecipeBuilder.newBuilder("specialpartmakerIn10", "specialpartmaker",1)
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
	
RecipeBuilder.newBuilder("specialpartmakerIn200", "specialpartmaker",1)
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
	
RecipeBuilder.newBuilder("specialpartmakerIn4000", "specialpartmaker",1)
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
	
RecipeBuilder.newBuilder("specialpartmakerIn80000", "specialpartmaker",1)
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
	
// ===================== 合成 =====================

function registerForgeRecipe(threadId as string, Slot as float) {
    val threadDisplayName = "铸造线程 #" + threadId; 
    val HotNumThreadName = threadDisplayName;
    val HotNumThread = FactoryRecipeThread.createCoreThread(HotNumThreadName);
    MachineModifier.addCoreThread("specialpartmaker", HotNumThread); 
	
//时空
	
//
RecipeBuilder.newBuilder("specialpartmaker_make1_1" + "_" + threadId, "specialpartmaker",2)
    .addFluidInput(<liquid:oganesson>*250)
    .addItemInput(<mets:neutron_plate>*1)
    .addItemInput(<contenttweaker:time_ingot>*1)
    .addItemOutput(<contenttweaker:time_plate>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 2.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 3.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 3.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("部件铸造中...");
        })
        .addRecipeTooltip("冷却线程运行")
        .addRecipeTooltip("能量消耗：3.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//
RecipeBuilder.newBuilder("specialpartmaker_make1_2" + "_" + threadId, "specialpartmaker",2)
    .addFluidInput(<liquid:oganesson>*250)
    .addItemInput(<stellarlightresurrection:bedrockium_rod>*4)
    .addItemInput(<contenttweaker:time_ingot>*2)
    .addItemOutput(<contenttweaker:time_stick>*4)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 2.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 3.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 3.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("部件铸造中...");
        })
        .addRecipeTooltip("冷却线程运行")
        .addRecipeTooltip("能量消耗：3.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();


//甜蜜素

//
RecipeBuilder.newBuilder("specialpartmaker_make2_1" + "_" + threadId, "specialpartmaker",2)
    .addFluidInput(<liquid:oganesson>*250)
    .addItemInput(<stellarlightresurrection:bedrockium_rod>*4)
    .addItemInput(<stlpigmod:sweetener_crystal_ingot>*2)
    .addItemOutput(<contenttweaker:sweetener_crystal_rod>*4)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 2.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 10.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 10.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("部件铸造中...");
        })
        .addRecipeTooltip("冷却线程运行")
        .addRecipeTooltip("能量消耗：10.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//
RecipeBuilder.newBuilder("specialpartmaker_make2_2" + "_" + threadId, "specialpartmaker",2)
    .addFluidInput(<liquid:oganesson>*250)
    .addItemInput(<stlpigmod:zero_dust_fragment>*8)
    .addItemInput(<stlpigmod:sweetener_crystal_ingot>*1)
    .addItemOutput(<contenttweaker:sweetener_crystal_screw>*8)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 2.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 10.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 10.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("部件铸造中...");
        })
        .addRecipeTooltip("冷却线程运行")
        .addRecipeTooltip("能量消耗：10.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//
RecipeBuilder.newBuilder("specialpartmaker_make2_3" + "_" + threadId, "specialpartmaker",2)
    .addFluidInput(<liquid:oganesson>*250)
    .addItemInput(<moreplates:neutronium_gear>*1)
    .addItemInput(<stlpigmod:sweetener_crystal_ingot>*4)
    .addItemOutput(<contenttweaker:sweetener_crystal_coil>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 2.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 10.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 10.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("部件铸造中...");
        })
        .addRecipeTooltip("冷却线程运行")
        .addRecipeTooltip("能量消耗：10.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//磁约束恒星物质

//
RecipeBuilder.newBuilder("specialpartmaker_make3_1" + "_" + threadId, "specialpartmaker",2)
    .addFluidInput(<liquid:oganesson>*250)
    .addItemInput(<stellarlightresurrection:bedrockium_rod>*4)
    .addItemInput(<contenttweaker:magnetohydrodynamically_constrained_starmatter_ingot>*2)
    .addItemOutput(<contenttweaker:magnetohydrodynamically_constrained_starmatter_rod>*4)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 2.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 10.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 10.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("部件铸造中...");
        })
        .addRecipeTooltip("冷却线程运行")
        .addRecipeTooltip("能量消耗：10.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//
RecipeBuilder.newBuilder("specialpartmaker_make3_2" + "_" + threadId, "specialpartmaker",2)
    .addFluidInput(<liquid:oganesson>*250)
    .addItemInput(<stlpigmod:zero_dust_fragment>*8)
    .addItemInput(<contenttweaker:magnetohydrodynamically_constrained_starmatter_ingot>*1)
    .addItemOutput(<contenttweaker:magnetohydrodynamically_constrained_starmatter_screw>*8)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 2.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 12.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 12.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("部件铸造中...");
        })
        .addRecipeTooltip("冷却线程运行")
        .addRecipeTooltip("能量消耗：12.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//
RecipeBuilder.newBuilder("specialpartmaker_make3_3" + "_" + threadId, "specialpartmaker",2)
    .addFluidInput(<liquid:oganesson>*250)
    .addItemInput(<moreplates:neutronium_gear>*1)
    .addItemInput(<contenttweaker:magnetohydrodynamically_constrained_starmatter_ingot>*4)
    .addItemOutput(<contenttweaker:magnetohydrodynamically_constrained_starmatter_coil>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 2.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 12.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 12.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("部件铸造中...");
        })
        .addRecipeTooltip("冷却线程运行")
        .addRecipeTooltip("能量消耗：12.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
		
		
//磁物质

//
RecipeBuilder.newBuilder("specialpartmaker_make4_1" + "_" + threadId, "specialpartmaker",2)
    .addFluidInput(<liquid:oganesson>*250)
    .addItemInput(<ic2:casing:5>*2)
    .addItemInput(<contenttweaker:magnetic_matter_ingot>*1)
    .addItemOutput(<contenttweaker:magnetic_matter_housing>*2)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 2.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 8.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 8.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("部件铸造中...");
        })
        .addRecipeTooltip("冷却线程运行")
        .addRecipeTooltip("能量消耗：8.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();


//永恒

//
RecipeBuilder.newBuilder("specialpartmaker_make5_1" + "_" + threadId, "specialpartmaker",2)
    .addFluidInput(<liquid:oganesson>*250)
    .addItemInput(<ic2:casing:5>*2)
    .addItemInput(<contenttweaker:eternity_ingot>*1)
    .addItemOutput(<contenttweaker:eternity_housing>*2)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 2.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 60.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 60.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("部件铸造中...");
        })
        .addRecipeTooltip("冷却线程运行")
        .addRecipeTooltip("能量消耗：60.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();

//
RecipeBuilder.newBuilder("specialpartmaker_make5_2" + "_" + threadId, "specialpartmaker",2)
    .addFluidInput(<liquid:oganesson>*250)
    .addItemInput(<stellarlightresurrection:bedrockium_rod>*4)
    .addItemInput(<contenttweaker:eternity_ingot>*2)
    .addItemOutput(<contenttweaker:eternity_stick>*4)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 2.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 60.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 60.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("部件铸造中...");
        })
        .addRecipeTooltip("冷却线程运行")
        .addRecipeTooltip("能量消耗：60.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();

//终焉

//
RecipeBuilder.newBuilder("specialpartmaker_make6_1" + "_" + threadId, "specialpartmaker",2)
    .addFluidInput(<liquid:oganesson>*250)
    .addItemInput(<ic2:casing:5>*2)
    .addItemInput(<contenttweaker:end_ingot>*1)
    .addItemOutput(<contenttweaker:end_housing>*2)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 2.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 60.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 60.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("部件铸造中...");
        })
        .addRecipeTooltip("冷却线程运行")
        .addRecipeTooltip("能量消耗：60.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();

//
RecipeBuilder.newBuilder("specialpartmaker_make6_2" + "_" + threadId, "specialpartmaker",2)
    .addFluidInput(<liquid:oganesson>*250)
    .addItemInput(<stellarlightresurrection:bedrockium_rod>*4)
    .addItemInput(<contenttweaker:end_ingot>*2)
    .addItemOutput(<contenttweaker:end_stick>*4)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 2.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 60.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 60.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("部件铸造中...");
        })
        .addRecipeTooltip("冷却线程运行")
        .addRecipeTooltip("能量消耗：60.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();

//反实体暗能量

//
RecipeBuilder.newBuilder("specialpartmaker_make7_1" + "_" + threadId, "specialpartmaker",2)
    .addFluidInput(<liquid:oganesson>*250)
    .addItemInput(<mets:neutron_plate>*1)
    .addItemInput(<contenttweaker:anti_entity_dark_energy_ingot>*1)
    .addItemOutput(<contenttweaker:anti_entity_dark_energy_plate>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 2.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 140.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 140.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("部件铸造中...");
        })
        .addRecipeTooltip("冷却线程运行")
        .addRecipeTooltip("能量消耗：140.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();



}

registerForgeRecipe("0",0.0f);
registerForgeRecipe("1",1.0f);
registerForgeRecipe("2",2.0f);
registerForgeRecipe("3",3.0f);
registerForgeRecipe("4",4.0f);
registerForgeRecipe("5",5.0f);