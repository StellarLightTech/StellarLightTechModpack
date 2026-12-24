#priority 5501
#loader crafttweaker reloadable

import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.data.IData;
import crafttweaker.util.Math;
import crafttweaker.world.IBlockPos;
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

import mods.modularmachinery.MachineUpgradeHelper;
import mods.modularmachinery.MachineUpgradeBuilder;



//
MachineUpgradeHelper.registerSupportedItem(<contenttweaker:plugin_a>);
MachineUpgradeHelper.registerSupportedItem(<contenttweaker:plugin_b>);
MachineUpgradeHelper.registerSupportedItem(<contenttweaker:plugin_c>);
MachineUpgradeHelper.registerSupportedItem(<contenttweaker:plugin_d>);
MachineUpgradeHelper.registerSupportedItem(<contenttweaker:plugin_e>);


//
MachineUpgradeBuilder.newBuilder("plugin_a", "§6一层速度升级", 1, 1)
    .addDescriptions(
        "§c加入多方块结构：BioTech系列主机主机开放10倍线程。",
        "§c升级不可堆叠。"
    )
    .addCompatibleMachines("BioCoreToBio")
    .addCompatibleMachines("BioCoreToRF")
    .addCompatibleMachines("miracle_assembly_line")
    .addCompatibleMachines("origin_maker")
    .addCompatibleMachines("void_protein_encoder")
    .addCompatibleMachines("darkholemaker")
    .addCompatibleMachines("radox")
    .addCompatibleMachines("plasmafusion_mk1")
    .addCompatibleMachines("plasmafusion_mk2")
    .addCompatibleMachines("plasmafusion_mk3")
    .addCompatibleMachines("neverium_eye")
    .addCompatibleMachines("nvmaker")
    .addCompatibleMachines("AOA3door")
    .addCompatibleMachines("voiddecode")
    .addCompatibleMachines("aoa3tree")
    .addCompatibleMachines("godalloyforge")
    .addCompatibleMachines("dimensionplasmaforge")
    .addCompatibleMachines("spacetimecooldown")
    .addCompatibleMachines("specialpartmaker")
    .addCompatibleMachines("quarkhandle")
    .addCompatibleMachines("basesingularityminerbio")
    .addCompatibleMachines("mooncelestialaltar")
    .addCompatibleMachines("siriusmelt")
    .addCompatibleMachines("specialquark")
    .addCompatibleMachines("trantower")
    .addCompatibleMachines("quarkbasefusion")
    .addCompatibleMachines("quarkcomputer")
    .addCompatibleMachines("blackmachine")
    .addCompatibleMachines("whitemachine")
    .addCompatibleMachines("sunmachine")
    .addCompatibleMachines("dimensionalloyforge")
    .addCompatibleMachines("voidsignaltower")
    .addCompatibleMachines("cosmicgeneration")
    .addCompatibleMachines("cosmicsingularity")
    .addCompatibleMachines("spacetime_decode")
    .addCompatibleMachines("thirdcosmicfusion")
    .buildAndRegister();
	
//
MachineUpgradeBuilder.newBuilder("plugin_b", "§a二层速度升级", 1, 1)
    .addDescriptions(
        "§c加入多方块结构：BioTech系列主机开放200倍线程。",
        "§c需要更低级别的升级。",
        "§c升级不可堆叠。"
    )
    .addCompatibleMachines("BioCoreToBio")
    .addCompatibleMachines("BioCoreToRF")
    .addCompatibleMachines("miracle_assembly_line")
    .addCompatibleMachines("origin_maker")
    .addCompatibleMachines("void_protein_encoder")
    .addCompatibleMachines("darkholemaker")
    .addCompatibleMachines("radox")
    .addCompatibleMachines("plasmafusion_mk1")
    .addCompatibleMachines("plasmafusion_mk2")
    .addCompatibleMachines("plasmafusion_mk3")
    .addCompatibleMachines("neverium_eye")
    .addCompatibleMachines("nvmaker")
    .addCompatibleMachines("AOA3door")
    .addCompatibleMachines("voiddecode")
    .addCompatibleMachines("aoa3tree")
    .addCompatibleMachines("godalloyforge")
    .addCompatibleMachines("dimensionplasmaforge")
    .addCompatibleMachines("spacetimecooldown")
    .addCompatibleMachines("specialpartmaker")
    .addCompatibleMachines("quarkhandle")
    .addCompatibleMachines("basesingularityminerbio")
    .addCompatibleMachines("mooncelestialaltar")
    .addCompatibleMachines("siriusmelt")
    .addCompatibleMachines("specialquark")
    .addCompatibleMachines("trantower")
    .addCompatibleMachines("quarkbasefusion")
    .addCompatibleMachines("quarkcomputer")
    .addCompatibleMachines("blackmachine")
    .addCompatibleMachines("whitemachine")
    .addCompatibleMachines("sunmachine")
    .addCompatibleMachines("dimensionalloyforge")
    .addCompatibleMachines("voidsignaltower")
    .addCompatibleMachines("cosmicgeneration")
    .addCompatibleMachines("cosmicsingularity")
    .addCompatibleMachines("spacetime_decode")
    .addCompatibleMachines("thirdcosmicfusion")
    .buildAndRegister();

//
MachineUpgradeBuilder.newBuilder("plugin_c", "§b三层速度升级", 1, 1)
    .addDescriptions(
        "§c加入多方块结构：BioTech系列主机开放4000倍线程。",
        "§c需要更低级别的升级。",
        "§c升级不可堆叠。"
    )
    .addCompatibleMachines("BioCoreToBio")
    .addCompatibleMachines("BioCoreToRF")
    .addCompatibleMachines("miracle_assembly_line")
    .addCompatibleMachines("origin_maker")
    .addCompatibleMachines("void_protein_encoder")
    .addCompatibleMachines("darkholemaker")
    .addCompatibleMachines("radox")
    .addCompatibleMachines("plasmafusion_mk1")
    .addCompatibleMachines("plasmafusion_mk2")
    .addCompatibleMachines("plasmafusion_mk3")
    .addCompatibleMachines("neverium_eye")
    .addCompatibleMachines("nvmaker")
    .addCompatibleMachines("AOA3door")
    .addCompatibleMachines("voiddecode")
    .addCompatibleMachines("aoa3tree")
    .addCompatibleMachines("godalloyforge")
    .addCompatibleMachines("dimensionplasmaforge")
    .addCompatibleMachines("spacetimecooldown")
    .addCompatibleMachines("specialpartmaker")
    .addCompatibleMachines("quarkhandle")
    .addCompatibleMachines("basesingularityminerbio")
    .addCompatibleMachines("mooncelestialaltar")
    .addCompatibleMachines("siriusmelt")
    .addCompatibleMachines("specialquark")
    .addCompatibleMachines("trantower")
    .addCompatibleMachines("quarkbasefusion")
    .addCompatibleMachines("quarkcomputer")
    .addCompatibleMachines("blackmachine")
    .addCompatibleMachines("whitemachine")
    .addCompatibleMachines("sunmachine")
    .addCompatibleMachines("dimensionalloyforge")
    .addCompatibleMachines("voidsignaltower")
    .addCompatibleMachines("cosmicgeneration")
    .addCompatibleMachines("cosmicsingularity")
    .addCompatibleMachines("spacetime_decode")
    .addCompatibleMachines("thirdcosmicfusion")
    .buildAndRegister();
	
//
MachineUpgradeBuilder.newBuilder("plugin_d", "§4四层速度升级", 1, 1)
    .addDescriptions(
        "§c加入多方块结构：BioTech系列主机开放80000倍线程。",
        "§c需要更低级别的升级。",
        "§c升级不可堆叠。"
    )
    .addCompatibleMachines("BioCoreToBio")
    .addCompatibleMachines("BioCoreToRF")
    .addCompatibleMachines("miracle_assembly_line")
    .addCompatibleMachines("origin_maker")
    .addCompatibleMachines("plasmafusion_mk2")
    .addCompatibleMachines("plasmafusion_mk3")
    .addCompatibleMachines("neverium_eye")
    .addCompatibleMachines("voiddecode")
    .addCompatibleMachines("dimensionplasmaforge")
    .addCompatibleMachines("specialpartmaker")
    .addCompatibleMachines("quarkhandle")
    .addCompatibleMachines("mooncelestialaltar")
    .addCompatibleMachines("specialquark")
    .addCompatibleMachines("quarkbasefusion")
    .addCompatibleMachines("quarkcomputer")
    .addCompatibleMachines("blackmachine")
    .addCompatibleMachines("whitemachine")
    .addCompatibleMachines("sunmachine")
    .addCompatibleMachines("dimensionalloyforge")
    .addCompatibleMachines("voidsignaltower")
    .addCompatibleMachines("cosmicgeneration")
    .addCompatibleMachines("cosmicsingularity")
    .addCompatibleMachines("spacetime_decode")
    .addCompatibleMachines("thirdcosmicfusion")
    .buildAndRegister();
	
//
MachineUpgradeBuilder.newBuilder("plugin_e", "§8五层速度升级", 1, 1)
    .addDescriptions(
        "§c加入多方块结构：BioTech系列主机开放1600000倍线程。",
        "§c需要更低级别的升级。",
        "§c升级不可堆叠。"
    )
    .addCompatibleMachines("BioCoreToBio")
    .addCompatibleMachines("BioCoreToRF")
    .addCompatibleMachines("miracle_assembly_line")
    .addCompatibleMachines("plasmafusion_mk3")
    .addCompatibleMachines("neverium_eye")
    .addCompatibleMachines("quarkhandle")
    .addCompatibleMachines("quarkbasefusion")
    .addCompatibleMachines("quarkcomputer")
    .addCompatibleMachines("blackmachine")
    .addCompatibleMachines("whitemachine")
    .addCompatibleMachines("sunmachine")
    .addCompatibleMachines("dimensionalloyforge")
    .addCompatibleMachines("voidsignaltower")
    .addCompatibleMachines("spacetime_decode")
    .addCompatibleMachines("thirdcosmicfusion")
    .buildAndRegister();

//
MachineUpgradeHelper.addFixedUpgrade(<contenttweaker:plugin_a>, "plugin_a");
MachineUpgradeHelper.addFixedUpgrade(<contenttweaker:plugin_b>, "plugin_b");
MachineUpgradeHelper.addFixedUpgrade(<contenttweaker:plugin_c>, "plugin_c");
MachineUpgradeHelper.addFixedUpgrade(<contenttweaker:plugin_d>, "plugin_d");
MachineUpgradeHelper.addFixedUpgrade(<contenttweaker:plugin_e>, "plugin_e");
