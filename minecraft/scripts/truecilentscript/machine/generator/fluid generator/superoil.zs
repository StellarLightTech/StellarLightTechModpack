#priority 50
#loader crafttweaker reloadable

import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.data.IData;
import crafttweaker.oredict.IOreDictEntry;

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
MachineModifier.setMaxThreads("superoil",0);

//
val OilMineThreadName = "石油钻井平台";
val OilMineThread = FactoryRecipeThread.createCoreThread(OilMineThreadName);
MachineModifier.addCoreThread("superoil", OilMineThread);

//
val OilMadeAThreadName = "矿物石油提取线程A";
val OilMadeAThread = FactoryRecipeThread.createCoreThread(OilMadeAThreadName);
MachineModifier.addCoreThread("superoil", OilMadeAThread);

//
val OilMadeBThreadName = "矿物石油提取线程B";
val OilMadeBThread = FactoryRecipeThread.createCoreThread(OilMadeBThreadName);
MachineModifier.addCoreThread("superoil", OilMadeBThread);

//
val OilMadeXAThreadName = "沥青石油提取线程A";
val OilMadeXAThread = FactoryRecipeThread.createCoreThread(OilMadeXAThreadName);
MachineModifier.addCoreThread("superoil", OilMadeXAThread);

//
val OilMadeXBThreadName = "沥青石油提取线程B";
val OilMadeXBThread = FactoryRecipeThread.createCoreThread(OilMadeXBThreadName);
MachineModifier.addCoreThread("superoil", OilMadeXBThread);

//
MMEvents.onControllerGUIRender("superoil", function(event as ControllerGUIRenderEvent) {
    val info as string[] = [
        "§8<♦><♦><♦> 石油裂解总线 <♦><♦><♦>",
    ];

    event.extraInfo = info;
});

//
RecipeBuilder.newBuilder("superoil1", "superoil",20)
	.addEnergyPerTickInput(80000)
	.addFluidOutput(<liquid:oil>*2500)
        .addRecipeTooltip("由石油钻井平台运行。")
        .setThreadName("石油钻井平台")
        .build();

//
RecipeBuilder.newBuilder("superoil2", "superoil",2)
	.addEnergyPerTickInput(80000)
    .addItemInput(<thermalfoundation:ore_fluid:1>*1)
	.addFluidOutput(<liquid:oil>*1000)
        .addRecipeTooltip("由矿物石油提取线程A运行。")
        .setThreadName("矿物石油提取线程A")
        .build();
		
//
RecipeBuilder.newBuilder("superoil3", "superoil",2)
	.addEnergyPerTickInput(80000)
    .addItemInput(<ore:oreClathrateOilSand>*1)
	.addFluidOutput(<liquid:oil>*1000)
        .addRecipeTooltip("由矿物石油提取线程A运行。")
        .setThreadName("矿物石油提取线程A")
        .build();
	
//
RecipeBuilder.newBuilder("superoil4", "superoil",2)
	.addEnergyPerTickInput(80000)
    .addItemInput(<thermalfoundation:ore_fluid:1>*1)
	.addFluidOutput(<liquid:oil>*1000)
        .addRecipeTooltip("由矿物石油提取线程B运行。")
        .setThreadName("矿物石油提取线程B")
        .build();
		
//
RecipeBuilder.newBuilder("superoil5", "superoil",2)
	.addEnergyPerTickInput(80000)
    .addItemInput(<ore:oreClathrateOilSand>*1)
	.addFluidOutput(<liquid:oil>*1000)
        .addRecipeTooltip("由矿物石油提取线程B运行。")
        .setThreadName("矿物石油提取线程B")
        .build();
		
//
RecipeBuilder.newBuilder("superoil6", "superoil",2)
	.addEnergyPerTickInput(80000)
    .addItemInput(<thermalfoundation:material:892>*1)
	.addFluidOutput(<liquid:oil>*250)
        .addRecipeTooltip("由沥青石油提取线程A运行。")
        .setThreadName("沥青石油提取线程A")
        .build();
		
//
RecipeBuilder.newBuilder("superoil7", "superoil",2)
	.addEnergyPerTickInput(80000)
    .addItemInput(<thermalfoundation:material:892>*1)
	.addFluidOutput(<liquid:oil>*250)
        .addRecipeTooltip("由沥青石油提取线程B运行。")
        .setThreadName("沥青石油提取线程B")
        .build();