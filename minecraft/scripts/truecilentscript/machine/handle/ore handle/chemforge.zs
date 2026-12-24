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
import mods.modularmachinery.RecipeAdapterBuilder;
 
import crafttweaker.entity.IEntity;
import crafttweaker.entity.IEntityDefinition;

import crafttweaker.block.IBlock;
import crafttweaker.item.IItemDefinition;

import mods.modularmachinery.MachineStructureFormedEvent;
import mods.modularmachinery.MachineController;
import mods.modularmachinery.BlockArrayBuilder;
import mods.modularmachinery.BlockArray;
import mods.modularmachinery.MachineRegistry;
import mods.modularmachinery.MultiBlockModifierReplacement;
import mods.modularmachinery.MachineBuilder;
import mods.modularmachinery.MultiblockModifierBuilder;
import mods.modularmachinery.RecipeEvent;
import mods.modularmachinery.RecipeTickEvent;

//高级
//
RecipeBuilder.newBuilder("raremetalforgeRuPast", "raremetalforge",1)
        .addEnergyPerTickInput(1250000)
        .addItemInput(<contenttweaker:crude_ruthenium_powder>*1)
        .addItemInput(<ore:dustSaltpeter>*10)
	.addFluidInput(<liquid:brine>*1000)
	.addItemOutput(<contenttweaker:sodium_ruthenate_powder>*1)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeRu", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<thermalfoundation:material:1027>*1)
        .addFluidInput(<liquid:ruthenium_slurry>*288)
        .addFluidInput(<liquid:liquidhelium>*50)
	.addItemOutput(<stlpigmod:ruthenium_dust>*1)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeRh", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<thermalfoundation:material:1027>*1)
        .addFluidInput(<liquid:rhodium_slurry>*288)
        .addFluidInput(<liquid:liquidhelium>*50)
	.addItemOutput(<stlpigmod:rhodium_dust>*1)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeRare", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<contenttweaker:magic_rare_earth_powder>*5)
        .addItemInput(<ore:itemSalt>*4)
        .addItemInput(<ore:dustSaltpeter>*6)
        .addFluidInput(<liquid:liquidhelium>*50)
	.addItemOutput(<stlpigmod:tombarthite_ingot>*1)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgePd", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<ic2:crafting:3>*64)
        .addItemInput(<extraplanets:tier5_items:4>*40)
        .addItemInput(<stlpigmod:tiger_ingot>*1)
        .addFluidInput(<liquid:liquidhelium>*5)
	.addItemOutput(<stlpigmod:palladium_alloy>*8)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgePdGrass", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<stlpigmod:palladium_alloy>*2)
        .addItemInput(<appliedenergistics2:quartz_vibrant_glass>*64)
        .addFluidInput(<liquid:liquidhelium>*5)
	.addItemOutput(<stlpigmod:palladium_alloy_glass_fragment>*1)
	.build();




//
RecipeBuilder.newBuilder("raremetalforgeChem1", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<nuclearcraft:compound:6>*6)
        .addItemInput(<nuclearcraft:dust_oxide:3>*3)
        .addItemInput(<contenttweaker:potassium_chlorate>*1)
        .addFluidInput(<liquid:carbondioxide>*500)
	.addItemOutput(<contenttweaker:potassium_permanganate>*3)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeChem2", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<nuclearcraft:compound:6>*6)
        .addItemInput(<nuclearcraft:dust_oxide:3>*3)
        .addItemInput(<contenttweaker:potassium_chlorate>*1)
        .addFluidInput(<liquid:carbon_dioxide>*500)
	.addItemOutput(<contenttweaker:potassium_permanganate>*3)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeChem3", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<aoa3:rosite_ingot>*6)
        .addFluidInput(<liquid:liquidoxygen>*500)
	.addItemOutput(<contenttweaker:antimony_trioxide>*2)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeChem4", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<contenttweaker:antimony_trioxide>*2)
        .addItemInput(<thermalfoundation:material:802>*3)
        .addFluidInput(<liquid:nitrogen_fluid>*50)
	.addItemOutput(<contenttweaker:antimony>*2)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeChem5", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<minecraft:dye:15>*32)
        .addFluidInput(<liquid:nitrogen_fluid>*5)
	.addItemOutput(<contenttweaker:apatite_dust>*32)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeChem6", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<galacticraftplanets:venus:1>*32)
        .addFluidInput(<liquid:nitrogen_fluid>*5)
	.addItemOutput(<stlpigmod:vanadium_venus_ore>*1)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeChem7a", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<ic2:crafting:14>*2)
        .addFluidInput(<liquid:nitrogen_fluid>*5)
        .addFluidInput(<liquid:sulfuric_acid>*1440)
	.addItemOutput(<stlpigmod:synthetic_crude_glassy_carbon>*2)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeChem7b", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<ic2:crafting:14>*2)
        .addFluidInput(<liquid:nitrogen_fluid>*5)
        .addFluidInput(<liquid:sulfuricacid>*1440)
	.addItemOutput(<stlpigmod:synthetic_crude_glassy_carbon>*2)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeChem7c", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<ic2:crafting:14>*2)
        .addFluidInput(<liquid:nitrogen_fluid>*5)
        .addFluidInput(<liquid:sulphuricacid>*1440)
	.addItemOutput(<stlpigmod:synthetic_crude_glassy_carbon>*2)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeChemLa", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<ore:dustSaltpeter>*16)
    .addFluidInput(<liquid:prepared_lanthanum_cerium_flourocarbonate_slurry>*1440)
    .addFluidInput(<liquid:liquidhydrogenchloride>*1440)
    .addFluidInput(<liquid:oxygen>*2880)
	.addFluidInput(<liquid:fluorine>*5760)
	.addItemOutput(<contenttweaker:rare_earth_oxide_dust>*10)
	.addItemOutput(<contenttweaker:cerium_dioxide_dust>*10)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeChemNa2SiF6a", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<minecraft:glowstone_dust>*3)
        .addItemInput(<ic2:dust:13>*2)
        .addFluidInput(<liquid:brine>*600)
        .addFluidInput(<liquid:liquidhydrogenchloride>*450)
	.addItemOutput(<nuclearcraft:compound>*3)
	.addItemOutput(<contenttweaker:sodium_fluorosilicate>*2)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeChemIa", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<harvestcraft:seaweeditem>*1)
        .addItemInput(<ic2:dust:13>*2)
        .addFluidInput(<liquid:sulfuric_acid>*500)
        .addFluidInput(<liquid:ph_liquids>*600)
	.addItemOutput(<extraplanets:iodide_salt>*4)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeChemIb", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<harvestcraft:seaweeditem>*1)
        .addItemInput(<ic2:dust:13>*2)
        .addFluidInput(<liquid:sulfuricacid>*500)
        .addFluidInput(<liquid:ph_liquids>*600)
	.addItemOutput(<extraplanets:iodide_salt>*4)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeChemIc", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<harvestcraft:seaweeditem>*1)
        .addItemInput(<ic2:dust:13>*2)
        .addFluidInput(<liquid:sulphuricacid>*500)
        .addFluidInput(<liquid:ph_liquids>*600)
	.addItemOutput(<extraplanets:iodide_salt>*4)
	.build();
	
//
RecipeBuilder.newBuilder("raremetalforgePtRare", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<thaumcraft:nugget:10>*1)
        .addItemInput(<contenttweaker:magic_platinum_clinker>*3)
        .addItemInput(<contenttweaker:apatite_dust>*4)
        .addFluidInput(<liquid:liquidhelium>*20)
        .addFluidInput(<liquid:astralsorcery.liquidstarlight>*150)
	.addItemOutput(<contenttweaker:magic_rare_earth_powder>*1)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgefinalcat", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<stlpigmod:final_catalyze_ore>*4)
        .addItemInput(<contenttweaker:neverium_dust>*4)
        .addFluidInput(<liquid:oganesson>*500)
        .addFluidInput(<liquid:raw_starmatter>*1500)
	.addItemOutput(<contenttweaker:crude_final_catalyze>*1)
	.build();
	
//
RecipeBuilder.newBuilder("raremetalforgelfw", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<ic2:dust:13>*16)
        .addFluidInput(<liquid:liquidhelium>*5)
        .addFluidInput(<liquid:alumina>*1440)
        .addFluidInput(<liquid:aviation_epoxy_toughened_resin>*576)
	.addItemOutput(<contenttweaker:aviation_structural_adhesive>*1)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgelmoon1", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<stlpigmod:lunasole_floatium_ore>*1)
        .addFluidInput(<liquid:oganesson>*100)
        .addFluidInput(<liquid:lunar_dissolution>*360)
        .addFluidInput(<liquid:nitric_acid>*2880)
	.addItemOutput(<contenttweaker:floatium_crude>*1)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgelmoon2", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<stlpigmod:lunalyte_floatium_ore>*1)
        .addFluidInput(<liquid:oganesson>*100)
        .addFluidInput(<liquid:lunar_dissolution>*360)
        .addFluidInput(<liquid:nitric_acid>*2880)
	.addItemOutput(<contenttweaker:floatium_crude>*1)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeloldstone1", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<aoa3:ancient_rock>*1)
        .addFluidInput(<liquid:liquidhelium>*20)
        .addFluidInput(<liquid:grinding_fluid>*500)
        .addFluidInput(<liquid:nitric_acid>*576)
	.addItemOutput(<contenttweaker:ancient_stone_dust>*4)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeloldstone2", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<environmentaltech:mica>*1)
        .addItemInput(<enderio:item_material:20>*4)
        .addFluidInput(<liquid:liquidhelium>*5)
        .addFluidInput(<liquid:ancient_stone_slurry>*144)
        .addFluidInput(<liquid:phosphoric_acid>*222)
	.addItemOutput(<aoa3:ancient_rock>*1)
	.build();

//
RecipeBuilder.newBuilder("raremetalforgeloldradox", "raremetalforge",1)
        .addEnergyPerTickInput(425000)
        .addItemInput(<aoa3:stranglewood_log>*64)
        .addItemInput(<thermalfoundation:material:1024>*4)
        .addFluidInput(<liquid:liquidhelium>*5)
        .addFluidInput(<liquid:xenoxene>*1000)
	.addItemOutput(<contenttweaker:raw_radox_matter>*4)
	.build();



















//低级
//
RecipeBuilder.newBuilder("lowmetalforgeChem3", "lowmetalforge",5)
        .addEnergyPerTickInput(125000)
        .addItemInput(<aoa3:rosite_ingot>*6)
        .addFluidInput(<liquid:liquidoxygen>*500)
	.addItemOutput(<contenttweaker:antimony_trioxide>*2)
	.build();

//
RecipeBuilder.newBuilder("lowmetalforgeChem4", "lowmetalforge",5)
        .addEnergyPerTickInput(125000)
        .addItemInput(<contenttweaker:antimony_trioxide>*2)
        .addItemInput(<thermalfoundation:material:802>*3)
        .addFluidInput(<liquid:nitrogen_fluid>*50)
	.addItemOutput(<contenttweaker:antimony>*2)
	.build();

//
RecipeBuilder.newBuilder("lowmetalforgeChem5", "lowmetalforge",5)
        .addEnergyPerTickInput(125000)
        .addItemInput(<minecraft:dye:15>*32)
        .addFluidInput(<liquid:nitrogen_fluid>*5)
	.addItemOutput(<contenttweaker:apatite_dust>*32)
	.build();

//
RecipeBuilder.newBuilder("lowmetalforgeChem6", "lowmetalforge",5)
        .addEnergyPerTickInput(125000)
        .addItemInput(<galacticraftplanets:venus:1>*32)
        .addFluidInput(<liquid:nitrogen_fluid>*5)
	.addItemOutput(<stlpigmod:vanadium_venus_ore>*1)
	.build();

//
RecipeBuilder.newBuilder("lowmetalforgeChem7a", "lowmetalforge",5)
        .addEnergyPerTickInput(125000)
        .addItemInput(<ic2:crafting:14>*2)
        .addFluidInput(<liquid:nitrogen_fluid>*5)
        .addFluidInput(<liquid:sulfuric_acid>*1440)
	.addItemOutput(<stlpigmod:synthetic_crude_glassy_carbon>*2)
	.build();

//
RecipeBuilder.newBuilder("lowmetalforgeChem7b", "lowmetalforge",5)
        .addEnergyPerTickInput(125000)
        .addItemInput(<ic2:crafting:14>*2)
        .addFluidInput(<liquid:nitrogen_fluid>*5)
        .addFluidInput(<liquid:sulfuricacid>*1440)
	.addItemOutput(<stlpigmod:synthetic_crude_glassy_carbon>*2)
	.build();

//
RecipeBuilder.newBuilder("lowmetalforgeChem7c", "lowmetalforge",5)
        .addEnergyPerTickInput(125000)
        .addItemInput(<ic2:crafting:14>*2)
        .addFluidInput(<liquid:nitrogen_fluid>*5)
        .addFluidInput(<liquid:sulphuricacid>*1440)
	.addItemOutput(<stlpigmod:synthetic_crude_glassy_carbon>*2)
	.build();