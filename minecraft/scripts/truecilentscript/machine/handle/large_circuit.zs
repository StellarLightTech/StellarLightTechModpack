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
MachineModifier.setMaxThreads("largecircuitmaker",0);

//
val RingInputThreadName = "电路板装配器";
val RingInputThread = FactoryRecipeThread.createCoreThread(RingInputThreadName);
MachineModifier.addCoreThread("largecircuitmaker", RingInputThread);

//
val ForgeCraftingThreadName = "大型电路装配线程";
val ForgeCraftingThread = FactoryRecipeThread.createCoreThread(ForgeCraftingThreadName);
MachineModifier.addCoreThread("largecircuitmaker", ForgeCraftingThread);

//
val CheckThreadName = "维护线程";
val CheckThread = FactoryRecipeThread.createCoreThread(CheckThreadName);
MachineModifier.addCoreThread("largecircuitmaker", CheckThread);

//
val RedThreadName = "检查线程";
val RedThread = FactoryRecipeThread.createCoreThread(RedThreadName);
MachineModifier.addCoreThread("largecircuitmaker", RedThread);

MMEvents.onControllerGUIRender("largecircuitmaker", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
    val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();

    // 修复2：线圈名称读取小写coilName（和配方赋值一致）
    val coilName = isNull(map["coilName"]) ? "无" : map["coilName"].asString();
    val WillUse = isNull(map["WillUse"]) ? "0" : map["WillUse"].asString();
	
    var info as string[] = [
        "§e<♦><♦><♦> 大型电路装配器 <♦><♦><♦>",
        "§f安装电路板后才可进行装配操作",
        "§f每次装配会给电路板带来一定磨损",
        "§f已装载电路板时时会亮起一盏红石灯",
        "§9安装状态：§b" + remainHasRing + "§3(0.0代表未安装电路板，1.0代表已安装电路板)",
        "§9已装电路：§b" + coilName + "§3（磨损期望" + WillUse + "§3次）",
        "§9当前耐久：§b" + remainHeat + "§3%",
    ];

    if (remainHasRing < 1.0f) { // 未装线圈提示
        info += "§c 未安装电路板，无法组装！";
    }

    event.extraInfo = info;
});
		
//
function registerCoilRecipe(recipeIdSuffix as string, coilItem as IItemStack, coilTemp as string, coilName as string, coilID as float) {
		
		
    RecipeBuilder.newBuilder("largecircuitmakerring_" + recipeIdSuffix, "largecircuitmaker",100)
        .addItemInput(coilItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();

            if (remainHasRing > 0.9f) {
                event.setFailed("已安装电路板，无法再投入电路板材料！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();



            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val newHasRing = "1.0f";
            val newRingT = coilTemp;
            val coilNameStr = coilName;
			
            val remainCoil = isNull(map["CoilType"]) ? 0.0f : map["CoilType"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
			
			val Newcoil = coilID;
			
            map["HasRingAmount"] = newHasRing;
            map["coilName"] = coilNameStr;
            map["CoilType"] = Newcoil;
            map["WillUse"] = coilTemp;
			map["HeatAmount"] = 100.0f;
            ctrl.customData = data; 
        })

        .addRecipeTooltip("电路板装配器运行。")
        .addRecipeTooltip("仅未安装电路板时可运作。")
        .addRecipeTooltip("安装" + coilName + "，磨损期望" + coilTemp + "次")
		.setThreadName("电路板装配器")
        .build();
}




	
    
// ===================== 注册电路 =====================
registerCoilRecipe("001", <stlpigmod:timing_circuit>, "40", "时序电路板", 1.0f);
registerCoilRecipe("002", <stlpigmod:decay_circuit>, "200", "衰变电路板", 2.0f);
registerCoilRecipe("003", <stlpigmod:bio_circuit>, "2800", "湿件电路板", 3.0f);
registerCoilRecipe("004", <stlpigmod:original_circuit>, "22500", "始源电路板", 4.0f);
registerCoilRecipe("005", <stlpigmod:vitreous_circuit>, "无限", "晶质电路板", 5.0f);
// ===================== 维护线程 =====================
RecipeBuilder.newBuilder("largecircuitmaker_check", "largecircuitmaker", 5) 
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装电路板，无法维护！"); 
            return;
        }

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        if (remainHeat > 0.0f) {
            event.setFailed("电路板未完全磨损！"); 
            return;
        }
	})
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();



            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val newHasRing = "0.0f";
			
            val remainCoil = isNull(map["CoilType"]) ? 0.0f : map["CoilType"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
			
            map["HasRingAmount"] = newHasRing;
            map["coilName"] = "无";
            map["CoilType"] = 0.0f;
            map["WillUse"] = "0";
			map["HeatAmount"] = 0.0f;
            ctrl.customData = data; 
        })

    .setThreadName("维护线程") 
    .addRecipeTooltip("维护线程运行")
    .addRecipeTooltip("电路板彻底磨损后将直接排空电路板")
    .build();
	
RecipeBuilder.newBuilder("largecircuitmaker_tear", "largecircuitmaker", 5) 
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
		
        if (remainHasRing < 1.0f ) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
   		 val world = ctrl.world;
   		 val pos = ctrl.pos;
   		 val lightapos = pos.up(-2); 
		 
		   Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:glass>, lightapos); 
   		 });
		 
    	event.preventProgressing("缺少电路板！");
		
		}
	})
		
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        // 新增：补全控制器和map上下文
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        
        if (remainHasRing > 0.9f) {

	    val ctrl = event.controller;
        val world = ctrl.world;
        val data = ctrl.customData;
        val map = data.asMap();

   		  val pos = ctrl.pos;
   		  val lightapos = pos.up(-2); 
   
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightapos); 
   		 }); 
		 	
        ctrl.customData = data;
    }
	})
	
		
    .setThreadName("检查线程") 
    .addRecipeTooltip("检查线程运行")
    .addRecipeTooltip("已装载电路板时会亮起一盏红石灯")
    .build();
	
// ===================== 映射 =====================
//
function getMaxWearPercent(coilValue as float) as float{
    if (coilValue == 1.0f) {
        return 5.0f;
    }
	else if (coilValue == 2.0f) {
        return 1.0f;
    } 
	 else if (coilValue == 3.0f) {
        return 1.0f / 14.0f;
    } 
	 else if (coilValue == 4.0f) {
        return 2.0f / 225.0f;
    } 
	 else if (coilValue == 5.0f) {
        return 0.0f;
    }
	else {
        return 100.0f;
    }
}

//
function getMinWearPercent(coilValue as float) as float{
    if (coilValue == 1.0f) {
        return 0.0f;
    }
	else if (coilValue == 2.0f) {
        return 0.0f;
    } 
	 else if (coilValue == 3.0f) {
        return 0.0f;
    } 
	 else if (coilValue == 4.0f) {
        return 0.0f;
    } 
	 else if (coilValue == 5.0f) {
        return 0.0f;
    }
	else {
        return 100.0f;
    }
}

// ===================== 合成 =====================
//
RecipeBuilder.newBuilder("circuitx", "largecircuitmaker",3)
	.addEnergyPerTickInput(7200000)
	.addItemInput(<appliedenergistics2:material:16>*4)
	.addItemInput(<appliedenergistics2:material:20>*4)
	.addItemInput(<stlpigmod:super_machine_frame>*1)
    .addItemInput(<contenttweaker:kevlar_plate>*1)
	.addItemOutput(<contenttweaker:x_circuit>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装电路板，无法维护！"); 
            return;
        }

        val HeatAmount = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        if (HeatAmount == 0.0f) {
            event.setFailed("电路板已经磨损！"); 
            return;
        }
	})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val remainCoil = isNull(map["CoilType"]) ? 0.0f : map["CoilType"].asFloat();
			
        val triggerChance = 1.0f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = getMinWearPercent(remainCoil); 
        val maxReduce = getMaxWearPercent(remainCoil); 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }
	})

	
    .setThreadName("大型电路装配线程") 
    .addRecipeTooltip("大型电路装配线程运行")
    .addRecipeTooltip("每次会磨损电路消耗一定耐久")
    .addRecipeTooltip("消耗耐久范围为[0,（2/期望磨损）]%")
	.build();
	
//
RecipeBuilder.newBuilder("circuity", "largecircuitmaker",3)
	.addEnergyPerTickInput(7200000)
	.addItemInput(<appliedenergistics2:material:17>*4)
	.addItemInput(<appliedenergistics2:material:18>*4)
	.addItemInput(<stlpigmod:super_machine_frame>*1)
    .addItemInput(<contenttweaker:kevlar_plate>*1)
	.addItemOutput(<contenttweaker:y_circuit>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装电路板，无法维护！"); 
            return;
        }

        val HeatAmount = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        if (HeatAmount == 0.0f) {
            event.setFailed("电路板已经磨损！"); 
            return;
        }
	})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val remainCoil = isNull(map["CoilType"]) ? 0.0f : map["CoilType"].asFloat();
			
        val triggerChance = 1.0f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = getMinWearPercent(remainCoil); 
        val maxReduce = getMaxWearPercent(remainCoil); 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }
	})

	
    .setThreadName("大型电路装配线程") 
    .addRecipeTooltip("大型电路装配线程运行")
    .addRecipeTooltip("每次会磨损电路消耗一定耐久")
    .addRecipeTooltip("消耗耐久范围为[0,（2/期望磨损）]%")
	.build();

//
RecipeBuilder.newBuilder("circuitpoint", "largecircuitmaker",3)
	.addEnergyPerTickInput(7200000)
	.addItemInput(<contenttweaker:x_circuit>*1)
	.addItemInput(<contenttweaker:y_circuit>*1)
	.addItemOutput(<contenttweaker:circuit_block>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装电路板，无法维护！"); 
            return;
        }

        val HeatAmount = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        if (HeatAmount == 0.0f) {
            event.setFailed("电路板已经磨损！"); 
            return;
        }
	})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val remainCoil = isNull(map["CoilType"]) ? 0.0f : map["CoilType"].asFloat();
			
        val triggerChance = 1.0f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = getMinWearPercent(remainCoil); 
        val maxReduce = getMaxWearPercent(remainCoil); 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }
	})

	
    .setThreadName("大型电路装配线程") 
    .addRecipeTooltip("大型电路装配线程运行")
    .addRecipeTooltip("每次会磨损电路消耗一定耐久")
    .addRecipeTooltip("消耗耐久范围为[0,（2/期望磨损）]%")
	.build();

//
RecipeBuilder.newBuilder("circuitcore", "largecircuitmaker",3)
	.addEnergyPerTickInput(7200000)
	.addItemInput(<contenttweaker:circuit_block>*2)
	.addItemInput(<contenttweaker:colorful_processor>*1)
	.addItemOutput(<contenttweaker:circuit_core>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装电路板，无法维护！"); 
            return;
        }

        val HeatAmount = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        if (HeatAmount == 0.0f) {
            event.setFailed("电路板已经磨损！"); 
            return;
        }
	})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val remainCoil = isNull(map["CoilType"]) ? 0.0f : map["CoilType"].asFloat();
			
        val triggerChance = 1.0f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = getMinWearPercent(remainCoil); 
        val maxReduce = getMaxWearPercent(remainCoil); 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }
	})

	
    .setThreadName("大型电路装配线程") 
    .addRecipeTooltip("大型电路装配线程运行")
    .addRecipeTooltip("每次会磨损电路消耗一定耐久")
    .addRecipeTooltip("消耗耐久范围为[0,（2/期望磨损）]%")
	.build();

