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
MachineModifier.setMaxThreads("fluidtrans",60);

//
MMEvents.onControllerGUIRender("fluidtrans", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    var info as string[] = [
        "§d<♦><♦><♦> 流体矿词转换器 <♦><♦><♦>",
        "§f转换流体",
    ];

    event.extraInfo = info;
});

//
RecipeBuilder.newBuilder("fluidtransA1", "fluidtrans",2)
    .addFluidInput(<liquid:liquidethene>*500)
    .addFluidOutput(<liquid:ethene>*500)
    .addRecipeTooltip("乙烯转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransA2", "fluidtrans",2)
    .addFluidInput(<liquid:ethene>*500)
    .addFluidOutput(<liquid:liquidethene>*500)
    .addRecipeTooltip("乙烯转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransB1", "fluidtrans",2)
    .addFluidInput(<liquid:hydrogen>*500)
    .addFluidOutput(<liquid:liquidhydrogen>*500)
    .addRecipeTooltip("氢气转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransB2", "fluidtrans",2)
    .addFluidInput(<liquid:liquidhydrogen>*500)
    .addFluidOutput(<liquid:hydrogen>*500)
    .addRecipeTooltip("氢气转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransC1", "fluidtrans",2)
    .addFluidInput(<liquid:ic2distilled_water>*500)
    .addFluidOutput(<liquid:dist_water>*500)
    .addRecipeTooltip("蒸馏水转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransC2", "fluidtrans",2)
    .addFluidInput(<liquid:dist_water>*500)
    .addFluidOutput(<liquid:ic2distilled_water>*500)
    .addRecipeTooltip("蒸馏水转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransD1", "fluidtrans",2)
    .addFluidInput(<liquid:oxygen>*500)
    .addFluidOutput(<liquid:liquidoxygen>*500)
    .addRecipeTooltip("氧气转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransD2", "fluidtrans",2)
    .addFluidInput(<liquid:liquidoxygen>*500)
    .addFluidOutput(<liquid:oxygen>*500)
    .addRecipeTooltip("氧气转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransE1", "fluidtrans",2)
    .addFluidInput(<liquid:sulfuric_acid>*500)
    .addFluidOutput(<liquid:sulfuricacid>*500)
    .addRecipeTooltip("硫酸转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransE2", "fluidtrans",2)
    .addFluidInput(<liquid:sulfuricacid>*500)
    .addFluidOutput(<liquid:sulphuricacid>*500)
    .addRecipeTooltip("硫酸转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransE3", "fluidtrans",2)
    .addFluidInput(<liquid:sulphuricacid>*500)
    .addFluidOutput(<liquid:sulfuric_acid>*500)
    .addRecipeTooltip("硫酸转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransF1", "fluidtrans",2)
    .addFluidInput(<liquid:liquid_nitrogen>*500)
    .addFluidOutput(<liquid:nitrogen_fluid>*500)
    .addRecipeTooltip("液氮转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransF2", "fluidtrans",2)
    .addFluidInput(<liquid:nitrogen_fluid>*500)
    .addFluidOutput(<liquid:liquid_nitrogen>*500)
    .addRecipeTooltip("液氮转换。")
    .build();
	
//
RecipeBuilder.newBuilder("fluidtransG1", "fluidtrans",2)
    .addFluidInput(<liquid:methane_fluid>*500)
    .addFluidOutput(<liquid:methane>*500)
    .addRecipeTooltip("甲烷转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransG2", "fluidtrans",2)
    .addFluidInput(<liquid:methane>*500)
    .addFluidOutput(<liquid:liquidmethane>*500)
    .addRecipeTooltip("甲烷转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransG3", "fluidtrans",2)
    .addFluidInput(<liquid:liquidmethane>*500)
    .addFluidOutput(<liquid:methane_fluid>*500)
    .addRecipeTooltip("甲烷转换。")
    .build();
	
//
RecipeBuilder.newBuilder("fluidtransH1", "fluidtrans",2)
    .addFluidInput(<liquid:liquidnitrogen>*500)
    .addFluidOutput(<liquid:nitrogen>*500)
    .addRecipeTooltip("氮气转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransH2", "fluidtrans",2)
    .addFluidInput(<liquid:nitrogen>*500)
    .addFluidOutput(<liquid:liquidnitrogen>*500)
    .addRecipeTooltip("氮气转换。")
    .build();
	
//
RecipeBuilder.newBuilder("fluidtransI1", "fluidtrans",2)
    .addFluidInput(<liquid:liquidargon>*500)
    .addFluidOutput(<liquid:argon>*500)
    .addRecipeTooltip("氩气转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransI2", "fluidtrans",2)
    .addFluidInput(<liquid:argon>*500)
    .addFluidOutput(<liquid:liquidargon>*500)
    .addRecipeTooltip("氩气转换。")
    .build();
	
//
RecipeBuilder.newBuilder("fluidtransJ1", "fluidtrans",2)
    .addFluidInput(<liquid:liquidsodium>*500)
    .addFluidOutput(<liquid:sodium>*500)
    .addRecipeTooltip("钠转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransJ2", "fluidtrans",2)
    .addFluidInput(<liquid:sodium>*500)
    .addFluidOutput(<liquid:liquidsodium>*500)
    .addRecipeTooltip("钠转换。")
    .build();
	
//
RecipeBuilder.newBuilder("fluidtransK1", "fluidtrans",2)
    .addFluidInput(<liquid:liquidsulfurtrioxide>*500)
    .addFluidOutput(<liquid:sulfur_trioxide>*500)
    .addRecipeTooltip("三氧化硫转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransK2", "fluidtrans",2)
    .addFluidInput(<liquid:sulfur_trioxide>*500)
    .addFluidOutput(<liquid:liquidsulfurtrioxide>*500)
    .addRecipeTooltip("三氧化硫转换。")
    .build();
	
//
RecipeBuilder.newBuilder("fluidtransL1", "fluidtrans",2)
    .addFluidInput(<liquid:liquidlithium>*500)
    .addFluidOutput(<liquid:lithium>*500)
    .addRecipeTooltip("锂转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransL2", "fluidtrans",2)
    .addFluidInput(<liquid:lithium>*500)
    .addFluidOutput(<liquid:liquidlithium>*500)
    .addRecipeTooltip("锂转换。")
    .build();
	
//
RecipeBuilder.newBuilder("fluidtransM1", "fluidtrans",2)
    .addFluidInput(<liquid:liquiddeuterium>*500)
    .addFluidOutput(<liquid:deuterium>*500)
    .addRecipeTooltip("氘转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransM2", "fluidtrans",2)
    .addFluidInput(<liquid:deuterium>*500)
    .addFluidOutput(<liquid:liquiddeuterium>*500)
    .addRecipeTooltip("氘转换。")
    .build();
	
//
RecipeBuilder.newBuilder("fluidtransN1", "fluidtrans",2)
    .addFluidInput(<liquid:liquidtritium>*500)
    .addFluidOutput(<liquid:tritium>*500)
    .addRecipeTooltip("氚转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransN2", "fluidtrans",2)
    .addFluidInput(<liquid:tritium>*500)
    .addFluidOutput(<liquid:liquidtritium>*500)
    .addRecipeTooltip("氚转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransO1", "fluidtrans",2)
    .addFluidInput(<liquid:sulfur_dioxide>*500)
    .addFluidOutput(<liquid:liquidsulfurdioxide>*500)
    .addRecipeTooltip("二氧化硫转换。")
    .build();

//
RecipeBuilder.newBuilder("fluidtransO2", "fluidtrans",2)
    .addFluidInput(<liquid:liquidsulfurdioxide>*500)
    .addFluidOutput(<liquid:sulfur_dioxide>*500)
    .addRecipeTooltip("二氧化硫转换。")
    .build();