#priority 5500
#loader crafttweaker reloadable

import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.data.IData;
import crafttweaker.util.Math;
import crafttweaker.world.IBlockPos;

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
MachineModifier.setMaxThreads("adherefactory3",0);

//
val NanoCraftingThreadName = "粘合产线";
val NanoCraftingThread = FactoryRecipeThread.createCoreThread(NanoCraftingThreadName);
MachineModifier.addCoreThread("adherefactory3", NanoCraftingThread);

//
val UUInputThreadName = "胶水输入总线";
val UUInputThread = FactoryRecipeThread.createCoreThread(UUInputThreadName);
MachineModifier.addCoreThread("adherefactory3", UUInputThread);

//
MMEvents.onControllerGUIRender("adherefactory3", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
    var info as string[] = [
        "§d<♦><♦><♦> 胶水粘合工厂 <♦><♦><♦>",
        "§f输入胶水进入工厂胶水仓",
        "§f合成时自动消耗拉多X",
        "§9胶水仓最大容量：§b5000000.0",
        "§9使用胶水类型：§b拉多X",
        "§9剩余胶水：§b" + remainUU + "§9/5000000.0",
    ];

    event.extraInfo = info;
});


//
RecipeBuilder.newBuilder("adherefactory3uuinput1", "adherefactory3",5)
    .addItemInput(<contenttweaker:bottled_radox>*1)
    .addItemOutput(<contenttweaker:glue_bottle>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU >= 5000000.0f) {
            event.setFailed("工厂内胶水已经满了！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.min(remainUU + 1000.0f, 5000000.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("添加胶水中...");
    })
    .addRecipeTooltip("胶水输入总线运行。")
    .addRecipeTooltip("输入1000mb胶水。")
    .setThreadName("胶水输入总线")
    .build();
		
		

//
RecipeBuilder.newBuilder("adherefactory3_1", "adherefactory2",2)
    .addEnergyPerTickInput(1400000000) 
    .addItemInput(<immersiveengineering:metal_device0:5>*1)
    .addItemInput(<ic2:te:32>*64)
    .addItemInput(<industrialforegoing:fluid_pump>*64)
    .addItemInput(<stlpigmod:hyper_pressure_blazing_rock>*16)
    .addItemInput(<refinedstorage:fluid_storage_part:3>*64)
    .addItemInput(<refinedstorage:fluid_storage_part:3>*64)
    .addItemInput(<refinedstorage:fluid_storage_part:3>*64)
    .addItemInput(<refinedstorage:fluid_storage_part:3>*64)
    .addItemOutput(<contenttweaker:hyper_pressure_blazing_rock_heat_pump>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 10000.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 10000.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗10000mb胶水。")
    .setThreadName("粘合产线")
    .build();

//
RecipeBuilder.newBuilder("adherefactory3_2", "adherefactory3",2)
    .addEnergyPerTickInput(1400000000) 
    .addItemInput(<contenttweaker:hyper_pressure_blazing_rock_heat_pump>*1)
    .addItemInput(<ic2:te:32>*64)
    .addItemInput(<industrialforegoing:fluid_pump>*64)
    .addItemInput(<contenttweaker:magnetohydrodynamically_constrained_starmatter_ingot>*16)
    .addItemInput(<refinedstorage:fluid_storage_part:3>*64)
    .addItemInput(<refinedstorage:fluid_storage_part:3>*64)
    .addItemInput(<refinedstorage:fluid_storage_part:3>*64)
    .addItemInput(<refinedstorage:fluid_storage_part:3>*64)
    .addItemOutput(<contenttweaker:magnetohydrodynamically_constrained_starmatter_heat_pump>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 10000.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 10000.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗10000mb胶水。")
    .setThreadName("粘合产线")
    .build();

//
RecipeBuilder.newBuilder("adherefactory3_3", "adherefactory3",2)
    .addEnergyPerTickInput(1400000000) 
    .addItemInput(<nuclearcraft:part:3>*64)
    .addItemInput(<stlpigmod:marrow_steel>*1)
    .addItemInput(<contenttweaker:mix_plastic_plate>*8)
    .addItemInput(<matteroverdrive:isolinear_circuit:3>*12)
    .addItemOutput(<contenttweaker:wetware_substrate>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 1000.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 1000.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗1000mb胶水。")
    .setThreadName("粘合产线")
    .build();

//
RecipeBuilder.newBuilder("adherefactory3_4", "adherefactory3",2)
    .addEnergyPerTickInput(1400000000) 
    .addItemInput(<contenttweaker:eternity_cable_coil>*64)
    .addItemInput(<contenttweaker:end_cable_coil>*64)
    .addItemInput(<contenttweaker:eternity_housing>*32)
    .addItemInput(<contenttweaker:end_housing>*32)
    .addItemInput(<draconicevolution:reactor_part>*8)
    .addItemInput(<stlpigmod:displaced_particle_ingot>*1)
    .addItemOutput(<contenttweaker:mix_cable_coil>*8)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 500.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 500.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗500mb胶水。")
    .setThreadName("粘合产线")
    .build();