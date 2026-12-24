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



//
MachineModifier.setMaxThreads("dragonrecipe",0);

//
val RingInputThreadName = "注入装置装配器";
val RingInputThread = FactoryRecipeThread.createCoreThread(RingInputThreadName);
MachineModifier.addCoreThread("dragonrecipe", RingInputThread);

//
val DimCraftingThreadName = "龙系聚合";
val DimCraftingThread = FactoryRecipeThread.createCoreThread(DimCraftingThreadName);
MachineModifier.addCoreThread("dragonrecipe", DimCraftingThread);



MMEvents.onControllerGUIRender("dragonrecipe", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
    val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();

    val coilName = isNull(map["coilName"]) ? "无" : map["coilName"].asString();

    var info as string[] = [
        "§6<♦><♦><♦> 龙之物质聚合仓 <♦><♦><♦>",
        "§f安装聚合装置后可进行维更高等级的合成",
        "§9安装状态：§b" + remainHasRing + "§3(0.0代表未安装聚合装置，1.0代表已安装聚合装置)",
        "§9已装聚合装置：§b" + coilName + "§3（聚合等级：" + RingTAmount +"）",
    ];

    if (remainHasRing < 1.0f) { 
        info += "§c 当前未安装聚合装置！";
    } 

    event.extraInfo = info;
});
		
//
function registerCoilRecipe(recipeIdSuffix as string, coilItem as IItemStack, coilTemp as float, coilName as string) {
    RecipeBuilder.newBuilder("dragonrecipering_" + recipeIdSuffix, "dragonrecipe",100)
        .addItemInput(coilItem *1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();

            if (remainHasRing > 0.9f) {
                event.setFailed("已安装聚合装置，无法再投入聚合装置材料！"); 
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

            map["HasRingAmount"] = newHasRing;
            map["RingTAmount"] = newRingT;
            map["coilName"] = coilNameStr;
            ctrl.customData = data; 
        })

        .addRecipeTooltip("注入装置装配器运行。")
        .addRecipeTooltip("仅未注入装置时可运作。")
        .addRecipeTooltip("安装" + coilName + "，聚合等级：" + coilTemp)
		.setThreadName("注入装置装配器")
        .build();
}
	
    
// ===================== 注册聚合装置 =====================
registerCoilRecipe("001", <draconicevolution:crafting_injector>, 1.0f, "基础注入装置");
registerCoilRecipe("002", <draconicevolution:crafting_injector:1>, 2.0f, "飞龙注入装置");
registerCoilRecipe("003", <draconicevolution:crafting_injector:2>, 3.0f, "神龙注入装置");
registerCoilRecipe("004", <draconicevolution:crafting_injector:3>, 4.0f, "混沌注入装置");
registerCoilRecipe("005", <draconicevolution:crafting_injector:4>, 5.0f, "青龙注入装置");
registerCoilRecipe("006", <draconicevolution:crafting_injector:5>, 6.0f, "丛林注入装置");
// ===================== 核心合成 =====================
//
RecipeBuilder.newBuilder("dragonrecipe_core_1", "dragonrecipe", 10) 
    .addEnergyPerTickInput(500) 
    .addItemInput(<minecraft:iron_block> * 2)
	.addItemInput(<minecraft:emerald> * 4)
	.addItemInput(<draconicevolution:draconium_block> * 2)
    .addItemOutput(<draconicevolution:draconic_core> * 1)
    .setThreadName("龙系聚合") 
    .addRecipeTooltip("龙系聚合运行。")
    .build();
	
//
RecipeBuilder.newBuilder("dragonrecipe_core_2", "dragonrecipe", 10) 
    .addEnergyPerTickInput(70000) 
    .addItemInput(<contenttweaker:stellarium_dust> * 2)
	.addItemInput(<contenttweaker:ender_shard> * 16)
	.addItemInput(<draconicevolution:draconium_block> * 8)
	.addItemInput(<minecraft:end_crystal> * 4)
    .addItemOutput(<draconicevolution:wyvern_core> * 1)
    .setThreadName("龙系聚合") 
    .addRecipeTooltip("龙系聚合运行。")
    .build();

//
RecipeBuilder.newBuilder("dragonrecipe_core_3", "dragonrecipe", 10) 
    .addEnergyPerTickInput(2000000) 
    .addItemInput(<draconicevolution:dragon_heart> * 2)
	.addItemInput(<contenttweaker:true_draconic_block> * 12)
	.addItemInput(<draconicevolution:draconium_block> * 8)
	.addItemInput(<enderio:block_alloy:1> * 16)
    .addItemOutput(<draconicevolution:awakened_core> * 1)
    .setThreadName("龙系聚合") 
    .addRecipeTooltip("龙系聚合运行。")
    .build();

//
RecipeBuilder.newBuilder("dragonrecipe_core_4", "dragonrecipe", 10) 
    .addEnergyPerTickInput(10000000) 
    .addItemInput(<draconicadditions:chaos_heart> * 1)
	.addItemInput(<draconicevolution:chaos_shard> * 4)
	.addItemInput(<avaritia:singularity:6> * 2)
	.addItemInput(<avaritia:resource:4> * 20)
    .addItemOutput(<draconicevolution:chaotic_core> * 1)
    .setThreadName("龙系聚合") 
    .addRecipeTooltip("龙系聚合运行。")
    .build();
	
// ===================== 反应堆合成 =====================

// ===================== 核心 =====================

//
RecipeBuilder.newBuilder("dragonrecipe_fusion_1a", "dragonrecipe", 20) 
    .addEnergyPerTickInput(500) 
    .addItemInput(<draconicevolution:draconic_core> * 4)
    .addItemInput(<draconicevolution:energy_pylon> * 20)
    .addItemOutput(<stellarlightresurrection:reactor_core> * 1)
	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装注入装置，无法合成！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 1.0f) {
            event.setFailed("注入装置等级不足（当前注入装置等级：" + RingTAmount + "，所需聚合等级：1）！");
            return;
        }
		

    })
    .setThreadName("龙系聚合")
    .addRecipeTooltip("龙系聚合运行。")
    .addRecipeTooltip("最小所需聚合等级： 1。")
    .build();

//
RecipeBuilder.newBuilder("dragonrecipe_fusion_2a", "dragonrecipe", 20) 
    .addEnergyPerTickInput(70000) 
    .addItemInput(<draconicevolution:wyvern_core> * 4)
    .addItemInput(<draconicevolution:energy_pylon> * 20)
    .addItemOutput(<stellarlightresurrection:reactor_core:1> * 1)
	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装注入装置，无法合成！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 2.0f) {
            event.setFailed("注入装置等级不足（当前注入装置等级：" + RingTAmount + "，所需聚合等级：2）！");
            return;
        }
		

    })
    .setThreadName("龙系聚合")
    .addRecipeTooltip("龙系聚合运行。")
    .addRecipeTooltip("最小所需聚合等级： 2。")
    .build();
	
//
RecipeBuilder.newBuilder("dragonrecipe_fusion_3a", "dragonrecipe", 20) 
    .addEnergyPerTickInput(2000000) 
    .addItemInput(<draconicevolution:awakened_core> * 4)
    .addItemInput(<draconicevolution:energy_pylon> * 20)
    .addItemOutput(<draconicevolution:reactor_core> * 1)
	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装注入装置，无法合成！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 3.0f) {
            event.setFailed("注入装置等级不足（当前注入装置等级：" + RingTAmount + "，所需聚合等级：3）！");
            return;
        }
		

    })
    .setThreadName("龙系聚合")
    .addRecipeTooltip("龙系聚合运行。")
    .addRecipeTooltip("最小所需聚合等级：3。")
    .build();

//
RecipeBuilder.newBuilder("dragonrecipe_fusion_4a", "dragonrecipe", 20) 
    .addEnergyPerTickInput(10000000) 
    .addItemInput(<draconicevolution:chaotic_core> * 4)
    .addItemInput(<draconicevolution:energy_pylon> * 20)
    .addItemOutput(<stellarlightresurrection:reactor_core:2> * 1)
	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装注入装置，无法合成！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 4.0f) {
            event.setFailed("注入装置等级不足（当前注入装置等级：" + RingTAmount + "，所需聚合等级：4）！");
            return;
        }
		

    })
    .setThreadName("龙系聚合")
    .addRecipeTooltip("龙系聚合运行。")
    .addRecipeTooltip("最小所需聚合等级：4。")
    .build();
	
// ===================== 稳定器 =====================

//
RecipeBuilder.newBuilder("dragonrecipe_fusion_1b", "dragonrecipe", 20) 
    .addEnergyPerTickInput(500) 
    .addItemInput(<draconicevolution:draconic_core> * 2)
    .addItemInput(<draconicevolution:particle_generator:2> * 8)
    .addItemOutput(<stellarlightresurrection:reactor_component> * 1)
	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装注入装置，无法合成！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 1.0f) {
            event.setFailed("注入装置等级不足（当前注入装置等级：" + RingTAmount + "，所需聚合等级：1）！");
            return;
        }
		

    })
    .setThreadName("龙系聚合")
    .addRecipeTooltip("龙系聚合运行。")
    .addRecipeTooltip("最小所需聚合等级： 1。")
    .build();

//
RecipeBuilder.newBuilder("dragonrecipe_fusion_2b", "dragonrecipe", 20) 
    .addEnergyPerTickInput(70000) 
    .addItemInput(<draconicevolution:wyvern_core> * 2)
    .addItemInput(<draconicevolution:particle_generator:2> * 8)
    .addItemOutput(<stellarlightresurrection:reactor_component:2> * 1)
	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装注入装置，无法合成！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 2.0f) {
            event.setFailed("注入装置等级不足（当前注入装置等级：" + RingTAmount + "，所需聚合等级：2）！");
            return;
        }
		

    })
    .setThreadName("龙系聚合")
    .addRecipeTooltip("龙系聚合运行。")
    .addRecipeTooltip("最小所需聚合等级： 2。")
    .build();
	
//
RecipeBuilder.newBuilder("dragonrecipe_fusion_3b", "dragonrecipe", 20) 
    .addEnergyPerTickInput(2000000) 
    .addItemInput(<draconicevolution:awakened_core> * 2)
    .addItemInput(<draconicevolution:reactor_part> * 8)
    .addItemOutput(<draconicevolution:reactor_component> * 1)
	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装注入装置，无法合成！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 3.0f) {
            event.setFailed("注入装置等级不足（当前注入装置等级：" + RingTAmount + "，所需聚合等级：3）！");
            return;
        }
		

    })
    .setThreadName("龙系聚合")
    .addRecipeTooltip("龙系聚合运行。")
    .addRecipeTooltip("最小所需聚合等级：3。")
    .build();

//
RecipeBuilder.newBuilder("dragonrecipe_fusion_4b", "dragonrecipe", 20) 
    .addEnergyPerTickInput(10000000) 
    .addItemInput(<draconicevolution:chaotic_core> * 2)
    .addItemInput(<draconicevolution:reactor_part> * 8)
    .addItemOutput(<stellarlightresurrection:reactor_component:4> * 1)
	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装注入装置，无法合成！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 4.0f) {
            event.setFailed("注入装置等级不足（当前注入装置等级：" + RingTAmount + "，所需聚合等级：4）！");
            return;
        }
		

    })
    .setThreadName("龙系聚合")
    .addRecipeTooltip("龙系聚合运行。")
    .addRecipeTooltip("最小所需聚合等级：4。")
    .build();
	
// ===================== 注入 =====================

//
RecipeBuilder.newBuilder("dragonrecipe_fusion_1c", "dragonrecipe", 20) 
    .addEnergyPerTickInput(500) 
    .addItemInput(<draconicevolution:draconic_core> * 2)
    .addItemInput(<ic2:crafting:2> * 8)
    .addItemOutput(<stellarlightresurrection:reactor_component:1> * 1)
	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装注入装置，无法合成！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 1.0f) {
            event.setFailed("注入装置等级不足（当前注入装置等级：" + RingTAmount + "，所需聚合等级：1）！");
            return;
        }
		

    })
    .setThreadName("龙系聚合")
    .addRecipeTooltip("龙系聚合运行。")
    .addRecipeTooltip("最小所需聚合等级： 1。")
    .build();

//
RecipeBuilder.newBuilder("dragonrecipe_fusion_2c", "dragonrecipe", 20) 
    .addEnergyPerTickInput(70000) 
    .addItemInput(<draconicevolution:wyvern_core> * 2)
    .addItemInput(<mets:super_circuit> * 8)
    .addItemOutput(<stellarlightresurrection:reactor_component:3> * 1)
	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装注入装置，无法合成！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 2.0f) {
            event.setFailed("注入装置等级不足（当前注入装置等级：" + RingTAmount + "，所需聚合等级：2）！");
            return;
        }
		

    })
    .setThreadName("龙系聚合")
    .addRecipeTooltip("龙系聚合运行。")
    .addRecipeTooltip("最小所需聚合等级： 2。")
    .build();
	
//
RecipeBuilder.newBuilder("dragonrecipe_fusion_3c", "dragonrecipe", 20) 
    .addEnergyPerTickInput(2000000) 
    .addItemInput(<draconicevolution:awakened_core> * 2)
    .addItemInput(<stlpigmod:singularity_circuit> * 2)
    .addItemOutput(<draconicevolution:reactor_component:1> * 1)
	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装注入装置，无法合成！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 3.0f) {
            event.setFailed("注入装置等级不足（当前注入装置等级：" + RingTAmount + "，所需聚合等级：3）！");
            return;
        }
		

    })
    .setThreadName("龙系聚合")
    .addRecipeTooltip("龙系聚合运行。")
    .addRecipeTooltip("最小所需聚合等级：3。")
    .build();

//
RecipeBuilder.newBuilder("dragonrecipe_fusion_4c", "dragonrecipe", 20) 
    .addEnergyPerTickInput(10000000) 
    .addItemInput(<draconicevolution:chaotic_core> * 2)
    .addItemInput(<stlpigmod:singularity_circuit_group> * 2)
    .addItemOutput(<stellarlightresurrection:reactor_component:5> * 1)
	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装注入装置，无法合成！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 4.0f) {
            event.setFailed("注入装置等级不足（当前注入装置等级：" + RingTAmount + "，所需聚合等级：4）！");
            return;
        }
		

    })
    .setThreadName("龙系聚合")
    .addRecipeTooltip("龙系聚合运行。")
    .addRecipeTooltip("最小所需聚合等级：4。")
    .build();
	
// ===================== 注入装置 =====================

//
RecipeBuilder.newBuilder("dragonrecipe_in_0", "dragonrecipe", 10) 
    .addEnergyPerTickInput(500) 
    .addItemInput(<minecraft:iron_block> * 4)
	.addItemInput(<minecraft:lapis_block> * 4)
	.addItemInput(<avaritia:extreme_crafting_table> * 4)
    .addItemOutput(<draconicevolution:crafting_injector> * 1)
    .setThreadName("龙系聚合") 
    .addRecipeTooltip("龙系聚合运行。")
    .build();
	
//
RecipeBuilder.newBuilder("dragonrecipe_in_1", "dragonrecipe", 20) 
    .addEnergyPerTickInput(70000) 
    .addItemInput(<aoa3:sapphire_block> * 4)
	.addItemInput(<thermalfoundation:storage_alloy:7> * 4)
	.addItemInput(<avaritia:extreme_crafting_table> * 4)
	.addItemInput(<draconicevolution:energy_crystal:8> * 4)
    .addItemInput(<ic2:crafting:1> * 1)
    .addItemOutput(<draconicevolution:crafting_injector:1> * 1)

    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装注入装置，无法合成！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 1.0f) {
            event.setFailed("注入装置等级不足（当前注入装置等级：" + RingTAmount + "，所需聚合等级：1）！");
            return;
        }
		

    })
    .setThreadName("龙系聚合")
    .addRecipeTooltip("龙系聚合运行。")
    .addRecipeTooltip("最小所需聚合等级： 1。")
    .build();

//
RecipeBuilder.newBuilder("dragonrecipe_in_2", "dragonrecipe", 20) 
    .addEnergyPerTickInput(2000000) 
    .addItemInput(<stlpigmod:tiger_block> * 4)
	.addItemInput(<enderio:block_infinity> * 4)
	.addItemInput(<avaritia:extreme_crafting_table> * 4)
	.addItemInput(<draconicevolution:energy_crystal:8> * 4)
    .addItemInput(<mets:super_circuit> * 1)
    .addItemOutput(<draconicevolution:crafting_injector:2> * 1)
	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装注入装置，无法合成！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 2.0f) {
            event.setFailed("注入装置等级不足（当前注入装置等级：" + RingTAmount + "，所需聚合等级：2）！");
            return;
        }
		

    })
    .setThreadName("龙系聚合")
    .addRecipeTooltip("龙系聚合运行。")
    .addRecipeTooltip("最小所需聚合等级： 2。")
    .build();
	
//
RecipeBuilder.newBuilder("dragonrecipe_in_3", "dragonrecipe", 20) 
    .addEnergyPerTickInput(10000000) 
    .addItemInput(<draconicevolution:chaos_shard> * 4)
	.addItemInput(<contenttweaker:rainbow_metal> * 4)
	.addItemInput(<avaritia:extreme_crafting_table> * 4)
	.addItemInput(<draconicevolution:energy_crystal:8> * 4)
    .addItemInput(<stlpigmod:singularity_circuit> * 1)
    .addItemOutput(<draconicevolution:crafting_injector:3> * 1)
	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装注入装置，无法合成！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 3.0f) {
            event.setFailed("注入装置等级不足（当前注入装置等级：" + RingTAmount + "，所需聚合等级：3）！");
            return;
        }
		

    })
    .setThreadName("龙系聚合")
    .addRecipeTooltip("龙系聚合运行。")
    .addRecipeTooltip("最小所需聚合等级：3。")
    .build();

//
RecipeBuilder.newBuilder("dragonrecipe_in_4", "dragonrecipe", 20) 
    .addEnergyPerTickInput(600000000) 
    .addItemInput(<contenttweaker:tennessine_block> * 4)
	.addItemInput(<contenttweaker:rainbow_metal_super_block> * 4)
	.addItemInput(<avaritia:extreme_crafting_table> * 4)
	.addItemInput(<draconicevolution:energy_crystal:8> * 4)
    .addItemInput(<stlpigmod:decay_circuit> * 1)
    .addItemOutput(<draconicevolution:crafting_injector:4> * 1)
	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装注入装置，无法合成！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 4.0f) {
            event.setFailed("注入装置等级不足（当前注入装置等级：" + RingTAmount + "，所需聚合等级：4）！");
            return;
        }
		

    })
    .setThreadName("龙系聚合")
    .addRecipeTooltip("龙系聚合运行。")
    .addRecipeTooltip("最小所需聚合等级：4。")
    .build();
	
//
RecipeBuilder.newBuilder("dragonrecipe_in_5", "dragonrecipe", 20) 
    .addEnergyPerTickInput(2100000000) 
    .addItemInput(<stlpigmod:dual_realm_wood> * 4)
	.addItemInput(<stlpigmod:spore_carbon> * 4)
	.addItemInput(<avaritia:extreme_crafting_table> * 4)
	.addItemInput(<draconicevolution:energy_crystal:8> * 4)
    .addItemInput(<stlpigmod:bio_circuit> * 1)
    .addItemOutput(<draconicevolution:crafting_injector:5> * 1)
	
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装注入装置，无法合成！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 5.0f) {
            event.setFailed("注入装置等级不足（当前注入装置等级：" + RingTAmount + "，所需聚合等级：5）！");
            return;
        }
		

    })
    .setThreadName("龙系聚合")
    .addRecipeTooltip("龙系聚合运行。")
    .addRecipeTooltip("最小所需聚合等级：5。")
    .build();
