#priority 1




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



//
events.onBlockHarvestDrops(function(event as BlockHarvestDropsEvent) {
    if (!event.world.remote) { 
        if (event.drops.length == 0 || event.silkTouch) {
            return; //跳过精准采集
        }
        val block as IBlock = event.block; 
            if (block.definition.id == "contenttweaker:ender_shard_ore" ) { 
            event.drops = [<item:contenttweaker:crude_ender_shard>* Math.ceil(Math.random() * 3) % 100]; // 修改方块掉落物
            } 
			}});