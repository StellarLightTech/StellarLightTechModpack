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
MachineModifier.setMaxThreads("aoa3tree",0);

//
val MainInputThreadName = "主机装配器";
val MainInputThread = FactoryRecipeThread.createCoreThread(MainInputThreadName);
MachineModifier.addCoreThread("aoa3tree", MainInputThread);

//
val MainOutputThreadName = "主机拆除器";
val MainOutputThread = FactoryRecipeThread.createCoreThread(MainOutputThreadName);
MachineModifier.addCoreThread("aoa3tree", MainOutputThread);

//
val BioInThreadName = "能源输入主线";
val BioInThread = FactoryRecipeThread.createCoreThread(BioInThreadName);
MachineModifier.addCoreThread("aoa3tree", BioInThread);

//
val BioInAThreadName = "10倍能源输入主线";
val BioInAThread = FactoryRecipeThread.createCoreThread(BioInAThreadName);
MachineModifier.addCoreThread("aoa3tree", BioInAThread);

//
val BioInBThreadName = "200倍能源输入主线";
val BioInBThread = FactoryRecipeThread.createCoreThread(BioInBThreadName);
MachineModifier.addCoreThread("aoa3tree", BioInBThread);

//
val BioInCThreadName = "4000倍能源输入主线";
val BioInCThread = FactoryRecipeThread.createCoreThread(BioInCThreadName);
MachineModifier.addCoreThread("aoa3tree", BioInCThread);

//
val CheckThreadName = "力场检测装置";
val CheckThread = FactoryRecipeThread.createCoreThread(CheckThreadName);
MachineModifier.addCoreThread("aoa3tree", CheckThread);

MMEvents.onControllerGUIRender("aoa3tree", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
    val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
    val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
    val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
    val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
    val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();

    val MainName = isNull(map["MainName"]) ? "无" : map["MainName"].asString();

    var info as string[] = [
        "§d<♦><♦><♦> 虚无植物栽培 <♦><♦><♦>",
        "§f在黑洞力场范围内自动分配到",
        "§f12条线程进行虚无世界数目栽培",
        "§2//////// §aBioTech§2 ////////",
        "§2安装状态：§a" + remainHasMain + "§3(1.0代表已安装主机)",
        "§2主机类型：§a" + MainName + "§3（最大容量" + MainMaxAmount + "§3bio）",
        "§2当前数据：§a" + remainBio + "bio§3/" + MainMaxAmount + "bio",
        "§2//////// §aBioTech§2 ////////",
        "§9力场状态：§b" + remainHole + "§3(范围内黑洞力场数量，需至少1.0)", // 正常显示统计结果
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
RecipeBuilder.newBuilder("aoa3tree_check", "aoa3tree",400)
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
    RecipeBuilder.newBuilder("aoa3treering_" + recipeIdSuffix, "aoa3tree",100)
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
		
    RecipeBuilder.newBuilder("aoa3treering_Out_" + recipeIdSuffix, "aoa3tree",100)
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
RecipeBuilder.newBuilder("aoa3treeIn", "aoa3tree",1)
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
	
RecipeBuilder.newBuilder("aoa3treeIn10", "aoa3tree",1)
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
	
RecipeBuilder.newBuilder("aoa3treeIn200", "aoa3tree",1)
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
	
RecipeBuilder.newBuilder("aoa3treeIn4000", "aoa3tree",1)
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

function registerForgeRecipe(threadId as string, Slot as float) {
    val threadDisplayName = "栽培线程 #" + threadId; 
    val HotNumThreadName = threadDisplayName;
    val HotNumThread = FactoryRecipeThread.createCoreThread(HotNumThreadName);
    MachineModifier.addCoreThread("aoa3tree", HotNumThread); 
	
//
RecipeBuilder.newBuilder("aoa3tree_make1" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:achony_sapling>*1)
    .addItemOutput(<aoa3:achony_log>*24)
    .addItemOutput(<aoa3:achony_leaves>*40)
    .addItemOutput(<aoa3:lelyetian_leaves>*32)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();

//
RecipeBuilder.newBuilder("aoa3tree_make2" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:churry_sapling>*1)
    .addItemOutput(<aoa3:churry_log>*24)
    .addItemOutput(<aoa3:churry_leaves>*32)
    .addItemOutput(<aoa3:lelyetian_leaves>*24)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//
RecipeBuilder.newBuilder("aoa3tree_make3" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:lucalus_sapling>*1)
    .addItemOutput(<aoa3:lucalus_log>*64)
    .addItemOutput(<aoa3:lucalus_leaves>*64)
    .addItemOutput(<aoa3:lucalus_leaves>*64)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//
RecipeBuilder.newBuilder("aoa3tree_make4" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:stranglewood_sapling>*1)
    .addItemOutput(<aoa3:stranglewood_log>*40)
    .addItemOutput(<aoa3:stranglewood_leaves>*64)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//
RecipeBuilder.newBuilder("aoa3tree_make5" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:creep_sapling>*1)
    .addItemOutput(<aoa3:creep_log>*12)
    .addItemOutput(<aoa3:creep_leaves>*24)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//
RecipeBuilder.newBuilder("aoa3tree_make6_blue" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:blue_celevus_sapling>*1)
    .addItemOutput(<aoa3:celeve_stem>*48)
    .addItemOutput(<aoa3:white_celevus_leaves>*32)
    .addItemOutput(<aoa3:blue_celevus_leaves>*64)
    .addItemOutput(<aoa3:blue_celevus_leaves>*8)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//
RecipeBuilder.newBuilder("aoa3tree_make6_yellow" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:yellow_celevus_sapling>*1)
    .addItemOutput(<aoa3:celeve_stem>*48)
    .addItemOutput(<aoa3:white_celevus_leaves>*32)
    .addItemOutput(<aoa3:yellow_celevus_leaves>*64)
    .addItemOutput(<aoa3:yellow_celevus_leaves>*8)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//
RecipeBuilder.newBuilder("aoa3tree_make6_red" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:red_celevus_sapling>*1)
    .addItemOutput(<aoa3:celeve_stem>*48)
    .addItemOutput(<aoa3:white_celevus_leaves>*32)
    .addItemOutput(<aoa3:red_celevus_leaves>*64)
    .addItemOutput(<aoa3:red_celevus_leaves>*8)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//
RecipeBuilder.newBuilder("aoa3tree_make6_purple" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:purple_celevus_sapling>*1)
    .addItemOutput(<aoa3:celeve_stem>*48)
    .addItemOutput(<aoa3:white_celevus_leaves>*32)
    .addItemOutput(<aoa3:purple_celevus_leaves>*64)
    .addItemOutput(<aoa3:purple_celevus_leaves>*8)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//
RecipeBuilder.newBuilder("aoa3tree_make6_green" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:green_celevus_sapling>*1)
    .addItemOutput(<aoa3:celeve_stem>*48)
    .addItemOutput(<aoa3:white_celevus_leaves>*32)
    .addItemOutput(<aoa3:green_celevus_leaves>*64)
    .addItemOutput(<aoa3:green_celevus_leaves>*8)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//
RecipeBuilder.newBuilder("aoa3tree_make7" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:irodust_sapling>*1)
    .addItemOutput(<aoa3:iro_log>*24)
    .addItemOutput(<aoa3:irodust_leaves>*36)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//
RecipeBuilder.newBuilder("aoa3tree_make8" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:irogold_sapling>*1)
    .addItemOutput(<aoa3:iro_log>*28)
    .addItemOutput(<aoa3:irogold_leaves>*32)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//
RecipeBuilder.newBuilder("aoa3tree_make9" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:bloodtwister_sapling>*1)
    .addItemOutput(<aoa3:blood_log>*8)
    .addItemOutput(<aoa3:blood_leaves>*24)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//
RecipeBuilder.newBuilder("aoa3tree_make10" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:eyebush_sapling>*1)
    .addItemOutput(<aoa3:eyeball_log>*8)
    .addItemOutput(<aoa3:vein_leaves>*24)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();
		
//
RecipeBuilder.newBuilder("aoa3tree_make11" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:eyebush_sapling>*1)
    .addItemOutput(<aoa3:eyeball_log>*8)
    .addItemOutput(<aoa3:vein_leaves>*24)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();

//
RecipeBuilder.newBuilder("aoa3tree_make12" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:eye_hanger_sapling>*1)
    .addItemOutput(<aoa3:shadow_log>*8)
    .addItemOutput(<aoa3:shadowblood_leaves>*10)
    .addItemOutput(<aoa3:blood_strands>*2)
    .addItemOutput(<aoa3:eye_block>*1)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();

//
RecipeBuilder.newBuilder("aoa3tree_make13" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:shadow_sapling>*1)
    .addItemOutput(<aoa3:shadow_log>*12)
    .addItemOutput(<aoa3:shadow_leaves>*60)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();

//
RecipeBuilder.newBuilder("aoa3tree_make14" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:haunted_sapling>*1)
    .addItemOutput(<aoa3:haunted_log>*24)
    .addItemOutput(<aoa3:haunted_leaves>*64)
    .addItemOutput(<aoa3:haunted_leaves>*20)
    .addItemOutput(<aoa3:haunted_eye_log>*4)
    .addItemOutput(<aoa3:haunted_eyes_leaves>*4)
    .addItemOutput(<aoa3:haunted_eyes_log>*2)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();		

//
RecipeBuilder.newBuilder("aoa3tree_make15" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:runic_sapling>*1)
    .addItemOutput(<aoa3:runic_log>*12)
    .addItemOutput(<aoa3:runic_leaves>*30)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();		
		
//
RecipeBuilder.newBuilder("aoa3tree_make16" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:lunicia_sapling>*1)
    .addItemOutput(<aoa3:lunide_log>*6)
    .addItemOutput(<aoa3:lunicia_leaves>*32)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();		
		
//
RecipeBuilder.newBuilder("aoa3tree_make17" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:lunosso_sapling>*1)
    .addItemOutput(<aoa3:lunide_log>*4)
    .addItemOutput(<aoa3:lunosso_leaves>*20)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();	

//
RecipeBuilder.newBuilder("aoa3tree_make18_base" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:shyre_sapling>*1)
    .addItemOutput(<aoa3:shyre_log>*6)
    .addItemOutput(<aoa3:shyre_leaves>*12)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();		
		
//
RecipeBuilder.newBuilder("aoa3tree_make18_plus" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:bright_shyre_sapling>*1)
    .addItemOutput(<aoa3:shyre_log>*6)
    .addItemOutput(<aoa3:bright_shyre_leaves>*12)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();	
		
//
RecipeBuilder.newBuilder("aoa3tree_make19_blue" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:blue_haven_sapling>*1)
    .addItemOutput(<minecraft:log>*10)
    .addItemOutput(<aoa3:blue_haven_leaves>*30)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();	
		
//
RecipeBuilder.newBuilder("aoa3tree_make19_pink" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:pink_haven_sapling>*1)
    .addItemOutput(<minecraft:log>*10)
    .addItemOutput(<aoa3:pink_haven_leaves>*30)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();	
		
//
RecipeBuilder.newBuilder("aoa3tree_make19_purple" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:purple_haven_sapling>*1)
    .addItemOutput(<minecraft:log>*10)
    .addItemOutput(<aoa3:purple_haven_leaves>*30)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();

//
RecipeBuilder.newBuilder("aoa3tree_make19_red" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:red_haven_sapling>*1)
    .addItemOutput(<minecraft:log>*10)
    .addItemOutput(<aoa3:red_haven_leaves>*30)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();	
		
//
RecipeBuilder.newBuilder("aoa3tree_make19_yellow" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:yellow_haven_sapling>*1)
    .addItemOutput(<minecraft:log>*10)
    .addItemOutput(<aoa3:yellow_haven_leaves>*30)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();	
		
//
RecipeBuilder.newBuilder("aoa3tree_make19_turquoise" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:turquoise_haven_sapling>*1)
    .addItemOutput(<minecraft:log>*10)
    .addItemOutput(<aoa3:turquoise_haven_leaves>*30)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
        .setThreadName(threadDisplayName) 
        .build();	
		
//
RecipeBuilder.newBuilder("aoa3tree_make20" + "_" + threadId, "aoa3tree",30)
    .addItemInput(<aoa3:dawnwood_sapling>*1)
    .addItemOutput(<aoa3:dawn_log>*20)
    .addItemOutput(<aoa3:dawn_leaves>*32)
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
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的黑洞力场数量不符合条件，无法运行！"); 
            return;
        }

    })

    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
		
		if (remainBio < 5.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 5.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("植物栽培中...");
        })
        .addRecipeTooltip("植物栽培线程运行")
        .addRecipeTooltip("能量消耗：5.0Bio/t。")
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
registerForgeRecipe("10",10.0f);
registerForgeRecipe("11",11.0f);