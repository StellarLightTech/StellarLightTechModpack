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
MMEvents.onControllerGUIRender("voidfusion", function(event as ControllerGUIRenderEvent) {
    val info as string[] = [
        "§5<♦><♦><♦> 自动化虚无聚合台 <♦><♦><♦>",
    ];

    event.extraInfo = info;
});


//
RecipeBuilder.newBuilder("voidfusion1", "voidfusion",5)
	.addEnergyPerTickInput(400000)
	.addItemInput(<minecraft:magma>*10)
	.addItemInput(<minecraft:coal:1>*10)
	.addItemOutput(<aoa3:emberium>*10)
        .build();

//
RecipeBuilder.newBuilder("voidfusion2", "voidfusion",5)
	.addEnergyPerTickInput(400000)
	.addItemInput(<aoa3:crystallite>*20)
	.addItemInput(<minecraft:packed_ice>*10)
	.addItemOutput(<aoa3:crystallanium>*10)
        .build();

//
RecipeBuilder.newBuilder("voidfusion3", "voidfusion",5)
	.addEnergyPerTickInput(400000)
	.addItemInput(<aoa3:kinetic_rune>*10)
	.addItemInput(<minecraft:slime>*10)
	.addItemInput(<minecraft:rabbit_foot>*10)
	.addItemOutput(<aoa3:shadonantium>*10)
        .build();

//
RecipeBuilder.newBuilder("voidfusion4", "voidfusion",5)
	.addEnergyPerTickInput(400000)
	.addItemInput(<aoa3:scrap_metal>*10)
	.addItemInput(<minecraft:cactus>*10)
	.addItemInput(<minecraft:bone>*10)
	.addItemInput(<minecraft:glass>*10)
	.addItemOutput(<aoa3:skeletanium>*10)
        .build();
		
//
MachineUpgradeHelper.registerSupportedItem(<contenttweaker:singularity_gravity_controller>);


//
RecipeBuilder.newBuilder("voidfusionextra1", "voidfusion",5)
	.addEnergyPerTickInput(200000000)
	.addItemInput(<mets:diamond_lens>*40)
	.addItemInput(<stlpigmod:super_corrosion_resistance_machine_frame>*4)
	.addItemInput(<contenttweaker:amethyst_wafer>*8)
	.addItemOutput(<stlpigmod:zero_dust_collector_lens>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;

        if (!ctrl.hasMachineUpgrade("void_charge")) {
            event.setFailed("缺少升级： §5虚空重力充能！");
            return;
        }	

    })
        .addRecipeTooltip("需要升级  §5虚空重力充能。")
        .build();

//
RecipeBuilder.newBuilder("voidfusionextra2", "voidfusion",5)
	.addEnergyPerTickInput(200000000)
	.addItemInput(<stlpigmod:super_corrosion_resistance_machine_frame>*16)
	.addItemInput(<stlpigmod:timing_circuit>*1)
	.addItemOutput(<stlpigmod:zero_dust_collector_core>*8)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;

        if (!ctrl.hasMachineUpgrade("void_charge")) {
            event.setFailed("缺少升级： §5虚空重力充能！");
            return;
        }	

    })
        .addRecipeTooltip("需要升级  §5虚空重力充能。")
        .build();

//
RecipeBuilder.newBuilder("voidfusionextra3", "voidfusion",5)
	.addEnergyPerTickInput(200000000)
	.addItemInput(<stlpigmod:super_corrosion_resistance_machine_frame>*8)
	.addItemOutput(<stlpigmod:zero_dust_condensor>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;

        if (!ctrl.hasMachineUpgrade("void_charge")) {
            event.setFailed("缺少升级： §5虚空重力充能！");
            return;
        }	

    })
        .addRecipeTooltip("需要升级  §5虚空重力充能。")
        .build();
		
//
RecipeBuilder.newBuilder("voidfusionextra4", "voidfusion",5)
	.addEnergyPerTickInput(200000000)
	.addItemInput(<aoa3:carved_rune_power>*64)
	.addItemInput(<aoa3:carved_rune_power>*64)
	.addItemInput(<stlpigmod:hyperspace_connector_housing>*4)
	.addItemInput(<contenttweaker:lead_condensed_star_capacitor>*1)
	.addItemOutput(<aoa3:carved_rune_space>*8)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;

        if (!ctrl.hasMachineUpgrade("void_charge")) {
            event.setFailed("缺少升级： §5虚空重力充能！");
            return;
        }	

    })
        .addRecipeTooltip("需要升级  §5虚空重力充能。")
        .build();
		
//
RecipeBuilder.newBuilder("voidfusionextra5", "voidfusion",5)
	.addEnergyPerTickInput(200000000)
	.addItemInput(<aoa3:carved_rune_space>*40)
	.addItemInput(<contenttweaker:hyper_transit_metal_nugget>*64)
	.addItemInput(<contenttweaker:hyper_transit_metal_nugget>*64)
	.addItemInput(<contenttweaker:neverium_dust>*64)
	.addItemOutput(<aoa3:carved_rune_travel>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;

        if (!ctrl.hasMachineUpgrade("void_charge")) {
            event.setFailed("缺少升级： §5虚空重力充能！");
            return;
        }	

    })
        .addRecipeTooltip("需要升级  §5虚空重力充能。")
        .build();

//
RecipeBuilder.newBuilder("voidfusionextra6", "voidfusion",5)
	.addEnergyPerTickInput(200000000)
	.addItemInput(<aoa3:carved_rune_space>*4)
	.addItemInput(<stlpigmod:marrow_steel>*1)
	.addItemOutput(<aoa3:carved_rune_empowering>*2)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;

        if (!ctrl.hasMachineUpgrade("void_charge")) {
            event.setFailed("缺少升级： §5虚空重力充能！");
            return;
        }	

    })
        .addRecipeTooltip("需要升级  §5虚空重力充能。")
        .build();
		
//
RecipeBuilder.newBuilder("voidfusionextra7", "voidfusion",5)
	.addEnergyPerTickInput(200000000)
	.addItemInput(<contenttweaker:acrylic_plate>*4)
	.addItemInput(<enderio:item_capacitor_melodic>*2)
	.addItemInput(<thermalexpansion:augment:513>*1)
	.addItemInput(<contenttweaker:antiproton>*32)
	.addItemOutput(<contenttweaker:lichtenberg_ingot>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;

        if (!ctrl.hasMachineUpgrade("void_charge")) {
            event.setFailed("缺少升级： §5虚空重力充能！");
            return;
        }	

    })
        .addRecipeTooltip("需要升级  §5虚空重力充能。")
        .build();

//
RecipeBuilder.newBuilder("voidfusionextra8", "voidfusion",5)
	.addEnergyPerTickInput(200000000)
	.addItemInput(<contenttweaker:colorful_prism>*12)
	.addItemInput(<contenttweaker:prismarine_steel>*2)
	.addItemOutput(<stlpigmod:crude_chromatic_glass_gem>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;

        if (!ctrl.hasMachineUpgrade("void_charge")) {
            event.setFailed("缺少升级： §5虚空重力充能！");
            return;
        }	

    })
        .addRecipeTooltip("需要升级  §5虚空重力充能。")
        .build();
		
//
RecipeBuilder.newBuilder("voidfusionextra9", "voidfusion",5)
	.addEnergyPerTickInput(200000000)
	.addItemInput(<stlpigmod:condensed_singularity>*8)
	.addItemInput(<contenttweaker:magnetohydrodynamically_constrained_starmatter_ingot>*2)
	.addItemOutput(<stlpigmod:voidhush_singularity>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;

        if (!ctrl.hasMachineUpgrade("void_charge")) {
            event.setFailed("缺少升级： §5虚空重力充能！");
            return;
        }	

    })
        .addRecipeTooltip("需要升级  §5虚空重力充能。")
        .build();
		
//
RecipeBuilder.newBuilder("voidfusionextra10", "voidfusion",5)
	.addEnergyPerTickInput(200000000)
	.addItemInput(<stlpigmod:condensed_singularity>*1)
	.addItemInput(<contenttweaker:eternity_ingot>*1)
	.addItemOutput(<stlpigmod:voidhush_singularity>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;

        if (!ctrl.hasMachineUpgrade("void_charge")) {
            event.setFailed("缺少升级： §5虚空重力充能！");
            return;
        }	

    })
        .addRecipeTooltip("需要升级  §5虚空重力充能。")
        .build();

//
MachineUpgradeBuilder.newBuilder("void_charge", "§5虚空重力充能", 1, 1)
    .addDescriptions(
        "§c加入多方块结构：自动化虚无聚合台使此机器获得更多配方。",
        "§c升级不可堆叠。"
    )
    .addCompatibleMachines("voidfusion")
    .buildAndRegister();
	

//
MachineUpgradeHelper.addFixedUpgrade(<contenttweaker:singularity_gravity_controller>, "void_charge");