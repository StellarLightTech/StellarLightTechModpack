#priority 50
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

//
MachineModifier.setMaxThreads("emeraldmaker",0);

//
val polishCraftingThreadName = "祖母绿打磨机";
val polishCraftingThread = FactoryRecipeThread.createCoreThread(polishCraftingThreadName);
MachineModifier.addCoreThread("emeraldmaker", polishCraftingThread);

//
val filterCraftingThreadName = "祖母绿筛选机";
val filterCraftingThread = FactoryRecipeThread.createCoreThread(filterCraftingThreadName);
MachineModifier.addCoreThread("emeraldmaker", filterCraftingThread);

//
MMEvents.onControllerGUIRender("emeraldmaker", function(event as ControllerGUIRenderEvent) {
    val info as string[] = [
        "§b<♦><♦><♦> 祖母绿生产总线 <♦><♦><♦>",
    ];

    event.extraInfo = info;
});

//
RecipeBuilder.newBuilder("emerald1", "emeraldmaker",3)
	.addEnergyPerTickInput(20000)
	.addItemInput(<minecraft:emerald_ore>*64)
	.addItemOutput(<contenttweaker:emerald_crude>*64)
	.addItemOutput(<minecraft:emerald>*16).setChance(0.4)
	.addItemOutput(<stellarlightresurrection:raw_beryl>*32).setChance(0.5)
	.addItemOutput(<stellarlightresurrection:raw_beryl>*8).setChance(0.3)
        .addRecipeTooltip("由祖母绿筛选机运行。")
        .setThreadName(filterCraftingThreadName)
        .build();

//
RecipeBuilder.newBuilder("emerald2", "emeraldmaker",3)
	.addEnergyPerTickInput(20000)
	.addItemInput(<stellarlightresurrection:raw_beryl>*8)
	.addItemOutput(<stellarlightresurrection:beryl>*8)
	.addFluidInput(<liquid:grinding_fluid>*200)
        .addRecipeTooltip("由祖母绿打磨机运行。")
        .setThreadName(polishCraftingThreadName)
        .build();