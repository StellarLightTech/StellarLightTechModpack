#loader crafttweaker reloadable

import crafttweaker.item.IItemStack;
import mods.jei.JEI;
import mods.randomtweaker.jei.IJeiUtils;

// ===================== 硅岩去膜 JEI 界面 =====================
function initRemoveSilicateCoverJEI() {
    JEI.createJei("remove_silicate_cover", "透镜去覆盖膜化处理")
        .setModid("stlpigmod")
        .setIcon(<stellarlightresurrection:multi_gem_composite_lens>)
        .setBackground(IJeiUtils.createBackground(150, 50))
        .addRecipeCatalyst(<stellarlightresurrection:multi_gem_composite_lens>)

        // 左：钠夸矿石 / 富集钠夸矿石
        .addSlot(IJeiUtils.createItemSlot("silicate_ore", 18, 15, true))
        // 中：多宝石复合棱镜
        .addSlot(IJeiUtils.createItemSlot("lens", 62, 15, true))
        // 右：去膜后的自己
        .addSlot(IJeiUtils.createItemSlot("cleaned_ore", 116, 15, false))

        .addElement(IJeiUtils.createArrowElement(86, 16, 0))
        .addElement(IJeiUtils.createFontInfoElement("用棱镜右键去除矿石表面覆盖膜", 10, 40, 0x52575B))
    .register();
}

initRemoveSilicateCoverJEI();

// ===================== JEI 展示配方 =====================
function showRemoveCoverRecipe(input as IItemStack, lens as IItemStack, output as IItemStack) {
    JEI.createJeiRecipe("remove_silicate_cover")
        .addInput(input)
        .addInput(lens)
        .addOutput(output)
        .build();
}

// ===================== 硅岩去膜配方 =====================
showRemoveCoverRecipe(
    <stellarlightresurrection:naquadah_ore>,
    <stellarlightresurrection:multi_gem_composite_lens>,
    <stellarlightresurrection:naquadah_ore>
);

showRemoveCoverRecipe(
    <stellarlightresurrection:enriched_naquadah_ore>,
    <stellarlightresurrection:multi_gem_composite_lens>,
    <stellarlightresurrection:enriched_naquadah_ore>
);