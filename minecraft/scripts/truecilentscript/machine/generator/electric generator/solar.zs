#priority 5501
#loader crafttweaker reloadable

import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.data.IData;
import crafttweaker.util.Math;
import crafttweaker.world.IBlockPos;
import crafttweaker.oredict.IOreDictEntry;

import mods.modularmachinery.Sync;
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



//火星
RecipeBuilder.newBuilder("wind1", "solarwind",20)
	.addEnergyPerTickOutput(18500000)
//environment
.setDimension([-29])
	.build();

//金星
RecipeBuilder.newBuilder("wind2", "solarwind",20)
	.addEnergyPerTickOutput(24250000)
//environment
.setDimension([-31])
	.build();

//木星
RecipeBuilder.newBuilder("wind3", "solarwind",20)
	.addEnergyPerTickOutput(13500000)
//environment
.setDimension([-15])
	.build();
	
MMEvents.onControllerGUIRender("solarwind", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val data = ctrl.customData;

    var info as string[] = [
        "§b////////// 太阳风发电机 //////////",
        "§a由六级避雷针和太阳风帆组成",
		"§a六级避雷针独立于太阳风帆运作",
		"§a在木星运作途中有概率引雷于避雷针上",
    ];

    event.extraInfo = info;
});

function min(a as int, b as int) as int {
    return a <= b ? a : b;
}

function max(a as int, b as int) as int {
    return a >= b ? a : b;
}