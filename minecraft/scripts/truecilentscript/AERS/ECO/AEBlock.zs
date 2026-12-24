import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

//
RecipeBuilder.newBuilder("cyanineS4", "cyanine",50)
        .addItemInput(<ic2:resource:12>*8)
        .addItemInput(<appliedenergistics2:material:35>*16)
        .addItemInput(<appliedenergistics2:material:54>*16)
        .addItemInput(<contenttweaker:storage_component_gas_1k>*16)
        .addItemInput(<refinedstorage:storage_part>*16)
        .addItemInput(<astralsorcery:blockritualpedestal>*16)
	.addItemOutput(<ecoaeextension:extendable_digital_storage_subsystem_l4>*1)
//starlight
.addStarlightInput(2500, null)
        .build();

//
RecipeBuilder.newBuilder("cyanineS6", "cyanine",50)
        .addItemInput(<ecoaeextension:extendable_digital_storage_subsystem_l4>*2)
        .addItemInput(<appliedenergistics2:material:35>*16)
        .addItemInput(<appliedenergistics2:material:54>*16)
        .addItemInput(<contenttweaker:storage_component_gas_1k>*16)
        .addItemInput(<refinedstorage:storage_part>*16)
        .addItemInput(<astralsorcery:blockritualpedestal>*32)
	.addItemOutput(<ecoaeextension:extendable_digital_storage_subsystem_l6>*1)
//starlight
.addStarlightInput(5000, null)
        .build();

//
RecipeBuilder.newBuilder("cyanineS9", "cyanine",50)
        .addItemInput(<ecoaeextension:extendable_digital_storage_subsystem_l6>*2)
        .addItemInput(<appliedenergistics2:material:35>*16)
        .addItemInput(<appliedenergistics2:material:54>*16)
        .addItemInput(<contenttweaker:storage_component_gas_1k>*16)
        .addItemInput(<refinedstorage:storage_part>*16)
        .addItemInput(<astralsorcery:blockritualpedestal>*64)
	.addItemOutput(<ecoaeextension:extendable_digital_storage_subsystem_l9>*1)
//starlight
.addStarlightInput(2500, null)
        .build();

//
RecipeBuilder.newBuilder("machinecasingproducerS", "machinecasingproducer",20)
        .addItemInput(<ic2:resource:12>*2)
        .addItemInput(<nuclearcraft:part:12>*2)
	.addItemOutput(<ecoaeextension:estorage_casing>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*220)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducerC", "machinecasingproducer",20)
        .addItemInput(<ic2:resource:12>*2)
        .addItemInput(<enderio:item_material>*2)
	.addItemOutput(<ecoaeextension:ecalculator_casing>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*220)
	.build();

