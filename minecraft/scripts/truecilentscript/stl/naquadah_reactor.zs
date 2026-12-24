
// 燃料
mods.stellarlightresurrection.recipe.LargeNaquadahReactor.registerFuel(<liquid:naquadah_tbu>*5000,<liquid:depleted_fuel_tbu_fluoride>*5000, 256000000, 200);

// 冷却剂: 每循环消耗 * 200t
mods.stellarlightresurrection.recipe.LargeNaquadahReactor.registerCoolant(<liquid:astralsorcery.liquidstarlight> * 10, 1.25);
mods.stellarlightresurrection.recipe.LargeNaquadahReactor.registerCoolant(<liquid:ic2coolant> * 10, 2.5);
mods.stellarlightresurrection.recipe.LargeNaquadahReactor.registerCoolant(<liquid:liquidhelium> * 10, 3.5);
mods.stellarlightresurrection.recipe.LargeNaquadahReactor.registerCoolant(<liquid:cryotheum> * 10, 5);
mods.stellarlightresurrection.recipe.LargeNaquadahReactor.registerCoolant(<liquid:einstein_liquids> * 10, 11);

// 激发剂(可选, 默认注释掉): 提供时功率 x n, 但燃料消耗也 x n, 每循环需200t
mods.stellarlightresurrection.recipe.LargeNaquadahReactor.registerExcitation(<liquid:molten_lighturanium> * 100, 1.5);
mods.stellarlightresurrection.recipe.LargeNaquadahReactor.registerExcitation(<liquid:stellar_colloid> * 100, 2.0);
mods.stellarlightresurrection.recipe.LargeNaquadahReactor.registerExcitation(<liquid:prismatic_acid_cesium> * 100, 2.5);

