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
MachineModifier.setMaxThreads("adherefactory2",0);

//
val NanoCraftingThreadName = "粘合产线";
val NanoCraftingThread = FactoryRecipeThread.createCoreThread(NanoCraftingThreadName);
MachineModifier.addCoreThread("adherefactory2", NanoCraftingThread);

//
val UUInputThreadName = "胶水输入总线";
val UUInputThread = FactoryRecipeThread.createCoreThread(UUInputThreadName);
MachineModifier.addCoreThread("adherefactory2", UUInputThread);

//
MMEvents.onControllerGUIRender("adherefactory2", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
    var info as string[] = [
        "§d<♦><♦><♦> 胶水粘合工厂 <♦><♦><♦>",
        "§f输入胶水进入工厂胶水仓",
        "§f合成时自动消耗502强力胶",
        "§9胶水仓最大容量：§b5000000.0",
        "§9使用胶水类型：§b502强力胶",
        "§9剩余胶水：§b" + remainUU + "§9/5000000.0",
    ];

    event.extraInfo = info;
});


//
RecipeBuilder.newBuilder("adherefactory2uuinput1", "adherefactory2",5)
    .addItemInput(<contenttweaker:bottled_502>*1)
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
RecipeBuilder.newBuilder("adherefactory2_1", "adherefactory2",2)
    .addEnergyPerTickInput(2500000) 
    .addItemInput(<nuclearcraft:ingot:8>*8)
	.addItemOutput(<contenttweaker:graphene>*1)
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
RecipeBuilder.newBuilder("adherefactory2_1", "adherefactory2",2)
    .addEnergyPerTickInput(2500000) 
    .addItemInput(<nuclearcraft:ingot:8>*8)
	.addItemOutput(<contenttweaker:graphene>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 700.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 700.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗700mb胶水。")
    .setThreadName("粘合产线")
    .build();


//
RecipeBuilder.newBuilder("adherefactory2_2", "adherefactory2",2)
    .addEnergyPerTickInput(2500000) 
    .addItemInput(<extraplanets:tier5_items:3>*28)
    .addItemInput(<contenttweaker:latex_plate>*14)
    .addItemInput(<contenttweaker:bio_plastic_plate>*10)
	.addItemOutput(<contenttweaker:mix_plastic_plate>*4)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 1500.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 1500.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗1500mb胶水。")
    .setThreadName("粘合产线")
    .build();

//
RecipeBuilder.newBuilder("adherefactory2_3", "adherefactory2",2)
    .addEnergyPerTickInput(2500000) 
	.addItemInput(<avaritia:singularity:1>*4)
	.addItemInput(<contenttweaker:magnetic_motor>*8)
	.addItemInput(<contenttweaker:high_speed_steel_ingot>*64)
	.addItemInput(<contenttweaker:super_stone>*4)
	.addItemInput(<stlpigmod:ruthenium_ingot>*32)
    .addItemOutput(<contenttweaker:magnetic_clock>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 2400.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 2400.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗2400mb胶水。")
    .setThreadName("粘合产线")
    .build();

//
RecipeBuilder.newBuilder("adherefactory2_4", "adherefactory2",2)
    .addEnergyPerTickInput(2500000) 
    .addItemInput(<immersiveengineering:material:21>*8)
    .addItemInput(<contenttweaker:polybenzimidazole_ingot>*4)
    .addItemInput(<advanced_solar_panels:crafting:2>*2)
    .addItemInput(<contenttweaker:galvanized_square_steel>*2)
    .addItemInput(<contenttweaker:pcb_board>*1)
    .addItemOutput(<contenttweaker:pcb_plus_board>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 2000.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 2000.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗2000mb胶水。")
    .setThreadName("粘合产线")
    .build();

//
RecipeBuilder.newBuilder("adherefactory2_5", "adherefactory2",2)
    .addEnergyPerTickInput(2500000) 
    .addItemInput(<contenttweaker:pcb_plus_board>*1)
    .addItemInput(<contenttweaker:doped_ruby_processing_module>*1)
    .addItemInput(<enderio:item_capacitor_melodic>*2)
    .addItemInput(<stellarlightresurrection:bedrockium_nugget>*4)
    .addItemInput(<stlpigmod:rhodium_dust>*20)
    .addItemOutput(<contenttweaker:doped_ruby_processing_circuit>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 1200.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 1200.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗1200mb胶水。")
    .setThreadName("粘合产线")
    .build();
	
//
RecipeBuilder.newBuilder("adherefactory2_6", "adherefactory2",2)
    .addEnergyPerTickInput(2500000) 
    .addItemInput(<enderio:item_material:6>*32)
    .addItemInput(<extraplanets:tier7_items:3>*30)
    .addItemOutput(<extraplanets:tier7_items:2>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 16000.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 16000.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗16000mb胶水。")
    .setThreadName("粘合产线")
    .build();
	
//
RecipeBuilder.newBuilder("adherefactory2_7", "adherefactory2",2)
    .addEnergyPerTickInput(2500000) 
    .addItemInput(<enderio:item_material:6>*32)
    .addItemInput(<extraplanets:tier8_items:3>*30)
    .addItemOutput(<extraplanets:tier8_items:2>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 16000.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 16000.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗16000mb胶水。")
    .setThreadName("粘合产线")
    .build();
	
//
RecipeBuilder.newBuilder("adherefactory2_8", "adherefactory2",2)
    .addEnergyPerTickInput(2500000) 
    .addItemInput(<enderio:item_material:6>*32)
    .addItemInput(<extraplanets:tier9_items:3>*30)
    .addItemOutput(<extraplanets:tier9_items:2>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 16000.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 16000.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗16000mb胶水。")
    .setThreadName("粘合产线")
    .build();

//
RecipeBuilder.newBuilder("adherefactory2_9", "adherefactory2",2)
    .addEnergyPerTickInput(2500000) 
    .addItemInput(<enderio:item_material:6>*32)
    .addItemInput(<extraplanets:tier10_items:3>*30)
    .addItemOutput(<extraplanets:tier10_items:2>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 32000.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 32000.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗32000mb胶水。")
    .setThreadName("粘合产线")
    .build();

//
RecipeBuilder.newBuilder("adherefactory2_10", "adherefactory2",2)
    .addEnergyPerTickInput(2500000) 
    .addItemInput(<enderio:item_material:6>*32)
    .addItemInput(<extraadventure:tier11_items_rocket:3>*30)
    .addItemOutput(<extraadventure:tier11_items_rocket:2>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 32000.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 32000.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗32000mb胶水。")
    .setThreadName("粘合产线")
    .build();
	
//
RecipeBuilder.newBuilder("adherefactory2_11", "adherefactory2",2)
    .addEnergyPerTickInput(2500000) 
    .addItemInput(<enderio:item_material:6>*32)
    .addItemInput(<extraadventure:tier12_items_rocket:3>*30)
    .addItemOutput(<extraadventure:tier12_items_rocket:2>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 32000.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 32000.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗32000mb胶水。")
    .setThreadName("粘合产线")
    .build();