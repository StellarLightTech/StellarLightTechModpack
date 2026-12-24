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
MachineModifier.setMaxThreads("bedrockminer",0);

//
val dustCraftingThreadName = "基岩粉尘收集产线";
val dustCraftingThread = FactoryRecipeThread.createCoreThread(dustCraftingThreadName);
MachineModifier.addCoreThread("bedrockminer", dustCraftingThread);

//
val blockCraftingThreadName = "基岩方块粉碎产线";
val blockCraftingThread = FactoryRecipeThread.createCoreThread(blockCraftingThreadName);
MachineModifier.addCoreThread("bedrockminer", blockCraftingThread);

//
MMEvents.onControllerGUIRender("bedrockminer", function(event as ControllerGUIRenderEvent) {
    val info as string[] = [
        "§7<♦><♦><♦> 基岩生产总线 <♦><♦><♦>",
    ];

    event.extraInfo = info;
});

//
RecipeBuilder.newBuilder("bedrockminer1", "bedrockminer",5)
	.addEnergyPerTickInput(120000)
	.addItemOutput(<enderio:item_material:20>*50)
	.addItemOutput(<enderio:item_material:20>*25).setChance(0.4)
	.addItemOutput(<enderio:item_material:20>*10).setChance(0.4)
        .addRecipeTooltip("基岩粉尘收集产线运行。")
        .setThreadName(dustCraftingThreadName)
        .build();
		
//
MachineUpgradeHelper.registerSupportedItem(<stellarlightresurrection:bedrock_miner>);
MachineUpgradeHelper.registerSupportedItem(<stellarlightresurrection:raw_bedrock_chunk>);


//
RecipeBuilder.newBuilder("bedrockminer2", "bedrockminer",5)
	.addEnergyPerTickInput(200000)
	.addItemOutput(<stellarlightresurrection:raw_bedrock_chunk>*20)
	.addItemOutput(<stellarlightresurrection:raw_bedrock_chunk>*15).setChance(0.8)
	.addItemOutput(<stellarlightresurrection:raw_bedrock_chunk>*10).setChance(0.4)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;

        if (!ctrl.hasMachineUpgrade("bedrock_break")) {
            event.setFailed("缺少升级： §7基岩碎块采集！");
            return;
        }	
	
	    if (!ctrl.hasMachineUpgrade("bedrock_model")) {
            event.setFailed("缺少升级： §7基岩碎块模型参照！");
            return;
        }	
    })
        .addRecipeTooltip("基岩方块破碎产线运行。", "需要升级 §7基岩碎块采集。", "需要升级 §7基岩碎块模型参照。")
        .setThreadName(blockCraftingThreadName)
        .build();

//
MachineUpgradeBuilder.newBuilder("bedrock_break", "§7基岩碎块采集", 1, 1)
    .addDescriptions(
        "§c加入多方块结构：基岩采掘机械使此机器进一步以采掘基岩碎块。",
        "§c升级不可堆叠。"
    )
    .addCompatibleMachines("bedrockminer")
    .buildAndRegister();
	
//
MachineUpgradeBuilder.newBuilder("bedrock_model", "§7基岩碎块模型参照", 1, 1)
    .addDescriptions(
        "§c加入多方块结构：基岩采掘机械使此机器进一步以采掘基岩碎块。",
        "§c升级不可堆叠。"
    )
    .addCompatibleMachines("bedrockminer")
    .buildAndRegister();

//
MachineUpgradeHelper.addFixedUpgrade(<stellarlightresurrection:bedrock_miner>, "bedrock_break");
MachineUpgradeHelper.addFixedUpgrade(<stellarlightresurrection:raw_bedrock_chunk>, "bedrock_model");