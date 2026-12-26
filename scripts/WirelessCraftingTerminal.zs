// Wireless Crafting Terminal

// Infinity Booster Card
recipes.remove(<ae2wtlib:infinity_booster_card>);
recipes.addShaped("Infinity Booster Card", <ae2wtlib:infinity_booster_card>,
    [
        [<appliedenergistics2:material:42>,<contenttweaker:corruptedawakened_draconium>,<appliedenergistics2:material:42>],
        [<aeadditions:storage.component:3>,<avaritia:resource>,<aeadditions:storage.component:3>], 
        [<appliedenergistics2:material:42>,<contenttweaker:corruptedawakened_draconium>,<appliedenergistics2:material:42>]]);

// Wireless Crafting Terminal
// Requires a Universal Terminal with at least the Item (1), Fluid (2) and Crafting (16) modules.
// The Gas module (4) cannot exist without Mekanism, so it must not be required.
val universalTerminal = <aeadditions:terminal.universal.wireless>.only(function(item) {
    return !isNull(item.tag) && !isNull(item.tag.modules) && (item.tag.modules.asInt() & 19) == 19;
});
<wct:wct>.addTooltip("Crafting requires a Universal Terminal with Item, Fluid and Crafting modules");

recipes.remove(<wct:wct>);
recipes.addShaped("Wireless Crafting Terminal Empty", <wct:wct>,
    [
        [<appliedenergistics2:wireless_access_point>,null,null],
        [<contenttweaker:storage_singularity>,<appliedenergistics2:part:360>,<contenttweaker:storage_singularity>], 
        [<aeadditions:storage.component:3>,universalTerminal,<aeadditions:storage.component:3>]]);