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





//
MachineModifier.setMaxThreads("high_energy_particle_collider",0);

//
val MainInputThreadName = "粒子对撞轨道";
val MainInputThread = FactoryRecipeThread.createCoreThread(MainInputThreadName);
MachineModifier.addCoreThread("high_energy_particle_collider", MainInputThread);

//
val TypeThreadName = "模式控制线程";
val TypeThread = FactoryRecipeThread.createCoreThread(TypeThreadName);
MachineModifier.addCoreThread("high_energy_particle_collider", TypeThread);

//
val BioInThreadName = "能源输入主线";
val BioInThread = FactoryRecipeThread.createCoreThread(BioInThreadName);
MachineModifier.addCoreThread("high_energy_particle_collider", BioInThread);

//
val BioOutThreadName = "能源排出线程";
val BioOutThread = FactoryRecipeThread.createCoreThread(BioOutThreadName);
MachineModifier.addCoreThread("high_energy_particle_collider", BioOutThread);






MMEvents.onControllerGUIRender("high_energy_particle_collider", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
	val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
    val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();

    val MainName = isNull(map["MainName"]) ? "无" : map["MainName"].asString();

    var info as string[] = [
        "§6<♦><♦><♦> 高能粒子对撞机 <♦><♦><♦>",
        "§f输入配方物品后能量达到指定范围才可运行",
        "§f低于指定范围会自下往上亮起一盏红石信号",
        "§f高于指定范围会自下往上亮起两盏红石信号",
        "§2//////// §aBioTech§2 ////////",
        "§2转换状态：§a" + remainType + "§3(0.0代表关闭，1.0代表输出)",		
        "§2当前数据：§a" + remainBio + "bio§3/3000.0bio", // 补全单位，更规范
        "§2//////// §aBioTech§2 ////////",
    ];

    event.extraInfo = info;
});
		
	
// ===================== 输出输入调控 ====================

RecipeBuilder.newBuilder("high_energy_particle_colliderType1", "high_energy_particle_collider",1)
    .addItemInput(<contenttweaker:one>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();


        if (remainType > 0.9f) {
            event.setFailed("已为输出状态！"); 
            return;
        }
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
        
        val newType = "1.0f";
		
        map["TypeAmount"] = newType;
        ctrl.customData = data;
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("数据模式更换中...");
	})
	
    .addRecipeTooltip("模式控制线程运行。")
    .addRecipeTooltip("输入1信号变成输出模式。")
    .setThreadName("模式控制线程")
    .build();
	
RecipeBuilder.newBuilder("high_energy_particle_colliderType0", "high_energy_particle_collider",1)
    .addItemInput(<contenttweaker:zero>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();


        if (remainType < 1.0f) {
            event.setFailed("已为输入状态！"); 
            return;
        }
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
        
        val newType = "0.0f";
		
        map["TypeAmount"] = newType;
        ctrl.customData = data;
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("数据模式更换中...");
	})
	
    .addRecipeTooltip("模式控制线程运行。")
    .addRecipeTooltip("输入0信号变成输入模式。")
    .setThreadName("模式控制线程")
    .build();
	
// ===================== 输出配方 ====================

RecipeBuilder.newBuilder("high_energy_particle_colliderOut", "high_energy_particle_collider",5)
    .addFluidOutput(<liquid:stlpig_bio>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();


        if (remainType < 1.0f) {
            event.setFailed("请更换为输出状态！"); 
            return;
        }

        if (remainBio < 1.0f) {
            event.setFailed("Bio不足！"); 
            return;
		}
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 1.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data;
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("信号转换中...");
	})
	
    .addRecipeTooltip("能源排出线程。")
    .addRecipeTooltip("将内置的Bio排出为神经信号。")
    .setThreadName("能源排出线程")
    .build();
	
// ===================== 输入配方 ====================
RecipeBuilder.newBuilder("high_energy_particle_colliderIn", "high_energy_particle_collider",1)
    .addFluidInput(<liquid:stlpig_bio>*1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();

        if (remainType > 0.9f) {
            event.setFailed("请更换为输入状态！"); 
            return;
        }
		
        if (remainBio >= 3000.0f) {
            event.setFailed("Bio已满！"); 
            return;
        }
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.min(remainBio + 1.0f, 3000.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data;
		
    })
	
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("能源转换中...");
	})
	
    .addRecipeTooltip("能源输入主线运行。")
    .addRecipeTooltip("将神经信号输入为内置Bio。")
    .setThreadName("能源输入主线")
    .build();
	
	
// ===================== 粒子对撞配方 ====================

// ===================== 质子系列 ====================

//
RecipeBuilder.newBuilder("high_energy_particle_collider_1", "high_energy_particle_collider",10)
    .addFluidInput(<liquid:liquidhydrogen>*10000)
    .addItemInput(<stlpigmod:br_alloy>*10)
    .addItemOutput(<contenttweaker:proton>*256)
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
	
		if (remainBio < 170.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
   		 val world = ctrl.world;
   		 val pos = ctrl.pos;
   		 val lightapos = pos.up(5); 
   		 val lightbpos = pos.up(7); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightapos); 
       		    world.setBlockState(<blockstate:minecraft:glass>, lightbpos); 
   		 });
		 
    	event.preventProgressing("Bio不足！"); 

		
		} else if (remainBio > 190.0f) {


  		  val ctrl = event.controller;
   		  val data = ctrl.customData;
   		  val map = data.asMap();
   		  val world = ctrl.world;
   		  val pos = ctrl.pos;
   		  val lightapos = pos.up(5); 
   		  val lightbpos = pos.up(7); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightbpos); 
   		 });
		 
  		  event.preventProgressing("Bio过多！"); 
	

		} else {

  		  val ctrl = event.controller;
  		  val data = ctrl.customData;
  		  val map = data.asMap();
  		  val world = ctrl.world;
  		  val pos = ctrl.pos;
  		  val lightapos = pos.up(5); 
  		  val lightbpos = pos.up(7); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:glass>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:glass>, lightbpos); 
   		 });
		 

   		 }
		
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 15.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data;
		
    })
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粒子对撞中...");
	})
	
    .addRecipeTooltip("粒子对撞轨道运行。")
    .addRecipeTooltip("在180±10Bio的能量场下发生对撞产生质子。")
    .addRecipeTooltip("小于能量范围会自下往上亮起一盏红石信号。")
    .addRecipeTooltip("大于能量范围会自下往上亮起两盏红石信号。")
    .addRecipeTooltip("配方运行成功会降低15.0Bio能量场。")
    .setThreadName("粒子对撞轨道")
    .build();
	
	
//
RecipeBuilder.newBuilder("high_energy_particle_collider_1_anti", "high_energy_particle_collider",10)
    .addFluidInput(<liquid:liquidhydrogen>*15000)
	.addFluidInput(<liquid:helium>*7000)
    .addItemInput(<mets:niobium_titanium_ingot>*10)
    .addItemOutput(<contenttweaker:antiproton>*256)
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
	
		if (remainBio < 810.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
   		 val world = ctrl.world;
   		 val pos = ctrl.pos;
   		 val lightapos = pos.up(5); 
   		 val lightbpos = pos.up(7); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightapos); 
       		    world.setBlockState(<blockstate:minecraft:glass>, lightbpos); 
   		 });
		 
    	event.preventProgressing("Bio不足！"); 

		
		} else if (remainBio > 830.0f) {


  		  val ctrl = event.controller;
   		  val data = ctrl.customData;
   		  val map = data.asMap();
   		  val world = ctrl.world;
   		  val pos = ctrl.pos;
   		  val lightapos = pos.up(5); 
   		  val lightbpos = pos.up(7); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightbpos); 
   		 });
		 
  		  event.preventProgressing("Bio过多！"); 
	

		} else {

  		  val ctrl = event.controller;
  		  val data = ctrl.customData;
  		  val map = data.asMap();
  		  val world = ctrl.world;
  		  val pos = ctrl.pos;
  		  val lightapos = pos.up(5); 
  		  val lightbpos = pos.up(7); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:glass>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:glass>, lightbpos); 
   		 });
		 

   		 }
		
    })
	
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 15.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data;
		
    })
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粒子对撞中...");
	})
	
    .addRecipeTooltip("粒子对撞轨道运行。")
    .addRecipeTooltip("在820±10Bio的能量场下发生对撞产生质子。")
    .addRecipeTooltip("小于能量范围会自下往上亮起一盏红石信号。")
    .addRecipeTooltip("大于能量范围会自下往上亮起两盏红石信号。")
    .addRecipeTooltip("配方运行成功会降低15.0Bio能量场。")
    .setThreadName("粒子对撞轨道")
    .build();
	
// ===================== 中子系列 ====================

//
RecipeBuilder.newBuilder("high_energy_particle_collider_2", "high_energy_particle_collider",10)
    .addFluidInput(<liquid:liquiddeuterium>*5000)
    .addFluidInput(<liquid:liquidtritium>*5000)
    .addItemInput(<nuclearcraft:alloy:4>*10)
    .addItemOutput(<contenttweaker:neutron>*256)
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
	
		if (remainBio < 250.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
   		 val world = ctrl.world;
   		 val pos = ctrl.pos;
   		 val lightapos = pos.up(5); 
   		 val lightbpos = pos.up(7); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightapos); 
       		    world.setBlockState(<blockstate:minecraft:glass>, lightbpos); 
   		 });
		 
    	event.preventProgressing("Bio不足！"); 

		
		} else if (remainBio > 270.0f) {


  		  val ctrl = event.controller;
   		  val data = ctrl.customData;
   		  val map = data.asMap();
   		  val world = ctrl.world;
   		  val pos = ctrl.pos;
   		  val lightapos = pos.up(5); 
   		  val lightbpos = pos.up(7); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightbpos); 
   		 });
		 
  		  event.preventProgressing("Bio过多！"); 
	

		} else {

  		  val ctrl = event.controller;
  		  val data = ctrl.customData;
  		  val map = data.asMap();
  		  val world = ctrl.world;
  		  val pos = ctrl.pos;
  		  val lightapos = pos.up(5); 
  		  val lightbpos = pos.up(7); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:glass>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:glass>, lightbpos); 
   		 });
		 

   		 }
		
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 15.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data;
		
    })
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粒子对撞中...");
	})
	
    .addRecipeTooltip("粒子对撞轨道运行。")
    .addRecipeTooltip("260±10Bio的能量场下发生对撞产生中子。")
    .addRecipeTooltip("小于能量范围会自下往上亮起一盏红石信号。")
    .addRecipeTooltip("大于能量范围会自下往上亮起两盏红石信号。")
    .addRecipeTooltip("配方运行成功会降低15.0Bio能量场。")
    .setThreadName("粒子对撞轨道")
    .build();
	
//
RecipeBuilder.newBuilder("high_energy_particle_collider_2_anti", "high_energy_particle_collider",10)
    .addFluidInput(<liquid:neutron>*800)
    .addItemInput(<avaritia:resource:4>*10)
    .addItemOutput(<contenttweaker:antineutron>*256)
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
	
		if (remainBio < 880.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
   		 val world = ctrl.world;
   		 val pos = ctrl.pos;
   		 val lightapos = pos.up(5); 
   		 val lightbpos = pos.up(7); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightapos); 
       		    world.setBlockState(<blockstate:minecraft:glass>, lightbpos); 
   		 });
		 
    	event.preventProgressing("Bio不足！"); 

		
		} else if (remainBio > 910.0f) {


  		  val ctrl = event.controller;
   		  val data = ctrl.customData;
   		  val map = data.asMap();
   		  val world = ctrl.world;
   		  val pos = ctrl.pos;
   		  val lightapos = pos.up(5); 
   		  val lightbpos = pos.up(7); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightbpos); 
   		 });
		 
  		  event.preventProgressing("Bio过多！"); 
	

		} else {

  		  val ctrl = event.controller;
  		  val data = ctrl.customData;
  		  val map = data.asMap();
  		  val world = ctrl.world;
  		  val pos = ctrl.pos;
  		  val lightapos = pos.up(5); 
  		  val lightbpos = pos.up(7); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:glass>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:glass>, lightbpos); 
   		 });
		 

   		 }
		
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 15.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data;
		
    })
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粒子对撞中...");
	})
	
    .addRecipeTooltip("粒子对撞轨道运行。")
    .addRecipeTooltip("900±10Bio的能量场下发生对撞产生反中子。")
    .addRecipeTooltip("小于能量范围会自下往上亮起一盏红石信号。")
    .addRecipeTooltip("大于能量范围会自下往上亮起两盏红石信号。")
    .addRecipeTooltip("配方运行成功会降低15.0Bio能量场。")
    .setThreadName("粒子对撞轨道")
    .build();
	
// ===================== 电子系列 ====================

//
RecipeBuilder.newBuilder("high_energy_particle_collider_3", "high_energy_particle_collider",10)
    .addFluidInput(<liquid:argon_plasma>*800)
    .addItemInput(<astralsorcery:itemcraftingcomponent:1>*10)
    .addItemOutput(<contenttweaker:electron>*256)
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
	
		if (remainBio < 110.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
   		 val world = ctrl.world;
   		 val pos = ctrl.pos;
   		 val lightapos = pos.up(5); 
   		 val lightbpos = pos.up(7); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightapos); 
       		    world.setBlockState(<blockstate:minecraft:glass>, lightbpos); 
   		 });
		 
    	event.preventProgressing("Bio不足！"); 

		
		} else if (remainBio > 130.0f) {


  		  val ctrl = event.controller;
   		  val data = ctrl.customData;
   		  val map = data.asMap();
   		  val world = ctrl.world;
   		  val pos = ctrl.pos;
   		  val lightapos = pos.up(5); 
   		  val lightbpos = pos.up(7); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightbpos); 
   		 });
		 
  		  event.preventProgressing("Bio过多！"); 
	

		} else {

  		  val ctrl = event.controller;
  		  val data = ctrl.customData;
  		  val map = data.asMap();
  		  val world = ctrl.world;
  		  val pos = ctrl.pos;
  		  val lightapos = pos.up(5); 
  		  val lightbpos = pos.up(7); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:glass>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:glass>, lightbpos); 
   		 });
		 

   		 }
		
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 15.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data;
		
    })
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粒子对撞中...");
	})
	
    .addRecipeTooltip("粒子对撞轨道运行。")
    .addRecipeTooltip("120±10Bio的能量场下发生对撞产生电子。")
    .addRecipeTooltip("小于能量范围会自下往上亮起一盏红石信号。")
    .addRecipeTooltip("大于能量范围会自下往上亮起两盏红石信号。")
    .addRecipeTooltip("配方运行成功会降低15.0Bio能量场。")
    .setThreadName("粒子对撞轨道")
    .build();

//
RecipeBuilder.newBuilder("high_energy_particle_collider_3_anti", "high_energy_particle_collider",10)
    .addFluidInput(<liquid:argon_plasma>*800)
    .addItemInput(<draconicevolution:draconic_ingot>*10)
    .addItemOutput(<contenttweaker:positron>*256)
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
	
		if (remainBio < 770.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
   		 val world = ctrl.world;
   		 val pos = ctrl.pos;
   		 val lightapos = pos.up(5); 
   		 val lightbpos = pos.up(7); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightapos); 
       		    world.setBlockState(<blockstate:minecraft:glass>, lightbpos); 
   		 });
		 
    	event.preventProgressing("Bio不足！"); 

		
		} else if (remainBio > 790.0f) {


  		  val ctrl = event.controller;
   		  val data = ctrl.customData;
   		  val map = data.asMap();
   		  val world = ctrl.world;
   		  val pos = ctrl.pos;
   		  val lightapos = pos.up(5); 
   		  val lightbpos = pos.up(7); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:redstone_block>, lightbpos); 
   		 });
		 
  		  event.preventProgressing("Bio过多！"); 
	

		} else {

  		  val ctrl = event.controller;
  		  val data = ctrl.customData;
  		  val map = data.asMap();
  		  val world = ctrl.world;
  		  val pos = ctrl.pos;
  		  val lightapos = pos.up(5); 
  		  val lightbpos = pos.up(7); 
    
  		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:minecraft:glass>, lightapos); 
      		    world.setBlockState(<blockstate:minecraft:glass>, lightbpos); 
   		 });
		 

   		 }
		
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 15.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data;
		
    })
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("粒子对撞中...");
	})
	
    .addRecipeTooltip("粒子对撞轨道运行。")
    .addRecipeTooltip("780±10Bio的能量场下发生对撞产生正电子。")
    .addRecipeTooltip("小于能量范围会自下往上亮起一盏红石信号。")
    .addRecipeTooltip("大于能量范围会自下往上亮起两盏红石信号。")
    .addRecipeTooltip("配方运行成功会降低15.0Bio能量场。")
    .setThreadName("粒子对撞轨道")
    .build();
