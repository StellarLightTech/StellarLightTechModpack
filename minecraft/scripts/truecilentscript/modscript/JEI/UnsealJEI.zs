#loader crafttweaker reloadable

import crafttweaker.item.IItemStack;
import mods.jei.JEI;
import mods.randomtweaker.jei.IJeiUtils;

// ===================== 虚无剑解封 JEI 界面 =====================
function initAoaSwordUnsealJEI() {
    JEI.createJei("aoa_unseal_sword", "解封系统")
        .setModid("stlpigmod")
        .setIcon(<stlpigmod:true_void_sword>)
        .setBackground(IJeiUtils.createBackground(150, 50))
        .addRecipeCatalyst(<avaritia:endest_pearl>)

        // 左侧：原版虚无剑
        .addSlot(IJeiUtils.createItemSlot("original_sword", 18, 15, true))
        // 中间：终望珍珠
        .addSlot(IJeiUtils.createItemSlot("endest_pearl", 62, 15, true))
        // 右侧：解封后的神器
        .addSlot(IJeiUtils.createItemSlot("true_sword", 116, 15, false))

        .addElement(IJeiUtils.createArrowElement(86, 16, 0))
        .addElement(IJeiUtils.createFontInfoElement("手持对应的武器消耗终望珍珠蹲下右键", 10, 40, 0x52575B))
    .register();
}

initAoaSwordUnsealJEI();

// ===================== JEI 展示配方函数 =====================
function showUnsealRecipe(aoaSword as IItemStack, trueSword as IItemStack) {
    JEI.createJeiRecipe("aoa_unseal_sword")
        .addInput(aoaSword)
        .addInput(<avaritia:endest_pearl>)
        .addOutput(trueSword)
        .build();
}

// ===================== 全部解封配方展示 =====================
showUnsealRecipe(<aoa3:baron_sword>,          <stlpigmod:true_baron_sword>);
showUnsealRecipe(<aoa3:bloodfury>,            <stlpigmod:true_bloodfury_sword>);
showUnsealRecipe(<aoa3:bloodstone_sword>,     <stlpigmod:true_bloodstone_sword>);
showUnsealRecipe(<aoa3:caramel_carver>,       <stlpigmod:true_caramel_carver>);
showUnsealRecipe(<aoa3:creepified_sword>,     <stlpigmod:true_creepified_sword>);
showUnsealRecipe(<aoa3:crystallite_sword>,    <stlpigmod:true_crystallite_sword>);
showUnsealRecipe(<aoa3:explochron_sword>,     <stlpigmod:true_explochron_sword>);
showUnsealRecipe(<aoa3:guardians_sword>,      <stlpigmod:true_guardians_sword>);
showUnsealRecipe(<aoa3:harvester_sword>,      <stlpigmod:true_harvester_sword>);
showUnsealRecipe(<aoa3:illusion_sword>,       <stlpigmod:true_illusion_sword>);
showUnsealRecipe(<aoa3:legbone_sword>,        <stlpigmod:true_legbone_sword>);
showUnsealRecipe(<aoa3:lights_way>,           <stlpigmod:true_lights_way>);
showUnsealRecipe(<aoa3:nethengeic_sword>,     <stlpigmod:true_nethengeic_sword>);
showUnsealRecipe(<aoa3:primal_sword>,         <stlpigmod:true_primal_sword>);
showUnsealRecipe(<aoa3:rockbasher_sword>,     <stlpigmod:true_rockbasher_sword>);
showUnsealRecipe(<aoa3:rock_pick_sword>,      <stlpigmod:true_rock_pick_sword>);
showUnsealRecipe(<aoa3:rosidian_sword>,       <stlpigmod:true_rosidian_sword>);
showUnsealRecipe(<aoa3:runic_sword>,          <stlpigmod:true_runic_sword>);
showUnsealRecipe(<aoa3:shadow_sword>,         <stlpigmod:true_shadow_sword>);
showUnsealRecipe(<aoa3:shroomus_sword>,       <stlpigmod:true_shroomus_sword>);
showUnsealRecipe(<aoa3:skeletal_sword>,       <stlpigmod:true_skeletal_sword>);
showUnsealRecipe(<aoa3:supremacy_sword>,      <stlpigmod:true_supremacy_sword>);
showUnsealRecipe(<aoa3:sweet_sword>,          <stlpigmod:true_sweet_sword>);
showUnsealRecipe(<aoa3:ultraflame>,           <stlpigmod:true_ultraflame>);
showUnsealRecipe(<aoa3:void_sword>,           <stlpigmod:true_void_sword>);
showUnsealRecipe(<aoa3:troll_basher_axe>,     <stlpigmod:true_troll_basher_axe>);