#loader contenttweaker

import mods.contenttweaker.MaterialSystem;
import mods.contenttweaker.Material;
import mods.contenttweaker.PartBuilder;

var copper = MaterialSystem.getMaterialBuilder().setName("copper").setColor(11160345).build();
var tin = MaterialSystem.getMaterialBuilder().setName("tin").setColor(15987699).build();
var silver = MaterialSystem.getMaterialBuilder().setName("silver").setColor(13358806).build();
var lead = MaterialSystem.getMaterialBuilder().setName("lead").setColor(6184042).build();
var iron = MaterialSystem.getMaterialBuilder().setName("iron").setColor(13158600).build();
var gold = MaterialSystem.getMaterialBuilder().setName("gold").setColor(16773309).build();
var osmium = MaterialSystem.getMaterialBuilder().setName("osmium").setColor(13491421).build();
var uranium = MaterialSystem.getMaterialBuilder().setName("uranium").setColor(8441192).build();
var yellorium = MaterialSystem.getMaterialBuilder().setName("yellorium").setColor(13162020).build();
var nickel = MaterialSystem.getMaterialBuilder().setName("nickel").setColor(13155976).build();
var platinum = MaterialSystem.getMaterialBuilder().setName("platinum").setColor(5880037).build();
var aluminum = MaterialSystem.getMaterialBuilder().setName("aluminum").setColor(11974594).build();
var boron = MaterialSystem.getMaterialBuilder().setName("boron").setColor(8026746).build();
var lithium = MaterialSystem.getMaterialBuilder().setName("lithium").setColor(14211288).build();
var magnesium = MaterialSystem.getMaterialBuilder().setName("magnesium").setColor(13347015).build();
var thorium = MaterialSystem.getMaterialBuilder().setName("thorium").setColor(2434341).build();
var desh = MaterialSystem.getMaterialBuilder().setName("desh").setColor(1907997).build();
var carbon = MaterialSystem.getMaterialBuilder().setName("carbon").setColor(921102).build();
var dark_iron = MaterialSystem.getMaterialBuilder().setName("dark_iron").setColor(328965).build();
var tungsten = MaterialSystem.getMaterialBuilder().setName("tungsten").setColor(14079702).build();
var zinc = MaterialSystem.getMaterialBuilder().setName("zinc").setColor(14474459).build();
var mercury = MaterialSystem.getMaterialBuilder().setName("mercury").setColor(10526880).build();
var palladium = MaterialSystem.getMaterialBuilder().setName("palladium").setColor(15790320).build();
var rosite = MaterialSystem.getMaterialBuilder().setName("rosite").setColor(15617368).build();
var limonite = MaterialSystem.getMaterialBuilder().setName("limonite").setColor(15114060).build();
var emberstone = MaterialSystem.getMaterialBuilder().setName("emberstone").setColor(8797494).build();

var metal_list = [copper, tin, silver, lead, iron, gold, osmium, uranium, yellorium, nickel, platinum, aluminum, boron, lithium, magnesium, thorium, desh, carbon, dark_iron, tungsten, zinc, mercury, palladium,rosite,limonite,emberstone] as Material[];
var part_names = ["ball"] as string[];

for part in part_names {
    MaterialSystem.getPartBuilder().setName(part).setOreDictName(part).setPartType(MaterialSystem.getPartType("item")).build();
}

for i, metal in metal_list {
    metal.registerParts(part_names);
}