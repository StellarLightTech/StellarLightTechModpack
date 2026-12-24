#loader crafttweaker reloadable

import crafttweaker.data.IData;
import crafttweaker.block.IBlock;
import crafttweaker.player.IPlayer;
import crafttweaker.damage.IDamageSource;
import crafttweaker.entity.IEntityMob;
import crafttweaker.entity.IEntity;
import crafttweaker.entity.IEntityLivingBase;
import crafttweaker.world.IWorld;
import crafttweaker.world.IBlockPos;
import mods.ctutils.utils.Math;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.event.IEventCancelable;
import crafttweaker.event.BlockHarvestDropsEvent;

import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.RecipeCheckEvent;
import mods.modularmachinery.FactoryRecipeStartEvent;
import mods.modularmachinery.RecipeModifierBuilder;
import mods.modularmachinery.MMEvents;
import mods.modularmachinery.MachineTickEvent;
import mods.modularmachinery.ControllerGUIRenderEvent;
import mods.modularmachinery.IMachineController;
import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.SmartInterfaceType;
import mods.modularmachinery.FactoryRecipeThread;

import mods.modularmachinery.MachineUpgradeHelper;
import mods.modularmachinery.MachineUpgradeBuilder;

//
MachineModifier.setMaxThreads("airseparationequipment",25);

//
MachineModifier.setMaxThreads("arseparationequipment",25);



