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
MachineModifier.setMaxThreads("adherefactory1",0);

//
val NanoCraftingThreadName = "粘合产线";
val NanoCraftingThread = FactoryRecipeThread.createCoreThread(NanoCraftingThreadName);
MachineModifier.addCoreThread("adherefactory1", NanoCraftingThread);

//
val UUInputThreadName = "胶水输入总线";
val UUInputThread = FactoryRecipeThread.createCoreThread(UUInputThreadName);
MachineModifier.addCoreThread("adherefactory1", UUInputThread);

//
MMEvents.onControllerGUIRender("adherefactory1", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
    var info as string[] = [
        "§d<♦><♦><♦> 胶水粘合工厂 <♦><♦><♦>",
        "§f输入胶水进入工厂胶水仓",
        "§f合成时自动消耗白乳胶",
        "§9胶水仓最大容量：§b5000000.0",
        "§9使用胶水类型：§b白乳胶",
        "§9剩余胶水：§b" + remainUU + "§9/5000000.0",
    ];

    event.extraInfo = info;
});


//
RecipeBuilder.newBuilder("adherefactory1uuinput1", "adherefactory1",5)
    .addItemInput(<contenttweaker:bottled_white_latex>*1)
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
RecipeBuilder.newBuilder("adherefactory1_1", "adherefactory1",2)
    .addEnergyPerTickInput(40000) 
    .addItemInput(<immersiveengineering:material:21>*8)
    .addItemInput(<contenttweaker:epoxy_resin_ingot>*4)
    .addItemInput(<advanced_solar_panels:crafting:2>*2)
    .addItemInput(<contenttweaker:stainless_steel>*2)
    .addItemInput(<mekanism:controlcircuit:2>*1)
    .addItemOutput(<contenttweaker:pcb_board>*1)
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
RecipeBuilder.newBuilder("adherefactory1_2", "adherefactory1",2)
    .addEnergyPerTickInput(40000) 
    .addItemInput(<contenttweaker:pcb_board>*2)
	.addItemInput(<stlpigmod:tombarthite_pane>*4)
    .addItemInput(<stellarlightresurrection:bedrockium_nugget>*8)
    .addItemInput(<matteroverdrive:isolinear_circuit:2>*2)
	.addItemOutput(<contenttweaker:corrosion_resistant_substrate>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 5000.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 5000.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗5000mb胶水。")
    .setThreadName("粘合产线")
    .build();
	
//
RecipeBuilder.newBuilder("adherefactory1_3", "adherefactory1",2)
    .addEnergyPerTickInput(40000) 
    .addItemInput(<contenttweaker:pcb_board>*1)
    .addItemInput(<contenttweaker:self_heater>*4)
    .addItemInput(<extraplanets:wafer:2>*8)
    .addItemInput(<stlpigmod:high_purity_glassy_carbon_rod>*10)
    .addItemInput(<toughasnails:temperature_coil:1>*16)
    .addItemInput(<contenttweaker:galvanized_square_steel>*12)
	.addItemOutput(<stlpigmod:carbon_heating_module>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 750.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 750.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗750mb胶水。")
    .setThreadName("粘合产线")
    .build();
	
//
RecipeBuilder.newBuilder("adherefactory1_4", "adherefactory1",2)
    .addEnergyPerTickInput(40000) 
    .addItemInput(<contenttweaker:pcb_board>*1)
    .addItemInput(<ore:alloyBasic>*64)
	.addItemInput(<ore:ingotGold>*32)
    .addItemInput(<appliedenergistics2:quartz_vibrant_glass>*16)
    .addItemInput(<contenttweaker:stainless_steel>*2)
	.addItemOutput(<matteroverdrive:isolinear_circuit>*8)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 800.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 800.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗800mb胶水。")
    .setThreadName("粘合产线")
    .build();
	
//
RecipeBuilder.newBuilder("adherefactory1_5", "adherefactory1",2)
    .addEnergyPerTickInput(40000) 
    .addItemInput(<ecoaeextension:efabricator_casing>*8)
    .addItemInput(<threng:big_assembler:4>*8)
    .addItemInput(<astralsorcery:blockaltar:3>*4)
    .addItemInput(<threng:big_assembler:5>*1)
	.addItemOutput(<ecoaeextension:efabricator_parallel_proc_l4>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 2500.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 2500.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗2500mb胶水。")
    .setThreadName("粘合产线")
    .build();
	
//
RecipeBuilder.newBuilder("adherefactory1_6", "adherefactory1",2)
    .addEnergyPerTickInput(40000) 
    .addItemInput(<ecoaeextension:efabricator_casing>*8)
    .addItemInput(<threng:big_assembler:4>*8)
    .addItemInput(<astralsorcery:blockaltar:3>*4)
    .addItemInput(<ecoaeextension:efabricator_parallel_proc_l4>*1)
	.addItemOutput(<ecoaeextension:efabricator_parallel_proc_l6>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 5000.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 5000.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗5000mb胶水。")
    .setThreadName("粘合产线")
    .build();
	
//
RecipeBuilder.newBuilder("adherefactory1_7", "adherefactory1",2)
    .addEnergyPerTickInput(40000) 
    .addItemInput(<ecoaeextension:efabricator_casing>*8)
    .addItemInput(<threng:big_assembler:4>*8)
    .addItemInput(<astralsorcery:blockaltar:3>*4)
    .addItemInput(<ecoaeextension:efabricator_parallel_proc_l6>*1)
	.addItemOutput(<ecoaeextension:efabricator_parallel_proc_l9>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 7500.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 7500.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗7500mb胶水。")
    .setThreadName("粘合产线")
    .build();
	
//
RecipeBuilder.newBuilder("adherefactory1_8", "adherefactory1",2)
    .addEnergyPerTickInput(40000) 
    .addItemInput(<ic2:resource:13>*4)
    .addItemInput(<threng:big_assembler>*2)
    .addItemInput(<threng:big_assembler:1>*2)
	.addItemOutput(<ecoaeextension:efabricator_casing>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 200.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 200.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗200mb胶水。")
    .setThreadName("粘合产线")
    .build();
	
//
RecipeBuilder.newBuilder("adherefactory1_9", "adherefactory1",2)
    .addEnergyPerTickInput(40000) 
    .addItemInput(<contenttweaker:molybdenum_ingot>*6)
    .addItemInput(<moreplates:crystal_matrix_gear>*2)
    .addItemInput(<contenttweaker:latex_plate>*1)
	.addItemOutput(<contenttweaker:crystal_matrix_transmitter>*1)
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
RecipeBuilder.newBuilder("adherefactory1_10", "adherefactory1",2)
    .addEnergyPerTickInput(40000) 
    .addItemInput(<enderio:item_material:6>*32)
    .addItemInput(<galacticraftcore:heavy_plating>*30)
	.addItemOutput(<galacticraftcore:rocket_fins>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 4000.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 4000.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗4000mb胶水。")
    .setThreadName("粘合产线")
    .build();
	
//
RecipeBuilder.newBuilder("adherefactory1_11", "adherefactory1",2)
    .addEnergyPerTickInput(40000) 
    .addItemInput(<enderio:item_material:6>*32)
    .addItemInput(<galacticraftplanets:item_basic_mars:3>*30)
	.addItemOutput(<galacticraftplanets:item_basic_asteroids:2>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 4000.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 4000.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗4000mb胶水。")
    .setThreadName("粘合产线")
    .build();
	
//
RecipeBuilder.newBuilder("adherefactory1_12", "adherefactory1",2)
    .addEnergyPerTickInput(40000) 
    .addItemInput(<enderio:item_material:6>*32)
    .addItemInput(<extraplanets:tier4_items:3>*30)
	.addItemOutput(<extraplanets:tier4_items:2>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 4000.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 4000.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗4000mb胶水。")
    .setThreadName("粘合产线")
    .build();
	
//
RecipeBuilder.newBuilder("adherefactory1_13", "adherefactory1",2)
    .addEnergyPerTickInput(4000) 
    .addItemInput(<enderio:item_material:6>*32)
    .addItemInput(<extraplanets:tier5_items:3>*30)
    .addItemOutput(<extraplanets:tier5_items:2>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 8000.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 8000.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗8000mb胶水。")
    .setThreadName("粘合产线")
    .build();
	
//
RecipeBuilder.newBuilder("adherefactory1_14", "adherefactory1",2)
    .addEnergyPerTickInput(4000) 
    .addItemInput(<enderio:item_material:6>*32)
    .addItemInput(<extraplanets:tier6_items:3>*30)
    .addItemOutput(<extraplanets:tier6_items:2>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 8000.0f) {
            event.setFailed("仓内胶水不足！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 8000.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粘合中...");
    })
    .addRecipeTooltip("粘合产线。")
    .addRecipeTooltip("消耗8000mb胶水。")
    .setThreadName("粘合产线")
    .build();


	
