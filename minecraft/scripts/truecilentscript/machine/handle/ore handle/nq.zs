#priority 55
#loader crafttweaker reloadable

import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.data.IData;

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
MachineUpgradeHelper.registerSupportedItem(<stellarlightresurrection:multi_gem_composite_lens>);

		
//
MachineUpgradeBuilder.newBuilder("nq_break", "§d硅岩去覆盖棱镜", 1, 1)
    .addDescriptions(
        "§c加入多方块结构：硅岩去覆盖台使此机器自动去除硅岩表面的覆盖膜。",
        "§c升级不可堆叠。"
    )
    .addCompatibleMachines("nqdecover")
    .buildAndRegister();




//
RecipeBuilder.newBuilder("nqdecover1", "nqdecover",1)
	.addEnergyPerTickInput(1200000)
	.addItemInput(<stellarlightresurrection:naquadah_ore>*1)
	.addItemOutput(<contenttweaker:naquadah_dust>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;

        if (!ctrl.hasMachineUpgrade("nq_break")) {
            event.setFailed("缺少升级： §d硅岩去覆盖棱镜！");
            return;
        }	
		
    })
        .addRecipeTooltip("需要升级 §d硅岩去覆盖棱镜。")
        .build();
		
//
RecipeBuilder.newBuilder("nqdecover2", "nqdecover",1)
	.addEnergyPerTickInput(1200000)
	.addItemInput(<stellarlightresurrection:enriched_naquadah_ore>*1)
	.addItemOutput(<contenttweaker:enrich_naquadah_dust>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;

        if (!ctrl.hasMachineUpgrade("nq_break")) {
            event.setFailed("缺少升级： §d硅岩去覆盖棱镜！");
            return;
        }	
		
    })
        .addRecipeTooltip("需要升级 §d硅岩去覆盖棱镜。")
        .build();
		
//
MachineUpgradeHelper.addFixedUpgrade(<stellarlightresurrection:multi_gem_composite_lens>, "nq_break");
