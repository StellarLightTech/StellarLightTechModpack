#priority 550
#loader crafttweaker reloadable

import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

//
RecipeBuilder.newBuilder("cyanine20", "cyanine",50)
        .addItemInput(<astralsorcery:itemcraftingcomponent:3>*3)
        .addItemInput(<astralsorcery:blockinfusedwood:4>*2)
        .addItemInput(<minecraft:gold_ingot>*1
)
        .addItemInput(<astralsorcery:blockmarble:6>*2
)
        .addItemInput(<astralsorcery:itemcraftingcomponent>*2
)
	.addItemOutput(<astralsorcery:blocklens>.withTag({astralsorcery: {crystalProperties: {collectiveCapability: 100, size: 900, fract: 0, purity: 100, sizeOverride: -1}}})*2
)
//starlight
.addStarlightInput(300, null)
        .build();

//
RecipeBuilder.newBuilder("cyanine21", "cyanine",50)
        .addItemInput(<astralsorcery:itemcraftingcomponent:3>*2)
        .addItemInput(<astralsorcery:itemcraftingcomponent:2>*4)
        .addItemInput(<astralsorcery:itemcraftingcomponent:1>*1
)
        .addItemInput(<astralsorcery:blockmarble:6>*2
)
        .addItemInput(<astralsorcery:itemusabledust>*2
)
        .addItemInput(<minecraft:dye>*1
)
	.addItemOutput(<astralsorcery:blockcelestialgateway>*1
)
//starlight
.addStarlightInput(700, null)
        .build();

//
RecipeBuilder.newBuilder("cyanine22", "cyanine",50)
        .addItemInput(<astralsorcery:itemcraftingcomponent:2>*2)
        .addItemInput(<astralsorcery:itemusabledust>*4)
        .addItemInput(<enderio:item_material:50>*1
)
        .addItemInput(<minecraft:feather>*1)
        .addItemInput(<astralsorcery:itemcraftingcomponent:5>*1)
	.addItemOutput(<astralsorcery:itemknowledgeshare>.withTag({astralsorcery: {creativeKnowledge: 1 as byte}})*1
)
//starlight
.addStarlightInput(2000, null)
        .build();

//
RecipeBuilder.newBuilder("cyanine23", "cyanine",50)
        .addItemInput(<astralsorcery:itemcraftingcomponent:2>*2)
        .addItemInput(<astralsorcery:itemusabledust>*2)
        .addItemInput(<astralsorcery:itemcraftingcomponent>*4
)
        .addItemInput(<astralsorcery:blockmarble:6>*4)
        .addItemInput(<minecraft:nether_star>*1)
        .addFluidInput(
<liquid:astralsorcery.liquidstarlight>*750)
	.addItemOutput(<astralsorcery:itemshiftingstar>.withTag({astralsorcery: {}})*10
)
//starlight
.addStarlightInput(5000, null)
        .build();

//
RecipeBuilder.newBuilder("cyanine24", "cyanine",50)
        .addItemInput(<minecraft:paper>*4)
        .addItemInput(<astralsorcery:itemcraftingcomponent>*1)
	.addItemOutput(<astralsorcery:itemcraftingcomponent:5>*1
)
//starlight
.addStarlightInput(120, null)
        .build();

//
RecipeBuilder.newBuilder("cyanine25", "cyanine",50)
        .addItemInput(<minecraft:glowstone>*4)
        .addItemInput(<astralsorcery:itemcraftingcomponent>*1)
	.addItemOutput(<astralsorcery:itemusabledust>*16)
//starlight
.addStarlightInput(120, null)
        .build();

//
RecipeBuilder.newBuilder("cyanine26", "cyanine",50)
        .addItemInput(<minecraft:coal_block>*4)
        .addItemInput(<astralsorcery:itemcraftingcomponent>*1)
	.addItemOutput(<astralsorcery:itemusabledust:1>*16)
//starlight
.addStarlightInput(120, null)
        .build();

//
RecipeBuilder.newBuilder("cyanine27", "cyanine",50)
        .addItemInput(<minecraft:gold_nugget>*2)
        .addItemInput(<astralsorcery:blockmarble:6>*1)
        .addItemInput(<astralsorcery:itemcraftingcomponent:3>*1)
        .addItemInput(<astralsorcery:blockinfusedwood:5>*1)
	.addItemOutput(<astralsorcery:blockattunementrelay>*4)
//starlight
.addStarlightInput(120, null)
        .build();

//
RecipeBuilder.newBuilder("cyanine28", "cyanine",50)
        .addItemInput(<minecraft:bucket>*1)
        .addItemInput(<astralsorcery:blockmarbleslab>*3)
        .addFluidInput(
<liquid:astralsorcery.liquidstarlight>*100)
	.addItemOutput(<astralsorcery:blockwell>*1
)
//starlight
.addStarlightInput(20, null)
        .build();

//
RecipeBuilder.newBuilder("cyanine29", "cyanine",50)
        .addItemInput(<minecraft:glass>*4)
        .addItemInput(<astralsorcery:itemcraftingcomponent>*1)
	.addItemOutput(<astralsorcery:itemcraftingcomponent:3>*16)
//starlight
.addStarlightInput(120, null)
        .build();

//
RecipeBuilder.newBuilder("cyanine30", "cyanine",50)
        .addItemInput(<astralsorcery:blockmarble:6>*4)
        .addItemInput(<astralsorcery:itemcraftingcomponent>*2)
        .addItemInput(<astralsorcery:itemusabledust>*2)
        .addItemInput(<minecraft:stone_stairs>*1)
	.addItemOutput(<astralsorcery:blockworldilluminator>*4)
//starlight
.addStarlightInput(250, null)
        .build();

//
RecipeBuilder.newBuilder("cyanine14", "cyanine",50)
        .addItemInput(<minecraft:blaze_powder>*8
)
        .addItemInput(<astralsorcery:itemcraftingcomponent>*2)
        .addItemInput(<astralsorcery:itemcraftingcomponent:3>*1
)
	.addItemOutput(<astralsorcery:itemcoloredlens>*1
)
//starlight
.addStarlightInput(500, null)
        .build();

//
RecipeBuilder.newBuilder("cyanine15", "cyanine",50)
        .addItemInput(<minecraft:diamond>*1
)
        .addItemInput(<minecraft:gold_ingot>*2)
        .addItemInput(<astralsorcery:itemcraftingcomponent>*2)
        .addItemInput(<minecraft:iron_pickaxe>*1
)
        .addItemInput(<astralsorcery:itemcraftingcomponent:3>*1
)
	.addItemOutput(<astralsorcery:itemcoloredlens:1>*1
)
//starlight
.addStarlightInput(500, null)
        .build();

//
RecipeBuilder.newBuilder("cyanine16", "cyanine",50)
        .addItemInput(<minecraft:diamond>*1
)
        .addItemInput(<minecraft:flint>*2)
        .addItemInput(<astralsorcery:itemcraftingcomponent>*2)
        .addItemInput(<minecraft:iron_ingot>*2
)
        .addItemInput(<astralsorcery:itemcraftingcomponent:3>*1
)
	.addItemOutput(<astralsorcery:itemcoloredlens:3>*1
)
//starlight
.addStarlightInput(500, null)
        .build();

//
RecipeBuilder.newBuilder("cyanine17", "cyanine",50)
        .addItemInput(<minecraft:reeds>*2
)
        .addItemInput(<minecraft:carrot>*2)
        .addItemInput(<astralsorcery:itemcraftingcomponent>*5)
        .addItemInput(<astralsorcery:itemcraftingcomponent:3>*1
)
        .addItemInput(<minecraft:wheat_seeds>*2)
	.addItemOutput(<astralsorcery:itemcoloredlens:2>*1
)
//starlight
.addStarlightInput(500, null)
        .build();

//
RecipeBuilder.newBuilder("cyanine18", "cyanine",50)
        .addItemInput(<astralsorcery:itemcraftingcomponent:2>*2
)
        .addItemInput(<minecraft:diamond>*1)
        .addItemInput(<astralsorcery:itemcraftingcomponent>*2)
        .addItemInput(<minecraft:ghast_tear>*1
)
        .addItemInput(<astralsorcery:itemcraftingcomponent:3>*1
)
	.addItemOutput(<astralsorcery:itemcoloredlens:4>*1
)
//starlight
.addStarlightInput(500, null)
        .build();

//
RecipeBuilder.newBuilder("cyanine7", "cyanine",50)
        .addItemInput(<astralsorcery:itemcraftingcomponent:4>*2)
        .addItemInput(<astralsorcery:itemcraftingcomponent:2>*4)
        .addItemInput(<astralsorcery:itemcraftingcomponent:3>*2)
        .addItemInput(<minecraft:dye:5>*2)
        .addItemInput(<astralsorcery:itemusabledust>*2)
	.addItemOutput(<astralsorcery:itemcoloredlens:6>*1
)
//starlight
.addStarlightInput(2400, null)
	.build();

//
RecipeBuilder.newBuilder("cyanine19", "cyanine",50)
        .addItemInput(<minecraft:piston>*2
)
        .addItemInput(<minecraft:glowstone_dust>*4)
        .addItemInput(<astralsorcery:itemcraftingcomponent>*2)
        .addItemInput(<astralsorcery:itemcraftingcomponent:3>*1
)
	.addItemOutput(<astralsorcery:itemcoloredlens:5>*1
)
//starlight
.addStarlightInput(500, null)
        .build();
		
//
RecipeBuilder.newBuilder("cyanine0", "cyanine",50)
        .addItemInput(<astralsorcery:itemcraftingcomponent:2>*3)
        .addItemInput(<astralsorcery:itemcraftingcomponent:4>*4)
        .addItemInput(<minecraft:gold_ingot>*4)
        .addItemInput(<astralsorcery:blockinfusedwood>*6)
        .addItemInput(<astralsorcery:blockblackmarble>*3)
	.addItemOutput(<astralsorcery:blockbore>*1
)
//starlight
.addStarlightInput(2000, null)
	.build();

//
RecipeBuilder.newBuilder("cyanine1", "cyanine",50)
        .addItemInput(<astralsorcery:itemcraftingcomponent:4>*2)
        .addItemInput(<astralsorcery:itemcraftingcomponent>*5)
        .addItemInput(<minecraft:gold_ingot>*4)
        .addItemInput(<minecraft:bucket>*2)
        .addItemInput(<astralsorcery:blockblackmarble>*1)
	.addItemOutput(<astralsorcery:blockchalice>*1
)
//starlight
.addStarlightInput(1000, null)
	.build();

//
RecipeBuilder.newBuilder("cyanine2", "cyanine",50)
        .addItemInput(<astralsorcery:itemcraftingcomponent:2>*5)
        .addItemInput(<astralsorcery:itemcraftingcomponent:4>*4)
        .addItemInput(<astralsorcery:itemcraftingcomponent:1>*1)
        .addItemInput(<astralsorcery:itemusabledust>*4)
        .addItemInput(<minecraft:feather>*1)
        .addItemInput(<minecraft:ender_pearl>*4)
        .addFluidInput(
<liquid:astralsorcery.liquidstarlight>*500)
	.addItemOutput(<astralsorcery:itemcape>*1
)
//starlight
.addStarlightInput(800, null)
	.build();


//
RecipeBuilder.newBuilder("cyanine3", "cyanine",50)
        .addItemInput(<minecraft:gold_ingot>*2)
        .addItemInput(<minecraft:glass_pane>*4)
        .addItemInput(<astralsorcery:blockmarble:6>*4)
        .addItemInput(<astralsorcery:blockinfusedwood:1>*2)
        .addItemInput(<astralsorcery:itemcraftingcomponent:4>*2)
        .addItemInput(<astralsorcery:itemcraftingcomponent:2>*2)
        .addFluidInput(
<liquid:astralsorcery.liquidstarlight>*500)
	.addItemOutput(<astralsorcery:blockprism>.withTag({astralsorcery: {crystalProperties: {collectiveCapability: 100, size: 900, fract: 0, purity: 100, sizeOverride: -1}}})*1
)
//starlight
.addStarlightInput(1200, null)
	.build();

//
RecipeBuilder.newBuilder("cyanine4", "cyanine",50)
        .addItemInput(<astralsorcery:blockmarble:6>*5)
        .addItemInput(<astralsorcery:blockinfusedwood:2>*4)
        .addItemInput(<astralsorcery:itemcraftingcomponent:4>*2)
        .addItemInput(<astralsorcery:itemcraftingcomponent:1>*2)
        .addItemInput(<minecraft:dye:10>*2)
	.addItemOutput(<astralsorcery:blockmapdrawingtable>*1
)
//starlight
.addStarlightInput(2500, null)
	.build();

//
RecipeBuilder.newBuilder("cyanine5", "cyanine",50)
        .addItemInput(<astralsorcery:itemshiftingstar>*1)
        .addItemInput(<minecraft:ender_eye>*1)
        .addItemInput(<astralsorcery:itemcraftingcomponent:2>*6)
        .addItemInput(<minecraft:gold_ingot>*2)
        .addItemInput(<minecraft:string>*1)
	.addItemOutput(<astralsorcery:itemenchantmentamulet>*1
)
//starlight
.addStarlightInput(1000, null)
	.build();


//
RecipeBuilder.newBuilder("cyanine6", "cyanine",50)
        .addItemInput(<astralsorcery:itemcraftingcomponent:3>*2)
        .addItemInput(<astralsorcery:itemcraftingcomponent:2>*4)
        .addItemInput(<astralsorcery:itemcoloredlens>*1)
        .addItemInput(<astralsorcery:itemcraftingcomponent:4>*4)
	.addItemOutput(<astralsorcery:iteminfusedglass>*1
)
//starlight
.addStarlightInput(2400, null)
	.build();


//
RecipeBuilder.newBuilder("cyanine8", "cyanine",50)
        .addItemInput(<astralsorcery:itemcraftingcomponent:3>*2)
        .addItemInput(<minecraft:gold_nugget>*4)
        .addItemInput(<minecraft:gold_ingot>*1)
        .addItemInput(<minecraft:glass_pane>*4)
        .addItemInput(<astralsorcery:itemcraftingcomponent:4>*1)
        .addItemInput(<astralsorcery:itemcraftingcomponent:2>*1)
	.addItemOutput(<astralsorcery:blockrituallink>*2
)
//starlight
.addStarlightInput(1000, null)
	.build();

//
RecipeBuilder.newBuilder("cyanine9", "cyanine",50)
        .addItemInput(<minecraft:gold_ingot>*2)
        .addItemInput(<astralsorcery:itemcraftingcomponent>*2)
        .addItemInput(<astralsorcery:itemcraftingcomponent:1>*1)
        .addItemInput(<astralsorcery:blockmarble:5>*2)
        .addItemInput(<astralsorcery:blockmarble:4>*2)
        .addItemInput(<astralsorcery:blockmarble:6>*1)
        .addItemInput(<astralsorcery:blockmarble:2>*6)
        .addFluidInput(
<liquid:astralsorcery.liquidstarlight>*500)
	.addItemOutput(<astralsorcery:blockstarlightinfuser>*1
)
//starlight
.addStarlightInput(1200, null)
	.build();

//
RecipeBuilder.newBuilder("cyanine14", "cyanine",50)
        .addItemInput(<minecraft:blaze_powder>*8
)
        .addItemInput(<astralsorcery:itemcraftingcomponent>*2)
        .addItemInput(<astralsorcery:itemcraftingcomponent:3>*1
)
	.addItemOutput(<astralsorcery:itemenchantmentamulet>*1
)
//starlight
.addStarlightInput(500, null)
        .build();



//
RecipeBuilder.newBuilder("cyanine200", "cyanine",50)
        .addItemInput(<minecraft:gold_ingot>*2)
        .addItemInput(<astralsorcery:blockmarble:4>*2)
        .addItemInput(<astralsorcery:blockmarble:6>*3)
        .addItemInput(<astralsorcery:blockmarble:2>*4)
        .addItemInput(<minecraft:diamond>*1)
        .addFluidInput(
<liquid:astralsorcery.liquidstarlight>*500)
	.addItemOutput(<astralsorcery:blockritualpedestal>*1
)
//starlight
.addStarlightInput(1200, null)
	.build();


//
RecipeBuilder.newBuilder("cyaninetran1", "cyanine",1)
        .addItemInput(<minecraft:magma>*1)
        .addItemInput(<astralsorcery:blocklens>*1).setChance(0.0)
	.addItemOutput(<minecraft:obsidian>*1
)
//starlight
.addStarlightInput(500, null)
	.build();

//
RecipeBuilder.newBuilder("cyaninetran2", "cyanine",1)
        .addItemInput(<minecraft:sand>*1)
        .addItemInput(<astralsorcery:blocklens>*1).setChance(0.0)
	.addItemOutput(<minecraft:clay>*1
)
//starlight
.addStarlightInput(500, null)
	.build();

//
RecipeBuilder.newBuilder("cyaninetran3", "cyanine",1)
        .addItemInput(<minecraft:diamond_ore>*1)
        .addItemInput(<astralsorcery:blocklens>*1).setChance(0.0)
	.addItemOutput(<minecraft:emerald_ore>*1
)
//starlight
.addStarlightInput(500, null)
	.build();

//
RecipeBuilder.newBuilder("cyaninetran4", "cyanine",1)
        .addItemInput(<minecraft:nether_wart_block>*1)
        .addItemInput(<astralsorcery:blocklens>*1).setChance(0.0)
	.addItemOutput(<minecraft:soul_sand>*1
)
//starlight
.addStarlightInput(500, null)
	.build();

//
RecipeBuilder.newBuilder("cyaninetran5", "cyanine",1)
        .addItemInput(<minecraft:sea_lantern>*1)
        .addItemInput(<astralsorcery:blocklens>*1).setChance(0.0)
	.addItemOutput(<minecraft:lapis_block>*1
)
//starlight
.addStarlightInput(500, null)
	.build();

//
RecipeBuilder.newBuilder("cyaninetran6", "cyanine",1)
        .addItemInput(<minecraft:sandstone>*1)
        .addItemInput(<astralsorcery:blocklens>*1).setChance(0.0)
	.addItemOutput(<minecraft:end_stone>*1
)
//starlight
.addStarlightInput(500, null)
	.build();

//
RecipeBuilder.newBuilder("cyaninetran7", "cyanine",1)
        .addItemInput(<minecraft:netherrack>*1)
        .addItemInput(<astralsorcery:blocklens>*1).setChance(0.0)
	.addItemOutput(<minecraft:nether_brick>*1
)
//starlight
.addStarlightInput(500, null)
	.build();

//
RecipeBuilder.newBuilder("cyaninetran8", "cyanine",1)
        .addItemInput(<minecraft:iron_ore>*1)
        .addItemInput(<astralsorcery:blocklens>*1).setChance(0.0)
	.addItemOutput(<astralsorcery:blockcustomore:1>*1
)
//starlight
.addStarlightInput(500, null)
	.build();

//
RecipeBuilder.newBuilder("cyaninetran9", "cyanine",1)
        .addItemInput(<minecraft:pumpkin>*1)
        .addItemInput(<astralsorcery:blocklens>*1).setChance(0.0)
	.addItemOutput(<minecraft:cake>*1
)
//starlight
.addStarlightInput(500, null)
	.build();

//
RecipeBuilder.newBuilder("cyaninetran10", "cyanine",1)
        .addItemInput(<minecraft:stone>*1)
        .addItemInput(<astralsorcery:blocklens>*1).setChance(0.0)
	.addItemOutput(<botania:livingrock>*1
)
//starlight
.addStarlightInput(500, null)
	.build();

//
RecipeBuilder.newBuilder("cyaninetran11", "cyanine",1)
        .addItemInput(<botania:livingrock>*1)
        .addItemInput(<astralsorcery:blocklens>*1).setChance(0.0)
	.addItemOutput(<botania:altar>*1
)
//starlight
.addStarlightInput(500, null)
	.build();

//
RecipeBuilder.newBuilder("cyanine10", "cyanine",50)
        .addItemInput(<astralsorcery:itemenchantmentamulet>*1
)
        .addFluidInput(
<liquid:astralsorcery.liquidstarlight>*100)
	.addItemOutput(<astralsorcery:itemenchantmentamulet>*1
)
//starlight
.addStarlightInput(3200, null)
//environment
.setMoonPhase([2])
	.build();


//
RecipeBuilder.newBuilder("cyanine11", "cyanine",50)
        .addItemInput(<astralsorcery:itemenchantmentamulet>*1
)
        .addFluidInput(
<liquid:astralsorcery.liquidstarlight>*100)
	.addItemOutput(<astralsorcery:itemenchantmentamulet>*1
)
//starlight
.addStarlightInput(3200, null)
//environment
.setMoonPhase([3])
	.build();


//
RecipeBuilder.newBuilder("cyanine12", "cyanine",50)
        .addItemInput(<astralsorcery:itemenchantmentamulet>*1
)
        .addFluidInput(
<liquid:astralsorcery.liquidstarlight>*100)
	.addItemOutput(<astralsorcery:itemenchantmentamulet>*1
)
//starlight
.addStarlightInput(3200, null)
//environment
.setMoonPhase([4])
	.build();

//
RecipeBuilder.newBuilder("cyanine13", "cyanine",50)
        .addItemInput(<astralsorcery:itemenchantmentamulet>*1
)
        .addFluidInput(
<liquid:astralsorcery.liquidstarlight>*100)
	.addItemOutput(<astralsorcery:itemenchantmentamulet>*1
)
//starlight
.addStarlightInput(3200, null)
//environment
.setMoonPhase([5])
	.build();

//
RecipeBuilder.newBuilder("cyanine_entity_core", "cyanine",200)
        .addItemInput(<botania:spawnermover>*1)
        .addItemInput(<draconicevolution:mob_soul>.withTag({EntityName: "minecraft:zombie"})*1)
        .addItemInput(<draconicevolution:mob_soul>.withTag({EntityName: "minecraft:skeleton"})*1)
        .addItemInput(<draconicevolution:mob_soul>.withTag({EntityName: "minecraft:creeper"})*1)
        .addItemInput(<draconicevolution:mob_soul>.withTag({EntityName: "minecraft:spider"})*1)
        .addItemInput(<draconicevolution:mob_soul>.withTag({EntityName: "minecraft:enderman"})*1)
        .addItemInput(<draconicevolution:mob_soul>.withTag({EntityName: "minecraft:wither_skeleton"})*1)
        .addItemInput(<draconicevolution:mob_soul>.withTag({EntityName: "minecraft:guardian"})*1)
        .addItemInput(<draconicevolution:mob_soul>.withTag({EntityName: "minecraft:witch"})*1)
        .addItemInput(<mets:living_circuit>*1)
        .addItemInput(<mets:te:37>*1)
	.addFluidInput(<liquid:astralsorcery.liquidstarlight>*2000)
	.addItemOutput(<contenttweaker:entity_core>*1)
//starlight
	.addStarlightInput(5000, null)
	.build();

RecipeBuilder.newBuilder("cyanine_four_ele_miner", "cyanine",1200)
        .addItemInput(<contenttweaker:four_ele_dust>*16)
        .addItemInput(<environmentaltech:void_ore_miner_cont_3>*1)
	.addFluidInput(<liquid:astralsorcery.liquidstarlight>*1000)
	.addItemOutput(<contenttweaker:controller_four_ele_miner>*1)
//starlight
	.addStarlightInput(5000, "astralsorcery.constellation.mineralis")
	.build();

RecipeBuilder.newBuilder("cyanine_p", "cyanine",15)
        .addItemInput(<minecraft:dye:15>*32)
	.addFluidInput(<liquid:astralsorcery.liquidstarlight>*500)
	.addItemOutput(<contenttweaker:apatite_dust>*8)
//starlight
	.addStarlightInput(7000, "astralsorcery.constellation.mineralis")
	.build();
	
//
RecipeBuilder.newBuilder("cyaninestar", "cyanine",500)
        .addItemInput(<nuclearcraft:salt_fission_wall>*4)
        .addItemInput(<nuclearcraft:part:3>*8)
        .addItemInput(<mets:super_circuit>*2)
        .addFluidInput(
<liquid:astralsorcery.liquidstarlight>*1000)
	.addItemOutput(<nuclearcraft:salt_fission_controller>*1
)
//starlight
.addStarlightInput(8000, "astralsorcery.constellation.horologium")
// environment
.setMoonPhase([4])
	.build();

//
RecipeBuilder.newBuilder("cyaninestar1", "cyanine",20)
        .addItemInput(<environmentaltech:solar_cont_2>*1)
        .addItemInput(<environmentaltech:kyronite_crystal>*20)
        .addFluidInput(
<liquid:astralsorcery.liquidstarlight>*500)
	.addItemOutput(<environmentaltech:solar_cont_3>*1
)
//starlight
.addStarlightInput(200,null)
// environment
.setMoonPhase([5])
.setTime(13000, 22000) 
	.build();

//
RecipeBuilder.newBuilder("cyaninestar2", "cyanine",20)
        .addItemInput(<ic2:cable:3>.withTag({type: 3 as byte, insulation: 0 as byte})*3)
        .addItemInput(<ic2:crafting:15>*6)
        .addItemInput(<mets:niobium_titanium_plate>*10)
        .addFluidInput(
<liquid:astralsorcery.liquidstarlight>*250)
	.addItemOutput(<mets:geomagnetic_pedestal>*4
)
//starlight
.addStarlightInput(5000, "astralsorcery.constellation.evorsio")
// environment
.setMoonPhase([5])
.build();



//
RecipeBuilder.newBuilder("cyaninepool1", "cyanine",1)
        .addItemInput(<botania:pool:2>*1)
	.addItemOutput(<botania:pool>*1
)
//starlight
.addStarlightInput(2200, null)
	.build();
	
//
RecipeBuilder.newBuilder("cyaninepool2", "cyanine",1)
        .addItemInput(<botanicadds:pool_dreaming>*1)
	.addItemOutput(<botania:pool2>*1
)
//starlight
.addStarlightInput(8000, null)
	.build();

//
RecipeBuilder.newBuilder("cyaninestaraltar1", "cyanine",10)
        .addItemInput(<minecraft:crafting_table>*1)
	.addItemOutput(<astralsorcery:blockaltar:1>*1
)
//starlight
.addStarlightInput(2000, null)
	.build();

//
RecipeBuilder.newBuilder("cyaninestaraltar2", "cyanine",10)
        .addItemInput(<astralsorcery:blockaltar:1>*1)
	.addItemOutput(<astralsorcery:blockaltar:2>*1
)
//starlight
.addStarlightInput(4000, null)
	.build();

//
RecipeBuilder.newBuilder("cyaninestaraltar3", "cyanine",10)
        .addItemInput(<astralsorcery:blockaltar:2>*1)
	.addItemOutput(<astralsorcery:blockaltar:3>*1
)
//starlight
.addStarlightInput(8000, null)
	.build();

//
RecipeBuilder.newBuilder("cyaninestarplate", "cyanine",250)
        .addItemInput(<contenttweaker:starlightmachineshell>*48)
        .addItemInput(<contenttweaker:sapphire_wafer>*25)
        .addItemInput(<contenttweaker:amethyst_wafer>*2)
        .addFluidInput(
<liquid:astralsorcery.liquidstarlight>*1000)
	.addItemOutput(<contenttweaker:stellarium_collect_plate>*6
)
//starlight
.addStarlightInput(5000, "astralsorcery.constellation.horologium")
	.build();
	
//
RecipeBuilder.newBuilder("cyaninecoilout", "cyanine",50)
        .addItemInput(<draconicevolution:draconium_ingot>*48)
        .addItemInput(<mekanism:controlcircuit:3>*4)
        .addItemInput(<draconicevolution:crystal_binder>*1)
        .addFluidInput(
<liquid:astralsorcery.liquidstarlight>*1000)
	.addItemOutput(<contenttweaker:coil_out>*1
)
//starlight
.addStarlightInput(2000, "astralsorcery.constellation.horologium")
	.build();

//
RecipeBuilder.newBuilder("cyanineblackholemachine", "cyanine",5)
        .addItemInput(<modularmachinery:blockcontroller>*1)
	.addItemOutput(<contenttweaker:black_hole_force_probe>*1
)
//starlight
.addStarlightInput(2000, null)
	.build();
	
//
RecipeBuilder.newBuilder("cyaninevenus", "cyanine",5)
        .addItemInput(<galacticraftplanets:venus:1>*64)
        .addItemInput(<astralsorcery:blocklens>*1).setChance(0.0)
	.addItemOutput(<stlpigmod:vanadium_venus_ore>*1
)
//starlight
.addStarlightInput(12000, null)
	.build();