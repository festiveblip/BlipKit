-- Data: ForeverDB.net (https://foreverdb.net), build 1.60.1.71346. Reuse requires this credit: see NOTICE.txt (GPL-3.0 section 7(b)).
local _, ns = ...
-- Where each item in the gear finder comes from (tools/build_addon_gearfinder.py): a line per item,
-- "id (base 36)|name|groups|flags|side|twin|limit|sources", indexed on first use (GearFinder.lua).
-- Labels: s Seen in Forever, c Clue (unconfirmed), f Forever client, k Classic data.
ns.gfItemText = [==[
1o|Layered Tunic|q|s|a|11851||q^6^Bounty on Garrick Padfoot^2^a^s
1p|Dwarven Leather Pants|q|s|a|3272||q^183^The Boar Hunter^1^a^s^1426^22.6^71.4^k
27|Dwarven Cloth Britches|q|s|a|6713||q^183^The Boar Hunter^1^a^s^1426^22.6^71.4^k
28|Soft Fur-lined Shoes|q|s|a|4915||q^33^Wolves Across the Border^1^a^s^1429^48.9^40.1^k
2d|Dirty Leather Vest|v|s|h|||V^3160^62^h^s
3w|Brawler's Boots|d|||||d^229^Spire Spider^0.48^0^k
5d|Tattered Cloth Vest|v|s|h|||V^3160^48^h^s
5e|Tattered Cloth Pants|v|s|h|||V^3160^49^h^s
5f|Tattered Cloth Boots|v|s|h|||V^3160^36^h^s
5k|Thick Cloth Vest|v|s||||V^2849^2270^^s
5l|Thick Cloth Pants|v|s||||V^2849^2278^^s
5m|Thick Cloth Shoes|v|s||||V^2849^1714^^s
5n|Thick Cloth Gloves|v|s||||V^2849^1147^^s
5t|Dirty Leather Pants|v|s|h|||V^3160^60^h^s
5u|Dirty Leather Boots|v|s|h|||V^3160^45^h^s
6k|Cured Leather Armor|v|s||||V^3536^2795^^s
6l|Cured Leather Pants|v|s||||V^3536^2805^^s
6m|Cured Leather Boots|v|s||||V^3536^2112^^s
6n|Cured Leather Gloves|v|s||||V^3536^1413^^s
7x|Scalemail Vest|v|s||||V^3493^3555^^s
7y|Scalemail Pants|v|s||||V^3493^3229^^s
7z|Scalemail Boots|v|s||||V^3493^2441^^s
hz|Destiny|w|s||||m^9041^Warder Stilgiss^0^s
jq|Bracers of the People's Militia|q|s|a|||q^102^Patrolling Westfall^9^a^s^1436^56.4^47.6^k
jr|Tattered Cloth Gloves|v|s|h|||V^3160^25^h^s
ju|Dirty Leather Gloves|v|s|h|||V^3160^32^h^s
jy|Scalemail Gloves|v|s||||V^3493^1614^^s
jz|Rabbit Handler Gloves|q|s|a|3275||q^179^Dwarven Outfitters^1^a^s^1426^29.9^71.3^k
k0|Brawler Gloves|dw|s||||d^2959^Atrexis the Grave Knight^4.76^0^s~m^10617^Galak Messenger^0^s
k7|Notched Shortsword|w|sr||||m^3267^Razormane Water Seeker^0^s~m^478^Riverpaw Outrunner^0^s
ko|Thunderbrew's Boot Flask|q||a|||q^53^Sweet Amber^40^a^k^1436^44.6^80.2^k
kx|Dragonmaw Shortsword|w|s||||m^1036^Dragonmaw Centurion^0^s
ky|Shortsword of Vengeance|w|s||||m^2655^Green Sludge^0^s~m^5649^Sandfury Blood Drinker^0^s
l0|Tunnel Pick|w|s||||m^1053^Dark Iron Tunneler^0^s
l7|Ice-covered Bracers|Rw|s||||R^1119^Hammerspine^0^s
la|Flanged Mace|Rw|s||||m^2978^Venture Co. Worker^0^s~m^251918^Highlands Bandit^0^s
lc|Lumberjack Axe|w|s||||m^118^Prowler^0^s~m^478^Riverpaw Outrunner^0^s
lk|Vendetta|dwx|s||||m^4532^Razorfen Beastmaster^0^s~d^47^Overlord Ramtusk^0.03^0^k
lm|Kobold Excavation Pick|w|s||||m^476^Kobold Geomancer^5.98^s
lp|Stone Gnoll Hammer|w|s||||m^478^Riverpaw Outrunner^7.88^s~m^97^Riverpaw Runt^7.8^s
lx|Stout Battlehammer|dwx|sr||||d^43^Kresh^4.76^0^s~d^36^Gilnid^4.35^0^s
lz|Gnarled Ash Staff|w|s||||m^2358^Dalaran Summoner^0^s~m^2408^Snapjaw^0^s
m0|Knitted Sandals|vw|s||||V^251981^207^^s~m^3530^Pyrewood Tailor^83.42^k
m1|Knitted Gloves|vw|s||||V^3952^139^^s~m^3530^Pyrewood Tailor^84.02^k
m2|Knitted Pants|vw|s||||V^3952^279^^s~m^3530^Pyrewood Tailor^83.18^k
m3|Knitted Tunic|vw|s||||V^3952^280^^s~m^3530^Pyrewood Tailor^82.56^k
m4|Rough Leather Boots|vw|s||||V^3953^264^^s~m^3532^Pyrewood Leatherworker^65.82^k
m5|Rough Leather Gloves|vw|s||||V^3953^176^^s~m^3532^Pyrewood Leatherworker^65.82^k
m6|Rough Leather Pants|vw|s||||V^3953^354^^s~m^3532^Pyrewood Leatherworker^65.32^k
m7|Rough Leather Vest|vw|s||||V^3953^355^^s~m^3532^Pyrewood Leatherworker^65.82^k
mh|Bloodrazor|w|s||||m^7034^Firegut Ogre Mage^0^s
mi|Hammer of the Northern Wind|w|s||||m^9416^Scarshield Worg^0^s
mj|Axe of the Deep Woods|w|s||||m^10382^Mangled Cadaver^0^s
mk|Glowing Brightwood Staff|w|s||||m^9449^Scarlet Cleric^0^s
mo|Small Hand Blade|w|s||||m^36^Harvest Golem^0^s
ms|Slicer Blade|w|s||||m^115^Harvest Reaper^0^s
mt|Riverpaw Leather Vest|w|s||||m^123^Riverpaw Mongrel^0^s
my|Brutish Riverpaw Axe|w|s||||m^124^Riverpaw Brute^0^s
mz|Wicked Blackjack|w|s||||m^122^Defias Highwayman^0^s~m^449^Defias Knuckleduster^0^s
n4|Silver Defias Belt|w|s||||m^121^Defias Pathstalker^0^s
n5|Lifestone|w|s||||m^1821^Carrion Lurker^0^s~m^10489^Risen Guard^0^s
n9|Heavy Weave Armor|v|s||||V^3683^1124^^s
na|Heavy Weave Pants|v|s||||V^3683^1128^^s
nb|Heavy Weave Gloves|v|s||||V^3683^566^^s
nc|Heavy Weave Shoes|v|s||||V^3683^853^^s
nf|Tanned Leather Boots|v|s||||V^3684^1077^^s
ng|Tanned Leather Gloves|v|s||||V^3684^720^^s
nh|Tanned Leather Pants|v|s||||V^3684^1447^^s
ni|Tanned Leather Jerkin|v|s||||V^3684^1452^^s
nj|Chainmail Armor|vw|s||||V^4187^1749^^s~m^3528^Pyrewood Armorer^100^k
nk|Chainmail Pants|vw|s||||V^4187^1755^^s~m^3528^Pyrewood Armorer^100^k
nl|Chainmail Boots|vw|s||||V^4187^1326^^s~m^3528^Pyrewood Armorer^100^k
nm|Chainmail Gloves|vw|s||||V^4187^883^^s~m^3528^Pyrewood Armorer^100^k
nn|Cutlass|v|s||||V^3534^2023^^s
no|Mace|v|s||||V^3534^1739^^s
np|Hatchet|v|s||||V^3534^2409^^s
nq|Quarter Staff|v|s||||V^3534^3022^^s
nw|Cavalier's Boots|q|s|a|||q^416^Rat Catching^10^a^s^1432^34.4^47.6^k
ny|Runed Ring|d|||||d^209^Chief Ukorz Sandscalp^0.02^0^k~d^209^Witch Doctor Zum'rah^0.02^0^k
nz|Gloom Reaper|dwx|sr||||d^189^^0^0^s~d^70^^0^0^s
o1|Leaden Mace|Rdwx|sr||||d^90^^0^0^s~m^2249^Ferocious Yeti^0^s
o2|Monk's Staff|wx|sr||||m^258104^NPC 258104^0^s~m^7011^Earthen Rocksmasher^0^s
o3|Gloves of Holy Might|w|s||||m^254284^Outcast Marauder^0^s
o5|Dazzling Longsword|w|s||||m^2729^Elder Crag Coyote^0^s~m^5422^Scorpid Hunter^0^s
o6|Fiery War Axe|w|s||||m^258038^NPC 258038^0^s~m^258042^NPC 258042^0^s
o8|Rockslicer|d|sU||||d^36^Rhahk'Zor^29.27^0^s
o9|Staff of Jordan|w|s||||m^4302^Scarlet Champion^0^s~m^262169^Twilight Ritualist^0^s
oc|Worn Wooden Buckler|v|s|a|||V^252000^7^a^s
oo|Naga Battle Gloves|d|s||||d^48^Lady Sarevess^40^0^s
oq|Twisted Chanter's Staff|w|s||||m^1707^Defias Captive^0^s~m^3458^Razormane Seer^0^s
os|Gnoll Casting Gloves|w|s||||m^1009^Mosshide Mistweaver^0^s
ox|Madwolf Bracers|w|s||||m^206^Nightbane Vile Fang^0^s
oz|Venom Web Fang|w|sr||||m^217^Venom Web Spider^0^s
pe|Large Ogre Chain Armor|w|||||w^0^0^k
pm|Dacian Falx|v|s||||V^4086^12038^^s
pn|Longsword|v|s||||V^4086^8743^^s
po|Maul|v|s||||V^4086^10972^^s
pp|Flail|v|s||||V^4086^7797^^s
pq|Battle Axe|v|s||||V^4086^9784^^s
pr|Double Axe|v|s||||V^4086^6953^^s
ps|Long Staff|v|s||||V^4086^9860^^s
py|Stalvan's Reaper|wx|s||||m^258804^NPC 258804^0^s
pz|Night Watch Shortsword|w|s||||w^0^0^k
q0|Midnight Mace|wx|s||||m^258799^NPC 258799^0^s~m^259055^Wildplains Huntress^0^s
q1|Black Duskwood Staff|wx|s||||m^772^Stranglethorn Tigress^0^s~m^262169^Twilight Ritualist^0^s
q4|Robes of Insight|w|s||||m^6194^Spitelash Serpent Guard^0^s
q6|Freezing Band|w|s||||m^8890^Anvilrage Warden^0^s
q8|Elemental Mage Staff|w|s||||m^9819^Blackhand Veteran^0^s~m^267533^NPC 267533^0^s
rb|Red Linen Sash|q|s|a|||q^83^Red Linen Goods^4^a^s
s1|Compact Hammer|q|s|a|||q^417^A Pilot's Revenge^8^a^s^1426^79.7^36.2^k
s2|Gnarled Short Staff|q|s|a|||q^320^Return to Bellowfiz^3^a^s^1426^30.2^45.8^k
s3|Sharp Axe|q|s|a|||q^320^Return to Bellowfiz^3^a^s^1426^30.2^45.8^k
tw|Defias Renegade Ring|dw|s||||d^34^Targorr the Dread^12.12^0^s~d^34^Dextren Ward^3.7^0^s
tx|Defias Mage Ring|w|sU||||m^910^Defias Enchanter^0^s
v0|Ring of Pure Silver|q|s|a|||q^1046^Raene's Cleansing^25^a^s
v5|Feet of the Lynx|dw|s||||d^33^^0^0^s~m^1040^Fen Creeper^0^s
w2|Belt of the People's Militia|q|s|a|||q^102^Patrolling Westfall^9^a^s^1436^56.4^47.6^k
w3|Rod of the Sleepwalker|d|s||||d^48^Twilight Lord Kelris^32.69^0^s
w4|Lavishly Jeweled Ring|d|s||||d^36^Gilnid^17.07^0^s
w9|Militia Shortsword|q|s|a|||q^18^Brotherhood of Thieves^2^a^s^1429^48.1^42.9^k
wg|Skullflame Shield|w|||||w^0^0^k
wh|Blackskull Shield|u|||||
wk|Grayson's Torch|q|s||||q^104^The Coastal Menace^15^^s^1436^30.1^85.9^k
wl|Weather-worn Boots|q|s|a|||q^88^Princess Must Die!^6^a^s^1429^34.6^84.5^k
wu|Brass-studded Bracers|q|s|a|4969||q^88^Princess Must Die!^6^a^s^1429^34.6^84.5^k
wv|Elastic Wristguards|q|s|a|6062||q^147^Manhunt^7^a^s
x1|Overseer's Ring|w|sU||||m^125^Riverpaw Overseer^0^s
x2|Overseer's Cloak|w|||||w^0^0^k
x6|Bastard Sword|v|s||||V^251364^104^^s
x8|Tabar|v|s||||V^3534^2214^^s
x9|Giant Mace|v|s||||V^3534^2666^^s
xa|Claymore|v|s||||V^3534^2676^^s
xc|Large Wooden Shield|v|s|h|||V^3161^82^h^s
xd|Dull Heater Shield|v|s|a|2376||V^4240^473^a^s
xe|Wall Shield|vw|s||||V^4187^1839^^s~m^3528^Pyrewood Armorer^100^k
xf|Aegis of Stormwind|rwx|s||||m^8597^Plaguehound^0^s~m^9199^Spirestone Enforcer^0^s
xg|The Green Tower|u|s||||
xn|Gnoll War Harness|w|s||||m^423^Redridge Mongrel^0^s
xp|Gnoll Kindred Bracers|w|s||||m^712^Redridge Thrasher^1.07^s
xq|Gnoll Punisher|Rw|s||||m^426^Redridge Brute^0^s~R^14271^Ribchaser^0^s
xr|Support Girdle|w|||||w^0^0^k
xv|Redridge Machete|w|s||||m^424^Redridge Poacher^0^s
xw|Lupine Axe|w|s||||m^580^Redridge Drudger^0^s
z3|Brain Hacker|w|s||||m^10421^Crimson Defender^0^s
z4|Headbasher|Q|s|a|||q^378^The Fury Runs Deep^22^a^s
z5|Scorpion Sting|wx|s||||m^254560^Twilight Shadowmancer^0^s~m^258818^NPC 258818^0^s
za|Finely Woven Cloak|q|s|a|10821||q^116^Dry Times^12^a^s^1433^21.5^44.1^k
zd|Forest Chain|q|s|a|||q^275^Blisters on The Land^21^a^s
zf|Deputy Chain Coat|q|s|a|||q^219^Missing In Action^20^a^s^1433^23.3^12.8^k
zg|Fire Hardened Buckler|q|s|a|||q^19^Tharil'zun^20^a^s
zk|Cloaked Hood|w|s||||m^2246^Syndicate Assassin^0^s
zm|Sparkmetal Coif|q|s|a|||q^55^Morbent Fel^27^a^s^1431^7.8^34.1^k
zr|Giant Tarantula Fang|w|s||||m^442^Tarantula^0^s
zw|Butcher's Cleaver|d|s||||d^33^Razorclaw the Butcher^38.89^0^s
100|Blackrock Mace|w|s||||m^4065^Blackrock Sentry^0^s~m^437^Blackrock Renegade^0^s
103|Lesser Belt of the Spire|Rw|s||||m^436^Blackrock Shadowcaster^0^s~R^214456^Dro'zem the Blasphemous^0^s
104|Lesser Staff of the Spire|w|s||||m^436^Blackrock Shadowcaster^0^s~m^214519^Incinerator Gar'im^0^s
106|Black Whelp Gloves|q|s|a|||q^122^Underbelly Scales^14^a^s
107|Bridgeworker's Gloves|q|s|a|||q^89^The Everstill Bridge^15^a^s^1433^27.1^48.6^k
108|Riding Gloves|q|s|a|||q^89^The Everstill Bridge^15^a^s^1433^27.1^48.6^k
10a|Wolfmane Wristguards|q|s|h|||q^6481^Earthen Arise^15^h^s^1442^47.2^64.1^k
10e|Smith's Trousers|q|s|a|||q^89^The Everstill Bridge^15^a^s^1433^27.1^48.6^k
10i|Ghoul Fingers|w|||||w^0^0^k
10l|Hardened Root Staff|Q|s|a|||q^386^What Comes Around...^22^a^s^1433^21.3^46.7^k
10m|Night Reaver|dw|s||||d^33^^0^0^s~m^3859^Shadowfang Ragetooth^0^s
10n|Ring of Iron Will|q|s|a|||q^126^Howling in the Hills^20^a^s^1433^25.9^47.4^k
11j|Fingerbone Bracers|w|||||w^0^0^k
11n|Buckskin Cape|Rw|s||||R^5837^Stonearm^0^s
11r|Lion-stamped Gloves|q|s|a|4962||q^87^Goldtooth^5^a^s^1429^43.1^85.8^k
11s|Stormwind Chain Gloves|q|s|a|||q^147^Manhunt^7^a^s
12e|Rock Mace|dq|s||||q^757^Rite of Strength^1^h^s^1412^42.5^90.1^k~d^289^Splintered Skeleton^0.02^0^k
12f|Stone Tomahawk|q|s|h|||q^757^Rite of Strength^1^h^s^1412^42.5^90.1^k
12k|Crooked Staff|w|s||||m^2953^Bristleback Shaman^0.97^s
12l|Kobold Mining Mallet|w|s||||m^40^Kobold Miner^4.04^s
12n|Riverpaw Mystic Staff|w|||||w^0^0^k
12q|Driftwood Club|w|s||||m^171^Murloc Warrior^0^s
131|Foamspittle Staff|w|s||||m^517^Murloc Oracle^0^s
132|Pearl-encrusted Spear|w|s||||m^544^Murloc Nightcrawler^0^s
13w|Frontier Britches|q|s|a|||q^217^In Defense of the King's Lands^12^a^s^1432^23.2^73.8^k
13y|Warrior's Shield|w|s||||m^118^Prowler^0^s~m^480^Rusty Harvest Golem^0^s
140|Gnoll Skull Basher|w|s||||m^446^Redridge Basher^0^s
143|Jeweled Amulet of Cainwyn|w|s||||m^9817^Blackhand Dreadweaver^0^s
145|Blackrock Pauldrons|w|s||||m^615^Blackrock Tracker^3.12^s~m^4462^Blackrock Hunter^2.27^s
146|Blackrock Boots|w|s||||m^440^Blackrock Grunt^0^s
147|Ring of Saviors|w|s||||m^7154^Deadwood Gardener^0^s
148|Blackrock Gauntlets|w|s||||m^485^Blackrock Outrunner^0^s~m^4064^Blackrock Scout^0^s
149|Minor Channeling Ring|q|s|a|||q^256^WANTED: Chok'sul^17^a^s^1432^37.2^46.5^k
14e|Axe of the Enforcer|dw|s||||d^48^^0^0^s~m^4825^Aku'mai Snapjaw^0^s
14h|Shadowhide Mace|w|s||||m^433^Shadowhide Gnoll^0^s
14i|Shadowhide Maul|w|s||||m^432^Shadowhide Brute^0^s
14k|Shadowhide Two-handed Sword|w|s||||m^434^Rabid Shadowhide Gnoll^0^s
14p|Tigerbane|dwx|s||||d^129^Glutton^20^0^s~d^189^Arcanist Doan^8.7^0^s
14t|Scimitar of Atun|Rw|s||||m^578^Murloc Scout^0^s~R^14270^Squiddic^0^s
14x|Riverside Staff|w|||||w^0^0^k
153|Salma's Oven Mitts|q|s|a|||q^38^Westfall Stew^9^a^s^1436^56.4^30.6^k
154|Fist of the People's Militia|q|s|a|||q^14^The People's Militia^12^a^s^1436^56.3^47.6^k
155|Grimclaw|dw|s||||m^4810^Twilight Reaver^0^s~m^4812^Twilight Loreseeker^0^s
156|Shadowfang|dw|||||d^33^Razorclaw the Butcher^0.02^0^k~d^33^Baron Silverlaine^0.02^0^k
157|Face Smasher|dw|s||||d^33^Odo the Blindwatcher^2.78^0^s~m^3877^Wailing Guardsman^0^s
158|Witching Stave|dw|||||d^33^Razorclaw the Butcher^0.02^0^k~d^33^Baron Silverlaine^0.02^0^k
15a|Tree Bark Jacket|dw|s||||d^48^^0^0^s~m^4810^Twilight Reaver^0^s
15c|Avenger's Armor|dw|s||||m^4531^Razorfen Beast Trainer^0^s~d^47^Overlord Ramtusk^0.03^0^k
15d|Gloomshroud Armor|dw|s||||m^3857^Shadowfang Glutton^0^s~d^33^Razorclaw the Butcher^0.02^0^k
15e|Guardian Talisman|Q|s||||q^1445^The Temple of Atal'Hakkar^45^h^s^1435^48^54.9^k~q^1475^Into The Temple of Atal'Hakkar^45^a^s^1453^69.4^40.6^k
15f|Ring of Precision|dw|||||d^48^Aku'mai^0.02^0^k~d^48^Twilight Lord Kelris^0.02^0^k
15h|Heavy Marauder Scimitar|w|||||w^0^0^k
16a|Headhunting Spear|w|s||||m^671^Bloodscalp Headhunter^0^s
16b|Huge Stone Club|w|s||||m^597^Bloodscalp Berserker^0^s
16r|Gnarled Hermit's Staff|Rw|s||||R^5863^Geopriest Gukk'rok^0^s
16z|Shield of the Faith|q|s|a|||q^223^Worgen in the Woods^26^a^s^1431^75.3^47.9^k
179|Buckler of the Seas|q|s||||q^104^The Coastal Menace^15^^s^1436^30.1^85.9^k
17c|Bluegill Sandals|w|s||||m^1025^Bluegill Puddlejumper^0^s
17d|Harvester's Robe|q|s|a|||q^9^The Killing Fields^10^a^s^1436^56^31.2^k
17i|Edge of the People's Militia|q|s|a|||q^14^The People's Militia^12^a^s^1436^56.3^47.6^k
18i|Sickle Axe|w|||||w^0^0^k
18n|Soulkeeper|wx|s||||m^250023^Blackmaw Thrall^0^s
18o|Skullcrusher Mace|dwx|sr||||d^70^Grimlok^5.26^0^s~d^209^^0^0^s
18t|Spiritchaser Staff|dwx|sr||||d^349^Lord Vyletongue^11.11^0^s~d^209^Theka the Martyr^4.17^0^s
194|Skullsplitter Helm|w|s||||m^781^Skullsplitter Headhunter^0^s~m^783^Skullsplitter Berserker^0^s
19j|Grinning Axe|wx|sr||||m^8890^Anvilrage Warden^0^s~m^5270^Atal'ai Corpse Eater^0^s
1am|Black Ogre Kickers|Rw|s||||R^2453^Lo'Grosh^0^s
1bl|Ankh of Life|w|s||||m^730^Tethis^0^s~m^12220^Constrictor Vine^0^s
1bm|Necklace of Calisea|wx|s||||m^258042^NPC 258042^0^s~m^258040^NPC 258040^0^s
1bn|Polished Jazeraint Armor|w|s||||m^5234^Gordunni Mauler^0^s~m^5617^Wastewander Shadow Mage^0^s
1bo|Robe of the Magi|wx|s||||m^4329^Firemane Scout^0^s~m^258104^NPC 258104^0^s
1bp|Double Link Tunic|w|s||||w^0^0^k
1bq|Basilisk Hide Pants|w|s||||m^1491^Zanzil Naga^0^s
1bs|Tanglewood Staff|w|s||||m^7808^Marauding Owlbeast^0^s
1bt|Viking Warhammer|wx|s||||m^6514^Un'Goro Gorilla^0^s~m^7157^Deadwood Avenger^0^s
1bu|Thornstone Sledgehammer|w|s||||m^2734^Ridge Stalker Patriarch^0^s~m^5253^Woodpaw Brute^0^s
1by|Poison-tipped Bone Spear|wx|s||||m^7335^Death's Head Geomancer^0^s~m^250187^NPC 250187^0^s
1bz|Sword of Decay|dw|s||||m^4532^Razorfen Beastmaster^0^s~m^4538^Kraul Bat^0^s
1c0|Teebu's Blazing Longsword|wx|||||x^16885^Heavy Junkbox^k~w^0^0^k
1ew|Lucky Trousers|q|s|a|||q^217^In Defense of the King's Lands^12^a^s^1432^23.2^73.8^k
1ez|Dirty Leather Belt|v|s|h|||V^3160^31^h^s
1f0|Dirty Leather Bracers|v|s|h|||V^3160^31^h^s
1f3|Rough Leather Belt|vw|s||||V^3953^184^^s~m^3532^Pyrewood Leatherworker^65.82^k
1f4|Rough Leather Bracers|vw|s||||V^3953^185^^s~m^3532^Pyrewood Leatherworker^65.82^k
1f7|Tanned Leather Belt|v|s||||V^3684^725^^s
1f8|Tanned Leather Bracers|v|s||||V^3684^728^^s
1f9|Chainmail Belt|vw|s||||V^4187^877^^s~m^3528^Pyrewood Armorer^100^k
1fa|Chainmail Bracers|vw|s||||V^4187^880^^s~m^3528^Pyrewood Armorer^100^k
1fd|Cured Leather Belt|v|s||||V^3536^1388^^s
1fe|Cured Leather Bracers|v|s||||V^3536^1393^^s
1fg|Scalemail Bracers|v|s||||V^3493^1684^^s
1fh|Scalemail Belt|v|s||||V^3493^1690^^s
1gl|Miner's Revenge|Q|s|a|||q^167^Oh Brother. . .^15^a^s^1453^70.2^40.9^k
1h5|Studded Blackjack|w|||||w^0^0^k
1h9|Jeweled Dagger|w|||||w^0^0^k
1hh|Defias Rapier|dw|s||||d^36^^0^0^s~m^1725^Defias Watchman^0^s
1hi|Weighted Sap|w|s||||m^824^Defias Digger^0^s
1hj|Deadmines Cleaver|w|s||||m^594^Defias Henchman^0^s
1hk|Defias Mage Staff|w|s||||m^1726^Defias Magician^0^s
1hl|Silk-threaded Trousers|dw|s||||d^36^^0^0^s~m^1729^Defias Evoker^0^s
1hm|Stonemason Cloak|dw|s||||d^36^Rhahk'Zor^12.2^0^s~m^598^Defias Miner^0^s
1hp|Staff of Conjuring|w|s||||m^619^Defias Conjurer^0^s
1hq|Stonemason Trousers|dw|s||||d^36^Mr. Smite^4.88^0^s~d^36^Edwin VanCleef^4.88^0^s
1hr|Assassin's Blade|dw|s||||d^33^Wolf Master Nandos^2.78^0^s
1hs|Goblin Screwdriver|dw|s||||d^36^^0^0^s~m^622^Goblin Engineer^0^s
1ht|Buzz Saw|d|s||||d^36^Sneed^41.46^0^s
1hz|Goblin Mail Leggings|dw|s||||d^36^Mr. Smite^7.32^0^s~d^36^Cookie^4.88^0^s
1i0|Metalworking Gloves|dw|s||||d^36^Gilnid^14.63^0^s~m^1731^Goblin Craftsman^0^s
1i1|Woodworking Gloves|dw|s||||d^36^Sneed^7.32^0^s~m^641^Goblin Woodcarver^0^s
1i7|Blackwater Cutlass|dw|s||||d^36^Mr. Smite^9.76^0^s~m^657^Defias Pirate^0^s
1ib|Dragonmaw Chain Boots|w|s||||m^271351^Dragonmaw Reclaimer^0^s~m^1035^Dragonmaw Swamprunner^0^s
1ie|Petrified Shinbone|w|s||||m^625^Undead Dynamiter^0^s
1if|Cold Iron Pick|dw|s||||d^36^^0^0^s~m^623^Skeletal Miner^0^s
1il|White Wolf Gloves|Rw|s||||R^1132^Timber^0^s
1iu|Mindthrust Bracers|dw|||||d^33^Razorclaw the Butcher^0.02^0^k~d^33^Baron Silverlaine^0.02^0^k
1iv|Pysan's Old Greatsword|dw|s||||d^47^^0^0^s~m^6035^Razorfen Stalker^0^s
1iw|Slaghammer|dw|s||||m^4523^Razorfen Groundshaker^0^s~m^4538^Kraul Bat^0^s
1iy|Wolfclaw Gloves|dw|s||||m^4442^Razorfen Defender^0^s~m^4525^Razorfen Earthbreaker^0^s
1iz|Wall of the Dead|w|s||||m^5277^Nightmare Scalebane^0^s~m^8438^Hakkari Bloodkeeper^0^s
1j0|Underworld Band|w|s||||m^1558^Silverback Patriarch^0^s
1j1|Icemail Jerkin|w|s||||m^1489^Zanzil Hunter^0^s~m^2923^Mangy Silvermane^0^s
1j2|Nightblade|w|s||||m^2686^Witherbark Broodguard^0^s~m^5650^Sandfury Witch Doctor^0^s
1j8|Chief Brigadier Gauntlets|Rwx|s||||m^263899^NPC 263899^0^s~m^780^Skullsplitter Mystic^0^s
1ja|Ballast Maul|dwx|sr||||d^189^^0^0^s~d^129^^0^0^s
1jc|Swampchill Fetish|dw|||||d^189^Houndmaster Loksey^0.01^0^k~d^189^Herod^0.01^0^k
1jd|Ogremind Ring|w|s||||m^2567^Boulderfist Magus^0^s~m^2570^Boulderfist Shaman^0^s
1je|Ebonclaw Reaver|dwx|sr||||d^349^^0^0^s~m^12220^Constrictor Vine^0^s
1jg|Voodoo Band|w|s||||m^660^Bloodscalp Witch Doctor^0^s
1jk|Archeus|q|s|a|||q^231^A Daughter's Love^30^a^s^1431^74.3^46.5^k
1jv|Twisted Sabre|Rw|s||||m^1706^Defias Prisoner^0^s~m^2266^Hillsbrad Farmer^0^s
1k1|Glowing Leather Bracers|w|s||||m^785^Skeletal Warder^0^s
1k2|Skeletal Longsword|w|s||||m^1110^Skeletal Raider^0^s
1k4|Hollowfang Blade|w|s||||m^539^Pygmy Venom Web Spider^0^s
1k5|Green Carapace Shield|w|s||||m^569^Green Recluse^0^s
1k8|Espadon|v|s||||V^3491^6078^^s
1k9|Bearded Axe|v|s||||V^3491^5304^^s
1ka|Rock Hammer|v|s||||V^3491^6286^^s
1kb|Scimitar|v|s||||V^3491^3815^^s
1kc|Hammer|v|s||||V^3491^5065^^s
1kd|Cleaver|v|s||||V^3491^4419^^s
1ke|Gnarled Staff|v|s||||V^3491^5544^^s
1kg|Gallan Cuffs|q|s|h|||q^1164^To Steal From Thieves^31^h^s^1458^64^49.3^k
1kh|Ambassador's Boots|Q|s|a|||q^377^Crime and Punishment^22^a^s^1431^72^47.8^k
1ki|Scholarly Robes|dw|s||||d^48^^0^0^s~m^4809^Twilight Acolyte^0^s
1kj|Sword of the Night Sky|Rw|s||||R^5847^Heggin Stonewhisker^0^s
1kk|Dusty Mining Gloves|Q|s|a|||q^168^Collecting Memories^14^a^s^1453^70.2^40.9^k
1kl|Tunneler's Boots|Q|s|a|||q^168^Collecting Memories^14^a^s^1453^70.2^40.9^k
1kn|Plains Ring|dw|s||||d^47^^0^0^s~m^4442^Razorfen Defender^0^s
1ko|Troll Protector|dx|||||d^209^Chief Ukorz Sandscalp^0.02^0^k~d^209^Witch Doctor Zum'rah^0.02^0^k
1kp|Tunic of Westfall|Q|s|a|||q^166^The Defias Brotherhood^17^a^s^1436^56.3^47.6^k
1kq|Staff of Westfall|Q|s|a|||q^166^The Defias Brotherhood^17^a^s^1436^56.3^47.6^k
1kr|Ring of Forlorn Spirits|q|s|a|||q^98^The Legend of Stalvan^30^a^s^1431^73.5^46.8^k
1ks|Crescent of Forlorn Spirits|q|s|a|||q^98^The Legend of Stalvan^30^a^s^1431^73.5^46.8^k
1kv|Anvilmar Hand Axe|q|s|a|||q^182^The Troll Cave^1^a^s^1426^25^75.7^k
1kw|Anvilmar Hammer|q|s|a|4924||q^182^The Troll Cave^1^a^s^1426^25^75.7^k
1l2|Trogg Hand Axe|w|s||||m^1718^Rockjaw Raider^2.04^s
1l3|Small Wooden Hammer|w|s||||m^80^Kobold Laborer^2.04^s
1l5|Pitted Defias Shortsword|w|s||||m^38^Defias Thug^1.96^s~m^251160^Al'Aketh Convert^0^s
1l7|Sentry Cloak|dw|s||||d^90^^0^0^s~m^436^Blackrock Shadowcaster^0^s
1le|Skull Hatchet|w|s||||m^1115^Rockjaw Skullthumper^4^s
1lf|Frostbit Staff|w|s||||m^1117^Rockjaw Bonesnapper^7.98^s
1lh|Black Bear Hide Vest|Rw|s||||R^1130^Bjarn^0^s
1lk|Dwarven Magestaff|Rdwx|sr||||d^48^Twilight Lord Kelris^3.85^0^s~d^90^^0^0^s
1ll|Dwarven Hatchet|dw|sr||||d^389^Taragaman the Hungerer^10^0^s~d^3065^Infurnus^7.69^0^s
1lm|Solid Shortblade|Q|s|a|||q^214^Red Silk Bandanas^14^a^s
1ln|Priest's Mace|dw|sr||||d^389^^0^0^s~m^11322^Searing Blade Cultist^0^s
1lp|Magician Staff|dwx|sr||||d^47^Roogug^8^0^s~d^2959^Fel Ancient^4.76^0^s
1lq|Northern Shortsword|dw|sr||||d^36^Sneed^9.76^0^s~d^36^Gilnid^7.32^0^s
1lr|Sergeant's Warhammer|dw|sr||||d^36^Rhahk'Zor^12.2^0^s~d^389^Taragaman the Hungerer^6.67^0^s
1ls|Hillborne Axe|dwx|sr||||d^189^Interrogator Vishas^5.13^0^s~d^90^Mekgineer Thermaplugg^0^0^s
1lz|Hard Crawler Carapace|w|s||||m^830^Sand Crawler^0^s
1m0|Long Crawler Limb|w|||||w^0^0^k
1m1|Scrimshaw Dagger|Q|s|a|||q^214^Red Silk Bandanas^14^a^s
1ma|Double-barreled Shotgun|w|s||||m^1052^Dark Iron Saboteur^0^s~m^6207^Caverndeep Ambusher^0^s
1mb|Dwarven Hand Cannon|w|s||||m^9096^Rage Talon Dragonspawn^0^s~m^9819^Blackhand Veteran^0^s
1mc|Precisely Calibrated Boomstick|u|||||
1mk|Frostmane Leather Vest|w|s||||m^706^Frostmane Troll Whelp^0.97^s
1ml|Frostmane Chain Vest|w|s||||m^808^Grik'nir the Cold^0.83^s
1mm|Light Magesmith Robe|w|s||||m^946^Frostmane Novice^1.13^s
1mo|Lumberjack Jerkin|w|s||||m^1689^Scarred Crag Boar^5^s
1mq|Snowy Robe|w|||||m^1133^Starving Winter Wolf^3.97^k
1mt|Thin Cloth Shoes|v|s||||V^251365^36^^s
1mv|Thin Cloth Gloves|v|s||||V^251365^24^^s
1mw|Thin Cloth Pants|v|s||||V^251365^50^^s
1mx|Thin Cloth Armor|v|s||||V^251365^50^^s
1my|Cracked Leather Belt|v|s||||V^251365^32^^s
1mz|Cracked Leather Boots|v|s||||V^251365^48^^s
1n0|Cracked Leather Bracers|v|s||||V^251365^32^^s
1n1|Cracked Leather Gloves|v|s||||V^251365^32^^s
1n2|Cracked Leather Pants|v|s||||V^251365^59^^s
1n3|Cracked Leather Vest|v|s||||V^251365^60^^s
1n5|Large Round Shield|vw|s||||V^251965^77^^s~m^11040^Watcher Brownell^0.02^k
1n7|Shortsword|v|s||||V^251364^54^^s
1n8|Short Staff|v|s||||V^251364^102^^s
1na|Hand Axe|v|s||||V^251364^82^^s
1nd|Whittling Knife|q|s|h|||q^757^Rite of Strength^1^h^s^1412^42.5^90.1^k
1nf|Dirk|v|s||||V^251364^57^^s
1ng|Carving Knife|w|sr||||m^95^Defias Smuggler^0^s~m^448^Hogger^0^s
1nh|Cuirboulli Vest|v|s||||V^275598^5223^^s
1ni|Cuirboulli Belt|v|s||||V^275598^2620^^s
1nj|Cuirboulli Boots|vw|s||||V^275598^3944^^s
1nl|Cuirboulli Gloves|v|s||||V^275598^2648^^s
1nm|Cuirboulli Pants|v|s||||V^275598^4809^^s
1no|Polished Scale Belt|v|s||||V^4085^2907^^s
1np|Polished Scale Boots|v|s||||V^4085^4397^^s
1nq|Polished Scale Bracers|v|s||||V^4085^2930^^s
1nr|Polished Scale Gloves|v|s||||V^4085^2941^^s
1ns|Polished Scale Leggings|v|s||||V^4085^5906^^s
1nt|Polished Scale Vest|v|s||||V^4085^5927^^s
1nw|Padded Boots|v|s||||V^2849^3077^^s
1ny|Padded Gloves|v|s||||V^2849^2066^^s
1nz|Padded Pants|v|s||||V^2849^4148^^s
1o0|Padded Armor|v|s||||V^2849^4163^^s
1o3|Shadowblade|x|||||x^16885^Heavy Junkbox^k
1o4|Gut Ripper|wx|s||||m^5239^Gordunni Mage-Lord^0^s~m^5649^Sandfury Blood Drinker^0^s
1o6|Foreman's Leggings|w|s||||m^626^Foreman Thistlenettle^0^s
1o7|Foreman's Gloves|w|s||||m^626^Foreman Thistlenettle^0^s
1o8|Foreman's Boots|w|s||||m^626^Foreman Thistlenettle^0^s
1o9|Buzzer Blade|d|s||||d^36^Sneed^24.39^0^s
1oc|Rustic Belt|q|s|a|4913||q^170^A New Threat^1^a^s^1426^29.7^71.3^k
1od|Old Leather Belt|q||h|2186||q^376^The Damned^2^h^s^1420^30.9^66.1^k
1oq|Outfitter Belt|q|s|a|2173||q^21^Skirmish at Echo Ridge^1^a^s^1429^48.9^41.6^k
1oy|Diamond Hammer|w|sU||||m^345^Bellygrub^0^s~m^1022^Mottled Scytheclaw^0^s
1oz|Anvilmar Knife|q|s|a|3268||q^182^The Troll Cave^1^a^s^1426^25^75.7^k
1p7|Brashclaw's Chopper|Rw|s||||R^506^Sergeant Brashclaw^0^s
1p8|Brashclaw's Skewer|w|s||||w^0^0^k
1p9|Duskbringer|dw|||||d^33^Razorclaw the Butcher^0.02^0^k~d^33^Baron Silverlaine^0.02^0^k
1pb|Jambiya|v|s||||V^3534^2390^^s
1pc|Poniard|v|s||||V^3491^3650^^s
1pd|Kris|v|s||||V^4086^7115^^s
1pm|Craftsman's Dagger|q|s|a|||q^417^A Pilot's Revenge^8^a^s^1426^79.7^36.2^k
1ps|Militia Dagger|q|s|a|257283||q^18^Brotherhood of Thieves^2^a^s^1429^48.1^42.9^k
1pv|Heavy Ogre War Axe|w|s||||w^0^0^k
1py|Gloves of Brawn|q|s|h|||q^501^Elixir of Pain^21^h^s^1424^61.5^19.2^k
1pz|Inferno Robe|q|s|h|||q^566^WANTED: Baron Vardus^35^h^s^1424^62.5^20.7^k
1q0|Dark Runner Boots|w|s||||m^205^Nightbane Dark Runner^0^s
1q2|Nightwalker Armor|w|s||||m^920^Nightbane Tainted One^0^s
1q3|Brackclaw|Rw|s||||R^520^Brack^0^s
1q4|Blackfang|w|sU||||m^1069^Crimson Whelp^0^s~m^2268^Hillsbrad Footman^0^s
1q5|Patched Pants|q|s|a|||q^59^Cloth and Leather Armor^7^a^s^1429^42.2^65.9^k
1q6|Urchin's Pants|q|s|a|||q^11^Riverpaw Gnoll Bounty^6^a^s^1429^24.3^74.5^k
1q8|Rugged Cape|q|s|a|||q^385^Crocolisk Hunting^10^a^s^1432^81.8^61.8^k
1q9|Desperado Cape|w|||||w^0^0^k
1qb|Hand of Edward the Odd|w|U||||w^0^0^k
1qc|Krol Blade|w|s||||m^7100^Warpwood Moss Flayer^0^s~m^250023^Blackmaw Thrall^0^s
1qd|Helm of Narv|w|s||||m^9693^Bloodaxe Evoker^0^s~m^10469^Scholomance Adept^0^s
1qe|Myrmidon's Signet|dw|sU||||d^229^^0^0^s~m^9818^Blackhand Summoner^0^s
1qh|Militia Buckler|q|s|a|||q^11^Riverpaw Gnoll Bounty^6^a^s^1429^24.3^74.5^k
1qm|Icepane Warhammer|Rw|s||||R^1119^Hammerspine^0^s
1qo|Skeletal Club|w|s||||m^1715^Defias Insurgent^0^s~m^6329^Irradiated Pillager^0^s
1qq|Frostmane Shortsword|w|s||||m^1120^Frostmane Troll^7.98^s
1qr|Frostmane Club|w|s||||m^1121^Frostmane Snowstrider^8.04^s
1qu|Mark of Kern|dw|s||||m^4302^Scarlet Champion^0^s~d^189^Houndmaster Loksey^0.01^0^k
1qw|Mantle of Thieves|dw|s||||m^4442^Razorfen Defender^0^s~d^47^Overlord Ramtusk^0.03^0^k
1qx|Stonesplinter Axe|w|s||||m^1163^Stonesplinter Skullthumper^0^s
1qy|Stonesplinter Dagger|w|s||||m^1166^Stonesplinter Seer^0^s
1qz|Stonesplinter Mace|w|s||||m^1197^Stonesplinter Shaman^0^s
1r0|Stonesplinter Blade|w|s||||m^1162^Stonesplinter Scout^4.08^s~m^1161^Stonesplinter Trogg^3.96^s
1r3|Staff of the Blessed Seer|dw|s||||d^48^^0^0^s~m^4809^Twilight Acolyte^0^s
1r6|Sapper's Gloves|w|||||w^0^0^k
1r8|Swampwalker Boots|dwx|s||||d^33^^0^0^s~m^255770^Redridge Mystic^0^s
1r9|Necromancer Leggings|wx|s||||m^2242^Syndicate Spy^0^s~m^2563^Plains Creeper^0^s
1ra|Forest Tracker Epaulets|w|s||||o^Solid Chest^0^s~w^0^0^k
1rc|Kam's Walking Stick|d|s||||d^34^Kam Deepfury^27.59^0^s~d^34^Targorr the Dread^3.03^0^s
1rd|Rodentia Flint Axe|w|s||||m^1176^Tunnel Rat Forager^0^s~m^1202^Tunnel Rat Kobold^0^s
1re|Rodentia Shortsword|w|s||||m^1172^Tunnel Rat Vermin^4.1^s~m^1173^Tunnel Rat Scout^3.9^s
1rf|Rat Cloth Belt|w|s||||m^1177^Tunnel Rat Surveyor^0^s
1rg|Rat Cloth Cloak|Rw|s||||R^1425^Grizlak^0^s
1rn|Kang the Decapitator|dw|s||||d^230^^0^0^s~m^8890^Anvilrage Warden^0^s
1ro|Necrology Robes|dw|||||d^33^Razorclaw the Butcher^0.02^0^k~d^33^Baron Silverlaine^0.02^0^k
1rv|Burning War Axe|w|s||||m^2358^Dalaran Summoner^0^s~m^7873^Razorfen Battleguard^0^s
1rw|Embossed Leather Vest|c|s||||c^Leatherworking^40^2160^f
1ry|Handstitched Leather Boots|c|s||||c^Leatherworking^1^2149^f
1rz|Handstitched Leather Pants|c|s||||c^Leatherworking^15^2153^f
1s3|Fine Leather Boots|c|s||||c^Leatherworking^65^2158^f
1s4|Fine Leather Cloak|c|s||||c^Leatherworking^70^2159^f
1s5|Embossed Leather Boots|c|s||||c^Leatherworking^55^2161^f
1s6|Embossed Leather Cloak|c|s||||c^Leatherworking^60^2162^f
1s7|White Leather Jerkin|c|s||||c^Leatherworking^40^2163^f
1s8|Fine Leather Gloves|c|s||||c^Leatherworking^50^2164^f
1sb|Gray Leather Boots|c|s||||c^Leatherworking^100^2167^f
1sc|Dark Leather Cloak|c|s||||c^Leatherworking^110^2168^f
1sd|Dark Leather Tunic|c|s||||c^Leatherworking^75^2169^f
1sm|Ivy-weave Bracers|q|s|a|||q^315^The Perfect Stout^5^a^s^1426^30.2^45.8^k
1sn|Sturdy Leather Bracers|Rw|s||||m^480^Rusty Harvest Golem^2.03^s~R^276061^Decrepit Harvester^0^s
1tm|Worn Wooden Shield|v|s|a|||V^252000^7^a^s
1to|Woven Vest|v|s|h|||V^3166^296^h^s
1tq|Woven Pants|v|s|h|||V^3166^298^h^s
1tr|Woven Boots|v|s|h|||V^3166^223^h^s
1tt|Woven Gloves|v|s|h|||V^3166^150^h^s
1tu|Battered Leather Harness|v|s|h|||V^3166^377^h^s
1tv|Battered Leather Belt|v|s|h|||V^3166^189^h^s
1tw|Battered Leather Pants|v|s|h|||V^3166^343^h^s
1tx|Battered Leather Boots|v|s|h|||V^3166^259^h^s
1ty|Battered Leather Bracers|v|s|h|||V^3166^173^h^s
1tz|Battered Leather Gloves|v|s|h|||V^3166^173^h^s
1u0|Worn Heater Shield|v||h|1201||V^3167^447^h^s
1u3|Tarnished Chain Vest|vw|s||||V^251965^75^^s~m^11040^Watcher Brownell^0.02^k
1u4|Tarnished Chain Belt|vw|s||||V^251965^37^^s~m^11040^Watcher Brownell^0.02^k
1u5|Tarnished Chain Leggings|vw|s||||V^251965^75^^s~m^11040^Watcher Brownell^0.02^k
1u7|Tarnished Chain Boots|vw|s||||V^251965^57^^s~m^11040^Watcher Brownell^0.02^k
1u8|Tarnished Chain Bracers|vw|s||||V^251965^37^^s~m^11040^Watcher Brownell^0.02^k
1u9|Tarnished Chain Gloves|vw|s||||V^251965^37^^s~m^11040^Watcher Brownell^0.02^k
1ua|Rusted Chain Vest|v|s|h|||V^3161^77^h^s
1ub|Rusted Chain Belt|v|s|h|||V^3161^38^h^s
1uc|Rusted Chain Leggings|v|s|h|||V^3161^77^h^s
1ud|Rusted Chain Boots|v|s|h|||V^3161^59^h^s
1ue|Rusted Chain Bracers|v|s|h|||V^3161^38^h^s
1uf|Rusted Chain Gloves|v|s|h|||V^3161^38^h^s
1ug|Light Mail Armor|v|s||||V^4164^413^^s
1uh|Light Mail Belt|v|s||||V^4164^206^^s
1ui|Light Mail Leggings|v|s||||V^4164^416^^s
1uj|Light Mail Boots|v|s||||V^4164^322^^s
1uk|Light Mail Bracers|vw|s||||V^4164^215^^s~m^299^Young Wolf^0.02^k
1ul|Light Mail Gloves|v|s||||V^4164^215^^s
1um|Light Chain Armor|vw|s||||V^3167^434^h^s~m^299^Young Wolf^0.02^k
1un|Light Chain Belt|v|s|h|||V^3167^217^h^s
1uo|Light Chain Leggings|v|s|h|||V^3167^437^h^s
1up|Light Chain Boots|v|s|h|||V^3167^330^h^s
1uq|Light Chain Bracers|v|s|h|||V^3167^219^h^s
1ur|Light Chain Gloves|v|s|h|||V^3167^220^h^s
1v5|Augmented Chain Vest|v|s||||V^2845^15673^^s
1v6|Augmented Chain Leggings|v|s||||V^2845^15731^^s
1v9|Augmented Chain Bracers|v|s||||V^2845^7952^^s
1va|Augmented Chain Gloves|v|s||||V^2845^7981^^s
1vb|Brigandine Vest|v|s||||V^8129^42770^^s
1vd|Brigandine Leggings|v|s||||V^8129^43077^^s
1vg|Brigandine Gloves|v|s||||V^8129^20222^^s
1vh|Russet Vest|vw|s||||V^2849^10138^^s
1vj|Russet Pants|vw|s||||V^2849^10215^^s
1vm|Russet Gloves|vw|s||||V^2849^5165^^s
1vn|Embroidered Armor|v|s||||V^12023^27683^^s
1vp|Embroidered Pants|v|s||||V^12023^27890^^s
1vs|Embroidered Gloves|v|s||||V^12023^14099^^s
1vx|Large Metal Shield|v|s||||V^3493^3433^^s
1vy|Kite Shield|v|s||||V^28990^6182^^s
1w0|Heavy Pavise|v|s||||V^2845^16158^^s
1w3|Crested Heater Shield|v|s||||V^8129^43629^^s
1wf|Studded Doublet|v|s||||V^4236^13695^^s
1wl|Studded Gloves|v|s||||V^4236^6334^^s
1wm|Reinforced Leather Vest|v|s||||V^12023^33952^^s
1wr|Reinforced Leather Gloves|v|s||||V^12023^17298^^s
1wv|Broad Axe|v|s||||V^251364^107^^s
1ww|Large Club|v|s||||V^251364^72^^s
1x4|Gladius|vw|s||||V^257422^536^^s~m^2265^Hillsbrad Apprentice Blacksmith^2^k
1x5|Two-handed Sword|vw|s||||V^257422^342^^s~m^2265^Hillsbrad Apprentice Blacksmith^2^k
1x6|Tomahawk|vw|s||||V^257422^540^^s~m^2265^Hillsbrad Apprentice Blacksmith^2^k
1x7|Large Axe|vw|s||||V^257422^484^^s~m^2265^Hillsbrad Apprentice Blacksmith^2^k
1x8|Cudgel|vw|s||||V^257422^284^^s~m^2265^Hillsbrad Apprentice Blacksmith^2^k
1x9|Wooden Mallet|vw|s||||V^257422^701^^s~m^2265^Hillsbrad Apprentice Blacksmith^2^k
1xa|Stiletto|vw|s||||V^257422^401^^s~m^2265^Hillsbrad Apprentice Blacksmith^2^k
1xb|Walking Stick|vw|s||||V^256507^504^^s~m^2265^Hillsbrad Apprentice Blacksmith^2^k
1xk|Worn Shortbow|v|s||||V^12029^29^^s
1xl|Polished Shortbow|v|s||||V^12029^60^^s
1xm|Hornwood Recurve Bow|v|s||||V^12029^285^^s
1xn|Laminated Recurve Bow|v|s||||V^12029^1751^^s
1xp|Ornate Blunderbuss|v|s||||V^1243^414^^s
1xq|Solid Blunderbuss|v|s||||V^1243^41^^s
1xr|Hunter's Boomstick|v|s||||V^7976^1324^^s
1y0|Broadsword|v|s||||V^255897^24628^^s
1y1|Flamberge|v|s||||V^255897^30896^^s
1y2|Crescent Axe|v|s||||V^255897^22548^^s
1y3|Bullova|v|s||||V^255897^28285^^s
1y4|Truncheon|v|s||||V^255897^19192^^s
1y7|Battle Staff|v|s||||V^255897^29356^^s
1y9|Zweihander|v|s||||V^12024^65031^^s
1ya|Francisca|v|s||||V^12024^52219^^s
1yb|Great Axe|v|s||||V^12024^56169^^s
1yc|Morning Star|v|s||||V^12024^52608^^s
1yd|War Maul|v|s||||V^12024^61107^^s
1ye|Rondel|v|s||||V^12024^45431^^s
1yp|Malleable Chain Leggings|q|s|a|||q^471^Apprentice's Duties^21^a^s^1437^8.5^55.8^k
1yq|Royal Frostmane Girdle|Rw|s||||R^1260^Great Father Arctikus^0^s
1yr|Boar Handler Gloves|q|s|a|4910||q^179^Dwarven Outfitters^1^a^s^1426^29.9^71.3^k
1yt|Staff of the Shade|dw|s||||m^4437^Razorfen Warden^0^s~d^47^Overlord Ramtusk^0.03^0^k
1z8|Elven Spirit Claws|rwx|s||||m^13596^Rotgrip^0^s~d^249^Onyxia^2.52^1^k
1z9|Rod of Molten Fire|wx|||||x^6827^Box of Supplies^k~w^0^0^k
1zb|Evocator's Blade|dw|s||||d^48^^0^0^s~m^4805^Blackfathom Sea Witch^0^s
1zc|Brown Linen Vest|c|s||||c^Tailoring^10^2385^f
1zd|Linen Boots|c|s||||c^Tailoring^65^2386^f
1ze|Linen Cloak|c|s||||c^Tailoring^1^2387^f
1zf|Viny Wrappings|q|s|a|||q^932^Twisted Hatred^4^a^s^1438^55.5^56.9^k
1zg|Red Linen Robe|c|s||||c^Tailoring^25^2389^f
1zm|Barbaric Linen Vest|c|s||||c^Tailoring^65^2395^f
1zo|Reinforced Linen Cape|c|s||||c^Tailoring^60^2397^f
1zq|Green Woolen Vest|c|s||||c^Tailoring^85^2399^f
1zr|Woolen Boots|c|s||||c^Tailoring^95^2401^f
1zs|Woolen Cape|c|s||||c^Tailoring^75^2402^f
1zt|Gray Woolen Robe|c|s||||c^Tailoring^80^2403^f
20k|Plain Robe|v|s||||V^5156^163^^s
20l|Double-Stitched Robes|v|s||||V^5156^607^^s
20m|Robe of Apprenticeship|v|s||||V^5156^1161^^s
20n|Chromatic Robe|v|s||||V^5156^5091^^s
20o|Shimmering Silk Robes|v|s||||V^5156^2659^^s
20p|Burning Robes|v|s||||V^5156^10991^^s
20q|Silver Dress Robes|v|s||||V^5156^26639^^s
20s|Augural Shroud|w|s||||m^4684^Nether Sorceress^0^s
20t|Cowl of Necromancy|w|||||w^0^0^k
20u|Nimar's Tribal Headdress|Rw|s||||R^2606^Nimar the Slayer^0^s
20v|Holy Diadem|w|||||w^0^0^k
214|Curved Dagger|dw|sr||||d^3065^Plunder^8^0^s~d^2999^Witherfang^6.9^0^s
22q|Latched Belt|q|s|a|||q^3905^Grape Manifest^2^a^s^1429^50.7^39.4^k
22r|Outfitter Boots|q|s|a|||q^21^Skirmish at Echo Ridge^1^a^s^1429^48.9^41.6^k
22u|Settler's Leggings|q|s|h|||q^3281^Stolen Silver^13^h^s^1413^51.9^30.3^k
23l|Holy Shroud|wx|s||||m^681^Young Stranglethorn Tiger^0^s~m^2377^Torn Fin Tidehunter^0^s
24i|Tarnished Bastard Sword|w|s||||m^1506^Scarlet Convert^1.9^s
25s|Black Velvet Robes|w|s||||m^1706^Defias Prisoner^0^s~m^2268^Hillsbrad Footman^0^s
25t|Blade of Hanna|w|||||w^0^0^k
25x|Yeti Fur Cloak|q|s|a|||q^565^Bartolo's Yeti Fur Cloak^29^a^s^1424^49.5^55.6^k
25z|Guillotine Axe|dw|||||d^33^Razorclaw the Butcher^0.02^0^k~d^33^Baron Silverlaine^0.02^0^k
267|Curve-bladed Ripper|w|s||||m^12220^Constrictor Vine^0^s~m^255267^NPC 255267^0^s
268|Death Speaker Scepter|d|s||||d^47^Death Speaker Jargba^46.43^0^s
269|Soft Leather Tunic|q|s|a|||q^314^Protecting the Herd^7^a^s
26a|Stretched Leather Trousers|q|s|h|||q^452^Pyrewood Ambush^12^h^s^1421^46.5^74.3^k
26b|Cross Dagger|dwx|sr||||d^47^Overlord Ramtusk^10^0^s~d^2959^Arcane Anomaly^5^0^s
26d|Mo'grosh Masher|Rw|s||||m^1179^Mo'grosh Enforcer^0^s~R^14267^Emogg the Crusher^0^s
26e|Mo'grosh Toothpick|w|s||||m^1178^Mo'grosh Ogre^0^s
26f|Mo'grosh Can Opener|w|s||||m^1180^Mo'grosh Brute^0^s
26g|Hurricane|w|s||||m^9416^Scarshield Worg^0^s
26h|Bow of Searing Arrows|w|s||||m^1489^Zanzil Hunter^0^s~m^262477^Cinderscale Warrior^0^s
270|Copper Mace|c|s||||c^Blacksmithing^15^2737^f
271|Copper Axe|c|s||||c^Blacksmithing^20^2738^f
273|Copper Shortsword|c|s||||c^Blacksmithing^40^2739^f
274|Bronze Mace|c|s||||c^Blacksmithing^75^2740^f
275|Bronze Axe|c|||||c^Blacksmithing^85^2741^f
276|Bronze Shortsword|c|s||||c^Blacksmithing^95^2742^f
277|Copper Chain Belt|c|s||||c^Blacksmithing^35^2661^f
278|Copper Chain Pants|c|s||||c^Blacksmithing^40^2662^f
279|Copper Bracers|c|s||||c^Blacksmithing^1^2663^f
27a|Runed Copper Bracers|c|s||||c^Blacksmithing^90^2664^f
27k|Runed Copper Breastplate|c|s||||c^Blacksmithing^90^2667^f
27l|Rough Bronze Leggings|c|s||||c^Blacksmithing^95^2668^f
27m|Rough Bronze Cuirass|c|s||||c^Blacksmithing^105^2670^f
27n|Rough Bronze Bracers|c|||||c^Blacksmithing^115^2671^f
27o|Patterned Bronze Bracers|c|s||||c^Blacksmithing^120^2672^f
27p|Silvered Bronze Breastplate|c|s||||c^Blacksmithing^105^2673^f
27q|Shining Silver Breastplate|c|s||||c^Blacksmithing^135^2675^f
27x|Combatant Claymore|w|s||||m^587^Bloodscalp Warrior^0^s~m^2241^Syndicate Thief^0^s
27y|Bearded Boneaxe|Rw|s||||R^2108^Garneg Charskull^0^s
27z|Antipodean Rod|dw|sU||||d^48^Geilhast^3.7^0^s~m^1008^Mosshide Mongrel^0^s
28i|Mountaineer Chestpiece|w|s||||m^1196^Ice Claw Bear^5.24^s
28j|Wendigo Collar|w|||||w^0^0^k
28k|Stone Buckler|q|s|a|||q^287^Frostmane Hold^7^a^s^1426^46.7^53.8^k
28l|Mining Pick|dqvw|s||||q^79192^Stepping Stones^19^^s^1413^46.4^73.8^k~V^2684^10^^s
28m|Cloak of the Faith|q|s|a|||q^223^Worgen in the Woods^26^a^s^1431^75.3^47.9^k
28n|Daryl's Hunting Bow|q|s|a|||q^257^A Hunter's Boast^11^a^s^1432^83.4^65.3^k
28o|Daryl's Hunting Rifle|q|s|a|||q^257^A Hunter's Boast^11^a^s^1432^83.4^65.3^k
28p|Goat Fur Cloak|q|s|a|||q^315^The Perfect Stout^5^a^s^1426^30.2^45.8^k
28q|Darkshire Mail Leggings|Q|s|a|||q^377^Crime and Punishment^22^a^s^1431^72^47.8^k
28r|Dwarven Tree Chopper|q|s|a|||q^283^A Dark Threat Looms^16^a^s^1432^50.6^14.4^k
28s|Thornblade|q|s|a|||q^283^A Dark Threat Looms^16^a^s^1432^50.6^14.4^k
28u|Gold Militia Boots|q|s|a|||q^126^Howling in the Hills^20^a^s^1433^25.9^47.4^k
28v|Keller's Girdle|w|s||||m^615^Blackrock Tracker^0^s~m^2384^Starving Mountain Lion^0^s
28w|Claw of the Shadowmancer|w|sU||||m^2589^Syndicate Mercenary^0^s~m^13019^Burning Blade Seer^0^s
28x|Silk Mantle of Gamn|q|s|a|||q^299^Uncovering the Past^23^a^s^1437^38.8^52.3^k
28z|Taran Icebreaker|w|s||||m^8913^Twilight Emissary^0^s
290|Gold Lion Shield|q|s|a|||q^304^A Grim Task^29^a^s^1437^49.8^18.3^k
291|Tranquil Ring|q|s|a|||q^304^A Grim Task^29^a^s^1437^49.8^18.3^k
29h|Seal of Wrynn|q|s|a|||q^396^An Audience with the King^26^a^s^1453^57.6^47.9^k
29p|Prison Shank|d|s||||d^34^^0^0^s
29r|Eye of Paleth|q|s|a|||q^293^Cleansing the Eye^25^a^s^1437^10.6^60.5^k
29x|Mariner Boots|q|s|a|||q^286^Return the Statuette^20^a^s^1437^14^34.9^k
29y|Icicle Rod|q|s|a|||q^286^Return the Statuette^20^a^s^1437^14^34.9^k
29z|Ring of the Underwood|wx|sU||||m^939^Kurzen Elite^0^s~m^2588^Syndicate Prowler^0^s
2a1|Watch Master's Cloak|q|s|a|||q^55^Morbent Fel^27^a^s^1431^7.8^34.1^k
2a2|Night Watch Pantaloons|q|s|a|||q^55^Morbent Fel^27^a^s^1431^7.8^34.1^k
2a3|First Mate Hat|w|||||w^0^0^k
2a5|Journeyman's Vest|dw|s||||d^33^^0^0^s~m^515^Murloc Raider^0^s
2a7|Journeyman's Boots|vw|s||||V^251981^164^a^s~m^478^Riverpaw Outrunner^0^s
2a8|Journeyman's Gloves|w|s||||m^118^Prowler^0^s~m^478^Riverpaw Outrunner^0^s
2a9|Burnt Leather Vest|w|s||||m^95^Defias Smuggler^0^s~m^478^Riverpaw Outrunner^0^s
2aa|Burnt Leather Breeches|w|s||||m^95^Defias Smuggler^0^s~m^474^Defias Rogue Wizard^0^s
2ab|Burnt Leather Boots|w|s||||m^118^Prowler^0^s~m^478^Riverpaw Outrunner^0^s
2ac|Burnt Leather Gloves|Rw|s||||m^478^Riverpaw Outrunner^0^s~m^118^Prowler^0^s
2ad|Warrior's Tunic|w|s||||m^95^Defias Smuggler^0^s~m^478^Riverpaw Outrunner^0^s
2ae|Warrior's Pants|w|s||||m^478^Riverpaw Outrunner^0^s~m^480^Rusty Harvest Golem^0^s
2af|Warrior's Boots|w|s||||m^46^Murloc Forager^0^s~m^95^Defias Smuggler^0^s
2ag|Warrior's Gloves|w|s||||m^478^Riverpaw Outrunner^0^s~m^116^Defias Bandit^0^s
2ah|Spellbinder Vest|dw|s||||d^36^^0^0^s~m^449^Defias Knuckleduster^0^s
2ai|Spellbinder Pants|dwx|s||||d^36^Rhahk'Zor^4.88^0^s~d^36^Sneed^4.88^0^s
2aj|Spellbinder Boots|dvw|s||||V^251981^544^a^s~d^2999^^0^0^s
2ak|Spellbinder Gloves|dw|s||||d^3065^^0^0^s~m^114^Harvest Watcher^0^s
2al|Hunting Tunic|dw|s||||d^36^^0^0^s~m^598^Defias Miner^0^s
2am|Hunting Pants|Rdw|s||||d^3065^Infurnus^3.85^0^s~d^2999^Witherfang^3.45^0^s
2an|Hunting Boots|dwx|s||||d^3065^^0^0^s~m^114^Harvest Watcher^0^s
2ao|Hunting Gloves|dwx|s||||d^3065^Infurnus^3.85^0^s~d^2999^^0^0^s
2ap|Veteran Armor|dwx|s||||d^36^Rhahk'Zor^4.88^0^s~d^36^Sneed^4.88^0^s
2aq|Veteran Leggings|dw|s||||d^2999^Viktor the Vile^3.7^0^s~d^2999^Witherfang^3.45^0^s
2ar|Veteran Boots|dw|s||||d^3065^^0^0^s~m^114^Harvest Watcher^0^s
2as|Veteran Gloves|dw|s||||d^3065^Faldrim Anvilmar^3.57^0^s~m^114^Harvest Watcher^0^s
2at|Seer's Robe|Rdw|s||||d^33^^0^0^s~m^1417^Young Wetlands Crocolisk^0^s
2au|Seer's Pants|dw|s||||d^36^Rhahk'Zor^9.76^0^s~d^36^Sneed^4.88^0^s
2av|Seer's Boots|dw|s||||d^33^^0^0^s~d^36^^0^0^s
2aw|Seer's Gloves|dw|s||||d^33^Wolf Master Nandos^11.11^0^s~d^33^Rethilgore^5.56^0^s
2ax|Inscribed Leather Breastplate|dwx|s||||d^36^Rhahk'Zor^4.35^0^s~d^36^Mr. Smite^4.35^0^s
2ay|Inscribed Leather Pants|dwx|s||||d^33^^0^0^s~d^36^^0^0^s
2az|Inscribed Leather Boots|Rdw|s||||d^33^Rethilgore^8.33^0^s~d^36^^0^0^s
2b0|Inscribed Leather Gloves|dw|s||||d^33^Razorclaw the Butcher^5^0^s~d^36^^0^0^s
2b1|Burnished Tunic|dwx|s||||d^33^^0^0^s~d^36^Rhahk'Zor^0^0^s
2b2|Burnished Leggings|dwx|s||||d^33^^0^0^s~m^3875^Haunted Servitor^0^s
2b3|Burnished Boots|dwx|s||||d^36^Cookie^0^0^s~m^485^Blackrock Outrunner^0^s
2b4|Burnished Gloves|dw|s||||d^36^Edwin VanCleef^4.88^0^s~d^33^^0^0^s
2bc|Brood Mother Carapace|Rw|s||||R^471^Mother Fang^0^s
2bk|Wendigo Fur Cloak|Rw|s||||R^1137^Edan the Howler^0^s
2bu|Hide of Lupos|Rw|s||||R^521^Lupos^0^s
2bv|Noble's Robe|Rw|s||||R^599^Marisa du'Paige^0^s
2bw|Enduring Cap|wx|s||||m^4140^Scorpid Reaver^0^s
2bx|Ranger Bow|w|s||||m^1034^Dragonmaw Raider^0^s~m^2449^Citizen Wilkes^0^s
2by|Bluegill Breeches|w|s||||m^1028^Bluegill Muckdweller^0^s
2bz|Large Bore Blunderbuss|v|s||||V^260566^3771^^s
2c0|BKP 2700 "Enforcer"|v|s||||V^260566^7098^^s
2c2|Reinforced Bow|v|s||||V^12029^3812^^s
2c3|Heavy Recurve Bow|v|s||||V^12029^6349^^s
2cc|Heavy Shortbow|dw|s||||d^2999^Witherfang^6.9^0^s~d^2999^The Abandoned^3.45^0^s
2cd|Whipwood Recurve Bow|dwx|s||||d^90^Mekgineer Thermaplugg^0^0^s~d^189^^0^0^s
2cf|Short Ash Bow|dwx|s||||d^33^Razorclaw the Butcher^5.56^0^s~d^36^Gilnid^4.88^0^s
2cg|Hunter's Muzzle Loader|Rdw|s||||d^36^Gilnid^9.76^0^s~d^36^Edwin VanCleef^7.32^0^s
2ch|"Mage-Eye" Blunderbuss|Rdw|s||||d^189^^0^0^s~d^47^^0^0^s
2ci|BKP "Sparrow" Smallbore|Rdw|s||||d^90^Mekgineer Thermaplugg^3.57^0^s~d^47^Overlord Ramtusk^3.33^0^s
2cl|Lambent Scale Boots|dwx|s||||d^2959^^0^0^s~m^1018^Highland Razormaw^0^s
2cn|Lambent Scale Gloves|dwx|s||||d^90^^0^0^s~m^3863^Lupine Horror^0^s
2co|Lambent Scale Legguards|dwx|s||||d^34^Dextren Ward^7.41^0^s~d^2998^Saltspine^4.76^0^s
2cp|Lambent Scale Breastplate|dwx|s||||d^2998^Saltspine^4.76^0^s~d^90^Grubbis^3.7^0^s
2ct|Humbert's Chestpiece|w|s||||m^2344^Dun Garok Mountaineer^0^s
2cv|Forest Leather Chestpiece|dwx|s||||d^47^Aggem Thorncurse^6.67^0^s~d^90^^0^0^s
2cw|Forest Leather Pants|Rdwx|s||||d^2998^Saltspine^4.76^0^s~d^90^^0^0^s
2cx|Forest Leather Boots|dwx|s||||d^34^Dextren Ward^3.7^0^s~d^90^^0^0^s
2cy|Forest Leather Gloves|dwx|s||||d^2998^Saltspine^4.76^0^s~d^34^Bazil Thredd^3.7^0^s
2d5|Bright Boots|dwx|s||||d^34^^0^0^s~d^36^^0^0^s
2d6|Bright Gloves|dwx|s||||d^33^Wolf Master Nandos^5.56^0^s~d^33^Baron Silverlaine^0^0^s
2d7|Bright Pants|dwx|s||||d^2959^Mana Devourer^5.26^0^s~d^34^Dextren Ward^3.7^0^s
2d9|Bright Robe|dwx|s||||d^90^^0^0^s~m^1708^Defias Inmate^0^s
2da|Ensign Cloak|q|s|a|11847||q^6^Bounty on Garrick Padfoot^2^a^s
2dd|Smoldering Pants|w|s||||m^1069^Crimson Whelp^0^s
2de|Smoldering Gloves|w|s||||m^1043^Lost Whelp^0^s
2df|Eye of Flame|w|s||||m^9201^Spirestone Ogre Magus^0^s
2dg|Smoldering Boots|w|s||||m^1042^Red Whelp^0^s
2di|Naga Heartpiercer|d|s||||d^48^Lady Sarevess^28^0^s
2dj|Skorn's Rifle|q|s|h|||q^770^The Demon Scarred Cloak^7^h^s
2fj|Siege Brigade Vest|q|s|a|||q^419^The Lost Pilot^8^a^s^1426^83.8^39.2^k
2fk|Driving Gloves|q|s|a|||q^412^Operation Recombobulation^7^a^s^1426^45.9^49.3^k
2fl|Oil-stained Cloak|q|s|a|4933||q^412^Operation Recombobulation^7^a^s^1426^45.9^49.3^k
2fm|Thelsamar Axe|q|s|a|||q^297^Gathering Idols^13^a^s^1432^64.9^66.6^k
2fq|Burnt Hide Bracers|q|s|a|||q^416^Rat Catching^10^a^s^1432^34.4^47.6^k
2fs|Ironplate Buckler|q|s|a|||q^307^Filthy Paws^10^a^s^1432^24.8^18.2^k
2ft|Robe of the Keeper|q|s|a|||q^307^Filthy Paws^10^a^s^1432^24.8^18.2^k
2fy|Ironheart Chain|q|s|a|||q^307^Filthy Paws^10^a^s^1432^24.8^18.2^k
2gg|Hook Dagger|dw|sr||||d^36^Sneed^4.88^0^s~d^43^Lady Anacondra^4.44^0^s
2gh|Acrobatic Staff|Rdwx|sr||||d^70^Revelosh^9.52^0^s~d^90^^0^0^s
2gi|Viking Sword|dwx|sr||||d^2998^Shadetooth^5^0^s~d^2959^^0^0^s
2gj|Sacrificial Kris|Rdwx|sr||||d^209^Hydromancer Velratha^4.55^0^s~d^349^^0^0^s
2gk|Coral Claymore|Rw|s||||R^519^Slark^0^s
2gl|Wood Chopper|Rw|s||||m^524^Rockhide Boar^0^s~m^822^Young Forest Bear^0^s
2gm|Beatstick|w|s||||m^1548^Cursed Darkhound^0^s~m^116^Defias Bandit^0^s
2gn|Arced War Axe|d|s||||d^33^Commander Springvale^36.11^0^s
2go|Short Bastard Sword|Rdw|sr||||d^389^^0^0^s~m^504^Defias Trapper^0^s
2gp|Oak Mallet|dwx|sr||||d^33^Rethilgore^5.56^0^s~d^33^Baron Silverlaine^5.56^0^s
2gq|Black Malice|dw|s||||d^33^^0^0^s~m^3855^Shadowfang Darksoul^0^s
2gr|Barbaric Battle Axe|dw|sr||||d^33^Rethilgore^5.56^0^s~d^43^Lord Serpentis^4.88^0^s
2gs|Edged Bastard Sword|dw|sr||||d^36^Gilnid^7.32^0^s~d^43^Skum^5^0^s
2gt|Stonecutter Claymore|dwx|sr||||d^189^Interrogator Vishas^5.13^0^s~m^938^Kurzen Commando^0^s
2gv|Battle Slayer|dwx|sr||||d^33^Baron Silverlaine^8.33^0^s~d^43^Skum^5^0^s
2gw|Burnt Leather Bracers|w|s||||m^478^Riverpaw Outrunner^0^s~m^474^Defias Rogue Wizard^0^s
2gx|Barbarian War Axe|dwx|sr||||d^2959^Lyn the Ignored^12.5^0^s~d^2959^Atrexis the Grave Knight^4.76^0^s
2gy|Forest Leather Bracers|dwx|s||||d^189^Interrogator Vishas^4.17^0^s~d^90^^0^0^s
2gz|Dense Triangle Mace|wx|s||||m^1051^Dark Iron Dwarf^0^s
2h0|Deepwood Bracers|w|s||||m^2372^Mudsnout Gnoll^0^s
2h1|Inscribed Leather Bracers|dw|s||||d^36^^0^0^s~m^623^Skeletal Miner^0^s
2h2|Cavalier Two-hander|Rdwx|sr||||d^2959^Atrexis the Grave Knight^4.76^0^s~d^48^Old Serra'kis^4.76^0^s
2h3|Hunting Bracers|Rw|s||||m^95^Defias Smuggler^0^s~m^114^Harvest Watcher^0^s
2h4|Conk Hammer|dwx|sr||||d^349^^0^0^s~m^11789^Deep Borer^0^s
2h5|Ancient War Sword|q|s|a|||q^474^Defeat Nek'rosh^27^a^s^1437^47.5^46.8^k
2h6|Brutal War Axe|dwx|sr||||d^189^Herod^10^0^s~d^90^Crowd Pummeler 9-60^3.7^0^s
2h7|Burnished Bracers|dw|s||||d^43^Lord Pythas^4.65^0^s~d^33^^0^0^s
2h8|Lambent Scale Bracers|dwx|s||||d^34^Hamhock^3.45^0^s~d^33^Wolf Master Nandos^0^0^s
2h9|Veteran Bracers|wx|s||||m^454^Young Goretusk^0^s~m^263389^NPC 263389^0^s
2ha|Warrior's Bracers|w|s||||m^478^Riverpaw Outrunner^0^s~m^118^Prowler^0^s
2hd|Foreman Belt|q|s|a|||q^309^Protecting the Shipment^10^a^s^1432^52.2^69.4^k
2hj|Frostmane Scepter|w|||||w^0^0^k
2hk|Silver-lined Bracers|Rw|s||||R^1132^Timber^0^s
2hl|Bloodstained Knife|Rw|s||||R^1137^Edan the Howler^0^s
2hn|Nightbane Staff|Rw|s||||R^521^Lupos^0^s
2ho|Jimmied Handcuffs|d|s||||d^34^^0^0^s
2hp|Tarantula Silk Sash|Rw|s||||R^616^Chatter^0^s
2hq|Black Wolf Bracers|d|s||||d^33^Fenrus the Devourer^48.57^0^s
2hr|Cutthroat Pauldrons|Rw|s||||R^584^Kazon^0^s
2hv|Ring of Scorn|q|s|h|||q^530^A Husband's Revenge^15^h^s^1458^62.1^43.1^k
2ik|Scarlet Initiate Robes|w|s||||m^1507^Scarlet Initiate^1.1^s
2il|Webbed Cloak|w|s||||m^1688^Night Web Matriarch^78.7^s
2in|Webbed Pants|w|s||||m^1505^Night Web Spider^1.03^s
2ir|Forsaken Shortsword|q|s|h|||q^381^The Scarlet Crusade^2^h^s^1420^32.1^66^k
2is|Forsaken Dagger|q||h|2195||q^381^The Scarlet Crusade^2^h^s^1420^32.1^66^k
2iu|Flax Vest|q|s|h|||q^380^Night Web's Hollow^2^h^s
2iw|Zombie Skin Leggings|q||h|61||q^380^Night Web's Hollow^2^h^s
2ix|Rugged Mail Vest|q||h|10656||q^380^Night Web's Hollow^2^h^s
2iy|Flax Boots|q||h|6173||q^3901^Rattling the Rattlecages^1^h^s^1420^30.9^66.2^k
2iz|Flax Gloves|q||h|719||q^364^The Mindless Ones^1^h^s
2j0|Deathguard Buckler|q||h|5395||q^382^The Red Messenger^2^h^s^1420^32.1^66^k
2j1|Executor Staff|q|s|h|||q^382^The Red Messenger^2^h^s^1420^32.1^66^k
2j3|Battle Chain Boots|w|s||||m^3272^Kolkar Wrangler^0^s~m^3244^Greater Plainstrider^0^s
2j4|Battle Chain Bracers|w|s||||m^3207^Hexed Troll^0^s~m^2960^Prairie Wolf Alpha^0^s
2j5|Battle Chain Gloves|w|s||||m^256092^Shadowgale Shriekling^0^s~m^2177^Writhing Highborne^0^s
2j6|Battle Chain Pants|dw|s||||d^389^^0^0^s~m^3130^Thunder Lizard^0^s
2j7|Battle Chain Tunic|dw|s||||d^389^Jergosh the Invoker^6.67^0^s~d^389^Bazzalan^6.67^0^s
2j8|Tribal Boots|dw|s||||d^389^^0^0^s~m^2185^Darkshore Thresher^0^s
2j9|Tribal Bracers|w|s||||m^2020^Bloodfeather Wind Witch^0^s~m^2189^Vile Sprite^0^s
2ja|Tribal Gloves|dw|s||||d^389^^0^0^s~m^3267^Razormane Water Seeker^0^s
2jb|Tribal Pants|dw|s||||d^389^Oggleflint^3.33^0^s~m^3272^Kolkar Wrangler^0^s
2jc|Tribal Vest|dw|s||||d^389^^0^0^s~m^11322^Searing Blade Cultist^0^s
2jd|Ancestral Boots|w|s||||m^3244^Greater Plainstrider^0^s~m^3130^Thunder Lizard^0^s
2je|Ancestral Gloves|Rdw|s||||d^389^^0^0^s~m^3246^Fleeting Plainstrider^0^s
2jf|Ancestral Woollies|dw|s||||d^389^^0^0^s~m^2185^Darkshore Thresher^0^s
2jg|Ancestral Tunic|dw|s||||d^389^^0^0^s~m^11322^Searing Blade Cultist^0^s
2jq|Brackwater Boots|Rdw|s||||d^389^Bazzalan^3.33^0^s~m^11318^Ragefire Trogg^0^s
2jr|Brackwater Bracers|dw|s||||d^389^^0^0^s~m^3266^Razormane Defender^0^s
2js|Brackwater Gauntlets|dw|s||||d^389^Taragaman the Hungerer^3.33^0^s~m^2069^Moonstalker^0^s
2jt|Brackwater Leggings|dw|s||||d^389^Taragaman the Hungerer^3.33^0^s~m^3276^Witchwing Harpy^0^s
2ju|Brackwater Vest|dw|s||||d^43^Kresh^9.52^0^s~m^3640^Evolving Ectoplasm^0^s
2jv|Barbaric Cloth Boots|Rdw|s||||d^389^Oggleflint^3.33^0^s~m^3272^Kolkar Wrangler^0^s
2jw|Barbaric Cloth Gloves|Rdw|s||||d^389^Oggleflint^3.33^0^s~m^11322^Searing Blade Cultist^0^s
2jx|Barbaric Loincloth|dw|s||||d^389^Bazzalan^0^0^s~m^11318^Ragefire Trogg^0^s
2jy|Barbaric Cloth Vest|dw|s||||d^43^^0^0^s~m^5761^Deviate Shambler^0^s
2jz|Ceremonial Leather Ankleguards|dw|s||||d^389^Taragaman the Hungerer^6.67^0^s~m^3425^Savannah Prowler^0^s
2k0|Ceremonial Leather Bracers|dw|s||||d^389^^0^0^s~m^3266^Razormane Defender^0^s
2k1|Ceremonial Leather Harness|dw|s||||d^43^^0^0^s~m^3636^Deviate Ravager^0^s
2k2|Ceremonial Leather Gloves|dw|s||||d^389^^0^0^s~m^3385^Theramore Marine^0^s
2k3|Ceremonial Leather Loincloth|Rdw|s||||d^389^Taragaman the Hungerer^6.67^0^s~d^389^Jergosh the Invoker^6.67^0^s
2k7|Short Sabre|w|s||||m^1529^Bleeding Horror^8.06^s
2k9|Gray Fur Booties|w|s||||m^1549^Ravenous Darkhound^4.18^s
2ka|Wispy Cloak|Rw|s||||R^1531^Lost Soul^0^s
2kb|Ghostly Bracers|Rw|s||||R^1533^Tormented Spirit^0^s
2kc|Ghostly Mantle|Q|s|h|||q^1098^Deathstalkers in Shadowfang^20^h^s
2kd|Vile Fin Battle Axe|w|s||||m^1545^Vile Fin Muckdweller^8.12^s~m^250283^Vile Fin Attacker^0^s
2kf|Vile Fin Oracle Staff|w|s||||m^1544^Vile Fin Minor Oracle^8.12^s~m^250282^Vile Fin Seer^0^s
2kg|Spider Web Robe|w|s||||m^1555^Vicious Night Web Spider^5.03^s
2ki|Dargol's Hauberk|w|||||w^0^0^k
2kj|Melrache's Cape|w|s||||m^1665^Captain Melrache^4.08^s
2kk|Perrine's Boots|w|s||||m^1662^Captain Perrine^6.9^s
2km|Farmer's Shovel|Rqw|s||||q^79192^Stepping Stones^19^^s^1413^46.4^73.8^k~m^1934^Tirisfal Farmer^0^s
2kt|Gauntlets of Ogre Strength|w|s||||m^2562^Boulderfist Ogre^0^s~m^2564^Boulderfist Enforcer^0^s
2kw|Captain Sander's Sash|q|s||||q^140^Captain Sander's Hidden Treasure^11^^s^1436^40.6^17.1^k
2kx|Silk Wizard Hat|w|s||||m^2591^Syndicate Magus^0^s
2m8|Ringed Helm|Rw|s||||R^2108^Garneg Charskull^0^s
2mg|Lucine Longsword|Q|s|a|||q^386^What Comes Around...^22^a^s^1433^21.3^46.7^k
2mt|Doomspike|dw|s||||d^48^^0^0^s~m^4798^Fallenroot Shadowstalker^0^s
2mu|Crested Scepter|dw|s||||d^48^Ghamoo-ra^0^0^s~m^4805^Blackfathom Sea Witch^0^s
2mv|Staff of the Friar|dw|s||||d^48^^0^0^s~m^4799^Fallenroot Hellcaller^0^s
2mw|Martyr's Chain|dw|s||||m^4825^Aku'mai Snapjaw^0^s~d^48^Aku'mai^0.02^0^k
2mx|Onyx Claymore|dw|s||||m^4813^Twilight Shadowmage^0^s~d^48^Aku'mai^0.02^0^k
2n9|Guardsman Belt|w|s||||m^2427^Jailor Eston^0^s
2na|Sniper Rifle|dwx|sr||||d^209^Theka the Martyr^4.17^0^s~d^70^^0^0^s
2nb|Bone-studded Leather|q|s|a|||q^219^Missing In Action^20^a^s^1433^23.3^12.8^k
2nf|Zombie Skin Bracers|q|s|h|||q^374^Proof of Demise^5^h^s^1420^60.9^52^k
2nh|Clasped Belt|q|s|h|||q^374^Proof of Demise^5^h^s^1420^60.9^52^k
2nj|Zombie Skin Boots|q|s|h|||q^358^Graverobbers^4^h^s^1420^61.3^50.8^k
2nk|Bonecracker|q|s|h|||q^408^The Family Crypt^8^h^s^1420^61.3^50.8^k
2nm|Apprentice Sash|q|s|h|||q^369^A New Plague^6^h^s^1420^59.5^52.3^k
2nn|Ceremonial Tomahawk|q|s|h|||q^98435^Thunderhorn's Report^5^h^s^1412^47.5^63.6^k~q^760^Wildmane Cleansing^5^h^s^1412^47.5^63.6^k
2no|Tiller's Vest|q|s|h|||q^398^Wanted: Maggot Eye^6^h^s^1420^60.7^51.6^k
2nq|Darkwood Staff|q|s|h|||q^408^The Family Crypt^8^h^s^1420^61.3^50.8^k
2nt|Mystic Shawl|q|s|h|||q^452^Pyrewood Ambush^12^h^s^1421^46.5^74.3^k
2nu|Faerleia's Shield|q|s|h|||q^452^Pyrewood Ambush^12^h^s^1421^46.5^74.3^k
2nv|Nightglow Concoction|q|s|h|||q^451^A Recipe For Death^13^h^s^1421^42.9^40.9^k
2nw|Ceranium Rod|q|s|h|||q^480^The Weaver^17^h^s^1421^44^41^k
2nx|Quilted Bracers|q|s|h|||q^425^Ivar the Foul^10^h^s^1421^53.4^13.4^k
2ny|Reconnaissance Boots|q||h|15398||q^437^The Dead Fields^10^h^s^1421^43.4^40.9^k
2o1|Stamped Trousers|q|s|h|||q^491^Wand to Bethor^13^h^s^1421^65.3^24.8^k
2o2|Rugged Mail Gloves|q|s|h|||q^491^Wand to Bethor^13^h^s^1421^65.3^24.8^k
2o5|High Robe of the Adjudicator|q|s|h|||q^442^Assault on Fenris Isle^19^h^s
2o6|Talonstrike|q|s|h|||q^442^Assault on Fenris Isle^19^h^s
2o7|Silver Star|q|s||||q^1370^Stealing Supplies^30^^s^1443^36.3^79.2^k
2od|Copper Chain Boots|c|s||||c^Blacksmithing^20^3319^f
2of|Copper Chain Vest|cw|s||||c^Blacksmithing^30^3321^f
2og|Runed Copper Gauntlets|c|s||||c^Blacksmithing^40^3323^f
2oh|Runed Copper Pants|c|s||||c^Blacksmithing^45^3324^f
2oi|Gemmed Copper Gauntlets|c|sr||||c^Blacksmithing^35^3325^f
2oj|Cloak of Flames|w|||||w^0^0^k
2oo|Rough Bronze Shoulders|c|s||||c^Blacksmithing^110^3328^f
2op|Silvered Bronze Shoulders|c|s||||c^Blacksmithing^100^3330^f
2oq|Silvered Bronze Boots|c|s||||c^Blacksmithing^130^3331^f
2or|Silvered Bronze Gauntlets|c|s||||c^Blacksmithing^135^3333^f
2os|Green Iron Boots|c|s||||c^Blacksmithing^120^3334^f
2ot|Green Iron Gauntlets|c|s||||c^Blacksmithing^125^3336^f
2ov|Heavy Copper Broadsword|c|s||||c^Blacksmithing^90^3292^f
2ow|Copper Battle Axe|c|s||||c^Blacksmithing^35^3293^f
2ox|Thick War Axe|c|s||||c^Blacksmithing^70^3294^f
2oy|Deadly Bronze Poniard|c|||||c^Blacksmithing^100^3295^f
2oz|Heavy Bronze Mace|c|s||||c^Blacksmithing^130^3296^f
2p0|Mighty Iron Hammer|c|||||c^Blacksmithing^120^3297^f
2p1|Raptor's End|q|s|a|||q^296^Ormer's Revenge^24^a^s^1437^38.1^51.1^k
2pj|Cloak of the People's Militia|q|s|a|||q^153^Red Leather Bandanas^10^a^s^1436^54^52.9^k
2qr|Robe of Solomon|q|s|a|||q^219^Missing In Action^20^a^s^1433^23.3^12.8^k
2qs|Dread Mage Hat|q|s|a|||q^397^You Have Served Us Well^25^a^s^1453^40^85.2^k
2qu|Fen Keeper Robe|q|s|a|||q^275^Blisters on The Land^21^a^s
2qv|Night Watch Gauntlets|q|s|a|||q^245^Eight-Legged Menaces^17^a^s^1431^45.1^66.9^k
2qw|Mantle of Honor|q|s|a|||q^253^Bride of the Embalmer^25^a^s^1431^71.9^46.5^k
2qx|Resilient Poncho|q|s|a|||q^471^Apprentice's Duties^21^a^s^1437^8.5^55.8^k
2qy|Belt of Vindication|Q|s|a|||q^378^The Fury Runs Deep^22^a^s
2qz|Seafarer's Pantaloons|w|||||w^0^0^k
2r1|Beerstained Gloves|q|s|a|||q^466^Search for Incendicite^20^a^s^1426^49.6^48.5^k
2r2|Raptorbane Armor|q|s|a|||q^296^Ormer's Revenge^24^a^s^1437^38.1^51.1^k
2r3|Dwarven Fishing Pole|q|s|a|||q^150^Murloc Poachers^20^a^s
2r6|Bonegrinding Pestle|q|s|h|||q^99^Arugal's Folly^10^h^s^1421^44.2^39.9^k
2r7|Trogg Beater|w|||||w^0^0^k
2r8|Daryl's Shortsword|q|s|a|||q^258^A Hunter's Challenge^12^a^s^1432^83.5^65.3^k
2re|Harvester's Pants|q|s|a|||q^9^The Killing Fields^10^a^s^1436^56^31.2^k
2rh|Serrated Knife|q|s|h|||q^491^Wand to Bethor^13^h^s^1421^65.3^24.8^k
2ri|Acidproof Cloak|q|s|h|||q^451^A Recipe For Death^13^h^s^1421^42.9^40.9^k
2rj|Weathered Belt|q|s|h|||q^425^Ivar the Foul^10^h^s^1421^53.4^13.4^k
2rl|Camouflaged Tunic|q|s|h|||q^480^The Weaver^17^h^s^1421^44^41^k
2rm|Logsplitter|q|s|h|||q^99^Arugal's Folly^10^h^s^1421^44.2^39.9^k
2ro|Embroidered Bracers|v|s||||V^12023^14365^^s
2rp|Heavy Weave Belt|v|s||||V^3683^576^^s
2rq|Heavy Weave Bracers|v|s||||V^3683^578^^s
2rr|Padded Belt|v|s||||V^2849^2097^^s
2rs|Padded Bracers|v|s||||V^2849^2104^^s
2ru|Russet Bracers|vw|s||||V^2849^5497^^s
2rv|Tattered Cloth Belt|v|s|h|||V^3160^23^h^s
2rw|Tattered Cloth Bracers|v|s|h|||V^3160^23^h^s
2rx|Thick Cloth Belt|v|s||||V^2849^1081^^s
2ry|Thick Cloth Bracers|v|s||||V^2849^1085^^s
2rz|Thin Cloth Belt|v|s||||V^251365^24^^s
2s0|Thin Cloth Bracers|v|s||||V^251365^24^^s
2s2|Knitted Belt|vw|s||||V^3952^145^^s~m^3530^Pyrewood Tailor^84.14^k
2s3|Knitted Bracers|vw|s||||V^3952^145^^s~m^3530^Pyrewood Tailor^84.26^k
2s6|Woven Belt|v|s|h|||V^3166^147^h^s
2s7|Woven Bracers|v|s|h|||V^3166^148^h^s
2t5|Journeyman's Bracers|w|s||||m^260157^Elder Snow Leopard^0^s~m^46^Murloc Forager^0^s
2t6|Ancestral Bracers|w|s||||m^2960^Prairie Wolf Alpha^0^s~m^3100^Elder Mottled Boar^0^s
2t7|Spellbinder Bracers|Rdw|s||||d^2999^^0^0^s~m^589^Defias Pillager^0^s
2t8|Barbaric Cloth Bracers|w|s||||m^3381^Southsea Brigand^0^s~m^2178^Wailing Highborne^0^s
2t9|Seer's Cuffs|dw|s||||d^36^Rhahk'Zor^4.88^0^s~d^36^Gilnid^4.35^0^s
2tb|Bright Bracers|Rdwx|s||||d^33^Commander Springvale^5.56^0^s~d^34^Dextren Ward^3.7^0^s
2td|Tribal Buckler|w|s||||m^3197^Burning Blade Fanatic^0^s~m^3244^Greater Plainstrider^0^s
2te|Battle Shield|w|s||||m^2176^Cursed Highborne^0^s~m^3100^Elder Mottled Boar^0^s
2tf|Veteran Shield|dw|s||||d^2999^The Abandoned^3.45^0^s~m^114^Harvest Watcher^0^s
2tg|Hunting Buckler|dw|s||||d^2999^^0^0^s~m^114^Harvest Watcher^0^s
2th|Ceremonial Buckler|dw|s||||d^389^Oggleflint^3.33^0^s~m^11321^Molten Elemental^0^s
2ti|Brackwater Shield|dw|s||||d^389^Jergosh the Invoker^6.67^0^s~m^11322^Searing Blade Cultist^0^s
2tj|Burnished Shield|dwx|s||||d^36^Mr. Smite^4.88^0^s~d^33^^0^0^s
2tk|Lambent Scale Shield|dwx|s||||d^90^Grubbis^3.7^0^s~m^6207^Caverndeep Ambusher^0^s
2vb|Hillman's Cloak|c|s||||c^Leatherworking^145^3760^f
2vo|Hooded Cowl|q|s|h|||q^567^Dangerous!^23^h^s^1424^62.5^19.7^k
2vp|Orcish War Chain|q|s|h|||q^498^The Rescue^17^h^s^1424^63.2^20.7^k
2vv|Skull Ring|q|s|h|||q^546^Souvenirs of Death^20^h^s^1424^62.1^19.8^k
2vx|Stomping Boots|q|s|h|||q^501^Elixir of Pain^21^h^s^1424^61.5^19.2^k
2vy|Bow of Plunder|q|s|h|||q^567^Dangerous!^23^h^s^1424^62.5^19.7^k
2vz|Sentry Buckler|q|s|h|||q^567^Dangerous!^23^h^s^1424^62.5^19.7^k
2w3|Meditative Sash|q|s|h|||q^515^Elixir of Agony^25^h^s^1458^48.7^69.4^k
2w4|Feline Mantle|d|s||||d^33^Wolf Master Nandos^33.33^0^s
2w5|High Apothecary Cloak|q|s|h|||q^515^Elixir of Agony^25^h^s^1458^48.7^69.4^k
2w6|Ribbed Breastplate|q|s|h|||q^547^Humbert's Sword^26^h^s^1424^62.7^20.2^k
2w7|Mercenary Leggings|q|s|h|||q^547^Humbert's Sword^26^h^s^1424^62.7^20.2^k
2w8|Grunt Vest|q|s|h|||q^498^The Rescue^17^h^s^1424^63.2^20.7^k
2w9|Shepherd's Girdle|q|s|a|||q^564^Costly Menace^30^a^s^1424^52.4^56^k
2wa|Shepherd's Gloves|q|s|a|||q^564^Costly Menace^30^a^s^1424^52.4^56^k
2wb|Fish Gutter|q|s|a|||q^562^Stormwind Ho!^27^a^s^1424^51.4^58.5^k
2we|Crusader Belt|q|s|a|||q^505^Syndicate Assassins^28^a^s^1424^48.2^59.2^k
2wf|Insulated Sage Gloves|q|s|a|||q^505^Syndicate Assassins^28^a^s^1424^48.2^59.2^k
2wg|Band of the Undercity|q|s|h|||q^550^Battle of Hillsbrad^27^h^s^1424^62.3^20.3^k
2wh|Deadskull Shield|q|s|h|||q^550^Battle of Hillsbrad^27^h^s^1424^62.3^20.3^k
2wj|Lunar Buckler|q|s|a|||q^504^Crushridge Warmongers^35^a^s^1424^49.5^58.7^k
2wl|Brigand's Pauldrons|q|s|h|||q^508^Taretha's Gift^35^h^s
2y6|Runic Darkblade|q|s|h|||q^550^Battle of Hillsbrad^27^h^s^1424^62.3^20.3^k
2yh|Adept's Cloak|q|s|h|||q^375^The Chill of Death^7^h^s^1420^61.9^52.6^k
2yi|Sturdy Cloth Trousers|q|s|h|||q^426^The Mills Overrun^6^h^s^1420^58.2^51.5^k
2yj|Green Iron Bracers|c|s||||c^Blacksmithing^165^3501^f
2yk|Green Iron Helm|c|s||||c^Blacksmithing^170^3502^f
2yl|Golden Scale Coif|c|s||||c^Blacksmithing^165^3503^f
2yo|Green Iron Shoulders|c|s||||c^Blacksmithing^135^3504^f
2yp|Golden Scale Shoulders|cw|s||||c^Blacksmithing^150^3505^f
2yq|Green Iron Leggings|c|s||||c^Blacksmithing^155^3506^f
2yr|Golden Scale Leggings|c|s||||c^Blacksmithing^145^3507^f
2ys|Green Iron Hauberk|c|s||||c^Blacksmithing^180^3508^f
2yt|Golden Scale Cuirass|c|||||c^Blacksmithing^170^3511^f
2yu|Polished Steel Boots|c|||||c^Blacksmithing^160^3513^f
2yv|Golden Scale Boots|c|||||c^Blacksmithing^175^3515^f
2yw|Big Bronze Knife|c|s||||c^Blacksmithing^100^3491^f
2yx|Hardened Iron Shortsword|c|s||||c^Blacksmithing^135^3492^f
2yy|Jade Serpentblade|c|||||c^Blacksmithing^150^3493^f
2yz|Solid Iron Maul|c|s||||c^Blacksmithing^130^3494^f
2z0|Golden Iron Destroyer|c|||||c^Blacksmithing^145^3495^f
2z1|Moonsteel Broadsword|c|s||||c^Blacksmithing^155^3496^f
2z2|Frost Tiger Blade|c|||||c^Blacksmithing^175^3497^f
2z3|Massive Iron Axe|c|||||c^Blacksmithing^160^3498^f
2z4|Shadow Crescent Axe|c|||||c^Blacksmithing^175^3500^f
301|Russet Hat|vw|s||||V^2849^7922^^s
302|Studded Hat|v|s||||V^4236^10201^^s
303|Augmented Chain Helm|v|s||||V^2845^12284^^s
304|Embroidered Hat|v|s||||V^12023^21940^^s
305|Reinforced Leather Cap|v|s||||V^12023^27523^^s
306|Brigandine Helm|v|s||||V^8129^29986^^s
30e|Staff of Nobles|Rw|s||||R^596^Brainwashed Noble^0^s
32p|Monogrammed Sash|w|sU||||m^1493^Mok'rash^86.5^s
343|Silver-thread Robe|Rdwx|s||||m^6234^Mechanized Guardian^0^s~m^1053^Dark Iron Tunneler^0^s
344|Silver-thread Cuffs|dwx|s||||d^2959^^0^0^s~d^90^^0^0^s
345|Silver-thread Pants|dwx|s||||m^2559^Highland Strider^0^s~m^6223^Leprous Defender^0^s
346|Nightsky Robe|dwx|s||||m^258792^NPC 258792^0^s~m^1152^Snapjaw Crocolisk^0^s
347|Nightsky Cowl|dwx|s||||d^189^^0^0^s~m^689^Crystal Spine Basilisk^0^s
348|Nightsky Gloves|dwx|s||||d^189^^0^0^s~m^587^Bloodscalp Warrior^0^s
349|Aurora Cowl|wx|s||||m^255898^Murloc Oracle^0^s~m^258799^NPC 258799^0^s
34a|Aurora Gloves|wx|s||||m^256952^Twilight Raider^0^s~m^268300^NPC 268300^0^s
34b|Aurora Bracers|dwx|s||||d^70^Ironaya^6.25^0^s~d^189^^0^0^s
34c|Aurora Pants|wx|s||||m^258042^NPC 258042^0^s~m^696^Skullsplitter Axe Thrower^0^s
34d|Mistscape Bracers|wx|s||||m^667^Skullsplitter Warrior^0^s~m^709^Mosh'Ogg Warmonger^0^s
34e|Mistscape Pants|wx|s||||m^750^Marsh Inkspewer^0^s
34f|Mistscape Boots|wx|s||||m^676^Venture Co. Surveyor^0^s~m^258042^NPC 258042^0^s
34g|Emblazoned Hat|Rdwx|s||||m^2248^Cave Yeti^0^s~m^2408^Snapjaw^0^s
34h|Emblazoned Bracers|Rdwx|s||||d^2959^^0^0^s~d^90^^0^0^s
34i|Emblazoned Leggings|Rdwx|s||||m^6234^Mechanized Guardian^0^s~m^7603^Leprous Assistant^0^s
34j|Emblazoned Boots|dwx|s||||m^271351^Dragonmaw Reclaimer^0^s~m^6575^Scarlet Trainee^0^s
34k|Insignia Cap|dwx|s||||d^70^^0^0^s~m^595^Bloodscalp Hunter^0^s
34m|Insignia Leggings|dwx|s||||d^33^^0^0^s~d^189^^0^0^s
34n|Insignia Boots|dwx|s||||m^2252^Crushridge Ogre^0^s~m^686^Lashtail Raptor^0^s
34p|Insignia Chestguard|dwx|s||||d^189^^0^0^s~d^70^^0^0^s
34r|Glyphed Bracers|dwx|s||||d^189^^0^0^s~d^70^^0^0^s
34s|Glyphed Leggings|wx|s||||m^258042^NPC 258042^0^s~m^258687^NPC 258687^0^s
34t|Imperial Leather Bracers|wx|s||||m^261710^Twilight Brute^0^s~m^2651^Witherbark Hideskinner^0^s
34u|Imperial Leather Pants|wx|s||||m^2655^Green Sludge^0^s~m^2693^Highvale Marksman^0^s
34v|Imperial Leather Gloves|wx|s||||m^2686^Witherbark Broodguard^0^s~m^3977^High Inquisitor Whitemane^0^s
34w|Emblazoned Buckler|dwx|s||||d^189^Herod^10^0^s~d^90^Crowd Pummeler 9-60^7.41^0^s
34x|Combat Shield|dwx|s||||d^189^Bloodmage Thalnos^5.41^0^s~m^588^Bloodscalp Scout^0^s
34y|Insignia Buckler|dwx|s||||m^4540^Scarlet Monk^0^s~m^4846^Shadowforge Digger^0^s
34z|Glyphed Buckler|dwx|s||||d^189^^0^0^s~m^4295^Scarlet Myrmidon^0^s
350|Chief Brigadier Shield|wx|s||||m^674^Venture Co. Strip Miner^0^s~m^690^Cold Eye Basilisk^0^s
351|Blackforge Buckler|wx|s||||m^2926^Silvermane Stalker^0^s~m^8889^Anvilrage Overseer^0^s
352|Jouster's Crest|dwx|s||||d^70^Archaedas^11.11^0^s~d^189^Herod^5^0^s
353|Glimmering Mail Breastplate|Rdwx|s||||d^2959^Mana Elemental^5^0^s~d^90^^0^0^s
354|Glimmering Mail Gauntlets|dwx|s||||d^189^Interrogator Vishas^5.13^0^s~d^33^^0^0^s
355|Glimmering Mail Greaves|Rdwx|s||||d^90^^0^0^s~m^6233^Mechanized Sentry^0^s
356|Mail Combat Armor|dwx|s||||d^189^^0^0^s~m^259267^Plains Coyote^0^s
357|Mail Combat Gauntlets|Rdwx|s||||d^90^Mekgineer Thermaplugg^7.14^0^s~d^70^^0^0^s
358|Mail Combat Boots|dwx|s||||m^689^Crystal Spine Basilisk^0^s~m^691^Lesser Water Elemental^0^s
359|Mail Combat Headguard|dwx|s||||d^189^^0^0^s~m^701^Bloodscalp Mystic^0^s
35a|Chief Brigadier Coif|wx|s||||m^667^Skullsplitter Warrior^0^s~m^939^Kurzen Elite^0^s
35c|Blackforge Cowl|wx|s||||m^2925^Silvermane Howler^0^s~m^258104^NPC 258104^0^s
35e|Blackforge Breastplate|wx|s||||m^7396^Earthen Stonebreaker^0^s
35g|Blackforge Leggings|wx|s||||m^8311^Slime Maggot^0^s~m^1907^Naga Explorer^0^s
35i|Flash Rifle|q|s||||q^705^Pearl Diving^32^^s^1418^42.4^52.9^k
35j|Trueshot Bow|dwx|sr||||d^70^^0^0^s~d^129^^0^0^s
35l|Ricochet Blunderbuss|wx|sr||||m^8921^Bloodhound^0^s~m^12220^Constrictor Vine^0^s
35m|Mug O' Hurt|dwx|s||||d^209^Theka the Martyr^4.17^0^s~d^109^^0^0^s
35n|Widowmaker|wx|sU||||m^4467^Vilebranch Soothsayer^0^s~m^5473^Dunemaul Ogre Mage^0^s
363|Tiger Hunter Gloves|q|s||||q^188^Tiger Mastery^32^^s
364|Panther Hunter Leggings|q|s||||q^193^Panther Mastery^35^^s^1434^35.6^10.6^k
365|Excelsior Boots|q|s||||q^628^Excelsior^33^^s^1434^28.3^77.5^k
368|Choker of the High Shaman|q|s|h|||q^573^Mok'thardin's Enchantment^39^h^s^1434^32.1^29.2^k
36a|Darktide Cape|q|s||||q^576^Keep An Eye Out^37^^s^1434^28.6^75.9^k
36b|Grom'gol Buckler|q|s|h|||q^569^The Defense of Grom'gol^33^h^s^1434^32.2^28.8^k
36d|Scorching Sash|q|s||||q^617^Akiris by the Bundle^38^^s^1434^26.8^76.4^k
36e|Poobah's Nose Ring|q|s||||q^630^Message in a Bottle^46^^s^1434^38.5^80.6^k
36f|Raptor Hunter Tunic|q|s||||q^197^Raptor Mastery^38^^s^1434^35.7^10.8^k
36g|Robe of Crystal Waters|q|s|a|||q^611^The Curse of the Tides^35^a^s^1434^27.2^77.5^k
36h|Gemmed Gloves|q|s||||q^213^Hostile Takeover^31^^s^1434^27^77.2^k
36i|Bookmaker's Scepter|q|s|a|||q^328^The Hidden Key^32^a^s^1434^43.7^9.4^k
36j|Frost Metal Pauldrons|q|s|a|||q^331^Report to Doren^32^a^s^1434^37.7^3.4^k
36k|Cap of Harmony|q|s|a|||q^622^Return to Corporal Kaleb^32^a^s^1434^27^77.2^k
36l|Tranquil Orb|q|s|a|||q^206^Mai'Zoth^41^a^s^1434^37.9^3.6^k
36m|Guerrilla Cleaver|q|s|a|||q^204^Bad Medicine^30^a^s^1434^38^3.4^k
36n|Shrapnel Blaster|q|s|a|||q^202^Colonel Kurzen^35^a^s
36o|Silver Spade|q|s||||q^600^Venture Company Mining^36^^s^1434^27.1^77.3^k
36p|Collection Plate|q|s||||q^613^Cracking Maury's Foot^39^^s^1434^27.8^77.1^k
36q|Smotts' Compass|q|s||||q^618^Facing Negolash^45^^s~q^8554^Facing Negolash^45^^s^1434^26.7^73.7^k
36r|Belt of Corruption|q|s||||q^621^Zanzil's Secret^39^^s
36s|Darkspear Armsplints|q|s|h|||q^582^Headhunting^32^h^s
36t|Darkspear Cuffs|q|s|h|||q^582^Headhunting^32^h^s
36u|Nimboya's Mystical Staff|q|s|h|||q^592^Saving Yenniku^41^h^s^1434^32.2^27.8^k
36v|Bloodbone Band|q|s|h|||q^596^Bloody Bone Necklaces^32^h^s^1434^32.2^27.8^k
36w|Darkspear Boots|q|s|h|||q^598^Split Bone Necklace^37^h^s
36x|Darkspear Shoes|q|s|h|||q^598^Split Bone Necklace^37^h^s
36z|Junglewalker Sandals|q|s|a|||q^331^Report to Doren^32^a^s^1434^37.7^3.4^k
370|Palm Frond Mantle|q|s|a|||q^204^Bad Medicine^30^a^s^1434^38^3.4^k
38l|Berylline Pads|Q|s||||q^1101^The Crone of the Kraul^29^a^s^1444^89.6^46.5^k~q^1102^A Vengeful Fate^29^h^s^1456^36.3^59.8^k
39p|Handstitched Leather Belt|c|s||||c^Leatherworking^25^3753^f
39r|Embossed Leather Gloves|c|s||||c^Leatherworking^55^3756^f
39u|Embossed Leather Pants|c|s||||c^Leatherworking^75^3759^f
39v|Fine Leather Tunic|c|s||||c^Leatherworking^85^3761^f
39w|Hillman's Leather Vest|c|s||||c^Leatherworking^75^3762^f
39y|Fine Leather Belt|c|s||||c^Leatherworking^80^3763^f
39z|Hillman's Leather Gloves|c|s||||c^Leatherworking^145^3764^f
3a1|Dark Leather Belt|c|s||||c^Leatherworking^125^3766^f
3a2|Hillman's Belt|c|s||||c^Leatherworking^95^3767^f
3a3|Hillman's Shoulders|c|s||||c^Leatherworking^130^3768^f
3a4|Dark Leather Shoulders|c|s||||c^Leatherworking^115^3769^f
3a5|Toughened Leather Gloves|c|s||||c^Leatherworking^135^3770^f
3a6|Barbaric Gloves|c|s||||c^Leatherworking^125^3771^f
3a7|Green Leather Armor|c|s||||c^Leatherworking^130^3772^f
3a8|Guardian Armor|c|||||c^Leatherworking^150^3773^f
3a9|Green Leather Belt|c|||||c^Leatherworking^155^3774^f
3aa|Guardian Belt|c|||||c^Leatherworking^145^3775^f
3ab|Green Leather Bracers|c|s||||c^Leatherworking^175^3776^f
3ac|Guardian Leather Bracers|c|||||c^Leatherworking^170^3777^f
3ad|Solliden's Trousers|Rw|s||||R^1936^Farmer Solliden^0^s
3af|Standard Issue Shield|w|s||||m^1660^Scarlet Bodyguard^4.07^s
3b6|Dust Bowl|w|s||||m^832^Dust Devil^0^s
3bi|Small Green Dagger|Rw|s||||R^1910^Muad^0^s
3bj|Cranial Thumper|w|||||w^0^0^k
3bn|Heavy Linen Gloves|c|s||||c^Tailoring^35^3840^f
3bp|Handstitched Linen Britches|c|s||||c^Tailoring^70^3842^f
3bq|Heavy Woolen Gloves|c|s||||c^Tailoring^85^3843^f
3br|Heavy Woolen Cloak|c|s||||c^Tailoring^80^3844^f
3bs|Soft-soled Linen Boots|c|s||||c^Tailoring^80^3845^f
3bt|Red Woolen Boots|c|s||||c^Tailoring^75^3847^f
3bu|Double-Stitched Woolen Shoulders|c|s||||c^Tailoring^110^3848^f
3bv|Reinforced Woolen Shoulders|c|s||||c^Tailoring^95^3849^f
3bw|Heavy Woolen Pants|c|s||||c^Tailoring^110^3850^f
3bx|Phoenix Pants|c|s||||c^Tailoring^100^3851^f
3by|Gloves of Meditation|c|s||||c^Tailoring^125^3852^f
3bz|Azure Silk Gloves|c|||||c^Tailoring^120^3854^f
3c0|Spidersilk Boots|c|s||||c^Tailoring^125^3855^f
3c1|Spider Silk Slippers|c|s||||c^Tailoring^115^3856^f
3c2|Enchanter's Cowl|c|||||c^Tailoring^130^3857^f
3c3|Shadow Hood|c|||||c^Tailoring^135^3858^f
3c4|Azure Silk Vest|c|s||||c^Tailoring^145^3859^f
3c5|Boots of the Enchanter|c|s||||c^Tailoring^140^3860^f
3c6|Long Silken Cloak|c|s||||c^Tailoring^170^3861^f
3c7|Icy Cloak|c|||||c^Tailoring^165^3862^f
3c8|Spider Belt|c|s||||c^Tailoring^145^3863^f
3c9|Star Belt|c|s||||c^Tailoring^165^3864^f
3cb|Phoenix Gloves|c|||||c^Tailoring^100^3868^f
3cn|Brown Linen Pants|c|s||||c^Tailoring^30^3914^f
3d6|Rough Boomstick|c|s||||c^Engineering^50^3925^f
3dd|Deadly Blunderbuss|c|s||||c^Engineering^105^3936^f
3dg|Lovingly Crafted Boomstick|c|s||||c^Engineering^120^3939^f
3dn|Silver-plated Shotgun|c|s||||c^Engineering^130^3949^f
3dr|Moonsight Rifle|c|s||||c^Engineering^145^3954^f
3f2|Ethereal Talisman|q|s|h|||q^521^The Crown of Will^38^h^s^1424^62.6^20.6^k
3f6|Scarecrow Trousers|Rw|s||||R^573^Foe Reaper 4000^0^s
3fa|Pugilist Bracers|dw|s||||d^47^^0^0^s~m^4623^Quilguard Champion^0^s
3fb|Bruiser Club|Rw|s||||R^1944^Rot Hide Bruiser^0^s
3ff|Grim Pauldrons|q|s|h|||q^1164^To Steal From Thieves^31^h^s^1458^64^49.3^k
3fg|Black Husk Shield|Rw|s||||R^1112^Leech Widow^0^s
3fh|Flesh Carver|w|||||w^0^0^k
3fi|Blackvenom Blade|w|||||w^0^0^k
3fj|Cloak of Night|w|||||w^0^0^k
3fk|Husk of Naraxis|w|||||w^0^0^k
3fl|Naraxis' Fang|Rw|sr||||R^574^Naraxis^0^s
3fq|Talon of Vultros|w|U||||w^0^0^k
3fr|Raptor Hide Harness|c|s||||c^Leatherworking^140^4096^f
3fs|Raptor Hide Belt|c|s||||c^Leatherworking^140^4097^f
3fz|Beaded Raptor Collar|w|||||w^0^0^k
3g0|Trouncing Boots|Rw|s||||R^771^Commander Felstrom^0^s
3g1|Bonefist Gauntlets|Rw|s||||R^771^Commander Felstrom^0^s
3ga|Ravenwood Bow|Rw|s||||R^507^Fenros^0^s
3gd|Nefarious Buckler|w|||||w^0^0^k
3h4|Dwarven Guard Cloak|q|s|a|||q^633^The Thandol Span^26^a^s^1437^50^18.3^k
3h5|Swampland Trousers|q|s|a|||q^633^The Thandol Span^26^a^s^1437^50^18.3^k
3h7|Pit Fighter's Shield|q|s|h|||q^646^Trol'kalar^37^h^s
3h8|Blood-tinged Armor|q|s|h|||q^646^Trol'kalar^37^h^s
3h9|Seawolf Gloves|q|s||||q^664^Drowned Sorrows^35^^s^1417^33.9^80.8^k
3hb|Black Water Hammer|q|s||||q^662^Deep Sea Salvage^35^^s
3hy|Steel-clasped Bracers|Q|s|h|||q^1013^The Book of Ur^21^h^s^1458^53.9^54.5^k
3hz|Ironforge Memorial Ring|q|s|a|||q^700^A King's Tribute^26^a^s
3i7|White Drakeskin Cap|q|s|h|||q^673^Foul Magics^35^h^s^1417^74.7^36.3^k
3i9|Radiant Silver Bracers|q|s|h|||q^673^Foul Magics^35^h^s^1417^74.7^36.3^k
3ib|Gnomish Zapper|q|s||||q^666^Sunken Treasure^35^^s^1417^33.8^80.5^k
3id|Seafire Band|q|s||||q^667^Death From Below^39^^s^1417^32.2^81.5^k
3ie|Coldwater Ring|q|s||||q^667^Death From Below^39^^s^1417^32.2^81.5^k
3io|Fine Scimitar|w|s||||m^43^Mine Spider^0^s~m^40^Kobold Miner^0^s
3ip|Scalping Tomahawk|w|sr||||m^515^Murloc Raider^0^s~m^36^Harvest Golem^0^s
3iq|Severing Axe|w|sr||||m^118^Prowler^0^s~m^3198^Burning Blade Apprentice^0^s
3ir|Billy Club|w|s||||m^478^Riverpaw Outrunner^0^s~m^474^Defias Rogue Wizard^0^s
3is|Spiked Club|dw|sr||||d^389^Bazzalan^6.67^0^s~d^389^Oggleflint^3.33^0^s
3it|Simple Dagger|w|s||||m^40^Kobold Miner^0^s~m^1553^Greater Duskbat^0^s
3iu|Sturdy Quarterstaff|dw|sr||||d^3065^Plunder^4^0^s~d^389^Taragaman the Hungerer^3.33^0^s
3iv|Merc Sword|dw|sr||||d^43^Skum^5.13^0^s~d^2999^Viktor the Vile^3.7^0^s
3iw|Grunt Axe|Rdw|sr||||d^43^Lord Serpentis^4.88^0^s~d^43^Lord Pythas^4.65^0^s
3ix|Staunch Hammer|Rdw|sr||||d^389^Oggleflint^6.67^0^s~d^3065^Infurnus^3.85^0^s
3iy|Birchwood Maul|Rdw|sr||||d^2999^Witherfang^10.34^0^s~d^2999^Viktor the Vile^3.7^0^s
3iz|War Knife|Rdw|sr||||d^2999^Bjork^7.14^0^s~d^43^Verdan the Everliving^4.76^0^s
3j3|Medicine Staff|dw|sr||||d^33^Rethilgore^5.26^0^s~d^33^Razorclaw the Butcher^5^0^s
3j4|Light Bow|dwx|s||||d^33^Commander Springvale^5.56^0^s~d^43^Lord Serpentis^4.88^0^s
3j5|Compact Shotgun|Rdw|s||||d^389^Jergosh the Invoker^3.33^0^s~m^504^Defias Trapper^0^s
3k6|Pendant of Myzrael|dwx|sU||||d^189^^0^0^s~m^1096^Venture Co. Geologist^0^s
3k8|Ryedol's Lucky Pick|Rw|sU||||m^2739^Shadowforge Tunneler^17.44^s~m^2740^Shadowforge Darkweaver^9.09^s
3kz|Grimsteel Cape|Q|s|h|||q^1051^Vorrel's Revenge^28^h^s
3l8|Salbac Shield|q|s|a|||q^733^Scrounging^35^a^s^1418^53.8^43.3^k
3l9|Ironheel Boots|q|s|a|||q^733^Scrounging^35^a^s^1418^53.8^43.3^k
3le|Warrior's Cloak|w|s||||m^116^Defias Bandit^0^s~m^822^Young Forest Bear^0^s
3lf|Warrior's Girdle|w|s||||m^478^Riverpaw Outrunner^0^s~m^474^Defias Rogue Wizard^0^s
3lg|Walking Boots|Rw|s||||R^599^Marisa du'Paige^0^s
3lh|Bright Mantle|dwx|s||||d^2998^^0^0^s~m^334^Gath'Ilzogg^0^s
3li|Journeyman's Cloak|vw|s||||V^251997^123^a^s~m^480^Rusty Harvest Golem^0^s
3lj|Journeyman's Belt|wx|s||||m^474^Defias Rogue Wizard^0^s~m^480^Rusty Harvest Golem^0^s
3ll|Burnt Cloak|w|s||||m^116^Defias Bandit^0^s~m^478^Riverpaw Outrunner^0^s
3lm|Burnt Leather Belt|w|s||||m^118^Prowler^0^s~m^46^Murloc Forager^0^s
3lo|Battle Chain Cloak|w|s||||m^2231^Pygmy Tide Crawler^0^s~m^2960^Prairie Wolf Alpha^0^s
3lp|Battle Chain Girdle|w|s||||m^3198^Burning Blade Apprentice^0^s~m^2964^Windfury Sorceress^0^s
3lr|Ancestral Cloak|w|s||||m^2960^Prairie Wolf Alpha^0^s~m^3127^Venomtail Scorpid^0^s
3ls|Ancestral Belt|w|s||||m^3267^Razormane Water Seeker^0^s~m^3268^Razormane Thornweaver^0^s
3lu|Tribal Cloak|w|s||||m^251707^Ornery Galestrider^0^s~m^2964^Windfury Sorceress^0^s
3lv|Tribal Belt|w|s||||m^3117^Dustwind Savage^0^s~m^2234^Young Reef Crawler^0^s
3lw|Skeletal Gauntlets|w|s||||m^624^Undead Excavator^0^s
3lx|Veteran Cloak|wx|s||||m^95^Defias Smuggler^0^s~m^117^Riverpaw Gnoll^0^s
3ly|Veteran Girdle|dwx|s||||d^3065^^0^0^s~m^114^Harvest Watcher^0^s
3m0|Brackwater Cloak|dw|s||||d^389^^0^0^s~m^3242^Zhevra Runner^0^s
3m1|Brackwater Girdle|Rdw|s||||d^389^^0^0^s~m^11320^Earthborer^0^s
3m3|Spellbinder Cloak|vw|s||||V^251997^461^a^s~m^590^Defias Looter^0^s
3m4|Spellbinder Belt|Rdw|s||||d^3065^^0^0^s~m^504^Defias Trapper^0^s
3m6|Barbaric Cloth Cloak|w|s||||m^3244^Greater Plainstrider^0^s~m^2189^Vile Sprite^0^s
3m7|Barbaric Cloth Belt|dw|s||||d^389^Bazzalan^3.33^0^s~m^3382^Southsea Cannoneer^0^s
3m9|Hunting Cloak|wx|s||||m^95^Defias Smuggler^0^s~m^126^Murloc Coastrunner^0^s
3ma|Hunting Belt|w|s||||m^454^Young Goretusk^0^s~m^263390^NPC 263390^0^s
3mc|Ceremonial Cloak|dw|s||||d^389^^0^0^s~m^3244^Greater Plainstrider^0^s
3md|Ceremonial Leather Belt|dw|s||||d^389^^0^0^s~m^3244^Greater Plainstrider^0^s
3me|Burnished Pauldrons|wx|s||||m^1024^Bluegill Murloc^0^s~m^1417^Young Wetlands Crocolisk^0^s
3mf|Burnished Cloak|dw|s||||d^33^Rethilgore^5.56^0^s~d^36^Rhahk'Zor^4.88^0^s
3mg|Lapidis Tankard of Tidesippe|rwx|s||||m^9096^Rage Talon Dragonspawn^0^s~m^9819^Blackhand Veteran^0^s
3mh|Burnished Girdle|dw|s||||d^36^Mr. Smite^4.88^0^s~d^33^Baron Silverlaine^2.78^0^s
3mi|Seer's Mantle|dwx|s||||d^33^^0^0^s~d^36^Rhahk'Zor^0^0^s
3mj|Seer's Belt|dw|s||||d^36^Captain Greenskin^9.76^0^s~d^36^Rhahk'Zor^4.35^0^s
3mk|Inscribed Leather Spaulders|dwx|s||||d^33^^0^0^s~m^565^Rabid Dire Wolf^0^s
3ml|Inscribed Cloak|Rdwx|s||||d^3065^Durgen Dirgehammer^4.17^0^s~d^2999^Viktor the Vile^3.7^0^s
3mp|Lambent Scale Pauldrons|dwx|s||||m^1157^Cursed Sailor^0^s~m^6523^Dark Iron Rifleman^0^s
3mq|Lambent Scale Cloak|dwx|s||||d^33^^0^0^s~d^34^^0^0^s
3mr|Lambent Scale Girdle|dwx|s||||d^90^^0^0^s~m^1708^Defias Inmate^0^s
3ms|Bright Belt|Rdwx|s||||d^33^Odo the Blindwatcher^0^0^s~d^48^^0^0^s
3mt|Forest Leather Mantle|Rdwx|s||||d^2998^Saltspine^4.76^0^s~d^90^Grubbis^3.7^0^s
3mu|Forest Cloak|dwx|s||||d^33^^0^0^s~d^36^^0^0^s
3mv|Glimmering Cloak|dwx|s||||d^2959^^0^0^s~m^1018^Highland Razormaw^0^s
3mw|Glimmering Mail Girdle|dwx|s||||d^2959^Unstable Sentinel^5^0^s~m^271348^Dragonmaw Soulbinder^0^s
3mx|Silver-thread Cloak|dwx|s||||d^34^Kam Deepfury^6.9^0^s~d^33^Odo the Blindwatcher^5.56^0^s
3my|Silver-thread Sash|dwx|s||||d^2959^Unstable Sentinel^5^0^s~m^604^Plague Spreader^0^s
3mz|Emblazoned Cloak|Rdwx|s||||d^34^^0^0^s~m^1034^Dragonmaw Raider^0^s
3n0|Combat Cloak|Rdwx|s||||d^90^^0^0^s~m^6212^Dark Iron Agent^0^s
3n1|Mail Combat Belt|dwx|s||||m^4846^Shadowforge Digger^0^s~m^2554^Witherbark Axe Thrower^0^s
3n2|Nightsky Mantle|dwx|s||||d^70^Ironaya^12.5^0^s~d^189^^0^0^s
3n3|Nightsky Cloak|Rdwx|s||||d^33^^0^0^s~m^570^Brain Eater^0^s
3n4|Nightsky Sash|Rdwx|s||||m^694^Bloodscalp Axe Thrower^0^s~m^595^Bloodscalp Hunter^0^s
3n5|Insignia Mantle|dwx|s||||d^189^Arcanist Doan^8.7^0^s~d^70^^0^0^s
3n6|Insignia Cloak|Rdwx|s||||d^2959^^0^0^s~R^507^Fenros^0^s
3n7|Humbert's Pants|w|s||||m^2346^Dun Garok Priest^0^s
3n8|Humbert's Helm|w|s||||m^2345^Dun Garok Rifleman^0^s
3n9|Chief Brigadier Pauldrons|dwx|s||||d^189^^0^0^s~m^4295^Scarlet Myrmidon^0^s
3na|Chief Brigadier Cloak|dwx|s||||d^189^^0^0^s~m^4540^Scarlet Monk^0^s
3nb|Chief Brigadier Girdle|dwx|s||||d^189^^0^0^s~m^4295^Scarlet Myrmidon^0^s
3nc|Twain's Shoulder|u|||||
3nd|Aurora Mantle|dwx|s||||d^189^^0^0^s~m^92^Rock Elemental^0^s
3nf|Glyphed Epaulets|wx|s||||m^780^Skullsplitter Mystic^0^s~m^2570^Boulderfist Shaman^0^s
3ng|Glyphed Cloak|dwx|s||||d^189^^0^0^s~d^70^^0^0^s
3nh|Blackforge Pauldrons|wx|s||||m^2641^Vilebranch Headhunter^0^s~m^4505^Bloodsail Deckhand^0^s
3ni|Mistscape Mantle|dwx|s||||d^70^Ancient Stone Keeper^11.11^0^s~m^1088^Monstrous Crawler^0^s
3nj|Mistscape Cloak|dwx|s||||d^70^Archaedas^11.11^0^s~m^687^Jungle Stalker^0^s
3nk|Mistscape Sash|wx|s||||m^92^Rock Elemental^0^s~m^781^Skullsplitter Headhunter^0^s
3nl|Imperial Leather Spaulders|wx|s||||m^4855^Stonevault Brawler^0^s~m^5856^Glassweb Spider^0^s
3nm|Imperial Leather Belt|wx|s||||m^258687^NPC 258687^0^s~m^92^Rock Elemental^0^s
3np|Stromgarde Cavalry Leggings|q|s|a|||q^682^Stromgarde Badges^32^a^s^1417^45.8^47.5^k
3nr|Pulsating Crystalline Shard|q|s||||q^656^Summoning the Princess^45^^s^1418^51.3^76.7^k
3ns|Arcane Runed Bracers|q|s|a|||q^684^Wanted!  Marez Cowl^34^a^s
3nt|War Rider Bracers|q|s|a|||q^685^Wanted!  Otto and Falconcrest^35^a^s
3nu|Doomsayer's Robe|Q|s||||q^709^Solution to Doom^35^^s^1418^51.3^76.7^k
3od|Enamelled Broadsword|v|s||||V^3658^2877^^s
3oe|Feral Blade|vw|s||||V^3658^2407^^s
3of|Coppercloth Gloves|w|||||w^0^0^k
3og|Adept's Gloves|R|s||||R^3270^Elder Mystic Razorsnout^50^s
3oj|Harvest Cloak|Rw|s||||R^3270^Elder Mystic Razorsnout^0^s
3ok|Warm Cloak|R|||||R^5785^Sister Hatelash^46.2^k
3op|Ironwood Maul|v|s||||V^3534^7040^^s
3oq|Heavy Spiked Mace|v|s||||V^3534^7350^^s
3ot|Whispering Vest|v|s||||V^3683^2735^^s
3ou|Solstice Robe|v|s||||V^3683^2076^^s
3ox|Brimstone Belt|Rw|s||||R^5849^Digger Flameforge^0^s
3oy|Wise Man's Belt|v|s||||V^3683^1393^^s
3p0|Agile Boots|v|s||||V^3684^2633^^s
3p1|Stable Boots|v|s||||V^3684^1998^^s
3p4|Spirit Cloak|v|s||||V^3096^3279^^s
3p5|Sylvan Cloak|v|s||||V^3096^3720^^s
3p6|Wolf Bracers|v|s||||V^3536^3515^^s
3p7|Bear Bracers|v|s||||V^3536^3528^^s
3p8|Owl Bracers|v|s||||V^3536^3540^^s
3pa|Heavy Runed Cloak|v|s||||V^3493^5832^^s
3pb|Antiquated Cloak|v|s||||V^3493^3042^^s
3pc|Mighty Chain Pants|v|s||||V^3493^6109^^s
3pm|Boulder Pads|Rw|s||||R^2453^Lo'Grosh^0^s
3ps|Legionnaire's Leggings|v|s||||V^3493^7518^^s
3pt|Blessed Claymore|v|s||||V^3534^12311^^s
3pu|Executioner's Sword|v|s||||V^4086^14273^^s
3pw|Guardian Buckler|v|s||||V^3493^8320^^s
3px|Bear Buckler|v|s||||V^3493^6541^^s
3py|Owl's Disk|v|s||||V^3493^6746^^s
3q0|Blurred Axe|v|s||||V^3180^16856^^s
3q1|Callous Axe|v|s||||V^3180^20472^^s
3q2|Marauder Axe|v|s||||V^3180^15436^^s
3q3|Wizard's Belt|v|s||||V^3134^3748^^s
3q4|Nightwind Belt|v|s||||V^3134^3420^^s
3q5|Dreamer's Belt|v|s||||V^3134^4153^^s
3q6|Saber Leggings|v|s||||V^3536^9474^^s
3q7|Stalking Pants|v|s||||V^3536^7858^^s
3q8|Mystic Sarong|v|s||||V^3536^10497^^s
3q9|Glorious Shoulders|v|s||||V^4085^8658^^s
3qb|Elite Shoulders|v|s||||V^4085^10550^^s
3qd|Strength of Will|v|s||||V^3134^8002^^s
3qe|Orb of Power|v|s||||V^3134^8002^^s
3qu|Demon Scarred Cloak|R|sU||||R^3056^Ghost Howl^100^s
3r1|Sleek Feathered Tunic|Rw|s||||R^3068^Mazzranache^0^s
3sa|Rainwalker Boots|q|s|h|||q^772^Rite of Vision^3^h^s^1412^46.9^61.3^k
3sb|Woodland Tunic|q|s|a|6059||q^917^Webwood Egg^1^a^s^1438^57.8^41.7^k
3sc|Nomadic Bracers|q||h|6070||q^750^The Hunt Continues^1^h^s^1412^44.5^77.5^k
3sd|Kodo Hunter's Leggings|q|s|h|||q^776^Rites of the Earthmother^9^h^s^1456^59.9^51.7^k
3se|Painted Chain Gloves|q||h|2547||q^747^The Hunt Begins^1^h^s^1412^44.5^77.6^k
3sf|Thick Bark Buckler|q||h|6078||q^781^Attack on Camp Narache^1^h^s
3sh|Painted Chain Belt|q||h|2172||q^750^The Hunt Continues^1^h^s^1412^44.5^77.5^k
3si|Battleworn Leather Gloves|q||h|5394||q^788^Cutting Teeth^1^h^s^1411^42.1^68.4^k
3sj|Soft Wool Boots|q||h|80||q^788^Cutting Teeth^1^h^s^1411^42.1^68.4^k
3sk|Soft Wool Vest|q|s|h|||q^804^Sarkoth^1^h^s^1411^40.6^62.7^k
3sl|Battleworn Chain Leggings|q|s|h|||q^804^Sarkoth^1^h^s^1411^40.6^62.7^k
3sn|Soft Wool Belt|q|s|h|||q^789^Sting of the Scorpid^1^h^s^1411^42.1^68.4^k
3so|Battleworn Cape|q||h|5405||q^789^Sting of the Scorpid^1^h^s^1411^42.1^68.4^k
3sp|Dust-covered Leggings|q||h|5398||q^794^Burning Blade Medallion^1^h^s^1411^42.9^69.1^k
3sq|Jagged Chain Vest|q|s|h|||q^794^Burning Blade Medallion^1^h^s^1411^42.9^69.1^k
3sr|Primitive Hatchet|q|s|h|||q^792^Vile Familiars^2^h^s^1411^42.9^69.1^k
3ss|Primitive Club|q||h|2048||q^792^Vile Familiars^2^h^s^1411^42.9^69.1^k
3st|Primitive Hand Blade|q||h|5392||q^792^Vile Familiars^2^h^s^1411^42.9^69.1^k
3sw|Sandrunner Wristguards|q|s|h|||q^825^From The Wreckage....^3^h^s^1411^52^43.5^k
3sz|Hickory Shortbow|q|s|h|||q^835^Securing the Lines^7^h^s^1411^46.4^22.9^k
3t1|Seasoned Fighter's Cloak|q||h|3153||q^786^Thwarting Kolkar Aggression^5^h^s^1411^54.5^74.5^k
3t3|Wide Metal Girdle|q|s|h|||q^825^From The Wreckage....^3^h^s^1411^52^43.5^k
3t4|Dirt-trodden Boots|q|s|h|||q^825^From The Wreckage....^3^h^s^1411^52^43.5^k
3t5|Charging Buckler|q|s|h|||q^812^Need for a Cure^7^h^s
3t7|Steady Bastard Sword|q|s|h|||q^827^Skull Rock^7^h^s^1411^56.4^20.1^k
3t8|Veiled Grips|q|s|h|||q^826^Zalazane^5^h^s
3ta|Tiger Hide Boots|q||h|9601||q^806^Dark Storms^7^h^s^1411^52.3^43.2^k
3tc|Handsewn Cloak|q|s|h|||q^816^Lost But Not Forgotten^8^h^s^1411^43.1^30.3^k
3te|Lightweight Boots|q|s|h|||q^826^Zalazane^5^h^s
3tg|Stinging Mace|q|s|h|||q^827^Skull Rock^7^h^s^1411^56.4^20.1^k
3tj|Squealer's Belt|w|s||||m^3229^"Squealer" Thornmantle^100^s
3tm|Nomadic Belt|q||h|6058||q^747^The Hunt Begins^1^h^s^1412^44.5^77.6^k
3tq|Sun-beaten Cloak|q|s|h|||q^772^Rite of Vision^3^h^s^1412^46.9^61.3^k
3tt|Dreamwatcher Staff|q|s|h|||q^98435^Thunderhorn's Report^5^h^s^1412^47.5^63.6^k~q^760^Wildmane Cleansing^5^h^s^1412^47.5^63.6^k
3tu|Double-layered Gloves|q||h|1359||q^768^Gathering Leather^4^h^s^1456^44.1^44.6^k
3tv|Thunderhorn Cloak|q|s|h|||q^758^Thunderhorn Cleansing^4^h^s^1412^47.5^63.6^k
3tz|Tribal Warrior's Shield|q||h|5593||q^744^Preparation for Ceremony^7^h^s^1456^37.7^59.8^k
3u1|Fortified Bindings|q||h|1182||q^746^Dwarven Digging^6^h^s^1412^46.7^63.4^k
3u2|Rough-hewn Kodo Leggings|q|s|h|||q^746^Dwarven Digging^6^h^s^1412^46.7^63.4^k
3u3|Skorn's Hammer|q|s|h|||q^770^The Demon Scarred Cloak^7^h^s
3u4|Cliff Runner Boots|q|s|h|||q^766^Mazzranache^5^h^s^1412^46.3^60.8^k
3u5|Plains Hunter Wristguards|q|s|h|||q^766^Mazzranache^5^h^s^1412^46.3^60.8^k
3u6|Compact Fighting Knife|q|s|h|||q^765^Supervisor Fizsprocket^7^h^s^1412^52.1^63.6^k
3u7|Vigilant Buckler|q|s|a|||q^697^Malin's Request^34^a^s^1417^46.6^47^k
3u8|Mistspray Kilt|q|s|h|||q^680^The Real Threat^35^h^s^1417^74^33.2^k
3u9|Sword of Hammerfall|q|s|h|||q^680^The Real Threat^35^h^s^1417^74^33.2^k
3ua|Ryedol's Hammer|q|s|a|||q^719^A Dwarf and His Tools^35^a^s
3ub|Enchanted Stonecloth Bracers|q|s||||q^716^Stone Is Better than Cloth^37^^s^1418^25.8^44.4^k
3uc|Prospector Gloves|Q|s|a|||q^704^Agmond's Fate^33^a^s^1432^65.8^65.6^k
3uf|Rock Pulverizer|q|s|a|||q^739^Murdaloc^37^a^s^1418^51^62.3^k
3ug|Skull of Impending Doom|q|s||||q^737^Forbidden Knowledge^35^^s^1455^50.5^6^k
3uj|Dwarf Captain's Sword|q|s|a|||q^762^An Ambassador of Evil^39^a^s
3uu|Blood Ring|dwx|s||||d^90^Grubbis^3.7^0^s~d^33^Odo the Blindwatcher^2.78^0^s
3uv|Azora's Will|dwx|s||||d^34^Targorr the Dread^6.06^0^s~d^90^Grubbis^3.7^0^s
3ux|Heart Ring|dwx|s||||d^33^Fenrus the Devourer^5.71^0^s~d^2959^Atrexis the Grave Knight^4.76^0^s
3uy|Glowing Green Talisman|dwx|s||||d^47^Roogug^8^0^s~d^90^Viscous Fallout^3.45^0^s
3uz|Crystal Starfire Medallion|Rdwx|s||||d^189^^0^0^s~m^2249^Ferocious Yeti^0^s
3v3|Band of Thorns|Rdwx|s||||d^47^Aggem Thorncurse^6.67^0^s~d^189^Interrogator Vishas^5.13^0^s
3v5|Mindbender Loop|dwx|s||||m^595^Bloodscalp Hunter^0^s~m^1144^Mosh'Ogg Witch Doctor^0^s
3v7|Welken Ring|wx|s||||m^258687^NPC 258687^0^s~m^2649^Witherbark Scalper^0^s
3vc|Artisan's Trousers|q|s||||q^1203^Jarl Needs a Blade^30^^s^1445^55.4^26.3^k
3vo|Lord Sakrasis' Scepter|Rw|s||||R^2541^Lord Sakrasis^0^s
3wt|Fire Wand|dw|s||||d^389^^0^0^s~m^454^Young Goretusk^0^s
3wv|Shadow Wand|dw|s||||d^2999^The Abandoned^6.9^0^s~d^389^Taragaman the Hungerer^6.67^0^s
3xg|Charred Razormane Wand|w|s||||m^3458^Razormane Seer^14.04^s
3xx|Stonesplinter Rags|Rw|s||||m^1162^Stonesplinter Scout^0^s~m^1161^Stonesplinter Trogg^0^s
3xz|Rathorian's Cape|Rw|s||||R^3470^Rathorian^0^s
3y0|Ritual Blade|Rw|s||||R^3470^Rathorian^0^s
3zw|Necklace of Harmony|Rw|s||||R^2600^Singer^0^s
3zx|Vibrant Silk Cape|w|||||w^0^0^k
3zy|Shiver Blade|Rw|sr||||R^3398^Gesharahan^0^s
3zz|Pulsating Hydra Heart|R|s||||R^3398^Gesharahan^25^s
403|Rhahk'Zor's Hammer|d|s||||d^36^Rhahk'Zor^34.15^0^s
407|Cruel Barb|d|s||||d^36^Edwin VanCleef^19.51^0^s
408|Thief's Blade|d|s||||d^36^Mr. Smite^41.46^0^s
409|Cape of the Brotherhood|d|s||||d^36^Edwin VanCleef^36.59^0^s
40a|Taskmaster Axe|d|s||||d^36^Sneed^31.71^0^s
40b|Gold-flecked Gloves|d|s||||d^36^Sneed^17.07^0^s
40c|Smite's Reaver|d|s||||d^36^Mr. Smite^31.71^0^s
40d|Cookie's Tenderizer|d|s||||d^36^Cookie^36.59^0^s
40e|Cookie's Stirring Rod|d|s||||d^36^Cookie^43.9^0^s
40f|Smelting Pants|d|s||||d^36^Gilnid^43.9^0^s
40g|Impaling Harpoon|d|s||||d^36^Captain Greenskin^46.34^0^s
40h|Emberstone Staff|d|s||||d^36^Captain Greenskin^21.95^0^s~d^36^Edwin VanCleef^2.44^0^s
40i|Corsair's Overshirt|d|s||||d^36^Edwin VanCleef^24.39^0^s
40n|Opaque Wand|dw|s||||d^33^Razorclaw the Butcher^5^0^s~d^36^Sneed^4.88^0^s
40o|Smoldering Wand|v|s||||V^252019^3340^^s
40p|Gloom Wand|v|s||||V^252019^3855^^s
40q|Burning Wand|v|s||||V^252019^5808^^s
40r|Dusk Wand|v|s||||V^252019^5830^^s
40s|Blazing Wand|dw|s||||d^36^Gilnid^4.88^0^s~d^2999^Bjork^3.57^0^s
40t|Scorching Wand|dwx|s||||d^189^Interrogator Vishas^5.13^0^s~d^129^^0^0^s
40u|Wand of Eventide|Rdwx|s||||d^2959^Unstable Sentinel^5^0^s~d^90^^0^0^s
40v|Ember Wand|dwx|sr||||d^189^^0^0^s~m^256952^Twilight Raider^0^s
40w|Umbral Wand|dwx|sr||||d^209^Nekrum Gutchewer^6.25^0^s~d^70^Archaedas^5.56^0^s
41g|Combustible Wand|v|s||||V^252019^14394^^s
41i|Pitchwood Wand|v|s||||V^252019^35727^^s
41j|Blackbone Wand|v|s||||V^252019^38731^^s
41k|Torchlight Wand|q|s||||q^104^The Coastal Menace^15^^s^1436^30.1^85.9^k
41l|Dwarven Flamestick|q|s|a|||q^297^Gathering Idols^13^a^s^1432^64.9^66.6^k
41m|Cinder Wand|q|s|h|||q^99^Arugal's Folly^10^h^s^1421^44.2^39.9^k
41n|Firebelcher|d|s||||d^43^^0^0^s
41o|Consecrated Wand|q|s|a|||q^223^Worgen in the Woods^26^a^s^1431^75.3^47.9^k
41p|Summoner's Wand|w|s||||m^2358^Dalaran Summoner^0^s
41q|Excavation Rod|q|s|a|||q^296^Ormer's Revenge^24^a^s^1437^38.1^51.1^k
41r|Rod of Sorrow|q|s|a|||q^685^Wanted!  Otto and Falconcrest^35^a^s
41s|Flash Wand|q|s||||q^705^Pearl Diving^32^^s^1418^42.4^52.9^k
41t|Burning Sliver|q|s|a|||q^504^Crushridge Warmongers^35^a^s^1424^49.5^58.7^k
41u|Charred Wand|q|s|h|||q^567^Dangerous!^23^h^s^1424^62.5^19.7^k
41w|Wand of Decay|q|s|h|||q^516^Beren's Peril^16^h^s^1421^44^41^k
41y|Rugged Spaulders|d|s||||d^33^Rethilgore^30.56^0^s
420|Kovork's Rattle|Rw|s||||R^2603^Kovork^0^s
421|Dark Hooded Cape|w|||||w^0^0^k
42a|Eye of Adaegus|rwx|sU||||m^6006^Shadowsworn Adept^0^s~d^249^Onyxia^2.52^1^k
42b|Scarlet Kris|rw|U||||d^249^Onyxia^2.52^1^k~m^11447^Mushgog^5.19^k
42i|Rose Mantle|q|s|a|||q^249^Morganth^22^a^s^1433^79.2^46.7^k
42j|Binding Girdle|q|s|h|||q^872^The Disruption Ends^10^h^s^1413^51.5^30.8^k
42n|Harpy Skinner|q|s|h|||q^876^Serena Bloodfeather^15^h^s
437|Gloves of the Moon|q|s|h|||q^913^Cry of the Thunderhawk^15^h^s^1413^44.9^59.1^k
43a|Cobalt Buckler|q|s|h|||q^913^Cry of the Thunderhawk^15^h^s^1413^44.9^59.1^k
43e|Wind Rider Staff|q|s|h|||q^913^Cry of the Thunderhawk^15^h^s^1413^44.9^59.1^k
43h|Privateer Musket|q|s|h|||q^891^The Guns of Northwatch^15^h^s^1413^62.3^39^k
43i|Sea Dog Britches|q|s|h|||q^891^The Guns of Northwatch^15^h^s^1413^62.3^39^k
43j|Buckled Boots|q|s|h|||q^898^Free From the Hold^15^h^s^1413^61.9^54.9^k
43k|Riveted Gauntlets|q|s|h|||q^898^Free From the Hold^15^h^s^1413^61.9^54.9^k
43l|Totemic Clan Ring|q|s|h|||q^849^Revenge of Gann^21^h^s^1413^46.1^78.1^k
43m|Boar Hunter's Cape|q|s|h|||q^899^Consumed by Hatred^15^h^s^1413^52^31.6^k
43n|Timberland Armguards|q|s|a|||q^4740^WANTED: Murkdeep!^15^a^s^1439^37.2^44.2^k
43o|Barkshell Tunic|q|s|h|||q^906^Betrayal from Within^20^h^s
43p|Dry Moss Tunic|q|s|h|||q^906^Betrayal from Within^20^h^s
43q|Zhovur Axe|q|s|h|||q^876^Serena Bloodfeather^15^h^s
43r|Bashing Pauldrons|w|s||||m^2478^Haren Swifthoof^100^s
43s|Padded Lamellar Boots|q|s||||q^888^Stolen Booty^11^^s^1413^62.7^36.3^k
43t|Elegant Shortsword|q|s|h|||q^876^Serena Bloodfeather^15^h^s
43u|Demolition Hammer|q|s|h|||q^893^Weapons of Choice^19^h^s^1413^45.1^57.7^k
43v|Everglow Lantern|q|s||||q^893^Weapons of Choice^19^h^s^1413^45.1^57.7^k~q^976^Supplies to Auberdine^19^a^s^1440^26.2^38.8^k
43w|Engineer's Hammer|q|s||||q^902^Samophlange^11^^s
43x|Welding Shield|q|s||||q^902^Samophlange^11^^s
43y|Flaring Baton|q|s||||q^863^The Escape^13^^s^1413^56.5^7.5^k
43z|Greasy Tinker's Pants|q|s||||q^863^The Escape^13^^s^1413^56.5^7.5^k
440|Cinched Belt|q|s|h|||q^872^The Disruption Ends^10^h^s^1413^51.5^30.8^k
449|Wayfaring Gloves|q|s||||q^888^Stolen Booty^11^^s^1413^62.7^36.3^k
44c|Cauldron Stirrer|q|s|h|||q^853^Apothecary Zamah^10^h^s^1413^51.5^30.2^k
44d|Spore-covered Tunic|q|s||||q^866^Root Samples^11^^s^1413^62.4^37.7^k
44f|Barkeeper's Cloak|q|s||||q^865^Raptor Horns^13^^s^1413^62.4^37.6^k
44g|Pointed Axe|q|s|h|||q^855^Centaur Bracers^9^h^s^1413^45.3^28.4^k
44h|Stonewood Hammer|q|s|h|||q^855^Centaur Bracers^9^h^s^1413^45.3^28.4^k
44i|Orcish Battle Bow|q|s|h|||q^855^Centaur Bracers^9^h^s^1413^45.3^28.4^k
44j|Pestilent Wand|v|s||||V^252019^15713^^s
44n|Bounty Hunter's Ring|q|s|h|||q^852^Hezrul Bloodmark^14^h^s^1413^45.3^28.4^k
44r|Beastmaster's Girdle|q|s|h|||q^873^Isha Awak^22^h^s^1413^65.8^43.8^k
44s|Branding Rod|q|s|h|||q^873^Isha Awak^22^h^s^1413^65.8^43.8^k
44t|Ward of the Vale|q|s|h|||q^873^Isha Awak^22^h^s^1413^65.8^43.8^k
45s|Thistlewood Dagger|q|s|a|4925||q^916^Webwood Venom^3^a^s^1438^57.8^41.7^k
45u|Archery Training Gloves|q|s|a|4914||q^456^The Balance of Nature^1^a^s^1438^58.7^44.3^k
45v|Woodland Shield|q|s|a|3276||q^917^Webwood Egg^1^a^s^1438^57.8^41.7^k
45y|Canopy Leggings|q|s|a|4921||q^459^The Woodland Protector^1^a^s^1438^57.8^45.1^k
45z|Tracking Boots|q|s|a|||q^459^The Woodland Protector^1^a^s^1438^57.8^45.1^k
464|Serpent's Shoulders|d|s||||d^43^Lady Anacondra^24.44^0^s
465|Draped Cloak|q|s|a|4920||q^457^The Balance of Nature^1^a^s^1438^58.7^44.3^k
46j|Feral Bracers|q|s|a|||q^932^Twisted Hatred^4^a^s^1438^55.5^56.9^k
46k|Banshee Armor|q|s|h|||q^924^The Demon Seed^9^h^s^1413^62.4^20.1^k
46m|Brambleweed Leggings|w|||||w^0^0^k
46n|Boahn's Fang|w|||||w^0^0^k
46p|Runescale Girdle|w|||||w^0^0^k
46q|Serpent's Kiss|w|||||w^0^0^k
477|Gold-plated Buckler|d|s||||d^36^Miner Johnson^0^0^s
478|Miner's Cape|d|s||||d^36^Miner Johnson^100^0^s
47m|Dirtwood Belt|q|s|a|||q^2499^Oakenscowl^4^a^s^1438^60.9^68.4^k
47n|Defender Axe|q|s|a|||q^486^Ursal the Mauler^7^a^s^1438^55.9^57.3^k
49w|Pearl-handled Dagger|c|s||||c^Blacksmithing^110^6517^f
49x|Iridescent Hammer|c|s||||c^Blacksmithing^115^6518^f
49y|Pearl-clasped Cloak|c|s||||c^Tailoring^90^6521^f
4az|Militia Warhammer|q|s|a|||q^18^Brotherhood of Thieves^2^a^s^1429^48.1^42.9^k
4b0|Militia Hammer|q|s|a|||q^18^Brotherhood of Thieves^2^a^s^1429^48.1^42.9^k
4b1|Smooth Walking Staff|q|s|a|||q^218^The Stolen Journal^1^a^s^1426^25.1^75.8^k
4b6|Thistlewood Blade|q|s|a|||q^916^Webwood Venom^3^a^s^1438^57.8^41.7^k
4b7|Thornroot Club|q|s|a|||q^486^Ursal the Mauler^7^a^s^1438^55.9^57.3^k
4b9|Moss-covered Gauntlets|q|s|a|||q^2499^Oakenscowl^4^a^s^1438^60.9^68.4^k
4ba|Cord Bracers|q|s|a|||q^938^Mist^7^a^s^1438^31.5^31.6^k
4bb|Rain-spotted Cape|q|s|a|||q^937^The Enchanted Glade^6^a^s^1438^38.3^34.4^k
4bc|Shackled Girdle|q|s|a|||q^937^The Enchanted Glade^6^a^s^1438^38.3^34.4^k
4bd|Crag Buckler|q|s|a|4967||q^938^Mist^7^a^s^1438^31.5^31.6^k
4bg|Ashwood Bow|q|s|a|||q^935^Crown of the Earth^6^a^s^1438^56.1^61.7^k
4bo|Elven Wand|q|s|a|||q^957^Bashal'Aran^8^a^s^1439^44.2^36.3^k
4bp|Pruning Knife|q|s|a|||q^923^Tumors^4^a^s^1457^38.4^21.6^k
4bq|Gardening Gloves|q|s|a|||q^919^Timberling Sprouts^4^a^s^1438^60.9^68.4^k
4bs|Living Cowl|w|||||w^0^0^k
4bt|Steadfast Cinch|q|s|a|||q^994^Escape Through Force^17^a^s^1439^45^85.3^k
4bu|Gustweald Cloak|q|s|a|10638||q^947^Cave Mushrooms^12^a^s^1439^37.3^43.7^k
4bv|Tear of Grief|q|s|a|||q^963^For Love Eternal^11^a^s^1439^35.8^43.7^k
4bw|Ivy Cuffs|q|s|a|||q^958^Tools of the Highborne^9^a^s^1439^37.4^40.2^k
4bx|Staff of the Purifier|q|s|a|||q^973^The Tower of Althalaxx^19^a^s^1440^26.2^38.7^k
4by|Seraph's Strike|q|s|a|||q^981^The Tower of Althalaxx^26^a^s^1439^55^24.9^k
4bz|Woodsman Sword|q|s|a|||q^951^Mathystra Relics^15^a^s^1439^43.6^76.4^k
4c0|Gutwrencher|d|||||d^209^Chief Ukorz Sandscalp^0.02^0^k~d^209^Witch Doctor Zum'rah^0.02^0^k
4c1|Vagabond Leggings|q|s|a|||q^957^Bashal'Aran^8^a^s^1439^44.2^36.3^k
4c2|Scout's Cloak|q|s|a|||q^938^Mist^7^a^s^1438^31.5^31.6^k
4c6|Clergy Ring|q|s|a|||q^973^The Tower of Althalaxx^19^a^s^1440^26.2^38.7^k
4c8|Circlet of the Order|w|s||||m^2584^Stromgarde Defender^0^s
4ca|Skullchipper|q|s|a|||q^943^The Absent Minded Prospector^19^a^s^1437^10.8^60.4^k
4cb|Relic Blade|q|s|a|||q^943^The Absent Minded Prospector^19^a^s^1437^10.8^60.4^k
4cd|Hammerfist Gloves|q|s|a|||q^741^The Absent Minded Prospector^15^a^s^1439^37.5^41.8^k
4ce|Windfelt Gloves|q|s|a|||q^741^The Absent Minded Prospector^15^a^s^1439^37.5^41.8^k
4ff|Barbaric Harness|c|s||||c^Leatherworking^185^6661^f
4fk|Pale Skinner|Rw|s||||R^472^Fedfennel^0^s
4fp|Scythe Axe|Rw|s||||R^2090^Ma'ruk Wyrmscale^0^s
4fq|Warchief's Girdle|Rw|s||||R^2090^Ma'ruk Wyrmscale^0^s
4fr|Webwing Cloak|Rw|s||||R^4015^Pridewing Patriarch^0^s
4fs|Wyvern Tailspike|Rw|sr||||R^4015^Pridewing Patriarch^0^s
4ft|Ruffled Chaplet|Rw|s||||R^3792^Terrowulf Packlord^0^s
4fu|Wolfpack Medallion|w|||||w^0^0^k
4fw|Sliverblade|dw|s||||d^189^^0^0^s~m^4291^Scarlet Diviner^0^s
4fx|Hardwood Cudgel|q|s|a|||q^951^Mathystra Relics^15^a^s^1439^43.6^76.4^k
4g1|Anvilmar Sledge|q|s|a|||q^182^The Troll Cave^1^a^s^1426^25^75.7^k
4g6|Lesser Wizard's Robe|c|s||||c^Tailoring^130^6690^f
4g7|Violet Robes|w|s||||m^1397^Frostmane Seer^3.89^s
4ga|Robes of Arcana|c|s||||c^Tailoring^125^6692^f
4gg|Elder's Cane|q|s|h|||q^757^Rite of Strength^1^h^s^1412^42.5^90.1^k
4gh|Brave's Axe|q|s|h|||q^757^Rite of Strength^1^h^s^1412^42.5^90.1^k
4gj|Forsaken Bastard Sword|q|s|h|||q^381^The Scarlet Crusade^2^h^s^1420^32.1^66^k
4gk|Murloc Scale Belt|c|s||||c^Leatherworking^65^6702^f
4gl|Murloc Scale Breastplate|c|s||||c^Leatherworking^70^6703^f
4gm|Thick Murloc Armor|c|s||||c^Leatherworking^145^6704^f
4gn|Murloc Scale Bracers|c|||||c^Leatherworking^165^6705^f
4hg|Robes of Antiquity|q|s|a|||q^1009^Ruuzel^20^a^s^1440^14.8^31.2^k
4hh|Emil's Brand|q|s|a|||q^1012^Insane Druids^27^a^s^1440^85.3^44.7^k
4hi|Snapbrook Armor|q|s|a|||q^1035^Fallen Sky Lake^25^a^s^1440^37.3^51.8^k
4hj|Glacial Stone|q|s|a|||q^1046^Raene's Cleansing^25^a^s
4hl|Lunaris Bow|q|s|a|||q^1044^Answered Questions^25^a^s^1431^75.3^48.9^k
4hm|Moonbeam Wand|q|s|a|||q^1044^Answered Questions^25^a^s^1431^75.3^48.9^k
4hn|Sunblaze Coif|dw|s||||m^4283^Scarlet Sentry^0^s~d^189^Houndmaster Loksey^0.01^0^k
4ho|Faerie Mantle|q|s|a|||q^1031^The Branch of Cenarius^27^a^s^1440^78.3^44.9^k
4kw|Animal Skin Belt|q|s|h|||q^768^Gathering Leather^4^h^s^1456^44.1^44.6^k
4kz|Sewing Gloves|q|s|h|||q^375^The Chill of Death^7^h^s^1420^61.9^52.6^k
4l0|Bone Buckler|q|s|h|||q^411^The Prodigal Lich Returns^7^h^s^1420^68.2^42^k
4l1|Brass Scale Pants|q|s|h|||q^398^Wanted: Maggot Eye^6^h^s^1420^60.7^51.6^k
4l3|Rift Bracers|dw|s||||d^33^Fenrus the Devourer^2.86^0^s~m^4627^Arugal's Voidwalker^3.39^s
4l4|Greaves of the People's Militia|q|s|a|||q^153^Red Leather Bandanas^10^a^s^1436^54^52.9^k
4lg|Blacksmith Hammer|dvw|s||||V^2684^18^^s~d^90^Tink Sprocketwhistle^0.02^0^k
4lh|Handstitched Leather Vest|c|s||||c^Leatherworking^1^7126^f
4li|Fine Leather Pants|c|s||||c^Leatherworking^80^7133^f
4ll|Dark Leather Pants|c|s||||c^Leatherworking^115^7135^f
4lm|Guardian Pants|c|s||||c^Leatherworking^155^7147^f
4ln|Barbaric Leggings|c|s||||c^Leatherworking^145^7149^f
4lo|Barbaric Shoulders|c|s||||c^Leatherworking^170^7151^f
4lp|Guardian Cloak|c|s||||c^Leatherworking^160^7153^f
4lq|Guardian Gloves|c|s||||c^Leatherworking^185^7156^f
4lr|Girdle of Nobility|Rw|s||||R^596^Brainwashed Noble^0^s
4lt|Regent's Cloak|Rw|s||||R^2283^Ravenclaw Regent^0^s
4lu|Serpent Gloves|d|s||||d^43^Lord Serpentis^17.07^0^s~d^43^Verdan the Everliving^4.55^0^s
4lv|Feathered Cape|u|||||
4lz|Ruffian Belt|w|||||w^0^0^k
4ns|Golden Scale Bracers|c|s||||c^Blacksmithing^185^7223^f
4oa|Blackened Leather Belt|q|s|a|4954||q^457^The Balance of Nature^1^a^s^1438^58.7^44.3^k
4ob|Nomadic Vest|q||h|4907||q^780^The Battleboars^1^h^s^1412^44.5^77.6^k
4oc|Flax Bracers|q||h|11187||q^376^The Damned^2^h^s^1420^30.9^66.1^k
4od|Graystone Bracers|q|s|a|||q^919^Timberling Sprouts^4^a^s^1438^60.9^68.4^k
4oe|Heavy Cord Bracers|q||h|1183||q^786^Thwarting Kolkar Aggression^5^h^s^1411^54.5^74.5^k
4of|Cold Steel Gauntlets|q|s|h|||q^358^Graverobbers^4^h^s^1420^61.3^50.8^k
4om|Wolfskin Bracers|q|s|a|4908||q^33^Wolves Across the Border^1^a^s^1429^48.9^40.1^k
4os|Tapered Pants|q|s|a|||q^6^Bounty on Garrick Padfoot^2^a^s
4ou|Pikeman Shield|q|s|a|4911||q^54^Report to Goldshire^1^a^s^1429^48.9^41.6^k
4p0|Stormwind Guard Leggings|q|s|a|||q^176^Wanted:  "Hogger"^6^a^s^1429^24.5^74.7^k
4p1|Footman Tunic|q|s|a|||q^176^Wanted:  "Hogger"^6^a^s^1429^24.5^74.7^k
4p3|Chausses of Westfall|Q|s|a|||q^166^The Defias Brotherhood^17^a^s^1436^56.3^47.6^k
4p8|Black Whelp Boots|q|s|a|||q^122^Underbelly Scales^14^a^s
4p9|Orc Crusher|q|s|a|||q^19^Tharil'zun^20^a^s
4pa|Piercing Axe|Q|s|a|||q^214^Red Silk Bandanas^14^a^s
4pb|Wandering Boots|q|s|a|||q^346^Return to Kristoff^20^a^s^1429^49.6^40.4^k
4qr|Ratty Old Belt|Rw|s||||R^79^Narg the Taskmaster^0^s
4qs|Web-covered Boots|R|s||||R^471^Mother Fang^90^s
4rf|Wolf Handler Gloves|q|s|a|10636||q^179^Dwarven Outfitters^1^a^s^1426^29.9^71.3^k
4rh|Snow Boots|q|s|a|3274||q^170^A New Threat^1^a^s^1426^29.7^71.3^k
4rk|Dwarven Kite Shield|q|s|a|||q^218^The Stolen Journal^1^a^s^1426^25.1^75.8^k
4rl|Ironwrought Bracers|q|s|a|||q^312^Tundra MacGrann's Stolen Stash^7^a^s^1426^34.6^51.6^k
4rn|Privateer's Cape|Rw|s||||R^520^Brack^0^s
4ro|Slarkskin|w|||||w^0^0^k
4rt|Bear Shawl|q|s|a|11850||q^170^A New Threat^1^a^s^1426^29.7^71.3^k
4ru|Trogg Slicer|q|s|a|||q^297^Gathering Idols^13^a^s^1432^64.9^66.6^k
4rv|Dwarven Defender|q|s|a|||q^217^In Defense of the King's Lands^12^a^s^1432^23.2^73.8^k
4rw|Mud Stompers|q|s|a|||q^309^Protecting the Shipment^10^a^s^1432^52.2^69.4^k
4rx|Durable Chain Shoulders|q|s|a|||q^256^WANTED: Chok'sul^17^a^s^1432^37.2^46.5^k
4rz|Kimbra Boots|q|s|a|||q^256^WANTED: Chok'sul^17^a^s^1432^37.2^46.5^k
4s2|Barreling Reaper|q|s|a|||q^474^Defeat Nek'rosh^27^a^s^1437^47.5^46.8^k
4s3|Wax-polished Armor|Rw|s||||R^1425^Grizlak^0^s
4s5|Loch Croc Hide Vest|w|||||w^0^0^k
4s6|Jurassic Wristguards|w|||||w^0^0^k
4s7|Black Widow Band|Rw|sU||||R^1112^Leech Widow^0^s
4s8|Garneg's War Belt|Rw|s||||R^2108^Garneg Charskull^0^s
4s9|Lithe Boots|Rw|s||||R^99^Morgaine the Sly^0^s
4sa|Fingerless Gloves|w|||||w^0^0^k
4sb|Thuggish Shield|Rw|s||||R^61^Thuros Lightfingers^0^s
4sc|Tribal Worg Helm|Rw|s||||R^507^Fenros^0^s
4sd|Burrowing Shovel|Rw|s||||R^1424^Master Digger^0^s
4se|Rock Chipper|R|s||||R^1424^Master Digger^75^s
4sm|Heavy Copper Maul|c|s||||c^Blacksmithing^65^7408^f
4sn|Balanced Fighting Stick|q|s|a|||q^176^Wanted:  "Hogger"^6^a^s^1429^24.5^74.7^k
4ss|Meteor Shard|d|s||||d^33^Archmage Arugal^44.44^0^s
4sv|Crest of Darkshire|q|s|a|||q^253^Bride of the Embalmer^25^a^s^1431^71.9^46.5^k
4sy|Bloody Apron|d|s||||d^33^Razorclaw the Butcher^22.22^0^s
4ta|Brown Linen Robe|c|s||||c^Tailoring^30^7623^f
4tb|Red Linen Vest|c|s||||c^Tailoring^35^7629^f
4tc|Blue Linen Vest|c|s||||c^Tailoring^35^7630^f
4td|White Linen Robe|c|s||||c^Tailoring^30^7624^f
4te|Blue Linen Robe|c|s||||c^Tailoring^45^7633^f
4tf|Green Woolen Robe|c|||||c^Tailoring^90^7636^f
4tz|Blue Overalls|c|s||||c^Tailoring^75^7639^f
4u0|Greater Adept's Robe|c|s||||c^Tailoring^90^7643^f
4u2|Disciple's Vest|Rw|sr||||m^504^Defias Trapper^0^s~m^250625^NPC 250625^0^s
4u3|Disciple's Pants|Rw|sr||||m^126^Murloc Coastrunner^0^s~m^1778^Ferocious Grizzled Bear^0^s
4u4|Pioneer Tunic|dwx|sr||||d^3065^Plunder^4^0^s~m^95^Defias Smuggler^0^s
4u5|Pioneer Trousers|wx|sr||||m^504^Defias Trapper^0^s~m^263389^NPC 263389^0^s
4ui|Sacred Burial Trousers|q|s|h|||q^550^Battle of Hillsbrad^27^h^s^1424^62.3^20.3^k
4ve|Wolfmaster Cape|d|s||||d^33^Wolf Master Nandos^33.33^0^s
4vi|Odo's Ley Staff|d|s||||d^33^Odo the Blindwatcher^41.67^0^s
4vj|Girdle of the Blindwatcher|d|s||||d^33^Odo the Blindwatcher^27.78^0^s
4vk|Commander's Crest|d|s||||d^33^Commander Springvale^38.89^0^s
4vl|Silverlaine's Family Seal|d|s||||d^33^Baron Silverlaine^33.33^0^s
4vn|Baron's Scepter|d|s||||d^33^Baron Silverlaine^33.33^0^s
4vo|Robes of Arugal|d|s||||d^33^Archmage Arugal^30.56^0^s
4vr|The Pacifier|w|||||w^0^0^k
4vv|Howling Blade|w|U||||w^0^0^k
4vw|Black Pearl Ring|w|U||||w^0^0^k
4vx|Spikelash Dagger|Rw|s||||R^7016^Lady Vespira^0^s
4vz|Grizzled Boots|Q|s|h|||q^1013^The Book of Ur^21^h^s^1458^53.9^54.5^k
4w0|Infantry Tunic|Rdwx|sr||||d^3065^^0^0^s~m^504^Defias Trapper^0^s
4w1|Infantry Leggings|w|sr||||m^36^Harvest Golem^0^s~m^95^Defias Smuggler^0^s
4w4|Fenrus' Hide|d|s||||d^33^Fenrus the Devourer^25.71^0^s
4w5|Eerie Stable Lantern|w|s||||m^3864^Fel Steed^8.24^s
4we|Rough Bronze Boots|c|s||||c^Blacksmithing^95^7817^f
4x6|Seer's Cape|dw|s||||d^3065^Plunder^4^0^s~d^2999^Bjork^3.57^0^s
4x7|Inscribed Leather Belt|Rdw|s||||d^33^Rethilgore^5.56^0^s~d^36^^0^0^s
4x8|Inscribed Buckler|dw|s||||d^3065^Plunder^4^0^s~d^2999^Bjork^3.57^0^s
4x9|Bright Cloak|dwx|s||||d^33^^0^0^s~m^1706^Defias Prisoner^0^s
4xa|Forest Leather Belt|dwx|s||||d^33^Odo the Blindwatcher^2.78^0^s~d^33^Archmage Arugal^2.78^0^s
4xb|Forest Buckler|dwx|s||||m^433^Shadowhide Gnoll^0^s~m^568^Shadowhide Warrior^0^s
4xe|Glimmering Mail Legguards|dwx|s||||m^2248^Cave Yeti^0^s~m^2345^Dun Garok Rifleman^0^s
4xf|Glimmering Mail Bracers|Rdwx|s||||d^2959^Fel Ancient^4.76^0^s~d^90^^0^0^s
4xg|Glimmering Mail Pauldrons|Rdwx|s||||m^2248^Cave Yeti^0^s~m^205^Nightbane Dark Runner^0^s
4xh|Glimmering Mail Coif|Rdwx|s||||m^1051^Dark Iron Dwarf^0^s~m^1150^River Crocolisk^0^s
4xk|Belt of Arugal|d|s||||d^33^Archmage Arugal^25^0^s
4xl|Silver-thread Gloves|dwx|s||||d^90^Viscous Fallout^6.9^0^s~d^2959^Mana Devourer^5.26^0^s
4xm|Silver-thread Boots|dwx|s||||d^2959^Shade of the Archmage^5^0^s~d^2998^Relic Guardian^5^0^s
4xn|Silver-thread Amice|dwx|s||||d^90^Viscous Fallout^6.9^0^s~m^206^Nightbane Vile Fang^0^s
4xo|Emblazoned Chestpiece|Rdwx|s||||d^90^Viscous Fallout^6.9^0^s~m^920^Nightbane Tainted One^0^s
4xp|Emblazoned Gloves|Rdwx|s||||d^2959^Unstable Sentinel^5^0^s~d^90^Viscous Fallout^3.45^0^s
4xq|Emblazoned Belt|dwx|s||||d^90^^0^0^s~m^7603^Leprous Assistant^0^s
4xr|Emblazoned Shoulders|dwx|s||||d^189^Interrogator Vishas^5.13^0^s~d^33^^0^0^s
4xs|Glimmering Shield|Rdwx|s||||d^90^Crowd Pummeler 9-60^3.7^0^s~m^920^Nightbane Tainted One^0^s
4xu|Mail Combat Leggings|dwx|s||||d^189^Houndmaster Loksey^3.85^0^s~m^691^Lesser Water Elemental^0^s
4xv|Mail Combat Armguards|Rdwx|s||||m^4304^Scarlet Tracking Hound^0^s~m^694^Bloodscalp Axe Thrower^0^s
4xw|Mail Combat Spaulders|dwx|s||||d^90^Mekgineer Thermaplugg^3.57^0^s~d^189^^0^0^s
4xx|Nightsky Trousers|dwx|s||||m^258799^NPC 258799^0^s~m^2574^Drywhisker Digger^0^s
4xy|Nightsky Boots|dwx|s||||m^4296^Scarlet Adept^0^s~m^940^Kurzen Medicine Man^0^s
4xz|Nightsky Wristbands|Rdwx|s||||d^2959^Unstable Sentinel^5^0^s~d^189^^0^0^s
4y0|Insignia Gloves|dwx|s||||m^587^Bloodscalp Warrior^0^s~m^588^Bloodscalp Scout^0^s
4y1|Insignia Belt|dwx|s||||d^189^^0^0^s~m^4287^Scarlet Gallant^0^s
4y2|Insignia Bracers|Rdwx|s||||R^507^Fenros^0^s~m^937^Kurzen Jungle Fighter^0^s
4y3|Chief Brigadier Armor|Rdwx|s||||d^70^Archaedas^11.11^0^s~m^92^Rock Elemental^0^s
4y4|Chief Brigadier Boots|dwx|s||||d^70^^0^0^s~m^256807^Shore Crawler^0^s
4y5|Chief Brigadier Bracers|dwx|s||||d^189^^0^0^s~m^691^Lesser Water Elemental^0^s
4y6|Seal of Sylvanas|Q|s|h|||q^1014^Arugal Must Die^22^h^s^1421^44.2^39.9^k
4y8|Aurora Boots|dwx|s||||d^70^^0^0^s~m^2242^Syndicate Spy^0^s
4y9|Aurora Cloak|dwx|s||||d^33^^0^0^s~m^4540^Scarlet Monk^0^s
4ya|Aurora Sash|dwx|s||||d^189^^0^0^s~m^4295^Scarlet Myrmidon^0^s
4yb|Glyphed Mitts|wx|s||||m^2588^Syndicate Prowler^0^s~m^4295^Scarlet Myrmidon^0^s
4yc|Glyphed Boots|dwx|s||||d^189^^0^0^s~m^660^Bloodscalp Witch Doctor^0^s
4yd|Glyphed Belt|dwx|s||||d^189^^0^0^s~m^761^Lost One Seer^0^s
4ye|Glyphed Helm|dwx|s||||d^70^^0^0^s~m^667^Skullsplitter Warrior^0^s
4yf|Blackforge Greaves|wx|s||||m^5844^Dark Iron Slaver^0^s~m^256795^Twilight Fanatic^0^s
4yg|Blackforge Cape|Rwx|s||||m^258042^NPC 258042^0^s~m^1564^Bloodsail Warlock^0^s
4yh|Blackforge Girdle|wx|s||||m^4854^Grimlok^0^s~m^7320^Stonevault Mauler^0^s
4yi|Blackforge Bracers|wx|s||||m^2893^Stonevault Bonesnapper^0^s
4yj|Mistscape Robe|wx|s||||m^2929^Savage Owlbeast^0^s~m^4467^Vilebranch Soothsayer^0^s
4yk|Mistscape Gloves|wx|s||||m^257885^NPC 257885^0^s~m^1563^Bloodsail Swashbuckler^0^s
4yl|Mistscape Wizard Hat|wx|s||||m^2791^Enraged Rock Elemental^0^s~m^7321^Stonevault Flameweaver^0^s
4ym|Imperial Leather Breastplate|dwx|s||||d^70^^0^0^s~m^680^Mosh'Ogg Lord^0^s
4yn|Imperial Leather Boots|dwx|s||||d^70^Ancient Stone Keeper^5.56^0^s~m^678^Mosh'Ogg Mauler^0^s
4yo|Imperial Cloak|wx|s||||m^1557^Elder Mistvale Gorilla^0^s~m^258042^NPC 258042^0^s
4yp|Imperial Leather Helm|wx|s||||m^92^Rock Elemental^0^s~m^669^Skullsplitter Hunter^0^s
4yw|Brainlash|d|s||||d^209^Witch Doctor Zum'rah^0^0^s
4z3|Worn Turtle Shell Shield|d|s||||d^43^Kresh^45.24^0^s
4z4|Tail Spike|d|s||||d^43^Skum^43.59^0^s
4z5|Glowing Lizardscale Cloak|d|s||||d^43^Skum^28.21^0^s
4zf|Savage Trodders|d|s||||d^43^Lord Serpentis^31.71^0^s
4zg|Cobrahn's Grasp|d|s||||d^43^Lord Cobrahn^21.43^0^s
4zh|Slime-encrusted Pads|d|s||||d^43^Mutanus the Devourer^30.77^0^s
4zj|Deep Fathom Ring|d|s||||d^43^Mutanus the Devourer^30.77^0^s
4zl|Robe of the Moccasin|d|s||||d^43^Lord Cobrahn^28.57^0^s
4zm|Deviate Scale Cloak|c|s||||c^Leatherworking^65^7953^f
4zn|Deviate Scale Gloves|c|s||||c^Leatherworking^80^7954^f
4zo|Deviate Scale Belt|c|s||||c^Leatherworking^90^7955^f
4zp|Venomstrike|d|s||||d^43^Lord Serpentis^29.27^0^s
4zs|Stinging Viper|d|s||||d^43^Lord Pythas^30.23^0^s
4zt|Armor of the Fang|d|s||||d^43^Lord Pythas^37.21^0^s
4zx|Grassland Sash|q|s|h|||q^899^Consumed by Hatred^15^h^s^1413^52^31.6^k
500|Slick Deviate Leggings|Q|s||||q^1486^Deviate Hides^13^^s^1414^51.9^55.4^k
501|Dagmire Gauntlets|Q|s||||q^1487^Deviate Eradication^16^^s
502|Firewalker Boots|q|s|h|||q^501^Elixir of Pain^21^h^s^1424^61.5^19.2^k
50m|Violet Scale Armor|q|s|h|||q^868^Egg Hunt^17^h^s^1413^51.1^29.6^k
50n|Harlequin Robes|q|s|h|||q^868^Egg Hunt^17^h^s^1413^51.1^29.6^k
50o|Wingblade|Q|s|h|||q^914^Leaders of the Fang^17^h^s^1456^75.8^31.2^k
50p|Crescent Staff|Q|s|h|||q^914^Leaders of the Fang^17^h^s^1456^75.8^31.2^k
50q|Infantry Boots|w|s||||m^95^Defias Smuggler^0^s~m^448^Hogger^0^s
50r|Infantry Bracers|Rw|s||||m^95^Defias Smuggler^0^s~m^474^Defias Rogue Wizard^0^s
50t|Infantry Belt|Rw|s||||m^118^Prowler^0^s~m^95^Defias Smuggler^0^s
50u|Infantry Gauntlets|w|s||||m^95^Defias Smuggler^0^s~m^36^Harvest Golem^0^s
50v|Journeyman's Robe|w|s||||m^95^Defias Smuggler^0^s~m^478^Riverpaw Outrunner^0^s
50w|Disciple's Robe|dw|sr||||d^3065^^0^0^s~m^95^Defias Smuggler^0^s
50x|Disciple's Sash|Rw|s||||m^834^Coyote^0^s~m^117^Riverpaw Gnoll^0^s
50y|Disciple's Cloak|w|s||||m^478^Riverpaw Outrunner^0^s~m^95^Defias Smuggler^0^s
50z|Disciple's Gloves|w|s||||m^95^Defias Smuggler^0^s~m^199^Young Fleshripper^0^s
511|Pioneer Belt|Rw|s||||m^95^Defias Smuggler^0^s~m^474^Defias Rogue Wizard^0^s
512|Pioneer Boots|w|s||||m^95^Defias Smuggler^0^s~m^117^Riverpaw Gnoll^0^s
513|Pioneer Bracers|Rw|s||||m^118^Prowler^0^s~m^732^Murloc Lurker^0^s
515|Pioneer Gloves|w|s||||m^36^Harvest Golem^0^s~m^474^Defias Rogue Wizard^0^s
517|Buckled Harness|v|s|h|||V^3359^1422^h^s
518|Studded Leather Harness|v|s|h|||V^3359^2870^h^s
519|Grunt's Harness|v|s|h|||V^3359^5167^h^s
51a|Battle Harness|v|s|h|||V^3359^12487^h^s
51b|Ancestral Robe|Rdw|s||||d^389^^0^0^s~m^2164^Rabid Thistle Bear^0^s
51c|Spellbinder Robe|dw|s||||d^3065^Infurnus^3.85^0^s~d^2999^Rath'mael^3.03^0^s
51f|Barbaric Cloth Robe|dw|s||||d^43^^0^0^s~m^3636^Deviate Ravager^0^s
51k|Willow Vest|Rdwx|sr||||d^36^Gilnid^9.76^0^s~m^657^Defias Pirate^0^s
51l|Willow Boots|Rdwx|sr||||d^3065^Plunder^4^0^s~d^2999^Rath'mael^3.03^0^s
51m|Willow Robe|Rdwx|sr||||d^33^^0^0^s~d^36^^0^0^s
51n|Willow Belt|Rdwx|sr||||d^2999^Witherfang^6.9^0^s~d^36^Gilnid^4.35^0^s
51o|Willow Pants|Rdwx|sr||||d^36^Captain Greenskin^4.88^0^s~d^33^^0^0^s
51p|Willow Gloves|Rdwx|sr||||d^3065^Durgen Dirgehammer^4.17^0^s~d^2999^Witherfang^3.45^0^s
51q|Willow Cape|Rdwx|sr||||d^2999^Rath'mael^9.09^0^s~d^2999^Bjork^3.57^0^s
51r|Willow Bracers|Rdw|sr||||d^3065^Infurnus^3.85^0^s~d^3065^Faldrim Anvilmar^3.57^0^s
51t|Soldier's Armor|Rdw|sr||||d^33^Rethilgore^5.26^0^s~d^36^Sneed^4.88^0^s
51u|Soldier's Leggings|Rdw|sr||||d^2999^^0^0^s~d^36^^0^0^s
51v|Soldier's Gauntlets|Rdw|sr||||d^3065^Durgen Dirgehammer^4.17^0^s~d^33^^0^0^s
51w|Soldier's Girdle|Rdw|sr||||d^36^Captain Greenskin^4.88^0^s~d^3065^Plunder^4^0^s
51x|Soldier's Cloak|Rw|s||||m^263389^NPC 263389^0^s~m^263396^NPC 263396^0^s
51y|Soldier's Wristguards|dw|sr||||d^3065^Plunder^4^0^s~m^589^Defias Pillager^0^s
51z|Soldier's Boots|Rdw|sr||||d^2999^Viktor the Vile^3.7^0^s~d^2999^The Abandoned^3.45^0^s
520|Bard's Tunic|Rdw|sr||||d^33^Baron Silverlaine^5.56^0^s~d^33^Wolf Master Nandos^2.78^0^s
521|Bard's Trousers|Rdw|sr||||d^3065^Faldrim Anvilmar^3.57^0^s~d^33^^0^0^s
522|Bard's Gloves|Rdw|sr||||d^3065^Faldrim Anvilmar^3.57^0^s~d^2999^^0^0^s
523|Bard's Cloak|Rw|s||||m^114^Harvest Watcher^0^s~m^263389^NPC 263389^0^s
524|Bard's Bracers|Rdw|sr||||d^3065^Durgen Dirgehammer^4.17^0^s~d^3065^Infurnus^3.85^0^s
525|Bard's Boots|dw|sr||||d^36^Rhahk'Zor^4.35^0^s~d^2999^Witherfang^3.45^0^s
526|Bard's Belt|Rdw|sr||||d^2999^Viktor the Vile^3.7^0^s~m^712^Redridge Thrasher^0^s
527|Bard's Buckler|dw|sr||||d^33^^0^0^s~d^3065^^0^0^s
528|Soldier's Shield|Rdw|sr||||d^36^^0^0^s~m^598^Defias Miner^0^s
529|Seer's Padded Armor|Rdw|s||||d^36^^0^0^s~m^422^Murloc Flesheater^0^s
52a|Shimmering Boots|Rdwx|sr||||d^36^Gilnid^4.35^0^s~d^33^^0^0^s
52b|Shimmering Bracers|Rdwx|sr||||d^36^Captain Greenskin^4.88^0^s~d^33^^0^0^s
52c|Shimmering Cloak|Rdwx|sr||||d^36^Cookie^4.88^0^s~d^36^Captain Greenskin^2.44^0^s
52d|Shimmering Gloves|Rdwx|sr||||d^33^Commander Springvale^5.56^0^s~d^34^^0^0^s
52e|Shimmering Amice|Rdwx|s||||d^33^^0^0^s~m^1707^Defias Captive^0^s
52f|Shimmering Armor|Rdwx|sr||||d^90^^0^0^s~R^4015^Pridewing Patriarch^0^s
52g|Shimmering Trousers|Rdwx|sr||||d^43^Mutanus the Devourer^5.13^0^s~d^34^Bazil Thredd^3.7^0^s
52h|Shimmering Robe|Rdwx|sr||||d^90^^0^0^s~d^33^^0^0^s
52i|Shimmering Sash|dwx|sr||||d^43^Mutanus the Devourer^5^0^s~d^34^Targorr the Dread^3.03^0^s
52j|Scouting Buckler|dwx|sr||||d^34^Bazil Thredd^5.56^0^s~d^33^Commander Springvale^5^0^s
52k|Defender Shield|dwx|sr||||d^36^Captain Greenskin^4.88^0^s~d^33^^0^0^s
52l|Defender Boots|Rdwx|sr||||d^34^Dextren Ward^3.7^0^s~d^34^Kam Deepfury^3.45^0^s
52m|Defender Bracers|Rdwx|sr||||d^36^^0^0^s~m^657^Defias Pirate^0^s
52n|Defender Cloak|Rdwx|sr||||d^33^Baron Silverlaine^5.56^0^s~d^36^Mr. Smite^4.88^0^s
52o|Defender Girdle|Rdwx|sr||||d^36^Mr. Smite^4.35^0^s~m^3654^Mutanus the Devourer^0^s
52p|Defender Gauntlets|Rdwx|sr||||d^33^Commander Springvale^5.56^0^s~d^34^^0^0^s
52q|Defender Leggings|Rdwx|sr||||d^43^Mutanus the Devourer^7.69^0^s~d^34^Kam Deepfury^6.9^0^s
52r|Defender Spaulders|Rdwx|s||||d^90^^0^0^s~m^1706^Defias Prisoner^0^s
52s|Defender Tunic|Rdwx|sr||||d^33^^0^0^s~m^1706^Defias Prisoner^0^s
52t|Scouting Belt|Rdwx|sr||||d^43^Mutanus the Devourer^10.26^0^s~d^33^^0^0^s
52v|Scouting Bracers|Rdwx|sr||||d^33^Commander Springvale^5.56^0^s~m^3654^Mutanus the Devourer^0^s
52w|Scouting Tunic|dwx|sr||||d^33^Wolf Master Nandos^5.56^0^s~d^34^Dextren Ward^3.7^0^s
52x|Scouting Cloak|Rdwx|sr||||d^33^^0^0^s~d^36^^0^0^s
52y|Scouting Gloves|Rdwx|sr||||d^43^Mutanus the Devourer^5.13^0^s~d^33^Razorclaw the Butcher^5^0^s
52z|Scouting Trousers|Rdwx|sr||||d^34^^0^0^s~m^1707^Defias Captive^0^s
530|Scouting Spaulders|Rdwx|s||||d^33^^0^0^s~m^1417^Young Wetlands Crocolisk^0^s
532|Battleforge Boots|Rdwx|sr||||d^90^^0^0^s~m^2344^Dun Garok Mountaineer^0^s
533|Battleforge Wristguards|Rdwx|sr||||d^90^^0^0^s~d^34^Kam Deepfury^0^0^s
534|Battleforge Armor|Rdwx|sr||||d^90^^0^0^s~m^6233^Mechanized Sentry^0^s
536|Battleforge Girdle|dwx|sr||||d^34^Dextren Ward^7.41^0^s~d^47^Aggem Thorncurse^6.67^0^s
537|Battleforge Gauntlets|dwx|sr||||d^2998^^0^0^s~m^2344^Dun Garok Mountaineer^0^s
538|Battleforge Legguards|Rdwx|sr||||d^90^Electrocutioner 6000^6.9^0^s~m^7603^Leprous Assistant^0^s
539|Battleforge Shoulderguards|Rdwx|sr||||d^34^Hamhock^6.9^0^s~d^34^Kam Deepfury^3.45^0^s
53a|Dervish Buckler|dwx|sr||||d^90^^0^0^s~m^6391^Holdout Warrior^0^s
53b|Battleforge Shield|dwx|sr||||d^189^Herod^10^0^s~d^189^Interrogator Vishas^5.13^0^s
53c|Dervish Belt|Rdwx|sr||||d^34^Hamhock^3.45^0^s~d^2998^^0^0^s
53d|Dervish Boots|Rdwx|sr||||d^47^Roogug^8^0^s~d^90^^0^0^s
53e|Dervish Bracers|Rdwx|sr||||d^2959^Mana Elemental^5^0^s~d^2998^^0^0^s
53f|Dervish Tunic|Rdwx|sr||||d^189^Herod^10^0^s~d^90^^0^0^s
53h|Dervish Gloves|Rdwx|sr||||d^47^Overlord Ramtusk^3.33^0^s~d^90^^0^0^s
53k|Bright Armor|dwx|s||||d^34^Kam Deepfury^0^0^s~m^1051^Dark Iron Dwarf^0^s
53n|Sage's Sash|dwx|sr||||d^47^Death Speaker Jargba^3.57^0^s~d^47^Overlord Ramtusk^3.33^0^s
53o|Sage's Boots|Rdwx|sr||||d^90^^0^0^s~m^6206^Caverndeep Burrower^0^s
53p|Sage's Bracers|Rdwx|sr||||d^90^^0^0^s~m^2344^Dun Garok Mountaineer^0^s
53r|Sage's Gloves|Rdwx|sr||||d^2959^Atrexis the Grave Knight^4.76^0^s~d^90^Viscous Fallout^3.45^0^s
53s|Sage's Pants|Rdwx|sr||||m^736^Panther^0^s~R^1140^Razormaw Matriarch^0^s
53t|Sage's Mantle|dwx|sr||||d^189^Interrogator Vishas^4.17^0^s~d^2959^^0^0^s
53y|Sword of Zeal|rw|||||d^249^Onyxia^2.52^1^k~m^15740^Colossus of Zora^10^k
543|Mutant Scale Breastplate|d|s||||d^43^Mutanus the Devourer^38.46^0^s
544|Raven's Claws|Rw|s||||R^2283^Ravenclaw Regent^0^s
545|Sporid Cape|d|s||||d^43^Verdan the Everliving^28.57^0^s
546|Seedcloud Buckler|d|s||||d^43^Verdan the Everliving^23.81^0^s
547|Living Root|d|s||||d^43^Verdan the Everliving^47.62^0^s
548|Feyscale Cloak|d|s||||d^43^^0^0^s
549|Butcher's Slicer|d|s||||d^33^Razorclaw the Butcher^38.89^0^s
54h|Haunting Blade|d|s||||d^33^Odo the Blindwatcher^8.33^0^s
54i|Phantom Armor|d|s||||d^33^Odo the Blindwatcher^8.33^0^s
54z|Scarab Trousers|q|s|a|||q^995^Escape Through Stealth^15^a^s^1439^45^85.3^k
550|Julie's Dagger|wx|s||||m^8538^Unseen Servant^0^s~m^13022^Whip Lasher^0^s
554|Voodoo Mantle|q|s|h|||q^1058^Jin'Zil's Forest Magic^21^h^s^1442^74.5^97.9^k
555|Hexed Bracers|q|s|h|||q^1058^Jin'Zil's Forest Magic^21^h^s^1442^74.5^97.9^k
556|Dredge Boots|q|s||||q^1092^Gerenzo's Orders^17^^s^1442^71.8^60^k
557|Engineer's Cloak|q|s||||q^1096^Gerenzo Wrenchwhistle^22^^s^1442^59^62.5^k
558|Draftsman Boots|q|s||||q^1096^Gerenzo Wrenchwhistle^22^^s^1442^59^62.5^k
559|Sacred Band|q|s|h|||q^1089^The Den^24^h^s^1442^45.9^60.3^k
55a|Panther Armor|q|s|h|||q^1089^The Den^24^h^s^1442^45.9^60.3^k
55b|Juggernaut Leggings|q|s|h|||q^1089^The Den^24^h^s^1442^45.9^60.3^k
55f|Tempered Bracers|q|s|a|||q^1059^Reclaiming the Charred Vale^22^a^s^1442^37.1^8^k
55g|Constable Buckler|q|s|a|||q^1059^Reclaiming the Charred Vale^22^a^s^1442^37.1^8^k
55h|Spellcrafter Wand|q|s|a|||q^1078^Retrieval for Mauren^21^a^s^1453^52.9^86.5^k
55i|Band of Elven Grace|q||a|||q^1081^Reception from Tyrande^23^a^k^1440^34.9^49.8^k
55j|Armor Piercer|d|s||||d^47^Overlord Ramtusk^43.33^0^s
55l|Thornspike|d|s||||d^47^Aggem Thorncurse^33.33^0^s
55m|Death Speaker Robes|d|s||||d^47^Death Speaker Jargba^32.14^0^s
55p|Death Speaker Mantle|d|s||||d^47^Death Speaker Jargba^21.43^0^s
55q|Tusken Helm|d|s||||d^47^Overlord Ramtusk^23.33^0^s
55r|Corpsemaker|d|s||||d^47^Overlord Ramtusk^16.67^0^s
55s|Whisperwind Headdress|d|s||||d^47^^0^0^s
55t|Wind Spirit Staff|d|s||||d^47^^0^0^s
55u|Ferine Leggings|d|s||||d^47^Agathelos the Raging^41.38^0^s
55v|Swinetusk Shank|d|s||||d^47^Agathelos the Raging^34.48^0^s
55w|Pronged Reaver|d|s||||d^47^Charlga Razorflank^31.03^0^s
55x|Agamaggan's Clutch|d|s||||d^47^Charlga Razorflank^20.69^0^s
55y|Heart of Agamaggan|d|s||||d^47^Charlga Razorflank^48.28^0^s
55z|Stygian Bone Amulet|d|s||||d^47^^0^0^s
560|Nightstalker Bow|d|s||||d^47^^0^0^s
561|Batwing Mantle|d|s||||d^47^^0^0^s
56d|Moonglow Vest|c|s||||c^Leatherworking^65^8322^f
56h|Ripped Pants|q||h|79||q^794^Burning Blade Medallion^1^h^s^1411^42.9^69.1^k
56n|Windborne Belt|q|s|a|||q^1135^Highperch Venom^25^a^s^1445^66.5^45.2^k
56o|Spirit Hunter Headdress|q|s|h|||q^1136^Frostmaw^32^h^s^1456^61.3^80.5^k
56p|Chestplate of Kor|q|s|a|||q^976^Supplies to Auberdine^19^a^s^1440^26.2^38.8^k
56q|Beastial Manacles|q|s|a|||q^1035^Fallen Sky Lake^25^a^s^1440^37.3^51.8^k
56r|Medal of Courage|Qq|s||||q^592^Saving Yenniku^41^h^s^1434^32.2^27.8^k~q^1139^The Lost Tablets of Will^40^a^s^1455^77.1^9.9^k
56t|Marbled Buckler|Q|s||||q^1101^The Crone of the Kraul^29^a^s^1444^89.6^46.5^k~q^1102^A Vengeful Fate^29^h^s^1456^36.3^59.8^k
56u|Razzeric's Customized Seatbelt|q|s||||q^1189^Safety First^36^^s^1446^51^27.2^k
56v|Razzeric's Racing Grips|q|s||||q^1189^Safety First^36^^s^1446^51^27.2^k
56x|Fizzle's Zippy Lighter|q|s||||q^1137^News for Fizzle^33^^s^1418^42.2^52.6^k
56y|Ironforge Chain|c|||||c^Blacksmithing^80^8366^f
56z|Ironforge Breastplate|c|s||||c^Blacksmithing^100^8367^f
570|Gnomish Mechanic's Gloves|q|s||||q^1137^News for Fizzle^33^^s^1418^42.2^52.6^k
575|Dryleaf Pants|q|s|h|||q^1184^Parts of the Swarm^30^h^s^1413^51.1^29.6^k
576|Bleeding Crescent|q|s|h|||q^1184^Parts of the Swarm^30^h^s^1413^51.1^29.6^k
577|Cliffrunner's Aim|q|s|h|||q^1197^The Sacred Flame^24^h^s
578|Azure Sash|q|s|h|||q^1197^The Sacred Flame^24^h^s
579|Orcish War Sword|q|s|h|||q^1153^A New Ore Sample^25^h^s^1413^45.1^57.7^k
57a|Stonefist Girdle|Q|s||||q^1101^The Crone of the Kraul^29^a^s^1444^89.6^46.5^k~q^1102^A Vengeful Fate^29^h^s^1456^36.3^59.8^k
57b|Sustaining Ring|Q|s|a|||q^971^Knowledge in the Deeps^18^a^s^1455^50.5^6^k
57c|Gloves of Kapelan|q|s|h|||q^1436^Alliance Relations^30^h^s^1443^52.5^54.3^k
57d|Swiftrunner Cape|q|s|h|||q^1436^Alliance Relations^30^h^s^1443^52.5^54.3^k
57e|Basalt Buckler|q|s|h|||q^1488^The Corrupter^35^h^s^1443^52.5^54.3^k
57f|Enforcer Pauldrons|q|s|h|||q^1488^The Corrupter^35^h^s^1443^52.5^54.3^k
57g|Monkey Ring|Q|s||||q^1144^Willix the Importer^25^^s
57h|Tiger Band|Q|s||||q^1144^Willix the Importer^25^^s
57i|Snake Hoop|Q|s||||q^1144^Willix the Importer^25^^s
57j|Mourning Shawl|Q|s|a|||q^1142^Mortality Wanes^25^a^s
57k|Lancer Boots|Q|s|a|||q^1142^Mortality Wanes^25^a^s
57p|Jaina's Signet Ring|q|s|a|||q^1267^The Missing Diplomat^33^a^s^1445^66.3^49^k
585|Kolkar Marauder Chain|q|s||||q^96222^Khan Hratha^37^^s^1443^43.5^78.9^k~q^1380^Khan Hratha^37^^s^1443^36.2^79.2^k
586|Traitor's Finger|q|s||||q^96222^Khan Hratha^37^^s^1443^43.5^78.9^k~q^1380^Khan Hratha^37^^s^1443^36.2^79.2^k
58c|Lilac Sash|q|s|h|||q^1366^Centaur Bounty^30^h^s
58g|Braced Handguards|q|s|h|||q^1366^Centaur Bounty^30^h^s
58i|Simple Dress|c|s||||c^Tailoring^40^8465^f
58j|White Woolen Dress|c|s||||c^Tailoring^110^8467^f
58k|Kolkar Hunter's Belt|q|s||||q^96222^Khan Hratha^37^^s^1443^43.5^78.9^k~q^1381^Khan Hratha^37^^s^1443^75^68.2^k
58l|Ceremonial Centaur Blanket|q|s||||q^96222^Khan Hratha^37^^s^1443^43.5^78.9^k~q^1381^Khan Hratha^37^^s^1443^75^68.2^k
58n|Hellion Boots|q|s|a|||q^1457^The Karnitol Shipwreck^34^a^s^1443^66.2^9.7^k
58o|Sanguine Pauldrons|q|s|a|||q^1457^The Karnitol Shipwreck^34^a^s^1443^66.2^9.7^k
58p|Auric Bracers|q|s|a|||q^1467^Reagents for Reclaimers Inc.^35^a^s^1443^66.2^9.7^k
58t|Eyepoker|q|s|h|||q^1273^Questioning Reethe^32^h^s^1445^41^36.6^k
58u|Blasting Hackbut|q|s|h|||q^1273^Questioning Reethe^32^h^s^1445^41^36.6^k
58x|Baroque Apron|q|s|a|||q^1258^... and Bugs^35^a^s^1445^66.3^45.4^k
58y|Sword of Omen|Q|s|h|||q^1048^Into The Scarlet Monastery^37^h^s^1458^56.3^92.5^k
58z|Prophetic Cane|Q|s|h|||q^1048^Into The Scarlet Monastery^37^h^s^1458^56.3^92.5^k
590|Windstorm Hammer|q|s|h|||q^1394^Final Passage^31^h^s^1458^57.8^65^k
592|Dancing Flame|q|s|h|||q^1394^Final Passage^31^h^s^1458^57.8^65^k
59o|Visionary Buckler|q|s||||q^1393^Galen's Escape^33^^s^1435^65.4^18.2^k
59p|Sword of Serenity|Q|s|a|||q^1053^In the Name of the Light^35^a^s^1424^51.4^58.5^k
59q|Bonebiter|Q|s|a|||q^1053^In the Name of the Light^35^a^s^1424^51.4^58.5^k
59r|Black Menace|Q|s|a|||q^1053^In the Name of the Light^35^a^s^1424^51.4^58.5^k
59s|Cloak of Blight|q|s|h|||q^1383^Nothing But The Truth^37^h^s^1431^87.5^35.4^k
59u|Black Tuxedo|w|||||o^Brightly Colored Egg^0.6^k
5bm|Orb of Soran'ruk|Q|s||||q^1740^The Orb of Soran'ruk^20^^s^1413^49.3^57.2^k
5bo|Enchanted Gold Bloodrobe|q|s||||q^4786^The Completed Robe^33^^s^1413^62.5^35.5^k
5bp|Glowing Thresher Cape|d|s||||d^48^Old Serra'kis^50^0^s
5bq|Bands of Serra'kis|d|s||||d^48^Old Serra'kis^26.19^0^s
5br|Gaze Dreamer Pants|d|s||||d^48^Twilight Lord Kelris^34.62^0^s
5bt|Reef Axe|d|s||||d^48^Geilhast^33.33^0^s
5bu|Algae Fists|d|s||||d^48^Geilhast^37.04^0^s
5bw|Ghamoo-ra's Bind|d|s||||d^48^Ghamoo-ra^28.3^0^s
5bx|Strike of the Hydra|d|s||||d^48^Aku'mai^33.33^0^s
5by|Leech Pants|d|s||||d^48^Aku'mai^33.33^0^s
5bz|Moss Cinch|d|s||||d^48^Aku'mai^33.33^0^s
5d5|Verigan's Fist|q|s|a|||q^1806^The Test of Righteousness^20^a^s^1426^52.5^36.8^k
5di|Elunite Axe|q|s|a|7115||q^1693^Weapons of Elunite^10^a^s^1457^59.5^45.4^k
5dj|Elunite Sword|q|s|a|7118||q^1693^Weapons of Elunite^10^a^s^1457^59.5^45.4^k
5dk|Elunite Hammer|q|s|a|7117||q^1693^Weapons of Elunite^10^a^s^1457^59.5^45.4^k
5dl|Elunite Dagger|q|s|a|7116||q^1693^Weapons of Elunite^10^a^s^1457^59.5^45.4^k
5dm|Furen's Favor|q|s|a|7120||q^1702^The Shieldsmith^20^a^s^1433^21.6^44.8^k
5dn|Fire Hardened Coif|q||a|7130||q^1706^Grimand's Armor^25^a^k^1453^59.7^33.8^k
5do|Fire Hardened Hauberk|q|s|a|7133||q^1782^Furen's Armor^23^a^s^1453^64.6^37.2^k
5dp|Fire Hardened Leggings|q||a|7132||q^1711^Mathiel's Armor^25^a^k^1457^59.5^45.4^k
5dq|Fire Hardened Gauntlets|q|s|a|7129||q^1709^Klockmort's Creation^25^a^s
5dr|Whirlwind Axe|q|s||||q^1792^Whirlwind Weapon^35^^s^1416^80.5^66.9^k
5ds|Whirlwind Warhammer|q|s||||q^1792^Whirlwind Weapon^35^^s^1416^80.5^66.9^k
5dt|Whirlwind Sword|q|s||||q^1792^Whirlwind Weapon^35^^s^1416^80.5^66.9^k
5du|Umbral Axe|q|s|a|7326||q^1682^Grey Iron Weapons^10^a^s^1455^48.6^42.5^k
5dv|Haggard's Axe|q|s|a|||q^1667^Dead-tooth Jack^10^a^s^1429^84.6^69.4^k
5ee|Nimbus Boots|Q|s|a|||q^1199^Twilight Falls^20^a^s^1457^55.2^23.7^k
5eg|Heartwood Girdle|Q|s|a|||q^1199^Twilight Falls^20^a^s^1457^55.2^23.7^k
5eh|Gravestone Scepter|Q|s||||q^1200^Blackfathom Villainy^22^a^s~q^6561^Blackfathom Villainy^22^h^s
5ei|Arctic Buckler|Q|s||||q^1200^Blackfathom Villainy^22^a^s~q^6561^Blackfathom Villainy^22^h^s
5ej|Beetle Clasps|Q|s|a|||q^1275^Researching the Corruption^19^a^s^1439^38.4^43.1^k
5ek|Prelacy Cape|Q|s|a|||q^1275^Researching the Corruption^19^a^s^1439^38.4^43.1^k
5el|Skinning Knife|v|s||||V^12957^10^^s
5f6|Linen Belt|c|s||||c^Tailoring^10^8776^f
5f7|Boots of Darkness|c|||||c^Tailoring^135^8778^f
5fq|Azure Silk Pants|c|s||||c^Tailoring^135^8758^f
5fr|Hands of Darkness|c|s||||c^Tailoring^120^8780^f
5fs|Azure Silk Hood|c|s||||c^Tailoring^130^8760^f
5ft|Truefaith Gloves|c|s||||c^Tailoring^125^8782^f
5fu|Silk Headband|c|s||||c^Tailoring^135^8762^f
5fw|Azure Silk Belt|c|s||||c^Tailoring^160^8766^f
5fx|Azure Silk Cloak|c|s||||c^Tailoring^140^8786^f
5fy|Robe of Power|c|||||c^Tailoring^175^8770^f
5fz|Crimson Silk Belt|c|s||||c^Tailoring^160^8772^f
5g0|Crimson Silk Cloak|c|||||c^Tailoring^145^8789^f
5g1|Green Silken Shoulders|c|s||||c^Tailoring^165^8774^f
5g2|Crimson Silk Vest|c|s||||c^Tailoring^170^8791^f
5g3|Crimson Silk Shoulders|c|||||c^Tailoring^155^8793^f
5g4|Azure Shoulders|c|s||||c^Tailoring^155^8795^f
5g5|Earthen Silk Belt|c|s||||c^Tailoring^160^8797^f
5g6|Crimson Silk Pantaloons|c|s||||c^Tailoring^180^8799^f
5g8|Crimson Silk Gloves|c|||||c^Tailoring^190^8804^f
5g9|Green Silk Armor|c|s||||c^Tailoring^130^8784^f
5h3|Bog Boots|w|s||||m^2029^Timberling Mire Beast^1.83^s
5he|Zodiac Gloves|q|s|a|||q^181^Look To The Stars^25^a^s^1431^79.8^48^k
5hf|Belt of the Stars|q|s|a|||q^181^Look To The Stars^25^a^s^1431^79.8^48^k
5hg|Infantry Shield|Rdw|sr||||d^3065^^0^0^s~m^117^Riverpaw Gnoll^0^s
5hh|Pioneer Buckler|w|s||||m^480^Rusty Harvest Golem^0^s~m^260157^Elder Snow Leopard^0^s
5hi|Silver-thread Armor|Rdwx|s||||m^6234^Mechanized Guardian^0^s~m^2249^Ferocious Yeti^0^s
5hj|Nightsky Armor|dwx|s||||m^2588^Syndicate Prowler^0^s~m^660^Bloodscalp Witch Doctor^0^s
5hn|Heirloom Axe|q||h|6966||q^1822^Heirloom Weapon^10^h^k^1420^61.7^52.3^k
5ho|Heirloom Dagger|q||h|6969||q^1822^Heirloom Weapon^10^h^k^1420^61.7^52.3^k
5hp|Heirloom Hammer|q||h|6968||q^1822^Heirloom Weapon^10^h^k^1420^61.7^52.3^k
5hq|Heirloom Sword|q||h|6967||q^1822^Heirloom Weapon^10^h^k^1420^61.7^52.3^k
5hs|Ruga's Bulwark|q||h|6970||q^1824^Trial at the Field of Giants^20^h^s^1413^44.7^59.4^k
5i1|Brutal Gauntlets|q||h|6974||q^1843^Brutal Gauntlets^25^h^k^1411^56.3^74.3^k
5i2|Brutal Helm|q||h|6971||q^1845^Brutal Helm^25^h^k^1456^39^56^k
5i4|Brutal Legguards|q||h|6973||q^1847^Brutal Legguards^25^h^k^1458^62.1^39.1^k
5i5|Brutal Hauberk|q||h|6972||q^1848^Brutal Hauberk^25^h^k^1413^57.2^30.3^k
5j2|Copper Dagger|c|s||||c^Blacksmithing^30^8880^f
5kt|Explorer's Vest|q|s|a|||q^957^Bashal'Aran^8^a^s^1439^44.2^36.3^k
5ku|Smite's Mighty Hammer|d|s||||d^36^Mr. Smite^24.39^0^s
5m4|Handstitched Leather Cloak|c|s||||c^Leatherworking^1^9058^f
5m5|Handstitched Leather Bracers|c|s||||c^Leatherworking^1^9059^f
5m8|Rugged Leather Pants|cw|s||||c^Leatherworking^30^9064^f
5m9|Light Leather Bracers|c|s||||c^Leatherworking^70^9065^f
5ma|Light Leather Pants|c|s||||c^Leatherworking^95^9068^f
5mb|Black Whelp Cloak|c|s||||c^Leatherworking^75^9070^f
5md|Nimble Leather Gloves|c|s||||c^Leatherworking^120^9074^f
5mq|Blade of Cunning|q|sU||||q^1858^The Shattered Hand^10^h^s^1454^42.7^53.5^k~q^1978^The Deathstalkers^10^h^s
5ni|Thun'grim's Axe|q||h|6978||q^1503^Forged Steel^10^h^s^1413^57.2^30.3^k
5nm|Infiltrator Buckler|Rdwx|sr||||d^189^^0^0^s~m^587^Bloodscalp Warrior^0^s
5nn|Phalanx Shield|dwx|sr||||d^189^^0^0^s~m^689^Crystal Spine Basilisk^0^s
5nq|Efflorescent Robe|q||a|||q^1081^Reception from Tyrande^23^a^k^1440^34.9^49.8^k
5nr|Grizzly Tunic|q||a|||q^1081^Reception from Tyrande^23^a^k^1440^34.9^49.8^k
5ns|Wildwood Chain|q||a|||q^1081^Reception from Tyrande^23^a^k^1440^34.9^49.8^k
5o4|Fletcher's Gloves|c|s||||c^Leatherworking^125^9145^f
5o6|Disciple's Bracers|Rw|s||||m^95^Defias Smuggler^0^s~m^474^Defias Rogue Wizard^0^s
5o7|Disciple's Boots|w|s||||m^95^Defias Smuggler^0^s~m^116^Defias Bandit^0^s
5o8|Earthen Leather Shoulders|c|||||c^Leatherworking^110^9147^f
5oa|Elder's Boots|Rdwx|sr||||d^189^Houndmaster Loksey^7.69^0^s~d^189^Herod^5^0^s
5od|Elder's Hat|Rdwx|sr||||d^90^Mekgineer Thermaplugg^3.57^0^s~d^189^^0^0^s
5oe|Pilferer's Gloves|c|s||||c^Leatherworking^115^9148^f
5of|Heavy Earthen Gloves|c|||||c^Leatherworking^120^9149^f
5om|Elder's Gloves|Rdwx|sr||||d^189^Interrogator Vishas^5.13^0^s~d^2959^^0^0^s
5on|Elder's Mantle|Rdwx|sr||||d^90^Mekgineer Thermaplugg^0^0^s~m^6212^Dark Iron Agent^0^s
5oo|Elder's Pants|Rdwx|sr||||d^90^Mekgineer Thermaplugg^0^0^s~m^694^Bloodscalp Axe Thrower^0^s
5oq|Elder's Sash|Rdwx|sr||||d^90^^0^0^s~m^2249^Ferocious Yeti^0^s
5ot|Dusky Leather Leggings|c|s||||c^Leatherworking^140^9195^f
5ou|Dusky Leather Armor|c|s||||c^Leatherworking^170^9196^f
5ox|Frost Leather Cloak|c|s||||c^Leatherworking^175^9198^f
5oy|Dusky Bracers|c|s||||c^Leatherworking^180^9201^f
5p6|Green Whelp Bracers|c|s||||c^Leatherworking^165^9202^f
5p7|Dusky Belt|c|s||||c^Leatherworking^190^9206^f
5pa|Dusky Boots|c|s||||c^Leatherworking^175^9207^f
5pb|Swift Boots|c|s||||c^Leatherworking^175^9208^f
5pq|Infiltrator Cord|Rdwx|sr||||m^940^Kurzen Medicine Man^0^s~m^587^Bloodscalp Warrior^0^s
5ps|Infiltrator Shoulders|Rdwx|sr||||d^90^Mekgineer Thermaplugg^0^0^s~m^940^Kurzen Medicine Man^0^s
5pt|Infiltrator Boots|Rdwx|sr||||d^90^Mekgineer Thermaplugg^0^0^s~d^189^^0^0^s
5pu|Infiltrator Bracers|Rdwx|sr||||d^189^^0^0^s~m^570^Brain Eater^0^s
5px|Infiltrator Cap|Rdwx|sr||||d^90^Mekgineer Thermaplugg^0^0^s~m^937^Kurzen Jungle Fighter^0^s
5pz|Dervish Spaulders|Rdwx|sr||||d^2959^Fel Ancient^4.76^0^s~d^90^^0^0^s
5q4|Phalanx Headguard|Rdwx|sr||||d^90^Electrocutioner 6000^6.9^0^s~d^189^Interrogator Vishas^5.13^0^s
5q5|Phalanx Gauntlets|Rdwx|sr||||d^90^Mekgineer Thermaplugg^0^0^s~m^682^Stranglethorn Tiger^0^s
5q6|Phalanx Girdle|Rdwx|sr||||d^90^Grubbis^0^0^s~R^771^Commander Felstrom^0^s
5q7|Phalanx Leggings|Rdwx|sr||||d^90^Mekgineer Thermaplugg^0^0^s~d^189^^0^0^s
5qg|Twilight Cowl|Rdwx|sr||||d^189^^0^0^s~m^4295^Scarlet Myrmidon^0^s
5qj|Twilight Mantle|Rdwx|sr||||d^189^^0^0^s~m^259054^Wildplains Patriarch^0^s
5r3|Knight's Legguards|Rdwx|sr||||d^189^^0^0^s~m^92^Rock Elemental^0^s
5r6|Knight's Boots|Rdwx|sr||||d^70^^0^0^s~m^4851^Stonevault Rockchewer^0^s
5rl|Regal Mantle|Rdwx|sr||||d^70^^0^0^s~m^780^Skullsplitter Mystic^0^s
5rz|Captain's Leggings|Rwx|sr||||m^4855^Stonevault Brawler^0^s~m^256797^Twilight Corrupter^0^s
5s7|Captain's Buckler|wx|sr||||m^4853^Stonevault Geomancer^0^s~m^256795^Twilight Fanatic^0^s
5s8|Field Plate Shield|dwx|sr||||d^70^Archaedas^5.56^0^s~m^7321^Stonevault Flameweaver^0^s
5sl|Manaweave Robe|q|s|a|7510||q^1941^Manaweave Robe^15^a^s^1453^51.8^83.5^k
5sm|Lesser Spellfire Robes|q||h|7509||q^1962^Spellfire Robes^15^h^s^1458^70.8^30.7^k
5sn|Astral Knot Robe|q|s|a|7512||q^1942^Astral Knot Garment^26^a^s
5so|Nether-lace Robe|q||h|7511||q^1946^Nether-lace Garment^26^h^k^1413^52.2^31.7^k
5sp|Ragefire Wand|q|s||||q^1952^Mage's Wand^35^^s^1445^46^57.1^k
5sq|Icefury Wand|q|s||||q^1952^Mage's Wand^35^^s^1445^46^57.1^k
5sr|Celestial Orb|q|s||||q^1958^Celestial Power^35^^s^1445^46.1^57.1^k
5sz|Gossamer Shoulderpads|Rwx|sr||||m^8917^Quarry Slave^0^s~m^4855^Stonevault Brawler^0^s
5t7|Cabalist Boots|Rwx|sr||||m^1653^Bloodsail Elder Magus^0^s~m^2655^Green Sludge^0^s
5tc|Champion's Wall Shield|wx|sr||||m^8318^Atal'ai Slave^0^s~m^8889^Anvilrage Overseer^0^s
5td|Gothic Shield|dwx|sr||||d^230^Lord Roccor^11.11^0^s~d^109^^0^0^s
5ts|Falcon's Hook|dwx|s||||d^209^^0^0^s~m^5649^Sandfury Blood Drinker^0^s
5tt|Band of the Unicorn|wx|s||||m^4465^Vilebranch Warrior^0^s~m^8319^Nightmare Whelp^0^s
5tz|Runic Cane|Rw|s||||R^5838^Brokespear^0^s
5va|Polar Gauntlets|Q|s|a|||q^2040^Underground Assault^15^a^s^1453^62.7^34.3^k
5vb|Sable Wand|Q|s|a|||q^2040^Underground Assault^15^a^s^1453^62.7^34.3^k
5vc|Seer's Fine Stein|dw|s||||d^33^Razorclaw the Butcher^5^0^s~d^36^^0^0^s
5ve|Aurora Sphere|wx|s||||m^687^Jungle Stalker^0^s~m^2595^Daggerspine Raider^0^s
5vf|Mistscape Stave|wx|s||||x^4638^Reinforced Steel Lockbox^k~x^9265^Cuergo's Hidden Treasure^k
5x5|Talvash's Enhancing Necklace|Q|s|a|7888||q^2361^Restoring the Necklace^39^a^s^1455^36.4^3.6^k
5xf|Bloody Brass Knuckles|d|s||||d^189^Interrogator Vishas^46.15^0^s
5xg|Bloodmage Mantle|d|s||||d^189^Bloodmage Thalnos^24.32^0^s
5xh|Orb of the Forgotten Seer|d|s||||d^189^Bloodmage Thalnos^54.05^0^s
5xi|Ironspine's Eye|R|s||||R^6489^Ironspine^33.33^s
5xj|Ironspine's Fist|R|s||||R^6489^Ironspine^33.33^s
5xk|Ironspine's Ribcage|Rd|s||||d^189^^0^0^s~R^6489^Ironspine^33.33^s
5xl|Morbid Dawn|Rd|s||||d^189^^0^0^s~R^6488^Fallen Champion^33.33^s
5xm|Ebon Vise|R|s||||R^6488^Fallen Champion^33.33^s
5xn|Embalmed Shroud|Rd|s||||d^189^^0^0^s~R^6488^Fallen Champion^33.33^s
5y4|Necrotic Wand|Rd|s||||d^189^^0^0^s~R^6490^Azshir the Sleepless^33.33^s
5y5|Blighted Leggings|Rd|s||||d^189^^0^0^s~R^6490^Azshir the Sleepless^33.33^s
5y6|Loksey's Training Stick|d|s||||d^189^Houndmaster Loksey^34.62^0^s
5y7|Robe of Doan|d|s||||d^189^Arcanist Doan^26.09^0^s
5y8|Mantle of Doan|d|s||||d^189^Arcanist Doan^30.43^0^s
5y9|Illusionary Rod|d|s||||d^189^Arcanist Doan^47.83^0^s
5ya|Hypnotic Blade|d|s||||d^189^Arcanist Doan^26.09^0^s
5yd|Ravager|d|s||||d^189^Herod^20^0^s
5ye|Herod's Shoulder|d|s||||d^189^Herod^40^0^s
5yf|Raging Berserker's Helm|d|s||||d^189^Herod^20^0^s
5yg|Whitemane's Chapeau|d|s||||d^189^High Inquisitor Whitemane^44.44^0^s
5yh|Hand of Righteousness|d|s||||d^189^High Inquisitor Whitemane^27.78^0^s
5yi|Triune Amulet|d|s||||d^189^High Inquisitor Whitemane^27.78^0^s
5yj|Mograine's Might|d|s||||d^189^High Inquisitor Whitemane^44.44^0^s
5yk|Gauntlets of Divinity|d|s||||d^189^High Inquisitor Whitemane^22.22^0^s
5ym|Aegis of the Scarlet Commander|d|s||||d^189^High Inquisitor Whitemane^5.56^0^s
5yn|Watchman Pauldrons|dw|s||||m^4291^Scarlet Diviner^0^s~m^4308^Unfettered Spirit^0^s
5yo|Beguiler Robes|dw|s||||d^189^Houndmaster Loksey^0.01^0^k~d^189^Herod^0.01^0^k
5yp|Chesterfall Musket|dw|s||||m^4301^Scarlet Centurion^0^s~d^189^Houndmaster Loksey^0.01^0^k
5yq|Cobalt Crusher|dw|s||||m^4288^Scarlet Beastmaster^0^s~d^189^Houndmaster Loksey^0.01^0^k
5yr|Ghostshard Talisman|R|s||||R^6490^Azshir the Sleepless^33.33^s
5yw|Fight Club|dw|s||||m^6487^Arcanist Doan^0^s~d^189^Houndmaster Loksey^0.01^0^k
5yy|Evergreen Gloves|q|s|a|||q^2139^Tharnariun's Hope^13^a^s^1439^38.8^43.4^k
5yz|Timberland Cape|q|s|a|||q^2139^Tharnariun's Hope^13^a^s^1439^38.8^43.4^k
5z6|Explorers' League Commendation|Q|s|a|||q^1050^Mythology of the Titans^33^a^s^1455^74.8^12.5^k
5z7|Vile Protector|Q|s|h|||q^1049^Compendium of the Fallen^33^h^s^1456^34.6^47.3^k
5z9|Omega Orb|Q|s|h|||q^1049^Compendium of the Fallen^33^h^s^1456^34.6^47.3^k
5za|Mantle of Woe|Q|s|h|||q^1051^Vorrel's Revenge^28^h^s
5zb|Vorrel's Boots|Q|s|h|||q^1051^Vorrel's Revenge^28^h^s
5zc|Dreamslayer|dw|s||||m^4286^Scarlet Soldier^0^s~d^189^Houndmaster Loksey^0.01^0^k
5zd|Bloodspiller|dw|s||||d^189^^0^0^s~m^4299^Scarlet Chaplain^0^s
5ze|Harbinger Boots|dw|s||||m^4308^Unfettered Spirit^0^s~d^189^Houndmaster Loksey^0.01^0^k
5zf|Flintrock Shoulders|dw|||||d^189^Houndmaster Loksey^0.01^0^k~d^189^Herod^0.01^0^k
5zg|Dog Training Gloves|d|s||||d^189^Houndmaster Loksey^53.85^0^s
5zh|Windweaver Staff|dw|s||||m^4301^Scarlet Centurion^0^s~d^189^Houndmaster Loksey^0.01^0^k
5zi|Ruthless Shiv|dw|||||d^189^Houndmaster Loksey^0.01^0^k~d^189^Herod^0.01^0^k
5zj|Archon Chestpiece|dw|||||d^189^Houndmaster Loksey^0.01^0^k~d^189^Herod^0.01^0^k
5zk|Warchief Kilt|dw|s||||m^4295^Scarlet Myrmidon^0^s~m^4300^Scarlet Wizard^0^s
5zl|Steelclaw Reaver|dw|s||||d^189^Houndmaster Loksey^0.01^0^k~d^189^Herod^0.01^0^k
60a|Headsplitter|dw|s||||m^4540^Scarlet Monk^0^s~d^189^Houndmaster Loksey^0.01^0^k
60b|Resplendent Guardian|dw|s||||m^3983^Interrogator Vishas^0^s~d^189^Houndmaster Loksey^0.01^0^k
634|Jarkal's Enhancing Necklace|Q||h|7673||q^2341^Necklace Recovery, Take 3^39^h^s^1454^59.4^36.7^k
63t|Barbaric Iron Shoulders|c|||||c^Blacksmithing^135^9811^f
63u|Barbaric Iron Breastplate|c|||||c^Blacksmithing^135^9813^f
63v|Barbaric Iron Helm|c|||||c^Blacksmithing^150^9814^f
63w|Barbaric Iron Boots|c|||||c^Blacksmithing^155^9818^f
63x|Barbaric Iron Gloves|c|||||c^Blacksmithing^160^9820^f
63y|Heavy Mithril Shoulder|c|s||||c^Blacksmithing^200^9926^f
63z|Heavy Mithril Gauntlet|c|s||||c^Blacksmithing^200^9928^f
640|Mithril Plate Pants|c|s||||c^Blacksmithing^205^9931^f
641|Heavy Mithril Pants|c|||||c^Blacksmithing^185^9933^f
642|Steel Plate Helm|c|s||||c^Blacksmithing^210^9935^f
644|Mithril Plate Bracers|c|||||c^Blacksmithing^190^9937^f
646|Ornate Mithril Pants|c|s||||c^Blacksmithing^195^9945^f
647|Ornate Mithril Gloves|c|s||||c^Blacksmithing^195^9950^f
648|Ornate Mithril Shoulders|c|s||||c^Blacksmithing^200^9952^f
649|Orcish War Leggings|c|||||c^Blacksmithing^205^9957^f
64a|Heavy Mithril Breastplate|c|s||||c^Blacksmithing^225^9959^f
64b|Mithril Coif|c|s||||c^Blacksmithing^225^9961^f
64d|Heavy Mithril Boots|c|s||||c^Blacksmithing^230^9968^f
64e|Heavy Mithril Helm|c|s||||c^Blacksmithing^220^9970^f
64f|Ornate Mithril Breastplate|c|s||||c^Blacksmithing^235^9972^f
64g|Ornate Mithril Boots|c|s||||c^Blacksmithing^240^9979^f
64h|Ornate Mithril Helm|c|s||||c^Blacksmithing^240^9980^f
64i|Truesilver Gauntlets|c|s||||c^Blacksmithing^220^9954^f
64j|Truesilver Breastplate|c|||||c^Blacksmithing^240^9974^f
64l|Heavy Mithril Axe|c|s||||c^Blacksmithing^210^9993^f
64m|Blue Glittering Axe|c|||||c^Blacksmithing^195^9995^f
64n|Wicked Mithril Blade|c|||||c^Blacksmithing^200^9997^f
64o|Dazzling Mithril Rapier|c|||||c^Blacksmithing^215^10005^f
64p|Big Black Mace|c|s||||c^Blacksmithing^230^10001^f
64q|Runed Mithril Hammer|c|||||c^Blacksmithing^220^10009^f
64r|Ebon Shiv|c|||||c^Blacksmithing^230^10013^f
64y|The Shatterer|c|||||c^Blacksmithing^235^10003^f
64z|Copper Claymore|c|s||||c^Blacksmithing^30^9983^f
650|Bronze Warhammer|c|s||||c^Blacksmithing^125^9985^f
651|Bronze Greatsword|c|s||||c^Blacksmithing^130^9986^f
652|Bronze Battle Axe|c|s||||c^Blacksmithing^135^9987^f
653|Blight|c|||||c^Blacksmithing^250^10011^f
654|Truesilver Champion|c|||||c^Blacksmithing^260^10015^f
655|Phantom Blade|c|||||c^Blacksmithing^245^10007^f
657|Steel Breastplate|c|s||||c^Blacksmithing^200^9916^f
66e|The Ziggler|wx|s||||m^258797^NPC 258797^0^s~m^1557^Elder Mistvale Gorilla^0^s
687|Sizzle Stick|Q|s||||q^1487^Deviate Eradication^16^^s
68o|Platemail Belt|v|s||||V^8129^13335^^s
68p|Platemail Boots|v|s||||V^8129^20081^^s
68q|Platemail Bracers|v|s||||V^8129^13439^^s
68r|Platemail Gloves|v|s||||V^8129^13489^^s
68s|Platemail Helm|v|s||||V^8129^20312^^s
68t|Platemail Leggings|v|s||||V^8129^27186^^s
68u|Platemail Armor|v|s||||V^8129^27290^^s
696|Hibernal Armor|dwx|s||||m^8890^Anvilrage Warden^0^s~m^8891^Anvilrage Guardsman^0^s
697|Hibernal Boots|wx|s||||m^2680^Vilebranch Wolf Pup^0^s~m^4860^Stone Steward^0^s
698|Hibernal Bracers|wx|s||||m^5226^Murk Worm^0^s~m^5992^Ashmane Boar^0^s
699|Hibernal Cloak|wx|s||||m^781^Skullsplitter Headhunter^0^s~m^2641^Vilebranch Headhunter^0^s
69a|Hibernal Gloves|wx|s||||m^1490^Zanzil Witch Doctor^0^s~m^2925^Silvermane Howler^0^s
69b|Hibernal Mantle|dwx|s||||d^109^^0^0^s~m^8318^Atal'ai Slave^0^s
69c|Hibernal Pants|wx|s||||m^8890^Anvilrage Warden^0^s~m^2926^Silvermane Stalker^0^s
69d|Hibernal Robe|dwx|s||||m^8891^Anvilrage Guardsman^0^s~m^1784^Skeletal Sorcerer^0^s
69e|Hibernal Sash|wx|s||||m^1907^Naga Explorer^0^s
69f|Hibernal Cowl|wx|s||||m^2645^Vilebranch Shadow Hunter^0^s~m^5226^Murk Worm^0^s
69g|Heraldic Belt|dwx|s||||d^70^^0^0^s~d^109^^0^0^s
69h|Heraldic Boots|wx|s||||m^5256^Atal'ai Warrior^0^s~m^5267^Unliving Atal'ai^0^s
69i|Heraldic Bracers|wx|s||||m^4466^Vilebranch Scalper^0^s
69j|Heraldic Breastplate|Rdwx|s||||d^230^^0^0^s~m^2648^Vilebranch Aman'zasi Guard^0^s
69k|Heraldic Cloak|wx|s||||m^7320^Stonevault Mauler^0^s~m^669^Skullsplitter Hunter^0^s
69l|Heraldic Gloves|wx|s||||m^679^Mosh'Ogg Shaman^0^s~m^710^Mosh'Ogg Spellcrafter^0^s
69m|Heraldic Headpiece|wx|s||||m^5226^Murk Worm^0^s~m^8890^Anvilrage Warden^0^s
69n|Heraldic Leggings|wx|s||||m^2648^Vilebranch Aman'zasi Guard^0^s~m^2681^Vilebranch Raiding Wolf^0^s
69o|Heraldic Spaulders|wx|s||||m^2926^Silvermane Stalker^0^s~m^5844^Dark Iron Slaver^0^s
69q|Myrmidon's Breastplate|dwx|s||||m^8891^Anvilrage Guardsman^0^s~m^1783^Skeletal Flayer^0^s
69r|Myrmidon's Cape|wx|s||||m^5844^Dark Iron Slaver^0^s~m^7320^Stonevault Mauler^0^s
69s|Myrmidon's Gauntlets|wx|s||||m^2644^Vilebranch Hideskinner^0^s~m^4467^Vilebranch Soothsayer^0^s
69t|Myrmidon's Girdle|wx|s||||m^2646^Vilebranch Blood Drinker^0^s~m^7996^Qiaga the Keeper^0^s
69u|Myrmidon's Greaves|wx|s||||m^5259^Atal'ai Witch Doctor^0^s~m^5267^Unliving Atal'ai^0^s
69v|Myrmidon's Helm|dwx|s||||m^8438^Hakkari Bloodkeeper^0^s~m^8891^Anvilrage Guardsman^0^s
69w|Myrmidon's Leggings|dwx|s||||m^8892^Anvilrage Footman^0^s~m^8891^Anvilrage Guardsman^0^s
69x|Myrmidon's Pauldrons|dwx|s||||d^230^^0^0^s~m^5270^Atal'ai Corpse Eater^0^s
69y|Myrmidon's Defender|dwx|s||||d^109^^0^0^s~m^5259^Atal'ai Witch Doctor^0^s
69z|Chromite Shield|wx|s||||x^4638^Reinforced Steel Lockbox^k~x^19035^Lard's Special Picnic Basket^k
6a1|Chromite Bracers|wx|s||||m^709^Mosh'Ogg Warmonger^0^s~m^256797^Twilight Corrupter^0^s
6a2|Chromite Chestplate|wx|s||||m^2642^Vilebranch Shadowcaster^0^s~m^4466^Vilebranch Scalper^0^s
6a3|Chromite Gauntlets|wx|s||||m^674^Venture Co. Strip Miner^0^s~m^1564^Bloodsail Warlock^0^s
6a4|Chromite Girdle|dwx|s||||d^70^^0^0^s~m^2736^Greater Rock Elemental^0^s
6a5|Chromite Greaves|dwx|s||||d^70^Ancient Stone Keeper^5.56^0^s
6a6|Chromite Barbute|dwx|s||||d^70^Archaedas^5.56^0^s~m^783^Skullsplitter Berserker^0^s
6a7|Chromite Legplates|dwx|s||||d^109^^0^0^s~m^678^Mosh'Ogg Mauler^0^s
6a8|Chromite Pauldrons|dwx|s||||d^70^Galgann Firehammer^5.56^0^s~m^1907^Naga Explorer^0^s
6ak|Jouster's Wristguards|wx|s||||m^2287^Crushridge Warmonger^0^s~m^258042^NPC 258042^0^s
6al|Jouster's Chestplate|wx|s||||m^258042^NPC 258042^0^s~m^674^Venture Co. Strip Miner^0^s
6am|Jouster's Gauntlets|wx|s||||m^258042^NPC 258042^0^s~m^258687^NPC 258687^0^s
6ao|Jouster's Greaves|wx|s||||m^667^Skullsplitter Warrior^0^s~m^709^Mosh'Ogg Warmonger^0^s
6ap|Jouster's Visor|wx|s||||m^262169^Twilight Ritualist^0^s~m^2287^Crushridge Warmonger^0^s
6ar|Jouster's Pauldrons|wx|s||||m^258687^NPC 258687^0^s~m^256801^Murloc Warrior^0^s
6b2|Comfortable Leather Hat|c|||||c^Leatherworking^175^10490^f
6b3|Nightscape Tunic|c|s||||c^Leatherworking^200^10499^f
6b4|Nightscape Headband|c|s||||c^Leatherworking^200^10507^f
6b5|Practice Sword|Rw|s||||m^40^Kobold Miner^0^s~m^3100^Elder Mottled Boar^0^s
6b6|Training Sword|Rw|sr||||m^478^Riverpaw Outrunner^0^s~m^1211^Leper Gnome^0^s
6b7|Cadet's Bow|w|s||||m^251918^Highlands Bandit^0^s~m^1127^Elder Crag Boar^0^s
6b8|Hunting Bow|w|s||||m^95^Defias Smuggler^0^s~m^117^Riverpaw Gnoll^0^s
6b9|Hunting Rifle|w|s||||m^822^Young Forest Bear^0^s~m^251707^Ornery Galestrider^0^s
6ba|Pellet Rifle|w|s||||m^40^Kobold Miner^0^s~m^1535^Scarlet Warrior^0^s
6bb|Precision Bow|dwx|s||||d^33^Wolf Master Nandos^5.56^0^s~d^90^^0^0^s
6bc|Firestarter|dwx|s||||d^47^Death Speaker Jargba^7.14^0^s~d^47^Aggem Thorncurse^3.33^0^s
6bd|Turtle Scale Leggings|c|s||||c^Leatherworking^230^10556^f
6be|Dire Wand|Rdwx|s||||d^90^Grubbis^3.7^0^s~d^33^^0^0^s
6bf|Turtle Scale Gloves|c|s||||c^Leatherworking^180^10509^f
6bg|Explosive Shotgun|dwx|s||||d^70^The Lost Dwarves^16.67^0^s~d^2999^The Butcher^3.23^0^s
6bh|Turtle Scale Breastplate|c|s||||c^Leatherworking^205^10511^f
6bi|Hanzo Sword|x|s||||x^5758^Mithril Lockbox^k
6bj|Turtle Scale Helm|c|s||||c^Leatherworking^225^10552^f
6bk|Nightscape Shoulders|c|s||||c^Leatherworking^185^10516^f
6bl|Nightscape Pants|c|s||||c^Leatherworking^225^10548^f
6bm|Goblin Nutcracker|Rdwx|sr||||d^70^Archaedas^11.11^0^s~d^209^Gahz'rilla^6.25^0^s
6bn|Nightscape Cloak|c|||||c^Leatherworking^205^10550^f
6bp|Nightscape Boots|c|s||||c^Leatherworking^230^10558^f
6bq|Turtle Scale Bracers|c|s||||c^Leatherworking^205^10518^f
6br|Battlefield Destroyer|dwx|sr||||d^209^^0^0^s~m^5649^Sandfury Blood Drinker^0^s
6bs|Big Voodoo Robe|c|s||||c^Leatherworking^190^10520^f
6bt|Big Voodoo Mask|c|s||||c^Leatherworking^195^10531^f
6bu|Big Voodoo Pants|c|s||||c^Leatherworking^215^10560^f
6bv|Tough Scorpid Breastplate|c|s||||c^Leatherworking^195^10525^f
6bw|Tough Scorpid Gloves|c|s||||c^Leatherworking^200^10542^f
6bx|Tough Scorpid Bracers|c|s||||c^Leatherworking^195^10533^f
6by|Tough Scorpid Leggings|c|s||||c^Leatherworking^220^10568^f
6bz|Tough Scorpid Shoulders|c|||||c^Leatherworking^215^10564^f
6c0|Tough Scorpid Helm|c|s||||c^Leatherworking^225^10570^f
6c1|Tough Scorpid Boots|c|||||c^Leatherworking^210^10554^f
6c8|Big Voodoo Cloak|c|s||||c^Leatherworking^215^10562^f
6cf|Blade of the Basilisk|w|U||||w^0^0^k
6cg|Silithid Ripper|Rw|sr||||R^4132^Silithid Ravager^0^s
6ch|Tainted Pierce|dw|s||||m^4298^Scarlet Defender^0^s~d^189^Houndmaster Loksey^0.01^0^k
6ci|The Butcher|dw|s||||d^189^^0^0^s~m^4293^Scarlet Scryer^0^s
6d1|Imperial Red Tunic|dwx|s||||d^230^General Angerforge^10^0^s~m^8907^Wrath Hammer Construct^0^s
6d2|Imperial Red Boots|dwx|s||||d^230^^0^0^s~m^8892^Anvilrage Footman^0^s
6d3|Imperial Red Bracers|dwx|s||||m^2648^Vilebranch Aman'zasi Guard^0^s~m^5280^Nightmare Wyrmkin^0^s
6d4|Imperial Red Cloak|dwx|s||||m^4468^Jade Sludge^0^s~m^5259^Atal'ai Witch Doctor^0^s
6d5|Imperial Red Gloves|dwx|s||||m^2648^Vilebranch Aman'zasi Guard^0^s~m^5271^Atal'ai Deathwalker^0^s
6d6|Imperial Red Mantle|dwx|s||||d^230^Lord Roccor^11.11^0^s~m^2644^Vilebranch Hideskinner^0^s
6d7|Imperial Red Pants|dwx|s||||d^329^^0^0^s~m^4474^Rotting Cadaver^0^s
6d9|Imperial Red Sash|dwx|s||||m^1783^Skeletal Flayer^0^s~m^5271^Atal'ai Deathwalker^0^s
6db|Serpentskin Girdle|dwx|s||||d^349^Princess Theradras^0.19^0^k
6dc|Serpentskin Boots|dwx|s||||d^230^^0^0^s~m^8892^Anvilrage Footman^0^s
6dd|Serpentskin Bracers|dwx|s||||d^230^^0^0^s~m^8891^Anvilrage Guardsman^0^s
6de|Serpentskin Armor|dwx|s||||m^9201^Spirestone Ogre Magus^0^s~m^1834^Scarlet Paladin^0^s
6df|Serpentskin Cloak|dwx|s||||m^8891^Anvilrage Guardsman^0^s~d^349^Princess Theradras^0.19^0^k
6dg|Serpentskin Gloves|dwx|s||||m^5714^Loro^0^s~m^5715^Hukku^0^s
6di|Serpentskin Leggings|dwx|s||||d^109^Shade of Eranikus^11.11^0^s~d^230^^0^0^s
6dj|Serpentskin Spaulders|dwx|s||||m^9097^Scarshield Legionnaire^0^s~m^5259^Atal'ai Witch Doctor^0^s
6dk|Ebonhold Wristguards|Rdwx|s||||m^1783^Skeletal Flayer^0^s~m^2647^Vilebranch Soul Eater^0^s
6dl|Ebonhold Armor|dwx|s||||d^329^Hearthsinger Forresten^33.33^0^s~d^329^The Unforgiven^10^0^s
6dm|Ebonhold Cloak|dwx|s||||m^5270^Atal'ai Corpse Eater^0^s~d^349^Princess Theradras^0.19^0^k
6dn|Ebonhold Gauntlets|dwx|s||||m^1815^Diseased Black Bear^0^s~m^1884^Scarlet Lumberjack^0^s
6do|Ebonhold Girdle|dwx|s||||m^5991^Redstone Crystalhide^0^s~m^8905^Warbringer Construct^0^s
6dp|Ebonhold Boots|dwx|s||||m^8603^Carrion Grub^0^s~d^230^Plugger Spazzring^0.2^0^k
6dq|Ebonhold Helmet|dwx|s||||d^329^^0^0^s~m^9016^Bael'Gar^0^s
6dr|Ebonhold Leggings|dwx|s||||m^8535^Putrid Shrieker^0^s~m^8898^Anvilrage Marshal^0^s
6ds|Ebonhold Shoulderpads|dwx|s||||m^8891^Anvilrage Guardsman^0^s~m^8898^Anvilrage Marshal^0^s
6dt|Valorous Wristguards|wx|s||||x^4638^Reinforced Steel Lockbox^k~x^9265^Cuergo's Hidden Treasure^k
6du|Valorous Chestguard|dwx|s||||m^5271^Atal'ai Deathwalker^0^s~m^8890^Anvilrage Warden^0^s
6dv|Ebonhold Buckler|dwx|s||||d^230^Golem Lord Argelmach^10^0^s~m^8900^Doomforge Arcanasmith^0^s
6dw|Valorous Gauntlets|wx|s||||m^2643^Vilebranch Berserker^0^s~m^2656^Jade Ooze^0^s
6dx|Valorous Girdle|dwx|s||||d^70^Grimlok^5.26^0^s~m^2680^Vilebranch Wolf Pup^0^s
6dy|Valorous Greaves|wx|s||||m^1490^Zanzil Witch Doctor^0^s~m^5846^Dark Iron Taskmaster^0^s
6dz|Valorous Helm|wx|s||||m^5858^Searing Lava Spider^0^s~m^8318^Atal'ai Slave^0^s
6e0|Valorous Legguards|wx|s||||m^2647^Vilebranch Soul Eater^0^s
6e1|Valorous Pauldrons|wx|s||||m^5228^Saturated Ooze^0^s~m^5283^Nightmare Wanderer^0^s
6e2|Valorous Shield|dwx|s||||m^8890^Anvilrage Warden^0^s~m^5280^Nightmare Wyrmkin^0^s
6e3|Arcane Armor|dwx|s||||d^329^Ramstein the Gorger^0^0^s~m^9583^Bloodaxe Veteran^0^s
6e4|Arcane Boots|dwx|s||||d^289^^0^0^s~d^229^^0^0^s
6e5|Arcane Bands|dwx|s||||m^8911^Fireguard Destroyer^0^s~m^9200^Spirestone Reaver^0^s
6e6|Arcane Cloak|Rdwx|s||||d^230^Ambassador Flamelash^11.11^0^s~m^9097^Scarshield Legionnaire^0^s
6e7|Arcane Gloves|dwx|s||||d^229^^0^0^s~m^9097^Scarshield Legionnaire^0^s
6e8|Arcane Pads|dwx|s||||m^9096^Rage Talon Dragonspawn^0^s~m^9216^Spirestone Warlord^0^s
6e9|Arcane Leggings|dwx|s||||m^9818^Blackhand Summoner^0^s~m^9816^Pyroguard Emberseer^0^s
6eb|Arcane Sash|dwx|s||||d^230^The Vault^25^0^s~m^8904^Shadowforge Senator^0^s
6ec|Arcane Cover|dwx|s||||d^229^^0^0^s~m^10405^Plague Ghoul^0^s
6ed|Traveler's Belt|dwx|s||||m^7039^War Reaver^0^s~m^8899^Doomforge Dragoon^0^s
6ee|Traveler's Boots|dwx|s||||d^329^^0^0^s~m^1788^Skeletal Warlord^0^s
6ef|Traveler's Bracers|dwx|s||||m^10489^Risen Guard^0^s~m^8899^Doomforge Dragoon^0^s
6eg|Traveler's Jerkin|dwx|s||||m^9583^Bloodaxe Veteran^0^s~m^9818^Blackhand Summoner^0^s
6eh|Traveler's Cloak|dwx|s||||m^1831^Scarlet Hunter^0^s~m^8600^Plaguebat^0^s
6ei|Traveler's Gloves|dwx|s||||d^329^Hearthsinger Forresten^16.67^0^s~d^329^Black Guard Swordsmith^11.11^0^s
6ej|Traveler's Helm|dwx|s||||m^10495^Diseased Ghoul^0^s~m^8920^Weapon Technician^0^s
6ek|Traveler's Leggings|dwx|s||||d^229^^0^0^s~d^329^^0^0^s
6el|Traveler's Spaulders|dwx|s||||d^229^Pyroguard Emberseer^5.26^0^s~m^9096^Rage Talon Dragonspawn^0^s
6em|Hero's Bracers|dwx|s||||d^329^Magistrate Barthilas^7.14^0^s~m^9268^Smolderthorn Berserker^0^s
6eo|Hero's Cape|dwx|s||||d^230^Golem Lord Argelmach^10^0^s~m^8903^Anvilrage Captain^0^s
6ep|Hero's Gauntlets|dwx|s||||d^229^^0^0^s~m^10319^Blackhand Iron Guard^0^s
6eq|Hero's Belt|dwx|s||||d^329^Malor the Zealous^20^0^s~d^329^Magistrate Barthilas^7.14^0^s
6er|Hero's Boots|dwx|s||||d^329^Magistrate Barthilas^7.14^0^s~d^33^^0^0^s
6es|Hero's Band|dwx|s||||m^9817^Blackhand Dreadweaver^0^s~m^10317^Blackhand Elite^0^s
6et|Hero's Leggings|dwx|s||||d^229^The Beast^5.56^0^s~d^289^^0^0^s
6eu|Hero's Pauldrons|dwx|s||||d^329^Ramstein the Gorger^0^0^s~m^9817^Blackhand Dreadweaver^0^s
6ev|Alabaster Plate Vambraces|dwx|s||||m^7047^Black Broodling^0^s~m^8910^Blazing Fireguard^0^s
6ew|Alabaster Breastplate|dwx|s||||d^230^Golem Lord Argelmach^10^0^s~m^8983^Golem Lord Argelmach^0^s
6ex|Hero's Buckler|dwx|s||||d^329^Ramstein the Gorger^0^0^s~m^9096^Rage Talon Dragonspawn^0^s
6ey|Alabaster Plate Gauntlets|dwx|s||||m^2646^Vilebranch Blood Drinker^0^s~m^5722^Hazzas^0^s
6ez|Alabaster Plate Girdle|dwx|s||||m^5712^Zolo^0^s~m^8892^Anvilrage Footman^0^s
6f0|Alabaster Plate Greaves|dwx|s||||m^8896^Shadowforge Peasant^0^s~m^8898^Anvilrage Marshal^0^s
6f1|Alabaster Plate Helmet|dwx|s||||d^230^Magmus^11.11^0^s~d^229^^0^0^s
6f2|Alabaster Plate Leggings|dwx|s||||d^329^Malor the Zealous^20^0^s~m^9097^Scarshield Legionnaire^0^s
6f3|Alabaster Plate Pauldrons|dwx|s||||m^1789^Skeletal Acolyte^0^s~m^8892^Anvilrage Footman^0^s
6f4|Alabaster Shield|dwx|s||||m^10382^Mangled Cadaver^0^s~m^9017^Lord Incendius^0^s
6fu|Gauntlets of the Sea|c|||||c^Leatherworking^225^10630^f
6fv|Dragonscale Gauntlets|c|s||||c^Leatherworking^220^10619^f
6fw|Helm of Fire|c|||||c^Leatherworking^245^10632^f
6fx|Feathered Breastplate|c|||||c^Leatherworking^245^10647^f
6pw|Hammer of Expertise|u|sU||||
74r|Shriveled Heart|dw|sU||||d^209^Antu'sul^4.17^0^s~d^209^Hydromancer Velratha^0^0^s
75y|Field Plate Armor|Rdwx|sr||||d^70^Archaedas^5.56^0^s~m^1491^Zanzil Naga^0^s
763|Field Plate Leggings|Rwx|sr||||m^257885^NPC 257885^0^s~m^1489^Zanzil Hunter^0^s
77z|Southsea Lamp|wx|s||||o^Captain's Chest^0.8^k~x^9276^Pirate's Footlocker^k
78c|Sul'thraze the Lasher|u|U||||
78f|Expert Goldminer's Helmet|w|||||w^0^0^k
78i|Shovelphlange's Mining Axe|w|U||||w^0^0^k
78j|Sang'thraze the Deflector|d|sU||||d^209^Antu'sul^8.33^0^s
78l|Earthen Rod|d|||||d^70^Shadowforge Relic Hunter^0.01^0^k~d^70^Shadowforge Darkcaster^0.01^0^k
78m|Tromping Miner's Boots|w|||||w^0^0^k
78n|Obsidian Cleaver|d|||||d^70^Shadowforge Relic Hunter^0.01^0^k~d^70^Shadowforge Darkcaster^0.01^0^k
78o|Stonevault Shiv|d|||||d^70^Shadowforge Relic Hunter^0.01^0^k~d^70^Shadowforge Darkcaster^0.01^0^k
78p|Archaic Defender|wx|s||||m^938^Kurzen Commando^0^s~m^942^Kurzen Witch Doctor^0^s
78q|Excavator's Brand|dw|s||||d^70^^0^0^s~m^4855^Stonevault Brawler^0^s
78v|The Shoveler|d|||||d^70^Shadowforge Relic Hunter^0.01^0^k~d^70^Shadowforge Darkcaster^0.01^0^k
78w|Annealed Blade|d|||||d^70^Shadowforge Relic Hunter^0.01^0^k~d^70^Shadowforge Darkcaster^0.01^0^k
78x|Beacon of Hope|dw|s||||m^4844^Shadowforge Surveyor^0^s~m^7320^Stonevault Mauler^0^s
78y|Horned Viking Helmet|d|s||||d^70^The Lost Dwarves^83.33^0^s
78z|Gloves of Old|wx|||||x^4634^Iron Lockbox^k~w^0^0^k
790|Legguards of the Vault|d|||||d^70^Shadowforge Relic Hunter^0.01^0^k~d^70^Shadowforge Darkcaster^0.01^0^k
792|Worn Running Boots|d|s||||d^70^The Lost Dwarves^16.67^0^s
794|Baelog's Shortbow|d|s||||d^70^The Lost Dwarves^100^0^s
795|Nordic Longshank|d|s||||d^70^^0^0^s~d^70^The Lost Dwarves^10^0^k
796|Earthborn Kilt|drw|s||||d^329^Baroness Anastari^7.69^0^s~m^10399^Thuzadin Acolyte^0^s
797|Battered Viking Shield|d|s||||d^70^The Lost Dwarves^66.67^0^s
798|Olaf's All Purpose Shield|d|s||||d^70^The Lost Dwarves^33.33^0^s
799|Girdle of Golem Strength|wx|s||||x^4634^Iron Lockbox^k~w^0^0^k
79a|Spirewind Fetter|d|s||||d^70^Shadowforge Relic Hunter^0.01^0^k~d^70^Shadowforge Darkcaster^0.01^0^k
79b|Stoneweaver Leggings|d|s||||d^70^Ironaya^25^0^s
79c|Ironshod Bludgeon|d|s||||d^70^Ironaya^12.5^0^s
79e|Cragfists|d|s||||d^70^Ancient Stone Keeper^44.44^0^s
79f|Rockshard Pauldrons|d|s||||d^70^Ancient Stone Keeper^33.33^0^s
79g|Galgann's Fireblaster|d|s||||d^70^Galgann Firehammer^16.67^0^s
79h|The Rockpounder|d|s||||d^70^Archaedas^5.56^0^s
79i|Oilskin Leggings|d|s||||d^70^Grimlok^36.84^0^s
79j|Grimlok's Tribal Vestments|d|s||||d^70^Grimlok^31.58^0^s
79k|Grimlok's Charge|d|s||||d^70^Grimlok^31.58^0^s
79n|Galgann's Firehammer|d|s||||d^70^Galgann Firehammer^22.22^0^s
79o|Adventurer's Pith Helmet|d|s||||d^70^Shadowforge Relic Hunter^0.01^0^k~d^70^Shadowforge Darkcaster^0.01^0^k
79q|Shadowforge Bushmaster|d|||||d^70^Shadowforge Relic Hunter^0.01^0^k~d^70^Shadowforge Darkcaster^0.01^0^k
79r|The Jackhammer|d|||||d^70^Shadowforge Relic Hunter^0.01^0^k~d^70^Shadowforge Darkcaster^0.01^0^k
79s|Ginn-su Sword|d|||||d^70^Shadowforge Relic Hunter^0.01^0^k~d^70^Shadowforge Darkcaster^0.01^0^k
79t|Pendulum of Doom|d|||||d^70^Shadowforge Relic Hunter^0.01^0^k~d^70^Shadowforge Darkcaster^0.01^0^k
79u|Monolithic Bow|d|||||d^70^Shadowforge Relic Hunter^0.01^0^k~d^70^Shadowforge Darkcaster^0.01^0^k
79v|Stonevault Bonebreaker|d|||||d^70^Shadowforge Relic Hunter^0.01^0^k~d^70^Shadowforge Darkcaster^0.01^0^k
79x|Miner's Hat of the Deep|d|||||d^70^Shadowforge Relic Hunter^0.01^0^k~d^70^Shadowforge Darkcaster^0.01^0^k
79y|Spaulders of a Lost Age|d|||||d^70^Shadowforge Relic Hunter^0.01^0^k~d^70^Shadowforge Darkcaster^0.01^0^k
79z|Papal Fez|d|||||d^70^Shadowforge Relic Hunter^0.01^0^k~d^70^Shadowforge Darkcaster^0.01^0^k
7a0|Skullplate Bracers|d|||||d^70^Shadowforge Relic Hunter^0.01^0^k~d^70^Shadowforge Darkcaster^0.01^0^k
7a1|Forgotten Wraps|dwx|s||||d^209^^0^0^s~m^5650^Sandfury Witch Doctor^0^s
7a2|Elemental Raiment|wx|s||||m^922^Silt Crawler^0^s~m^1557^Elder Mistvale Gorilla^0^s
7a3|Reticulated Bone Gauntlets|wx|s||||m^939^Kurzen Elite^0^s~m^2574^Drywhisker Digger^0^s
7ae|Electrocutioner Leg|d|s||||d^90^Electrocutioner 6000^17.24^0^s
7af|Electrocutioner Lagnut|d|s||||d^90^Electrocutioner 6000^41.38^0^s
7ag|Spidertank Oilrag|d|s||||d^90^Electrocutioner 6000^41.38^0^s
7ah|Manual Crowd Pummeler|d|sU||||d^90^Crowd Pummeler 9-60^25.93^0^s
7ai|Gnomebot Operating Boots|d|s||||d^90^Crowd Pummeler 9-60^22.22^0^s
7ak|Hydrocane|d|s||||d^90^Viscous Fallout^37.93^0^s
7al|Toxic Revenger|d|s||||d^90^Viscous Fallout^37.93^0^s
7am|Acidic Walkers|d|s||||d^90^Viscous Fallout^24.14^0^s
7ao|Glass Shooter|d|s||||d^90^^0^0^s
7ap|Royal Diplomatic Scepter|d|s||||d^90^^33.33^0^k
7ar|Thermaplugg's Left Arm|d|s||||d^90^Mekgineer Thermaplugg^10.71^0^s
7az|Gahz'rilla Fang|d|s||||d^209^Gahz'rilla^31.25^0^s
7b1|Gahz'rilla Scale Armor|d|s||||d^209^Gahz'rilla^31.25^0^s
7b2|Bad Mojo Mask|d|s||||d^209^Nekrum Gutchewer^25^0^s~d^209^Shadowpriest Sezz'ziz^0^0^s
7b5|Jinxed Hoodoo Skin|d|s||||d^209^Nekrum Gutchewer^25^0^s~d^209^Shadowpriest Sezz'ziz^22.22^0^s
7b6|Jinxed Hoodoo Kilt|d|s||||d^209^Shadowpriest Sezz'ziz^55.56^0^s~d^209^Nekrum Gutchewer^12.5^0^s
7b8|Big Bad Pauldrons|d|s||||d^209^Chief Ukorz Sandscalp^42.11^0^s
7b9|The Chief's Enforcer|d|s||||d^209^Chief Ukorz Sandscalp^26.32^0^s
7ba|Ripsaw|d|s||||d^209^Chief Ukorz Sandscalp^26.32^0^s
7bb|Embrace of the Lycan|dw|s||||d^209^Chief Ukorz Sandscalp^31.58^0^s~m^7797^Ruuzlu^0^s
7bc|Eyegouger|d|s||||d^209^Chief Ukorz Sandscalp^0^0^s
7bd|The Minotaur|d|||||d^209^Chief Ukorz Sandscalp^0.02^0^k~d^209^Witch Doctor Zum'rah^0.02^0^k
7be|Witch Doctor's Cane|d|||||d^209^Chief Ukorz Sandscalp^0.02^0^k~d^209^Witch Doctor Zum'rah^0.02^0^k
7bf|Flaming Incinerator|d|||||d^209^Chief Ukorz Sandscalp^0.02^0^k~d^209^Witch Doctor Zum'rah^0.02^0^k
7bg|Spellshock Leggings|d|||||d^209^Chief Ukorz Sandscalp^0.02^0^k~d^209^Witch Doctor Zum'rah^0.02^0^k
7bh|Vibroblade|dw|||||d^90^Dark Iron Agent^0.03^0^k~d^90^Leprous Defender^0.03^0^k
7bi|Supercharger Battle Axe|dw|||||d^90^Dark Iron Agent^0.03^0^k~d^90^Leprous Defender^0.03^0^k
7bj|Hi-Tech Supergun|dw|s||||m^6233^Mechanized Sentry^0^s~d^90^Dark Iron Agent^0.03^0^k
7bk|Oscillating Power Hammer|dw|s||||d^90^^0^0^s~m^6207^Caverndeep Ambusher^0^s
7bl|Gyromatic Icemaker|dw|s||||m^6233^Mechanized Sentry^0^s~d^90^Dark Iron Agent^0.03^0^k
7bm|Gizmotron Megachopper|dw|||||d^90^Dark Iron Agent^0.03^0^k~d^90^Leprous Defender^0.03^0^k
7bn|Hotshot Pilot's Gloves|dw|s||||m^6226^Mechano-Flamewalker^0^s~d^90^Dark Iron Agent^0.03^0^k
7bo|Electromagnetic Gigaflux Reactivator|d|s||||d^90^Mekgineer Thermaplugg^28.57^0^s
7c5|Petrolspill Leggings|dw|s||||m^6227^Mechano-Frostwalker^0^s~d^90^Dark Iron Agent^0.03^0^k
7c6|Caverndeep Trudgers|dw|||||d^90^Dark Iron Agent^0.03^0^k~d^90^Leprous Defender^0.03^0^k
7c7|Bloodletter Scalpel|d|s||||d^209^Witch Doctor Zum'rah^4.55^0^s
7c8|Blackmetal Cape|d|||||d^209^Chief Ukorz Sandscalp^0.02^0^k~d^209^Witch Doctor Zum'rah^0.02^0^k
7c9|Ley Staff|q|s||||q^1861^Mirror Lake^10^a^s^1453^49.5^86^k~q^1884^Ju-Ju Heaps^10^h^s^1411^56.2^75.1^k
7cb|Nether-lace Tunic|q||h|9516||q^1946^Nether-lace Garment^26^h^k^1413^52.2^31.7^k
7cc|Astral Knot Blouse|q|s|a|9515||q^1942^Astral Knot Garment^26^a^s
7cd|Celestial Stave|q|s||||q^1958^Celestial Power^35^^s^1445^46.1^57.1^k
7ce|Mud's Crushers|q|s||||q^1177^Hungry!^32^^s^1445^35.1^38.3^k
7cf|Durtfeet Stompers|q|s||||q^1177^Hungry!^32^^s^1445^35.1^38.3^k
7cg|Silent Hunter|q|s|h|||q^679^Call to Arms^35^h^s^1417^74.2^33.8^k
7ch|Skullsplitter|q|s|h|||q^679^Call to Arms^35^h^s^1417^74.2^33.8^k
7ci|Energized Stone Circle|Q|s||||q^2418^Power Stones^31^^s^1418^42.4^52.8^k
7cn|Spellshifter Rod|Q|s||||q^2846^Tiara of the Deep^41^^s^1445^46^57.1^k
7cr|Gemshale Pauldrons|Q|s||||q^2846^Tiara of the Deep^41^^s^1445^46^57.1^k
7ct|Masons Fraternity Ring|Q|s||||q^2768^Divino-matic Rod^42^^s^1446^52.4^28.5^k
7cu|Engineer's Guild Headpiece|Q|s||||q^2768^Divino-matic Rod^42^^s^1446^52.4^28.5^k
7cv|Fire-welded Bracers|Q|s||||q^2904^A Fine Mess^25^^s
7cw|Fairywing Mantle|Q|s||||q^2904^A Fine Mess^25^^s
7cy|Talvash's Gold Ring|q|s|a|9588||q^2948^Gnome Improvement^30^a^s^1455^36.1^4^k
7ec|Nogg's Gold Ring|q||h|9538||q^2950^Nogg's Ring Redo^30^h^s
7em|Sleeping Robes|q|s|a|||q^2561^Druid of the Claw^5^a^s^1438^44.9^61.5^k
7en|Barkmail Leggings|q|s|a|||q^483^The Relics of Wakening^4^a^s^1438^55.9^57.3^k
7eo|Lace Pants|q|s|a|||q^2520^Sathrah's Sacrifice^7^a^s^1457^36.4^86.1^k
7ep|Cushioned Boots|q|s|a|4942||q^2520^Sathrah's Sacrifice^7^a^s^1457^36.4^86.1^k
7er|Gritroot Staff|q|s|a|||q^483^The Relics of Wakening^4^a^s^1438^55.9^57.3^k
7es|Mechanic's Pipehammer|Q|s|a|||q^2930^Data Rescue^25^a^s^1455^70^48.4^k
7et|Repairman's Cape|Q|s|a|||q^2930^Data Rescue^25^a^s^1455^70^48.4^k
7ev|Bastion of Stormwind|q|s|a|||q^1652^The Tome of Valor^20^a^s^1436^41.5^88.7^k
7ew|Shoni's Disarming Tool|Q|s|a|||q^2928^Gyrodrillmatic Excavationators^25^a^s^1453^62.6^34.2^k
7ex|Shilly Mitts|Q|s|a|||q^2928^Gyrodrillmatic Excavationators^25^a^s^1453^62.6^34.2^k
7fa|Reedknot Ring|q|s||||q^1203^Jarl Needs a Blade^30^^s^1445^55.4^26.3^k
7fb|Civinad Robes|Q|s||||q^2841^Rig Wars^30^h^s^1454^75.9^25.2^k~q^2929^The Grand Betrayal^30^a^s^1455^69^49^k
7fc|Triprunner Dungarees|Q|s||||q^2841^Rig Wars^30^h^s^1454^75.9^25.2^k~q^2929^The Grand Betrayal^30^a^s^1455^69^49^k
7fd|Dual Reinforced Leggings|Q|s||||q^2841^Rig Wars^30^h^s^1454^75.9^25.2^k~q^2929^The Grand Betrayal^30^a^s^1455^69^49^k
7fe|Dwarven Charge|Q|s|a|||q^2240^The Hidden Chamber^35^a^s
7ff|Explorer's League Lodestar|Q|s|a|||q^2240^The Hidden Chamber^35^a^s
7fi|Pratt's Handcrafted Boots|q|s|a|9633||q^2821^The Mark of Quality^41^a^s^1444^30.6^42.7^k
7fj|Pratt's Handcrafted Gloves|q|s|a|9632||q^2821^The Mark of Quality^41^a^s^1444^30.6^42.7^k
7fk|Jangdor's Handcrafted Gloves|q||h|9631||q^2822^The Mark of Quality^41^h^s
7fl|Jangdor's Handcrafted Boots|q||h|9630||q^2822^The Mark of Quality^41^h^s
7fm|Skilled Handling Gloves|q|s|h|||q^864^Return to Apothecary Zinge^41^h^s^1446^52.4^28.5^k
7fo|Swashbuckler Sash|q|s||||q^2874^Deliver to MacKinley^40^^s
7fp|Shinkicker Boots|q|s||||q^2874^Deliver to MacKinley^40^^s
7fq|Chelonian Cuffs|q|s||||q^1560^Tooga's Quest^45^^s^1446^29.8^69.1^k
7fr|The Hand of Antu'sul|d|s||||d^209^Antu'sul^37.5^0^s
7ft|Lifeblood Amulet|d|s||||d^209^Antu'sul^12.5^0^s
7fu|Band of the Great Tortoise|q|s||||q^1560^Tooga's Quest^45^^s^1446^29.8^69.1^k
7fv|Optomatic Deflector|q|s||||q^648^Rescue OOX-17/TN!^43^^s^1446^60.2^64.7^k
7fw|Thermotastic Egg Timer|q|s||||q^648^Rescue OOX-17/TN!^43^^s^1446^60.2^64.7^k
7fx|Gnomish Inventor Boots|q|s||||q^836^Rescue OOX-09/HL!^43^^s^1425^49.4^37.8^k
7fy|Gnomish Water Sinking Device|q|s||||q^836^Rescue OOX-09/HL!^43^^s^1425^49.4^37.8^k
7fz|Failed Flying Experiment|q|s||||q^2767^Rescue OOX-22/FE!^40^^s
7g0|Chainlink Towel|q|s||||q^2767^Rescue OOX-22/FE!^40^^s
7g2|Honorguard Chestpiece|q|s|h|||q^2938^Venom to the Undercity^50^h^s
7g3|Gryphon Rider's Stormhammer|q|s|a|||q^2994^Saving Sharpbeak^48^a^s^1425^9.8^44.5^k
7g4|Gryphon Rider's Leggings|q|s|a|||q^2994^Saving Sharpbeak^48^a^s^1425^9.8^44.5^k
7g6|Cairnstone Sliver|q|s|a|||q^2942^The Morrow Stone^45^a^s^1444^38.9^13.1^k
7g8|Granite Grips|q|s|a|||q^2845^Wandering Shay^44^a^s^1444^38.2^10.3^k
7g9|Vinehedge Cinch|q|s|a|||q^2845^Wandering Shay^44^a^s^1444^38.2^10.3^k
7ga|Boots of the Maharishi|q|s|h|||q^2987^Gordunni Cobalt^38^h^s^1444^75.7^44.3^k
7gd|Earthclasp Barrier|q|s|h|||q^2903^The Battle Plans^39^h^s^1444^71.6^55.9^k
7ge|Rushridge Boots|q|s|h|||q^2903^The Battle Plans^39^h^s^1444^71.6^55.9^k
7gf|Dawnrider's Chestpiece|q|s|a|||q^2871^Delivering the Relic^40^a^s^1444^30.4^46.1^k
7gg|Sentinel's Guard|q|s|a|||q^2871^Delivering the Relic^40^a^s^1444^30.4^46.1^k
7gh|Wingcrest Gloves|q|s|h|||q^3062^Dark Heart^45^h^s^1444^76.1^43.8^k
7gi|Stronghorn Girdle|q|s|h|||q^3062^Dark Heart^45^h^s^1444^76.1^43.8^k
7gu|Tok'kar's Murloc Basher|q|s|h|||q^1427^Threat From the Sea^38^h^s
7gw|Tok'kar's Murloc Shanker|q|s|h|||q^1427^Threat From the Sea^38^h^s
7gy|Leather Chef's Belt|q|s|h|||q^1430^Fresh Meat^39^h^s
7gz|Strength of the Treant|q|s|h|||q^3129^Weapons of Spirit^45^h^s^1444^74.4^43.4^k
7h0|Force of the Hippogryph|q|s|h|||q^3129^Weapons of Spirit^45^h^s^1444^74.4^43.4^k
7h2|Spirit of the Faerie Dragon|q|s|h|||q^3129^Weapons of Spirit^45^h^s^1444^74.4^43.4^k
7h3|Grappler's Belt|q|s|a|||q^1440^Return to Vahlarriel^30^a^s^1443^54.9^26.2^k
7he|Gloves of Insight|q|s|a|||q^1440^Return to Vahlarriel^30^a^s^1443^54.9^26.2^k
7hf|Garrison Cloak|q|s|a|||q^1440^Return to Vahlarriel^30^a^s^1443^54.9^26.2^k
7hl|Tharg's Shoelace|q|s|h|||q^1168^Army of the Black Dragon^38^h^s^1445^37.3^31.4^k
7hm|Tharg's Disk|q|s|h|||q^1168^Army of the Black Dragon^38^h^s^1445^37.3^31.4^k
7im|Simple Cord|w|s||||m^95^Defias Smuggler^0^s~m^126^Murloc Coastrunner^0^s
7in|Simple Shoes|vw|s||||V^251981^335^a^s~m^478^Riverpaw Outrunner^0^s
7io|Simple Bands|Rw|s||||m^95^Defias Smuggler^0^s~m^454^Young Goretusk^0^s
7ip|Simple Cape|wx|s||||m^478^Riverpaw Outrunner^0^s~m^504^Defias Trapper^0^s
7iq|Simple Gloves|wx|s||||m^454^Young Goretusk^0^s~m^1782^Moonrage Darksoul^0^s
7ir|Simple Britches|Rdwx|sr||||d^2999^Witherfang^3.45^0^s~d^3065^^0^0^s
7is|Simple Robe|Rdwx|sr||||d^2999^The Abandoned^6.9^0^s~d^3065^Durgen Dirgehammer^4.17^0^s
7it|Simple Blouse|Rdwx|sr||||d^2999^Witherfang^3.45^0^s~d^2999^The Abandoned^3.45^0^s
7iu|Nomad Sash|w|s||||m^504^Defias Trapper^0^s~m^95^Defias Smuggler^0^s
7iv|Nomad Sandals|w|s||||m^95^Defias Smuggler^0^s~m^504^Defias Trapper^0^s
7iw|Nomad Bands|wx|s||||m^95^Defias Smuggler^0^s~m^117^Riverpaw Gnoll^0^s
7ix|Nomad Buckler|Rw|sr||||m^6123^Dark Iron Spy^0^s~m^95^Defias Smuggler^0^s
7iy|Nomad Cloak|vwx|s||||V^251997^350^a^s~m^36^Harvest Golem^0^s
7iz|Nomad Gloves|Rwx|s||||m^590^Defias Looter^0^s~m^1797^Giant Grizzled Bear^0^s
7j0|Nomad Trousers|Rdwx|sr||||d^3065^Infurnus^3.85^0^s~d^3065^Faldrim Anvilmar^3.57^0^s
7j1|Nomad Tunic|Rdwx|sr||||d^2999^The Abandoned^6.9^0^s~d^2999^Viktor the Vile^3.7^0^s
7j2|Cadet Belt|Rw|s||||m^117^Riverpaw Gnoll^0^s~m^1161^Stonesplinter Trogg^0^s
7j3|Cadet Boots|Rwx|s||||m^504^Defias Trapper^0^s~m^126^Murloc Coastrunner^0^s
7j4|Cadet Bracers|w|s||||m^500^Riverpaw Scout^0^s~m^504^Defias Trapper^0^s
7j5|Cadet Cloak|Rw|s||||m^118^Prowler^0^s~m^117^Riverpaw Gnoll^0^s
7j6|Cadet Gauntlets|Rwx|s||||m^95^Defias Smuggler^0^s~m^454^Young Goretusk^0^s
7j7|Cadet Leggings|Rdwx|sr||||d^2999^Viktor the Vile^3.7^0^s~d^3065^^0^0^s
7j8|Cadet Shield|Rdw|sr||||d^3065^Plunder^4^0^s~d^2999^The Butcher^3.23^0^s
7j9|Cadet Vest|Rdwx|sr||||d^3065^Plunder^4^0^s~d^2999^Viktor the Vile^3.7^0^s
7ja|Greenweave Sash|Rdwx|sr||||d^43^^0^0^s~d^48^^0^0^s
7jb|Greenweave Sandals|Rdwx|sr||||d^48^^0^0^s~m^4805^Blackfathom Sea Witch^0^s
7jc|Greenweave Bracers|Rdwx|sr||||d^43^Kresh^0^0^s~d^43^Verdan the Everliving^0^0^s
7jf|Greenweave Gloves|Rdwx|sr||||d^47^^0^0^s~d^48^^0^0^s
7jg|Greenweave Leggings|Rdw|sr||||d^48^^0^0^s~m^3654^Mutanus the Devourer^0^s
7jj|Bandit Cinch|Rdwx|sr||||d^33^^0^0^s~d^36^^0^0^s
7jk|Bandit Boots|Rdwx|sr||||d^33^^0^0^s~d^36^Cookie^0^0^s
7jl|Bandit Bracers|Rdwx|sr||||d^36^Mr. Smite^4.88^0^s~d^2999^Bjork^3.57^0^s
7jm|Bandit Buckler|dw|sr||||d^33^^0^0^s~d^36^^0^0^s
7jn|Bandit Cloak|Rdwx|sr||||d^33^Rethilgore^5.56^0^s~d^2999^Witherfang^3.45^0^s
7jo|Bandit Gloves|Rdwx|sr||||d^33^^0^0^s~d^36^Edwin VanCleef^0^0^s
7jp|Bandit Pants|Rdwx|sr||||d^34^Bazil Thredd^7.41^0^s~d^48^Geilhast^3.7^0^s
7jq|Bandit Jerkin|Rdwx|sr||||d^34^Dextren Ward^3.7^0^s~d^34^Targorr the Dread^3.03^0^s
7jr|Raider's Chestpiece|Rdw|sr||||d^36^Gilnid^4.35^0^s~d^33^^0^0^s
7js|Raider's Boots|Rdw|sr||||d^36^Sneed^7.32^0^s~d^33^^0^0^s
7jt|Raider's Bracers|Rdw|sr||||d^36^Rhahk'Zor^4.35^0^s~d^2999^Viktor the Vile^3.7^0^s
7ju|Raider's Cloak|Rdw|sr||||d^2999^^0^0^s~d^36^^0^0^s
7jv|Raider's Gauntlets|Rdw|sr||||d^36^Rhahk'Zor^4.88^0^s~d^2999^Witherfang^3.45^0^s
7jw|Raider's Belt|Rdw|sr||||d^36^Gilnid^17.07^0^s~d^43^Verdan the Everliving^4.76^0^s
7jx|Raider's Legguards|Rdw|sr||||d^36^Sneed^4.35^0^s~d^36^Gilnid^4.35^0^s
7jy|Raider's Shield|dw|sr||||d^36^^0^0^s~m^641^Goblin Woodcarver^0^s
7jz|Ivycloth Tunic|Rdwx|sr||||d^2959^^0^0^s~d^90^^0^0^s
7k0|Ivycloth Boots|Rdwx|sr||||d^34^Bazil Thredd^7.41^0^s~d^33^Fenrus the Devourer^2.86^0^s
7k1|Ivycloth Bracelets|Rdwx|sr||||d^34^^0^0^s~m^1715^Defias Insurgent^0^s
7k3|Ivycloth Gloves|Rdwx|sr||||d^90^^0^0^s~d^34^^0^0^s
7k4|Ivycloth Mantle|Rdwx|sr||||d^33^^0^0^s~m^531^Skeletal Fiend^0^s
7k5|Ivycloth Pants|Rdwx|sr||||d^90^Crowd Pummeler 9-60^7.41^0^s~m^1708^Defias Inmate^0^s
7k7|Ivycloth Sash|Rdwx|sr||||d^2959^Arcane Anomaly^5^0^s~d^90^^0^0^s
7k9|Superior Belt|Rdwx|sr||||d^90^^0^0^s~m^1708^Defias Inmate^0^s
7ka|Superior Boots|Rdwx|sr||||d^33^Wolf Master Nandos^5.56^0^s~d^34^Hamhock^3.45^0^s
7kb|Superior Bracers|Rdwx|sr||||d^90^^0^0^s~d^34^Targorr the Dread^0^0^s
7kc|Superior Buckler|dwx|sr||||d^34^Hamhock^3.45^0^s~m^1708^Defias Inmate^0^s
7ke|Superior Gloves|Rdwx|sr||||d^34^Bazil Thredd^5.56^0^s~d^2998^Saltspine^4.76^0^s
7kf|Superior Shoulders|Rdwx|sr||||d^90^Crowd Pummeler 9-60^3.7^0^s~d^90^Viscous Fallout^3.45^0^s
7kg|Superior Leggings|Rdwx|sr||||d^2959^Arcane Anomaly^5^0^s~d^2959^Fel Ancient^4.76^0^s
7kh|Superior Tunic|dwx|sr||||d^90^^0^0^s~m^6211^Caverndeep Reaver^0^s
7ki|Fortified Boots|Rdwx|sr||||d^34^Targorr the Dread^3.03^0^s~d^90^^0^0^s
7kj|Fortified Bracers|Rdwx|sr||||d^33^Fenrus the Devourer^5.71^0^s~d^34^Kam Deepfury^3.45^0^s
7kk|Fortified Cloak|Rdwx|sr||||d^43^Mutanus the Devourer^7.69^0^s~d^33^Razorclaw the Butcher^5.56^0^s
7kl|Fortified Gauntlets|Rdwx|sr||||d^33^Fenrus the Devourer^5.71^0^s~d^2998^Saltspine^4.76^0^s
7km|Fortified Belt|Rdwx|sr||||d^34^Bazil Thredd^11.11^0^s~d^33^Wolf Master Nandos^2.78^0^s
7kn|Fortified Leggings|Rdwx|sr||||d^34^Kam Deepfury^3.45^0^s~d^33^^0^0^s
7ko|Fortified Shield|dwx|sr||||d^90^Grubbis^7.41^0^s~d^33^Fenrus the Devourer^5.71^0^s
7kp|Fortified Spaulders|Rdwx|sr||||d^34^^0^0^s~m^6207^Caverndeep Ambusher^0^s
7kq|Fortified Chain|Rdwx|sr||||d^33^Fenrus the Devourer^5.71^0^s~d^2959^Mana Elemental^5^0^s
7ks|Durable Boots|Rdwx|sr||||d^189^^0^0^s~m^314^Eliza^0^s
7kt|Durable Bracers|Rdwx|sr||||d^2998^Shadetooth^5^0^s~d^90^Grubbis^3.7^0^s
7kv|Durable Gloves|Rdwx|sr||||d^189^Interrogator Vishas^5.13^0^s~m^1053^Dark Iron Tunneler^0^s
7kw|Durable Shoulders|Rdwx|sr||||d^189^^0^0^s~m^681^Young Stranglethorn Tiger^0^s
7kx|Durable Pants|Rdwx|sr||||d^189^^0^0^s~m^4287^Scarlet Gallant^0^s
7kz|Scaled Leather Belt|dwx|sr||||d^189^Herod^5^0^s~d^2959^^0^0^s
7l0|Scaled Leather Boots|Rdwx|sr||||d^189^Interrogator Vishas^5.13^0^s~d^2959^^0^0^s
7l1|Scaled Leather Bracers|Rdwx|sr||||d^2959^Shade of the Archmage^5^0^s~d^90^^0^0^s
7l2|Scaled Shield|Rdwx|sr||||d^90^^0^0^s~m^6224^Leprous Machinesmith^0^s
7l6|Scaled Leather Shoulders|Rdwx|sr||||m^2359^Elemental Slave^0^s~m^2408^Snapjaw^0^s
7lb|Banded Gauntlets|Rdwx|sr||||d^90^Grubbis^0^0^s~m^206^Nightbane Vile Fang^0^s
7lc|Banded Girdle|Rdwx|sr||||m^6227^Mechano-Frostwalker^0^s~m^1054^Dark Iron Demolitionist^0^s
7ld|Banded Leggings|Rdwx|sr||||d^2959^^0^0^s~m^2249^Ferocious Yeti^0^s
7lf|Banded Shield|Rdwx|sr||||m^736^Panther^0^s~m^1418^Bluegill Raider^0^s
7ll|Conjurer's Hood|dwx|sr||||d^90^Mekgineer Thermaplugg^0^0^s~d^189^^0^0^s
7lm|Conjurer's Mantle|Rdwx|sr||||d^189^^0^0^s~m^2254^Crushridge Mauler^0^s
7lr|Archer's Belt|Rdwx|sr||||d^189^^0^0^s~m^2572^Drywhisker Kobold^0^s
7lu|Archer's Buckler|dwx|sr||||d^189^^0^0^s~m^671^Bloodscalp Headhunter^0^s
7lz|Archer's Shoulderpads|dwx|sr||||d^90^Mekgineer Thermaplugg^0^0^s~m^4290^Scarlet Guardsman^0^s
7m0|Renegade Boots|Rdwx|sr||||d^189^Arcanist Doan^4.35^0^s~m^4289^Scarlet Evoker^0^s
7m7|Renegade Leggings|Rdwx|sr||||m^263196^NPC 263196^0^s~m^660^Bloodscalp Witch Doctor^0^s
7m9|Renegade Shield|dwx|sr||||d^70^Galgann Firehammer^11.11^0^s~m^660^Bloodscalp Witch Doctor^0^s
7mr|Huntsman's Belt|Rdwx|sr||||d^189^^0^0^s~m^4850^Stonevault Cave Lurker^0^s
7mz|Jazeraint Shield|wx|sr||||m^258104^NPC 258104^0^s~m^696^Skullsplitter Axe Thrower^0^s
7n3|Jazeraint Leggings|Rwx|sr||||m^1557^Elder Mistvale Gorilla^0^s~m^1561^Bloodsail Raider^0^s
7nc|Royal Amice|Rwx|sr||||m^7320^Stonevault Mauler^0^s~m^2686^Witherbark Broodguard^0^s
7ni|Brigade Defender|wx|sr||||m^766^Tangled Horror^0^s~m^4505^Bloodsail Deckhand^0^s
7nz|Embossed Plate Shield|wx|sr||||m^4506^Bloodsail Swabby^0^s~m^5853^Tempered War Golem^0^s
7ob|Chieftain's Belt|Rwx|sr||||R^8202^Cyclok the Mad^0^s
7oc|Chieftain's Boots|Rwx|sr||||m^5259^Atal'ai Witch Doctor^0^s~R^5350^Qirot^0^s
7om|Warmonger's Buckler|dwx|sr||||m^5271^Atal'ai Deathwalker^0^s~m^8891^Anvilrage Guardsman^0^s
7ou|Embossed Plate Armor|Rwx|sr||||m^781^Skullsplitter Headhunter^0^s~m^2686^Witherbark Broodguard^0^s
7oy|Embossed Plate Leggings|Rdwx|sr||||d^70^Galgann Firehammer^11.11^0^s~R^723^Mosh'Ogg Butcher^0^s
7oz|Embossed Plate Pauldrons|wx|sr||||m^258687^NPC 258687^0^s~m^675^Venture Co. Foreman^0^s
7p0|Embossed Plate Bracers|Rwx|sr||||m^258687^NPC 258687^0^s~m^667^Skullsplitter Warrior^0^s
7p2|Overlord's Shield|dwx|sr||||d^230^^0^0^s~d^229^^0^0^s
7pq|Black Mageweave Vest|c|s||||c^Tailoring^185^12048^f
7pr|Black Mageweave Leggings|c|s||||c^Tailoring^185^12049^f
7pu|Shadoweave Pants|c|s||||c^Tailoring^190^12052^f
7pv|Black Mageweave Gloves|c|s||||c^Tailoring^195^12053^f
7pw|Shadoweave Robe|c|s||||c^Tailoring^195^12055^f
7q0|White Bandit Mask|c|s||||c^Tailoring^180^12059^f
7q1|Red Mageweave Pants|c|s||||c^Tailoring^180^12060^f
7q2|Stormcloth Pants|c|||||c^Tailoring^185^12062^f
7q3|Stormcloth Gloves|c|||||c^Tailoring^185^12063^f
7qa|Red Mageweave Gloves|c|||||c^Tailoring^190^12066^f
7qb|Dreamweave Gloves|c|s||||c^Tailoring^205^12067^f
7qc|Stormcloth Vest|c|||||c^Tailoring^190^12068^f
7qd|Dreamweave Vest|c|s||||c^Tailoring^205^12070^f
7qf|Shadoweave Gloves|c|||||c^Tailoring^205^12071^f
7qg|Black Mageweave Headband|c|s||||c^Tailoring^205^12072^f
7qh|Shadoweave Mask|c|s||||c^Tailoring^200^12086^f
7qi|Black Mageweave Boots|cx|s||||c^Tailoring^205^12073^f
7qj|Black Mageweave Shoulders|c|s||||c^Tailoring^205^12074^f
7qk|Shadoweave Shoulders|c|s||||c^Tailoring^210^12076^f
7ql|Red Mageweave Shoulders|c|||||c^Tailoring^195^12078^f
7qn|Shadoweave Boots|c|s||||c^Tailoring^215^12082^f
7qo|Stormcloth Headband|c|||||c^Tailoring^200^12083^f
7qp|Red Mageweave Headband|c|s||||c^Tailoring^200^12084^f
7qu|Stormcloth Shoulders|c|||||c^Tailoring^200^12087^f
7qv|Stormcloth Boots|c|s||||c^Tailoring^205^12090^f
7qx|Dreamweave Circlet|c|s||||c^Tailoring^220^12092^f
7qy|Cindercloth Robe|c|s||||c^Tailoring^205^12069^f
7qz|Pious Legwraps|q|s|a|||q^981^The Tower of Althalaxx^26^a^s^1439^55^24.9^k
7r0|Cindercloth Boots|c|||||c^Tailoring^215^12088^f
7r1|Simple Linen Pants|c|s||||c^Tailoring^1^12044^f
7r2|Simple Linen Boots|c|s||||c^Tailoring^20^12045^f
7r3|Simple Kilt|c|s||||c^Tailoring^75^12046^f
7r4|Colorful Kilt|c|s||||c^Tailoring^70^12047^f
7ry|Lord's Crest|Rdwx|sr||||R^8217^Mith'rethis the Enchanter^0^s~m^8890^Anvilrage Warden^0^s
7s6|Gothic Plate Armor|Rdwx|sr||||d^230^^0^0^s~m^5267^Unliving Atal'ai^0^s
7s7|Gothic Plate Gauntlets|Rdwx|sr||||d^70^^0^0^s~R^2752^Rumbler^0^s
7s8|Gothic Plate Girdle|wx|sr||||m^709^Mosh'Ogg Warmonger^0^s~m^1488^Zanzil Zombie^0^s
7s9|Gothic Sabatons|Rdwx|sr||||d^109^^0^0^s~m^8318^Atal'ai Slave^0^s
7sa|Gothic Plate Helmet|wx|sr||||m^2693^Highvale Marksman^0^s~m^4465^Vilebranch Warrior^0^s
7sb|Gothic Plate Leggings|Rwx|sr||||m^2925^Silvermane Howler^0^s~R^6118^Varo'then's Ghost^0^s
7sc|Gothic Plate Spaulders|dwx|sr||||d^209^^0^0^s~m^4466^Vilebranch Scalper^0^s
7sd|Revenant Deflector|dwx|sr||||d^230^^0^0^s~m^7034^Firegut Ogre Mage^0^s
7se|Gothic Plate Vambraces|wx|sr||||m^2736^Greater Rock Elemental^0^s~m^5840^Dark Iron Steamsmith^0^s
7t7|Ornate Circlet|Rdwx|sr||||d^229^Pyroguard Emberseer^5.26^0^s~R^6583^Gruff^0^s
7tb|Revenant Bracers|wx|sr||||m^5228^Saturated Ooze^0^s~m^5271^Atal'ai Deathwalker^0^s
7tc|Revenant Chestplate|dwx|sr||||m^5708^Spawn of Hakkar^0^s~m^8892^Anvilrage Footman^0^s
7td|Revenant Gauntlets|dwx|sr||||m^5271^Atal'ai Deathwalker^0^s~m^1822^Venom Mist Lurker^0^s
7te|Revenant Girdle|Rdwx|sr||||m^2645^Vilebranch Shadow Hunter^0^s~m^8891^Anvilrage Guardsman^0^s
7tg|Revenant Helmet|dwx|sr||||m^5267^Unliving Atal'ai^0^s~m^1809^Carrion Vulture^0^s
7th|Revenant Leggings|dwx|sr||||m^2647^Vilebranch Soul Eater^0^s~m^7039^War Reaver^0^s
7tr|High Councillor's Robe|drw|sr||||m^10366^Rage Talon Dragon Guard^0^s~d^249^Onyxia^0.83^1^k
7tz|Mighty Tunic|drwx|sr||||m^10371^Rage Talon Captain^0^s~d^249^Onyxia^0.83^1^k
7u6|Mercurial Guard|drwx|r||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
7ud|Templar Gauntlets|dwx|sr||||m^9259^Firebrand Grunt^0^s~d^230^Plugger Spazzring^0.2^0^k
7uh|Templar Legplates|dwx|sr||||m^10263^Burning Felguard^0^s~m^10375^Spire Spiderling^0^s
7v0|Swashbuckler's Leggings|Rdwx|sr||||m^1789^Skeletal Acolyte^0^s~m^8911^Fireguard Destroyer^0^s
7v2|Swashbuckler's Belt|Rdwx|sr||||d^109^Morphaz^14.29^0^s~d^230^^0^0^s
7v7|Crusader's Shield|dwx|sr||||d^230^Warder Stilgiss^11.11^0^s
7ve|Overlord's Vambraces|dwx|sr||||d^70^^0^0^s~m^7396^Earthen Stonebreaker^0^s
7vf|Overlord's Chestplate|Rdwx|sr||||m^5283^Nightmare Wanderer^0^s~R^8217^Mith'rethis the Enchanter^0^s
7vg|Heavy Lamellar Shield|dwx|sr||||m^1883^Scarlet Worker^0^s~m^9262^Firebrand Invoker^0^s
7vh|Overlord's Gauntlets|dwx|sr||||d^230^^0^0^s~m^1791^Slavering Ghoul^0^s
7vj|Overlord's Crown|dwx|sr||||d^230^^0^0^s~m^8890^Anvilrage Warden^0^s
7vk|Overlord's Legplates|dwx|sr||||m^8890^Anvilrage Warden^0^s~m^8921^Bloodhound^0^s
7vl|Overlord's Spaulders|dwx|sr||||m^2648^Vilebranch Aman'zasi Guard^0^s~m^5846^Dark Iron Taskmaster^0^s
7wf|Heavy Lamellar Vambraces|dwx|sr||||m^1822^Venom Mist Lurker^0^s~m^2644^Vilebranch Hideskinner^0^s
7wg|Heavy Lamellar Chestpiece|dwx|sr||||m^8899^Doomforge Dragoon^0^s~m^9199^Spirestone Enforcer^0^s
7wh|Heavy Lamellar Helm|dwx|sr||||m^2648^Vilebranch Aman'zasi Guard^0^s~m^5271^Atal'ai Deathwalker^0^s
7wi|Heavy Lamellar Gauntlets|Rdwx|sr||||m^8319^Nightmare Whelp^0^s~m^4475^Blighted Zombie^0^s
7wk|Heavy Lamellar Leggings|Rdwx|sr||||m^8910^Blazing Fireguard^0^s~m^9267^Smolderthorn Axe Thrower^0^s
7wn|Master's Boots|drwx|sr||||m^9568^Overlord Wyrmthalak^0^s~m^10472^Scholomance Occultist^0^s
7ww|Adventurer's Bracers|drwx|sr||||m^9568^Overlord Wyrmthalak^0^s~m^10319^Blackhand Iron Guard^0^s
7x0|Adventurer's Gloves|drw|sr||||m^10363^General Drakkisath^0^s~d^249^Onyxia^0.83^1^k
7x2|Adventurer's Legguards|drwx|sr||||m^10363^General Drakkisath^0^s~d^249^Onyxia^0.83^1^k
7x4|Adventurer's Tunic|rwx|sr||||m^10363^General Drakkisath^0^s~d^249^Onyxia^0.83^1^k
7x5|Masterwork Bracers|drwx|sr||||m^9568^Overlord Wyrmthalak^0^s~m^10363^General Drakkisath^0^s
7x6|Masterwork Breastplate|Rrwx|sr||||m^10363^General Drakkisath^0^s~R^1843^Foreman Jerris^0^s
7x8|Masterwork Gauntlets|drwx|sr||||m^10399^Thuzadin Acolyte^0^s~m^10437^Nerub'enkan^0^s
7xa|Masterwork Boots|drwx|r||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
7xb|Masterwork Shield|rwx|r||||d^249^Onyxia^0.83^1^k
7xc|Masterwork Circlet|drwx|sr||||m^9819^Blackhand Veteran^0^s~m^10339^Gyth^0^s
7xe|Masterwork Pauldrons|drwx|sr||||m^9819^Blackhand Veteran^0^s~m^10363^General Drakkisath^0^s
7xf|Emerald Breastplate|dwx|sr||||d^229^Overlord Wyrmthalak^0^0^s~m^9568^Overlord Wyrmthalak^0^s
7xg|Emerald Sabatons|Rdwx|sr||||m^8891^Anvilrage Guardsman^0^s~m^8519^Blighted Surge^0^s
7xh|Emerald Gauntlets|dwx|sr||||d^230^^0^0^s~d^329^^0^0^s
7xk|Emerald Legplates|dwx|sr||||d^229^Overlord Wyrmthalak^0^0^s~d^329^^0^0^s
7xr|Greenweave Mantle|Rdw|sr||||d^48^Twilight Lord Kelris^1.92^0^s~d^47^^0^0^s
7xs|Sage's Circlet|Rdwx|sr||||m^683^Young Panther^0^s~m^2248^Cave Yeti^0^s
7xt|Durable Hat|Rdwx|sr||||d^90^^0^0^s~m^937^Kurzen Jungle Fighter^0^s
7yw|Scarlet Chestpiece|w|s||||m^4302^Scarlet Champion^0^s
7yx|Scarlet Belt|dw|s||||d^189^^0^0^s~m^4295^Scarlet Myrmidon^0^s
7yy|Scarlet Leggings|d|s||||d^189^High Inquisitor Whitemane^27.78^0^s~d^189^Herod^15^0^k
7yz|Scarlet Gauntlets|dw|s||||d^189^^0^0^s~m^4301^Scarlet Centurion^0^s
7z0|Scarlet Boots|dw|s||||m^4298^Scarlet Defender^0^s~d^189^Houndmaster Loksey^0.01^0^k
7z1|Scarlet Wristguards|dw|s||||d^189^^0^0^s~m^4292^Scarlet Protector^0^s
7zq|Duracin Bracers|Q|s||||q^2418^Power Stones^31^^s^1418^42.4^52.8^k
7zr|Everlast Boots|Q|s||||q^2418^Power Stones^31^^s^1418^42.4^52.8^k
7zu|Ornate Shield|dwx|sr||||m^7072^Cursed Justicar^0^s~m^9097^Scarshield Legionnaire^0^s
7zv|Engraved Wall|Rdwx|sr||||d^229^Urok Doomhowl^100^0^s~d^329^Magistrate Barthilas^7.14^0^s
7zw|Templar Shield|dwx|sr||||m^9261^Firebrand Darkweaver^0^s~m^9819^Blackhand Veteran^0^s
7zx|Emerald Shield|dwx|sr||||m^9096^Rage Talon Dragonspawn^0^s~m^9258^Scarshield Raider^0^s
7zy|Demon Guard|dwx|sr||||m^9819^Blackhand Veteran^0^s~m^10399^Thuzadin Acolyte^0^s
7zz|Hyperion Shield|rwx|r||||d^249^Onyxia^0.83^1^k
800|Imbued Plate Armor|dwx|s||||m^10399^Thuzadin Acolyte^0^s~m^10429^Warchief Rend Blackhand^0^s
801|Imbued Plate Gauntlets|dwx|s||||d^329^^0^0^s~m^9096^Rage Talon Dragonspawn^0^s
802|Imbued Plate Girdle|dwx|s||||m^1787^Skeletal Executioner^0^s~m^9201^Spirestone Ogre Magus^0^s
803|Imbued Plate Greaves|dwx|s||||d^329^Baroness Anastari^7.69^0^s~d^230^^0^0^s
804|Imbued Plate Helmet|dwx|s||||d^229^^0^0^s~d^329^^0^0^s
805|Imbued Plate Leggings|dwx|s||||m^9819^Blackhand Veteran^0^s~m^10319^Blackhand Iron Guard^0^s
806|Imbued Plate Pauldrons|dwx|s||||m^9817^Blackhand Dreadweaver^0^s~m^9819^Blackhand Veteran^0^s
807|Imbued Plate Vambraces|dwx|s||||m^9583^Bloodaxe Veteran^0^s~m^10374^Spire Spider^0^s
80g|Hyperion Armor|Rrwx|sr||||R^1839^Scarlet High Clerist^0^s~m^10363^General Drakkisath^0^s
80h|Hyperion Greaves|drwx|sr||||m^10363^General Drakkisath^0^s~m^8545^Abomination^0^s
80v|Blackened Defias Armor|d|s||||d^36^Edwin VanCleef^21.95^0^s
80w|Blackened Defias Leggings|d|s||||d^36^Sneed^4.88^0^s
80x|Blackened Defias Gloves|dw|s||||d^36^Gilnid^4.35^0^s~m^634^Defias Overseer^0^s
80y|Blackened Defias Boots|d|s||||d^36^Gilnid^14.63^0^s
80z|Blackened Defias Belt|d|s||||d^36^Captain Greenskin^34.15^0^s
810|Durable Belt|Rdwx|sr||||d^90^^0^0^s~m^6230^Peacekeeper Security Suit^0^s
811|Bandit Shoulders|dwx|s||||d^36^^0^0^s~m^485^Blackrock Outrunner^0^s
812|Scaled Leather Headband|Rdwx|sr||||d^189^^0^0^s~m^682^Stranglethorn Tiger^0^s
813|Raider's Shoulderpads|Rdwx|s||||d^43^Mutanus the Devourer^0^0^s~d^33^^0^0^s
814|Banded Helm|Rdwx|sr||||R^771^Commander Felstrom^0^s~m^785^Skeletal Warder^0^s
815|Banded Boots|Rdwx|sr||||d^189^^0^0^s~m^736^Panther^0^s
816|Leggings of the Fang|d|s||||d^43^Lord Cobrahn^50^0^s
817|Footpads of the Fang|d|s||||d^43^Lord Serpentis^21.95^0^s
818|Belt of the Fang|d|s||||d^43^Lady Anacondra^24.44^0^s
819|Gloves of the Fang|dw|s||||d^43^^0^0^s~m^3840^Druid of the Fang^0^s
81h|Rough Copper Vest|c|s||||c^Blacksmithing^1^12260^f
82m|Shadowy Belt|q|||||q^3385^The Undermarket^45^^k^1427^41^75^k
83w|Mithril Blunderbuss|c|s||||c^Engineering^205^12595^f
83y|Mithril Heavy-bore Rifle|c|||||c^Engineering^220^12614^f
84z|Camping Knife|q|s|a|||q^320^Return to Bellowfiz^3^a^s^1426^30.2^45.8^k
851|Rancher's Trousers|q|s|a|||q^314^Protecting the Herd^7^a^s
852|Wooly Mittens|q|s|a|||q^312^Tundra MacGrann's Stolen Stash^7^a^s^1426^34.6^51.6^k
855|Foreman Vest|Rw|s||||R^8503^Gibblewilt^0^s
856|Foreman Pants|Rw|s||||R^8503^Gibblewilt^0^s
85j|Quillshooter|dw|||||d^129^Withered Warrior^0.02^0^k~d^129^Withered Reaver^0.02^0^k
85m|Manslayer|dw|||||d^129^Withered Warrior^0.02^0^k~d^129^Withered Reaver^0.02^0^k
85n|Ebony Boneclub|dw|s||||m^7341^Skeletal Frostweaver^0^s~d^129^Withered Warrior^0.02^0^k
85o|Freezing Shard|dw|s||||d^129^^0^0^s~m^7351^Tomb Reaver^0^s
85p|Boneslasher|dw|||||d^129^Withered Warrior^0.02^0^k~d^129^Withered Reaver^0.02^0^k
85q|Corpseshroud|dw|||||d^129^Withered Warrior^0.02^0^k~d^129^Withered Reaver^0.02^0^k
85u|Thoughtcast Boots|dw|||||d^129^Withered Warrior^0.02^0^k~d^129^Withered Reaver^0.02^0^k
85x|Death's Head Vestment|dw|||||d^129^Withered Warrior^0.02^0^k~d^129^Withered Reaver^0.02^0^k
85y|Briar Tredders|dw|s||||d^129^^0^0^s~m^7335^Death's Head Geomancer^0.02^k
85z|Quillward Harness|dw|s||||m^7352^Frozen Soul^0^s~d^129^Withered Warrior^0.02^0^k
860|Stormgale Fists|dw|s||||d^129^^0^0^s~m^7335^Death's Head Geomancer^0.02^k
873|Winter's Bite|dw|||||d^109^Shade of Eranikus^0.02^0^k~d^109^Jammal'an the Prophet^0.02^0^k
874|Stinging Bow|dw|s||||m^5283^Nightmare Wanderer^0^s~m^5722^Hazzas^0^s
875|Stealthblade|dw|||||d^109^Shade of Eranikus^0.02^0^k~d^109^Jammal'an the Prophet^0.02^0^k
877|Bludgeon of the Grinning Dog|dw|||||d^109^Shade of Eranikus^0.02^0^k~d^109^Jammal'an the Prophet^0.02^0^k
879|Mistwalker Boots|dw|s||||m^5259^Atal'ai Witch Doctor^0^s~d^109^Shade of Eranikus^0.02^0^k
87a|Soulcatcher Halo|dw|||||d^109^Shade of Eranikus^0.02^0^k~d^109^Jammal'an the Prophet^0.02^0^k
87b|Murkwater Gauntlets|dw|||||d^109^Shade of Eranikus^0.02^0^k~d^109^Jammal'an the Prophet^0.02^0^k
87c|Slimescale Bracers|dw|s||||m^5277^Nightmare Scalebane^0^s~m^8497^Nightmare Suppressor^0^s
87d|Silvershell Leggings|dw|||||d^109^Shade of Eranikus^0.02^0^k~d^109^Jammal'an the Prophet^0.02^0^k
87e|Mindseye Circle|dw|||||d^109^Shade of Eranikus^0.02^0^k~d^109^Jammal'an the Prophet^0.02^0^k
87f|Painted Chain Leggings|q|s|h|||q^3376^Break Sharptusk!^3^h^s^1412^44.3^77.2^k
87g|Nomadic Gloves|q||h|6171||q^3376^Break Sharptusk!^3^h^s^1412^44.3^77.2^k
87h|Brewer's Gloves|q|s|h|||q^1358^Sample for Helbrim^10^h^s^1458^50^68.3^k
87i|Long Draping Cape|q||h|5610||q^1358^Sample for Helbrim^10^h^s^1458^50^68.3^k
87w|Will of the Mountain Giant|q|s|h|||q^3129^Weapons of Spirit^45^h^s^1444^74.4^43.4^k
87x|Trailblazer Boots|q|s|h|||q^3514^Horde Presence^24^h^s
87y|Jutebraid Gloves|q|s|h|||q^3514^Horde Presence^24^h^s
87z|Sedgeweed Britches|q|s|a|||q^3522^Iverron's Antidote^2^a^s^1438^60.9^42^k
880|Barkmail Vest|q|s|a|3273||q^3522^Iverron's Antidote^2^a^s^1438^60.9^42^k
881|Talbar Mantle|q|s||||q^3369^In Nightmares^20^h^s^1413^48.2^32.8^k~q^3370^In Nightmares^20^a^s^1413^48.2^32.8^k
882|Quagmire Galoshes|q|s||||q^3369^In Nightmares^20^h^s^1413^48.2^32.8^k~q^3370^In Nightmares^20^a^s^1413^48.2^32.8^k
883|Shard of the Splithooves|q|s||||q^2701^Heroes of Old^52^^s^1435^33.5^66^k
88u|Aegis of Battle|q|s|h|||q^2938^Venom to the Undercity^50^h^s
894|Enchanted Azsharite Felbane Sword|q|||||q^3625^Enchanted Azsharite Fel Weaponry^53^^k^1434^50.6^20.5^k
895|Enchanted Azsharite Felbane Dagger|q|||||q^3625^Enchanted Azsharite Fel Weaponry^53^^k^1434^50.6^20.5^k
896|Enchanted Azsharite Felbane Staff|q|||||q^3625^Enchanted Azsharite Fel Weaponry^53^^k^1434^50.6^20.5^k
898|Encarmine Boots|q|s|h|||q^1172^The Brood of Onyxia^40^h^s^1445^37.1^33^k
899|Boots of Zua'tec|q|s|h|||q^1172^The Brood of Onyxia^40^h^s^1445^37.1^33^k
89a|Enormous Ogre Boots|q|s|h|||q^1166^Overlord Mok'Morokk's Concern^38^h^s^1445^36.3^31.4^k
89b|Fiendish Skiv|q|s|h|||q^1173^Challenge Overlord Mok'Morokk^40^h^s^1445^36.3^31.4^k
89c|Chillnail Splinter|q|s|h|||q^1173^Challenge Overlord Mok'Morokk^40^h^s^1445^36.3^31.4^k
89d|Firwillow Wristbands|q|s|a|||q^2972^Doling Justice^42^a^s^1444^65.9^45.6^k
89e|Nightscale Girdle|q|s|a|||q^2972^Doling Justice^42^a^s^1444^65.9^45.6^k
89f|Steelsmith Greaves|q|s|a|||q^3461^Return to Tymor^47^a^s^1447^77.8^91.4^k
89g|Skullspell Orb|q|s|a|||q^3461^Return to Tymor^47^a^s^1447^77.8^91.4^k
89h|Pyrestone Orb|q|s|h|||q^91531^Quest 91531^50^h^s^1447^22.3^51.5^k~q^3507^Betrayed^51^h^s^1447^22.3^51.5^k
89i|Dragonclaw Ring|Qd|s||||q^3525^Extinguishing the Idol^32^^s~d^129^Plaguemaw the Rotting^11.11^0^s
89j|Dragon's Blood Necklace|Q|s|h|||q^1048^Into The Scarlet Monastery^37^h^s^1458^56.3^92.5^k
8ab|Ring of Fortitude|q|s|a|11869||q^3566^Rise, Obsidion!^47^a^s^1427^41.2^25.7^k
8ac|Centurion Legplates|q|s|a|||q^3566^Rise, Obsidion!^47^a^s^1427^41.2^25.7^k
8ad|Lordrec Helmet|q|s|a|||q^3566^Rise, Obsidion!^47^a^s^1427^41.2^25.7^k
8ae|Dragonflight Leggings|q|s||||q^3463^Set Them Ablaze!^47^^s^1427^39.1^39.1^k
8ag|Axe of the Ebon Drake|q|s||||q^3463^Set Them Ablaze!^47^^s^1427^39.1^39.1^k
8ah|Kaylari Shoulders|q|s|a|||q^3378^Prayer to Elune^45^a^s^1427^29.6^26.4^k
8ai|Runesteel Vambraces|q|s|a|||q^3378^Prayer to Elune^45^a^s^1427^29.6^26.4^k
8aj|Teacher's Sash|q|s|a|||q^1364^Mazen's Behest^37^a^s^1453^51.3^74^k
8ak|Wanderlust Boots|q|s|a|||q^1364^Mazen's Behest^37^a^s^1453^51.3^74^k
8al|Avenguard Helm|Q|s||||q^3528^The God Hakkar^48^^s^1446^66.9^22.4^k
8am|Lifeforce Dirk|Q|s||||q^3528^The God Hakkar^48^^s^1446^66.9^22.4^k
8an|Gemburst Circlet|Q|s||||q^3528^The God Hakkar^48^^s^1446^66.9^22.4^k
8au|X'caliboar|d|s||||d^129^Ragglesnout^0^0^s
8aw|Swine Fists|d|s||||d^129^Plaguemaw the Rotting^22.22^0^s
8ax|Coldrage Dagger|d|s||||d^129^Amnennar the Coldbringer^10^0^s
8ay|Robes of the Lich|d|s||||d^129^Amnennar the Coldbringer^60^0^s
8az|Icemetal Barbute|d|s||||d^129^Amnennar the Coldbringer^30^0^s
8b0|Deathchill Armor|d|s||||d^129^Amnennar the Coldbringer^10^0^s
8b1|Bonefingers|d|s||||d^129^Amnennar the Coldbringer^30^0^s
8b2|Plaguerot Sprig|d|s||||d^129^Plaguemaw the Rotting^44.44^0^s
8b3|Savage Boar's Guard|d|s||||d^129^Ragglesnout^50^0^s
8b4|Boar Champion's Belt|d|s||||d^129^Ragglesnout^50^0^s
8b5|Glowing Eye of Mordresh|d|s||||d^129^Mordresh Fire Eye^40^0^s
8b6|Mordresh's Lifeless Skull|d|s||||d^129^Mordresh Fire Eye^60^0^s
8b7|Deathmage Sash|d|s||||d^129^Mordresh Fire Eye^0^0^s
8b8|Glutton's Cleaver|d|s||||d^129^Glutton^20^0^s
8ba|Fleshhide Shoulders|d|s||||d^129^Glutton^10^0^s
8bb|Carapace of Tuten'kash|d|s||||d^129^Tuten'kash^22.22^0^s
8bc|Silky Spider Cape|d|s||||d^129^Tuten'kash^44.44^0^s
8bg|Mark of Hakkar|dx|s||||d^109^Atal'alarion^14.29^0^s~d^109^Avatar of Hakkar^14.29^0^s
8bh|Hakkari Breastplate|dx|s||||d^109^Atal'alarion^14.29^0^s~d^109^Avatar of Hakkar^14.29^0^s
8bi|Hakkari Shroud|dx|s||||d^109^Atal'alarion^14.29^0^s~d^109^Avatar of Hakkar^14.29^0^s
8bj|Atal'ai Spaulders|w|s||||m^5717^Mijan^4^s~m^5713^Gasher^4^s
8bx|Firebreather|d|s||||d^109^Weaver^50^0^s~d^109^Hazzas^0^0^s
8by|Atal'alarion's Tusk Ring|d|s||||d^109^Atal'alarion^42.86^0^s
8bz|Headspike|d|s||||d^109^Atal'alarion^28.57^0^s
8c1|Slitherscale Boots|d|s||||d^109^^0^0^s
8c2|Wingveil Cloak|d|s||||d^109^^0^0^s
8c4|Fist of the Damned|d|s||||d^109^Jammal'an the Prophet^42.86^0^s
8c5|Eater of the Dead|d|s||||d^109^Jammal'an the Prophet^28.57^0^s
8c6|Vestments of the Atal'ai Prophet|d|s||||d^109^Jammal'an the Prophet^14.29^0^s
8c7|Kilt of the Atal'ai Prophet|d|s||||d^109^Jammal'an the Prophet^42.86^0^s
8c8|Gloves of the Atal'ai Prophet|d|s||||d^109^Jammal'an the Prophet^42.86^0^s
8ck|Jackseed Belt|q|s|h|||q^3301^Mura Runetotem^10^h^s^1413^52.2^31.9^k
8cl|Sower's Cloak|q||h|1270||q^3301^Mura Runetotem^10^h^s^1413^52.2^31.9^k
8cn|Vanquisher's Sword|Q|s||||q^3341^Bring the End^37^h^s^1458^74^32.9^k~q^3636^Bring the Light^39^a^s^1453^50.3^45.6^k
8co|Amberglow Talisman|Q|s||||q^3341^Bring the End^37^h^s^1458^74^32.9^k~q^3636^Bring the Light^39^a^s^1453^50.3^45.6^k
8cq|Staff of Lore|q|s||||q^3161^Gahz'ridian^43^^s^1446^52.7^45.9^k
8ct|Dragon's Eye|d|s||||d^109^Shade of Eranikus^33.33^0^s
8cx|Horns of Eranikus|d|s||||d^109^Shade of Eranikus^0^0^s
8cz|Crest of Supremacy|d|s||||d^109^Shade of Eranikus^55.56^0^s
8d0|Rod of Corrosion|d|s||||d^109^Shade of Eranikus^22.22^0^s
8d1|Tooth of Eranikus|d|s||||d^109^Shade of Eranikus^11.11^0^s
8d2|Might of Hakkar|dw|s||||d^109^Avatar of Hakkar^14.29^0^s~m^8440^Shade of Hakkar^0^s
8d6|Windscale Sarong|dw|s||||d^109^Avatar of Hakkar^71.43^0^s~m^8440^Shade of Hakkar^0^s
8d7|Featherskin Cape|dw|s||||d^109^Avatar of Hakkar^14.29^0^s~m^8440^Shade of Hakkar^0^s
8d8|Spire of Hakkar|dw|s||||d^109^Avatar of Hakkar^57.14^0^s~m^8440^Shade of Hakkar^0^s
8d9|Warrior's Embrace|dw|s||||d^109^Avatar of Hakkar^28.57^0^s~m^8440^Shade of Hakkar^0^s
8da|Bloodshot Greaves|dw|s||||d^109^Avatar of Hakkar^14.29^0^s~m^8440^Shade of Hakkar^0^s
8db|Dragon's Call|d|s||||d^109^Shade of Eranikus^0^0^s
8fb|Apothecary Gloves|Qq|s|h|||q^862^Dig Rat Stew^18^h^s^1413^55.3^31.8^k~q^962^Serpentbloom^14^h^s^1456^23^21^k
8jy|Jang'thraze the Protector|d|sU||||d^209^Chief Ukorz Sandscalp^5.26^0^s
8kw|Belgrom's Hammer|q|s|h|||q^91531^Quest 91531^50^h^s^1447^22.3^51.5^k~q^3507^Betrayed^51^h^s^1447^22.3^51.5^k
8kx|Darkwater Talwar|d|s||||d^48^Lady Sarevess^32^0^s
8kz|Rainstrider Leggings|Q|s||||q^1446^Jammal'an the Prophet^48^^s^1425^33.7^75.2^k
8l0|Helm of Exile|Q|s||||q^1446^Jammal'an the Prophet^48^^s^1425^33.7^75.2^k
8mr|Stemleaf Bracers|q|s|a|6060||q^456^The Balance of Nature^1^a^s^1438^58.7^44.3^k
8mt|Woodland Robes|q|s|a|||q^917^Webwood Egg^1^a^s^1438^57.8^41.7^k
8mu|Viny Gloves|q|s|a|||q^459^The Woodland Protector^1^a^s^1438^57.8^45.1^k
8mv|Farmer's Boots|q|s|a|||q^88^Princess Must Die!^6^a^s^1429^34.6^84.5^k
8mw|Outfitter Gloves|q|s|a|||q^21^Skirmish at Echo Ridge^1^a^s^1429^48.9^41.6^k
8mx|Blazewind Breastplate|q|s||||q^717^Tremors of the Earth^45^a^s^1418^61.9^54.3^k~q^793^Broken Alliances^45^h^s^1418^2.9^45.8^k
8mz|Warforged Chestplate|q|s||||q^717^Tremors of the Earth^45^a^s^1418^61.9^54.3^k~q^793^Broken Alliances^45^h^s^1418^2.9^45.8^k
8n0|Mindburst Medallion|q|s||||q^717^Tremors of the Earth^45^a^s^1418^61.9^54.3^k~q^793^Broken Alliances^45^h^s^1418^2.9^45.8^k
8nx|Brightscale Girdle|q|s|a|||q^1031^The Branch of Cenarius^27^a^s^1440^78.3^44.9^k
8ou|Orb of Lorica|Q|s|a|||q^1053^In the Name of the Light^35^a^s^1424^51.4^58.5^k
8ov|Nether Force Wand|q|s||||q^1952^Mage's Wand^35^^s^1445^46^57.1^k
8ox|Cragwood Maul|q|s|h|||q^1383^Nothing But The Truth^37^h^s^1431^87.5^35.4^k
8pj|Lesser Magic Wand|c|s||||c^Enchanting^10^14293^f
8pk|Greater Magic Wand|c|s||||c^Enchanting^70^14807^f
8pl|Lesser Mystic Wand|c|||||c^Enchanting^155^14809^f
8py|Uther's Strength|rwx|||||d^249^Onyxia^2.52^1^k~m^15740^Colossus of Zora^10^k
8pz|Fine Shortbow|v|s||||V^14846^3184^^s
8q0|Fine Longbow|v|s||||V^3534^4861^^s
8q1|Dense Shortbow|v|s||||V^14846^25814^^s
8q2|Sturdy Recurve|v|s||||V^14846^19467^^s
8q3|Massive Longbow|v|s||||V^5122^67952^^s
8q4|Sylvan Shortbow|v|s||||V^14846^78828^^s
8q6|Flameseer Mantle|d|s||||d^70^Galgann Firehammer^33.33^0^s
8q7|Emberscale Cape|d|s||||d^70^Galgann Firehammer^27.78^0^s
8ul|Bloodband Bracers|q|s||||q^614^The Captain's Chest^46^a^s~q^8551^The Captain's Chest^42^^s^1434^26.7^73.6^k
8vi|Loreskin Shoulders|q|s|h|||q^864^Return to Apothecary Zinge^41^h^s^1446^52.4^28.5^k
8yb|Vilerend Slicer|w|||||w^0^0^k
8yc|Dark Iron Plate|c|||||c^Blacksmithing^260^15296^f
8yd|Dark Iron Shoulders|c|||||c^Blacksmithing^255^15295^f
8yf|Dark Iron Sunderer|c|||||c^Blacksmithing^250^15294^f
8yg|Dark Iron Pulverizer|c|||||c^Blacksmithing^240^15292^f
8yv|Spritecaster Cape|d|s||||d^230^Houndmaster Grebmar^14.29^0^s
8yw|Kentic Amice|d|s||||d^230^High Interrogator Gerstahn^11.11^0^s
8yx|Enthralled Sphere|d|s||||d^230^High Interrogator Gerstahn^0^0^s
8yy|Blackveil Cape|d|s||||d^230^High Interrogator Gerstahn^55.56^0^s
8yz|Fleetfoot Greaves|d|s||||d^230^Houndmaster Grebmar^28.57^0^s
8z0|Houndmaster's Bow|d|s||||d^230^Houndmaster Grebmar^28.57^0^s
8z1|Houndmaster's Rifle|d|s||||d^230^Houndmaster Grebmar^28.57^0^s
8z3|Stoneshell Guard|d|s||||d^230^Lord Roccor^11.11^0^s
8z4|Earthslag Shoulders|d|s||||d^230^Lord Roccor^22.22^0^s
8z5|Spiderfang Carapace|dw|s||||d^230^Ring of Law^16.67^0^s~m^9032^Hedrum the Creeper^35^s
8z6|Silkweb Gloves|w|s||||m^9032^Hedrum the Creeper^35^s
8z7|Hookfang Shanker|w|s||||m^9032^Hedrum the Creeper^15^s
8zy|Ban'thok Sash|w|s||||m^9030^Ok'thor the Breaker^35^s
901|Ogreseer Fists|w|s||||m^9030^Ok'thor the Breaker^35^s
905|Naglering|d|s||||d^230^Golem Lord Argelmach^30^0^s
90b|Shadefiend Boots|w|s||||m^9031^Anub'shiah^42.5^s
90d|Graverot Cape|w|s||||m^9031^Anub'shiah^42.5^s
90e|Carapace of Anub'shiah|w|s||||m^9031^Anub'shiah^15^s
90f|Rubicund Armguards|w|s||||m^9029^Eviscerator^35^s
90k|Ironfoe|d|||||d^230^Emperor Dagran Thaurissan^1^0^k
90l|Splinthide Shoulders|w|s||||m^9029^Eviscerator^35^s
90m|Girdle of Beastial Fury|w|s||||m^9029^Eviscerator^15^s
912|Grizzle's Skinner|w|sU||||m^9028^Grizzle^35^s
913|Stonewall Girdle|dw|s||||d^230^Ring of Law^16.67^0^s~m^9028^Grizzle^35^s
91m|Dregmetal Spaulders|w|s||||m^9028^Grizzle^15^s
91q|Savage Gladiator Chain|w|||||m^9027^Gorosh the Dervish^15^k
91s|Savage Gladiator Leggings|w|s||||m^9030^Ok'thor the Breaker^15^s
91t|Savage Gladiator Helm|w|s||||m^9032^Hedrum the Creeper^15^s
91u|Savage Gladiator Grips|dw|s||||d^230^Ring of Law^16.67^0^s~m^9029^Eviscerator^15^s
91v|Savage Gladiator Greaves|dw|s||||d^230^Ring of Law^16.67^0^s~m^9031^Anub'shiah^15^s
91z|Ragefury Eyepatch|d|s||||d^230^Hurley Blackbreath^10^0^s
928|Bloodfist|d|s||||d^230^Phalanx^40^0^s
929|Fists of Phalanx|d|s||||d^230^Phalanx^20^0^s
92a|Golem Skull Helm|d|s||||d^230^Magmus^11.11^0^s
92b|Flamestrider Robes|d|s||||d^230^Pyromancer Loregrain^27.27^0^s
92c|Pyric Caduceus|d|s||||d^230^Pyromancer Loregrain^36.36^0^s
92d|Searingscale Leggings|d|s||||d^230^Pyromancer Loregrain^36.36^0^s
92e|Kindling Stave|d|s||||d^230^Pyromancer Loregrain^0^0^s
92j|Verek's Collar|d|s||||d^230^Warder Stilgiss^44.44^0^s
93a|Boreal Mantle|d|s||||d^230^Warder Stilgiss^22.22^0^s
93b|Chillsteel Girdle|d|s||||d^230^Warder Stilgiss^22.22^0^s
93c|Arbiter's Blade|d|s||||d^230^Warder Stilgiss^11.11^0^s
93d|Rock Golem Bulwark|d|s||||d^230^Ambassador Flamelash^11.11^0^s
93e|Stone of the Earth|d|s||||d^230^^0^0^s
93f|Shalehusk Boots|d|s||||d^230^Ambassador Flamelash^11.11^0^s
93u|Lavacrest Leggings|d|s||||d^230^Bael'Gar^33.33^0^s
93v|Force of Magma|d|s||||d^230^Bael'Gar^11.11^0^s
93x|Rubidium Hammer|d|s||||d^230^Bael'Gar^22.22^0^s
93z|Sash of the Burning Heart|d|s||||d^230^Bael'Gar^33.33^0^s
941|Flame Wrath|d|s||||d^230^Ambassador Flamelash^11.11^0^s
942|Force of Will|d|s||||d^230^General Angerforge^20^0^s
944|Cape of the Fire Salamander|d|s||||d^230^Ambassador Flamelash^22.22^0^s
946|Molten Fists|d|s||||d^230^Ambassador Flamelash^44.44^0^s
947|Hand of Justice|d|s||||d^230^Emperor Dagran Thaurissan^25^0^s
948|Angerforge's Battle Axe|d|s||||d^230^General Angerforge^20^0^s
949|Lord General's Sword|d|s||||d^230^General Angerforge^10^0^s
94b|Second Wind|d|s||||d^230^Golem Lord Argelmach^30^0^s
94c|Royal Decorated Armor|d|s||||d^230^General Angerforge^30^0^s
94d|Warstrife Leggings|d|s||||d^230^General Angerforge^20^0^s
94e|Omnicast Boots|d|s||||d^230^Golem Lord Argelmach^20^0^s
94f|Luminary Kilt|d|s||||d^230^Golem Lord Argelmach^20^0^s
94g|Cyclopean Band|w|s||||m^9030^Ok'thor the Breaker^15^s
94o|Burst of Knowledge|d|s||||d^230^Ambassador Flamelash^22.22^0^s
94v|Chief Architect's Monocle|d|s||||d^230^Fineous Darkvire^11.11^0^s
94x|Senior Designer's Pantaloons|d|s||||d^230^Fineous Darkvire^44.44^0^s
94y|Lead Surveyor's Mantle|d|s||||d^230^Fineous Darkvire^11.11^0^s
953|Battered Cloak|q||h|3070||q^364^The Mindless Ones^1^h^s
954|Flax Belt|q|s|h|||q^3902^Scavenging Deathknell^2^h^s^1420^31.7^65.6^k
955|Rustmetal Bracers|q|s|h|||q^3902^Scavenging Deathknell^2^h^s^1420^31.7^65.6^k
956|Short Duskbat Cape|q||h|6185||q^3902^Scavenging Deathknell^2^h^s^1420^31.7^65.6^k
957|Scavenger Tunic|q||h|60||q^3901^Rattling the Rattlecages^1^h^s^1420^30.9^66.2^k
958|Roamer's Leggings|q|s|h|||q^3901^Rattling the Rattlecages^1^h^s^1420^30.9^66.2^k
959|Rambling Boots|q|s|h|||q^3281^Stolen Silver^13^h^s^1413^51.9^30.3^k
95a|Samophlange Screwdriver|q|s|h|||q^3924^Samophlange Manual^14^h^s^1454^76.3^24.5^k
95b|Tork Wrench|q|s|h|||q^3924^Samophlange Manual^14^h^s^1454^76.3^24.5^k
95c|Ceremonial Elven Blade|q|s|a|||q^4266^A Hero's Welcome^41^a^s^1444^31.9^45.2^k
95d|Sanctimonial Rod|q|s|a|||q^4266^A Hero's Welcome^41^a^s^1444^31.9^45.2^k
95e|Battlehard Cape|q|s|h|||q^2976^A Grim Discovery^40^h^s^1444^76^42.8^k
95f|Jademoon Orb|q|s|h|||q^2976^A Grim Discovery^40^h^s^1444^76^42.8^k
95g|Charged Lightning Rod|q|s||||q^4450^Ledger from Tanaris^43^^s^1427^65.5^62.2^k
95h|Girdle of Reprisal|q|s||||q^4450^Ledger from Tanaris^43^^s^1427^65.5^62.2^k
95i|White Bone Band|q|s|h|||q^4300^Bone-Bladed Weapons^48^h^s^1454^55.6^34.1^k
95j|White Bone Shredder|q|s|h|||q^4300^Bone-Bladed Weapons^48^h^s^1454^55.6^34.1^k
95k|White Bone Spear|q|s|h|||q^4300^Bone-Bladed Weapons^48^h^s^1454^55.6^34.1^k
95l|Rancor Boots|Q|s||||q^4136^Ribbly Screwspigot^48^^s^1428^66^22^k
95m|Nagmara's Whipping Belt|Q|s||||q^4201^The Love Potion^50^^s
95n|Maddening Gauntlets|q|s|a|||q^3825^Ogre Head On A Stick = Party^48^a^s^1428^84.6^68.6^k
95p|Sha'ni's Ring|q||h|10739||q^3822^Krom'Grul^48^h^s^1428^80^45.4^k
95q|Oblivion Orb|q|s||||q^4510^Calm Before the Storm^50^a^s^1457^42^85.7^k~q^4511^Calm Before the Storm^50^h^s^1454^56.5^46.3^k
95r|Snarkshaw Spaulders|q|s||||q^4510^Calm Before the Storm^50^a^s^1457^42^85.7^k~q^4511^Calm Before the Storm^50^h^s^1454^56.5^46.3^k
95s|Eschewal Greaves|q|s||||q^4510^Calm Before the Storm^50^a^s^1457^42^85.7^k~q^4511^Calm Before the Storm^50^h^s^1454^56.5^46.3^k
95u|Clouddrift Mantle|q|s|a|||q^4261^Ancient Spirit^51^a^s^1448^49.6^29.6^k
95w|Plainstalker Tunic|q|s||||q^4292^The Bait for Lar'korwi^51^^s^1449^71.6^76^k
962|Outrider Leggings|q|s||||q^4292^The Bait for Lar'korwi^51^^s^1449^71.6^76^k
964|Moonlit Amice|q|s|a|||q^1440^Return to Vahlarriel^30^a^s^1443^54.9^26.2^k
968|Quintis' Research Gloves|q|s|a|||q^3791^The Mystery of Morrowgrain^47^a^s
969|Bark Iron Pauldrons|q|s|a|||q^3791^The Mystery of Morrowgrain^47^a^s
96m|Linken's Sword of Mastery|q|s||||q^3962^It's Dangerous to Go Alone^51^^s
96o|Spirit of Aquementas|q|s||||q^3962^It's Dangerous to Go Alone^51^^s
96q|Beastsmasher|q|s||||q^4301^The Mighty U'cha^50^^s^1449^71.6^76^k
96r|Beastslayer|q|s||||q^4301^The Mighty U'cha^50^^s^1449^71.6^76^k
96s|Archaeologist's Quarry Boots|q|s||||q^3882^Roll the Bones^49^^s^1449^43.5^7.5^k
96t|Excavator's Utility Belt|q|s||||q^3882^Roll the Bones^49^^s^1449^43.5^7.5^k
96u|Bejeweled Legguards|q|s||||q^4491^A Little Help From My Friends^50^^s^1449^51.9^49.9^k
96v|Treetop Leggings|q|s||||q^4491^A Little Help From My Friends^50^^s^1449^51.9^49.9^k
96x|Clayridge Helm|q|s||||q^4491^A Little Help From My Friends^50^^s^1449^51.9^49.9^k
96z|Shizzle's Drizzle Blocker|q|s||||q^4503^Shizzle's Flyer^49^^s^1449^44.3^11.5^k
970|Shizzle's Muzzle|q|s||||q^4503^Shizzle's Flyer^49^^s^1449^44.3^11.5^k
971|Shizzle's Nozzle Wiper|q|s||||q^4503^Shizzle's Flyer^49^^s^1449^44.3^11.5^k
972|Grotslab Gloves|q|s||||q^4501^Beware of Pterrordax^50^^s^1449^43.6^8.4^k
973|Cragplate Greaves|q|s||||q^4501^Beware of Pterrordax^50^^s^1449^43.6^8.4^k
974|Wraith Scythe|dw|s||||d^230^The Seven^44.44^0^s
975|Impervious Giant|dw|s||||d^230^The Seven^11.11^0^s
976|Blood-Etched Blade|dw|s||||d^230^The Seven^33.33^0^s
977|The Hammer of Grace|dw|s||||d^230^^0^0^s
978|Robes of the Royal Crown|d|s||||d^230^Emperor Dagran Thaurissan^12.5^0^s
979|Ghostshroud|dw|s||||d^230^The Seven^11.11^0^s
97a|Deathdealer Breastplate|dw|s||||d^230^The Seven^11.11^0^s
97b|Legplates of the Eternal Guardian|dw|s||||d^230^The Seven^44.44^0^s
97c|Thaurissan's Royal Scepter|d|s||||d^230^Emperor Dagran Thaurissan^12.5^0^s
97d|Haunting Specter Leggings|dw|s||||d^230^The Seven^44.44^0^s
97e|The Emperor's New Cape|d|s||||d^230^Emperor Dagran Thaurissan^12.5^0^s
97f|Dreadforge Retaliator|d|s||||d^230^Emperor Dagran Thaurissan^62.5^0^s
97g|Guiding Stave of Wisdom|d|s||||d^230^Emperor Dagran Thaurissan^25^0^s
97h|Imperial Jewel|d|s||||d^230^Emperor Dagran Thaurissan^0^0^s
97j|Magmus Stone|d|s||||d^230^Magmus^11.11^0^s
97k|Relic Hunter Belt|q|s|a|||q^741^The Absent Minded Prospector^15^a^s^1439^37.5^41.8^k
98a|Manacle Cuffs|Q|s||||q^4201^The Love Potion^50^^s
98b|Penance Spaulders|Q|s||||q^4136^Ribbly Screwspigot^48^^s^1428^66^22^k
98c|Swiftstrike Cudgel|Q|s||||q^4126^Hurley Blackbreath^50^a^s^1426^46.8^52.4^k~q^4134^Lost Thunderbrew Recipe^50^h^s^1418^3^47.7^k
99c|Limb Cleaver|Q|s||||q^4126^Hurley Blackbreath^50^a^s^1426^46.8^52.4^k~q^4134^Lost Thunderbrew Recipe^50^h^s^1418^3^47.7^k
99u|Conservator Helm|Q|s|a|||q^4242^Abandoned Hope^49^a^s
99x|Shieldplate Sabatons|Q|s|a|||q^4242^Abandoned Hope^49^a^s
9ae|Lagrave's Seal|Q|s|h|||q^7201^The Last Element^49^h^s^1418^3^47.7^k
9ah|Windshear Leggings|Q|s|a|||q^4242^Abandoned Hope^49^a^s
9ap|Splintsteel Armor|Q|s||||q^4136^Ribbly Screwspigot^48^^s^1428^66^22^k
9ar|Brazen Gauntlets|q|s|a|||q^4513^A Little Slime Goes a Long Way^49^a^s^1455^75.6^22.9^k
9as|Ring of the Moon|dwx|s||||d^33^^0^0^s~m^3840^Druid of the Fang^0^s
9at|Volcanic Rock Ring|dwx|s||||d^36^Cookie^4.88^0^s~d^43^Lord Serpentis^0^0^s
9au|Demon Band|dwx|s||||d^34^Targorr the Dread^3.03^0^s~m^1042^Red Whelp^0^s
9av|Stardust Band|dwx|s||||m^2505^Saltwater Snapjaw^0^s~m^5431^Surf Glider^0^s
9aw|Ring of the Heavens|dwx|s||||m^7458^Ice Thistle Yeti^0^s~m^8600^Plaguebat^0^s
9ax|Dragonscale Band|dwx|s||||d^329^Ramstein the Gorger^7.69^0^s~d^229^The Beast^5.56^0^s
9ay|Demonic Bone Ring|drwx|||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
9az|Conqueror's Medallion|Q|s|h|||q^4132^Operation: Death to Angerforge^53^h^s^1418^5.8^47.5^k
9b1|Blade of Reckoning|Q|s|a|||q^4322^Jail Break!^53^a^s
9b2|Skilled Fighting Blade|Q|s|a|||q^4322^Jail Break!^53^a^s
9b6|Shaleskin Cape|Q|s||||q^4024^A Taste of Flame^53^^s^1428^95^31.6^k
9bm|Wyrmhide Spaulders|Q|s||||q^4024^A Taste of Flame^53^^s^1428^95^31.6^k
9bn|Valconian Sash|Q|s||||q^4024^A Taste of Flame^53^^s^1428^95^31.6^k
9c6|Ring of the Aristocrat|q|s|a|||q^3701^The Smoldering Ruins of Thaurissan^50^a^s^1455^38.6^55.4^k
9c7|Star of Mystaria|dw|s||||d^329^^0^0^s~m^10812^Grand Crusader Dathrohan^0^s
9cc|Basaltscale Armor|Q|s|h|||q^4063^The Rise of the Machines^53^h^s^1418^25.9^45^k
9cd|Azure Moon Amice|Q|s|h|||q^4063^The Rise of the Machines^53^h^s^1418^25.9^45^k
9ce|Raincaster Drape|Q|s|h|||q^4063^The Rise of the Machines^53^h^s^1418^25.9^45^k
9cf|Lavaplate Gauntlets|Q|s|h|||q^4063^The Rise of the Machines^53^h^s^1418^25.9^45^k
9cg|Crypt Demon Bracers|Q|s||||q^3907^Disharmony of Fire^51^h^s^1418^3.4^48.2^k~q^4263^Incendius!^51^a^s^1428^85.4^69.9^k
9ch|Sunborne Cape|Q|s||||q^3907^Disharmony of Fire^51^h^s^1418^3.4^48.2^k~q^4263^Incendius!^51^a^s^1428^85.4^69.9^k
9ci|Nightfall Gloves|Q|s||||q^3907^Disharmony of Fire^51^h^s^1418^3.4^48.2^k~q^4263^Incendius!^51^a^s^1428^85.4^69.9^k
9cj|Stalwart Clutch|Q|s||||q^3907^Disharmony of Fire^51^h^s^1418^3.4^48.2^k~q^4263^Incendius!^51^a^s^1428^85.4^69.9^k
9g3|Smoldering Claw|d|s||||d^109^Hazzas^0^0^s~d^109^Morphaz^0^0^s
9g7|Broad Bladed Knife|v|s||||V^225^28372^^s
9g8|Daring Dirk|v|s||||V^14846^32029^^s
9g9|Merciless Axe|v|s||||V^4232^30195^^s
9ga|Midnight Axe|v|sr||||V^2483^40341^^s
9gb|Big Stick|v|s||||V^14846^53896^^s
9gc|Staff of Protection|v|s||||V^2482^63095^^s
9gd|Brilliant Red Cloak|v|s||||V^11874^17728^^s
9ge|Well Oiled Cloak|v|s||||V^12023^22416^^s
9gf|Pale Leggings|v|s|h|||V^3315^34987^h^s
9gg|Cindercloth Leggings|v|s||||V^3316^43828^^s
9gh|Heavy Notched Belt|v|s||||V^2845^19429^^s
9gj|Glinting Steel Dagger|c|||||c^Blacksmithing^180^15972^f
9gk|Searing Golden Blade|c|||||c^Blacksmithing^165^15973^f
9hj|Leggings of the People's Militia|q|s|a|||q^153^Red Leather Bandanas^10^a^s^1436^54^52.9^k
9hk|Spark of the People's Militia|q|s|a|||q^14^The People's Militia^12^a^s^1436^56.3^47.6^k
9hn|Netted Gloves|q|s|h|||q^374^Proof of Demise^5^h^s^1420^60.9^52^k
9kl|Thorium Armor|c|||||c^Blacksmithing^225^16642^f
9km|Thorium Belt|c|||||c^Blacksmithing^225^16643^f
9ko|Thorium Bracers|c|s||||c^Blacksmithing^230^16644^f
9kq|Thorium Helm|c|||||c^Blacksmithing^255^16653^f
9ku|Thorium Leggings|c|||||c^Blacksmithing^275^16662^f
9l2|Imperial Plate Chest|c|||||c^Blacksmithing^275^16663^f
9l4|Imperial Plate Belt|c|||||c^Blacksmithing^240^16647^f
9l5|Imperial Plate Bracers|c|s||||c^Blacksmithing^245^16649^f
9l7|Imperial Plate Helm|c|||||c^Blacksmithing^270^16658^f
9l8|Imperial Plate Shoulders|c|||||c^Blacksmithing^240^16646^f
9l9|Imperial Plate Leggings|c|||||c^Blacksmithing^280^16730^f
9m6|Embrace of the Wind Serpent|d|||||d^109^Avatar of Hakkar^0.5^0^k
9m7|Drakefang Butcher|d|s||||d^109^Hazzas^0^0^s~d^109^Morphaz^0^0^s
9m8|Bloodfire Talons|d|s||||d^109^Morphaz^14.29^0^s~d^109^Weaver^0^0^s
9m9|Nightfall Drape|d|s||||d^109^Morphaz^14.29^0^s~d^109^Hazzas^0^0^s
9ma|Dawnspire Cord|d|s||||d^109^Hazzas^0^0^s~d^109^Morphaz^0^0^s
9md|Mutilator|Rd|s||||d^209^^0^0^s~R^10081^Dustwraith^0^s
9me|Sandstalker Ankleguards|d|s||||d^209^^0^0^s
9mf|Desertwalker Cane|d|s||||d^209^^0^0^s
9nu|Bingles' Flying Gloves|q|s|a|||q^2038^Bingles' Missing Supplies^12^a^s^1432^63.5^48^k
9nz|Ribsplitter|dw|s||||m^8891^Anvilrage Guardsman^0^s~d^230^Golem Lord Argelmach^0.02^0^k
9o0|The Judge's Gavel|dw|||||d^230^Golem Lord Argelmach^0.02^0^k~d^230^Bael'Gar^0.02^0^k
9o3|Searing Needle|dw|s||||m^8903^Anvilrage Captain^0^s~d^230^Golem Lord Argelmach^0.02^0^k
9o4|Spire of the Stoneshaper|dw|||||d^230^Golem Lord Argelmach^0.02^0^k~d^230^Bael'Gar^0.02^0^k
9o7|Doomforged Straightedge|dw|||||d^230^Golem Lord Argelmach^0.02^0^k~d^230^Bael'Gar^0.02^0^k
9oe|Funeral Pyre Vestment|dw|s||||m^8892^Anvilrage Footman^0^s~m^8908^Molten War Golem^0^s
9of|Songstone of Ironforge|Q|s|a|12545||q^4363^The Princess's Surprise^54^a^s
9og|Thrall's Resolve|Q|s|h|||q^4004^The Princess Saved?^55^h^s
9oh|Eye of Orgrimmar|Q||h|12543||q^4004^The Princess Saved?^55^h^s
9oi|Aristocratic Cuffs|dw|s||||m^8892^Anvilrage Footman^0^s~d^230^Golem Lord Argelmach^0.02^0^k
9oj|Mar Alom's Grip|dw|||||d^230^Golem Lord Argelmach^0.02^0^k~d^230^Bael'Gar^0.02^0^k
9ok|Magni's Will|Q|s|a|||q^4363^The Princess's Surprise^54^a^s
9ol|Braincage|dw|||||d^230^Golem Lord Argelmach^0.02^0^k~d^230^Bael'Gar^0.02^0^k
9om|Runed Golem Shackles|dw|s||||m^8895^Anvilrage Officer^0^s~d^230^Golem Lord Argelmach^0.02^0^k
9on|Stoneshield Cloak|dw|||||d^230^Golem Lord Argelmach^0.02^0^k~d^230^Bael'Gar^0.02^0^k
9oo|Blisterbane Wrap|dw|||||d^230^Golem Lord Argelmach^0.02^0^k~d^230^Bael'Gar^0.02^0^k
9op|Swiftwalker Boots|d|s||||d^230^Princess Moira Bronzebeard^0^0^s
9oq|Hands of the Exalted Herald|d|s||||d^230^Princess Moira Bronzebeard^0^0^s
9or|Battlechaser's Greaves|dw|||||d^230^Golem Lord Argelmach^0.02^0^k~d^230^Bael'Gar^0.02^0^k
9ot|Ebonsteel Spaulders|d|s||||d^230^Princess Moira Bronzebeard^0^0^s
9pk|Grand Marshal's Longsword|p||a|16345||p^14^a^f
9pn|Eye of Rend|d|s||||d^229^Warchief Rend Blackhand^11.11^0^s
9pp|Dustfeather Sash|dw|s||||d^229^^0^0^s~m^10264^Solakar Flamewreath^20^s
9pq|Felstriker|d|s||||d^229^Warchief Rend Blackhand^0^0^s
9ps|Blackblade of Shahram|d|s||||d^229^General Drakkisath^6.25^0^s
9q2|Draconian Deflector|d|s||||d^229^General Drakkisath^12.5^0^s
9q3|Nightbrace Tunic|dw|s||||d^229^^0^0^s~m^10264^Solakar Flamewreath^20^s
9q4|Starfire Tiara|d|s||||d^229^^0^0^s
9q5|Serpentine Skuller|d|s||||d^229^^0^0^s
9q6|Crystallized Girdle|w|s||||m^10264^Solakar Flamewreath^20^s
9q8|Butcher's Apron|d|s||||d^229^^0^0^s
9qc|Runic Plate Helm|c|||||c^Blacksmithing^280^16726^f
9qi|Enchanted Thorium Breastplate|c|||||c^Blacksmithing^300^16745^f
9qj|Enchanted Thorium Leggings|c|||||c^Blacksmithing^300^16744^f
9qk|Enchanted Thorium Helm|c|||||c^Blacksmithing^300^16742^f
9ql|Demonfork|d|s||||d^229^^0^0^s
9qo|Wildthorn Mail|c|||||c^Leatherworking^245^16650^f
9qq|Funeral Cuffs|d|s||||d^229^Shadow Hunter Vosh'gajin^12.5^0^s
9qs|Demon Forged Breastplate|c|||||c^Blacksmithing^260^16667^f
9qw|Storm Gauntlets|c|||||c^Leatherworking^270^16661^f
9qy|Chiselbrand Girdle|d|s||||d^229^^0^0^s
9r1|Backusarian Gauntlets|d|s||||d^229^^0^0^s
9rf|Blackcrow|d|s||||d^229^Shadow Hunter Vosh'gajin^37.5^0^s
9rh|Riphook|d|s||||d^229^Shadow Hunter Vosh'gajin^25^0^s
9t1|Pip's Skinner|d|s||||d^229^The Beast^5.56^0^s
9u8|Cap of the Scarlet Savant|u|||||
9uc|Leggings of Arcana|u|||||
9ud|Breastplate of Bloodthirst|u|||||
9uk|Thorium Greatsword|c|||||c^Blacksmithing^260^16960^f
9up|Bleakwood Hew|c|||||c^Blacksmithing^270^16965^f
9us|Inlaid Thorium Hammer|c|||||c^Blacksmithing^270^16967^f
9ut|Ornate Thorium Handaxe|c|||||c^Blacksmithing^250^16969^f
9uu|Dawn's Edge|c|||||c^Blacksmithing^250^16970^f
9uw|Enchanted Battlehammer|c|||||c^Blacksmithing^255^16973^f
9ux|Blazing Rapier|c|||||c^Blacksmithing^255^16978^f
9v1|Serenity|c|||||c^Blacksmithing^260^16983^f
9v2|Corruption|c|||||c^Blacksmithing^265^16985^f
9v3|Heartseeker|c|||||c^Blacksmithing^300^16995^f
9v4|Arcanite Reaper|c|||||c^Blacksmithing^300^16994^f
9vb|Barman Shanker|d|s||||d^230^Plugger Spazzring^33.33^0^s
9vc|Volcanic Hammer|c|r||||c^Blacksmithing^265^16984^f
9vd|Mixologist's Tunic|d|s||||d^230^Plugger Spazzring^33.33^0^s
9ve|Masterwork Stormhammer|c|||||c^Blacksmithing^300^16993^f
9vf|Blood Talon|c|||||c^Blacksmithing^325^16986^f
9vg|Hammer of the Titans|c|||||c^Blacksmithing^300^16988^f
9vh|Frostguard|c|||||c^Blacksmithing^300^16992^f
9vi|Annihilator|c|||||c^Blacksmithing^300^16991^f
9vm|Darkspear|c|||||c^Blacksmithing^325^16987^f
9y7|Breastplate of the Chromatic Flight|Q|s||||q^5166^Breastplate of the Chromatic Flight^57^^s^1422^39.4^66.6^k
9yf|Legguards of the Chromatic Defier|Q|s||||q^5167^Legplates of the Chromatic Defier^57^^s^1422^39.3^66.7^k
9z2|Flaming Band|d|s||||d^229^Pyroguard Emberseer^15.79^0^s
9z3|Truestrike Shoulders|d|s||||d^229^Pyroguard Emberseer^26.32^0^s
9z5|Emberfury Talisman|d|s||||d^229^Pyroguard Emberseer^31.58^0^s
9z6|Briarwood Reed|d|s||||d^229^^0^0^s
9zb|Warmaster Legguards|d|s||||d^229^Warchief Rend Blackhand^27.78^0^s
9zc|Battleborn Armbraces|d|s||||d^229^Warchief Rend Blackhand^22.22^0^s
9zf|Dal'Rend's Tribal Guardian|d|s||||d^229^Warchief Rend Blackhand^27.78^0^s
9zg|Dal'Rend's Sacred Charge|d|s||||d^229^Warchief Rend Blackhand^44.44^0^s
9zl|Legplates of the Chromatic Defier|Q|s||||q^5167^Legplates of the Chromatic Defier^57^^s^1422^39.3^66.7^k
9zs|Gyth's Skull|dw|s||||d^229^Warchief Rend Blackhand^5.56^0^s~m^10339^Gyth^20^s
9zt|Dragoneye Coif|dw|s||||d^229^Warchief Rend Blackhand^27.78^0^s~m^10339^Gyth^20^s
a00|Tribal War Feathers|dw|s||||d^229^Warchief Rend Blackhand^11.11^0^s~m^10339^Gyth^20^s
a03|Blademaster Leggings|d|s||||d^229^The Beast^27.78^0^s
a04|Tristam Legguards|d|s||||d^229^The Beast^33.33^0^s
a05|Spiritshroud Leggings|d|s||||d^229^The Beast^5.56^0^s
a06|Blackmist Armguards|d|s||||d^229^The Beast^27.78^0^s
a07|Bloodmoon Cloak|d|s||||d^229^The Beast^16.67^0^s
a08|Frostweaver Cape|d|s||||d^229^The Beast^33.33^0^s
a0e|The Black Knight|wx|s||||m^2589^Syndicate Mercenary^0^s~m^255069^NPC 255069^0^s
a0f|Prospector Axe|dw|s||||d^36^^0^0^s~m^485^Blackrock Outrunner^0^s
a0g|Ironpatch Blade|dw|s||||d^43^^0^0^s~m^1007^Mosshide Gnoll^0^s
a0h|Magefist Gloves|dw|s||||d^43^Lady Anacondra^4.55^0^s~m^2261^Syndicate Watchman^0^s
a0i|Stormbringer Belt|dw|s||||d^43^^0^0^s~m^5056^Deviate Dreadfang^0^s
a0j|Firebane Cloak|dw|s||||d^43^Skum^5.13^0^s~m^1111^Leech Stalker^0^s
a0m|Silver-linked Footguards|w|s||||m^1707^Defias Captive^0^s~m^3434^Nak^0^s
a0n|Rakzur Club|w|s||||m^485^Blackrock Outrunner^0^s~m^636^Defias Blackguard^0^s
a0o|Skycaller|w|s||||m^485^Blackrock Outrunner^0^s~m^1417^Young Wetlands Crocolisk^0^s
a0p|Ring of Defense|w|sU||||m^203^Skeletal Mage^0^s~m^1020^Mottled Raptor^0^s
a0r|Darkweave Breeches|w|s||||m^1707^Defias Captive^0^s~m^3823^Ghostpaw Runner^0^s
a0s|Starsight Tunic|w|s||||m^1707^Defias Captive^0^s~m^202^Skeletal Horror^0^s
a0t|Gargoyle's Bite|Rw|s||||m^1707^Defias Captive^0^s~m^2354^Vicious Gray Bear^0^s
a0u|Razor's Edge|w|s||||m^1706^Defias Prisoner^0^s~m^391^Old Murk-Eye^0^s
a0w|Searing Blade|w|s||||m^1009^Mosshide Mistweaver^0^s~m^1707^Defias Captive^0^s
a0y|Thorbia's Gauntlets|w|s||||m^1009^Mosshide Mistweaver^0^s~m^2266^Hillsbrad Farmer^0^s
a10|Band of Purification|wx|sU||||m^615^Blackrock Tracker^0^s~m^436^Blackrock Shadowcaster^0^s
a11|Redbeard Crest|dwx|s||||d^90^^0^0^s~m^210^Bone Chewer^0^s
a12|Magician's Mantle|w|s||||m^1708^Defias Inmate^0^s~m^531^Skeletal Fiend^0^s
a13|Drakewing Bands|w|s||||m^429^Shadowhide Darkweaver^0^s~m^433^Shadowhide Gnoll^0^s
a14|Staff of Hale Magefire|rw|s||||m^10399^Thuzadin Acolyte^0^s~d^249^Onyxia^2.52^1^k
a15|Maiden's Circle|rw|||||d^249^Onyxia^2.52^1^k~m^15740^Colossus of Zora^10^k
a16|Lady Alizabeth's Pendant|rwx|s||||m^10417^Venom Belcher^0^s~m^252096^Deadwood Fel-Tender^0^s
a17|Lord Alexander's Battle Axe|rw|s||||m^9096^Rage Talon Dragonspawn^0^s~m^247237^Blackmaw Berserker^0^s
a18|Torch of Austen|rw|s||||m^10418^Crimson Guardsman^0^s~m^10405^Plague Ghoul^0^s
a19|Amy's Blanket|w|s||||m^1052^Dark Iron Saboteur^0^s~m^247001^NPC 247001^0^s
a1a|Mass of McGowan|rw|||||d^249^Onyxia^2.52^1^k~m^15740^Colossus of Zora^10^k
a1b|Mageflame Cloak|rw|s||||m^10495^Diseased Ghoul^0^s~d^249^Onyxia^2.52^1^k
a1c|Dalewind Trousers|rwx|s||||d^249^Onyxia^2.52^1^k~m^15740^Colossus of Zora^10^k
a1d|Cow King's Hide|rwx|||||d^249^Onyxia^2.52^1^k~m^15740^Colossus of Zora^10^k
a1e|Dreamsinger Legguards|wx|s||||m^429^Shadowhide Darkweaver^0^s~m^604^Plague Spreader^0^s
a1f|Silver-lined Belt|w|s||||m^4038^Burning Destroyer^0^s~m^4109^Highperch Consort^0^s
a1g|Yorgen Bracers|w|s||||m^1706^Defias Prisoner^0^s~m^1036^Dragonmaw Centurion^0^s
a1h|Elder Wizard's Mantle|rw|s||||m^10375^Spire Spiderling^0^s~m^9197^Spirestone Battle Mage^0^s
a1i|Axe of Rin'ji|x|||||x^5758^Mithril Lockbox^k
a1j|Serathil|rw|s||||d^249^Onyxia^2.52^1^k~m^15740^Colossus of Zora^10^k
a1k|Killmaim|wx|s||||m^948^Rotted One^0^s
a1l|Hellslayer Battle Axe|w|s||||m^258038^NPC 258038^0^s~m^258797^NPC 258797^0^s
a1m|Executioner's Cleaver|w|s||||m^2648^Vilebranch Aman'zasi Guard^0^s~m^5358^Cliff Giant^0^s
a1n|Harpyclaw Short Bow|wx|s||||m^2376^Torn Fin Oracle^0^s
a1o|Skystriker Bow|wx|s||||m^696^Skullsplitter Axe Thrower^0^s~m^1152^Snapjaw Crocolisk^0^s
a1p|Needle Threader|w|s||||m^11783^Theradrim Shardling^0^s~m^12222^Creeping Sludge^0^s
a1q|Gryphonwing Long Bow|wx|s||||m^9201^Spirestone Ogre Magus^0^s~m^9862^Jaedenar Legionnaire^0^s
a1r|Eaglehorn Long Bow|w|s||||w^0^0^k
a1s|Beazel's Basher|wx|s||||m^1052^Dark Iron Saboteur^0^s~m^1270^Fetid Corpse^0^s
a1t|Deadwood Sledge|wx|s||||m^258799^NPC 258799^0^s~m^259979^NPC 259979^0^s
a1u|Heaven's Light|w|s||||m^1491^Zanzil Naga^0^s~m^4467^Vilebranch Soothsayer^0^s
a1v|Bonesnapper|x|||||x^5758^Mithril Lockbox^k~x^10752^Emerald Encrusted Chest^k
a1x|Umbral Crystal|wx|s||||m^5648^Sandfury Shadowcaster^0^s
a1z|Orb of Mistmantle|wx|s||||m^1044^Flamesnorting Whelp^0^s~m^4514^Raging Agam'ar^0^s
a20|Sword of Corruption|wx|s||||m^570^Brain Eater^0^s~m^787^Skeletal Healer^0^s
a21|Zealot Blade|wx|s||||m^4151^Saltstone Crystalhide^0^s~m^7328^Withered Reaver^0^s
a22|Speedsteel Rapier|w|s||||m^11559^Outcast Necromancer^0^s~m^260968^Twilight Mauler^0^s
a23|Serpent Slicer|Rw|s||||R^259758^Gul'gash^0^s
a24|Assassination Blade|rw|s||||d^249^Onyxia^2.52^1^k~m^15740^Colossus of Zora^10^k
a25|Crystalpine Stinger|wx|s||||m^205^Nightbane Dark Runner^0^s~m^206^Nightbane Vile Fang^0^s
a26|Swiftwind|w|s||||m^2561^Highland Fleshstalker^0^s~m^257926^Farholde Scout^0^s
a27|Skull Splitting Crossbow|w|s||||m^5431^Surf Glider^0^s
a28|Heartseeking Crossbow|rw|s||||m^10408^Rockwing Gargoyle^0^s~m^248041^Hyjal Stag^0^s
a29|Guardian Blade|w|s||||m^787^Skeletal Healer^0^s~m^2089^Giant Wetlands Crocolisk^0^s
a2a|Sword of the Magistrate|w|s||||m^5292^Feral Scar Yeti^0^s~m^256797^Twilight Corrupter^0^s
a2b|Blade of the Titans|dw|s||||d^230^^0^0^s~m^1791^Slavering Ghoul^0^s
a2c|Demonslayer|dwx|s||||m^9268^Smolderthorn Berserker^0^s~m^10470^Scholomance Neophyte^0^s
a2d|Viscous Hammer|wx|s||||m^7872^Death's Head Cultist^0^s~m^250187^NPC 250187^0^s
a2e|Blanchard's Stout|rw|||||d^249^Onyxia^2.52^1^k~m^15816^Qiraji Major He'al-ie^4^k
a2f|Twig of the World Tree|rw|s||||m^10423^Crimson Priest^0^s~m^10083^Rage Talon Flamescale^0^s
a2g|Looming Gavel|wx|s||||m^1051^Dark Iron Dwarf^0^s
a2h|Deanship Claymore|w|s||||m^2376^Torn Fin Oracle^0^s~m^255069^NPC 255069^0^s
a2k|Warmonger|wx|s||||x^5758^Mithril Lockbox^k~w^0^0^k
a2l|Doombringer|rwx|s||||m^9583^Bloodaxe Veteran^0^s~d^249^Onyxia^2.52^1^k
a2n|Bonechewer|wx|s||||m^5858^Searing Lava Spider^0^s~m^8889^Anvilrage Overseer^0^s
a2o|Frenzied Striker|dwx|s||||m^9259^Firebrand Grunt^0^s~m^9267^Smolderthorn Axe Thrower^0^s
a2p|Bloodpike|wx|s||||m^4109^Highperch Consort^0^s~m^898^Nightbane Worgen^0^s
a2q|Khoo's Point|w|s||||m^7858^Southsea Swashbuckler^0^s
a2r|Stoneraven|wx|s||||m^6201^Legashi Rogue^0^s
a2s|The Needler|rw|s||||m^7456^Winterspring Screecher^0^s~d^249^Onyxia^2.52^1^k
a2u|Thunderwood|w|s||||m^1711^Defias Convict^0^s~m^274715^NPC 274715^0^s
a2v|Starfaller|wx|s||||m^682^Stranglethorn Tiger^0^s~m^2251^Giant Yeti^0^s
a2w|Jaina's Firestarter|wx|s||||m^674^Venture Co. Strip Miner^0^s~m^709^Mosh'Ogg Warmonger^0^s
a2x|Wand of Allistarj|rw|s||||m^8319^Nightmare Whelp^0^s~d^249^Onyxia^2.52^1^k
a2y|Wyrmslayer Spaulders|rwx|s||||d^249^Onyxia^2.52^1^k~m^15740^Colossus of Zora^10^k
a2z|Hydralick Armor|rwx|||||d^249^Onyxia^2.52^1^k~m^15740^Colossus of Zora^10^k
a30|Obsidian Greaves|dwx|s||||d^70^^0^0^s~m^7011^Earthen Rocksmasher^0^s
a32|Sapphiron's Scale Boots|Rdrw|s||||d^229^^0^0^s~m^8561^Mossflayer Shadowhunter^0^s
a33|Plated Fist of Hakoo|w|s||||m^7269^Scarab^0^s~m^7855^Southsea Pirate^0^s
a34|Stonegrip Gauntlets|rwx|s||||m^9696^Bloodaxe Worg^0^s~d^249^Onyxia^2.52^1^k
a35|Mugthol's Helm|rwx|s||||m^1784^Skeletal Sorcerer^0^s~d^249^Onyxia^2.52^1^k
a36|Golem Shard Leggings|wx|s||||m^678^Mosh'Ogg Mauler^0^s~m^12222^Creeping Sludge^0^s
a37|Direwing Legguards|drwx|s||||d^229^Warchief Rend Blackhand^5.56^0^s~d^249^Onyxia^2.52^1^k
a38|Giantslayer Bracers|w|s||||m^1783^Skeletal Flayer^0^s~m^5431^Surf Glider^0^s
a39|Girdle of Uther|rwx|s||||m^9097^Scarshield Legionnaire^0^s~d^249^Onyxia^2.52^1^k
a3b|Shield of Thorsen|wx|s||||m^2408^Snapjaw^0^s~m^4248^Pesterhide Hyena^0^s
a3d|Skullance Shield|Rwx|s||||R^257034^Mad Marrius^0^s~m^258797^NPC 258797^0^s
a3e|Mountainside Buckler|wx|s||||m^5650^Sandfury Witch Doctor^0^s
a3f|Garrett Family Crest|rw|||||d^249^Onyxia^2.52^1^k~m^15740^Colossus of Zora^10^k
a3g|Kaleidoscope Chain|wx|s||||m^1096^Venture Co. Geologist^0^s~m^7873^Razorfen Battleguard^0^s
a3h|Horizon Choker|rwx|s||||d^249^Onyxia^2.52^1^k~m^15740^Colossus of Zora^10^k
a3j|River Pride Choker|wx|s||||m^701^Bloodscalp Mystic^0^s~m^2406^Mountain Lion^0^s
a3k|Gazlowe's Charm|wx|s||||m^14123^Steeljaw Snapper^0^s
a3l|Skibi's Pendant|wx|s||||x^4638^Reinforced Steel Lockbox^k~w^0^0^k
a3n|Medallion of Grand Marshal Morris|rw|s||||m^9258^Scarshield Raider^0^s~m^10485^Risen Aberration^0^s
a3p|Blush Ember Ring|wx|U||||x^4636^Strong Iron Lockbox^k~x^6827^Box of Supplies^k
a3q|The Queen's Jewel|w|sU||||m^681^Young Stranglethorn Tiger^0^s~m^683^Young Panther^0^s
a3r|Assault Band|wx|sU||||m^4331^Firemane Ash Tail^0^s~m^258102^NPC 258102^0^s
a3s|Band of the Hierophant|rwx|sU||||m^9819^Blackhand Veteran^0^s~d^249^Onyxia^2.52^1^k
a3t|Thunderbrow Ring|Rw|sU||||R^2108^Garneg Charskull^0^s~m^2344^Dun Garok Mountaineer^0^s
a3u|Painweaver Band|d|s||||d^229^General Drakkisath^18.75^0^s
a3v|Moccasins of the White Hare|w|s||||m^1019^Elder Razormaw^0^s~m^247003^NPC 247003^0^s
a3w|Furen's Boots|wx|s||||m^5650^Sandfury Witch Doctor^0^s
a3x|Wolfrunner Shoes|dwx|s||||m^1883^Scarlet Worker^0^s~m^10477^Scholomance Necromancer^0^s
a3y|Cassandra's Grace|wx|s||||m^8384^Deep Lurker^0^s~m^255262^NPC 255262^0^s
a3z|Pads of the Venom Spider|wx|s||||m^256952^Twilight Raider^0^s~m^259046^Freshwater Crocolisk^0^s
a41|Sutarn's Ring|wx|s||||m^767^Swamp Jaguar^0^s~m^939^Kurzen Elite^0^s
a42|Glowing Magical Bracelets|wx|s||||m^1054^Dark Iron Demolitionist^0^s~m^2586^Syndicate Highwayman^0^s
a43|Magiskull Cuffs|rwx|||||d^249^Onyxia^2.52^1^k~m^15740^Colossus of Zora^10^k
a44|Tigerstrike Mantle|w|s||||w^0^0^k
a45|Blackflame Cape|wx|s||||m^2505^Saltwater Snapjaw^0^s~m^5854^Heavy War Golem^0^s
a46|Wolffear Harness|wx|s||||m^701^Bloodscalp Mystic^0^s~m^877^Saltscale Forager^0^s
a47|Sandals of the Insurgent|rwx|||||d^249^Onyxia^2.52^1^k~m^15740^Colossus of Zora^10^k
a48|Winged Helm|Rwx|s||||m^1783^Skeletal Flayer^0^s~m^2692^Highvale Scout^0^s
a49|Feathermoon Headdress|Rrwx|s||||R^1839^Scarlet High Clerist^0^s~d^249^Onyxia^2.52^1^k
a4a|Troll's Bane Leggings|wx|s||||m^6224^Leprous Machinesmith^0^s~m^269134^NPC 269134^0^s
a4b|Sheepshear Mantle|wx|s||||m^4467^Vilebranch Soothsayer^0^s~m^5361^Wave Strider^0^s
a4c|Spaulders of the Unseen|rwx|s||||d^249^Onyxia^2.52^1^k~m^15740^Colossus of Zora^10^k
a4d|Ogron's Sash|wx|s||||m^12217^Corruptor^0^s
a4e|Serpentine Sash|rwx|s||||m^9817^Blackhand Dreadweaver^0^s~m^252096^Deadwood Fel-Tender^0^s
a4f|Enchanted Kodo Bracers|wx|s||||x^4636^Strong Iron Lockbox^k~x^6827^Box of Supplies^k
a4g|Deepfury Bracers|rwx|s||||m^9097^Scarshield Legionnaire^0^s~d^249^Onyxia^2.52^1^k
a4h|Wing of the Whelpling|wx|s||||m^871^Saltscale Warrior^0^s~m^2733^Apothecary Jorell^0^s
a4i|Dark Phantom Cape|wx|s||||m^9097^Scarshield Legionnaire^0^s
a4j|Dreamwalker Armor|rw|s||||m^10371^Rage Talon Captain^0^s~d^249^Onyxia^2.52^1^k
a4k|Ravasaur Scale Boots|wx|s||||x^4634^Iron Lockbox^k~x^6827^Box of Supplies^k
a4l|Elven Chain Boots|rwx|s||||d^249^Onyxia^2.52^1^k~m^15740^Colossus of Zora^10^k
a4m|Battlecaller Gauntlets|rwx|s||||m^6559^Glutinous Ooze^0^s~d^249^Onyxia^2.52^1^k
a4n|Frostreaver Crown|wx|s||||m^681^Young Stranglethorn Tiger^0^s
a4o|High Bergg Helm|wx|s||||m^11791^Putridus Trickster^0^s~m^255262^NPC 255262^0^s
a4p|Firemane Leggings|wx|s||||m^263348^Roving Tallstrider^0^s
a4q|Windrunner Legguards|rwx|s||||d^249^Onyxia^2.52^1^k~m^15740^Colossus of Zora^10^k
a4r|Sparkleshell Mantle|wx|s||||m^1019^Elder Razormaw^0^s~m^3752^Xavian Rogue^0^s
a4s|Skeletal Shoulders|w|s||||w^0^0^k
a4t|Drakesfire Epaulets|rwx|s||||m^11497^The Razza^0^s~d^249^Onyxia^2.52^1^k
a4u|Belt of the Gladiator|dwx|s||||d^230^^0^0^s~m^5858^Searing Lava Spider^0^s
a4v|Lordly Armguards|rwx|s||||m^10421^Crimson Defender^0^s~d^249^Onyxia^2.52^1^k
a4w|Lil Timmy's Peashooter|w|s||||m^626^Foreman Thistlenettle^0^s~m^1042^Red Whelp^0^s
a4x|Ironweaver|wx|s||||m^686^Lashtail Raptor^0^s~m^2359^Elemental Slave^0^s
a4y|The Silencer|w|s||||m^1564^Bloodsail Warlock^0^s
a4z|Guttbuster|rw|s||||m^2647^Vilebranch Soul Eater^0^s~m^247470^Makrinni Burrower^0^s
a51|Tooth of Gnarr|d|s||||d^229^General Drakkisath^25^0^s
a52|Brigam Girdle|d|s||||d^229^General Drakkisath^56.25^0^s
a54|Serenity Belt|rwx|s||||m^8891^Anvilrage Guardsman^0^s~d^249^Onyxia^2.52^1^k
a55|Enormous Ogre Belt|wx|s||||m^687^Jungle Stalker^0^s~m^258042^NPC 258042^0^s
a56|Shell Launcher Shotgun|rw|s||||m^10442^Chromatic Whelp^0^s~d^249^Onyxia^2.52^1^k
a5l|Trindlehaven Staff|d|s||||d^229^Overlord Wyrmthalak^16.67^0^s
a5m|Reiver Claws|d|s||||d^229^Overlord Wyrmthalak^33.33^0^s
a5n|Relentless Scythe|d|s||||d^229^Overlord Wyrmthalak^16.67^0^s
a5q|Slamshot Shoulders|d|s||||d^229^Highlord Omokk^14.29^0^s
a5r|Fist of Omokk|d|s||||d^229^Highlord Omokk^14.29^0^s
a5s|Plate of the Shaman King|d|s||||d^229^Highlord Omokk^42.86^0^s
a5t|Tressermane Leggings|d|s||||d^229^Highlord Omokk^14.29^0^s
a5u|Skyshroud Leggings|d|s||||d^229^Highlord Omokk^0^0^s
a61|Talisman of Evasion|d|s||||d^229^War Master Voone^37.5^0^s
a62|Rosewine Circle|d|s||||d^229^Urok Doomhowl^0^0^s
a63|Brazecore Armguards|d|s||||d^229^War Master Voone^12.5^0^s
a65|Demonskin Gloves|w|s||||m^10263^Burning Felguard^50^s
a66|Phase Blade|w|||||m^10263^Burning Felguard^50^k
a67|Venomspitter|d|s||||d^229^Mother Smolderweb^25^0^s
a68|Fallbrush Handgrips|d|s||||d^229^^0^0^s
a6n|Crushridge Bindings|w|s||||w^0^0^k
a6r|Armswake Cloak|d|s||||d^229^^0^0^s
a6s|Bashguuder|d|s||||d^229^^0^0^s
a6t|Rhombeard Protector|d|s||||d^229^Gizrul the Slavener^0^0^s
a6w|Bleak Howler Armguards|d|s||||d^229^Gizrul the Slavener^28.57^0^s
a6y|Pads of the Dread Wolf|d|s||||d^229^Halycon^14.29^0^s
a6z|Slashclaw Bracers|d|s||||d^229^Halycon^14.29^0^s
a70|Halycon's Spiked Collar|d|s||||d^229^Halycon^28.57^0^s
a71|Smolderweb's Eye|d|s||||d^229^Mother Smolderweb^25^0^s
a74|Crown of the Penitent|Q|s||||q^5243^Houses of the Holy^55^^s^1423^71.8^48.4^k
a75|Band of the Penitent|Q|s||||q^5243^Houses of the Holy^55^^s^1423^71.8^48.4^k
a7v|Argent Defender|q|s||||q^5265^The Argent Hold^55^^s^1423^71.8^48.5^k
a7w|Gilded Gauntlets|d|s||||d^229^Mother Smolderweb^37.5^0^s
a7x|Kresh's Back|d|s||||d^43^Kresh^52.38^0^s
a7y|Argent Avenger|q|s||||q^5265^The Argent Hold^55^^s^1423^71.8^48.5^k
a81|Argent Crusader|q|s||||q^5265^The Argent Hold^55^^s^1423^71.8^48.5^k
a84|Cloudrunner Girdle|d|s||||d^229^Quartermaster Zigris^14.29^0^s
a85|Hands of Power|d|s||||d^229^Quartermaster Zigris^14.29^0^s
a87|Trueaim Gauntlets|d|s||||d^229^Shadow Hunter Vosh'gajin^25^0^s
a89|Demonic Runed Spaulders|d|s||||d^229^Shadow Hunter Vosh'gajin^0^0^s
a8b|Ribsteel Footguards|d|s||||d^229^Urok Doomhowl^0^0^s
a8d|Globe of D'sak|d|s||||d^229^^0^0^s
a8y|Ogreseer Tower Boots|d|s||||d^229^^0^0^s
a8z|Magus Ring|d|s||||d^229^^0^0^s
a90|Swiftdart Battleboots|d|s||||d^229^^0^0^s
a92|Rivenspike|d|s||||d^229^^0^0^s
a9u|Alanna's Embrace|d|s||||d^289^^0^0^s~d^289^Ras Frostwhisperer^2^0^k
a9v|Testament of Hope|Q|s||||q^5282^The Restless Souls^55^^s^1423^11.4^26.5^k
aak|Cape of the Black Baron|d|s||||d^329^Baron Rivendare^30.77^0^s
aao|Dracorian Gauntlets|d|s||||d^329^Baron Rivendare^0^0^s
aaq|Robes of the Exalted|d|s||||d^329^Baron Rivendare^23.08^0^s
aat|Scepter of the Unholy|d|s||||d^329^Baron Rivendare^0^0^s
aax|Book of the Dead|dw|s||||d^329^^0^0^s~m^10812^Grand Crusader Dathrohan^0^s
ab2|Wyrmtongue Shoulders|dw|s||||d^329^Balnazzar^20^0^s~m^10812^Grand Crusader Dathrohan^0^s
ab3|Crown of Tyranny|dw|s||||d^329^Balnazzar^20^0^s~m^10812^Grand Crusader Dathrohan^0^s
ab4|Gift of the Elven Magi|dw|s||||d^329^Balnazzar^40^0^s~m^10812^Grand Crusader Dathrohan^0^s
abc|Bonescraper|d|s||||d^329^Baron Rivendare^7.69^0^s
abd|Fire Striders|dw|s||||d^329^Balnazzar^20^0^s~m^10812^Grand Crusader Dathrohan^0^s
abg|Slavedriver's Cane|d|s||||d^329^Ramstein the Gorger^23.08^0^s
abh|Band of Flesh|d|s||||d^329^Ramstein the Gorger^0^0^s
abi|Soulstealer Mantle|d|s||||d^329^Ramstein the Gorger^30.77^0^s
abj|Crest of Retribution|d|s||||d^329^Ramstein the Gorger^0^0^s
abk|Royal Tribunal Cloak|d|s||||d^329^Magistrate Barthilas^21.43^0^s
abm|Songbird Blouse|d|s||||d^329^Hearthsinger Forresten^33.33^0^s
abo|Willey's Portable Howitzer|d|s||||d^329^Cannon Master Willey^0^0^s
abp|Master Cannoneer Boots|d|s||||d^329^Cannon Master Willey^50^0^s
abq|Cannonball Runner|d|s||||d^329^Cannon Master Willey^10^0^s
abr|Woollies of the Prancing Minstrel|d|s||||d^329^Hearthsinger Forresten^16.67^0^s
abs|Rainbow Girdle|d|s||||d^329^Hearthsinger Forresten^0^0^s
abt|Tome of Knowledge|d|s||||d^329^Archivist Galford^10^0^s
abw|The Postmaster's Tunic|d|||||d^329^Postmaster Malown^19.4^0^k
abx|The Postmaster's Trousers|d|||||d^329^Postmaster Malown^19.4^0^k
aby|The Postmaster's Band|d|s||||d^329^Postmaster Malown^0^0^s
abz|The Postmaster's Treads|d|||||d^329^Postmaster Malown^19.4^0^k
ac0|The Postmaster's Seal|d|||||d^329^Postmaster Malown^19.4^0^k
ac2|Skul's Cold Embrace|d|s||||d^329^Skul^0^0^s
ac3|Skul's Fingerbone Claws|d|s||||d^329^Skul^0^0^s
ac4|Skul's Ghastly Touch|d|||||d^329^Skul^33.33^0^k
ac5|Stoneskin Gargoyle Cape|d|s||||d^329^Stonespine^0^0^s
ac8|Vambraces of the Sadist|d|s||||d^329^Timmy the Cruel^0^0^s
aca|Timmy's Galoshes|d|s||||d^329^Timmy the Cruel^30^0^s
acb|Grimgore Noose|d|s||||d^329^Timmy the Cruel^10^0^s
acc|Mask of the Unforgiven|d|s||||d^329^The Unforgiven^0^0^s
acd|Wailing Nightbane Pauldrons|d|s||||d^329^The Unforgiven^40^0^s
acg|Soul Breaker|d|s||||d^329^The Unforgiven^0^0^s
aea|Farmer Dalson's Shotgun|q|s||||q^5060^Locked Away^52^^s^1422^47.4^49.6^k
aeb|Dalson Family Wedding Ring|q|s||||q^5060^Locked Away^52^^s^1422^47.4^49.6^k
aey|Handcrafted Mastersmith Leggings|d|s||||d^229^Pyroguard Emberseer^5.26^0^s
af2|Handcrafted Mastersmith Girdle|d|s||||d^229^^0^0^s
af5|Runeblade of Baron Rivendare|d|||||d^329^Baron Rivendare^1^0^k
afo|Skull of Burning Shadows|d|s||||d^329^Maleki the Pallid^15.38^0^s
aft|Husk of Nerub'enkan|d|s||||d^329^Nerub'enkan^23.08^0^s
afy|Banshee Finger|d|s||||d^329^Baroness Anastari^7.69^0^s
afz|Coldtouch Phantom Wraps|d|s||||d^329^Baroness Anastari^7.69^0^s
aow|Runecloth Belt|c|s||||c^Tailoring^225^18402^f
aox|Runecloth Tunic|c|||||c^Tailoring^215^18407^f
ap0|Runecloth Cloak|c|s||||c^Tailoring^220^18409^f
ap3|Runecloth Gloves|c|s||||c^Tailoring^230^18417^f
ap5|Runecloth Pants|c|||||c^Tailoring^240^18438^f
ap6|Runecloth Headband|c|s||||c^Tailoring^250^18444^f
ap7|Runecloth Shoulders|c|s||||c^Tailoring^260^18449^f
ap8|Frostweave Robe|c|||||c^Tailoring^210^18404^f
ap9|Frostweave Tunic|c|||||c^Tailoring^210^18403^f
apa|Frostweave Gloves|c|||||c^Tailoring^215^18411^f
apb|Frostweave Pants|c|||||c^Tailoring^235^18424^f
ar5|Headmaster's Charge|d|s||||d^289^Darkmaster Gandling^0^0^s
ar6|Bonecreeper Stylus|d|s||||d^289^Darkmaster Gandling^12.5^0^s
arc|Tombstone Breastplate|d|s||||d^289^Darkmaster Gandling^12.5^0^s
arj|Vigorsteel Vambraces|d|s||||d^289^Darkmaster Gandling^37.5^0^s
arm|Verdant Footpads|d|s||||d^329^Stonespine^50^0^s
arn|Stoneform Shoulders|dw|s||||d^289^Kirtonos^16.67^0^s~m^10506^Kirtonos the Herald^11.11^s
aro|Clutch of Andros|dw|s||||d^289^Kirtonos^33.33^0^s~m^10506^Kirtonos the Herald^11.11^s
arp|Gargoyle Slashers|dw|s||||d^289^Kirtonos^33.33^0^s~m^10506^Kirtonos the Herald^11.11^s
arq|Wyrmthalak's Shackles|Q|s||||q^4903^Warlord's Command^55^h^s~q^5081^Maxwell's Mission^55^a^s^1428^84.7^69^k
arr|Omokk's Girth Restrainer|Q|s||||q^4903^Warlord's Command^55^h^s~q^5081^Maxwell's Mission^55^a^s^1428^84.7^69^k
ars|Heart of the Fiend|dw|s||||m^10506^Kirtonos the Herald^11.11^s~d^289^Kirtonos^11.11^0^k
art|Halycon's Muzzle|Q|s||||q^4903^Warlord's Command^55^h^s~q^5081^Maxwell's Mission^55^a^s^1428^84.7^69^k
aru|Vosh'gajin's Strand|Q|s||||q^4903^Warlord's Command^55^h^s~q^5081^Maxwell's Mission^55^a^s^1428^84.7^69^k
arv|Voone's Vice Grips|Q|s||||q^4903^Warlord's Command^55^h^s~q^5081^Maxwell's Mission^55^a^s^1428^84.7^69^k
arw|Witchblade|d|s||||d^289^Darkmaster Gandling^0^0^s
arx|Blackhand's Breadth|Q|s||||q^4974^For The Horde!^55^h^s^1454^32^37.8^k~q^5102^General Drakkisath's Demise^55^a^s^1428^84.7^68.9^k
ary|Mark of Tyranny|Q|s||||q^4974^For The Horde!^55^h^s^1454^32^37.8^k~q^5102^General Drakkisath's Demise^55^a^s^1428^84.7^68.9^k
arz|Windreaver Greaves|dw|s||||d^289^Kirtonos^16.67^0^s~m^10506^Kirtonos the Herald^11.11^s
as0|Eye of the Beast|Q|s||||q^4974^For The Horde!^55^h^s^1454^32^37.8^k~q^5102^General Drakkisath's Demise^55^a^s^1428^84.7^68.9^k
as1|Loomguard Armbraces|dw|s||||d^289^Kirtonos^16.67^0^s~m^10506^Kirtonos the Herald^11.11^s
ase|Warblade of Caer Darrow|Q|||||q^5466^The Lich, Ras Frostwhisper^57^^k^1422^70.6^74.1^k
asg|Darrowspike|Q|||||q^5466^The Lich, Ras Frostwhisper^57^^k^1422^70.6^74.1^k
asi|Crown of Caer Darrow|Q|||||q^5466^The Lich, Ras Frostwhisper^57^^k^1422^70.6^74.1^k
asy|Darrowshire Strongguard|Q|||||q^5466^The Lich, Ras Frostwhisper^57^^k^1422^70.6^74.1^k
atk|Frightalon|dw|s||||d^289^Kirtonos^33.33^0^s~m^10506^Kirtonos the Herald^11.11^s
atl|Mystic's Belt|Rdw|s||||d^43^^0^0^s~d^389^^0^0^s
au2|Cindercloth Vest|c|||||c^Tailoring^215^18408^f
au3|Cindercloth Gloves|c|||||c^Tailoring^225^18412^f
au4|Cindercloth Cloak|c|||||c^Tailoring^230^18418^f
au5|Cindercloth Pants|c|||||c^Tailoring^235^18434^f
ava|Beaded Sandals|w|s||||m^256092^Shadowgale Shriekling^0^s~m^2027^Timberling Trampler^0^s
avb|Beaded Cuffs|Rw|s||||m^2964^Windfury Sorceress^0^s~m^3100^Elder Mottled Boar^0^s
avd|Beaded Gloves|Rw|s||||m^3198^Burning Blade Apprentice^0^s~m^2960^Prairie Wolf Alpha^0^s
ave|Beaded Britches|w|sr||||m^3244^Greater Plainstrider^0^s~m^2189^Vile Sprite^0^s
avf|Beaded Robe|w|sr||||m^251676^Wind Hollow^0^s~m^2029^Timberling Mire Beast^0^s
avh|Beaded Cord|w|s||||m^252820^Bandit Highwayman^0^s~m^2964^Windfury Sorceress^0^s
avi|Beaded Wraps|w|sr||||m^2960^Prairie Wolf Alpha^0^s~m^2070^Moonstalker Runt^0^s
avj|Native Bands|w|s||||m^3244^Greater Plainstrider^0^s~m^256092^Shadowgale Shriekling^0^s
avk|Native Vest|dw|sr||||d^43^^0^0^s~m^3273^Kolkar Stormer^0^s
avl|Native Pants|dw|sr||||d^389^Jergosh the Invoker^13.33^0^s~m^11323^Searing Blade Enforcer^0^s
avm|Native Cloak|w|s||||m^3197^Burning Blade Fanatic^0^s~m^2189^Vile Sprite^0^s
avn|Native Sash|dw|s||||d^389^^0^0^s~m^3415^Savannah Huntress^0^s
avo|Brightcloth Robe|c|s||||c^Tailoring^225^18414^f
avq|Native Handwraps|dw|s||||d^389^^0^0^s~m^3246^Fleeting Plainstrider^0^s
avs|Brightcloth Pants|c|||||c^Tailoring^245^18439^f
avu|Felcloth Robe|c|||||c^Tailoring^260^18451^f
avv|Felcloth Pants|c|s||||c^Tailoring^230^18419^f
avw|Felcloth Boots|c|s||||c^Tailoring^240^18437^f
avx|Native Robe|Rdw|sr||||d^43^^0^0^s~m^3633^Deviate Slayer^0^s
avy|Native Sandals|dw|s||||d^389^^0^0^s~m^2164^Rabid Thistle Bear^0^s
avz|Felcloth Hood|c|||||c^Tailoring^245^18442^f
aw0|Felcloth Shoulders|c|||||c^Tailoring^265^18453^f
aw1|Aboriginal Sash|Rdw|sr||||d^389^^0^0^s~m^11318^Ragefire Trogg^0^s
aw2|Aboriginal Footwraps|dw|sr||||d^43^^0^0^s~d^389^^0^0^s
aw3|Aboriginal Bands|dw|s||||d^389^^0^0^s~m^2164^Rabid Thistle Bear^0^s
aw4|Aboriginal Cape|dw|s||||d^389^^0^0^s~m^11319^Ragefire Shaman^0^s
aw5|Aboriginal Gloves|dw|sr||||d^389^^0^0^s~m^3632^Deviate Creeper^0^s
aw7|Aboriginal Loincloth|Rdw|sr||||d^43^^0^0^s~d^389^^0^0^s
aw8|Aboriginal Robe|Rdw|sr||||d^43^Lady Anacondra^4.44^0^s~m^3840^Druid of the Fang^0^s
awa|Ritual Bands|dw|sr||||d^43^^0^0^s~m^3637^Deviate Guardian^0^s
awc|Ritual Gloves|dw|sr||||d^43^Verdan the Everliving^4.76^0^s~d^43^Lord Cobrahn^4.55^0^s
awd|Ritual Leggings|Rdw|sr||||d^43^Kresh^4.76^0^s~m^3809^Ashenvale Bear^0^s
awe|Ritual Amice|dw|s||||d^48^^0^0^s~m^4798^Fallenroot Shadowstalker^0^s
awg|Wizardweave Robe|c|s||||c^Tailoring^255^18446^f
awi|Wizardweave Turban|c|s||||c^Tailoring^260^18450^f
awj|Ritual Belt|Rdw|sr||||d^43^^0^0^s~m^3840^Druid of the Fang^0^s
awk|Wizardweave Leggings|c|||||c^Tailoring^230^18421^f
awm|Cloak of Fire|c|||||c^Tailoring^235^18422^f
awo|Robe of Winter Night|c|s||||c^Tailoring^245^18436^f
awp|Mooncloth Leggings|c|||||c^Tailoring^245^18440^f
awr|Mooncloth Shoulders|c|||||c^Tailoring^275^18448^f
awt|Ghostweave Vest|c|||||c^Tailoring^225^18416^f
aww|Ghostweave Pants|c|||||c^Tailoring^245^18441^f
awx|Cursed Felblade|d|s||||d^389^Taragaman the Hungerer^50^0^s
awy|Gloves of Spell Mastery|w|||||w^0^0^k
awz|Cavedweller Bracers|d|s||||d^389^Jergosh the Invoker^26.67^0^s
ax0|Crystalline Cuffs|d|s||||d^389^Taragaman the Hungerer^33.33^0^s
ax1|Subterranean Cape|d|s||||d^389^Taragaman the Hungerer^16.67^0^s
ax2|Robe of Evocation|d|s||||d^389^Jergosh the Invoker^46.67^0^s
ax3|Chanting Blade|d|s||||d^389^Jergosh the Invoker^26.67^0^s~d^389^Bazzalan^3.33^0^s
ax4|Robe of the Archmage|c|||||c^Tailoring^295^18457^f
ax5|Robe of the Void|c|||||c^Tailoring^295^18458^f
ax6|Truefaith Vestments|c|||||c^Tailoring^295^18456^f
ax9|Pagan Mantle|dw|s||||d^48^^0^0^s~m^12856^Ashenvale Outrunner^0^s
axc|Pagan Bands|Rdw|sr||||d^43^Lord Cobrahn^4.76^0^s~m^3840^Druid of the Fang^0^s
axg|Pagan Belt|dw|sr||||d^43^^0^0^s~d^48^^0^0^s
axl|Aboriginal Shoulder Pads|Rdw|s||||d^43^^0^0^s~m^3636^Deviate Ravager^0^s
axm|Buccaneer's Mantle|wx|s||||m^1417^Young Wetlands Crocolisk^0^s~m^565^Rabid Dire Wolf^0^s
axp|Buccaneer's Cord|Rdw|sr||||d^33^Rethilgore^5.56^0^s~d^33^Commander Springvale^5^0^s
axu|Watcher's Cap|Rdw|sr||||m^3757^Xavian Hellcaller^0^s~m^4101^Screeching Roguefeather^0^s
ay2|Raincaller Mantle|Rdw|sr||||d^47^^0^0^s~d^48^^0^0^s
ay5|Raincaller Cap|Rdw|sr||||d^47^Agathelos the Raging^6.9^0^s~m^4147^Saltstone Basilisk^0^s
ay9|Raincaller Pants|Rdw|sr||||d^47^^0^0^s~m^4140^Scorpid Reaver^0^s
b20|Eternal Chestguard|rw|r||||d^249^Onyxia^0.83^1^k
b21|Eternal Boots|drw|sr||||m^260787^NPC 260787^0^s~m^267535^NPC 267535^0^s
b22|Eternal Bindings|drwx|r||||d^249^Onyxia^0.83^1^k~d^329^Ramstein the Gorger^0.19^0^k
b23|Eternal Cloak|drwx|sr||||m^249229^Felguard Sentinel^0^s~m^250023^Blackmaw Thrall^0^s
b24|Eternal Crown|drw|r||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
b25|Eternal Gloves|drw|r||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
b26|Eternal Sarong|drw|r||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
b27|Eternal Spaulders|drw|sr||||m^260152^NPC 260152^0^s~d^249^Onyxia^0.83^1^k
b29|Eternal Cord|drwx|sr||||d^249^Onyxia^0.83^1^k~d^329^Ramstein the Gorger^0.19^0^k
b2c|Freezing Lich Robes|d|s||||d^289^Ras Frostwhisperer^22.22^0^s
b30|Mystic's Slippers|dw|s||||d^43^^0^0^s~d^389^^0^0^s
b31|Mystic's Cape|dw|s||||d^389^Bazzalan^3.33^0^s~m^11322^Searing Blade Cultist^0^s
b32|Mystic's Bracelets|Rdw|s||||d^43^^0^0^s~d^389^^0^0^s
b33|Mystic's Gloves|Rdw|s||||d^43^^0^0^s~m^3840^Druid of the Fang^0^s
b34|Mystic's Shoulder Pads|Rw|s||||m^3374^Bael'dun Excavator^0^s~m^3263^Bristleback Geomancer^0^s
b35|Mystic's Wrap|dw|s||||d^48^^0^0^s~m^4807^Blackfathom Myrmidon^0^s
b36|Mystic's Woolies|Rdw|s||||d^43^Lord Cobrahn^4.76^0^s~m^3840^Druid of the Fang^0^s
b37|Mystic's Robe|dw|s||||m^4805^Blackfathom Sea Witch^0^s~m^3924^Thistlefur Shaman^0^s
b38|Sanguine Armor|dw|s||||d^47^^0^0^s~m^3834^Crazed Ancient^0^s
b39|Sanguine Belt|dw|s||||d^48^Old Serra'kis^2.38^0^s~d^47^^0^0^s
b3a|Sanguine Sandals|dw|s||||d^47^^0^0^s~d^48^^0^0^s
b3b|Sanguine Cuffs|dw|s||||d^48^^0^0^s~m^4798^Fallenroot Shadowstalker^0^s
b3c|Sanguine Cape|dw|s||||d^43^Skum^5.13^0^s~d^43^Lady Anacondra^4.55^0^s
b3d|Sanguine Handwraps|dw|s||||d^47^^0^0^s~d^48^Twilight Lord Kelris^0^0^s
b3e|Sanguine Mantle|dw|s||||d^47^^0^0^s~m^4520^Razorfen Geomancer^0^s
b3x|Resilient Mantle|Rdw|s||||m^4142^Sparkleshell Tortoise^0^s~R^4438^Razorfen Spearhide^0^s
b3y|Resilient Tunic|Rdw|s||||m^4422^Agathelos the Raging^0^s~m^4666^Burning Blade Felsworn^0^s
b3z|Resilient Boots|Rdw|s||||m^3755^Xavian Felsworn^0^s~m^4154^Salt Flats Scavenger^0^s
b40|Resilient Cape|dw|s||||d^48^^0^0^s~m^4114^Gravelsnout Forager^0^s
b41|Resilient Cap|Rdw|s||||m^4130^Silithid Searcher^0^s~m^4142^Sparkleshell Tortoise^0^s
b42|Resilient Bands|dw|s||||d^47^Aggem Thorncurse^3.33^0^s~m^3808^Forsaken Dark Stalker^0^s
b43|Resilient Handgrips|Rdw|s||||m^4142^Sparkleshell Tortoise^0^s~m^4147^Saltstone Basilisk^0^s
b44|Resilient Leggings|Rdw|s||||d^47^Charlga Razorflank^3.45^0^s~m^4641^Magram Windchaser^0^s
b45|Resilient Robe|Rdw|s||||m^4139^Scorpid Terror^0^s~m^4151^Saltstone Crystalhide^0^s
b46|Resilient Cord|dw|s||||d^47^^0^0^s~m^4623^Quilguard Champion^0^s
b47|Stonecloth Vest|wx|s||||m^7345^Splinterbone Captain^0^s
b48|Stonecloth Boots|dw|s||||d^129^^0^0^s~m^4143^Sparkleshell Snapper^0^s
b49|Stonecloth Cape|Rdw|s||||m^3806^Forsaken Infiltrator^0^s~m^4139^Scorpid Terror^0^s
b4a|Stonecloth Circlet|wx|s||||m^4379^Darkmist Silkspinner^0^s
b4b|Stonecloth Gloves|dw|s||||d^129^Tuten'kash^11.11^0^s~m^7329^Withered Quilguard^0^s
b4c|Stonecloth Epaulets|dwx|s||||m^4640^Magram Wrangler^0^s~m^4151^Saltstone Crystalhide^0^s
b4e|Stonecloth Belt|dw|s||||m^4651^Gelkis Earthcaller^0^s~m^7329^Withered Quilguard^0^s
b4f|Stonecloth Britches|dwx|s||||d^129^^0^0^s~m^7328^Withered Reaver^0^s
b4g|Stonecloth Bindings|dw|s||||m^7332^Withered Spearhide^0^s~m^7873^Razorfen Battleguard^0^s
b4i|Silksand Boots|dwx|s||||d^129^^0^0^s~m^4716^Slitherblade Tidehunter^0^s
b4j|Silksand Bracers|wx|s||||m^7344^Splinterbone Warrior^0^s
b4k|Silksand Cape|dwx|s||||d^129^Mordresh Fire Eye^10^0^s~m^4344^Mottled Drywallow Crocolisk^0^s
b4l|Silksand Circlet|w|s||||m^5428^Roc^0^s
b4m|Silksand Gloves|wx|s||||m^5229^Gordunni Ogre^0^s~m^5237^Gordunni Ogre Mage^0^s
b4n|Silksand Shoulder Pads|wx|s||||m^7348^Thorn Eater Ghoul^0^s~m^11781^Ambershard Crusher^0^s
b4o|Silksand Legwraps|w|s||||m^4324^Searing Whelp^0^s~m^5337^Hatecrest Siren^0^s
b4q|Silksand Girdle|dwx|s||||d^129^Glutton^10^0^s~m^7335^Death's Head Geomancer^0^s
b4t|Windchaser Cuffs|w|s||||m^5650^Sandfury Witch Doctor^0^s~m^5251^Woodpaw Trapper^0^s
b4u|Windchaser Cloak|dw|s||||d^349^^0^0^s~m^5254^Woodpaw Mystic^0^s
b4v|Windchaser Handguards|dw|s||||d^349^^0^0^s~m^5237^Gordunni Ogre Mage^0^s
b4w|Windchaser Amice|dw|s||||d^349^^0^0^s~m^5649^Sandfury Blood Drinker^0^s
b4x|Windchaser Woolies|w|s||||m^5247^Zukk'ash Tunneler^0^s~m^5650^Sandfury Witch Doctor^0^s
b4z|Windchaser Cinch|w|s||||m^5648^Sandfury Shadowcaster^0^s~m^7855^Southsea Pirate^0^s
b50|Windchaser Coronet|w|s||||m^5649^Sandfury Blood Drinker^0^s~m^5650^Sandfury Witch Doctor^0^s
b51|Venomshroud Vest|dw|s||||m^6518^Tar Lurker^0^s~m^255347^Legashi Slayer^0^s
b52|Venomshroud Boots|w|s||||m^5485^Thistleshrub Rootshaper^0^s~m^6193^Spitelash Screamer^0^s
b53|Venomshroud Armguards|w|s||||m^7856^Southsea Freebooter^0^s~m^7883^Andre Firebeard^0^s
b54|Venomshroud Cape|dw|s||||d^209^Hydromancer Velratha^4.55^0^s~m^7246^Sandfury Shadowhunter^0^s
b55|Venomshroud Mask|dw|s||||m^9477^Cloned Ooze^0^s~m^12258^Razorlash^0^s
b56|Venomshroud Mitts|w|s||||m^255262^NPC 255262^0^s
b57|Venomshroud Mantle|w|s||||m^5431^Surf Glider^0^s~m^7274^Sandfury Executioner^0^s
b58|Venomshroud Leggings|dw|s||||d^349^Princess Theradras^0.19^0^k
b59|Venomshroud Silk Robes|dw|||||d^230^Plugger Spazzring^0.2^0^k~d^349^Princess Theradras^0.19^0^k
b5a|Venomshroud Belt|w|s||||m^5461^Sea Elemental^0^s~m^5474^Dunemaul Brute^0^s
b5b|Highborne Footpads|dw|s||||m^6516^Un'Goro Thunderer^0^s~m^7113^Jaedenar Guardian^0^s
b5c|Highborne Bracelets|dw|s||||m^6510^Bloodpetal Flayer^0^s~d^349^Princess Theradras^0.19^0^k
b5d|Highborne Crown|dwx|s||||m^7445^Elder Shardtooth^0^s~m^11444^Gordok Mage-Lord^0^s
b5e|Highborne Cloak|dw|s||||m^6513^Un'Goro Stomper^0^s~m^255377^NPC 255377^0^s
b5f|Highborne Gloves|dw|s||||m^6201^Legashi Rogue^0^s~m^9164^Elder Diemetradon^0^s
b5g|Highborne Pauldrons|dw|s||||m^11440^Gordok Enforcer^0^s~m^11462^Warpwood Treant^0^s
b5h|Highborne Robes|dwx|s||||m^11450^Gordok Reaver^0^s~m^11734^Hive'Regal Hive Lord^0^s
b5i|Highborne Cord|dw|||||d^349^Princess Theradras^0.19^0^k
b5k|Elunarian Vest|drw|||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
b5l|Elunarian Cuffs|dwx|s||||m^7432^Frostsaber Stalker^0^s~m^11450^Gordok Reaver^0^s
b5m|Elunarian Boots|dwx|s||||m^11448^Gordok Warlock^0^s~d^289^Jandice Barov^0.47^0^k
b5n|Elunarian Cloak|dwx|s||||m^7101^Warpwood Shredder^0^s~m^11738^Sand Skitterer^0^s
b5o|Elunarian Diadem|dw|||||d^289^Jandice Barov^0.47^0^k~d^329^Ramstein the Gorger^0.19^0^k
b5r|Elunarian Spaulders|dw|s||||m^11475^Eldreth Phantasm^0^s~d^289^Jandice Barov^0.47^0^k
b5s|Elunarian Silk Robes|drw|||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
b5t|Elunarian Belt|dwx|s||||d^289^Jandice Barov^0.47^0^k~d^329^Ramstein the Gorger^0.19^0^k
b6u|Frostbite Girdle|d|s||||d^289^^0^0^s~d^289^Ras Frostwhisperer^16.67^0^k
b6v|Death's Clutch|d|s||||d^289^Ras Frostwhisperer^22.22^0^s
b7e|Maelstrom Leggings|d|s||||d^289^^0^0^s~d^289^Ras Frostwhisperer^16.67^0^k
b7h|Boneclenched Gauntlets|d|s||||d^289^Ras Frostwhisperer^22.22^0^s
b7k|Rattlecage Buckler|d|s||||d^289^Rattlegore^22.22^0^s
b7s|Bonebrace Hauberk|w|||||w^0^0^k
b7u|Deadwalker Mantle|d|s||||d^289^Rattlegore^0^0^s
b7v|Bone Ring Helm|d|s||||d^289^Rattlegore^11.11^0^s
b81|Ghostloom Leggings|d|s||||d^289^Jandice Barov^0^0^s
b84|Royal Cap Spaulders|d|s||||d^289^Jandice Barov^28.57^0^s
b85|Boots of Avoidance|dw|s||||d^349^^0^0^s~m^11791^Putridus Trickster^0^s
b88|Stockade Pauldrons|u|||||
b89|Sash of Mercy|w|||||w^0^0^k
b8a|Cloudkeeper Legplates|w|||||w^0^0^k
b8b|Alcor's Sunrazor|wx|s||||x^16885^Heavy Junkbox^k~w^0^0^k
b8d|The Lion Horn of Stormwind|w|||||w^0^0^k
b8e|Lady Maye's Pendant|w|||||w^0^0^k
b8f|Prospector's Sash|dw|s||||d^43^^0^0^s~d^389^^0^0^s
b8g|Prospector's Boots|dw|s||||d^43^Kresh^4.76^0^s~d^43^Lord Pythas^4.55^0^s
b8h|Prospector's Cuffs|dw|s||||d^389^Oggleflint^6.67^0^s~d^43^^0^0^s
b8i|Prospector's Chestpiece|dw|s||||d^48^^0^0^s~m^4805^Blackfathom Sea Witch^0^s
b8j|Prospector's Cloak|dw|s||||d^43^Skum^5.13^0^s~d^43^Lord Cobrahn^4.76^0^s
b8k|Prospector's Mitts|Rdw|s||||d^43^^0^0^s~m^3840^Druid of the Fang^0^s
b8l|Prospector's Woolies|Rdw|s||||d^43^^0^0^s~m^5056^Deviate Dreadfang^0^s
b8m|Prospector's Pads|dw|s||||d^47^^0^0^s~d^48^^0^0^s
b8n|Bristlebark Belt|dw|s||||m^3840^Druid of the Fang^0^s~m^4805^Blackfathom Sea Witch^0^s
b8o|Bristlebark Boots|dw|s||||d^43^^0^0^s~d^48^^0^0^s
b8p|Bristlebark Bindings|Rdw|s||||d^43^Mutanus the Devourer^5.13^0^s~d^48^^0^0^s
b8q|Bristlebark Blouse|dw|s||||m^4023^Bloodfury Roguefeather^0^s~m^3810^Elder Ashenvale Bear^0^s
b8r|Bristlebark Cape|dw|s||||d^43^Lord Cobrahn^4.76^0^s~d^43^Kresh^4.76^0^s
b8s|Bristlebark Gloves|dw|s||||d^48^Geilhast^3.7^0^s~m^4805^Blackfathom Sea Witch^0^s
b8t|Bristlebark Amice|dw|s||||d^47^^0^0^s~m^4050^Cenarion Caretaker^0^s
b8u|Bristlebark Britches|Rdw|s||||d^48^^0^0^s~m^4042^Singed Basilisk^0^s
b8x|Skullsmoke Pants|d|s||||d^289^Vectus^0^0^s
b8y|Dokebi Cord|Rdw|s||||m^4623^Quilguard Champion^0^s~m^3932^Bloodtooth Guard^0^s
b8z|Dokebi Boots|Rdw|s||||d^47^Overlord Ramtusk^3.33^0^s~m^4124^Needles Cougar^0^s
b90|Dokebi Bracers|dw|s||||d^47^^0^0^s~d^48^^0^0^s
b91|Dokebi Chestguard|Rdw|s||||m^4422^Agathelos the Raging^0^s~d^90^Mekgineer Thermaplugg^0.43^0^k
b92|Dokebi Cape|dw|s||||d^48^^0^0^s~m^4799^Fallenroot Hellcaller^0^s
b93|Dokebi Gloves|Rdw|s||||m^4140^Scorpid Reaver^0^s~m^4539^Greater Kraul Bat^0^s
b94|Dokebi Hat|dw|s||||m^4644^Magram Marauder^0^s~m^4692^Dread Swoop^0^s
b95|Dokebi Leggings|Rdw|s||||m^4623^Quilguard Champion^0^s~m^3803^Severed Keeper^0^s
b97|Dokebi Mantle|Rdw|s||||m^4104^Screeching Windcaller^0^s~m^4147^Saltstone Basilisk^0^s
b98|Hawkeye's Cord|dwx|s||||m^7328^Withered Reaver^0^s~m^7329^Withered Quilguard^0^s
b99|Hawkeye's Shoes|dwx|s||||d^129^^0^0^s~m^4379^Darkmist Silkspinner^0^s
b9a|Hawkeye's Bracers|dw|s||||d^129^^0^0^s~m^4144^Sparkleshell Borer^0^s
b9b|Hawkeye's Helm|wx|s||||m^7726^Grimtotem Naturalist^0^s
b9c|Hawkeye's Tunic|wx|s||||m^7341^Skeletal Frostweaver^0^s~m^7345^Splinterbone Captain^0^s
b9d|Hawkeye's Cloak|dw|s||||m^7329^Withered Quilguard^0^s~m^4376^Darkmist Spider^0^s
b9e|Hawkeye's Gloves|dwx|s||||m^7329^Withered Quilguard^0^s~m^7337^Death's Head Necromancer^0^s
b9f|Hawkeye's Breeches|wx|s||||m^7348^Thorn Eater Ghoul^0^s
b9g|Hawkeye's Epaulets|wx|s||||m^7352^Frozen Soul^0^s~m^11561^Undead Ravager^0^s
b9i|Warden's Waistband|wx|s||||m^11686^Ghostly Raider^0^s~m^262477^Cinderscale Warrior^0^s
b9k|Warden's Wristbands|wx|s||||m^5253^Woodpaw Brute^0^s~m^5616^Wastewander Thief^0^s
b9l|Warden's Wraps|dw|s||||d^209^^0^0^s~m^5650^Sandfury Witch Doctor^0^s
b9m|Warden's Cloak|dwx|s||||d^129^Mordresh Fire Eye^10^0^s~m^7341^Skeletal Frostweaver^0^s
b9n|Warden's Mantle|w|s||||m^7726^Grimtotem Naturalist^0^s~m^11777^Shadowshard Rumbler^0^s
b9o|Warden's Wizard Hat|dw|s||||d^349^Razorlash^22.22^0^s~m^5649^Sandfury Blood Drinker^0^s
b9p|Warden's Woolies|w|s||||m^5334^Hatecrest Myrmidon^0^s~m^5648^Sandfury Shadowcaster^0^s
b9q|Warden's Gloves|w|s||||m^4680^Doomwarder Captain^0^s~m^5232^Gordunni Brute^0^s
b9r|Hawkeye's Buckler|dwx|s||||m^7337^Death's Head Necromancer^0^s~d^90^Mekgineer Thermaplugg^0.43^0^k
b9s|Dokebi Buckler|Rdw|s||||m^4623^Quilguard Champion^0^s~d^90^Grubbis^0.39^0^k
b9v|Bloodmail Hauberk|d|s||||d^289^Doctor Theolen Krastinov^0^0^s~d^289^Lord Alexei Barov^0^0^s
b9w|Bloodmail Legguards|d|s||||d^289^Doctor Theolen Krastinov^0^0^s~d^289^The Ravenian^0^0^s
b9y|Bloodmail Belt|d|s||||d^289^Instructor Malicia^0^0^s~d^289^Doctor Theolen Krastinov^0^0^s
b9z|Bloodmail Gauntlets|d|s||||d^289^Doctor Theolen Krastinov^0^0^s~d^289^Lorekeeper Polkelt^0^0^s
ba0|Bloodmail Boots|d|s||||d^289^Lord Alexei Barov^25^0^s~d^289^Instructor Malicia^0^0^s
ba4|Deathbone Girdle|d|s||||d^289^Instructor Malicia^0^0^s~d^289^Doctor Theolen Krastinov^0^0^s
ba5|Deathbone Sabatons|d|s||||d^289^Instructor Malicia^0^0^s~d^289^Doctor Theolen Krastinov^0^0^s
ba6|Deathbone Gauntlets|d|s||||d^289^Doctor Theolen Krastinov^12.5^0^s~d^289^Lord Alexei Barov^12.5^0^s
ba7|Deathbone Legguards|d|s||||d^289^Doctor Theolen Krastinov^0^0^s~d^289^Lord Alexei Barov^0^0^s
ba8|Deathbone Chestplate|d|s||||d^289^Instructor Malicia^0^0^s~d^289^Doctor Theolen Krastinov^0^0^s
baa|Necropile Robe|d|s||||d^289^Instructor Malicia^0^0^s~d^289^Doctor Theolen Krastinov^0^0^s
bad|Necropile Cuffs|d|s||||d^289^Doctor Theolen Krastinov^0^0^s~d^289^Lord Alexei Barov^0^0^s
baf|Necropile Boots|d|s||||d^289^Lord Alexei Barov^0^0^s~d^289^Lady Illucia Barov^0^0^s
bag|Necropile Leggings|d|s||||d^289^Doctor Theolen Krastinov^12.5^0^s~d^289^Lord Alexei Barov^0^0^s
bah|Necropile Mantle|d|s||||d^289^Doctor Theolen Krastinov^0^0^s~d^289^The Ravenian^0^0^s
bak|Cadaverous Belt|d|s||||d^289^Doctor Theolen Krastinov^12.5^0^s~d^289^Lord Alexei Barov^12.5^0^s
bal|Cadaverous Armor|d|s||||d^289^Doctor Theolen Krastinov^0^0^s~d^289^Lord Alexei Barov^0^0^s
bam|Cadaverous Leggings|d|s||||d^289^Instructor Malicia^0^0^s~d^289^Doctor Theolen Krastinov^0^0^s
bao|Cadaverous Gloves|d|s||||d^289^Doctor Theolen Krastinov^0^0^s~d^289^The Ravenian^0^0^s
bap|Cadaverous Walkers|d|s||||d^289^Instructor Malicia^25^0^s~d^289^Doctor Theolen Krastinov^0^0^s
bb0|Scorpashi Sash|dw|s||||d^209^^0^0^s~m^12220^Constrictor Vine^0^s
bb1|Scorpashi Slippers|dw|s||||d^209^^0^0^s~m^5648^Sandfury Shadowcaster^0^s
bb2|Scorpashi Wristbands|w|s||||m^5650^Sandfury Witch Doctor^0^s~m^7858^Southsea Swashbuckler^0^s
bb3|Scorpashi Breastplate|w|s||||m^5461^Sea Elemental^0^s~m^6514^Un'Goro Gorilla^0^s
bb4|Scorpashi Cape|dw|s||||d^209^^0^0^s~m^5650^Sandfury Witch Doctor^0^s
bb6|Scorpashi Skullcap|w|s||||w^45^51^k
bb7|Scorpashi Leggings|w|s||||m^5458^Centipaar Worker^0^s~m^5462^Sea Spray^0^s
bb8|Scorpashi Shoulder Pads|w|s||||m^7246^Sandfury Shadowhunter^0^s~m^5481^Thistleshrub Dew Collector^0^s
bba|Keeper's Hooves|dw|s||||m^7112^Jaedenar Cultist^0^s~d^349^Princess Theradras^0.19^0^k
bbb|Keeper's Bindings|w|s||||m^11784^Theradrim Guardian^0^s~m^255373^NPC 255373^0^s
bbd|Keeper's Cloak|w|s||||m^7269^Scarab^0^s~m^255377^NPC 255377^0^s
bbe|Keeper's Gloves|dw|s||||m^5485^Thistleshrub Rootshaper^0^s~d^349^Princess Theradras^0.19^0^k
bbg|Keeper's Woolies|dw|||||d^349^Princess Theradras^0.19^0^k
bbh|Keeper's Mantle|dw|||||d^349^Princess Theradras^0.19^0^k
bbi|Pridelord Armor|dwx|s||||m^11448^Gordok Warlock^0^s~d^289^Marduk Blackpool^0.02^0^k
bbj|Pridelord Boots|dwx|s||||m^249053^Hyjal Owl^0^s~d^230^Plugger Spazzring^0.2^0^k
bbk|Pridelord Bands|dw|s||||m^7450^Ragged Owlbeast^0^s~d^349^Princess Theradras^0.19^0^k
bbl|Pridelord Cape|dw|s||||m^4374^Strashaz Hydra^0^s~m^7108^Jadefire Betrayer^0^s
bbm|Pridelord Girdle|dw|s||||m^6499^Ironhide Devilsaur^0^s~m^258668^NPC 258668^0^s
bbn|Pridelord Gloves|dwx|s||||m^11462^Warpwood Treant^0^s~m^11738^Sand Skitterer^0^s
bbo|Pridelord Halo|dwx|s||||m^7445^Elder Shardtooth^0^s~d^230^Plugger Spazzring^0.2^0^k
bbp|Pridelord Pants|dwx|s||||d^429^^0^0^s~m^7440^Winterfall Den Watcher^0^s
bbq|Pridelord Pauldrons|dwx|s||||m^7448^Chillwind Chimaera^0^s~m^11441^Gordok Brute^0^s
bbs|Indomitable Vest|drw|||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
bbu|Indomitable Armguards|dwx|s||||m^279811^NPC 279811^0^s~d^289^Marduk Blackpool^0.02^0^k
bbv|Indomitable Cloak|dwx|s||||m^7439^Winterfall Shaman^0^s~m^13136^Hive'Ashi Drone^0^s
bbw|Indomitable Belt|dwx|||||d^289^Jandice Barov^0.47^0^k~d^329^Ramstein the Gorger^0.19^0^k
bc0|Indomitable Epaulets|dwx|s||||d^289^Jandice Barov^0.47^0^k~d^329^Ramstein the Gorger^0.19^0^k
bcy|War Paint Anklewraps|dw|s||||d^43^Verdan the Everliving^4.76^0^s~d^389^^0^0^s
bcz|War Paint Bindings|dw|s||||d^43^Lady Anacondra^4.44^0^s~m^3640^Evolving Ectoplasm^0^s
bd0|War Paint Cloak|dw|s||||d^389^Taragaman the Hungerer^6.67^0^s~m^3245^Ornery Plainstrider^0^s
bd1|War Paint Waistband|Rdw|s||||d^43^^0^0^s~d^389^^0^0^s
bd2|War Paint Gloves|Rdw|s||||d^43^^0^0^s~d^389^^0^0^s
bd3|War Paint Legguards|Rdw|s||||d^43^Lady Anacondra^4.44^0^s~m^3840^Druid of the Fang^0^s
bd4|War Paint Shoulder Pads|Rdw|s||||d^43^^0^0^s~m^5761^Deviate Shambler^0^s
bd5|War Paint Shield|dw|s||||d^43^^0^0^s~m^3840^Druid of the Fang^0^s
bd6|War Paint Chestpiece|dw|s||||d^43^^0^0^s~d^48^^0^0^s
bdi|Hulking Boots|dw|s||||d^43^Lord Serpentis^0^0^s~d^48^^0^0^s
bdj|Hulking Bands|Rdw|s||||d^43^^0^0^s~d^48^^0^0^s
bdk|Hulking Chestguard|dw|s||||d^47^^0^0^s~m^4109^Highperch Consort^0^s
bdl|Hulking Cloak|dw|s||||d^43^^0^0^s~m^3840^Druid of the Fang^0^s
bdm|Hulking Belt|Rdw|s||||d^43^^0^0^s~d^48^^0^0^s
bdn|Hulking Gauntlets|Rdw|s||||d^43^Kresh^4.76^0^s~m^3840^Druid of the Fang^0^s
bdo|Hulking Leggings|dw|s||||d^48^Geilhast^3.7^0^s~m^4805^Blackfathom Sea Witch^0^s
bdp|Hulking Spaulders|dw|s||||d^48^Lady Sarevess^4^0^s~d^48^Geilhast^3.7^0^s
bdq|Slayer's Cuffs|dw|s||||m^4825^Aku'mai Snapjaw^0^s~m^3825^Ghostpaw Alpha^0^s
bdr|Slayer's Surcoat|Rdw|s||||m^4143^Sparkleshell Snapper^0^s~m^4713^Slitherblade Warrior^0^s
bds|Slayer's Cape|dw|s||||d^48^Aku'mai^1.96^0^s~d^47^^0^0^s
bdt|Slayer's Skullcap|Rdw|s||||m^4150^Saltstone Gazer^0^s~m^4158^Salt Flats Vulture^0^s
bdu|Slayer's Gloves|Rdw|s||||d^47^Roogug^8^0^s~R^4438^Razorfen Spearhide^0^s
bdv|Slayer's Sash|dw|s||||m^4101^Screeching Roguefeather^0^s~m^4512^Rotting Agam'ar^0^s
bdx|Slayer's Pants|Rdw|s||||d^47^Agathelos the Raging^3.45^0^s~m^4532^Razorfen Beastmaster^0^s
bdy|Slayer's Shoulder Pads|Rdw|s||||d^47^^0^0^s~m^4623^Quilguard Champion^0^s
bdz|Enduring Bracers|dw|s||||m^4140^Scorpid Reaver^0^s~m^4143^Sparkleshell Snapper^0^s
be0|Enduring Breastplate|wx|s||||m^7347^Boneflayer Ghoul^0^s~m^7352^Frozen Soul^0^s
be2|Enduring Boots|dwx|s||||m^4343^Drywallow Snapper^0^s~m^7328^Withered Reaver^0^s
be3|Enduring Cape|Rdw|s||||m^4154^Salt Flats Scavenger^0^s~m^4101^Screeching Roguefeather^0^s
be4|Enduring Gauntlets|dw|s||||m^7329^Withered Quilguard^0^s~d^90^Mekgineer Thermaplugg^0.43^0^k
be5|Enduring Circlet|wx|s||||x^6827^Box of Supplies^k~w^33^40^k
be6|Enduring Breeches|dwx|s||||m^7335^Death's Head Geomancer^0^s~d^90^Mekgineer Thermaplugg^0.43^0^k
be7|Enduring Pauldrons|wx|s||||m^7347^Boneflayer Ghoul^0^s
be8|Ravager's Armor|dw|s||||d^209^^0^0^s~m^5649^Sandfury Blood Drinker^0^s
be9|Ravager's Sandals|dw|s||||d^349^^0^0^s~m^5232^Gordunni Brute^0^s
bea|Ravager's Armguards|wx|s||||m^4411^Darkfang Lurker^0^s~m^5229^Gordunni Ogre^0^s
beb|Ravager's Cloak|wx|s||||m^4360^Mirefin Warrior^0^s~m^4362^Mirefin Coastrunner^0^s
bec|Ravager's Handwraps|wx|s||||m^11687^Ghostly Marauder^0^s~m^11561^Undead Ravager^0^s
bed|Ravager's Cord|wx|s||||m^7348^Thorn Eater Ghoul^0^s
bee|Ravager's Crown|w|s||||m^5234^Gordunni Mauler^0^s~m^7855^Southsea Pirate^0^s
bef|Ravager's Woolies|dw|s||||d^349^^0^0^s~m^5335^Hatecrest Screamer^0^s
beg|Ravager's Mantle|dw|s||||d^209^Hydromancer Velratha^4.55^0^s~m^5287^Longtooth Howler^0^s
beh|Ravager's Shield|w|s||||m^4328^Firemane Scalebane^0^s~m^5650^Sandfury Witch Doctor^0^s
bei|Khan's Bindings|dw|s||||d^349^^0^0^s~m^7857^Southsea Dock Worker^0^s
bek|Khan's Buckler|w|s||||m^255309^NPC 255309^0^s
bel|Khan's Cloak|w|s||||m^5419^Glasshide Basilisk^0^s~m^7725^Grimtotem Raider^0^s
bem|Khan's Gloves|dw|s||||d^349^^0^0^s~m^5245^Zukk'ash Wasp^0^s
ben|Khan's Belt|w|s||||m^5650^Sandfury Witch Doctor^0^s~m^7246^Sandfury Shadowhunter^0^s
beo|Khan's Greaves|dw|s||||d^349^^0^0^s~m^12220^Constrictor Vine^0^s
beq|Khan's Legguards|w|s||||m^5649^Sandfury Blood Drinker^0^s~m^6193^Spitelash Screamer^0^s
ber|Khan's Mantle|dw|s||||d^209^^0^0^s~d^349^^0^0^s
bes|Protector Armguards|w|s||||m^7154^Deadwood Gardener^0^s~m^9165^Fledgling Pterrordax^0^s
bet|Protector Breastplate|dw|||||d^230^Plugger Spazzring^0.2^0^k~d^349^Princess Theradras^0.19^0^k
bev|Protector Cape|dw|s||||d^349^^0^0^s~m^7855^Southsea Pirate^0^s
bex|Protector Waistband|dw|s||||m^12206^Primordial Behemoth^0^s~d^349^Princess Theradras^0.19^0^k
bey|Protector Ankleguards|dw|s||||m^6196^Spitelash Myrmidon^0^s~m^6514^Un'Goro Gorilla^0^s
bez|Protector Helm|dw|s||||m^7157^Deadwood Avenger^0^s~m^236874^Legashi Hellraiser^0^s
bf2|Bloodlust Breastplate|dwx|s||||m^260826^Zarrat Wormwing^0^s~d^289^Marduk Blackpool^0.02^0^k
bf3|Bloodlust Boots|dwx|s||||m^11444^Gordok Mage-Lord^0^s~m^11459^Ironbark Protector^0^s
bf4|Bloodlust Buckler|dwx|s||||m^255347^Legashi Slayer^0^s~d^289^Marduk Blackpool^0.02^0^k
bf5|Bloodlust Cape|dw|s||||m^7107^Jadefire Trickster^0^s~m^9167^Frenzied Pterrordax^0^s
bf6|Bloodlust Gauntlets|dw|s||||m^11464^Warpwood Tangler^0^s~m^12178^Tortured Druid^0^s
bf9|Bloodlust Britches|dwx|s||||m^247237^Blackmaw Berserker^0^s~m^250023^Blackmaw Thrall^0^s
bfa|Bloodlust Epaulets|dwx|s||||m^11441^Gordok Brute^0^s~d^230^Plugger Spazzring^0.2^0^k
bfb|Bloodlust Bracelets|dw|||||d^349^Princess Theradras^0.19^0^k
bfc|Warstrike Belt|dwx|s||||m^248041^Hyjal Stag^0^s~d^289^Marduk Blackpool^0.02^0^k
bff|Warstrike Chestguard|drw|||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
bfg|Warstrike Buckler|drw|||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
bfh|Warstrike Cape|dwx|s||||m^7437^Cobalt Mageweaver^0^s~m^255347^Legashi Slayer^0^s
bfp|Symbolic Breastplate|dw|s||||d^209^^0^0^s~m^5648^Sandfury Shadowcaster^0^s
bft|Symbolic Crest|dw|s||||d^349^^0^0^s~m^5650^Sandfury Witch Doctor^0^s
bfx|Symbolic Legplates|w|s||||m^4323^Searing Hatchling^0^s~m^4324^Searing Whelp^0^s
bfy|Symbolic Pauldrons|dw|s||||d^209^^0^0^s~m^5648^Sandfury Shadowcaster^0^s
bfz|Symbolic Crown|dw|s||||d^209^^0^0^s~m^4324^Searing Whelp^0^s
bg1|Tyrant's Gauntlets|w|s||||m^4331^Firemane Ash Tail^0^s~m^5648^Sandfury Shadowcaster^0^s
bg2|Tyrant's Armguards|w|s||||m^4329^Firemane Scout^0^s~m^5258^Woodpaw Alpha^0^s
bg3|Tyrant's Chestpiece|w|s||||m^5262^Groddoc Thunderer^0^s~m^5431^Surf Glider^0^s
bg7|Tyrant's Greaves|dw|s||||d^209^^0^0^s~m^5649^Sandfury Blood Drinker^0^s
bg8|Tyrant's Legplates|w|s||||m^5649^Sandfury Blood Drinker^0^s~m^11793^Celebrian Dryad^0^s
bg9|Tyrant's Epaulets|dw|s||||d^209^Nekrum Gutchewer^6.25^0^s~m^5650^Sandfury Witch Doctor^0^s
bga|Tyrant's Shield|w|s||||m^5366^Northspring Windcaller^0^s~m^7246^Sandfury Shadowhunter^0^s
bgb|Tyrant's Helm|w|s||||m^12223^Cavern Lurker^0^s
bgc|Sunscale Chestguard|dw|||||d^230^Plugger Spazzring^0.2^0^k~d^349^Princess Theradras^0.19^0^k
bge|Sunscale Gauntlets|dw|s||||m^255364^NPC 255364^0^s~m^271780^NPC 271780^0^s
bgf|Sunscale Belt|w|s||||m^5462^Sea Spray^0^s~m^255262^NPC 255262^0^s
bgg|Sunscale Sabatons|dw|s||||m^12203^Landslide^0^s~d^349^Princess Theradras^0.19^0^k
bgh|Sunscale Helmet|dw|||||d^349^Princess Theradras^0.19^0^k
bgi|Sunscale Legplates|dw|s||||m^8958^Angerclaw Mauler^0^s~d^349^Princess Theradras^0.19^0^k
bgj|Sunscale Spaulders|dw|||||d^349^Princess Theradras^0.19^0^k~m^6148^Cliff Walker^0^k
bgk|Sunscale Shield|dw|||||d^230^Plugger Spazzring^0.2^0^k~d^349^Princess Theradras^0.19^0^k
bgl|Sunscale Wristguards|w|s||||m^7246^Sandfury Shadowhunter^0^s~m^7857^Southsea Dock Worker^0^s
bgm|Vanguard Breastplate|dwx|||||d^289^Marduk Blackpool^0.02^0^k
bgn|Vanguard Gauntlets|dw|s||||m^7523^Suffering Highborne^0^s~m^9164^Elder Diemetradon^0^s
bgo|Vanguard Girdle|dw|s||||m^6514^Un'Goro Gorilla^0^s~m^7441^Winterfall Totemic^0^s
bgp|Vanguard Sabatons|dw|s||||m^6200^Legashi Satyr^0^s~m^7110^Jadefire Shadowstalker^0^s
bgq|Vanguard Headdress|dwx|s||||m^11450^Gordok Reaver^0^s~m^244530^Tainted Hyjal Bear^0^s
bgr|Vanguard Legplates|dwx|||||d^230^Plugger Spazzring^0.2^0^k~d^289^Marduk Blackpool^0.02^0^k
bgs|Vanguard Pauldrons|dwx|s||||m^7157^Deadwood Avenger^0^s~d^230^Plugger Spazzring^0.2^0^k
bgt|Vanguard Vambraces|dw|||||d^349^Princess Theradras^0.19^0^k
bgu|Warleader's Breastplate|dw|||||d^289^Jandice Barov^0.47^0^k~d^329^Ramstein the Gorger^0.19^0^k
bgv|Warleader's Gauntlets|dwx|s||||m^11448^Gordok Warlock^0^s~d^289^Jandice Barov^0.47^0^k
bgw|Warleader's Belt|dwx|s||||m^14399^Arcane Torrent^0^s~d^289^Marduk Blackpool^0.02^0^k
bgx|Warleader's Greaves|dwx|s||||m^7434^Frostsaber Pride Watcher^0^s~m^13036^Gordok Mastiff^0^s
bgy|Warleader's Crown|dw|s||||d^289^Jandice Barov^0.47^0^k~d^329^Ramstein the Gorger^0.19^0^k
bh0|Warleader's Shoulders|dwx|s||||m^11483^Mana Remnant^0^s~d^289^Jandice Barov^0.47^0^k
bh1|Warleader's Bracers|dwx|||||d^230^Plugger Spazzring^0.2^0^k~d^289^Marduk Blackpool^0.02^0^k
bhy|Saltstone Shield|w|sr||||m^4343^Drywallow Snapper^0^s
bi1|Brutish Gauntlets|dw|sr||||d^209^^0^0^s~m^5308^Rogue Vale Screecher^0^s
bi2|Brutish Belt|Rdw|sr||||d^209^^0^0^s~m^5650^Sandfury Witch Doctor^0^s
bi4|Brutish Legguards|Rdw|sr||||d^349^^0^0^s~m^5456^Centipaar Stinger^0^s
bi6|Brutish Armguards|dw|sr||||d^209^Shadowpriest Sezz'ziz^11.11^0^s~m^5649^Sandfury Blood Drinker^0^s
big|Jade Legplates|dw|sr||||m^6513^Un'Goro Stomper^0^s~m^9166^Pterrordax^0^s
bij|Lofty Armguards|dw|sr||||d^349^Princess Theradras^0^0^s~m^5431^Surf Glider^0^s
bio|Lofty Legguards|dw|sr||||m^7451^Raging Owlbeast^0^s~m^7523^Suffering Highborne^0^s
biq|Lofty Shield|dwx|sr||||m^7455^Winterspring Owl^0^s~d^230^Plugger Spazzring^0.2^0^k
bj5|Warbringer's Legguards|w|sr||||m^5419^Glasshide Basilisk^0^s~m^5649^Sandfury Blood Drinker^0^s
bj7|Warbringer's Shield|w|sr||||m^5431^Surf Glider^0^s~m^5474^Dunemaul Brute^0^s
bj9|Bloodforged Gauntlets|dw|sr||||d^209^^0^0^s~m^5649^Sandfury Blood Drinker^0^s
bjg|Bloodforged Bindings|dw|sr||||d^209^^0^0^s~d^349^^0^0^s
bjo|High Chief's Shield|dwx|sr||||m^7108^Jadefire Betrayer^0^s~d^230^Plugger Spazzring^0.2^0^k
bjq|Glorious Breastplate|dwx|sr||||d^289^Jandice Barov^0.47^0^k~d^329^Ramstein the Gorger^0.19^0^k
bjr|Glorious Gauntlets|dwx|sr||||d^230^Plugger Spazzring^0.2^0^k
bju|Glorious Legplates|dwx|sr||||m^11441^Gordok Brute^0^s~m^11735^Stonelash Scorpid^0^s
bjz|Exalted Harness|rw|r||||d^249^Onyxia^0.83^1^k
bk0|Exalted Gauntlets|drwx|r||||d^249^Onyxia^0.83^1^k~d^329^Ramstein the Gorger^0.19^0^k
bk1|Exalted Girdle|drwx|sr||||m^258516^NPC 258516^0^s~d^249^Onyxia^0.83^1^k
bk2|Exalted Sabatons|drw|sr||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
bk3|Exalted Helmet|drw|sr||||m^256502^NPC 256502^0^s~d^249^Onyxia^0.83^1^k
bk4|Exalted Legplates|drw|r||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
bk5|Exalted Epaulets|drw|r||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
bk7|Exalted Armsplints|drwx|sr||||m^11450^Gordok Reaver^0^s~m^247237^Blackmaw Berserker^0^s
bkr|Primal Belt|Rw|s||||m^3207^Hexed Troll^0^s~m^3206^Voodoo Troll^0^s
bks|Primal Boots|w|s||||m^2231^Pygmy Tide Crawler^0^s~m^2960^Prairie Wolf Alpha^0^s
bkt|Primal Bands|w|s||||m^2960^Prairie Wolf Alpha^0^s~m^3114^Razormane Battleguard^0^s
bku|Primal Buckler|w|s||||m^2189^Vile Sprite^0^s~m^2231^Pygmy Tide Crawler^0^s
bkx|Primal Leggings|Rw|sr||||m^3267^Razormane Water Seeker^0^s~m^2167^Blackwood Pathfinder^0^s
bky|Primal Wraps|w|sr||||m^2163^Thistle Bear^0^s~m^2960^Prairie Wolf Alpha^0^s
bkz|Lupine Cord|Rdw|sr||||d^389^^0^0^s~m^11318^Ragefire Trogg^0^s
bl0|Lupine Slippers|dw|sr||||d^389^^0^0^s~m^3385^Theramore Marine^0^s
bl1|Lupine Cuffs|dw|s||||d^389^^0^0^s~m^3425^Savannah Prowler^0^s
bl2|Lupine Buckler|dw|sr||||d^43^Lady Anacondra^4.44^0^s~d^389^^0^0^s
bl3|Lupine Cloak|dw|s||||d^389^^0^0^s~m^2164^Rabid Thistle Bear^0^s
bl4|Lupine Handwraps|dw|sr||||d^389^Bazzalan^6.67^0^s~d^43^Lord Serpentis^4.88^0^s
bl5|Lupine Leggings|dw|sr||||d^43^Lord Serpentis^4.88^0^s~d^43^Lord Pythas^4.65^0^s
bl7|Lupine Mantle|dw|s||||d^43^Skum^0^0^s~m^3840^Druid of the Fang^0^s
blx|Green Dragonscale Breastplate|c|||||c^Leatherworking^235^19050^f
bly|Green Dragonscale Leggings|c|||||c^Leatherworking^245^19060^f
blz|Red Dragonscale Breastplate|c|||||c^Leatherworking^290^19054^f
bm0|Blue Dragonscale Breastplate|c|||||c^Leatherworking^260^19077^f
bm1|Blue Dragonscale Shoulders|c|||||c^Leatherworking^270^19089^f
bm2|Black Dragonscale Breastplate|c|||||c^Leatherworking^265^19085^f
bm3|Black Dragonscale Shoulders|c|||||c^Leatherworking^270^19094^f
bm4|Black Dragonscale Leggings|c|||||c^Leatherworking^290^19107^f
bm8|Stormshroud Armor|c|||||c^Leatherworking^260^19079^f
bm9|Stormshroud Pants|c|||||c^Leatherworking^250^19067^f
bma|Stormshroud Shoulders|c|||||c^Leatherworking^270^19090^f
bmb|Living Breastplate|c|||||c^Leatherworking^290^19095^f
bmc|Living Leggings|c|||||c^Leatherworking^260^19078^f
bmd|Living Shoulders|c|||||c^Leatherworking^245^19061^f
bme|Devilsaur Leggings|c|s||||c^Leatherworking^290^19097^f
bmf|Devilsaur Gauntlets|c|s||||c^Leatherworking^265^19084^f
bmg|Warbear Harness|c|s||||c^Leatherworking^250^19068^f
bmh|Warbear Woolies|c|s||||c^Leatherworking^260^19080^f
bmi|Ironfeather Breastplate|c|||||c^Leatherworking^265^19086^f
bmj|Ironfeather Shoulders|c|||||c^Leatherworking^245^19062^f
bms|Heavy Scorpid Vest|c|s||||c^Leatherworking^240^19051^f
bmt|Heavy Scorpid Bracers|c|s||||c^Leatherworking^255^19048^f
bmu|Heavy Scorpid Gauntlet|c|s||||c^Leatherworking^250^19064^f
bmv|Heavy Scorpid Leggings|c|||||c^Leatherworking^260^19075^f
bmw|Heavy Scorpid Helm|c|||||c^Leatherworking^270^19088^f
bmx|Heavy Scorpid Shoulders|c|||||c^Leatherworking^280^19100^f
bmy|Heavy Scorpid Belt|c|s||||c^Leatherworking^255^19070^f
bmz|Wicked Leather Gauntlets|c|s||||c^Leatherworking^235^19049^f
bn0|Wicked Leather Bracers|c|s||||c^Leatherworking^240^19052^f
bn1|Wicked Leather Armor|c|||||c^Leatherworking^280^19098^f
bn2|Wicked Leather Headband|c|||||c^Leatherworking^255^19071^f
bn3|Wicked Leather Pants|c|||||c^Leatherworking^265^19083^f
bn4|Wicked Leather Belt|c|s||||c^Leatherworking^275^19092^f
bn8|Runic Leather Bracers|c|s||||c^Leatherworking^250^19065^f
bna|Runic Leather Headband|c|s||||c^Leatherworking^265^19082^f
bnb|Runic Leather Pants|c|||||c^Leatherworking^275^19091^f
bnk|Wingborne Boots|q|s|a|||q^697^Malin's Request^34^a^s^1417^46.6^47^k
bnl|Staff of Noh'Orahil|q|s||||q^4975^The Completed Orb of Noh'Orahil^35^^s^1413^62.5^35.5^k
bnm|Staff of Dar'Orahil|q|s||||q^4964^The Completed Orb of Dar'Orahil^35^^s^1413^62.5^35.5^k
bnn|Orb of Noh'Orahil|q|s||||q^4975^The Completed Orb of Noh'Orahil^35^^s^1413^62.5^35.5^k
bno|Orb of Dar'Orahil|q|s||||q^4964^The Completed Orb of Dar'Orahil^35^^s^1413^62.5^35.5^k
bnp|Staff of Soran'ruk|Q|s||||q^1740^The Orb of Soran'ruk^20^^s^1413^49.3^57.2^k
bnq|Rigid Belt|dw|sr||||d^43^Lord Pythas^4.65^0^s~d^43^Lord Cobrahn^0^0^s
bns|Rigid Bracelets|Rdw|sr||||d^43^Lady Anacondra^6.67^0^s~d^43^Verdan the Everliving^4.76^0^s
bnt|Rigid Buckler|dw|sr||||d^43^^0^0^s~d^48^^0^0^s
bnv|Rigid Gloves|Rdw|sr||||m^3840^Druid of the Fang^0^s~m^4807^Blackfathom Myrmidon^0^s
bnz|Highborne Pants|dwx|s||||m^7158^Deadwood Shaman^0^s~m^11459^Ironbark Protector^0^s
bo8|Robust Tunic|Rdw|sr||||R^3792^Terrowulf Packlord^0^s~m^4519^Death's Head Seer^0^s
bo9|Robust Helm|Rdw|sr||||m^4142^Sparkleshell Tortoise^0^s~m^4147^Saltstone Basilisk^0^s
bog|Cutthroat's Belt|Rdw|sr||||d^47^Aggem Thorncurse^3.33^0^s~m^4142^Sparkleshell Tortoise^0^s
boi|Onyxia Scale Cloak|c|||||c^Leatherworking^320^19093^f
bol|Onyxia Scale Breastplate|c|||||c^Leatherworking^320^19106^f
bou|Ghostwalker Pads|dwx|sr||||d^129^^0^0^s~m^7337^Death's Head Necromancer^0^s
bq8|Senior Sergeant's Insignia|pv|U|h|18442||p^4^h^f
bqa|Wildkeeper Leggings|q|s|a|||q^4763^The Blackwood Corrupted^15^a^s^1439^37.4^40.2^k
bqb|Guststorm Legguards|q|s|a|||q^4763^The Blackwood Corrupted^15^a^s^1439^37.4^40.2^k
bqc|Moonstone Wand|q|s|a|||q^4763^The Blackwood Corrupted^15^a^s^1439^37.4^40.2^k
bqd|Owlsight Rifle|q|s|a|||q^5321^The Sleeper Has Awakened^17^a^s^1439^44.4^76.4^k
bqe|Jadefinger Baton|q|s|a|||q^5321^The Sleeper Has Awakened^17^a^s^1439^44.4^76.4^k
bqf|Steelcap Shield|q|s|a|||q^5321^The Sleeper Has Awakened^17^a^s^1439^44.4^76.4^k
bqi|Raider Shortsword|dw|sr||||d^389^Jergosh the Invoker^6.67^0^s~d^2999^The Butcher^3.23^0^s
bqj|Militant Shortsword|Rdw|sr||||d^43^^0^0^s~d^33^^0^0^s
bqk|Fighter Broadsword|dwx|sr||||d^34^Dextren Ward^7.41^0^s~d^2998^Saltspine^4.76^0^s
bql|Mercenary Blade|dwx|sr||||d^189^^0^0^s~d^129^^0^0^s
bqn|Furious Falchion|dwx|sr||||d^70^Archaedas^22.22^0^s~d^349^Noxxion^11.11^0^s
bqo|Rune Sword|dwx|sr||||d^230^^0^0^s~m^5259^Atal'ai Witch Doctor^0^s
bqp|Widow Blade|dwx|sr||||m^6199^Blood Elf Reclaimer^0^s~m^7156^Deadwood Den Watcher^0^s
bqq|Crystal Sword|dwx|sr||||d^229^Shadow Hunter Vosh'gajin^12.5^0^s~m^7372^Deadwind Warlock^0^s
bqr|Dimensional Blade|dwx|sr||||m^9096^Rage Talon Dragonspawn^0^s~m^10447^Chromatic Dragonspawn^0^s
bqs|Battlefell Sabre|dwx|sr||||d^329^Ramstein the Gorger^0^0^s~m^9819^Blackhand Veteran^0^s
bqu|Barbed Club|Rdw|sr||||d^43^Lord Pythas^6.98^0^s~d^36^Gilnid^4.35^0^s
bqv|Jagged Star|dwx|sr||||d^33^Fenrus the Devourer^11.43^0^s~d^34^Targorr the Dread^6.06^0^s
bqw|Battlesmasher|dwx|sr||||d^34^Hamhock^6.9^0^s~d^33^Wolf Master Nandos^5.56^0^s
bqx|Sequoia Hammer|Rdwx|sr||||d^189^Interrogator Vishas^5.13^0^s~d^90^^0^0^s
bqz|Diamond-Tip Bludgeon|dwx|sr||||d^109^^0^0^s~m^1791^Slavering Ghoul^0^s
br0|Smashing Star|dwx|sr||||d^230^Pyromancer Loregrain^9.09^0^s~m^2648^Vilebranch Aman'zasi Guard^0^s
br1|Blesswind Hammer|drwx|sr||||m^10382^Mangled Cadaver^0^s~m^6519^Tar Lord^0^s
br2|Ridge Cleaver|Rdw|sr||||d^34^Bazil Thredd^5.56^0^s~d^2959^Arcane Anomaly^5^0^s
br3|Splitting Hatchet|Rdwx|sr||||d^47^Agathelos the Raging^3.45^0^s~d^189^^0^0^s
br4|Hacking Cleaver|Rdwx|sr||||d^189^^0^0^s~d^129^^0^0^s
br7|Crescent Edge|wx|sr||||m^5431^Surf Glider^0^s~m^2646^Vilebranch Blood Drinker^0^s
br8|Moon Cleaver|dwx|sr||||d^230^^0^0^s~m^8890^Anvilrage Warden^0^s
br9|Corpse Harvester|dwx|sr||||m^9045^Scarshield Acolyte^0^s~m^10382^Mangled Cadaver^0^s
bra|Warlord's Axe|dwx|sr||||d^329^Baroness Anastari^7.69^0^s~d^229^^0^0^s
brb|Felstone Reaver|dwx|sr||||d^329^Ramstein the Gorger^0^0^s~m^10319^Blackhand Iron Guard^0^s
brd|Battle Knife|dwx|sr||||d^2959^Unstable Sentinel^5^0^s~d^47^^0^0^s
bre|Honed Stiletto|dwx|sr||||d^90^Electrocutioner 6000^3.45^0^s~d^189^^0^0^s
brf|Deadly Kris|Rdwx|sr||||d^189^^0^0^s~d^70^^0^0^s
bri|Demon Blade|dwx|sr||||d^329^Ramstein the Gorger^0^0^s~m^10366^Rage Talon Dragon Guard^0^s
brj|Bloodstrike Dagger|dwx|sr||||d^329^Ramstein the Gorger^0^0^s
brk|Gleaming Claymore|Rdw|sr||||d^43^Skum^5^0^s~d^43^Lord Serpentis^4.88^0^s
brl|Polished Zweihander|dwx|sr||||d^2959^Arcane Anomaly^5^0^s~d^2998^Saltspine^4.76^0^s
brm|Glimmering Flamberge|Rdwx|sr||||d^47^Overlord Ramtusk^6.67^0^s~m^2248^Cave Yeti^0^s
brn|Headstriker Sword|dwx|sr||||d^70^Galgann Firehammer^11.11^0^s~m^4855^Stonevault Brawler^0^s
bro|Tusker Sword|wx|sr||||m^2646^Vilebranch Blood Drinker^0^s~m^5259^Atal'ai Witch Doctor^0^s
brs|Massacre Sword|Rdwx|sr||||d^329^^0^0^s~m^10399^Thuzadin Acolyte^0^s
bru|Divine Warblade|rwx|r||||d^249^Onyxia^0.83^1^k
brv|Hefty Battlehammer|Rdwx|sr||||d^33^Odo the Blindwatcher^5^0^s~d^48^Twilight Lord Kelris^3.85^0^s
brw|Stone Hammer|dwx|sr||||d^129^Mordresh Fire Eye^10^0^s~d^189^^0^0^s
brx|Sequoia Branch|wx|sr||||m^258687^NPC 258687^0^s~m^2729^Elder Crag Coyote^0^s
bry|Greater Maul|dwx|sr||||d^349^^0^0^s~d^70^^0^0^s
brz|Royal Mallet|dwx|sr||||m^1783^Skeletal Flayer^0^s~m^1822^Venom Mist Lurker^0^s
bs0|Backbreaker|dwx|sr||||m^10419^Crimson Conjuror^0^s~m^7443^Shardtooth Mauler^0^s
bs1|Painbringer|dwx|sr||||d^229^^0^0^s~m^10495^Diseased Ghoul^0^s
bs2|Fierce Mauler|dwx|sr||||d^329^Ramstein the Gorger^0^0^s~m^7460^Ice Thistle Patriarch^0^s
bs3|Brutehammer|Rdrw|sr||||R^1839^Scarlet High Clerist^0^s~m^9818^Blackhand Summoner^0^s
bs4|Twin-bladed Axe|dw|sr||||d^2999^Witherfang^3.45^0^s~d^2999^The Butcher^3.23^0^s
bs5|Massive Battle Axe|Rdwx|sr||||d^33^Commander Springvale^5.56^0^s~d^47^^0^0^s
bs6|Gigantic War Axe|dwx|sr||||d^349^^0^0^s~m^7246^Sandfury Shadowhunter^0^s
bs7|Colossal Great Axe|dwx|sr||||d^230^The Seven^11.11^0^s~m^7459^Ice Thistle Matriarch^0^s
bs8|Razor Axe|dwx|sr||||m^9819^Blackhand Veteran^0^s~m^7446^Rabid Shardtooth^0^s
bs9|Death Striker|drwx|sr||||m^10371^Rage Talon Captain^0^s~m^266598^NPC 266598^0^s
bsa|Diviner Long Staff|dwx|sr||||m^8891^Anvilrage Guardsman^0^s~m^2648^Vilebranch Aman'zasi Guard^0^s
bsb|Thaumaturgist Staff|dwx|sr||||d^230^^0^0^s~m^9097^Scarshield Legionnaire^0^s
bsc|Magus Long Staff|dwx|sr||||d^229^^0^0^s~d^329^^0^0^s
bse|Solstice Staff|dwx|sr||||d^229^Warchief Rend Blackhand^5.56^0^s~d^329^^0^0^s
bsf|Ivory Wand|dwx|sr||||d^109^^0^0^s~m^5259^Atal'ai Witch Doctor^0^s
bsg|Wizard's Hand|dwx|sr||||m^9097^Scarshield Legionnaire^0^s~m^1791^Slavering Ghoul^0^s
bsh|Glowstar Rod|dwx|sr||||d^329^^0^0^s~m^10391^Skeletal Berserker^0^s
bsi|Dragon Finger|dwx|sr||||d^329^Ramstein the Gorger^0^0^s~m^10319^Blackhand Iron Guard^0^s
bsj|Lunar Wand|drw|sr||||m^10371^Rage Talon Captain^0^s~d^249^Onyxia^0.83^1^k
bsk|Long Battle Bow|Rdwx|s||||d^47^Aggem Thorncurse^6.67^0^s~d^48^Aku'mai^1.96^0^s
bsl|Archer's Longbow|Rdwx|s||||d^90^Viscous Fallout^3.45^0^s~d^47^Agathelos the Raging^3.45^0^s
bsm|Long Redwood Bow|dwx|s||||d^129^Plaguemaw the Rotting^11.11^0^s~d^189^Interrogator Vishas^4.17^0^s
bsn|Crusader Bow|dwx|sr||||d^70^Archaedas^5.56^0^s~d^209^^0^0^s
bso|Blasthorn Bow|dwx|sr||||m^10498^Spectral Tutor^0^s~m^9568^Overlord Wyrmthalak^0^s
bsp|Archstrike Bow|rwx|sr||||m^10371^Rage Talon Captain^0^s~d^249^Onyxia^0.83^1^k
bsr|Harpy Needler|dwx|sr||||d^230^Lord Roccor^11.11^0^s~m^8891^Anvilrage Guardsman^0^s
bsu|Siege Bow|dwx|sr||||m^1787^Skeletal Executioner^0^s~m^1815^Diseased Black Bear^0^s
bsv|Quillfire Bow|dwx|sr||||d^230^^0^0^s~d^229^^0^0^s
bsw|Hawkeye Bow|dwx|sr||||d^229^Warchief Rend Blackhand^5.56^0^s~m^10319^Blackhand Iron Guard^0^s
bsx|Grizzly Bracers|w|s||||m^3118^Dustwind Storm Witch^0^s~m^3198^Burning Blade Apprentice^0^s
bsy|Grizzly Buckler|dw|sr||||d^389^Oggleflint^10^0^s~m^11318^Ragefire Trogg^0^s
bsz|Grizzly Cape|w|s||||m^2029^Timberling Mire Beast^0^s~m^2234^Young Reef Crawler^0^s
bt0|Grizzly Gloves|dw|s||||d^389^^0^0^s~m^11318^Ragefire Trogg^0^s
bt1|Grizzly Slippers|dw|s||||d^389^^0^0^s~m^3272^Kolkar Wrangler^0^s
bt2|Grizzly Belt|w|s||||m^3244^Greater Plainstrider^0^s~m^256092^Shadowgale Shriekling^0^s
bt3|Grizzly Pants|dw|sr||||d^389^^0^0^s~m^11322^Searing Blade Cultist^0^s
bt4|Grizzly Jerkin|dw|sr||||d^389^Jergosh the Invoker^0^0^s~m^3245^Ornery Plainstrider^0^s
bt5|Feral Shoes|Rdw|sr||||d^43^Verdan the Everliving^4.76^0^s~d^43^Lady Anacondra^4.44^0^s
bt6|Feral Bindings|dw|sr||||d^43^^0^0^s~d^389^^0^0^s
bt7|Feral Buckler|dw|sr||||d^43^^0^0^s~m^3840^Druid of the Fang^0^s
bt8|Feral Cord|Rdw|sr||||d^43^^0^0^s~d^389^^0^0^s
bt9|Feral Cloak|Rdw|sr||||d^389^^0^0^s~m^11323^Searing Blade Enforcer^0^s
btc|Feral Leggings|Rdw|sr||||d^43^Lady Anacondra^4.44^0^s~m^3840^Druid of the Fang^0^s
btd|Feral Shoulder Pads|dw|s||||m^4798^Fallenroot Shadowstalker^0^s~m^3748^Foulweald Shaman^0^s
btn|Percussion Shotgun|dwx|sr||||d^230^^0^0^s~m^8890^Anvilrage Warden^0^s
bto|Burnside Rifle|dwx|sr||||m^7447^Fledgling Chillwind^0^s~m^7451^Raging Owlbeast^0^s
btp|Sharpshooter Harquebus|dwx|sr||||d^229^^0^0^s~m^9817^Blackhand Dreadweaver^0^s
btv|Wrangler's Wristbands|Rdw|sr||||d^43^^0^0^s~d^47^^0^0^s
btz|Briarsteel Shortsword|q|s|a|||q^4813^The Fragments Within^12^a^s^1439^47.3^48.7^k
bu5|Pathfinder Footpads|dwx|sr||||d^47^^0^0^s~m^4623^Quilguard Champion^0^s
bua|Pathfinder Vest|Rdw|sr||||m^4532^Razorfen Beastmaster^0^s~m^4539^Greater Kraul Bat^0^s
bud|Headhunter's Belt|Rdw|sr||||m^4133^Silithid Hive Drone^0^s~m^4726^Raging Thunder Lizard^0^s
bvo|Curvewood Dagger|q|s|a|||q^4813^The Fragments Within^12^a^s^1439^47.3^48.7^k
bvp|Oakthrush Staff|q|s|a|||q^4813^The Fragments Within^12^a^s^1439^47.3^48.7^k
bvq|Sandcomber Boots|q|s|a|3454||q^4681^Washed Ashore^11^a^s^1439^36.6^45.5^k
bvr|Dryweed Belt|q|s|a|||q^4681^Washed Ashore^11^a^s^1439^36.6^45.5^k
bvs|Clamshell Bracers|q|s|a|||q^4681^Washed Ashore^11^a^s^1439^36.6^45.5^k
bvt|Welldrip Gloves|q|s|a|||q^982^Deep Ocean, Vast Sea^13^a^s
bvu|Noosegrip Gauntlets|q|s|a|||q^982^Deep Ocean, Vast Sea^13^a^s
bvv|Ridgeback Bracers|q|s|a|||q^4740^WANTED: Murkdeep!^15^a^s^1439^37.2^44.2^k
bvw|Breakwater Girdle|q|s|a|||q^4740^WANTED: Murkdeep!^15^a^s^1439^37.2^44.2^k
bvx|Shucking Gloves|q|s|a|||q^1138^Fruit of the Sea^15^a^s^1439^36.1^44.9^k
bvy|Crustacean Boots|q|s|a|||q^1138^Fruit of the Sea^15^a^s^1439^36.1^44.9^k
bw3|Mark of Fordring|q|s||||q^5944^In Dreams^55^^s^1422^42^14.8^k
bw5|Ornate Adamantium Breastplate|q|s||||q^5944^In Dreams^55^^s^1422^42^14.8^k
bwa|Shimmering Platinum Warhammer|q|s||||q^5944^In Dreams^55^^s^1422^42^14.8^k
bwd|Shroud of the Exile|q|s||||q^5944^In Dreams^55^^s^1422^42^14.8^k
bwg|Axe of Orgrimmar|q|s|h|||q^5730^Hidden Enemies^11^h^s^1454^49.6^50.5^k
bwq|Supreme Sash|drwx|sr||||m^7449^Chillwind Ravager^0^s~d^249^Onyxia^0.83^1^k
bwr|Supreme Shoes|drw|r||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
bws|Supreme Bracers|drwx|sr||||m^14325^Captain Kromcrush^0^s~m^256809^Predatory Hyjal Stag^0^s
bwt|Supreme Cape|drwx|sr||||m^266592^NPC 266592^0^s~d^249^Onyxia^0.83^1^k
bwu|Supreme Gloves|drw|sr||||m^15213^Twilight Overlord^0^s~d^249^Onyxia^0.83^1^k
bwv|Supreme Crown|drw|r||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
bww|Supreme Leggings|drw|r||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
bwx|Supreme Shoulders|drw|sr||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
bwz|Kris of Orgrimmar|q|s|h|||q^5730^Hidden Enemies^11^h^s^1454^49.6^50.5^k
bx0|Staff of Orgrimmar|q|s|h|||q^5730^Hidden Enemies^11^h^s^1454^49.6^50.5^k
bx1|Hammer of Orgrimmar|q|s|h|||q^5730^Hidden Enemies^11^h^s^1454^49.6^50.5^k
bx5|Ghastly Trousers|Q|s|h|||q^5725^The Power to Destroy...^11^h^s^1458^56.3^92.2^k
bx6|Dredgemire Leggings|Q|s|h|||q^5725^The Power to Destroy...^11^h^s^1458^56.3^92.2^k
bx7|Gargoyle Leggings|Q|s|h|||q^5725^The Power to Destroy...^11^h^s^1458^56.3^92.2^k
bx8|Featherbead Bracers|Q|s|h|||q^5724^Returning the Lost Satchel^11^h^s
bx9|Savannah Bracers|Q|s|h|||q^5724^Returning the Lost Satchel^11^h^s
bxb|Dustfall Robes|q|s|a|||q^661^Hints of a New Plague?^32^a^s^1417^60.1^53.8^k
bxc|Lightstep Leggings|q|s|a|||q^661^Hints of a New Plague?^32^a^s^1417^60.1^53.8^k
bxd|Desert Shoulders|q|s|h|||q^5064^Grimtotem Spying^24^h^s^1441^45.7^50.8^k
bxe|Tundra Boots|q|s|h|||q^5064^Grimtotem Spying^24^h^s^1441^45.7^50.8^k
bxf|Grimtoll Wristguards|q|s|h|||q^5064^Grimtotem Spying^24^h^s^1441^45.7^50.8^k
bxh|Lightheel Boots|q|s|h|||q^4966^Protect Kanati Greycloud^23^h^s^1441^21.3^32^k
bxi|Loamflake Bracers|q|s|h|||q^4966^Protect Kanati Greycloud^23^h^s^1441^21.3^32^k
bxj|Palestrider Gloves|q|s|h|||q^4966^Protect Kanati Greycloud^23^h^s^1441^21.3^32^k
bxk|Brute Hammer|q|s|h|||q^5088^Arikara^24^h^s^1456^70.2^30.9^k
bxl|Stingshot Wand|q|s|h|||q^5088^Arikara^24^h^s^1456^70.2^30.9^k
bxm|Clink Shield|q|s|h|||q^5088^Arikara^24^h^s^1456^70.2^30.9^k
bxn|Inventor's League Ring|q|s|h|||q^5151^Hypercapacitor Gizmo^25^h^s^1441^21.5^32.5^k
bxo|Windsong Drape|q|s|h|||q^4904^Free at Last^25^h^s^1441^38^26.7^k
bxp|Windsong Cinch|q|s|h|||q^4904^Free at Last^25^h^s^1441^38^26.7^k
bxq|Plainsguard Leggings|q|s|h|||q^5147^Wanted - Arnak Grimtotem^25^h^s^1441^46^50.8^k
bxr|Brawnhide Armor|q|s|h|||q^5147^Wanted - Arnak Grimtotem^25^h^s^1441^46^50.8^k
bxs|Charger's Belt|w|s||||m^3117^Dustwind Savage^0^s~m^2231^Pygmy Tide Crawler^0^s
bxt|Charger's Boots|w|s||||m^3268^Razormane Thornweaver^0^s~m^251676^Wind Hollow^0^s
bxu|Charger's Bindings|Rw|s||||m^3130^Thunder Lizard^0^s~m^3197^Burning Blade Fanatic^0^s
bxw|Charger's Handwraps|w|s||||m^3130^Thunder Lizard^0^s~m^3199^Burning Blade Cultist^0^s
bxx|Charger's Pants|w|sr||||m^3127^Venomtail Scorpid^0^s~m^3244^Greater Plainstrider^0^s
bxy|Charger's Shield|w|s||||m^3267^Razormane Water Seeker^0^s~m^3566^Flatland Prowler^0^s
bxz|Charger's Armor|w|sr||||m^2964^Windfury Sorceress^0^s~m^252664^Al'Aketh Stormchaser^0^s
by0|War Torn Girdle|dw|s||||d^389^^0^0^s~m^3381^Southsea Brigand^0^s
by1|War Torn Greaves|dw|s||||d^389^Oggleflint^3.33^0^s~m^3130^Thunder Lizard^0^s
by2|War Torn Bands|Rw|s||||m^3131^Lightning Hide^0^s~m^251676^Wind Hollow^0^s
by4|War Torn Handgrips|dw|s||||d^389^^0^0^s~m^3381^Southsea Brigand^0^s
by5|War Torn Pants|dw|sr||||d^389^^0^0^s~m^11323^Searing Blade Enforcer^0^s
by6|War Torn Shield|w|sr||||m^3244^Greater Plainstrider^0^s~m^2189^Vile Sprite^0^s
by7|War Torn Tunic|dw|sr||||d^43^^0^0^s~d^389^Oggleflint^0^0^s
by9|Bloodspattered Sabatons|dw|sr||||d^389^^0^0^s~m^11322^Searing Blade Cultist^0^s
bya|Bloodspattered Cloak|dw|s||||d^389^^0^0^s~m^3425^Savannah Prowler^0^s
byb|Bloodspattered Gloves|Rdw|sr||||d^389^Taragaman the Hungerer^6.67^0^s~d^389^Bazzalan^3.33^0^s
byc|Bloodspattered Sash|dw|sr||||d^389^^0^0^s~m^3425^Savannah Prowler^0^s
byd|Bloodspattered Loincloth|dw|sr||||d^389^Oggleflint^6.67^0^s~d^43^^0^0^s
bye|Bloodspattered Shield|Rdw|sr||||d^389^Taragaman the Hungerer^6.67^0^s~d^43^^0^0^s
byf|Bloodspattered Wristbands|dw|sr||||d^389^Taragaman the Hungerer^6.67^0^s~m^11318^Ragefire Trogg^0^s
byg|Bloodspattered Shoulder Pads|Rdw|s||||d^48^^0^0^s~m^3374^Bael'dun Excavator^0^s
byh|Outrunner's Cord|dw|sr||||d^43^^0^0^s~m^3840^Druid of the Fang^0^s
byj|Outrunner's Cuffs|Rdw|sr||||d^43^^0^0^s~d^389^^0^0^s
bym|Outrunner's Gloves|dw|sr||||d^43^Lord Pythas^4.65^0^s~m^3840^Druid of the Fang^0^s
byo|Outrunner's Shield|dw|sr||||d^43^^0^0^s~m^3261^Bristleback Thornweaver^0^s
byp|Outrunner's Pauldrons|dw|s||||m^4094^Galak Scout^0^s~m^3457^Razormane Stalker^0^s
byr|Grunt's Bracers|dw|sr||||d^43^^0^0^s~m^3840^Druid of the Fang^0^s
byt|Grunt's Handwraps|dw|sr||||d^43^^0^0^s~d^48^^0^0^s
byw|Grunt's Shield|dw|sr||||m^2182^Stormscale Sorceress^0^s~m^3263^Bristleback Geomancer^0^s
byx|Grunt's Pauldrons|Rdw|sr||||d^48^Geilhast^3.7^0^s~m^4798^Fallenroot Shadowstalker^0^s
bz1|Spiked Chain Wristbands|Rdw|sr||||d^48^Twilight Lord Kelris^3.85^0^s~d^48^Ghamoo-ra^3.77^0^s
bz4|Spiked Chain Gauntlets|Rdw|sr||||d^47^^0^0^s~d^48^^0^0^s
bz7|Spiked Chain Shoulder Pads|dw|sr||||d^47^^0^0^s~m^3435^Lok Orcbane^0^s
bz8|Sentry's Surcoat|Rdw|sr||||d^47^Death Speaker Jargba^3.57^0^s~m^4634^Kolkar Mauler^0^s
bze|Sentry's Shield|Rdw|sr||||m^4140^Scorpid Reaver^0^s~m^4728^Gritjaw Basilisk^0^s
bzi|Wicked Chain Boots|Rdw|sr||||d^47^^0^0^s~m^4107^Highperch Wyvern^0^s
bzp|Wicked Chain Legguards|Rdw|sr||||d^47^^0^0^s~m^4133^Silithid Hive Drone^0^s
bzs|Thick Scale Sabatons|Rdw|sr||||d^47^^0^0^s~m^4151^Saltstone Crystalhide^0^s
c03|Pillager's Boots|Rdw|sr||||m^3940^Taneel Darkwood^0^s~m^4151^Saltstone Crystalhide^0^s
c0h|Marauder's Crest|wx|sr||||m^4323^Searing Hatchling^0^s
c0w|Sparkleshell Shield|w|sr||||m^254567^Terrible Tulip^0^s
c0x|Pardoc Grips|q|s|h|||q^6142^Clam Bait^31^h^s^1443^22.7^72^k
c0z|Ringtail Girdle|q|s|h|||q^6142^Clam Bait^31^h^s^1443^22.7^72^k
c10|Bracesteel Belt|q|s|h|||q^6142^Clam Bait^31^h^s^1443^22.7^72^k
c14|Steadfast Buckler|dw|sr||||d^349^^0^0^s~m^11792^Putridus Shadowstalker^0^s
c1g|Ancient Defender|w|sr||||m^7246^Sandfury Shadowhunter^0^s~m^7858^Southsea Swashbuckler^0^s
c1u|Bonelink Wall Shield|dw|sr||||d^209^Chief Ukorz Sandscalp^5.26^0^s~d^209^Witch Doctor Zum'rah^4.55^0^s
c2o|Ironhide Shield|dwx|sr||||m^250023^Blackmaw Thrall^0^s~d^230^Plugger Spazzring^0.2^0^k
c3i|Triumphant Sabatons|drw|r||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
c3j|Triumphant Bracers|drwx|sr||||m^261786^NPC 261786^0^s~d^249^Onyxia^0.83^1^k
c3l|Triumphant Cloak|drwx|sr||||m^7438^Winterfall Ursa^0^s~m^11441^Gordok Brute^0^s
c3m|Triumphant Gauntlets|drw|sr||||m^11445^Gordok Captain^0^s~d^249^Onyxia^0.83^1^k
c3n|Triumphant Girdle|drwx|r||||d^249^Onyxia^0.83^1^k~d^329^Ramstein the Gorger^0.19^0^k
c3o|Triumphant Skullcap|drw|r||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
c3p|Triumphant Legplates|drw|r||||d^249^Onyxia^0.83^1^k~d^289^Jandice Barov^0.47^0^k
c3t|Trader's Ring|q|s||||q^5821^Bodyguard for Hire ^30^^s^1443^66.5^37.5^k
c3u|Kodobone Necklace|q|s||||q^5501^Bone Collector^34^^s^1443^62.3^38.9^k
c3v|Sidegunner Shottie|q|s||||q^5943^Gizelton Caravan^33^^s^1443^45.4^75.3^k
c3w|Kodo Brander|q|s||||q^5943^Gizelton Caravan^33^^s^1443^45.4^75.3^k
c3z|Studded Ring Shield|q|s||||q^5943^Gizelton Caravan^33^^s^1443^45.4^75.3^k
c41|Kodo Rustler Boots|q|s||||q^5561^Kodo Roundup^30^^s^1443^60.8^61.9^k
c42|Wrangling Spaulders|q|s||||q^5561^Kodo Roundup^30^^s^1443^60.8^61.9^k
c46|Chemist's Ring|q||h|||q^4642^Melding of Influences^50^h^k^1458^47.5^73.3^k
c47|Chemist's Smock|q||h|||q^4642^Melding of Influences^50^h^k^1458^47.5^73.3^k
c48|Hunter's Insignia Medal|q|s|h|||q^5057^Past Endeavors^55^h^s^1452^61.9^38.4^k
c49|Tidecrest Blade|q|s||||q^5385^The Remains of Trey Lightforge^52^^s^1448^38.5^50.3^k
c4a|Hunt Tracker Blade|q|s||||q^5385^The Remains of Trey Lightforge^52^^s^1448^38.5^50.3^k
c4b|Brantwood Sash|q|s||||q^5242^A Final Blow^53^^s
c4c|Blight Leather Gloves|q|s||||q^5242^A Final Blow^53^^s
c4d|Gearforge Girdle|q|s||||q^5242^A Final Blow^53^^s
c6e|Beaststalker Blade|q|s|h|||q^5056^Shy-Rotam^55^h^s^1452^61.9^38.4^k
c6f|Beasthunter Dagger|q|s|h|||q^5056^Shy-Rotam^55^h^s^1452^61.9^38.4^k
c6g|Crystal Breeze Mantle|q|s||||q^5121^High Chief Winterfall^54^^s^1452^31.3^45.2^k
c6i|Fernpulse Jerkin|q|s||||q^5121^High Chief Winterfall^54^^s^1452^31.3^45.2^k
c6j|Willow Band Hauberk|q|s||||q^5121^High Chief Winterfall^54^^s^1452^31.3^45.2^k
c6l|Deep River Cloak|q|s||||q^4842^Strange Sources^51^^s^1452^31.3^45.2^k
c6n|Turquoise Sash|q||a|||q^5253^The Crystal of Zin-Malor^53^a^k^1452^52^30.4^k
c6o|Plow Wood Spaulders|q||a|||q^5253^The Crystal of Zin-Malor^53^a^k^1452^52^30.4^k
c6r|Emerald Mist Gauntlets|q||a|||q^5253^The Crystal of Zin-Malor^53^a^k^1452^52^30.4^k
c6s|Seaspray Bracers|q|s|h|||q^4883^Guarding Secrets^54^h^s
c6t|Shining Armplates|q|s|h|||q^4883^Guarding Secrets^54^h^s
c6v|Heroic Commendation Medal|q|s||||q^5237^Mission Accomplished!^53^a^s^1422^42.7^84^k~q^5238^Mission Accomplished!^53^h^s^1420^83.1^68.9^k
c6w|Intrepid Shortsword|q|s||||q^5237^Mission Accomplished!^53^a^s^1422^42.7^84^k~q^5238^Mission Accomplished!^53^h^s^1420^83.1^68.9^k
c6x|Valiant Shortsword|q|s||||q^5237^Mission Accomplished!^53^a^s^1422^42.7^84^k~q^5238^Mission Accomplished!^53^h^s^1420^83.1^68.9^k
c6y|Mooncloth Boots|c|||||c^Tailoring^285^19435^f
c70|Cerise Drape|q|s||||q^4986^Glyphed Oaken Branch^51^a^s~q^4987^Glyphed Oaken Branch^51^h^s^1422^53.7^64.7^k
c71|Penelope's Rose|Q|s||||q^5384^Kirtonos the Herald^55^^s^1422^70.2^73.8^k
c72|Mirah's Song|Q|s||||q^5384^Kirtonos the Herald^55^^s^1422^70.2^73.8^k
c73|Light Crossbow|v|s||||V^7976^294^^s
c75|Heavy Crossbow|v|s||||V^7976^14691^^s
c76|Short Spear|v|s||||V^275622^10145^^s
c78|Orchid Amice|q|s||||q^4971^A Matter of Time^53^^s^1422^39.5^66.9^k
c79|Gold Link Belt|q|s||||q^4971^A Matter of Time^53^^s^1422^39.5^66.9^k
c7a|Hameya's Slayer|q|s||||q^6024^Hameya's Plea^55^^s^1423^22.9^73^k
c7i|Shadowskin Spaulders|q|||||q^6031^Runecloth^50^^k
c7j|Bricksteel Gauntlets|q|||||q^6031^Runecloth^50^^k
c7k|Astoria Robes|Q|s||||q^4701^Put Her Down^55^a^s^1428^85.7^68.9^k~q^4724^The Pack Mistress^55^h^s^1418^5.9^47.6^k
c7l|Traphook Jerkin|Q|s||||q^4701^Put Her Down^55^a^s^1428^85.7^68.9^k~q^4724^The Pack Mistress^55^h^s^1418^5.9^47.6^k
c7n|Jadescale Breastplate|Q|s||||q^4701^Put Her Down^55^a^s^1428^85.7^68.9^k~q^4724^The Pack Mistress^55^h^s^1418^5.9^47.6^k
c8d|Windreaper|Q|s||||q^4771^Dawn's Gambit^57^^s^1423^71.6^49.9^k
c8e|Dancing Sliver|Q|s||||q^4771^Dawn's Gambit^57^^s^1423^71.6^49.9^k
c8f|Ring of Protection|q|||||q^5942^Hidden Treasures^55^^k^1423^31.1^78^k
c8g|Archlight Talisman|q|||||q^5942^Hidden Treasures^55^^k^1423^31.1^78^k
c8i|Freewind Gloves|Q|s|h|||q^4983^Bijou's Reconnaissance Report^55^h^s
c8j|Seapost Girdle|Q|s|h|||q^4983^Bijou's Reconnaissance Report^55^h^s
c8k|Blinkstrike Armguards|Q|s||||q^4765^Delivery to Ridgewell^57^a^s^1428^84.8^69^k~q^4768^The Darkstone Tablet^57^h^s^1418^3^47.7^k
c8l|Swiftfoot Treads|Q|s||||q^4765^Delivery to Ridgewell^57^a^s^1428^84.8^69^k~q^4768^The Darkstone Tablet^57^h^s^1418^3^47.7^k
c8m|Blitzcleaver|q|s||||q^4810^Return to Tinkee^50^^s
c8n|Grave Scepter|q|s||||q^4810^Return to Tinkee^50^^s
c8o|Condor Bracers|q|s||||q^6134^Ghost-o-plasm Round Up^34^^s^1443^47.9^61.8^k
c8p|Anchorhold Buckler|q|s||||q^6134^Ghost-o-plasm Round Up^34^^s^1443^47.9^61.8^k
c8q|Veildust Medicine Bag|q|s||||q^6124^Curing the Sick^14^a^s~q^6129^Curing the Sick^14^h^s^1413^52.2^31.9^k
c9e|Vanguard Shield|dwx|s||||m^7449^Chillwind Ravager^0^s~m^7456^Winterspring Screecher^0^s
c9f|Hulking Shield|dw|s||||d^48^^0^0^s~m^4798^Fallenroot Shadowstalker^0^s
c9g|Slayer's Shield|Rdw|s||||m^4154^Salt Flats Scavenger^0^s~m^4427^Ward Guardian^0^s
c9h|Prospector's Buckler|dw|s||||d^43^^0^0^s~m^3840^Druid of the Fang^0^s
c9i|Bristlebark Buckler|dw|s||||d^47^^0^0^s~d^48^Lady Sarevess^0^0^s
c9j|Burnt Buckler|w|s||||m^116^Defias Bandit^0^s~m^1115^Rockjaw Skullthumper^0^s
c9r|Right-Handed Claw|v|s||||V^275625^8117^^s
c9s|Right-Handed Blades|v|s||||V^275625^21708^^s
c9t|Right-Handed Brass Knuckles|v|s||||V^275625^2130^^s
c9u|Left-Handed Brass Knuckles|v|s||||V^275625^2138^^s
c9v|Left-Handed Claw|v|s||||V^275625^8237^^s
c9x|Left-Handed Blades|v|s||||V^275625^22107^^s
cad|Journeyman's Stave|w|s||||m^1172^Tunnel Rat Vermin^0^s~m^199^Young Fleshripper^0^s
cae|Spellbinder Orb|dw|s||||d^36^Gilnid^4.35^0^s~d^2999^Witherfang^3.45^0^s
caf|Bright Sphere|dwx|s||||d^2998^^0^0^s~m^6207^Caverndeep Ambusher^0^s
cag|Silver-thread Rod|Rdwx|s||||d^189^Herod^5^0^s~m^736^Panther^0^s
cah|Nightsky Orb|dwx|s||||d^189^^0^0^s~m^697^Bloodscalp Shaman^0^s
cai|Imperial Red Scepter|Rdwx|s||||m^8904^Shadowforge Senator^0^s~R^9042^Verek^0^s
caj|Arcane Star|dwx|s||||d^329^Ramstein the Gorger^15.38^0^s~m^10423^Crimson Priest^0^s
cap|Hibernal Sphere|dwx|s||||d^349^Princess Theradras^0.19^0^k
cav|Imbued Shield|dwx|s||||m^10319^Blackhand Iron Guard^0^s~d^289^Jandice Barov^0.47^0^k
cax|Runic Stave|dw|s||||d^43^Lady Anacondra^4.55^0^s~d^389^^0^0^s
cay|Mystic's Sphere|Rdw|s||||d^48^^0^0^s~m^3251^Silithid Grub^0^s
caz|Sanguine Star|dw|s||||m^4147^Saltstone Basilisk^0^s~m^4517^Death's Head Priest^0^s
cbe|Satyr's Rod|Rdw|s||||m^4151^Saltstone Crystalhide^0^s~m^3757^Xavian Hellcaller^0^s
cbf|Stonecloth Branch|wx|s||||m^7329^Withered Quilguard^0^s~m^7346^Splinterbone Centurion^0^s
cbh|Windchaser Orb|w|s||||m^12206^Primordial Behemoth^0^s
cbi|Venomshroud Orb|dw|||||d^230^Plugger Spazzring^0.2^0^k~d^349^Princess Theradras^0.19^0^k
cbj|Highborne Star|dwx|s||||m^11441^Gordok Brute^0^s~m^11444^Gordok Mage-Lord^0^s
cbk|Elunarian Sphere|rw|||||d^249^Onyxia^0.83^1^k~m^6109^Azuregos^2.46^k
cc6|Enduring Shield|wx|s||||m^4376^Darkmist Spider^0^s
cc7|Warleader's Shield|dw|s||||m^11728^Hive'Zora Reaver^0^s~d^289^Jandice Barov^0.47^0^k
ccb|Thorium Rifle|c|||||c^Engineering^260^19792^f
cck|Dark Iron Rifle|c|||||c^Engineering^275^19796^f
ccn|Flawless Arcanite Rifle|c|||||c^Engineering^300^19833^f
cdj|Ta'Kierthan Songblade|w|||||w^0^0^k
ce2|Fordring's Seal|q|s||||q^5944^In Dreams^55^^s^1422^42^14.8^k
cl1|Drakefire Amulet|Q|sU||||q^6502^Drakefire Amulet^55^a^s^1452^54.5^51.3^k~q^6602^Blood of the Black Dragon Champion^55^h^s
cl7|Sergeant Major's Cape|p|U|a|||p^5^a^f
clr|Senior Sergeant's Insignia|pv|U|h|18443||p^4^h^f
cls|Sergeant Major's Cape|p|U|a|||p^5^a^f
clt|Sergeant Major's Cape|p|U|a|||p^5^a^f
clx|Sergeant's Cloak|pv|U|h|18441||p^3^^f
cly|Sergeant's Cape|pv|U|a|18461||p^3^^f~V^12805^44154^a^k
cm1|High Warlord's Blade|p||h|12584||p^14^h^f
cmn|Knight-Captain's Silk Sash|p|U|a|16488||p^8^a^f
cmp|Knight-Lieutenant's Silk Boots|p|U|a|16485||p^7^a^f
cmq|Knight-Captain's Silk Cuffs|p|U|a|||p^8^a^f
cnb|Knight-Lieutenant's Silk Gloves|p|U|a|16487||p^7^a^f
cnc|Knight-Lieutenant's Leather Boots|p|U|a|16498||p^7^a^f
cnd|Knight-Lieutenant's Dragonhide Footwraps|p|U|a|16494||p^7^a^f
cne|Knight-Captain's Leather Bracers|p|U|a|||p^8^a^f
cnf|Knight-Captain's Dragonhide Armsplints|p|U|a|16493||p^8^a^f
cng|Knight-Lieutenant's Leather Gauntlets|p|U|a|16499||p^7^a^f
cnh|Knight-Lieutenant's Dragonhide Gloves|p|U|a|16496||p^7^a^f
cni|Knight-Captain's Leather Belt|p|U|a|16500||p^8^a^f
cnj|Knight-Captain's Dragonhide Girdle|p|U|a|16495||p^8^a^f
cnk|Knight-Captain's Chain Girdle|p|U|a|16529||p^8^a^f
cnl|Knight-Lieutenant's Chain Boots|p|U|a|16531||p^7^a^f
cnm|Knight-Captain's Chain Armguards|p|U|a|16517||p^8^a^f
cnn|Knight-Lieutenant's Chain Gauntlets|p|U|a|16530||p^7^a^f
cno|Knight-Captain's Plate Wristguards|p|U|a|16512||p^8^a^f
cnp|Knight-Lieutenant's Plate Boots|p|U|a|16509||p^7^a^f
cnq|Knight-Lieutenant's Plate Gauntlets|p|U|a|16510||p^7^a^f
cnr|Knight-Captain's Plate Girdle|p|U|a|16511||p^8^a^f
cnt|Knight-Lieutenant's Lamellar Sabatons|p|U|a|||p^7^a^f
cnu|Knight-Lieutenant's Lamellar Gauntlets|p|U|a|||p^7^a^f
cnv|Knight-Captain's Lamellar Cinch|p|U|a|||p^8^a^f
cnw|Knight-Captain's Lamellar Armsplints|p|U|a|||p^8^a^f
cnx|Knight-Captain's Silk Raiment|p|U|a|16491||p^8^a^f
cny|Knight-Captain's Silk Leggings|p|U|a|16490||p^8^a^f
cnz|Lieutenant Commander's Silk Spaulders|p|U|a|16492||p^10^a^f
co0|Lieutenant Commander's Crown|p|U|a|16489||p^10^a^f
co1|Knight-Captain's Leather Armor|p|U|a|16505||p^8^a^f
co2|Lieutenant Commander's Leather Veil|p|U|a|16506||p^10^a^f
co3|Knight-Captain's Leather Legguards|p|U|a|16508||p^8^a^f
co4|Lieutenant Commander's Leather Spaulders|p|U|a|16507||p^10^a^f
co5|Knight-Captain's Dragonhide Tunic|p|U|a|16504||p^8^a^f
co6|Knight-Captain's Dragonhide Leggings|p|U|a|16502||p^8^a^f
co7|Lieutenant Commander's Dragonhide Epaulets|p|U|a|16501||p^10^a^f
co8|Lieutenant Commander's Dragonhide Shroud|p|U|a|16503||p^10^a^f
co9|Knight-Captain's Chain Hauberk|p|U|a|16525||p^8^a^f
coa|Knight-Captain's Chain Leggings|p|U|a|16527||p^8^a^f
cob|Lieutenant Commander's Chain Pauldrons|p|U|a|16528||p^10^a^f
coc|Lieutenant Commander's Chain Helmet|p|U|a|||p^10^a^f
cod|Lieutenant Commander's Plate Helm|p|U|a|16514||p^10^a^f
coe|Knight-Captain's Plate Chestguard|p|U|a|16513||p^8^a^f
cof|Knight-Captain's Plate Leggings|p|U|a|16515||p^8^a^f
cog|Lieutenant Commander's Plate Pauldrons|p|U|a|16516||p^10^a^f
coh|Knight-Captain's Lamellar Breastplate|p|U|a|||p^8^a^f
coi|Lieutenant Commander's Lamellar Headguard|p|U|a|||p^10^a^f
coj|Knight-Captain's Lamellar Leggings|p|U|a|||p^8^a^f
cok|Lieutenant Commander's Lamellar Shoulders|p|U|a|||p^10^a^f
col|Marshal's Silk Footwraps|p|U|a|16539||p^12^a^f
com|Marshal's Silk Bracers|p|U|a|16538||p^12^a^f
con|Marshal's Silk Sash|p|U|a|16537||p^12^a^f
coo|Marshal's Silk Gloves|p|U|a|16540||p^12^a^f
cop|Field Marshal's Coronet|p|U|a|16533||p^13^a^f
coq|Marshal's Silk Leggings|p|U|a|16534||p^12^a^f
cor|Field Marshal's Silk Vestments|p|U|a|16535||p^13^a^f
cos|Field Marshal's Silk Spaulders|p|U|a|16536||p^13^a^f
cot|Marshal's Dragonhide Bracers|p|U|a|16553||p^12^a^f
cou|Marshal's Leather Footguards|p|U|a|16558||p^12^a^f
cov|Marshal's Dragonhide Waistguard|p|U|a|16556||p^12^a^f
cow|Marshal's Dragonhide Gauntlets|p|U|a|16555||p^12^a^f
cox|Field Marshal's Dragonhide Spaulders|p|U|a|16551||p^13^a^f
coy|Marshal's Dragonhide Legguards|p|U|a|16552||p^12^a^f
coz|Field Marshal's Dragonhide Helmet|p|U|a|16550||p^13^a^f
cp0|Field Marshal's Dragonhide Breastplate|p|U|a|16549||p^13^a^f
cp1|Field Marshal's Leather Chestpiece|p|U|a|16563||p^13^a^f
cp2|Marshal's Leather Handgrips|p|U|a|16560||p^12^a^f
cp3|Field Marshal's Leather Mask|p|U|a|16561||p^13^a^f
cp4|Marshal's Leather Leggings|p|U|a|16564||p^12^a^f
cp5|Field Marshal's Leather Epaulets|p|U|a|16562||p^13^a^f
cp6|Marshal's Leather Cinch|p|U|a|16557||p^12^a^f
cp7|Marshal's Dragonhide Boots|p|U|a|16554||p^12^a^f
cp8|Marshal's Leather Armsplints|p|U|a|16559||p^12^a^f
cp9|Marshal's Chain Bracers|p|U|a|16570||p^12^a^f
cpa|Marshal's Chain Boots|p|U|a|16569||p^12^a^f
cpb|Marshal's Chain Grips|p|U|a|16571||p^12^a^f
cpc|Marshal's Chain Girdle|p|U|a|16572||p^12^a^f
cpd|Field Marshal's Chain Helm|p|U|a|16566||p^13^a^f
cpe|Field Marshal's Chain Breastplate|p|U|a|16565||p^13^a^f
cpf|Marshal's Chain Legguards|p|U|a|16567||p^12^a^f
cpg|Field Marshal's Chain Spaulders|p|U|a|16568||p^13^a^f
cph|Marshal's Lamellar Armguards|p|U|a|||p^12^a^f
cpi|Marshal's Lamellar Belt|p|U|a|||p^12^a^f
cpj|Marshal's Lamellar Gloves|p|U|a|||p^12^a^f
cpk|Marshal's Lamellar Boots|p|U|a|||p^12^a^f
cpl|Field Marshal's Lamellar Chestplate|p|U|a|||p^13^a^f
cpm|Field Marshal's Lamellar Faceguard|p|U|a|||p^13^a^f
cpn|Marshal's Lamellar Legplates|p|U|a|||p^12^a^f
cpo|Field Marshal's Lamellar Pauldrons|p|U|a|||p^13^a^f
cpp|Field Marshal's Plate Armor|p|U|a|16541||p^13^a^f
cpq|Field Marshal's Plate Helm|p|U|a|16542||p^13^a^f
cpr|Marshal's Plate Legguards|p|U|a|16543||p^12^a^f
cps|Field Marshal's Plate Shoulderguards|p|U|a|16544||p^13^a^f
cpt|Marshal's Plate Bracers|p|U|a|16546||p^12^a^f
cpu|Marshal's Plate Girdle|p|U|a|16547||p^12^a^f
cpv|Marshal's Plate Boots|p|U|a|16545||p^12^a^f
cpw|Marshal's Plate Gauntlets|p|U|a|16548||p^12^a^f
cpx|Blood Guard's Silk Footwraps|p|U|h|16369||p^7^h^f
cpy|First Sergeant's Silk Cuffs|pv|U|h|18456||p^5^h^f
cpz|Blood Guard's Silk Gloves|p|U|h|16391||p^7^h^f
cq0|Legionnaire's Silk Belt|p|U|h|16367||p^8^h^f
cq1|Champion's Silk Hood|p|U|h|16416||p^10^h^f
cq2|Legionnaire's Silk Pants|p|U|h|16414||p^8^h^f
cq3|Legionnaire's Silk Robes|p|U|h|16413||p^8^h^f
cq4|Champion's Silk Shoulderpads|p|U|h|16415||p^10^h^f
cq5|Legionnaire's Dragonhide Armguards|p|U|h|16395||p^8^h^f
cq6|Blood Guard's Dragonhide Boots|p|U|h|16393||p^7^h^f
cq7|Legionnaire's Dragonhide Waistband|p|U|h|16399||p^8^h^f
cq8|Blood Guard's Dragonhide Gauntlets|p|U|h|16397||p^7^h^f
cq9|First Sergeant's Leather Armguards|pv|U|h|18452||p^5^h^f
cqa|Blood Guard's Leather Treads|p|U|h|16392||p^7^h^f
cqb|Blood Guard's Leather Vices|p|U|h|16396||p^7^h^f
cqc|Legionnaire's Leather Girdle|p|U|h|16398||p^8^h^f
cqd|Champion's Dragonhide Spaulders|p|U|h|16423||p^10^h^f
cqe|Legionnaire's Dragonhide Trousers|p|U|h|16422||p^8^h^f
cqf|Champion's Dragonhide Helm|p|U|h|16424||p^10^h^f
cqg|Legionnaire's Dragonhide Breastplate|p|U|h|16421||p^8^h^f
cqh|Legionnaire's Leather Hauberk|p|U|h|16417||p^8^h^f
cqi|Champion's Leather Headguard|p|U|h|16418||p^10^h^f
cqj|Champion's Leather Mantle|p|U|h|16420||p^10^h^f
cqk|Legionnaire's Leather Leggings|p|U|h|16419||p^8^h^f
cql|Blood Guard's Plate Boots|p|U|h|16405||p^7^h^f
cqm|Blood Guard's Plate Gloves|p|U|h|16406||p^7^h^f
cqn|Legionnaire's Plate Cinch|p|U|h|16407||p^8^h^f
cqo|Legionnaire's Plate Bracers|p|U|h|16404||p^8^h^f
cqp|Legionnaire's Plate Armor|p|U|h|16430||p^8^h^f
cqq|Champion's Plate Headguard|p|U|h|16429||p^10^h^f
cqr|Legionnaire's Plate Legguards|p|U|h|16431||p^8^h^f
cqs|Champion's Plate Pauldrons|p|U|h|16432||p^10^h^f
cqt|Legionnaire's Chain Bracers|p|U|h|16402||p^8^h^f
cqu|Blood Guard's Mail Walkers|p|U|h|||p^7^h^f
cqv|Blood Guard's Mail Grips|p|U|h|||p^7^h^f
cqw|Legionnaire's Mail Cinch|p|U|h|||p^8^h^f
cqx|Champion's Mail Helm|p|U|h|||p^10^h^f
cqy|Legionnaire's Mail Chestpiece|p|U|h|||p^8^h^f
cqz|Legionnaire's Mail Leggings|p|U|h|||p^8^h^f
cr0|Champion's Mail Shoulders|p|U|h|||p^10^h^f
cr1|Legionnaire's Chain Breastplate|p|U|h|16425||p^8^h^f
cr3|Legionnaire's Chain Leggings|p|U|h|16426||p^8^h^f
cr4|Champion's Chain Pauldrons|p|U|h|16427||p^10^h^f
cr5|Legionnaire's Chain Girdle|p|U|h|16400||p^8^h^f
cr6|Blood Guard's Chain Gauntlets|p|U|h|16403||p^7^h^f
cr7|Blood Guard's Chain Boots|p|U|h|16401||p^7^h^f
cr8|First Sergeant's Mail Wristguards|pv|U|h|||p^5^h^f~V^12799^44802^h^k
cr9|Warlord's Silk Cowl|p|U|h|16441||p^13^h^f
cra|General's Silk Trousers|p|U|h|16442||p^12^h^f
crb|Warlord's Silk Raiment|p|U|h|16443||p^13^h^f
crc|Warlord's Silk Amice|p|U|h|16444||p^13^h^f
crd|General's Silk Sash|p|U|h|16439||p^12^h^f
cre|General's Silk Cuffs|p|U|h|16438||p^12^h^f
crf|General's Silk Boots|p|U|h|16437||p^12^h^f
crg|General's Silk Handguards|p|U|h|16440||p^12^h^f
crh|Warlord's Plate Armor|p|U|h|16477||p^13^h^f
cri|Warlord's Plate Headpiece|p|U|h|16478||p^13^h^f
crj|General's Plate Leggings|p|U|h|16479||p^12^h^f
crk|Warlord's Plate Shoulders|p|U|h|16480||p^13^h^f
crl|General's Plate Boots|p|U|h|16483||p^12^h^f
crm|General's Plate Armguards|p|U|h|16481||p^12^h^f
crn|General's Plate Girdle|p|U|h|16482||p^12^h^f
cro|General's Plate Gauntlets|p|U|h|16484||p^12^h^f
crp|Warlord's Dragonhide Hauberk|p|U|h|16452||p^13^h^f
crq|Warlord's Dragonhide Helmet|p|U|h|16451||p^13^h^f
crr|Warlord's Dragonhide Epaulets|p|U|h|16449||p^13^h^f
crs|General's Dragonhide Leggings|p|U|h|16450||p^12^h^f
crt|General's Dragonhide Bracers|p|U|h|16445||p^12^h^f
cru|General's Dragonhide Boots|p|U|h|16459||p^12^h^f
crv|General's Dragonhide Gloves|p|U|h|16448||p^12^h^f
crw|General's Dragonhide Belt|p|U|h|16447||p^12^h^f
crx|General's Leather Girdle|p|U|h|16458||p^12^h^f
cry|General's Leather Treads|p|U|h|16446||p^12^h^f
crz|General's Leather Armsplints|p|U|h|16460||p^12^h^f
cs0|General's Leather Mitts|p|U|h|16454||p^12^h^f
cs1|Warlord's Leather Helm|p|U|h|16455||p^13^h^f
cs2|Warlord's Leather Spaulders|p|U|h|16457||p^13^h^f
cs3|Warlord's Leather Breastplate|p|U|h|16453||p^13^h^f
cs4|General's Leather Legguards|p|U|h|16456||p^12^h^f
cs5|Warlord's Chain Chestpiece|p|U|h|16466||p^13^h^f
cs6|Warlord's Chain Helmet|p|U|h|16465||p^13^h^f
cs7|General's Chain Legguards|p|U|h|16467||p^12^h^f
cs8|Warlord's Chain Shoulders|p|U|h|16468||p^13^h^f
cs9|General's Chain Sabatons|p|U|h|16462||p^12^h^f
csa|General's Chain Wristguards|p|U|h|16461||p^12^h^f
csb|General's Chain Gloves|p|U|h|16463||p^12^h^f
csc|General's Chain Girdle|p|U|h|16464||p^12^h^f
csd|General's Mail Boots|p|U|h|||p^12^h^f
cse|General's Mail Gauntlets|p|U|h|||p^12^h^f
csf|General's Mail Waistband|p|U|h|||p^12^h^f
csg|General's Mail Bracers|p|U|h|||p^12^h^f
csh|Warlord's Mail Armor|p|U|h|||p^13^h^f
csi|Warlord's Mail Helm|p|U|h|||p^13^h^f
csj|General's Mail Leggings|p|U|h|||p^12^h^f
csk|Warlord's Mail Spaulders|p|U|h|||p^13^h^f
ctc|Aquarius Belt|q|s||||q^31^Aquatic Form^16^h^s^1450^56.2^30.5^k~q^5061^Aquatic Form^16^a^s^1450^56.2^30.6^k
ctq|Thornflinger|q||a|||q^4902^Wildkin of Elune^52^a^k^1438^55.5^92^k
ctr|Opaline Medallion|q||a|||q^4902^Wildkin of Elune^52^a^k^1438^55.5^92^k
cuq|Wildhunter Cloak|q|s|h|||q^247^The Hunt Completed^25^h^s^1440^73.8^61.5^k
cur|Deftkin Belt|q|s|h|||q^824^Je'neu of the Earthen Ring^23^h^s^1440^73.6^60^k
cus|Driftmire Shield|q|s|h|||q^824^Je'neu of the Earthen Ring^23^h^s^1440^73.6^60^k
cut|Soft Willow Cape|q|s|h|||q^824^Je'neu of the Earthen Ring^23^h^s^1440^73.6^60^k
cuy|Vest of Elements|d|s||||d^229^General Drakkisath^0^0^s
cuz|Coif of Elements|d|s||||d^289^Darkmaster Gandling^0^0^s
cv1|Pauldrons of Elements|dw|s||||d^229^Warchief Rend Blackhand^22.22^0^s~m^10339^Gyth^20^s
cv3|Bindings of Elements|dw|s||||d^289^^0^0^s~d^329^^0^0^s
cv4|Gauntlets of Elements|d|s||||d^229^Pyroguard Emberseer^21.05^0^s
cv6|Beaststalker's Tunic|d|s||||d^229^General Drakkisath^0^0^s
cv7|Beaststalker's Boots|d|s||||d^329^Nerub'enkan^23.08^0^s
cv8|Beaststalker's Gloves|d|s||||d^229^War Master Voone^25^0^s
cv9|Beaststalker's Cap|d|s||||d^289^Darkmaster Gandling^12.5^0^s
cva|Beaststalker's Pants|d|s||||d^329^Baron Rivendare^0^0^s
cvb|Beaststalker's Mantle|d|s||||d^229^Overlord Wyrmthalak^33.33^0^s
cvc|Beaststalker's Belt|dw|s||||d^229^Quartermaster Zigris^28.57^0^s~m^10366^Rage Talon Dragon Guard^0^s
cvd|Beaststalker's Bindings|dw|s||||d^329^Black Guard Swordsmith^11.11^0^s~d^329^Crimson Hammersmith^11.11^0^s
cve|Magister's Boots|d|s||||d^329^Hearthsinger Forresten^33.33^0^s
cvf|Magister's Bindings|dw|s||||d^229^Quartermaster Zigris^14.29^0^s~m^9736^Quartermaster Zigris^0^s
cvg|Magister's Gloves|d|s||||d^289^Doctor Theolen Krastinov^50^0^s
cvh|Magister's Belt|dw|s||||d^289^Doctor Theolen Krastinov^25^0^s~d^229^^0^0^s
cvj|Magister's Leggings|d|s||||d^329^Baron Rivendare^23.08^0^s
cvl|Magister's Mantle|d|s||||d^289^Ras Frostwhisperer^11.11^0^s
cvm|Devout Robe|d|s||||d^229^General Drakkisath^12.5^0^s
cvo|Devout Gloves|d|s||||d^329^Archivist Galford^40^0^s
cvp|Devout Crown|d|s||||d^289^Darkmaster Gandling^50^0^s
cvq|Devout Skirt|d|s||||d^329^Baron Rivendare^23.08^0^s
cvr|Devout Mantle|dw|s||||d^229^^0^0^s~m^10264^Solakar Flamewreath^20^s
cvs|Devout Belt|dw|s||||d^229^Quartermaster Zigris^0^0^s~m^9818^Blackhand Summoner^0^s
cvt|Devout Bracers|dw|s||||d^329^^0^0^s~m^10398^Thuzadin Shadowcaster^0^s
cvu|Dreadmist Mask|d|s||||d^289^Darkmaster Gandling^0^0^s
cvv|Dreadmist Leggings|d|s||||d^329^Baron Rivendare^0^0^s
cvx|Dreadmist Mantle|d|s||||d^289^Jandice Barov^28.57^0^s
cvy|Dreadmist Belt|dw|s||||d^329^Baroness Anastari^7.69^0^s~d^289^^0^0^s
cvz|Dreadmist Bracers|dw|s||||d^229^Quartermaster Zigris^0^0^s~m^9817^Blackhand Dreadweaver^0^s
cw0|Dreadmist Sandals|d|s||||d^329^Baroness Anastari^7.69^0^s
cw1|Dreadmist Wraps|d|s||||d^289^Lorekeeper Polkelt^0^0^s
cw3|Shadowcraft Cap|d|s||||d^289^Darkmaster Gandling^0^0^s
cw4|Shadowcraft Spaulders|d|s||||d^329^Cannon Master Willey^10^0^s
cw5|Shadowcraft Pants|d|s||||d^329^Baron Rivendare^15.38^0^s
cw6|Shadowcraft Bracers|dw|s||||d^289^Instructor Malicia^0^0^s~d^329^^0^0^s
cw7|Shadowcraft Boots|d|s||||d^289^Rattlegore^22.22^0^s
cw8|Shadowcraft Gloves|d|s||||d^229^Shadow Hunter Vosh'gajin^0^0^s
cw9|Shadowcraft Belt|dw|s||||d^229^Quartermaster Zigris^14.29^0^s~d^229^Warchief Rend Blackhand^5.56^0^s
cwc|Wildheart Belt|dw|s||||d^289^The Ravenian^0^0^s~d^229^Quartermaster Zigris^0^0^s
cwe|Wildheart Spaulders|d|s||||d^229^Gizrul the Slavener^0^0^s
cwh|Shadowcraft Tunic|d|s||||d^229^General Drakkisath^18.75^0^s
cwi|Lightforge Bracers|dw|s||||d^289^Lord Alexei Barov^0^0^s~m^10409^Rockwing Screecher^0.7^k
cwj|Lightforge Belt|dw|s||||d^329^^0^0^s~m^10418^Crimson Guardsman^0^s
cwk|Lightforge Gauntlets|d|s||||d^329^Timmy the Cruel^40^0^s~d^329^Balnazzar^10^0^s
cwl|Lightforge Boots|dw|s||||d^329^Balnazzar^20^0^s~m^10812^Grand Crusader Dathrohan^0^s
cwm|Lightforge Breastplate|d|s||||d^229^General Drakkisath^25^0^s
cwn|Lightforge Helm|d|s||||d^289^Darkmaster Gandling^12.5^0^s
cwo|Lightforge Legplates|d|s||||d^329^Baron Rivendare^7.69^0^s
cwp|Lightforge Spaulders|d|s||||d^229^The Beast^22.22^0^s
cwq|Breastplate of Valor|d|s||||d^229^General Drakkisath^31.25^0^s
cwr|Helm of Valor|d|s||||d^289^Darkmaster Gandling^12.5^0^s
cws|Legplates of Valor|d|s||||d^329^Baron Rivendare^7.69^0^s
cwt|Spaulders of Valor|d|s||||d^229^Warchief Rend Blackhand^27.78^0^s
cwu|Boots of Valor|dw|s||||d^289^Kirtonos^33.33^0^s~m^10506^Kirtonos the Herald^11.11^s
cwv|Bracers of Valor|dw|s||||d^229^Quartermaster Zigris^14.29^0^s~d^229^The Beast^5.56^0^s
cww|Belt of Valor|dw|s||||d^329^Magistrate Barthilas^7.14^0^s~d^229^^0^0^s
cwx|Gauntlets of Valor|d|s||||d^329^Ramstein the Gorger^7.69^0^s
cwy|Witherseed Gloves|q|s||||q^5863^The Dunemaul Compound^44^^s^1446^52.8^27.4^k
cwz|Rugwood Mantle|q|s||||q^5863^The Dunemaul Compound^44^^s^1446^52.8^27.4^k
cx0|Shredder Operating Gloves|q|s|h|||q^6504^The Lost Pages^25^h^s^1440^70^71.1^k
cx1|Oilrag Handwraps|q|s|h|||q^6504^The Lost Pages^25^h^s^1440^70^71.1^k
cxs|Furbolg Medicine Pouch|ev|||||V^11555^150000^^k~r^576^5^Timbermaw Hold^k
cxt|Furbolg Medicine Totem|ev|||||V^11555^133081^^k~r^576^5^Timbermaw Hold^k
cyc|Captain Rackmore's Wheel|q|s||||q^6161^Claim Rackmore's Treasure!^31^^s^1443^36.1^30.4^k
cyd|Captain Rackmore's Tiller|q|s||||q^6161^Claim Rackmore's Treasure!^31^^s^1443^36.1^30.4^k
cyf|Silkstream Cuffs|q|s||||q^6027^Book of the Ancients^33^^s^1443^38.9^27.2^k
cyh|Arcmetal Shoulders|q|s||||q^6027^Book of the Ancients^33^^s^1443^38.9^27.2^k
cyi|Gripsteel Wristguards|q|s|h|||q^5581^Portals of the Legion^33^h^s^1443^25.8^68.2^k
d0p|Braidfur Gloves|q|s|h|||q^5581^Portals of the Legion^33^h^s^1443^25.8^68.2^k
d12|Outlaw Sabre|q|s|h|||q^6922^Baron Aquanis^25^h^s
d13|Witch's Finger|q|s|h|||q^6922^Baron Aquanis^25^h^s
d15|Polished Walking Staff|q|s|h|||q^6544^Torek's Assault^20^h^s^1440^68.3^75.3^k
d16|Slatemetal Cutlass|q|s|h|||q^6544^Torek's Assault^20^h^s^1440^68.3^75.3^k
d17|Claystone Shortsword|q|s|h|||q^6284^Arachnophobia^16^h^s^1442^59.1^75.8^k
d1a|Clear Crystal Rod|q|s|h|||q^6284^Arachnophobia^16^h^s^1442^59.1^75.8^k
d3j|Warsong Sash|q|s|h|||q^6571^Warsong Supplies^22^h^s^1440^71.4^67.7^k
d3l|Warsong Boots|q|s|h|||q^6571^Warsong Supplies^22^h^s^1440^71.4^67.7^k
d3m|Warsong Gauntlets|q|s|h|||q^6571^Warsong Supplies^22^h^s^1440^71.4^67.7^k
d3p|Owlbeard Bracers|q|s|h|||q^6481^Earthen Arise^15^h^s^1442^47.2^64.1^k
d3r|Molten Helm|c|||||c^Leatherworking^300^20854^f
d3s|Black Dragonscale Boots|c|||||c^Leatherworking^300^20855^f
d3t|Windseeker Boots|q|s|h|||q^6381^New Life^20^h^s
d3u|Sandspire Gloves|q|s|h|||q^6381^New Life^20^h^s
d3v|Screecher Belt|q|s|h|||q^6283^Bloodfury Bloodline^21^h^s^1442^47.2^61.1^k
d3y|Spritekin Cloak|q|s|h|||q^6283^Bloodfury Bloodline^21^h^s^1442^47.2^61.1^k
d40|Smokey's Explosive Launcher|q|s||||q^6041^When Smokey Sings, I Get Violent^54^^s^1423^70.8^48.5^k
d41|Smokey's Fireshooter|q|s||||q^6041^When Smokey Sings, I Get Violent^54^^s^1423^70.8^48.5^k
d42|Duskwing Gloves|q|s|h|||q^6135^Duskwing, Oh How I Hate Thee...^56^h^s^1423^22.3^63.5^k
d43|Duskwing Mantle|q|s|h|||q^6135^Duskwing, Oh How I Hate Thee...^56^h^s^1423^22.3^63.5^k
d44|Gorewood Bow|q|s||||q^6148^The Scarlet Oracle, Demetria^56^h^s^1423^22.2^63.5^k~q^6187^Order Must Be Restored^56^a^s^1453^80.2^38.5^k
d45|Stormrager|q|s||||q^6148^The Scarlet Oracle, Demetria^56^h^s^1423^22.2^63.5^k~q^6187^Order Must Be Restored^56^a^s^1453^80.2^38.5^k
d46|Sacred Protector|q|s||||q^6148^The Scarlet Oracle, Demetria^56^h^s^1423^22.2^63.5^k~q^6187^Order Must Be Restored^56^a^s^1453^80.2^38.5^k
d4b|Skullstone Hammer|q|s|h|||q^6136^The Corpulent One^56^h^s^1423^22.3^63.5^k
d4c|Sarah's Guide|q|s|h|||q^6136^The Corpulent One^56^h^s^1423^22.3^63.5^k
d4d|Boorguard Tunic|q|s|h|||q^6621^King of the Foulweald^21^h^s^1440^11.9^34.5^k
d4e|Cobalt Legguards|q|s|h|||q^6621^King of the Foulweald^21^h^s^1440^11.9^34.5^k
d4f|Stonerender Gauntlets|w|s||||m^8897^Doomforge Craftsman^0^s
d4l|Dark Iron Leggings|c|||||c^Blacksmithing^300^20876^f
d4m|Dark Iron Bracers|c|||||c^Blacksmithing^270^20874^f
d4n|Dark Iron Reaver|c|||||c^Blacksmithing^300^20890^f
d4o|Dark Iron Destroyer|c|||||c^Blacksmithing^300^20897^f
d5b|Skullbreaker|Q|s|h|||q^6521^An Unholy Alliance^31^h^s^1458^56.3^92.6^k
d5e|Nail Spitter|Q|s|h|||q^6521^An Unholy Alliance^31^h^s^1458^56.3^92.6^k
d5f|Zealot's Robe|Q|s|h|||q^6521^An Unholy Alliance^31^h^s^1458^56.3^92.6^k
d5g|Will of the Martyr|Q|s||||q^5125^Aurius' Reckoning^55^^s
d5h|Blood of the Martyr|Q|s||||q^5125^Aurius' Reckoning^55^^s
d5i|Gutterblade|q|s|a|||q^1046^Raene's Cleansing^25^a^s
d5j|Luminescent Amice|q|s|a|||q^1035^Fallen Sky Lake^25^a^s^1440^37.3^51.8^k
d5m|Chan's Imperial Robes|w|||||w^0^0^k
d5r|Changuk Smasher|w|||||w^0^0^k
d60|Shard of the Scale|r|||||d^249^Onyxia^8^1^k
d63|Ancient Cornerstone Grimoire|r|||||d^249^Onyxia^25^1^k
d64|Deathbringer|r|||||d^249^Onyxia^8^1^k
d6b|Vis'kag the Bloodletter|r|||||d^249^Onyxia^8^1^k
d6e|Sapphiron Drape|r|||||d^249^Onyxia^25^1^k
d7b|Blazefury Medallion|rw|||||m^12397^Lord Kazzak^19^k
d9b|Dented Buckler|v|s|h|||V^3161^34^h^s
d9c|Small Shield|vw|s||||V^251965^34^^s~m^11040^Watcher Brownell^0.02^k
d9d|Round Buckler|v||h|17186||V^3167^243^h^s
d9e|Small Targe|v|s|a|17185||V^4240^243^a^s
d9f|Banded Buckler|vw|s||||V^4187^1078^^s~m^3528^Pyrewood Armorer^100^k
d9g|Ringed Buckler|v|s||||V^3493^2265^^s
d9h|Metal Buckler|v|s||||V^2845^12043^^s
d9i|Ornate Buckler|v|s||||V^8129^34609^^s
d9k|Reinforced Targe|v|s||||V^28990^4399^^s
d9l|Sulfuron Hammer|c|||||c^Blacksmithing^300^21161^f
dic|Forcestone Buckler|Q|s|h|||q^1049^Compendium of the Fallen^33^h^s^1456^34.6^47.3^k
dju|Knight-Lieutenant's Dreadweave Boots|p|U|a|||p^7^a^f
djv|Knight-Captain's Dreadweave Bracers|p|U|a|17575||p^8^a^f
djw|Knight-Lieutenant's Dreadweave Gloves|p|U|a|||p^7^a^f
djx|Knight-Captain's Dreadweave Belt|p|U|a|17574||p^8^a^f
djy|Lieutenant Commander's Headguard|p|U|a|17570||p^10^a^f
djz|Knight-Captain's Dreadweave Leggings|p|U|a|||p^8^a^f
dk0|Knight-Captain's Dreadweave Robe|p|U|a|17572||p^8^a^f
dk1|Lieutenant Commander's Dreadweave Mantle|p|U|a|17573||p^10^a^f
dk2|Champion's Dreadweave Hood|p|U|h|17566||p^10^h^f
dk3|Legionnaire's Dreadweave Leggings|p|U|h|||p^8^h^f
dk4|Legionnaire's Dreadweave Robe|p|U|h|17568||p^8^h^f
dk5|Champion's Dreadweave Shoulders|p|U|h|17569||p^10^h^f
dk6|Legionnaire's Dreadweave Belt|p|U|h|17565||p^8^h^f
dk7|Legionnaire's Dreadweave Bracers|p|U|h|17563||p^8^h^f
dk8|Blood Guard's Dreadweave Boots|p|U|h|||p^7^h^f
dk9|Blood Guard's Dreadweave Gloves|p|U|h|||p^7^h^f
dka|Field Marshal's Coronal|p|U|a|17591||p^13^a^f
dkb|Marshal's Dreadweave Leggings|p|U|a|17593||p^12^a^f
dkc|Field Marshal's Dreadweave Shoulders|p|U|a|17590||p^13^a^f
dkd|Field Marshal's Dreadweave Robe|p|U|a|17592||p^13^a^f
dke|Marshal's Dreadweave Cuffs|p|U|a|17587||p^12^a^f
dkf|Marshal's Dreadweave Boots|p|U|a|17586||p^12^a^f
dkg|Marshal's Dreadweave Gloves|p|U|a|17588||p^12^a^f
dkh|Marshal's Dreadweave Sash|p|U|a|17589||p^12^a^f
dki|General's Dreadweave Boots|p|U|h|17583||p^12^h^f
dkj|General's Dreadweave Bracers|p|U|h|17582||p^12^h^f
dkk|General's Dreadweave Gloves|p|U|h|17584||p^12^h^f
dkl|General's Dreadweave Belt|p|U|h|17585||p^12^h^f
dkm|Warlord's Dreadweave Mantle|p|U|h|17580||p^13^h^f
dkn|Warlord's Dreadweave Hood|p|U|h|17578||p^13^h^f
dko|Warlord's Dreadweave Robe|p|U|h|17581||p^13^h^f
dkp|General's Dreadweave Pants|p|U|h|17579||p^12^h^f
dkq|Knight-Lieutenant's Satin Boots|p|U|a|17616||p^7^a^f
dkr|Knight-Captain's Satin Cuffs|p|U|a|17615||p^8^a^f
dks|Knight-Lieutenant's Satin Gloves|p|U|a|17617||p^7^a^f
dkt|Knight-Captain's Satin Cord|p|U|a|17614||p^8^a^f
dku|Lieutenant Commander's Diadem|p|U|a|17610||p^10^a^f
dkv|Knight-Captain's Satin Leggings|p|U|a|17611||p^8^a^f
dkw|Knight-Captain's Satin Robes|p|U|a|17612||p^8^a^f
dkx|Lieutenant Commander's Satin Amice|p|U|a|17613||p^10^a^f
dky|Field Marshal's Headdress|p|U|a|17623||p^13^a^f
dkz|Marshal's Satin Pants|p|U|a|17625||p^12^a^f
dl0|Field Marshal's Satin Mantle|p|U|a|17622||p^13^a^f
dl1|Field Marshal's Satin Vestments|p|U|a|17624||p^13^a^f
dl2|Marshal's Satin Bracers|p|U|a|17619||p^12^a^f
dl3|Marshal's Satin Sandals|p|U|a|17618||p^12^a^f
dl4|Marshal's Satin Gloves|p|U|a|17620||p^12^a^f
dl5|Marshal's Satin Sash|p|U|a|17621||p^12^a^f
dl6|Champion's Satin Cowl|p|U|h|17598||p^10^h^f
dl7|Legionnaire's Satin Trousers|p|U|h|17599||p^8^h^f
dl8|Legionnaire's Satin Vestments|p|U|h|17600||p^8^h^f
dl9|Champion's Satin Shoulderpads|p|U|h|17601||p^10^h^f
dla|Legionnaire's Satin Sash|p|U|h|17597||p^8^h^f
dlb|Legionnaire's Satin Cuffs|p|U|h|17595||p^8^h^f
dlc|Blood Guard's Satin Boots|p|U|h|17594||p^7^h^f
dld|Blood Guard's Satin Gloves|p|U|h|17596||p^7^h^f
dle|General's Satin Boots|p|U|h|17607||p^12^h^f
dlf|General's Satin Bracers|p|U|h|17606||p^12^h^f
dlg|General's Satin Gloves|p|U|h|17608||p^12^h^f
dlh|General's Satin Cinch|p|U|h|17609||p^12^h^f
dli|Warlord's Satin Mantle|p|U|h|17604||p^13^h^f
dlj|Warlord's Satin Cowl|p|U|h|17602||p^13^h^f
dlk|Warlord's Satin Robes|p|U|h|17605||p^13^h^f
dll|General's Satin Leggings|p|U|h|17603||p^12^h^f
dna|Master Hunter's Bow|q|s||||q^208^Big Game Hunter^38^^s^1434^35.7^10.8^k
dnb|Master Hunter's Rifle|q|s||||q^208^Big Game Hunter^38^^s^1434^35.7^10.8^k
dnc|Jungle Boots|q|s||||q^338^The Green Hills of Stranglethorn^35^^s^1434^35.7^10.5^k
dng|Horn Ring|q|s|h|||q^6641^Vorsha the Lasher^20^h^s^1440^12^34.6^k
dni|Band of the Fist|Q|s|h|||q^6565^Allegiance to the Old Gods^21^h^s^1440^11.6^34.3^k
dnj|Chestnut Mantle|Q|s|h|||q^6565^Allegiance to the Old Gods^21^h^s^1440^11.6^34.3^k
dns|Edge of Winter|c|||||c^Blacksmithing^165^21913^f
dnt|Thrash Blade|Q|s||||q^7064^Corruption of Earth and Seed^46^h^s^1443^26.9^77.7^k~q^7065^Corruption of Earth and Seed^46^a^s^1443^63.9^10.6^k
dnv|Gemshard Heart|d|s||||d^349^Princess Theradras^30^0^s
dny|Charstone Dirk|d|s||||d^349^Princess Theradras^30^0^s
dnz|Elemental Rockridge Leggings|d|s||||d^349^Princess Theradras^20^0^s
do1|Blackstone Ring|d|s||||d^349^Princess Theradras^30^0^s
do2|Bracers of the Stone Princess|d|s||||d^349^Princess Theradras^70^0^s
do3|Eye of Theradras|d|s||||d^349^Princess Theradras^20^0^s
do5|Megashot Rifle|d|s||||d^349^Tinkerer Gizlock^37.5^0^s
do6|Gizlock's Hypertech Buckler|d|s||||d^349^Tinkerer Gizlock^12.5^0^s
do7|Inventor's Focal Sword|d|s||||d^349^Tinkerer Gizlock^50^0^s
do9|Gloves of the Greatfather|c|||||c^Leatherworking^165^21943^f
dog|Albino Crocscale Boots|d|s||||d^349^Rotgrip^30^0^s
doi|Gatorbite Axe|d|s||||d^349^Rotgrip^40^0^s
dok|Rotgrip Mantle|d|s||||d^349^Rotgrip^30^0^s
dom|Helm of the Mountain|d|s||||d^349^Landslide^22.22^0^s
doo|Rockgrip Gauntlets|d|s||||d^349^Landslide^22.22^0^s
dop|Cloud Stone|d|s||||d^349^Landslide^44.44^0^s
doq|Claw of Celebras|d|s||||d^349^Celebras the Cursed^44.44^0^s
dor|Grovekeeper's Drape|d|s||||d^349^Celebras the Cursed^22.22^0^s
dos|Soothsayer's Headdress|d|s||||d^349^Celebras the Cursed^33.33^0^s
dot|Nature's Embrace|d|s||||d^349^^0^0^s
dou|Fungus Shroud Armor|d|s||||d^349^^0^0^s
dov|Resurgence Rod|Q|s||||q^7064^Corruption of Earth and Seed^46^h^s^1443^26.9^77.7^k~q^7065^Corruption of Earth and Seed^46^a^s^1443^63.9^10.6^k
dox|Noxious Shooter|d|s||||d^349^Noxxion^22.22^0^s
doy|Noxxion's Shackles|d|s||||d^349^Noxxion^33.33^0^s
dp0|Vinerot Sandals|d|s||||d^349^Razorlash^44.44^0^s
dp1|Phytoskin Spaulders|d|s||||d^349^Razorlash^44.44^0^s
dp3|Brusslehide Leggings|d|s||||d^349^Razorlash^11.11^0^s
dp4|Satyr's Lash|d|s||||d^349^Lord Vyletongue^22.22^0^s
dp5|Verdant Keeper's Aim|Q|s||||q^7064^Corruption of Earth and Seed^46^h^s^1443^26.9^77.7^k~q^7065^Corruption of Earth and Seed^46^a^s^1443^63.9^10.6^k
dp6|Infernal Trickster Leggings|d|s||||d^349^Lord Vyletongue^33.33^0^s
dp7|Satyrmane Sash|d|s||||d^349^Lord Vyletongue^11.11^0^s
dpi|Princess Theradras' Scepter|d|s||||d^349^Princess Theradras^0^0^s
dpj|Bloomsprout Headpiece|d|s||||d^349^^0^0^s
dpk|Woodseed Hoop|Q|s||||q^7029^Vyletongue Corruption^42^h^s^1443^23.2^70.2^k~q^7041^Vyletongue Corruption^42^a^s^1443^68.4^8.9^k
dpm|Branchclaw Gauntlets|Q|s||||q^7029^Vyletongue Corruption^42^h^s^1443^23.2^70.2^k~q^7041^Vyletongue Corruption^42^a^s^1443^68.4^8.9^k
dpo|Zealous Shadowshard Pendant|Q|s||||q^7068^Shadowshard Fragments^39^h^s^1454^39^86.1^k~q^7070^Shadowshard Fragments^39^a^s^1445^66.4^49.3^k
dpp|Prodigious Shadowshard Pendant|Q|s||||q^7068^Shadowshard Fragments^39^h^s^1454^39^86.1^k~q^7070^Shadowshard Fragments^39^a^s^1445^66.4^49.3^k
dpr|Acumen Robes|Q|s||||q^7028^Twisted Evils^42^^s^1443^62.2^39.6^k
dps|Sprightring Helm|Q|s||||q^7028^Twisted Evils^42^^s^1443^62.2^39.6^k
dpt|Relentless Chain|Q|s||||q^7028^Twisted Evils^42^^s^1443^62.2^39.6^k
dpu|Sagebrush Girdle|Q|s||||q^7029^Vyletongue Corruption^42^h^s^1443^23.2^70.2^k~q^7041^Vyletongue Corruption^42^a^s^1443^68.4^8.9^k
dpv|Hulkstone Pauldrons|Q|s||||q^7028^Twisted Evils^42^^s^1443^62.2^39.6^k
dpw|Blade of Eternal Darkness|d|||||d^349^Princess Theradras^0.5^0^k
dt9|Stormpike Insignia Rank 3|q|sU|a|17906||q^7169^Honored Amongst the Guard^55^a^s^1416^39.5^81.2^k
dta|Stormpike Insignia Rank 4|q|sU|a|17907||q^7170^Earned Reverence^55^a^s^1416^39.5^81.2^k
dtb|Stormpike Insignia Rank 5|q|U|a|17908||q^7171^Legendary Heroes^55^a^k^1416^39.5^81.2^k
dtc|Stormpike Insignia Rank 6|q|U|a|17909||q^7172^The Eye of Command^55^a^k^1416^39.5^81.2^k
dte|Frostwolf Insignia Rank 3|q|U|h|17901||q^7164^Honored Amongst the Clan^55^h^k
dtf|Frostwolf Insignia Rank 4|q|U|h|17902||q^7165^Earned Reverence^55^h^k^1416^62.3^58.9^k
dtg|Frostwolf Insignia Rank 5|q|U|h|17903||q^7166^Legendary Heroes^55^h^k^1416^62.3^58.9^k
dth|Frostwolf Insignia Rank 6|q|U|h|17904||q^7167^The Eye of Command^55^h^k^1416^62.3^58.9^k
dtu|Lionfur Armor|w|||||w^0^0^k
duf|Fist of Stone|d|s||||d^349^Landslide^11.11^0^s
dwm|Royal Seal of Alexis|Q|s|h|||q^6163^Ramstein^56^h^s
dx7|Coal Miner Boots|d|s||||d^230^Hurley Blackbreath^40^0^s
dx8|Hurley's Tankard|d|s||||d^230^Hurley Blackbreath^30^0^s
dxc|Mastersmith's Hammer|d|s||||d^229^^0^0^s
dya|Zum'rah's Vexing Cane|d|s||||d^209^Witch Doctor Zum'rah^40.91^0^s
dyb|Jumanza Grips|d|s||||d^209^Witch Doctor Zum'rah^31.82^0^s
dyu|Dragonrider Boots|d|s||||d^229^Warchief Rend Blackhand^0^0^s
e1m|Eskhandar's Left Claw|rw|||||m^6109^Azuregos^19^k
e1o|Eskhandar's Pelt|rw|||||m^12397^Lord Kazzak^19^k
e1p|Eskhandar's Collar|r|||||d^249^Onyxia^25^1^k
e2m|Shadowskin Gloves|c|s||||c^Leatherworking^175^22711^f
e41|Barbed Thorn Necklace|w|s||||m^11464^Warpwood Tangler^0^s~m^13021^Warpwood Crusher^0^s
e48|Marksman Bands|w|||||w^0^0^k
e4a|Unbridled Leggings|w|||||w^0^0^k
e4d|Lethtendris's Wand|d|s||||d^429^Lethtendris^0^0^s
e4e|Band of Vigor|d|s||||d^429^Lethtendris^0^0^s
e4g|Greenroot Mail|w|s||||m^14354^Pusillin^0^s
e4h|Breakwater Legguards|d|s||||d^429^Hydrospawn^0^0^s
e4i|Gloves of Shadowy Mist|d|s||||d^429^Zevrim Thornhoof^0^0^s
e4j|Riptide Shoes|d|s||||d^429^Hydrospawn^0^0^s
e4l|Gloves of Restoration|d|s||||d^429^Alzzin the Wildshaper^0^0^s
e4m|Fiendish Machete|d|s||||d^429^Alzzin the Wildshaper^0^0^s
e4n|Quel'dorai Channeling Rod|d|s||||d^429^Lethtendris^0^0^s
e4o|Energized Chestplate|d|s||||d^429^Alzzin the Wildshaper^20^0^k
e4p|Helm of Awareness|d|s||||d^429^Zevrim Thornhoof^0^0^s
e4q|Ring of Demonic Guile|d|s||||d^429^Alzzin the Wildshaper^0^0^s
e4r|Ring of Demonic Potency|d|s||||d^429^Alzzin the Wildshaper^0^0^s
e4s|Obsidian Bauble|dw|s||||d^429^Pusillin^0^0^s~m^14354^Pusillin^0^s
e4t|Tempest Talisman|d|s||||d^429^Hydrospawn^0^0^s
e4u|Merciful Greaves|d|s||||d^429^Alzzin the Wildshaper^0^0^s
e4w|Demondash Spaulders|dw|s||||d^429^Pusillin^0^0^s~m^14354^Pusillin^0^s
e4x|Energetic Rod|d|s||||d^429^Alzzin the Wildshaper^0^0^s
e4y|Waterspout Boots|d|s||||d^429^Hydrospawn^0^0^s
e4z|Satyr's Bow|d|s||||d^429^Zevrim Thornhoof^0^0^s
e50|Waveslicer|d|s||||d^429^Hydrospawn^0^0^s
e51|Felhide Cap|d|s||||d^429^Lethtendris^0^0^s
e53|Whipvine Cord|d|s||||d^429^Alzzin the Wildshaper^0^0^s
e54|Shadewood Cloak|d|s||||d^429^Alzzin the Wildshaper^0^0^s
e5d|Orphic Bracers|w|||||w^0^0^k
e5e|Wand of Arcane Potency|w|s||||m^11483^Mana Remnant^0^s
e5k|Stonebark Gauntlets|w|||||w^0^0^k
e5m|Threadbare Trousers|d|s||||d^429^Tsu'zee^0^0^s
e5n|Well Balanced Axe|d|s||||d^429^Illyanna Ravenoak^0^0^s
e5o|Quel'Serrar|Q|U||||q^7509^The Forging of Quel'Serrar^60^^k
e5p|Gauntlets of Accuracy|d|s||||d^429^Illyanna Ravenoak^0^0^s
e5q|Amplifying Cloak|d|s||||d^429^Magister Kalendris^0^0^s
e5r|Magically Sealed Bracers|d|||||d^429^Magister Kalendris^20^0^k
e5s|Petrified Bark Shield|d|s||||d^429^Tendris Warpwood^0^0^s
e5t|Stoneflower Staff|d|s||||d^429^Tendris Warpwood^0^0^s
e5u|Pimgib's Collar|d|s||||d^429^^14^0^k
e66|Gordok's Handguards|Q|||||q^1318^Unfinished Gordok Business^56^^k~q^7703^Unfinished Gordok Business^56^^k
e67|Gordok's Gauntlets|Q|||||q^1318^Unfinished Gordok Business^56^^k~q^7703^Unfinished Gordok Business^56^^k
e68|Gordok's Gloves|Q|||||q^1318^Unfinished Gordok Business^56^^k~q^7703^Unfinished Gordok Business^56^^k
e69|Gordok's Handwraps|Q|||||q^1318^Unfinished Gordok Business^56^^k~q^7703^Unfinished Gordok Business^56^^k
e6a|Vigilance Charm|d|s||||d^429^Immol'thar^0^0^s
e6b|Mindtap Talisman|d|s||||d^429^Magister Kalendris^0^0^s
e6c|Blade of the New Moon|d|s||||d^429^Immol'thar^0^0^s
e6d|Chestplate of Tranquility|d|s||||d^429^Prince Tortheldrin^0^0^s
e6f|Bracers of the Eclipse|d|||||d^429^Prince Tortheldrin^20^0^k
e6g|Timeworn Mace|d|s||||d^429^Prince Tortheldrin^0^0^s
e6h|Quickdraw Gloves|d|s||||d^429^Immol'thar^0^0^s
e6i|Silvermoon Leggings|d|s||||d^429^Prince Tortheldrin^0^0^s
e6j|Odious Greaves|d|s||||d^429^Immol'thar^0^0^s
e6k|Eldritch Reinforced Legplates|d|s||||d^429^Prince Tortheldrin^0^0^s
e6l|Evil Eye Pendant|d|s||||d^429^Immol'thar^0^0^s
e6n|Force Imbued Gauntlets|d|s||||d^429^Illyanna Ravenoak^0^0^s
e6o|Bile-etched Spaulders|d|s||||d^429^Immol'thar^0^0^s
e6p|Robe of Everlasting Night|d|s||||d^429^Immol'thar^0^0^s
e6q|Padre's Trousers|d|s||||d^429^Illyanna Ravenoak^0^0^s
e6r|Brightspark Gloves|d|s||||d^429^Tsu'zee^0^0^s
e6s|Stoneshatter|d|s||||d^429^Prince Tortheldrin^0^0^s
e6t|Cloak of the Cosmos|d|s||||d^429^Immol'thar^0^0^s
e6v|Eyestalk Cord|d|s||||d^429^Immol'thar^0^0^s
e6x|Warpwood Binding|d|s||||d^429^Tendris Warpwood^0^0^s
e6y|Demon Howl Wristguards|d|s||||d^429^Immol'thar^0^0^s
e6z|Emerald Flame Ring|d|s||||d^429^Prince Tortheldrin^0^0^s
e70|Mind Carver|d|s||||d^429^Prince Tortheldrin^0^0^s
e74|Ring of Living Stone|q|s||||q^6845^Uncovering Past Secrets^54^^s^1450^47.8^39.7^k
e76|Glowing Crystal Ring|q|s||||q^6845^Uncovering Past Secrets^54^^s^1450^47.8^39.7^k
e77|Dragonslayer's Signet|qr|||||q^7491^For All To See^60^h^k^1454^31.7^37.8^k~q^7496^Celebrating Good Times^60^a^k^1453^80.2^38.4^k
e78|Onyxia Tooth Pendant|qr|||||q^7491^For All To See^60^h^k^1454^31.7^37.8^k~q^7496^Celebrating Good Times^60^a^k^1453^80.2^38.4^k
e79|Belt of the Archmage|c|||||c^Tailoring^295^22866^f
e7a|Onyxia Blood Talisman|qr|||||q^7491^For All To See^60^h^k^1454^31.7^37.8^k~q^7496^Celebrating Good Times^60^a^k^1453^80.2^38.4^k
e7b|Felcloth Gloves|c|s||||c^Tailoring^280^22867^f
e7c|Inferno Gloves|c|||||c^Tailoring^280^22868^f
e7d|Mooncloth Gloves|c|||||c^Tailoring^280^22869^f
e7e|Sprinter's Sword|Q|s||||q^7441^Pusillin and the Elder Azj'Tordin^54^^s^1444^76.9^37.3^k
e7f|Spry Boots|Q|s||||q^7441^Pusillin and the Elder Azj'Tordin^54^^s^1444^76.9^37.3^k
e7h|Cloak of Warding|c|||||c^Tailoring^280^22870^f
e7o|Bonecrusher|Q|s||||q^7462^The Treasure of the Shen'dralar^56^a^s~q^7877^The Treasure of the Shen'dralar^56^h^s
e7p|Backwood Helm|Q|s||||q^7462^The Treasure of the Shen'dralar^56^a^s~q^7877^The Treasure of the Shen'dralar^56^h^s
e7s|Sedge Boots|Q|s||||q^7462^The Treasure of the Shen'dralar^56^a^s~q^7877^The Treasure of the Shen'dralar^56^h^s
e7t|Kreeg's Mug|d|s||||d^429^Stomper Kreeg^0^0^s
e7v|Sergeant's Cloak|pv|U|h|18440||p^3^^f
e7w|Senior Sergeant's Insignia|pv|U|h|18444||p^4^h^f
e7x|First Sergeant's Plate Bracers|pv|U|h|18445||p^5^h^f
e7y|First Sergeant's Plate Bracers|pv|U|h|18447||p^5^h^f
e80|First Sergeant's Mail Wristguards|pv|U|h|||p^5^h^f~V^12799^21742^h^k
e82|First Sergeant's Dragonhide Armguards|pv|U|h|18454||p^5^h^f
e83|First Sergeant's Leather Armguards|pv|U|h|18453||p^5^h^f
e84|First Sergeant's Dragonhide Armguards|pv|U|h|18455||p^5^h^f
e85|First Sergeant's Silk Cuffs|pv|U|h|18457||p^5^h^f
e88|Sergeant's Cape|pv|U|a|18427||p^3^^f~V^12805^6443^a^k
e89|Sergeant's Cape|pv|U|a|16341||p^3^^f~V^12805^20891^a^k
e8a|Master Sergeant's Insignia|pv|U|a|15200||p^4^a^f~V^12805^20000^a^k
e8b|Master Sergeant's Insignia|pv|U|a|16335||p^4^a^f~V^12805^40000^a^k
e8c|Master Sergeant's Insignia|pv|U|a|18428||p^4^a^f~V^12805^30000^a^k
e8d|Sergeant Major's Plate Wristguards|pv|U|a|18429||p^5^a^f~V^12805^29021^a^k
e8f|Sergeant Major's Plate Wristguards|pv|U|a|18430||p^5^a^f~V^12805^14235^a^k
e8g|Sergeant Major's Chain Armguards|pv|U|a|16532||p^5^a^f~V^12805^44007^a^k
e8h|Sergeant Major's Chain Armguards|pv|U|a|18432||p^5^a^f~V^12805^21507^a^k
e8i|Robe of Combustion|d|s||||d^429^Guard Mol'dar^0^0^s~d^429^Guard Fengus^0^0^s
e8j|Hyena Hide Belt|d|s||||d^429^Guard Mol'dar^0^0^s~d^429^Guard Fengus^0^0^s
e8k|Sergeant Major's Leather Armsplints|pv|U|a|16497||p^5^a^f~V^12805^34553^a^k
e8l|Sergeant Major's Leather Armsplints|pv|U|a|18435||p^5^a^f~V^12805^16890^a^k
e8m|Sergeant Major's Dragonhide Armsplints|pv|U|a|18434||p^5^a^f~V^12805^34815^a^k
e8n|Sergeant Major's Dragonhide Armsplints|pv|U|a|18436||p^5^a^f~V^12805^17020^a^k
e8o|Sergeant Major's Silk Cuffs|pv|U|a|16486||p^5^a^f~V^12805^28065^a^k
e8p|Sergeant Major's Silk Cuffs|pv|U|a|18437||p^5^a^f~V^12805^13373^a^k
e8q|Modest Armguards|d|s||||d^429^Guard Mol'dar^0^0^s~d^429^Guard Fengus^0^0^s
e8r|Gallant's Wristguards|d|s||||d^429^Guard Mol'dar^0^0^s~d^429^Guard Fengus^0^0^s
e8t|Sergeant's Cloak|pv|U|h|16342||p^3^^f
e8v|Ogre Pocket Knife|d|s||||d^429^Guard Mol'dar^0^0^s~d^429^Guard Fengus^0^0^s
e8w|Gordok Nose Ring|d|s||||d^429^Guard Fengus^0^0^s~d^429^Guard Slip'kik^0^0^s
e8x|Royal Seal of Eldre'Thalas|Q|U||||q^7498^Garona: A Study on Stealth and Treachery^55^^k
e8y|Royal Seal of Eldre'Thalas|Q|U||||q^7499^Codex of Defense^55^^k
e8z|Royal Seal of Eldre'Thalas|Q|U||||q^7502^Harnessing Shadows^55^^k
e90|Royal Seal of Eldre'Thalas|Q|U||||q^7500^The Arcanist's Cookbook^55^^k
e91|Royal Seal of Eldre'Thalas|Q|sU||||q^7504^Holy Bologna: What the Light Won't Tell You^55^^s
e92|Royal Seal of Eldre'Thalas|Q|U||||q^7506^The Emerald Dream...^55^^k
e93|Royal Seal of Eldre'Thalas|Q|U||||q^7505^Frost Shock and You^55^^k
e94|Royal Seal of Eldre'Thalas|Q|U||||q^7501^The Light and How To Swing It^55^^k
e95|Royal Seal of Eldre'Thalas|Q|U||||q^7503^The Greatest Race of Hunters^55^^k
e97|Oddly Magical Belt|dw|||||d^429^Gordok Mastiff^0.02^0^k
e99|Shaggy Leggings|dw|s||||d^429^Gordok Mastiff^0.02^0^k
e9a|Hyena Hide Jerkin|w|||||o^Gordok Tribute^25^k
e9b|Carrion Scorpid Helm|dw|||||d^429^Gordok Mastiff^0.02^0^k
e9c|Scarab Plate Helm|w|s||||o^Gordok Tribute^25^k
e9e|Ogre Toothpick Shooter|w|||||o^Gordok Tribute^25^k
e9f|Mana Channeling Wand|d|s||||d^429^Cho'Rush the Observer^0^0^s
e9g|Cho'Rush's Blade|d|s||||d^429^Cho'Rush the Observer^0^0^s
e9h|Observer's Shield|d|s||||d^429^Cho'Rush the Observer^0^0^s
e9i|Mooncloth Robe|c|||||c^Tailoring^275^22902^f
e9m|Insightful Hood|d|s||||d^429^Cho'Rush the Observer^0^0^s
e9n|Lorespinner|Q|s||||q^7488^Lethtendris's Web^54^a^s^1444^30.4^46.1^k~q^7489^Lethtendris's Web^54^h^s^1444^76.1^43.8^k
e9p|Bulky Iron Spaulders|d|s||||d^429^Guard Mol'dar^0^0^s~d^429^Guard Slip'kik^0^0^s
e9q|Denwatcher's Shoulders|d|s||||d^429^Guard Mol'dar^0^0^s~d^429^Guard Slip'kik^0^0^s
e9r|Redoubt Cloak|w|||||o^Gordok Tribute^24.75^k
e9s|Heliotrope Cloak|d|s||||d^429^Guard Slip'kik^0^0^s~d^429^Guard Mol'dar^7.69^0^k
e9t|Sublime Wristguards|d|s||||d^429^Guard Mol'dar^0^0^s~d^429^Guard Slip'kik^7.69^0^k
e9u|Hedgecutter|d|s||||d^429^Guard Mol'dar^0^0^s~d^429^Guard Slip'kik^7.69^0^k
e9v|Barrier Shield|w|||||o^Gordok Tribute^20^k
e9w|Tarnished Elven Ring|w|||||o^Gordok Tribute^33.33^k
e9y|Monstrous Glaive|d|s||||d^429^Captain Kromcrush^0^0^s
e9z|Kromcrush's Chestplate|d|s||||d^429^Captain Kromcrush^0^0^s
ea0|Girdle of Insight|c|||||c^Leatherworking^290^22921^f
ea1|Mugger's Belt|d|s||||d^429^Captain Kromcrush^0^0^s
ea2|Mongoose Boots|c|||||c^Leatherworking^290^22922^f
ea3|Boots of the Full Moon|d|s||||d^429^Captain Kromcrush^0^0^s
ea4|Swift Flight Bracers|c|||||c^Leatherworking^290^22923^f
ea5|Chromatic Cloak|c|||||c^Leatherworking^300^22926^f
ea6|Hide of the Wild|c|s||||c^Leatherworking^300^22927^f
ea7|Shifting Cloak|c|||||c^Leatherworking^300^22928^f
eag|Barbarous Blade|d|s||||d^429^King Gordok^0^0^s
eah|Grimy Metal Boots|d|s||||d^429^King Gordok^25^0^k
eai|Band of the Ogre King|d|s||||d^429^King Gordok^0^0^s
eaj|Brightly Glowing Stone|d|s||||d^429^King Gordok^0^0^s
eak|Leggings of Destruction|d|s||||d^429^King Gordok^0^0^s
eal|Bracers of Prosperity|d|s||||d^429^King Gordok^0^0^s
ean|Harmonious Gauntlets|d|s||||d^429^King Gordok^0^0^s
eao|Cyclone Spaulders|dw|s||||d^429^Gordok Mastiff^0.02^0^k
eap|Elemental Plate Girdle|w|s||||o^Gordok Tribute^33.33^k
eaq|Ogre Forged Hauberk|dw|||||d^429^Gordok Mastiff^0.02^0^k
ear|Unyielding Maul|w|||||o^Gordok Tribute^20^k
eas|Mindsurge Robe|w|s||||o^Gordok Tribute^20^k
eat|Gordok Bracers of Power|dw|||||d^429^Gordok Mastiff^0.02^0^k
eau|Rod of the Ogre Magi|w|||||o^Gordok Tribute^24.75^k
eav|Milli's Shield|q|s||||q^5526^Shards of the Felvine^56^^s
eaw|Milli's Lexicon|q|s||||q^5526^Shards of the Felvine^56^^s
eax|Counterattack Lodestone|w|||||o^Gordok Tribute^24.75^k
eay|Treant's Bane|w|||||o^Gordok Tribute^1^k
eb3|Ring of Entropy|rw|||||m^12397^Lord Kazzak^19^k
ec9|Band of Allegiance|q|s|h|||q^7541^Service to the Horde^40^h^s^1454^38.9^38.4^k
eca|Lonetree's Circle|q|s|h|||q^7541^Service to the Horde^40^h^s^1454^38.9^38.4^k
ecq|Tome of Sacrifice|q|U||||q^7583^Suppression^60^^k^1419^34.1^50.1^k
ecw|Benediction|u|U||||
ecx|Anathema|u|U||||
ecy|Keen Machete|Rw|s||||R^14432^Threggil^0^s
ecz|Gnarlpine Leggings|w|||||w^0^0^k
ed0|Bloody Chain Boots|Rw|s||||R^14431^Fury Shelda^0^s
een|Baron Charr's Sceptre|w|||||w^0^0^k
eeo|Elemental Ember|w|||||w^0^0^k
eep|Avalanchion's Stony Hide|w|||||w^0^0^k
eeq|Hardened Stone Band|w|||||w^0^0^k
ees|Sash of the Windreaver|w|||||w^0^0^k
eev|Frigid Ring|w|||||w^0^0^k
eew|Ancient Bone Bow|d|s||||d^289^Lord Alexei Barov^25^0^s~d^289^The Ravenian^0^0^s
eex|Burial Shawl|d|s||||d^289^Instructor Malicia^0^0^s~d^289^Doctor Theolen Krastinov^0^0^s
eey|Ghoul Skin Leggings|d|s||||d^289^Instructor Malicia^0^0^s~d^289^Doctor Theolen Krastinov^0^0^s
eez|Hammer of the Vesper|dx|s||||d^289^Instructor Malicia^0^0^s~d^289^Doctor Theolen Krastinov^0^0^s
ef2|Bone Golem Shoulders|d|s||||d^289^Rattlegore^22.22^0^s
ef5|Phantasmal Cloak|d|s||||d^289^Jandice Barov^0^0^s
ef6|Wraithplate Leggings|d|s||||d^289^Jandice Barov^28.57^0^s
ef7|Dark Advisor's Pendant|d|s||||d^289^Vectus^0^0^s
ef8|Death Knight Sabatons|d|s||||d^289^Marduk Blackpool^0^0^s
ef9|Shivery Handwraps|d|s||||d^289^Ras Frostwhisperer^22.22^0^s
efc|Intricately Runed Shield|d|s||||d^289^Ras Frostwhisperer^11.11^0^s
efd|Coldstone Slippers|w|||||w^0^0^k
efe|Tattered Leather Hood|w|s||||w^0^0^k
eff|Icy Tomb Spaulders|w|||||w^0^0^k
efg|Malefic Bracers|w|s||||m^10489^Risen Guard^0^s
efh|Innervating Band|w|s||||m^10478^Splintered Skeleton^0^s
efi|Belt of the Ordained|w|||||w^0^0^k
efm|Arena Master|w|s|||LArenaMaster|o^Arena Treasure Chest^100^k
efp|Arena Wristguards|w|s||||o^Arena Treasure Chest^7^k
efq|Arena Bracers|w|||||o^Arena Treasure Chest^7^k
efr|Arena Bands|w|||||o^Arena Treasure Chest^7^k
efs|Arena Vambraces|w|||||o^Arena Treasure Chest^7^k
efw|Ash Covered Boots|d|s||||d^329^Archivist Galford^30^0^s
efx|Hammer of the Grand Crusader|dw|s||||d^329^Balnazzar^10^0^s~m^10812^Grand Crusader Dathrohan^0^s
efy|Grand Crusader's Helm|dw|s||||d^329^Balnazzar^20^0^s~m^10812^Grand Crusader Dathrohan^0^s
eg0|Shroud of the Nathrezim|dw|s||||d^329^Balnazzar^50^0^s~m^10812^Grand Crusader Dathrohan^0^s
eg1|Barrage Girdle|d|s||||d^329^Cannon Master Willey^30^0^s
eg2|Death Grips|d|s||||d^329^Magistrate Barthilas^21.43^0^s
eg3|Animated Chain Necklace|d|s||||d^329^Ramstein the Gorger^7.69^0^s
eg5|Peacemaker|d|s||||d^329^Magistrate Barthilas^14.29^0^s
eg6|Magistrate's Cuffs|d|s||||d^329^Magistrate Barthilas^14.29^0^s
eg7|Crimson Felt Hat|d|s||||d^329^Magistrate Barthilas^21.43^0^s
eg8|Anastari Heirloom|d|s||||d^329^Baroness Anastari^15.38^0^s
ega|Shadowy Laced Handwraps|d|s||||d^329^Baroness Anastari^23.08^0^s
ege|Pale Moon Cloak|d|s||||d^329^Maleki the Pallid^7.69^0^s
egf|Maleki's Footwraps|d|s||||d^329^Maleki the Pallid^0^0^s
egg|Plaguehound Leggings|w|||||w^0^0^k
egh|Bone Slicing Hatchet|d|s||||d^329^Maleki the Pallid^30.77^0^s
egi|Carapace Spine Crossbow|d|s||||d^329^Nerub'enkan^7.69^0^s
egj|Chitinous Plate Legguards|d|s||||d^329^Nerub'enkan^30.77^0^s
egk|Thuzadin Sash|d|s||||d^329^Nerub'enkan^15.38^0^s
egl|Morlune's Bracer|w|s||||m^10405^Plague Ghoul^0^s
egm|Stratholme Militia Shoulderguard|dw|||||d^329^Malor the Zealous^0.02^0^k
egn|Gracious Cape|w|||||w^55^61^k
ego|Plaguebat Fur Gloves|w|s||||m^10407^Fleshflayer Ghoul^0^s
egp|Sacred Cloth Leggings|dw|s||||d^329^The Unforgiven^10^0^s~d^329^Nerub'enkan^7.69^0^s
egy|Fel Hardened Bracers|d|s||||d^429^Lord Hel'nurath^0^0^s
egz|Xorothian Firestick|d|||||d^429^Lord Hel'nurath^25^0^k
eh0|Dreadguard's Protector|d|||||d^429^Lord Hel'nurath^25^0^k
eh1|Diabolic Mantle|d|s||||d^429^Lord Hel'nurath^0^0^s
eh2|Specter's Blade|w|s||||m^14516^Death Knight Darkreaver^25^s
eh3|Malicious Axe|w|s||||m^14516^Death Knight Darkreaver^25^s
eh5|Oblivion's Touch|w|s||||m^14516^Death Knight Darkreaver^25^s
eh6|Shard of the Green Flame|q|||||q^7603^Kroshius' Infernal Core^50^^k^1448^41.4^45^k
eil|Ring of Binding|r|||||d^249^Onyxia^25^1^k
eix|Grand Marshal's Aegis|p||a|18826||p^14^a^f
eiy|High Warlord's Shield Wall|p||h|18825||p^14^h^f
eiz|Grand Marshal's Handaxe|p||a|18828||p^14^a^f
ej0|High Warlord's Cleaver|p||h|18827||p^14^h^f
ej2|Grand Marshal's Sunderer|p||a|18831||p^14^a^f
ej3|High Warlord's Battle Axe|p||h|18830||p^14^h^f
ej5|Grand Marshal's Bullseye|p||a|18835||p^14^a^f
ej7|High Warlord's Recurve|p||h|18833||p^14^h^f
ej8|Grand Marshal's Repeater|p||a|18837||p^14^a^f
ej9|High Warlord's Crossbow|p||h|18836||p^14^h^f
eja|Grand Marshal's Dirk|p||a|18840||p^14^a^f
ejc|High Warlord's Razor|p||h|18838||p^14^h^f
ejr|Grand Marshal's Hand Cannon|p||a|18860||p^14^a^f
ejw|High Warlord's Street Sweeper|p||h|18855||p^14^h^f
ek3|Grand Marshal's Battle Hammer|p||a|18868||p^14^a^f
ek4|High Warlord's Pulverizer|p||h|18867||p^14^h^f
ek5|Grand Marshal's Glaive|p||a|18871||p^14^a^f
ek7|High Warlord's Pig Sticker|p||h|18869||p^14^h^f
ek9|Grand Marshal's Stave|p||a|||p^14^a^f
eka|High Warlord's War Staff|p||h|||p^14^h^f
emc|Barbaric Bracers|c|s||||c^Leatherworking^130^23399^f
emf|Evonice's Landin' Pilla|q|||||q^7704^Look at the Size of It!^45^^k
eml|Brushwood Blade|q|s|a|||q^2561^Druid of the Claw^5^a^s^1438^44.9^61.5^k
eog|Arena Grand Master|u||||LArenaMaster|
eot|Emerald Peak Spaulders|q|s|h|||q^7732^Zukk'ash Report^43^h^s^1444^74.9^42.5^k
eou|Ring of Subtlety|q|s|h|||q^7732^Zukk'ash Report^43^h^s^1444^74.9^42.5^k
eov|Zorbin's Water Resistant Hat|q|s||||q^7721^Fuel for the Zapping^45^^s^1444^44.8^43.4^k
eow|Zorbin's Mega-Slicer|q|s||||q^7003^Zapped Giants^45^^s^1444^44.8^43.4^k
eox|Pratt's Handcrafted Tunic|q|s|a|19042||q^7733^Improved Quality^43^a^s^1444^30.6^42.7^k
eoy|Jangdor's Handcrafted Tunic|q||h|19041||q^7734^Improved Quality^43^h^s^1444^74.5^42.9^k
eoz|Heavy Timbermaw Belt|c|||||c^Leatherworking^265^23628^f
ep0|Might of the Timbermaw|c|||||c^Leatherworking^265^23703^f
ep3|Wisdom of the Timbermaw|c|||||c^Tailoring^255^23662^f
ep4|Heavy Timbermaw Boots|c|||||c^Leatherworking^295^23629^f
ep5|Timbermaw Brawlers|c|||||c^Leatherworking^295^23704^f
ep6|Mantle of the Timbermaw|c|||||c^Tailoring^290^23663^f
ep7|Girdle of the Dawn|c|||||c^Blacksmithing^265^23632^f
ep8|Dawn Treaders|c|||||c^Leatherworking^265^23705^f
epc|Argent Boots|c|||||c^Tailoring^255^23664^f
epd|Gloves of the Dawn|c|||||c^Blacksmithing^300^23633^f
epe|Golden Mantle of the Dawn|c|||||c^Leatherworking^295^23706^f
epf|Argent Shoulders|c|||||c^Tailoring^290^23665^f
epl|Emerald Circle|q|s||||q^7741^Praise from the Emerald Circle <NYI> <TXT>^^^s
eq3|Frostwolf Legionnaire's Cloak|ev||h|19084||V^13219^75224^h^s
eq4|Stormpike Soldier's Cloak|ev|s|a|19083||V^13217^75500^a^s~r^730^5^Stormpike Guard^k
eq5|Frostwolf Advisor's Cloak|ev||h|19086||V^13219^75776^h^s
eq6|Stormpike Sage's Cloak|ev|s|a|19085||V^13217^76045^a^s~r^730^5^Stormpike Guard^k
eq7|Frostwolf Plate Belt|ev||h|19091||V^13219^50881^h^s
eq8|Frostwolf Mail Belt|ev||h|19092||V^13219^76597^h^s
eq9|Frostwolf Leather Belt|ev||h|19093||V^13219^59304^h^s
eqa|Frostwolf Cloth Belt|ev||h|19094||V^13219^51428^h^s
eqb|Stormpike Plate Girdle|ev|s|a|19087||V^13217^47443^a^s~r^730^5^Stormpike Guard^k
eqc|Stormpike Mail Girdle|ev|s|a|19088||V^13217^71165^a^s~r^730^5^Stormpike Guard^k
eqd|Stormpike Leather Girdle|ev|s|a|19089||V^13217^59304^a^s~r^730^5^Stormpike Guard^k
eqe|Stormpike Cloth Girdle|ev|s|a|19090||V^13217^47443^a^s~r^730^5^Stormpike Guard^k
eqf|Frostwolf Legionnaire's Pendant|ev||h|19097||V^13219^71648^h^s
eqg|Frostwolf Advisor's Pendant|ev||h|19098||V^13219^71648^h^s
eqh|Stormpike Soldier's Pendant|ev|s|a|19095||V^13217^71648^a^s~r^730^5^Stormpike Guard^k
eqi|Stormpike Sage's Pendant|ev|s|a|19096||V^13217^71648^a^s~r^730^5^Stormpike Guard^k
eqj|Glacial Blade|ev|U|h|19100||V^13219^315329^h^s
eqk|Electrified Dagger|ev|sU|a|19099||V^13217^316503^a^s~r^730^6^Stormpike Guard^k
eql|Whiteout Staff|evw|sU|h|||V^13219^397057^h^s~r^729^6^Frostwolf Clan^k
eqm|Crackling Staff|ev|sU|a|||V^13217^398525^a^s~r^730^6^Stormpike Guard^k
eqn|Frostbite|evw|sU|h|||V^13219^319995^h^s~r^729^6^Frostwolf Clan^k
eqo|Stormstrike Hammer|ev|sU|a|||V^13217^321137^a^s~r^730^6^Stormpike Guard^k
eqq|Ice Barbed Spear|q|s||||q^7181^The Legend of Korrak^55^h^s~q^7202^Korrak the Bloodrager^55^a^s
eqr|Bloodseeker|q|s||||q^7181^The Legend of Korrak^55^h^s~q^7202^Korrak the Bloodrager^55^a^s
eqs|Wand of Biting Cold|q|s||||q^7181^The Legend of Korrak^55^h^s~q^7202^Korrak the Bloodrager^55^a^s
eqt|Deep Rooted Ring|w|||||m^13419^Ivus the Forest Lord^33.8^k~m^13256^Lokholar the Ice Lord^26.88^k
eqy|Highland Bow|q|s|h|||q^7847^Return to Primal Torntusk^46^h^s^1425^59.6^77.9^k
eqz|Flask of Forest Mojo|q|s|h|||q^7847^Return to Primal Torntusk^46^h^s^1425^59.6^77.9^k
er0|Greenleaf Handwraps|q|s|h|||q^7849^Separation Anxiety^46^h^s^1425^79.1^79.5^k
er1|Laquered Wooden Plate Legplates|q|s|h|||q^7849^Separation Anxiety^46^h^s^1425^79.1^79.5^k
er2|Nature's Breath|q|s|h|||q^7850^Dark Vessels^46^h^s^1425^78.2^81.3^k
er3|Owlbeast Hide Gloves|q|s|h|||q^7843^The Final Message to the Wildhammer^45^h^s^1425^79.3^79.1^k
er4|Rune of the Guard Captain|q||h|270275||q^7862^Job Opening: Guard Captain of Revantusk Village^46^h^s^1425^79^79^k
er5|Deep Woodlands Cloak|q|s|h|||q^7861^Wanted: Vile Priestess Hexx and Her Minions^46^h^s^1425^79^79^k
er7|Everwarm Handwraps|q|s||||q^7728^STOLEN: Smithing Tuyere and Lookout's Spyglass^45^^s^1427^37.6^26.6^k
er8|Slagplate Leggings|q|s||||q^7728^STOLEN: Smithing Tuyere and Lookout's Spyglass^45^^s^1427^37.6^26.6^k
er9|Seared Mail Girdle|q|s||||q^7724^Fiery Menace!^45^^s
era|Slagplate Gauntlets|q|s||||q^7723^Curse These Fat Fingers^45^^s^1427^38.5^27.9^k
erb|Charred Leather Tunic|q|s||||q^7701^WANTED: Overseer Maltorius^45^^s^1427^37.6^26.7^k
erc|Seared Mail Vest|q|s||||q^7701^WANTED: Overseer Maltorius^45^^s^1427^37.6^26.7^k
ero|Cauterizing Band|w|||||m^11664^Flamewaker Elite^0.46^k~m^11663^Flamewaker Healer^0.14^k
erw|Dark Iron Helm|c|||||c^Blacksmithing^300^23636^f
erx|Lava Belt|c|||||c^Leatherworking^300^23707^f
es4|Flarecore Robe|c|||||c^Tailoring^300^23666^f
es5|Chromatic Gauntlets|c|||||c^Leatherworking^300^23708^f
es7|Woven Ivy Necklace|q|s|h|||q^7861^Wanted: Vile Priestess Hexx and Her Minions^46^h^s^1425^79^79^k
esa|Corehound Belt|c|||||c^Leatherworking^300^23709^f
esb|Molten Belt|c|||||c^Leatherworking^300^23710^f
esd|Flarecore Leggings|c|||||c^Tailoring^300^23667^f
ese|Black Amnesty|c|||||c^Blacksmithing^300^23638^f
esf|Blackfury|c|||||c^Blacksmithing^300^23639^f
esg|Blackguard|c|||||c^Blacksmithing^300^23652^f
esh|Nightfall|c|||||c^Blacksmithing^300^23653^f
esi|Ebon Hand|c|||||c^Blacksmithing^300^23650^f
evw|Last Month's Mutton|v|s||||V^14828^0^^s
evx|Last Year's Mutton|v|s||||V^14828^0^^s
ew6|Darkmoon Ring|v|s||||V^14846^75763^^s
ew7|Darkmoon Necklace|v|s||||V^14846^50000^^s
ewc|Tome of Arcane Domination|evw|sU||||V^13217^500000^^s~r^730^7^Stormpike Guard^k
ewd|Tome of Shadow Force|evw|sU||||V^13217^500000^^s~r^730^7^Stormpike Guard^k
ewe|Tome of the Ice Lord|evw|sU||||V^13217^500000^^s~r^730^7^Stormpike Guard^k
ewf|Tome of Fiery Arcana|evw|sU||||V^13217^500000^^s~r^730^7^Stormpike Guard^k
ewg|Lei of the Lifegiver|evw|sU||||V^13217^500000^^s~r^730^7^Stormpike Guard^k
ewj|Therazane's Touch|evw|sU||||V^13217^500000^^s~r^730^7^Stormpike Guard^k
ewp|The Immovable Object|evw|sU||||V^13217^795297^^s~r^730^7^Stormpike Guard^k
ewr|The Unstoppable Force|evw|sU||||V^13217^1564900^^s~r^730^7^Stormpike Guard^k
ews|The Lobotomizer|evw|sU||||V^13217^1256618^^s~r^730^7^Stormpike Guard^k
ewt|Don Julio's Band|evw|s|||LBandofDon|V^13217^755555^^s~r^730^7^Stormpike Guard^k
ezm|Orb of the Darkmoon|v|s||||V^14828^0^^s
f1f|Amulet of the Darkmoon|v|s||||V^14828^0^^s
f1v|Inquisitor's Shawl|d|s||||d^189^High Inquisitor Fairbanks^44.44^0^s
f1w|Branded Leather Bracers|d|s||||d^189^High Inquisitor Fairbanks^16.67^0^s
f1x|Dusty Mail Boots|d|s||||d^189^High Inquisitor Fairbanks^38.89^0^s
f1y|Legionnaire's Band|ev|U|h|19514||V^14754^75000^h^s
f1z|Legionnaire's Band|ev|U|h|19516||V^14754^60000^h^s
f20|Legionnaire's Band|ev|U|h|19515||V^14754^45000^h^s
f21|Legionnaire's Band|ev|U|h|19517||V^14754^20000^h^s
f22|Protector's Band|ev|sU|a|19510||V^14753^75000^a^s~r^890^5^Silverwing Sentinels^k
f23|Protector's Band|ev|sU|a|19512||V^14753^45000^a^s~r^890^5^Silverwing Sentinels^k
f24|Protector's Band|ev|sU|a|19511||V^14753^60000^a^s~r^890^5^Silverwing Sentinels^k
f25|Protector's Band|ev|sU|a|19513||V^14753^20000^a^s~r^890^5^Silverwing Sentinels^k
f26|Advisor's Ring|ev|U|h|19522||V^14754^75000^h^s
f27|Advisor's Ring|ev|U|h|19523||V^14754^60000^h^s
f28|Advisor's Ring|ev|U|h|19524||V^14754^45000^h^s
f29|Advisor's Ring|ev|U|h|19525||V^14754^20000^h^s
f2a|Lorekeeper's Ring|ev|sU|a|19518||V^14753^75000^a^s~r^890^5^Silverwing Sentinels^k
f2b|Lorekeeper's Ring|ev|sU|a|19519||V^14753^60000^a^s~r^890^5^Silverwing Sentinels^k
f2c|Lorekeeper's Ring|ev|sU|a|19520||V^14753^45000^a^s~r^890^5^Silverwing Sentinels^k
f2d|Lorekeeper's Ring|ev|sU|a|19521||V^14753^20000^a^s~r^890^5^Silverwing Sentinels^k
f2e|Battle Healer's Cloak|ev|U|h|19530||V^14754^90580^h^s
f2f|Battle Healer's Cloak|ev|U|h|19531||V^14754^48159^h^s
f2g|Battle Healer's Cloak|ev|U|h|19532||V^14754^23904^h^s
f2h|Battle Healer's Cloak|ev|U|h|19533||V^14754^10613^h^s
f2i|Caretaker's Cape|ev|sU|a|19526||V^14753^85492^a^s~r^890^5^Silverwing Sentinels^k
f2j|Caretaker's Cape|ev|sU|a|19527||V^14753^50242^a^s~r^890^5^Silverwing Sentinels^k
f2k|Caretaker's Cape|ev|sU|a|19528||V^14753^24934^a^s~r^890^5^Silverwing Sentinels^k
f2l|Caretaker's Cape|ev|sU|a|19529||V^14753^10772^a^s~r^890^5^Silverwing Sentinels^k
f2m|Scout's Medallion|ev|U|h|19538||V^14754^75000^h^s
f2n|Scout's Medallion|ev|U|h|19539||V^14754^60000^h^s
f2o|Scout's Medallion|ev|U|h|19540||V^14754^45000^h^s
f2p|Scout's Medallion|ev|U|h|19541||V^14754^20000^h^s
f2q|Sentinel's Medallion|ev|sU|a|19534||V^14753^75000^a^s~r^890^5^Silverwing Sentinels^k
f2r|Sentinel's Medallion|ev|sU|a|19535||V^14753^60000^a^s~r^890^5^Silverwing Sentinels^k
f2s|Sentinel's Medallion|ev|sU|a|19536||V^14753^45000^a^s~r^890^5^Silverwing Sentinels^k
f2t|Sentinel's Medallion|ev|sU|a|19537||V^14753^20000^a^s~r^890^5^Silverwing Sentinels^k
f2u|Scout's Blade|ev|U|h|19546||V^14754^297673^h^s
f2v|Scout's Blade|ev|U|h|19547||V^14754^174910^h^s
f2w|Scout's Blade|ev|U|h|19548||V^14754^86791^h^s
f2x|Scout's Blade|ev|U|h|19549||V^14754^34845^h^s
f2y|Sentinel's Blade|ev|sU|a|19542||V^14753^280715^a^s~r^890^6^Silverwing Sentinels^k
f2z|Sentinel's Blade|ev|sU|a|19543||V^14753^164981^a^s~r^890^6^Silverwing Sentinels^k
f30|Sentinel's Blade|ev|sU|a|19544||V^14753^81882^a^s~r^890^6^Silverwing Sentinels^k
f31|Sentinel's Blade|ev|sU|a|19545||V^14753^35372^a^s~r^890^6^Silverwing Sentinels^k
f32|Legionnaire's Sword|ev|U|h|19554||V^14754^274611^h^s
f33|Legionnaire's Sword|ev|U|h|19555||V^14754^160783^h^s
f34|Legionnaire's Sword|ev|U|h|19556||V^14754^79498^h^s
f35|Legionnaire's Sword|ev|U|h|19557||V^14754^34217^h^s
f36|Protector's Sword|ev|sU|a|19550||V^14753^274611^a^s~r^890^6^Silverwing Sentinels^k
f37|Protector's Sword|ev|sU|a|19551||V^14753^160783^a^s~r^890^6^Silverwing Sentinels^k
f38|Protector's Sword|ev|sU|a|19552||V^14753^79498^a^s~r^890^6^Silverwing Sentinels^k
f39|Protector's Sword|ev|sU|a|19553||V^14753^36427^a^s~r^890^6^Silverwing Sentinels^k
f3a|Outrider's Bow|ev||h|19562||V^14754^220059^h^s
f3b|Outrider's Bow|ev||h|19563||V^14754^120587^h^s
f3c|Outrider's Bow|ev||h|19564||V^14754^59624^h^s
f3d|Outrider's Bow|ev||h|19565||V^14754^25663^h^s
f3e|Outrunner's Bow|ev|s|a|19558||V^14753^205958^a^s~r^890^6^Silverwing Sentinels^k
f3f|Outrunner's Bow|ev|s|a|19559||V^14753^120587^a^s~r^890^6^Silverwing Sentinels^k
f3g|Outrunner's Bow|ev|s|a|19560||V^14753^59624^a^s~r^890^6^Silverwing Sentinels^k
f3h|Outrunner's Bow|ev|s|a|19561||V^14753^25663^a^s~r^890^6^Silverwing Sentinels^k
f3i|Advisor's Gnarled Staff|ev||h|19570||V^14754^350857^h^s
f3j|Advisor's Gnarled Staff|ev||h|19571||V^14754^200979^h^s
f3k|Advisor's Gnarled Staff|ev||h|19572||V^14754^99373^h^s
f3l|Advisor's Gnarled Staff|ev||h|19573||V^14754^42771^h^s
f3m|Lorekeeper's Staff|ev|s|a|19566||V^14753^356148^a^s~r^890^6^Silverwing Sentinels^k
f3n|Lorekeeper's Staff|ev|s|a|19567||V^14753^209282^a^s~r^890^6^Silverwing Sentinels^k
f3o|Lorekeeper's Staff|ev|s|a|19568||V^14753^103864^a^s~r^890^6^Silverwing Sentinels^k
f3p|Lorekeeper's Staff|ev|s|a|19569||V^14753^44870^a^s~r^890^6^Silverwing Sentinels^k
f3r|Strength of Mugamba|Q|U||||q^8042^Strength of Mount Mugamba^60^^k^1434^15.3^14.4^k
f3s|Strength of Mugamba|Q|U||||q^8043^Strength of Mount Mugamba^60^^k^1434^15.3^14.4^k
f3t|Rage of Mugamba|Q|U||||q^8044^The Rage of Mount Mugamba^60^^k
f3u|Berserker Bracers|ev|sU||||V^14753^88497^^s~r^889^7^Warsong Outriders^k
f3w|Berserker Bracers|ev|sU||||V^14753^48175^^s~r^889^7^Warsong Outriders^k
f3x|Berserker Bracers|ev|sU||||V^14753^24727^^s~r^889^7^Warsong Outriders^k
f3y|Windtalker's Wristguards|ev|s||||V^14753^121103^^s~r^889^7^Warsong Outriders^k
f3z|Windtalker's Wristguards|ev|s||||V^14753^72262^^s~r^889^7^Warsong Outriders^k
f40|Windtalker's Wristguards|ev|s||||V^14753^37090^^s~r^889^7^Warsong Outriders^k
f42|Heathen's Brand|Q|U|a|||q^8047^The Heathen's Brand^60^a^k^1434^15.3^14.4^k
f43|Forest Stalker's Bracers|ev|s||||V^14753^100919^^s~r^889^7^Warsong Outriders^k
f44|Hero's Brand|Q|U|a|||q^8048^The Hero's Brand^60^a^k^1434^15.3^14.4^k
f45|Forest Stalker's Bracers|ev|s||||V^14753^60218^^s~r^889^7^Warsong Outriders^k
f46|Forest Stalker's Bracers|ev|s||||V^14753^30909^^s~r^889^7^Warsong Outriders^k
f48|The Eye of Zuldazar|Q|U||||q^8050^The Eye of Zuldazar^60^^k^1434^15.3^16.1^k
f49|The Eye of Zuldazar|Q|U||||q^8051^The Eye of Zuldazar^60^^k^1434^15.3^16.1^k
f4a|The All-Seeing Eye of Zuldazar|Q|U||||q^8052^The All-Seeing Eye of Zuldazar^60^^k^1434^15.3^16.1^k
f4b|Dryad's Wrist Bindings|ev|s||||V^14753^87549^^s~r^889^7^Warsong Outriders^k
f4c|Dryad's Wrist Bindings|ev|s||||V^14753^52427^^s~r^889^7^Warsong Outriders^k
f4d|Dryad's Wrist Bindings|ev|s||||V^14753^27006^^s~r^889^7^Warsong Outriders^k
f4g|Pebble of Kajaro|Q|U||||q^8103^The Pebble of Kajaro^60^^k^1434^15.3^16.1^k
f4h|Jewel of Kajaro|Q|U||||q^8104^The Jewel of Kajaro^60^^k^1434^15.3^16.1^k
f4k|Kezan's Taint|Q|U||||q^8108^Kezan's Taint^60^^k
f4l|Kezan's Unstoppable Taint|Q|U||||q^8109^Kezan's Unstoppable Taint^60^^k
f4s|Enchanted South Seas Kelp|Q|U||||q^8112^Enchanted South Seas Kelp^60^^k^1434^15.3^16^k
f4w|Zandalarian Shadow Talisman|Q|U||||q^8143^Zandalarian Shadow Talisman^60^^k
f4x|Zandalarian Shadow Mastery Talisman|Q|U||||q^8144^Zandalarian Shadow Mastery Talisman^60^^k^1434^14.1^13.7^k
f50|Maelstrom's Tendril|Q|U||||q^8147^The Maelstrom's Tendril^60^^k
f51|Maelstrom's Wrath|Q|U||||q^8148^The Maelstrom's Wrath^60^^k^1434^14.1^13.7^k
ff2|Duskbat Drape|q|s||||q^8236^The Azure Key^50^^s
ff4|Ebon Mask|q|s||||q^8236^The Azure Key^50^^s
ffa|Blessed Prayer Beads|Q|sU||||q^8257^Blood of Morphaz^50^^s^1447^42.3^42.7^k
ffb|Devilsaur Eye|q|sU||||q^8232^The Green Drake^50^^s^1447^42.4^42.7^k
ffc|Devilsaur Tooth|q|sU||||q^8232^The Green Drake^50^^s^1447^42.4^42.7^k
fgj|Glacial Spike|q|||||q^8253^Destroy Morphaz^50^^k^1447^29.2^40.2^k
fgk|Fire Ruby|q|U||||q^8253^Destroy Morphaz^50^^k^1447^29.2^40.2^k
fgl|Arcane Crystal Pendant|q|||||q^8253^Destroy Morphaz^50^^k^1447^29.2^40.2^k
fgp|Highlander's Plate Girdle|ev|sU|a|20204||V^15127^56764^a^s~r^509^5^The League of Arathor^f
fgq|Highlander's Lamellar Girdle|ev|sU|a|20177||V^15127^56972^a^s~r^509^5^The League of Arathor^f
fgr|Highlander's Chain Girdle|ev|sU|a|20150||V^15127^88066^a^s~r^509^5^The League of Arathor^f
fgs|Highlander's Mail Girdle|e|U|a|20195||r^509^5^The League of Arathor^f
fgt|Highlander's Leather Girdle|ev|sU|a|20190||V^15127^73921^a^s~r^509^5^The League of Arathor^f
fgu|Highlander's Lizardhide Girdle|ev|sU|a|20171||V^15127^74180^a^s~r^509^5^The League of Arathor^f
fgv|Highlander's Cloth Girdle|ev|sU|a|20163||V^15127^59557^a^s~r^509^5^The League of Arathor^f
fgw|Highlander's Plate Greaves|ev|sU|a|20208||V^15127^89656^a^s~r^509^6^The League of Arathor^f
fgx|Highlander's Lamellar Greaves|ev|sU|a|20181||V^15127^89975^a^s~r^509^6^The League of Arathor^f
fgy|Highlander's Chain Greaves|ev|sU|a|20154||V^15127^136031^a^s~r^509^6^The League of Arathor^f
fgz|Highlander's Mail Greaves|e|U|a|20199||r^509^6^The League of Arathor^f
fh0|Highlander's Leather Boots|ev|sU|a|20186||V^15127^102849^a^s~r^509^6^The League of Arathor^f
fh1|Highlander's Lizardhide Boots|ev|sU|a|20167||V^15127^103238^a^s~r^509^6^The League of Arathor^f
fh2|Highlander's Cloth Boots|ev|sU|a|20159||V^15127^82910^a^s~r^509^6^The League of Arathor^f
fh3|Highlander's Chain Pauldrons|ev|sU|a|20158||V^15127^184337^a^s~r^509^7^The League of Arathor^f
fh5|Highlander's Plate Spaulders|ev|sU|a|20212||V^15127^123274^a^s~r^509^7^The League of Arathor^f
fh6|Highlander's Lamellar Spaulders|ev|sU|a|20184||V^15127^123744^a^s~r^509^7^The League of Arathor^f
fh7|Highlander's Leather Shoulders|ev|sU|a|20194||V^15127^159473^a^s~r^509^7^The League of Arathor^f
fh8|Highlander's Lizardhide Shoulders|ev|sU|a|20175||V^15127^160061^a^s~r^509^7^The League of Arathor^f
fh9|Highlander's Epaulets|ev|sU|a|20176||V^15127^128505^a^s~r^509^7^The League of Arathor^f
fhg|Deathguard's Cloak|ev||h|20073||V^15126^131769^h^s
fhh|Ironbark Staff|ev|s|a|20220||V^15127^550995^a^s~r^509^7^The League of Arathor^f
fhi|Sageclaw|ev|s|a|20214||V^15127^442362^a^s~r^509^7^The League of Arathor^f
fhj|Talisman of Arathor|ev|s|a|20072|LTalismanofBattle|V^15127^41230^a^s~r^509^4^The League of Arathor^f
fhk|Defiler's Talisman|ev||h|20071|LTalismanofBattle|V^15126^41230^h^s
fhl|Cloak of the Honor Guard|ev|s|a|20068||V^15127^121395^a^s~r^509^7^The League of Arathor^f
fhu|Woestave|Q|s||||q^8257^Blood of Morphaz^50^^s^1447^42.3^42.7^k
fhv|Hunting Spear|q|s||||q^8232^The Green Drake^50^^s^1447^42.4^42.7^k
fi0|Highlander's Chain Girdle|ev|sU|a|20151||V^15127^52478^a^s~r^509^5^The League of Arathor^f
fi1|Highlander's Chain Girdle|ev|sU|a|20153||V^15127^26040^a^s~r^509^5^The League of Arathor^f
fi2|Highlander's Chain Girdle|ev|sU|a|20152||V^15127^9373^a^s~r^509^5^The League of Arathor^f
fi3|Highlander's Chain Greaves|ev|sU|a|20155||V^15127^74297^a^s~r^509^6^The League of Arathor^f
fi4|Highlander's Chain Greaves|ev|sU|a|20156||V^15127^36875^a^s~r^509^6^The League of Arathor^f
fi5|Highlander's Chain Greaves|ev|sU|a|20157||V^15127^13217^a^s~r^509^6^The League of Arathor^f
fi6|Highlander's Cloth Boots|ev|sU|a|20160||V^15127^49873^a^s~r^509^6^The League of Arathor^f
fi7|Highlander's Cloth Boots|ev|sU|a|20161||V^15127^24749^a^s~r^509^6^The League of Arathor^f
fi8|Highlander's Cloth Boots|ev|sU|a|20162||V^15127^10692^a^s~r^509^6^The League of Arathor^f
fi9|Highlander's Cloth Girdle|ev|sU|a|20165||V^15127^33619^a^s~r^509^5^The League of Arathor^f
fia|Highlander's Cloth Girdle|ev|sU|a|20166||V^15127^16684^a^s~r^509^5^The League of Arathor^f
fib|Highlander's Cloth Girdle|ev|sU|a|20164||V^15127^7207^a^s~r^509^5^The League of Arathor^f
fic|Highlander's Lizardhide Boots|ev|sU|a|20170||V^15127^63732^a^s~r^509^6^The League of Arathor^f
fid|Highlander's Lizardhide Boots|ev|sU|a|20168||V^15127^31628^a^s~r^509^6^The League of Arathor^f
fie|Highlander's Lizardhide Boots|ev|sU|a|20169||V^15127^13661^a^s~r^509^6^The League of Arathor^f
fif|Highlander's Lizardhide Girdle|ev|sU|a|20174||V^15127^42952^a^s~r^509^5^The League of Arathor^f
fig|Highlander's Lizardhide Girdle|ev|sU|a|20173||V^15127^21314^a^s~r^509^5^The League of Arathor^f
fih|Highlander's Lizardhide Girdle|ev|sU|a|20172||V^15127^9207^a^s~r^509^5^The League of Arathor^f
fii|Highlander's Lamellar Girdle|ev|sU|a|20179||V^15127^34732^a^s~r^509^5^The League of Arathor^f
fij|Highlander's Lamellar Girdle|ev|sU|a|20180||V^15127^16008^a^s~r^509^5^The League of Arathor^f
fik|Highlander's Lamellar Girdle|ev|sU|a|20178||V^15127^10375^a^s~r^509^5^The League of Arathor^f
fil|Highlander's Lamellar Greaves|ev|sU|a|20185||V^15127^48938^a^s~r^509^6^The League of Arathor^f
fim|Highlander's Lamellar Greaves|ev|sU|a|20183||V^15127^24287^a^s~r^509^6^The League of Arathor^f
fin|Highlander's Lamellar Greaves|ev|sU|a|20182||V^15127^15810^a^s~r^509^6^The League of Arathor^f
fio|Highlander's Leather Boots|ev|sU|a|20189||V^15127^61868^a^s~r^509^6^The League of Arathor^f
fip|Highlander's Leather Boots|ev|sU|a|20187||V^15127^30705^a^s~r^509^6^The League of Arathor^f
fiq|Highlander's Leather Boots|ev|sU|a|20188||V^15127^13264^a^s~r^509^6^The League of Arathor^f
fir|Highlander's Leather Girdle|ev|sU|a|20193||V^15127^41708^a^s~r^509^5^The League of Arathor^f
fis|Highlander's Leather Girdle|ev|sU|a|20192||V^15127^20699^a^s~r^509^5^The League of Arathor^f
fit|Highlander's Leather Girdle|ev|sU|a|20191||V^15127^8941^a^s~r^509^5^The League of Arathor^f
fiu|Highlander's Mail Girdle|e|U|a|20196||r^509^5^The League of Arathor^f
fiv|Highlander's Mail Girdle|e|U|a|20198||r^509^5^The League of Arathor^f
fiw|Highlander's Mail Girdle|e|U|a|20197||r^509^5^The League of Arathor^f
fix|Highlander's Mail Greaves|e|U|a|20202||r^509^6^The League of Arathor^f
fiy|Highlander's Mail Greaves|e|U|a|20200||r^509^6^The League of Arathor^f
fiz|Highlander's Mail Greaves|e|U|a|20201||r^509^6^The League of Arathor^f
fj0|Highlander's Plate Girdle|ev|sU|a|20205||V^15127^35376^a^s~r^509^5^The League of Arathor^f
fj1|Highlander's Plate Girdle|ev|sU|a|20206||V^15127^15883^a^s~r^509^5^The League of Arathor^f
fj2|Highlander's Plate Girdle|ev|sU|a|20207||V^15127^10294^a^s~r^509^5^The League of Arathor^f
fj3|Highlander's Plate Greaves|ev|sU|a|20211||V^15127^48558^a^s~r^509^6^The League of Arathor^f
fj4|Highlander's Plate Greaves|ev|sU|a|20209||V^15127^24102^a^s~r^509^6^The League of Arathor^f
fj5|Highlander's Plate Greaves|ev|sU|a|20210||V^15127^15688^a^s~r^509^6^The League of Arathor^f
fj9|Skyfury Gauntlets|q|s||||q^97169^Quest 97169^58^^s^1455^47.3^13.2^k
fja|Skyfury Helm|q|s||||q^97169^Quest 97169^58^^s^1455^47.3^13.2^k~q^8258^The Darkreaver Menace^58^h^s^1454^38.7^35.9^k
fjq|Defiler's Chain Girdle|ev|U|h|20043||V^15126^83877^h^s
fjr|Defiler's Chain Girdle|ev|U|h|20088||V^15126^49292^h^s
fjs|Defiler's Chain Girdle|ev|U|h|20090||V^15126^8774^h^s
fjt|Defiler's Chain Girdle|ev|U|h|20089||V^15126^24557^h^s
fju|Defiler's Chain Greaves|ev|U|h|20050||V^15126^128288^h^s
fjv|Defiler's Chain Greaves|ev|U|h|20091||V^15126^75386^h^s
fjw|Defiler's Chain Greaves|ev|U|h|20092||V^15126^38412^h^s
fjx|Defiler's Chain Greaves|ev|U|h|20093||V^15126^13766^h^s
fjy|Defiler's Chain Pauldrons|ev|U|h|20055||V^15126^196466^h^s
fjz|Defiler's Cloth Boots|ev|U|h|20054||V^15126^89016^h^s
fk0|Defiler's Cloth Boots|ev|U|h|20094||V^15126^52306^h^s
fk1|Defiler's Cloth Boots|ev|U|h|20095||V^15126^25955^h^s
fk2|Defiler's Cloth Boots|ev|U|h|20096||V^15126^11211^h^s
fk3|Defiler's Cloth Girdle|ev|U|h|20047||V^15126^60191^h^s
fk4|Defiler's Cloth Girdle|ev|U|h|20099||V^15126^7526^h^s
fk5|Defiler's Cloth Girdle|ev|U|h|20097||V^15126^32116^h^s
fk6|Defiler's Cloth Girdle|ev|U|h|20098||V^15126^15939^h^s
fk7|Defiler's Lizardhide Boots|ev|U|h|20053||V^15126^103637^h^s
fk8|Defiler's Lizardhide Boots|ev|U|h|20101||V^15126^30118^h^s
fk9|Defiler's Lizardhide Boots|ev|U|h|20102||V^15126^13013^h^s
fka|Defiler's Lizardhide Boots|ev|U|h|20100||V^15126^61374^h^s
fkb|Defiler's Lizardhide Girdle|ev|U|h|20046||V^15126^70149^h^s
fkc|Defiler's Lizardhide Girdle|ev|U|h|20105||V^15126^9011^h^s
fkd|Defiler's Lizardhide Girdle|ev|U|h|20104||V^15126^21014^h^s
fke|Defiler's Lizardhide Girdle|ev|U|h|20103||V^15126^42652^h^s
fkf|Defiler's Lizardhide Shoulders|ev|U|h|20060||V^15126^161219^h^s
fkg|Defiler's Epaulets|ev|U|h|20061||V^15126^129445^h^s
fkh|Defiler's Lamellar Girdle|ev|U|h|20042||r^510^5^The Defilers^f
fki|Defiler's Lamellar Girdle|ev|U|h|20108||r^510^5^The Defilers^f
fkj|Defiler's Lamellar Girdle|ev|U|h|20106||r^510^5^The Defilers^f
fkk|Defiler's Lamellar Girdle|ev|U|h|20107||r^510^5^The Defilers^f
fkl|Defiler's Lamellar Greaves|ev|U|h|20049||r^510^6^The Defilers^f
fkm|Defiler's Lamellar Greaves|ev|U|h|20111||r^510^6^The Defilers^f
fkn|Defiler's Lamellar Greaves|ev|U|h|20110||r^510^6^The Defilers^f
fko|Defiler's Lamellar Spaulders|ev|U|h|20058||r^510^7^The Defilers^f
fkp|Defiler's Lamellar Greaves|ev|U|h|20109||r^510^6^The Defilers^f
fkq|Defiler's Leather Boots|ev|U|h|20052||V^15126^103227^h^s
fkr|Defiler's Leather Boots|ev|U|h|20113||V^15126^29999^h^s
fks|Defiler's Leather Boots|ev|U|h|20114||V^15126^13318^h^s
fkt|Defiler's Leather Boots|ev|U|h|20112||V^15126^62809^h^s
fku|Defiler's Leather Girdle|ev|U|h|20045||V^15126^71783^h^s
fkv|Defiler's Leather Girdle|ev|U|h|20117||V^15126^8977^h^s
fkw|Defiler's Leather Girdle|ev|U|h|20116||V^15126^20935^h^s
fkx|Defiler's Leather Girdle|ev|U|h|20115||V^15126^42492^h^s
fky|Defiler's Leather Shoulders|ev|U|h|20059||V^15126^160616^h^s
fkz|Defiler's Mail Girdle|e|U|h|20044||V^15126^87729^h^s
fl0|Defiler's Mail Girdle|e|U|h|20118||V^15126^51547^h^s
fl1|Defiler's Mail Girdle|e|U|h|20120||V^15126^9174^h^s
fl2|Defiler's Mail Girdle|e|U|h|20119||V^15126^25672^h^s
fl3|Defiler's Mail Greaves|e|U|h|20051||V^15126^134092^h^s
fl4|Defiler's Mail Greaves|e|U|h|20122||V^15126^38954^h^s
fl5|Defiler's Mail Greaves|e|U|h|20123||V^15126^13960^h^s
fl6|Defiler's Mail Greaves|e|U|h|20121||V^15126^79348^h^s
fl8|Defiler's Plate Girdle|ev|U|h|20041||V^15126^56148^h^s
fl9|Defiler's Plate Girdle|ev|U|h|20124||V^15126^32999^h^s
fla|Defiler's Plate Girdle|ev|U|h|20125||V^15126^16378^h^s
flb|Defiler's Plate Girdle|ev|U|h|20126||V^15126^10613^h^s
flc|Defiler's Plate Greaves|ev|U|h|20048||V^15126^85492^h^s
fld|Defiler's Plate Greaves|ev|U|h|20128||V^15126^24842^h^s
fle|Defiler's Plate Greaves|ev|U|h|20129||V^15126^16170^h^s
flf|Defiler's Plate Greaves|ev|U|h|20127||V^15126^50612^h^s
flg|Defiler's Plate Spaulders|ev|U|h|20057||V^15126^127540^h^s
flh|Belt of Shrunken Heads|Q|||||q^8201^A Collection of Heads^58^^k^1434^15.3^15.5^k
fli|Mindfang|ev||h|20070||V^15126^428268^h^s
flj|Belt of Shriveled Heads|Q|||||q^8201^A Collection of Heads^58^^k^1434^15.3^15.5^k
flk|Belt of Preserved Heads|Q|||||q^8201^A Collection of Heads^58^^k^1434^15.3^15.5^k
fll|Belt of Tiny Heads|Q|||||q^8201^A Collection of Heads^58^^k^1434^15.3^15.5^k
flm|Faded Hakkari Cloak|Q|s||||q^8181^Confront Yeh'kinya^53^^s^1446^66.8^24^k
fln|Tattered Hakkari Cape|Q|s||||q^8181^Confront Yeh'kinya^53^^s^1446^66.8^24^k
flo|Ironbark Staff|ev||h|20069||V^15126^504598^h^s
fmn|Whisperwalk Boots|q|s||||q^8236^The Azure Key^50^^s
fnr|Blue Dragonscale Leggings|c|||||c^Leatherworking^300^24654^f
fns|Green Dragonscale Gauntlets|c|||||c^Leatherworking^275^24655^f
fpt|Azurite Fists|q||h|||q^8413^Da Voodoo^50^h^k^1416^80.5^66.9^k
frd|Advisor's Gnarled Staff|ev||h|20434||V^14754^15211^h^s
fre|Advisor's Ring|ev|U|h|20431||V^14754^20000^h^s
frf|Battle Healer's Cloak|ev|U|h|20428||V^14754^3650^h^s
frg|Caretaker's Cape|ev|sU|a|20427||V^14753^3650^a^s~r^890^5^Silverwing Sentinels^k
frh|Legionnaire's Band|ev|U|h|20439||V^14754^20000^h^s
fri|Legionnaire's Sword|ev|U|h|20440||V^14754^12169^h^s
frj|Lorekeeper's Ring|ev|sU|a|20426||V^14753^20000^a^s~r^890^5^Silverwing Sentinels^k
frm|Lorekeeper's Staff|ev|s|a|20425||V^14753^15211^a^s~r^890^6^Silverwing Sentinels^k
frp|Outrider's Bow|ev||h|20438||V^14754^9126^h^s
frq|Outrunner's Bow|ev|s|a|20437||V^14753^9126^a^s~r^890^6^Silverwing Sentinels^k
frr|Protector's Band|ev|sU|a|20429||V^14753^20000^a^s~r^890^5^Silverwing Sentinels^k
frs|Protector's Sword|ev|sU|a|20430||V^14753^12910^a^s~r^890^6^Silverwing Sentinels^k
frt|Scout's Blade|ev|U|h|20443||V^14754^12169^h^s
fru|Scout's Medallion|ev|U|h|20444||V^14754^20000^h^s
frv|Sentinel's Blade|ev|sU|a|20441||V^14753^13050^a^s~r^890^6^Silverwing Sentinels^k
frw|Sentinel's Medallion|ev|sU|a|20442||V^14753^20000^a^s~r^890^5^Silverwing Sentinels^k
fsx|Spitfire Bracers|c|||||c^Leatherworking^310^24846^f
ftj|Enamored Water Spirit|q|U|h|||q^8413^Da Voodoo^50^h^k^1416^80.5^66.9^k
ftk|Lightforged Blade|q|s|a|||q^8418^Forging the Mightstone^50^a^s^1422^42.8^84^k
ftl|Chivalrous Signet|q|sU|a|||q^8418^Forging the Mightstone^50^a^s^1422^42.8^84^k
fts|Sanctified Orb|q|sU|a|||q^8418^Forging the Mightstone^50^a^s^1422^42.8^84^k
ftx|Razorsteel Shoulders|q|s||||q^8425^Voodoo Feathers^50^^s^1435^34.2^66^k
fu1|Fury Visor|q|s||||q^8425^Voodoo Feathers^50^^s^1435^34.2^66^k
fua|Robes of Servitude|q|s||||q^8422^Trolls of a Feather^50^^s^1448^41.5^44.8^k
fue|Abyss Shard|q|sU||||q^8422^Trolls of a Feather^50^^s^1448^41.5^44.8^k
fug|Soul Harvester|q|s||||q^8422^Trolls of a Feather^50^^s^1448^41.5^44.8^k
fui|Runed Stygian Leggings|c|||||c^Tailoring^285^24901^f
fv0|Wildstaff|q||h|||q^8413^Da Voodoo^50^h^k^1416^80.5^66.9^k
fvo|Hammer of Bestial Fury|rw|U||||m^14889^Emeriss^13.78^k~m^14890^Taerar^13.78^k
fw8|Malfurion's Signet Ring|q|U||||q^8447^Waking Legends^60^^k^1450^36.2^41.8^k
fwu|Dragonheart Necklace|rw|||||m^14889^Emeriss^13.78^k
fww|Ring of the Unliving|rw|U||||m^14889^Emeriss^13.78^k
fx4|Mindtear Band|rw|U||||m^14890^Taerar^13.78^k
fxb|Strangely Glyphed Legplates|rw|||||m^14887^Ysondre^12.89^k
fxc|Southsea Head Bucket|q|s||||q^8366^Southsea Shakedown^40^^s^1446^67^23.9^k
fxd|Southsea Mojo Boots|q|s||||q^8366^Southsea Shakedown^40^^s^1446^67^23.9^k
fxe|Antiquated Nobleman's Tunic|q|s|h|||q^8273^Oran's Gratitude^42^h^s^1458^73.1^32.9^k
fxf|Undercity Reservist's Cap|q|s|h|||q^8273^Oran's Gratitude^42^h^s^1458^73.1^32.9^k
fxi|Sandstrider's Mark|q|s||||q^8283^Wanted - Deathclasp, Terror of the Sands^54^^s^1451^51.3^38.2^k
fxj|Black Crystal Dagger|q|sU||||q^8283^Wanted - Deathclasp, Terror of the Sands^54^^s^1451^51.3^38.2^k
fxk|Cold Forged Hammer|q|sU||||q^8271^Hero of the Stormpike^58^a^s~q^8272^Hero of the Frostwolf^58^h^s^1416^63.8^60.5^k
fxl|Sunprism Pendant|q|sU||||q^8321^Vyral the Vile^60^^s^1451^48.7^38^k
fxm|Desert Wind Gauntlets|q|s||||q^8321^Vyral the Vile^60^^s^1451^48.7^38^k
fyi|Elemental Focus Band|w|U||||m^15203^Prince Skaldrenox^33.98^k
fyl|Wavefront Necklace|w|||||m^15305^Lord Skwol^30.48^k
fys|Multicolored Band|x|||||x^20603^Bag of Spoils^k
fyv|Abyssal War Beads|x|||||x^20601^Sack of Spoils^k
fyz|Cenarion Reservist's Legplates|q|||||q^8316^Armaments of War^58^^k
fz0|Cenarion Reservist's Legplates|q||a|||q^8376^Armaments of War^58^a^k^1451^49.7^37.5^k
fz1|Cenarion Reservist's Legguards|q||h|||q^8380^Armaments of War^58^h^k
fz2|Cenarion Reservist's Legguards|q|||||q^8377^Armaments of War^58^^k^1451^49.7^37.5^k
fz3|Cenarion Reservist's Leggings|q|||||q^8378^Armaments of War^58^^k
fz4|Cenarion Reservist's Leggings|q|||||q^8382^Armaments of War^58^^k^1451^49.7^37.5^k
fz5|Cenarion Reservist's Pants|q|||||q^8381^Armaments of War^58^^k^1451^49.7^37.5^k
fz7|Cenarion Reservist's Pants|q|||||q^8379^Armaments of War^58^^k^1451^49.7^37.5^k
fza|Crystal Encrusted Greaves|q|||||q^8316^Armaments of War^58^^k
fzb|Crystal Lined Greaves|q||a|||q^8376^Armaments of War^58^a^k^1451^49.7^37.5^k
fzc|Wastewalker's Gauntlets|q||h|||q^8380^Armaments of War^58^h^k
fzd|Desertstalkers's Gauntlets|q|||||q^8377^Armaments of War^58^^k^1451^49.7^37.5^k
fze|Sandstorm Boots|q|||||q^8382^Armaments of War^58^^k^1451^49.7^37.5^k
fzf|Dunestalker's Boots|q|||||q^8378^Armaments of War^58^^k
fzg|Sandworm Skin Gloves|q|||||q^8381^Armaments of War^58^^k^1451^49.7^37.5^k
fzh|Desert Bloom Gloves|q|||||q^8379^Armaments of War^58^^k^1451^49.7^37.5^k
fzn|Brann's Trusty Pick|q|s||||q^8308^Brann Bronzebeard's Lost Letter^58^^s
fzo|Corrupted Blackwood Staff|q|s||||q^8306^Into The Maw of Madness^58^^s^1451^49.2^34.3^k
gaj|Defiler's Talisman|ev||h|21117|LTalismanofBattle|V^15126^28230^h^s
gak|Defiler's Talisman|ev||h|21118|LTalismanofBattle|V^15126^15230^h^s
gal|Talisman of Arathor|ev|s|a|21115|LTalismanofBattle|V^15127^28230^a^s~r^509^4^The League of Arathor^f
gam|Talisman of Arathor|ev|s|a|21116|LTalismanofBattle|V^15127^15230^a^s~r^509^4^The League of Arathor^f
gan|Talisman of Arathor|ev|s|a|21120|LTalismanofBattle|V^15127^7230^a^s~r^509^4^The League of Arathor^f
gao|Defiler's Talisman|ev||h|21119|LTalismanofBattle|V^15126^7230^h^s
gf2|Stormshroud Gloves|c|||||c^Leatherworking^290^26279^f
gfz|Earth Warder's Vest|q|s||||q^8460^Timbermaw Ally^45^^s^1448^51^85^k
gg0|Belt of the Den Watcher|q|s||||q^8460^Timbermaw Ally^45^^s^1448^51^85^k
gg4|Leggings of the Ursa|q|s||||q^8461^Deadwood of the North^50^^s^1448^64.8^8.2^k
gg5|Helm of the Pathfinder|q|s||||q^8461^Deadwood of the North^50^^s^1448^64.8^8.2^k
gg6|Earth Warder's Gloves|q|s||||q^8464^Winterfall Activity^53^^s^1452^27.8^34.5^k
gg7|Gloves of the Pathfinder|q|s||||q^8464^Winterfall Activity^53^^s^1452^27.8^34.5^k
gg8|Vest of the Den Watcher|q|s||||q^8464^Winterfall Activity^53^^s^1452^27.8^34.5^k
gga|Ursa's Embrace|q|s||||q^8464^Winterfall Activity^53^^s^1452^27.8^34.5^k
glp|Gnomish Turban of Psychic Might|q|||||q^8620^The Only Prescription^60^^k
gls|Ravencrest's Legacy|q|U||||q^8745^Treasure of the Timeless One^60^^k^1451^25.9^91^k
glt|Runesword of the Red|q|U||||q^8745^Treasure of the Timeless One^60^^k^1451^25.9^91^k
glu|Shadowsong's Sorrow|q|U||||q^8745^Treasure of the Timeless One^60^^k^1451^25.9^91^k
glv|Fang of Korialstrasz|q|U||||q^8745^Treasure of the Timeless One^60^^k^1451^25.9^91^k
glw|Red Winter Hat|d|||||d^230^Emperor Dagran Thaurissan^100^0^k~d^229^War Master Voone^100^0^k
glx|Green Winter Hat|d|||||d^289^Darkmaster Gandling^100^0^k~d^429^Prince Tortheldrin^100^0^k
gm3|Drake Tooth Necklace|q|||||q^8736^The Nightmare Manifests^60^^k^1450^36.2^41.8^k
gm4|Drudge Boots|q|||||q^8736^The Nightmare Manifests^60^^k^1450^36.2^41.8^k
gmz|Don Rodrigo's Band|ev|s|||LBandofDon|V^13217^755555^^s~r^730^7^Stormpike Guard^k
gn1|Rune of Perfection|ev|s|||LRuneofBattle|V^14753^40000^^s~r^889^4^Warsong Outriders^k
gn2|Rune of Perfection|ev|s|||LRuneofBattle|V^14753^20000^^s~r^889^4^Warsong Outriders^k
gn3|Rune of Duty|ev|s|||LRuneofBattle|V^14753^40000^^s~r^889^4^Warsong Outriders^k
gn4|Rune of Duty|ev|s|||LRuneofBattle|V^14753^20000^^s~r^889^4^Warsong Outriders^k
guk|Ritssyn's Ring of Chaos|w|U||||m^15249^Qiraji Lasher^0.31^k
gyy|Belt of Heroism|q|||||q^8937^Just Compensation^58^a^k^1455^43.5^52.6^k~q^8944^Just Compensation^58^h^k^1454^35^38.3^k
gyz|Boots of Heroism|q|||||q^8959^Anthion's Parting Words^58^a^k^1423^26.1^11.3^k~q^9022^Anthion's Parting Words^58^h^k^1423^26.1^11.3^k
gz0|Bracers of Heroism|q|||||q^8912^An Earnest Proposition^58^a^k^1455^43.5^52.6^k~q^8920^An Earnest Proposition^58^h^k^1454^35^38.3^k
gz1|Breastplate of Heroism|q|||||q^9006^Saving the Best for Last^58^a^k^1455^43.5^52.6^k~q^9013^Saving the Best for Last^58^h^k^1454^35^38.3^k
gz2|Gauntlets of Heroism|q|||||q^8937^Just Compensation^58^a^k^1455^43.5^52.6^k~q^8944^Just Compensation^58^h^k^1454^35^38.3^k
gz3|Helm of Heroism|q|||||q^9006^Saving the Best for Last^58^a^k^1455^43.5^52.6^k~q^9013^Saving the Best for Last^58^h^k^1454^35^38.3^k
gz4|Legplates of Heroism|q|||||q^8959^Anthion's Parting Words^58^a^k^1423^26.1^11.3^k~q^9022^Anthion's Parting Words^58^h^k^1423^26.1^11.3^k
gz5|Spaulders of Heroism|q|||||q^8959^Anthion's Parting Words^58^a^k^1423^26.1^11.3^k~q^9022^Anthion's Parting Words^58^h^k^1423^26.1^11.3^k
gz6|Darkmantle Belt|q|||||q^8935^Just Compensation^58^a^k^1455^43.5^52.6^k~q^8941^Just Compensation^58^h^k
gz7|Darkmantle Boots|q|||||q^8956^Anthion's Parting Words^58^a^k~q^9020^Anthion's Parting Words^58^h^k
gz8|Darkmantle Bracers|q|||||q^8910^An Earnest Proposition^58^a^k^1455^43.5^52.6^k~q^8917^An Earnest Proposition^58^h^k^1454^35^38.3^k
gz9|Darkmantle Cap|q|||||q^9004^Saving the Best for Last^58^a^k~q^9010^Saving the Best for Last^58^h^k^1454^35^38.3^k
gza|Darkmantle Gloves|q|||||q^8935^Just Compensation^58^a^k^1455^43.5^52.6^k~q^8941^Just Compensation^58^h^k
gzb|Darkmantle Pants|q|||||q^8956^Anthion's Parting Words^58^a^k~q^9020^Anthion's Parting Words^58^h^k
gzc|Darkmantle Spaulders|q|||||q^8956^Anthion's Parting Words^58^a^k~q^9020^Anthion's Parting Words^58^h^k
gzd|Darkmantle Tunic|q|||||q^9004^Saving the Best for Last^58^a^k~q^9010^Saving the Best for Last^58^h^k^1454^35^38.3^k
gze|Beastmaster's Belt|q|||||q^8931^Just Compensation^58^a^k^1455^43.5^52.6^k~q^8938^Just Compensation^58^h^k^1454^35^38.3^k
gzf|Beastmaster's Bindings|q|||||q^8906^An Earnest Proposition^58^a^k~q^8914^An Earnest Proposition^58^h^k^1454^35^38.3^k
gzh|Beastmaster's Cap|q|||||q^9000^Saving the Best for Last^58^a^k^1455^43.5^52.6^k~q^9008^Saving the Best for Last^58^h^k^1454^35^38.3^k
gzj|Beastmaster's Gloves|q|||||q^8931^Just Compensation^58^a^k^1455^43.5^52.6^k~q^8938^Just Compensation^58^h^k^1454^35^38.3^k
gzk|Beastmaster's Mantle|q|||||q^8952^Anthion's Parting Words^58^a^k^1423^26.1^11.3^k~q^9017^Anthion's Parting Words^58^h^k^1423^26.1^11.3^k
gzl|Beastmaster's Pants|q|||||q^8952^Anthion's Parting Words^58^a^k^1423^26.1^11.3^k~q^9017^Anthion's Parting Words^58^h^k^1423^26.1^11.3^k
h0s|Beastmaster's Tunic|q|||||q^9000^Saving the Best for Last^58^a^k^1455^43.5^52.6^k~q^9008^Saving the Best for Last^58^h^k^1454^35^38.3^k
h0t|Beastmaster's Boots|q|||||q^8952^Anthion's Parting Words^58^a^k^1423^26.1^11.3^k~q^9017^Anthion's Parting Words^58^h^k^1423^26.1^11.3^k
h0u|Sorcerer's Belt|q|||||q^8932^Just Compensation^58^a^k^1455^43.5^52.6^k~q^8939^Just Compensation^58^h^k^1454^35^38.3^k
h0v|Sorcerer's Bindings|q|||||q^8907^An Earnest Proposition^58^a^k^1455^43.5^52.6^k~q^8915^An Earnest Proposition^58^h^k
h0w|Sorcerer's Boots|q|||||q^8953^Anthion's Parting Words^58^a^k^1423^26.1^11.3^k~q^9018^Anthion's Parting Words^58^h^k
h0x|Sorcerer's Crown|q|||||q^9001^Saving the Best for Last^58^a^k^1455^43.5^52.6^k~q^9014^Saving the Best for Last^58^h^k^1454^35^38.3^k
h0y|Sorcerer's Gloves|q|||||q^8932^Just Compensation^58^a^k^1455^43.5^52.6^k~q^8939^Just Compensation^58^h^k^1454^35^38.3^k
h0z|Sorcerer's Leggings|q|||||q^8953^Anthion's Parting Words^58^a^k^1423^26.1^11.3^k~q^9018^Anthion's Parting Words^58^h^k
h10|Sorcerer's Mantle|q|||||q^8953^Anthion's Parting Words^58^a^k^1423^26.1^11.3^k~q^9018^Anthion's Parting Words^58^h^k
h11|Sorcerer's Robes|q|||||q^9001^Saving the Best for Last^58^a^k^1455^43.5^52.6^k~q^9014^Saving the Best for Last^58^h^k^1454^35^38.3^k
h12|Deathmist Belt|q|||||q^8936^Just Compensation^58^a^k^1455^43.5^52.6^k~q^8943^Just Compensation^58^h^k^1454^35^38.3^k
h13|Deathmist Bracers|q|||||q^8911^An Earnest Proposition^58^a^k~q^8919^An Earnest Proposition^58^h^k^1454^35^38.3^k
h14|Deathmist Leggings|q|||||q^8958^Anthion's Parting Words^58^a^k^1423^26.1^11.3^k~q^9021^Anthion's Parting Words^58^h^k^1423^26.1^11.3^k
h15|Deathmist Mantle|q|||||q^8958^Anthion's Parting Words^58^a^k^1423^26.1^11.3^k~q^9021^Anthion's Parting Words^58^h^k^1423^26.1^11.3^k
h16|Deathmist Mask|q|||||q^9005^Saving the Best for Last^58^a^k~q^9012^Saving the Best for Last^58^h^k^1454^35^38.3^k
h17|Deathmist Robe|q|||||q^9005^Saving the Best for Last^58^a^k~q^9012^Saving the Best for Last^58^h^k^1454^35^38.3^k
h18|Deathmist Sandals|q|||||q^8958^Anthion's Parting Words^58^a^k^1423^26.1^11.3^k~q^9021^Anthion's Parting Words^58^h^k^1423^26.1^11.3^k
h19|Deathmist Wraps|q|||||q^8936^Just Compensation^58^a^k^1455^43.5^52.6^k~q^8943^Just Compensation^58^h^k^1454^35^38.3^k
h1a|Virtuous Belt|q|||||q^8934^Just Compensation^58^a^k^1455^43.5^52.6^k~q^8940^Just Compensation^58^h^k
h1b|Virtuous Bracers|q|||||q^8909^An Earnest Proposition^58^a^k^1455^43.5^52.6^k~q^8916^An Earnest Proposition^58^h^k^1454^35^38.3^k
h1c|Virtuous Crown|q|||||q^9003^Saving the Best for Last^58^a^k^1455^43.5^52.6^k~q^9009^Saving the Best for Last^58^h^k^1454^35^38.3^k
h1d|Virtuous Gloves|q|||||q^8934^Just Compensation^58^a^k^1455^43.5^52.6^k~q^8940^Just Compensation^58^h^k
h1e|Virtuous Mantle|q|||||q^8955^Anthion's Parting Words^58^a^k^1423^26.1^11.3^k~q^9019^Anthion's Parting Words^58^h^k^1423^26.1^11.3^k
h1f|Virtuous Robe|q|||||q^9003^Saving the Best for Last^58^a^k^1455^43.5^52.6^k~q^9009^Saving the Best for Last^58^h^k^1454^35^38.3^k
h1g|Virtuous Sandals|q|||||q^8955^Anthion's Parting Words^58^a^k^1423^26.1^11.3^k~q^9019^Anthion's Parting Words^58^h^k^1423^26.1^11.3^k
h1h|Virtuous Skirt|q|||||q^8955^Anthion's Parting Words^58^a^k^1423^26.1^11.3^k~q^9019^Anthion's Parting Words^58^h^k^1423^26.1^11.3^k
h1i|Soulforge Belt|q||a|||q^8933^Just Compensation^58^a^k^1455^43.5^52.6^k
h1j|Soulforge Boots|q||a|||q^8954^Anthion's Parting Words^58^a^k
h1k|Soulforge Bracers|q||a|||q^8908^An Earnest Proposition^58^a^k^1455^43.5^52.6^k
h1l|Soulforge Breastplate|q||a|||q^9002^Saving the Best for Last^58^a^k^1455^43.5^52.6^k
h1m|Soulforge Gauntlets|q||a|||q^8933^Just Compensation^58^a^k^1455^43.5^52.6^k
h1n|Soulforge Helm|q||a|||q^9002^Saving the Best for Last^58^a^k^1455^43.5^52.6^k
h1o|Soulforge Legplates|q||a|||q^8954^Anthion's Parting Words^58^a^k
h1p|Soulforge Spaulders|q||a|||q^8954^Anthion's Parting Words^58^a^k
h1r|Bindings of The Five Thunders|q||h|||q^8918^An Earnest Proposition^58^h^k
h1s|Boots of The Five Thunders|q||h|||q^8957^Anthion's Parting Words^58^h^k^1423^26.1^11.3^k
h1t|Coif of The Five Thunders|q||h|||q^9011^Saving the Best for Last^58^h^k^1454^35^38.3^k
h1u|Cord of The Five Thunders|q||h|||q^8942^Just Compensation^58^h^k^1454^35^38.3^k
h1v|Gauntlets of The Five Thunders|q||h|||q^8942^Just Compensation^58^h^k^1454^35^38.3^k
h1w|Kilt of The Five Thunders|q||h|||q^8957^Anthion's Parting Words^58^h^k^1423^26.1^11.3^k
h1x|Pauldrons of The Five Thunders|q||h|||q^8957^Anthion's Parting Words^58^h^k^1423^26.1^11.3^k
h1y|Vest of The Five Thunders|q||h|||q^9011^Saving the Best for Last^58^h^k^1454^35^38.3^k
h22|Feralheart Belt|q|||||q^8926^Just Compensation^58^a^k^1455^43.5^52.6^k~q^8927^Just Compensation^58^h^k^1454^35^38.3^k
h23|Feralheart Boots|q|||||q^8951^Anthion's Parting Words^58^a^k^1423^26.1^11.3^k~q^9016^Anthion's Parting Words^58^h^k^1423^26.1^11.3^k
h24|Feralheart Bracers|q|||||q^8905^An Earnest Proposition^58^a^k^1455^43.5^52.6^k~q^8913^An Earnest Proposition^58^h^k^1454^35^38.3^k
h25|Feralheart Cowl|q|||||q^8999^Saving the Best for Last^58^a^k^1455^43.5^52.6^k~q^9007^Saving the Best for Last^58^h^k^1454^35^38.3^k
h26|Feralheart Gloves|q|||||q^8926^Just Compensation^58^a^k^1455^43.5^52.6^k~q^8927^Just Compensation^58^h^k^1454^35^38.3^k
h27|Feralheart Kilt|q|||||q^8951^Anthion's Parting Words^58^a^k^1423^26.1^11.3^k~q^9016^Anthion's Parting Words^58^h^k^1423^26.1^11.3^k
h28|Feralheart Spaulders|q|||||q^8951^Anthion's Parting Words^58^a^k^1423^26.1^11.3^k~q^9016^Anthion's Parting Words^58^h^k^1423^26.1^11.3^k
h29|Feralheart Vest|q|||||q^8999^Saving the Best for Last^58^a^k^1455^43.5^52.6^k~q^9007^Saving the Best for Last^58^h^k^1454^35^38.3^k
h39|Beads of Ogre Mojo|Q|s||||q^8949^Falrin's Vendetta^58^^s
h3a|Beads of Ogre Might|Q|s||||q^8949^Falrin's Vendetta^58^^s
h4f|Obsidian Mail Tunic|c|||||c^Blacksmithing^300^27590^f
h4j|Light Obsidian Belt|c|||||c^Blacksmithing^320^27588^f
h4l|Heavy Obsidian Belt|c|||||c^Blacksmithing^320^27585^f
h4m|Jagged Obsidian Shield|c|||||c^Blacksmithing^300^27586^f
h4s|Wristguards of Renown|d|s||||d^230^Emperor Dagran Thaurissan^0^0^s
h4t|Black Steel Bindings|dw|s||||d^230^Warbringer Construct^0.1^0^k
h4v|Sash of the Grand Hunt|d|s||||d^230^Emperor Dagran Thaurissan^50^0^s
h4w|Lavastone Hammer|d|s||||d^230^Magmus^22.22^0^s
h50|Golem Fitted Pauldrons|d|s||||d^230^Phalanx^40^0^s
h5b|Foreman's Head Protector|d|s||||d^230^Fineous Darkvire^22.22^0^s
h5d|Dragonskin Cowl|dw|s||||d^229^Warchief Rend Blackhand^33.33^0^s~m^10339^Gyth^20^s
h5j|Kayser's Boots of Precision|d|s||||d^229^War Master Voone^12.5^0^s
h5k|Marksman's Girdle|d|s||||d^229^Urok Doomhowl^0^0^s
h5m|Mantle of Lost Hope|d|s||||d^230^Lord Roccor^11.11^0^s
h5s|Greaves of Withering Despair|d|s||||d^230^High Interrogator Gerstahn^33.33^0^s
h5t|Dark Warder's Pauldrons|d|s||||d^230^Warder Stilgiss^44.44^0^s
h5u|Verek's Leash|d|s||||d^230^Warder Stilgiss^22.22^0^s
h5x|Soot Encrusted Footwear|d|s||||d^230^Ambassador Flamelash^11.11^0^s
h5z|Faith Healer's Boots|d|s||||d^229^Warchief Rend Blackhand^11.11^0^s
h65|Tome of the Lost|d|s||||d^229^General Drakkisath^25^0^s
h66|Wand of Eternal Light|dw|s||||d^230^The Vault^25^0^s~m^9476^Watchman Doomgrip^0.75^k
h67|Magma Forged Band|dw|s||||d^230^Warbringer Construct^0.02^0^k
h68|Mana Shaping Handwraps|dw|s||||d^230^The Vault^75^0^s
h69|Bloodclot Band|dw|s||||d^230^Ring of Law^16.67^0^s~m^9027^Gorosh the Dervish^35^s
h6i|Flarethorn|dw|s||||d^230^Ring of Law^16.67^0^s~m^9027^Gorosh the Dervish^15^s
h6j|Spellweaver's Turban|d|s||||d^229^General Drakkisath^43.75^0^s
h6l|Shadow Prowler's Cloak|d|s||||d^229^General Drakkisath^18.75^0^s
h6m|Entrenching Boots|w|s||||m^9028^Grizzle^15^s
h6n|Leggings of Frenzied Magic|w|s||||m^9027^Gorosh the Dervish^35^s
h6o|Forest's Embrace|q|s||||q^9053^A Better Ingredient^50^^s^1449^71.6^76^k
h6q|Grizzled Pelt|q|s||||q^9053^A Better Ingredient^50^^s^1449^71.6^76^k
h6r|Firemoss Boots|d|s||||d^230^Hurley Blackbreath^20^0^s
h7h|Ironweave Robe|dw|s||||d^329^Balnazzar^20^0^s
h7i|Ironweave Cowl|d|s||||d^229^Lord Valthalak^0^0^s
h7j|Ironweave Pants|d|s||||d^289^Kormok^0^0^s
h7k|Ironweave Gloves|d|||||d^429^Isalien^16.67^0^k
h7l|Ironweave Mantle|w|||||m^8926^Deep Stinger^0.02^k
h7m|Ironweave Belt|d|s||||d^229^Mor Grayhoof^0^0^s
h7r|Ironweave Boots|d|s||||d^229^The Beast^11.11^0^s
h7t|Ironweave Bracers|d|s||||d^229^Halycon^42.86^0^s~d^229^Gizrul the Slavener^14.29^0^s
h7u|Huntsman's Harpoon|d|||||d^429^Isalien^16.67^0^k
h7v|Hammer of Revitalization|d|||||d^429^Isalien^16.67^0^k
h7x|Lefty's Brass Knuckle|w|s||||m^16095^Gnashjaw^1.96^k
h7y|Malgen's Long Bow|w|s||||m^8925^Dredge Worm^0.03^k
h7z|Tome of Divine Right|d|s||||d^229^Mor Grayhoof^0^0^s
h82|The Jaw Breaker|d|s||||d^229^War Master Voone^12.5^0^s~d^229^Mor Grayhoof^0^0^s
h85|Belt of the Trickster|d|s||||d^229^Mor Grayhoof^0^0^s
h86|Amalgam's Band|d|s||||d^289^Kormok^0^0^s
h87|Amulet of the Redeemed|dw|||||d^329^Jarien and Sothos^20^0^k~m^16101^Jarien^20^k
h88|Legplates of Vigilance|dw|||||d^329^Jarien and Sothos^20^0^k~m^16101^Jarien^20^k
h89|Scepter of Interminable Focus|dw|||||d^329^Jarien and Sothos^20^0^k~m^16101^Jarien^20^k
h8a|Shroud of Arcane Mastery|w|s||||m^8932^Borer Beetle^0.02^k
h8b|Band of the Steadfast Hero|d|s||||d^289^Kormok^0^0^s
h8c|Blade of Necromancy|d|s||||d^289^Kormok^0^0^s
h8d|Hammer of Divine Might|d|s||||d^289^Kormok^0^0^s
h8e|Band of Mending|dw|||||d^329^Jarien and Sothos^20^0^k~m^16101^Jarien^20^k
h8f|Lord Valthalak's Staff of Command|d|s||||d^229^Lord Valthalak^0^0^s
h8g|Draconian Aegis of the Legion|d|s||||d^229^Lord Valthalak^0^0^s
h8h|Shroud of Domination|d|s||||d^229^Lord Valthalak^0^0^s
h8j|Rune Band of Wizardry|d|s||||d^229^Lord Valthalak^0^0^s
h8k|Pendant of Celerity|d|s||||d^229^Lord Valthalak^0^0^s
h8m|Leggings of Torment|d|s||||d^229^Lord Valthalak^0^0^s
h8n|Handguards of Savagery|d|s||||d^229^Lord Valthalak^0^0^s
ha2|Staff of Metanoia|d|s||||d^289^Jandice Barov^0^0^s
hab|Nacreous Shell Necklace|d|s||||d^329^Cannon Master Willey^10^0^s
hac|Willey's Back Scratcher|d|s||||d^329^Cannon Master Willey^30^0^s
had|Mantle of the Scarlet Crusade|d|s||||d^329^Cannon Master Willey^20^0^s
hae|Redemption|d|s||||d^329^Cannon Master Willey^20^0^s
haf|Helm of the New Moon|d|s||||d^329^Cannon Master Willey^20^0^s
hag|Ritssyn's Wand of Bad Mojo|d|s||||d^329^Baron Rivendare^53.85^0^s
hah|Tunic of the Crescent Moon|d|s||||d^329^Baron Rivendare^15.38^0^s
hai|Gauntlets of Deftness|d|s||||d^329^Baron Rivendare^15.38^0^s
haj|Helm of the Executioner|d|s||||d^329^Baron Rivendare^15.38^0^s
hak|Thuzadin Mantle|d|s||||d^329^Baron Rivendare^0^0^s
hb5|Don Mauricio's Band of Domination|d|s||||d^289^Darkmaster Gandling^0^0^s
hbu|Moonshadow Stave|q|s||||q^9053^A Better Ingredient^50^^s^1449^71.6^76^k
hc8|Boots of Ferocity|d|s||||d^429^Isalien^0^0^s
hh7|Outrider's Plate Legguards|ev||h|22672||V^14754^165737^h^s
hh8|Glacial Vest|Qc|||||c^Tailoring^315^28207^f~q^9240^Glacial Vest^60^^k^1423^71.2^49.9^k
hha|Glacial Gloves|Qc|||||c^Tailoring^315^28205^f~q^9239^Glacial Gloves^60^^k^1423^71.2^49.9^k
hhb|Glacial Wrists|Qc|||||c^Tailoring^315^28209^f~q^9238^Glacial Wrists^60^^k
hhe|Glacial Cloak|Qc|||||c^Tailoring^315^28208^f~q^9237^Glacial Cloak^60^^k^1423^71.2^49.9^k
hhh|Polar Tunic|Qc|||||c^Leatherworking^320^28219^f~q^9243^Polar Tunic^60^^k^1423^71.2^49.9^k
hhi|Polar Gloves|Qc|||||c^Leatherworking^320^28220^f~q^9242^Polar Gloves^60^^k^1423^71.2^49.9^k
hhj|Polar Bracers|Qc|||||c^Leatherworking^320^28221^f~q^9241^Polar Bracers^60^^k^1423^71.2^49.9^k
hhk|Icy Scale Breastplate|Qc|||||c^Leatherworking^320^28222^f~q^9246^Icy Scale Breastplate^60^^k^1423^71.2^49.9^k
hhl|Icy Scale Bracers|Qc|||||c^Leatherworking^320^28224^f~q^9244^Icy Scale Bracers^60^^k^1423^71.2^49.9^k
hhm|Icy Scale Gauntlets|Qc|||||c^Leatherworking^320^28223^f~q^9245^Icy Scale Gauntlets^60^^k^1423^71.2^49.9^k
hhp|Icebane Breastplate|Qc|||||c^Blacksmithing^300^28242^f~q^9236^Icebane Breastplate^60^^k^1423^71.2^49.9^k
hhq|Icebane Gauntlets|Qc|||||c^Blacksmithing^300^28243^f~q^9234^Icebane Gauntlets^60^^k^1423^71.2^49.9^k
hhr|Icebane Bracers|Qc|||||c^Blacksmithing^300^28244^f~q^9235^Icebane Bracers^60^^k
hhs|Sentinel's Plate Legguards|ev|s|a|22651||V^14753^166347^a^s~r^890^7^Silverwing Sentinels^k
hht|Outrider's Chain Leggings|ev||h|22748||V^14754^250460^h^s
hhw|Outrider's Mail Leggings|ev|s|h|||V^14754^253253^h^s~r^889^7^Warsong Outriders^k
hij|Icebane Leggings|Q|||||q^9232^The Only Song I Know...^60^^k^1423^71.2^49.9^k
hik|Glacial Leggings|Q|||||q^9232^The Only Song I Know...^60^^k^1423^71.2^49.9^k
hil|Polar Leggings|Q|||||q^9232^The Only Song I Know...^60^^k^1423^71.2^49.9^k
him|Icy Scale Leggings|Q|||||q^9232^The Only Song I Know...^60^^k^1423^71.2^49.9^k
hir|Ramaladni's Icy Grasp|Q|U||||q^9230^Ramaladni's Icy Grasp^60^^k^1423^72^48.5^k
hjo|Outrider's Leather Pants|ev||h|22749||V^14754^219678^h^s
hjp|Outrider's Lizardhide Pants|ev||h|22750||V^14754^220461^h^s
hjv|Outrider's Silk Leggings|ev|U|h|22752||V^14754^167633^h^s
hjw|Sentinel's Chain Leggings|ev|s|a|22673||V^14753^242207^a^s~r^890^7^Silverwing Sentinels^k
hjx|Sentinel's Leather Pants|ev|s|a|22740||V^14753^211086^a^s~r^890^7^Silverwing Sentinels^k
hjy|Sentinel's Lizardhide Pants|ev|s|a|22741||V^14753^211869^a^s~r^890^7^Silverwing Sentinels^k
hk0|Sentinel's Silk Leggings|ev|sU|a|22747||V^14753^170748^a^s~r^890^7^Silverwing Sentinels^k
hk1|Sentinel's Lamellar Legguards|ev|s|a|||V^14753^171358^a^s~r^890^7^Silverwing Sentinels^k
hk5|Sylvan Crown|c|||||c^Tailoring^300^28481^f
hk6|Sylvan Shoulders|c|||||c^Tailoring^300^28482^f
hmj|Blood Guard's Chain Greaves|p|U|h|23278||p^7^h^f
hms|Blood Guard's Dragonhide Treads|p|U|h|23281||p^7^h^f
hmv|Blood Guard's Dreadweave Walkers|p|U|h|23283||p^7^h^f
hmw|Blood Guard's Leather Walkers|p|U|h|23285||p^7^h^f
hmy|Blood Guard's Plate Greaves|p|U|h|23287||p^7^h^f
hmz|Blood Guard's Satin Walkers|p|U|h|23289||p^7^h^f
hn0|Blood Guard's Silk Walkers|p|U|h|23291||p^7^h^f
hn4|Blood Guard's Leather Grips|p|U|h|23284||p^7^h^f
hn5|Blood Guard's Dreadweave Handwraps|p|U|h|23282||p^7^h^f
hn7|Blood Guard's Mail Vices|p|U|h|||p^7^h^f
hn8|Blood Guard's Plate Gauntlets|p|U|h|23286||p^7^h^f
hnc|Legionnaire's Plate Hauberk|p|U|h|23300||p^8^h^f
hnd|Legionnaire's Plate Leggings|p|U|h|23301||p^8^h^f
hne|Legionnaire's Chain Hauberk|p|U|h|23292||p^8^h^f
hnf|Legionnaire's Chain Legguards|p|U|h|23293||p^8^h^f
hng|Legionnaire's Mail Hauberk|p|U|h|||p^8^h^f
hnh|Legionnaire's Dragonhide Chestpiece|p|U|h|23294||p^8^h^f
hni|Legionnaire's Dragonhide Leggings|p|U|h|23295||p^8^h^f
hnj|Legionnaire's Leather Chestpiece|p|U|h|23298||p^8^h^f
hnk|Legionnaire's Leather Legguards|p|U|h|23299||p^8^h^f
hnl|Legionnaire's Dreadweave Legguards|p|U|h|23296||p^8^h^f
hnm|Legionnaire's Satin Legguards|p|U|h|23302||p^8^h^f
hnn|Legionnaire's Silk Legguards|p|U|h|23304||p^8^h^f
hno|Legionnaire's Dreadweave Tunic|p|U|h|23297||p^8^h^f
hnp|Legionnaire's Satin Tunic|p|U|h|23303||p^8^h^f
hnq|Legionnaire's Silk Tunic|p|U|h|23305||p^8^h^f
hnr|Legionnaire's Mail Legguards|p|U|h|||p^8^h^f
hrl|Seal of the Damned|w|U||||o^Four Horsemen Chest^16.67^k
hrn|Warmth of Forgiveness|w|U||||o^Four Horsemen Chest^16.67^k
hud|Chains of the Lich|d|||||d^329^^33.33^0^k
hvl|Scorn's Icy Choker|w|||||m^14693^Scorn^33.33^k
hxh|Ring of the Eternal Flame|w|U||||w^60^63^k
hxn|Champion's Plate Shoulders|p|U|h|23315||p^10^h^f
hxo|Champion's Plate Helm|p|U|h|23314||p^10^h^f
hxv|Champion's Chain Helm|p|U|h|23306||p^10^h^f
hxw|Champion's Chain Shoulders|p|U|h|23307||p^10^h^f
hxx|Champion's Dragonhide Headguard|p|U|h|23308||p^10^h^f
hxy|Champion's Dragonhide Shoulders|p|U|h|23309||p^10^h^f
hxz|Champion's Dreadweave Cowl|p|U|h|23310||p^10^h^f
hy0|Champion's Dreadweave Spaulders|p|U|h|23311||p^10^h^f
hy1|Champion's Leather Helm|p|U|h|23312||p^10^h^f
hy2|Champion's Leather Shoulders|p|U|h|23313||p^10^h^f
hy3|Champion's Mail Headguard|p|U|h|||p^10^h^f
hy4|Champion's Mail Pauldrons|p|U|h|||p^10^h^f
hy5|Champion's Satin Hood|p|U|h|23316||p^10^h^f
hy6|Champion's Satin Mantle|p|U|h|23317||p^10^h^f
hy7|Champion's Silk Cowl|p|U|h|23318||p^10^h^f
hy8|Champion's Silk Mantle|p|U|h|23319||p^10^h^f
hyg|Knight-Captain's Lamellar Breastplate|p|U|a|||p^8^a^f
hyh|Knight-Captain's Lamellar Leggings|p|U|a|||p^8^a^f
hyi|Knight-Lieutenant's Lamellar Gauntlets|p|U|a|||p^7^a^f
hyj|Knight-Lieutenant's Lamellar Sabatons|p|U|a|||p^7^a^f
hyk|Lieutenant Commander's Lamellar Headguard|p|U|a|||p^10^a^f
hyl|Lieutenant Commander's Lamellar Shoulders|p|U|a|||p^10^a^f
hym|Knight-Lieutenant's Chain Greaves|p|U|a|22843||p^7^a^f
hyp|Knight-Lieutenant's Dragonhide Treads|p|U|a|22852||p^7^a^f
hyq|Knight-Lieutenant's Dreadweave Handwraps|p|U|a|22865||p^7^a^f
hyr|Knight-Lieutenant's Dreadweave Walkers|p|U|a|22855||p^7^a^f
hys|Knight-Lieutenant's Leather Grips|p|U|a|22864||p^7^a^f
hyt|Knight-Lieutenant's Leather Walkers|p|U|a|22856||p^7^a^f
hyu|Knight-Lieutenant's Plate Gauntlets|p|U|a|22868||p^7^a^f
hyv|Knight-Lieutenant's Plate Greaves|p|U|a|22858||p^7^a^f
hyx|Knight-Lieutenant's Satin Walkers|p|U|a|22859||p^7^a^f
hyz|Knight-Lieutenant's Silk Walkers|p|U|a|22860||p^7^a^f
hz0|Knight-Captain's Chain Hauberk|p|U|a|22874||p^8^a^f
hz1|Knight-Captain's Chain Legguards|p|U|a|22875||p^8^a^f
hz2|Knight-Captain's Dragonhide Chestpiece|p|U|a|22877||p^8^a^f
hz3|Knight-Captain's Dragonhide Leggings|p|U|a|22878||p^8^a^f
hz4|Knight-Captain's Dreadweave Legguards|p|U|a|22881||p^8^a^f
hz5|Knight-Captain's Dreadweave Tunic|p|U|a|22884||p^8^a^f
hz6|Knight-Captain's Leather Chestpiece|p|U|a|22879||p^8^a^f
hz7|Knight-Captain's Leather Legguards|p|U|a|22880||p^8^a^f
hz8|Knight-Captain's Plate Hauberk|p|U|a|22872||p^8^a^f
hz9|Knight-Captain's Plate Leggings|p|U|a|22873||p^8^a^f
hza|Knight-Captain's Satin Legguards|p|U|a|22882||p^8^a^f
hzb|Knight-Captain's Satin Tunic|p|U|a|22885||p^8^a^f
hzc|Knight-Captain's Silk Legguards|p|U|a|22883||p^8^a^f
hzd|Knight-Captain's Silk Tunic|p|U|a|22886||p^8^a^f
hze|Lieutenant Commander's Chain Helm|p|U|a|23251||p^10^a^f
hzf|Lieutenant Commander's Chain Shoulders|p|U|a|23252||p^10^a^f
hzg|Lieutenant Commander's Dragonhide Headguard|p|U|a|23253||p^10^a^f
hzh|Lieutenant Commander's Dragonhide Shoulders|p|U|a|23254||p^10^a^f
hzi|Lieutenant Commander's Dreadweave Cowl|p|U|a|23255||p^10^a^f
hzj|Lieutenant Commander's Dreadweave Spaulders|p|U|a|23256||p^10^a^f
hzk|Lieutenant Commander's Leather Helm|p|U|a|23257||p^10^a^f
hzl|Lieutenant Commander's Leather Shoulders|p|U|a|23258||p^10^a^f
hzm|Lieutenant Commander's Plate Helm|p|U|a|23244||p^10^a^f
hzn|Lieutenant Commander's Plate Shoulders|p|U|a|23243||p^10^a^f
hzo|Lieutenant Commander's Satin Hood|p|U|a|23261||p^10^a^f
hzp|Lieutenant Commander's Satin Mantle|p|U|a|23262||p^10^a^f
hzq|Lieutenant Commander's Silk Cowl|p|U|a|23263||p^10^a^f
hzr|Lieutenant Commander's Silk Mantle|p|U|a|23264||p^10^a^f
i3f|Grand Marshal's Mageblade|p||a|23466||p^14^a^f
i3g|Grand Marshal's Tome of Power|p||a|23468||p^14^a^f
i3h|Grand Marshal's Tome of Restoration|p||a|23469||p^14^a^f
i3i|Grand Marshal's Warhammer|p||a|23464||p^14^a^f
i3j|Grand Marshal's Demolisher|p||a|23465||p^14^a^f
i3s|High Warlord's Battle Mace|p||h|23454||p^14^h^f
i3t|High Warlord's Destroyer|p||h|23455||p^14^h^f
i3u|High Warlord's Spellblade|p||h|23451||p^14^h^f
i3w|High Warlord's Tome of Destruction|p||h|23452||p^14^h^f
i3x|High Warlord's Tome of Mending|p||h|23453||p^14^h^f
iou|The Shadowfoot Stabber|w|s||||m^8562^Mossflayer Cannibal^0^s~m^10405^Plague Ghoul^0^s
2vhb|Hidden Cloak|u|n||||
4gny|Old Guard Retaliator|u|U||||
4kfl|Shawarmageddon|q|s||||q^79678^Taste Testing^35^^s^1417^57.6^74.6^k
4p8v|Filcher's Cowl|q|s||||q^80455^Quest 80455^45^^s^1421^47.1^71.1^k
4qeg|First Sergeant's Inscribed Sabatons|p||h|||p^5^h^c
4qem|First Sergeant's Pulsing Greaves|p||h|||p^5^h^c
4qf0|Sergeant Major's Leather Boots|p||a|220861||p^5^a^c
4qf1|First Sergeant's Leather Boots|p||h|220860||p^5^h^c
4qsg|Personal Spellbook|q|sU||||q^82084^A Lesson in Literacy^42^^s^1458^73.5^33.1^k
4qxa|Whisper|u|||||
4uz8|Feralheart Sash|u|||||
4uza|Feralheart Galoshes|u|||||
4uzb|Feralheart Wraps|qv|s||||q^84155^An Earnest Proposition^58^^s^1454^34.8^38.1^k~q^84147^An Earnest Proposition^58^^s^1455^43.3^52.1^k
4uzd|Feralheart Hands|u|||||
4uzh|Feralheart Sandals|u|||||
4uzi|Feralheart Bindings|qv|s||||q^84155^An Earnest Proposition^58^^s^1454^34.8^38.1^k~q^84147^An Earnest Proposition^58^^s^1455^43.3^52.1^k
4uzj|Feralheart Embrace|u|||||
4uzk|Feralheart Gauntlets|u|||||
4uzm|Feralheart Headdress|u|||||
4uzo|Feralheart Bands|qv|s||||q^84155^An Earnest Proposition^58^^s^1454^34.8^38.1^k~q^84147^An Earnest Proposition^58^^s^1455^43.3^52.1^k
4uzs|Feralheart Cap|u|||||
4uzt|Feralheart Fists|u|||||
4uzu|Feralheart Walkers|u|||||
4uzv|Feralheart Tunic|u|||||
4uzw|Feralheart Wristguards|qv|s||||q^84155^An Earnest Proposition^58^^s^1454^34.8^38.1^k~q^84147^An Earnest Proposition^58^^s^1455^43.3^52.1^k
4uzx|Feralheart Waistguard|u|||||
4uzy|Feralheart Pauldrons|u|||||
4v01|Feralheart Faceguard|u|||||
4v02|Feralheart Grips|u|||||
4v03|Feralheart Treads|u|||||
4v04|Feralheart Armor|u|||||
4v0s|Darkmantle Grips|u|s||||
4v0v|Darkmantle Footpads|u|||||
4v1l|Battleboots of Heroism|u|||||
4v1o|Crown of Heroism|u|||||
4v1t|Wristguards of Heroism|u|||||
4v1u|Waistguard of Heroism|u|||||
4v1w|Legguards of Heroism|u|||||
4v1x|Faceguard of Heroism|u|||||
4v1y|Handguards of Heroism|u|||||
4v1z|Sabatons of Heroism|u|||||
4v20|Chestguard of Heroism|u|||||
4v29|Beastmaster's Treads|u|||||
4v2b|Beastmaster's Gauntlets|q|s||||q^84172^Quest 84172^58^^s^1454^35^38^k
4v2t|Beastmaster's Helm|u|||||
4v2w|Beastmaster's Chest|u|||||
4v3m|Sorcerer's Gauntlets|u|||||
4v3n|Sorcerer's Sandals|u|||||
4v46|Virtuous Mitts|u|s||||
4v49|Virtuous Wraps|qv|s||||q^84158^Quest 84158^58^h^s^1454^35^38.3^k~q^84151^An Earnest Proposition^58^^s^1455^43^52.3^k
4v4b|Virtuous Epaulets|u|||||
4v4d|Virtuous Cowl|u|||||
4v4e|Virtuous Hands|u|||||
4v4f|Virtuous Slippers|u|||||
4v4g|Virtuous Gown|u|||||
4v4u|Soulforge Warboots|u|s||||
4v4w|Soulforge Greathelm|u|||||
4v4x|Soulforge Bindings|qv|s||||q^97411^Quest 97411^58^^s^1454^35^38.1^k~q^84150^Quest 84150^58^a^s^1455^43.6^52.6^k
4v4y|Soulforge Cord|v|s|a|||V^230319^116660^a^s
4v51|Soulforge Crown|u|||||
4v52|Soulforge Fists|v|s|a|||V^230319^87580^a^s
4v53|Soulforge Treads|u|||||
4v54|Soulforge Embrace|u|||||
4v55|Soulforge Wristguards|qv|s||||q^97411^Quest 97411^58^^s^1454^35^38.1^k~q^84150^Quest 84150^58^a^s^1455^43.6^52.6^k
4v56|Soulforge Waistguard|v|s|a|||V^230319^111721^a^s
4v59|Soulforge Faceguard|u|||||
4v5a|Soulforge Handguards|v|s|a|||V^230319^90193^a^s
4v5b|Soulforge Sabatons|u|||||
4v5c|Soulforge Chestguards|u|||||
4v5r|Slippers of The Five Thunders|u|||||
4v5t|Bracers of The Five Thunders|q|s||||q^97447^Quest 97447^58^^s^1455^43.5^52.2^k
4v5x|Crown of The Five Thunders|u|||||
4v5y|Grasp of The Five Thunders|u|||||
4v5z|Greaves of The Five Thunders|u|||||
4v60|Tunic of The Five Thunders|u|||||
4v61|Bands of The Five Thunders|q|s||||q^97447^Quest 97447^58^^s^1455^43.5^52.2^k
4v65|Face of The Five Thunders|u|||||
4v66|Fists of The Five Thunders|u|||||
4v67|Treads of The Five Thunders|u|||||
4v68|Chain of The Five Thunders|u|||||
4v99|Blood Guard's Satin Grips|p||h|227139||p^7^h^c
4v9f|Knight-Lieutenant's Satin Grips|p||a|227133||p^7^a^c
4v9s|Knight-Lieutenant's Lamellar Gloves|p||a|||p^7^a^c
4vaa|Blood Guard's Mail Boots|p||h|||p^7^h^c
4var|Blood Guard's Dragonhide Gloves|p||h|||p^7^h^c
4vb2|Knight-Lieutenant's Dragonhide Gauntlets|p||a|||p^7^a^c
4vvj|Hammer of the Fallen Thane|q|s||||q^84332^Quest 84332^54^^s
4w1u|Deceit|u|||||
4w1x|Dragonslayer's Javelin|u|||||
4yoh|General's Chain Grips|p||h|||p^12^h^c
4yon|General's Chain Vices|p||h|231578||p^12^h^c
4yoq|Marshal's Chain Vices|p||a|231575||p^12^a^c
4ypb|General's Silk Gauntlets|p||h|231608||p^12^h^c
4ypc|General's Silk Handwraps|p||h|231609||p^12^h^c
4ypk|Marshal's Silk Gauntlets|p||a|231599||p^12^a^c
4ypl|Marshal's Silk Handwraps|p||a|231600||p^12^a^c
4ypp|General's Satin Grips|p||h|231617||p^12^h^c
4ypt|Marshal's Satin Grips|p||a|231613||p^12^a^c
4ypz|Marshal's Satin Handwraps|p||a|231633||p^12^a^c
4yq9|General's Satin Handwraps|p||h|231623||p^12^h^c
4yqq|Marshal's Lamellar Gauntlets|p||a|||p^12^a^c
4yqw|General's Mail Greaves|p||h|||p^12^h^c
4yr1|General's Mail Sabatons|p||h|||p^12^h^c
4yrg|General's Dragonhide Gauntlets|p||h|||p^12^h^c
4yrs|General's Dragonhide Grips|p||h|231694||p^12^h^c
4yry|Marshal's Dragonhide Grips|p||a|231688||p^12^a^c
4ys4|Marshal's Dragonhide Gloves|p||a|||p^12^a^c
50z8|High Warlord's Pig Poker|p||h|234570||p^14^h^c
50zb|High Warlord's Battle Mace|p||h|234576||p^14^h^c
50zu|Grand Marshal's Polearm|p||a|234548||p^14^a^c
5100|Grand Marshal's Warhammer|p||a|234551||p^14^a^c
51ox|Grand Marshal's Barricade|p||a|235474||p^14^a^c
51oy|High Warlord's Barricade|p||h|235473||p^14^h^c
51p0|High Warlord's Hacker|p||h|235481||p^14^h^c
51p1|High Warlord's Bonecracker|p||h|235480||p^14^h^c
51p2|High Warlord's Shiv|p||h|235479||p^14^h^c
51p3|Grand Marshal's Shiv|p||a|235478||p^14^a^c
51p4|Grand Marshal's Bonecracker|p||a|235477||p^14^a^c
51p5|Grand Marshal's Hacker|p||a|235476||p^14^a^c
54ul|Garb of Revelation|u|||||
54us|Boots of Revelation|u|||||
54uu|Hands of Revelation|u|||||
54uv|Crown of Revelation|u|||||
54ux|Pants of Revelation|u|||||
54v1|Mantle of Revelation|u|||||
54v2|Girdle of Revelation|u|||||
54v3|Wrists of Revelation|u|||||
59xw|Skullthumper|q|sn||||q^91285^Murlocs at the Gates^7^^s^1420^21.8^45.3^k
59xx|Driftwood Smasher|q|sn||||q^91285^Murlocs at the Gates^7^^s^1420^21.8^45.3^k
5a0p|Salvaged Wooden Tower Shield|q|sn||||q^91316^Making Repairs^8^^s^1420^22.6^44.8^k
5b71|Novice's Practice Wand|c|sn||||c^Enchanting^1^1245321^f
5bd1|Northshire Hammer|q|sn|a|||q^91777^Rare Books^2^a^s^1429^42.1^66^k
5bd2|Militia Sword|q|sn|a|||q^91777^Rare Books^2^a^s^1429^42.1^66^k
5bd3|Militia Shortblade|q|snU|a|||q^91777^Rare Books^2^a^s^1429^42.1^66^k
5bd4|Apprentice's Spellstaff|q|sn|a|||q^91777^Rare Books^2^a^s^1429^42.1^66^k
5c8o|Twisted Nether Wand|c|n||||c^Enchanting^185^1248461^f
5cb4|Lesser Eternal Wand|c|sn||||c^Enchanting^245^1248505^f
5cb6|Dreambough Wand|c|sn||||c^Enchanting^215^1248509^f
5cb9|Greater Eternal Wand|c|n||||c^Enchanting^275^1248515^f
5cfd|Brilliant Wand|c|n||||c^Enchanting^275^1248650^f
5cfk|Glimmering Staff|c|n||||c^Enchanting^140^1248703^f
5cfl|Soulstaff|c|n||||c^Enchanting^140^1248739^f
5cfm|Orb of Mystic Insight|c|n||||c^Enchanting^140^1248745^f
5cfn|Orb of Souls|c|n||||c^Enchanting^140^1248748^f
5ch9|Radiant Staff|c|n||||c^Enchanting^220^1249061^f
5cha|Dreamstaff|c|n||||c^Enchanting^220^1249064^f
5chb|Truesilver Conduit|c|n||||c^Enchanting^220^1249069^f
5chc|Twisting Essence Jar|c|n||||c^Enchanting^220^1249070^f
5chp|Frozen Heart of the Mountain|c|n||||c^Enchanting^265^1249107^f
5d9u|Glowing Copper Boots|c|sn||||c^Blacksmithing^35^1252231^f
5d9v|Sterling Silver Boots|c|sn||||c^Blacksmithing^100^1252232^f
5d9y|Sterling Silver Shoulders|c|sn||||c^Blacksmithing^110^1252235^f
5da0|Veteran's Chain Shirt|c|n||||c^Blacksmithing^80^1252237^f
5da1|Guard's Chain Shirt|c|n||||c^Blacksmithing^80^1252238^f
5da2|Protector's Chain Shirt|c|n||||c^Blacksmithing^80^1252239^f
5da3|Acolyte's Chain Shirt|c|n||||c^Blacksmithing^80^1252240^f
5da4|Crusader's Chain Shirt|c|n||||c^Blacksmithing^80^1252241^f
5da5|Veteran's Chain Leggings|c|n||||c^Blacksmithing^95^1252242^f
5da6|Guard's Chain Leggings|c|n||||c^Blacksmithing^95^1252243^f
5da7|Protector's Chain Leggings|c|n||||c^Blacksmithing^95^1252244^f
5da8|Acolyte's Chain Leggings|c|n||||c^Blacksmithing^95^1252245^f
5da9|Crusader's Chain Leggings|c|sn||||c^Blacksmithing^95^1252246^f
5daa|Veteran's Chain Helm|c|n||||c^Blacksmithing^125^1252247^f
5dab|Guard's Chain Helm|c|n||||c^Blacksmithing^125^1252248^f
5dac|Protector's Chain Helm|c|n||||c^Blacksmithing^125^1252249^f
5dad|Acolyte's Chain Helm|c|n||||c^Blacksmithing^125^1252250^f
5dae|Crusader's Chain Helm|c|n||||c^Blacksmithing^125^1252251^f
5daf|Veteran's Boots|c|n||||c^Blacksmithing^85^1252252^f
5dag|Guard's Boots|c|n||||c^Blacksmithing^85^1252253^f
5dah|Protector's Boots|c|n||||c^Blacksmithing^85^1252254^f
5dai|Acolyte's Boots|c|n||||c^Blacksmithing^85^1252255^f
5daj|Crusader's Boots|c|sn||||c^Blacksmithing^85^1252256^f
5dak|Veteran's Gloves|c|n||||c^Blacksmithing^80^1252257^f
5dal|Guard's Gloves|c|sn||||c^Blacksmithing^80^1252258^f
5dam|Protector's Gloves|c|sn||||c^Blacksmithing^80^1252259^f
5dan|Acolyte's Gloves|c|n||||c^Blacksmithing^80^1252260^f
5dao|Crusader's Gloves|c|n||||c^Blacksmithing^80^1252261^f
5dap|Veteran's Chain Belt|c|n||||c^Blacksmithing^45^1252262^f
5daq|Guard's Chain Belt|c|sn||||c^Blacksmithing^45^1252263^f
5dar|Protector's Chain Belt|c|sn||||c^Blacksmithing^45^1252264^f
5das|Acolyte's Chain Belt|c|n||||c^Blacksmithing^45^1252265^f
5dat|Crusader's Chain Belt|c|sn||||c^Blacksmithing^45^1252266^f
5dau|Veteran's Silvered Chain Shirt|c|n||||c^Blacksmithing^110^1252267^f
5dav|Guard's Silvered Chain Shirt|c|n||||c^Blacksmithing^110^1252268^f
5daw|Protector's Silvered Chain Shirt|c|sn||||c^Blacksmithing^110^1252269^f
5dax|Acolyte's Silvered Chain Shirt|c|n||||c^Blacksmithing^110^1252270^f
5day|Crusader's Silvered Chain Shirt|c|sn||||c^Blacksmithing^110^1252271^f
5daz|Veteran's Silvered Chain Leggings|c|n||||c^Blacksmithing^125^1252272^f
5db0|Guard's Silvered Chain Leggings|c|n||||c^Blacksmithing^125^1252273^f
5db1|Protector's Silvered Chain Leggings|c|sn||||c^Blacksmithing^125^1252274^f
5db2|Acolyte's Silvered Chain Leggings|c|n||||c^Blacksmithing^125^1252275^f
5db3|Crusader's Silvered Chain Leggings|c|n||||c^Blacksmithing^125^1252276^f
5db4|Veteran's Silvered Chain Helm|c|sn||||c^Blacksmithing^95^1252277^f
5db5|Guard's Silvered Chain Helm|c|n||||c^Blacksmithing^95^1252278^f
5db6|Protector's Silvered Chain Helm|c|sn||||c^Blacksmithing^95^1252279^f
5db7|Acolyte's Silvered Chain Helm|c|n||||c^Blacksmithing^95^1252280^f
5db8|Crusader's Silvered Chain Helm|c|sn||||c^Blacksmithing^95^1252281^f
5db9|Hard Gold Cuirass|c|n||||c^Blacksmithing^145^1252282^f
5dba|Hard Gold Boots|c|n||||c^Blacksmithing^150^1252283^f
5dbb|Hard Gold Bracers|c|n||||c^Blacksmithing^160^1252284^f
5dbc|Hard Gold Leggings|c|n||||c^Blacksmithing^165^1252285^f
5dbd|Hard Gold Coif|c|n||||c^Blacksmithing^170^1252286^f
5dbf|Hard Gold Pauldrons|c|n||||c^Blacksmithing^175^1252288^f
5dbg|Shining Mithril Breastplate|c|n||||c^Blacksmithing^195^1252289^f
5dbh|Shining Mithril Pauldrons|c|n||||c^Blacksmithing^195^1252290^f
5dbj|Shining Mithril Helm|c|n||||c^Blacksmithing^215^1252292^f
5dbk|Shining Mithril Pants|c|n||||c^Blacksmithing^220^1252293^f
5dbl|Shining Mithril Gauntlet|c|n||||c^Blacksmithing^220^1252294^f
5dbm|Officer's Boots|c|n||||c^Blacksmithing^200^1252295^f
5dbn|Sentinel's Boots|c|sn||||c^Blacksmithing^200^1252296^f
5dbo|Warder's Boots|c|n||||c^Blacksmithing^200^1252297^f
5dbp|Prefect's Boots|c|n||||c^Blacksmithing^200^1252298^f
5dbq|Justicar's Boots|c|n||||c^Blacksmithing^200^1252299^f
5dbr|Officer's Gloves|c|n||||c^Blacksmithing^250^1252300^f
5dbs|Sentinel's Gloves|c|n||||c^Blacksmithing^250^1252301^f
5dbt|Warder's Gloves|c|n||||c^Blacksmithing^250^1252302^f
5dbu|Prefect's Gloves|c|n||||c^Blacksmithing^250^1252303^f
5dbv|Justicar's Gloves|c|n||||c^Blacksmithing^250^1252304^f
5dbw|Officer's Belt|c|sn||||c^Blacksmithing^150^1252305^f
5dbx|Sentinel's Belt|c|n||||c^Blacksmithing^150^1252306^f
5dby|Warder's Belt|c|sn||||c^Blacksmithing^150^1252307^f
5dbz|Prefect's Belt|c|n||||c^Blacksmithing^150^1252308^f
5dc0|Justicar's Belt|c|sn||||c^Blacksmithing^150^1252309^f
5dc1|Officer's Sabatons|c|n||||c^Blacksmithing^240^1252310^f
5dc2|Sentinel's Sabatons|c|n||||c^Blacksmithing^240^1252311^f
5dc3|Warder's Sabatons|c|n||||c^Blacksmithing^240^1252312^f
5dc4|Prefect's Sabatons|c|n||||c^Blacksmithing^240^1252313^f
5dc5|Justicar's Sabatons|c|n||||c^Blacksmithing^240^1252314^f
5dc6|Officer's Gauntlet|c|n||||c^Blacksmithing^175^1252315^f
5dc7|Sentinel's Gauntlet|c|n||||c^Blacksmithing^175^1252316^f
5dc8|Warder's Gauntlet|c|sn||||c^Blacksmithing^175^1252317^f
5dc9|Prefect's Gauntlet|c|n||||c^Blacksmithing^175^1252318^f
5dca|Justicar's Gauntlet|c|n||||c^Blacksmithing^175^1252319^f
5dcb|Officer's Waistguard|c|n||||c^Blacksmithing^250^1252320^f
5dcc|Sentinel's Waistguard|c|n||||c^Blacksmithing^250^1252321^f
5dcd|Warder's Waistguard|c|n||||c^Blacksmithing^250^1252322^f
5dce|Prefect's Waistguard|c|n||||c^Blacksmithing^250^1252323^f
5dcf|Justicar's Waistguard|c|n||||c^Blacksmithing^250^1252324^f
5dcg|Officer's Pauldrons|c|n||||c^Blacksmithing^210^1252325^f
5dch|Sentinel's Pauldrons|c|n||||c^Blacksmithing^210^1252326^f
5dci|Warder's Pauldrons|c|sn||||c^Blacksmithing^210^1252327^f
5dcj|Prefect's Pauldrons|c|n||||c^Blacksmithing^210^1252328^f
5dck|Justicar's Pauldrons|c|n||||c^Blacksmithing^210^1252329^f
5dcl|Officer's Wristguards|c|n||||c^Blacksmithing^225^1252330^f
5dcm|Sentinel's Wristguards|c|n||||c^Blacksmithing^225^1252331^f
5dcn|Warder's Wristguards|c|n||||c^Blacksmithing^225^1252332^f
5dco|Prefect's Wristguards|c|n||||c^Blacksmithing^225^1252333^f
5dcp|Justicar's Wristguards|c|n||||c^Blacksmithing^225^1252334^f
5dcq|Blessed Plate Pauldrons|c|n||||c^Blacksmithing^240^1252335^f
5dcs|Blessed Plate Gauntlet|c|n||||c^Blacksmithing^245^1252337^f
5dct|Imperial Plate Gauntlets|c|n||||c^Blacksmithing^255^1252338^f
5dcu|Blessed Plate Bracers|c|n||||c^Blacksmithing^255^1252339^f
5dcv|Blessed Plate Leggings|c|n||||c^Blacksmithing^270^1252340^f
5dcx|Blessed Plate Helm|c|n||||c^Blacksmithing^275^1252342^f
5dcy|Blessed Plate Chest|c|n||||c^Blacksmithing^280^1252343^f
5dcz|Enriched Thorium Breastplate|c|n||||c^Blacksmithing^300^1252344^f
5dd0|Enriched Thorium Leggings|c|n||||c^Blacksmithing^300^1252345^f
5dd1|Enriched Thorium Helm|c|n||||c^Blacksmithing^300^1252346^f
5dd2|Champion's Legplates|cp|n|h|||p^10^h^c~c^Blacksmithing^300^1252347^f
5dd3|Stalwart Helm|c|n||||c^Blacksmithing^300^1252348^f
5dd4|Martyr's Legplates|c|n||||c^Blacksmithing^300^1252349^f
5dd5|Breastplate of Salvation|c|n||||c^Blacksmithing^300^1252350^f
5dd6|Brass Knuckles|c|n||||c^Blacksmithing^80^1252351^f
5dd7|Bronze Dory|c|sn||||c^Blacksmithing^95^1252352^f
5dd8|Iron Fists|c|n||||c^Blacksmithing^130^1252353^f
5dd9|Steel Spear|c|sn||||c^Blacksmithing^160^1252354^f
5dda|Iron Morningstar|c|n||||c^Blacksmithing^165^1252355^f
5ddb|Mithril Shortsword|c|n||||c^Blacksmithing^180^1252356^f
5ddc|Mithril Warhammer|c|n||||c^Blacksmithing^190^1252357^f
5ddd|Mithril Claws|c|n||||c^Blacksmithing^195^1252358^f
5dde|Mithril Claymore|c|n||||c^Blacksmithing^195^1252359^f
5ddf|Mithril Stiletto|c|n||||c^Blacksmithing^210^1252360^f
5ddg|Charged Mithril Battleaxe|c|n||||c^Blacksmithing^215^1252361^f
5ddh|Thorium Greatmace|c|n||||c^Blacksmithing^250^1252362^f
5ddi|Thorium Cestus|c|n||||c^Blacksmithing^250^1252363^f
5ddj|Thorium Poleaxe|c|n||||c^Blacksmithing^260^1252364^f
5ddk|Bold Dirk|c|n||||c^Blacksmithing^270^1252365^f
5ddl|Stormcarver|c|n||||c^Blacksmithing^300^1252366^f
5ddm|Bagh Nakh|c|n||||c^Blacksmithing^300^1252367^f
5ddn|Legionite Glaive|c|n||||c^Blacksmithing^300^1252368^f
5ddo|Gemmed Copper Boots|c|sn||||c^Blacksmithing^35^1252229^f
5ddp|Strange Copper Boots|c|sn||||c^Blacksmithing^35^1252230^f
5e1p|Edward's Knife|Q|sn||||q^92401^A Frightened Request^17^^s^1421^44.5^42.9^k
5e1q|Tabitha's Cuffs|Q|sn||||q^92401^A Frightened Request^17^^s^1421^44.5^42.9^k
5e31|Forsaken Greataxe|Q|sn||||q^92422^The Wrath of Rath'mael^17^^s
5e32|Gnarled Necromancer's Staff|Q|sn||||q^92422^The Wrath of Rath'mael^17^^s
5eew|Yngwe's Axe|u|n||||
5eey|Violet Sash|Q|sn|a|||q^92489^Power Overwhelming^28^a^s^1453^48.9^87.7^k
5eez|Gravewalker Boots|Q|sn|h|||q^96986^The Grave Knight^28^h^s^1424^62.6^20.6^k
5ef1|Undead Knight's Bracers|Q|sn|h|||q^96986^The Grave Knight^28^h^s^1424^62.6^20.6^k
5ers|Black Whelp Slippers|c|n||||c^Leatherworking^35^1255146^f
5ert|Dark Leather Boots|c|sn||||c^Leatherworking^35^1255145^f
5eru|Murloc Scale Shoes|c|sn||||c^Leatherworking^35^1255144^f
5erv|Moonglow Boots|c|sn||||c^Leatherworking^35^1255143^f
5erw|Brawler's Leather Belt|c|sn||||c^Leatherworking^60^1255142^f
5erx|Trapper's Leather Belt|c|n||||c^Leatherworking^60^1255141^f
5ery|Defender's Leather Belt|c|n||||c^Leatherworking^60^1255140^f
5erz|Totemic Leather Belt|c|n||||c^Leatherworking^60^1255139^f
5es0|Stormrider's Leather Belt|c|n||||c^Leatherworking^60^1255138^f
5es1|Wisdom's Leather Belt|c|n||||c^Leatherworking^60^1255137^f
5es2|Defender's Leather Armor|c|n||||c^Leatherworking^75^1255134^f
5es3|Totemic Leather Armor|c|n||||c^Leatherworking^75^1255133^f
5es7|Brawler's Leather Boots|c|sn||||c^Leatherworking^85^1255121^f
5es8|Trapper's Leather Boots|c|n||||c^Leatherworking^85^1255120^f
5es9|Defender's Leather Boots|c|sn||||c^Leatherworking^85^1255119^f
5esa|Totemic Leather Boots|c|n||||c^Leatherworking^85^1255118^f
5esb|Stormrider's Leather Boots|c|n||||c^Leatherworking^85^1255117^f
5esc|Wisdom's Leather Boots|c|n||||c^Leatherworking^85^1255116^f
5esd|Defender's Leather Pants|c|sn||||c^Leatherworking^100^1255113^f
5ese|Totemic Leather Pants|c|n||||c^Leatherworking^100^1255112^f
5esf|Defender's Leather Hood|c|sn||||c^Leatherworking^100^1255107^f
5esg|Totemic Leather Hood|c|n||||c^Leatherworking^100^1255106^f
5esh|Hillman's Leather Boots|c|sn||||c^Leatherworking^110^1255103^f
5esi|Defender's Leather Tunic|c|sn||||c^Leatherworking^110^1255100^f
5esj|Totemic Leather Tunic|c|n||||c^Leatherworking^110^1255099^f
5esn|Defender's Leather Helm|c|sn||||c^Leatherworking^125^1255091^f
5eso|Totemic Leather Helm|c|n||||c^Leatherworking^125^1255090^f
5esp|Defender's Leather Kilt|c|sn||||c^Leatherworking^125^1255085^f
5esq|Totemic Leather Leggings|c|sn||||c^Leatherworking^125^1255084^f
5esr|Prowler's Leather Belt|c|n||||c^Leatherworking^150^1255081^f
5ess|Warden's Leather Belt|c|sn||||c^Leatherworking^150^1255078^f
5est|Skirmisher's Leather Belt|c|n||||c^Leatherworking^150^1255077^f
5esx|Prowler's Leather Shoes|c|n||||c^Leatherworking^200^1255064^f
5esy|Warden's Leather Shoes|c|n||||c^Leatherworking^200^1255062^f
5esz|Blue Suede Shoes|c|sn||||c^Leatherworking^235^1255048^f
5et0|Prowler's Leather Boots|c|n||||c^Leatherworking^235^1255047^f
5et1|Skulker's Leather Boots|c|n||||c^Leatherworking^235^1255046^f
5et2|Warden's Leather Boots|c|n||||c^Leatherworking^235^1255045^f
5et3|Skycaller's Leather Boots|c|n||||c^Leatherworking^235^1255044^f
5et4|Mender's Leather Boots|c|n||||c^Leatherworking^235^1255043^f
5et5|Prowler's Leather Waistguard|c|n||||c^Leatherworking^250^1255035^f
5et6|Skulker's Leather Waistguard|c|n||||c^Leatherworking^250^1255034^f
5et7|Warden's Leather Waistguard|c|n||||c^Leatherworking^250^1255033^f
5et8|Skycaller's Leather Waistguard|c|n||||c^Leatherworking^250^1255032^f
5et9|Mender's Leather Waistguard|c|n||||c^Leatherworking^250^1255031^f
5eta|Blue Suede Pants|c|n||||c^Leatherworking^255^1255029^f
5etb|Wicked Leather Boots|c|sn||||c^Leatherworking^260^1255028^f
5etc|Blue Suede Armor|c|n||||c^Leatherworking^265^1255024^f
5ete|Blue Suede Hat|c|sn||||c^Leatherworking^280^1255017^f
5etf|Dawn Armor|c|n||||c^Leatherworking^300^1255015^f
5etg|Timbermaw Tunic|c|n||||c^Leatherworking^300^1255014^f
5eth|Warbear Helm|c|n||||c^Leatherworking^300^1255013^f
5eti|Ironfeather Leggings|c|sn||||c^Leatherworking^300^1255012^f
5etm|Brawler's Leather Armor|c|sn||||c^Leatherworking^75^1255136^f
5etn|Trapper's Leather Armor|c|n||||c^Leatherworking^75^1255135^f
5eto|Stormrider's Leather Armor|c|sn||||c^Leatherworking^75^1255132^f
5etp|Wisdom's Leather Armor|c|sn||||c^Leatherworking^75^1255131^f
5etq|Brawler's Leather Gloves|c|sn||||c^Leatherworking^75^1255130^f
5etr|Trapper's Leather Gloves|c|sn||||c^Leatherworking^75^1255129^f
5ets|Defender's Leather Gloves|c|sn||||c^Leatherworking^75^1255128^f
5ett|Totemic Leather Gloves|c|n||||c^Leatherworking^75^1255127^f
5etu|Stormrider's Leather Gloves|c|n||||c^Leatherworking^75^1255126^f
5etv|Wisdom's Leather Gloves|c|n||||c^Leatherworking^75^1255125^f
5etw|Brawler's Leather Pants|c|sn||||c^Leatherworking^100^1255115^f
5etx|Trapper's Leather Pants|c|sn||||c^Leatherworking^100^1255114^f
5ety|Stormrider's Leather Pants|c|n||||c^Leatherworking^100^1255111^f
5etz|Wisdom's Leather Pants|c|n||||c^Leatherworking^100^1255110^f
5eu0|Brawler's Leather Hood|c|sn||||c^Leatherworking^100^1255109^f
5eu1|Trapper's Leather Hood|c|n||||c^Leatherworking^100^1255108^f
5eu3|Wisdom's Leather Hood|c|sn||||c^Leatherworking^100^1255104^f
5eu4|Brawler's Leather Tunic|c|sn||||c^Leatherworking^110^1255102^f
5eu5|Trapper's Leather Tunic|c|sn||||c^Leatherworking^110^1255101^f
5eu6|Stormrider's Leather Tunic|c|n||||c^Leatherworking^110^1255098^f
5eu7|Wisdom's Leather Tunic|c|n||||c^Leatherworking^110^1255097^f
5eu8|Brawler's Leather Helm|c|sn||||c^Leatherworking^125^1255093^f
5eu9|Trapper's Leather Helm|cdw|sn||||d^48^Old Serra'kis^4.76^0^s~m^4830^Old Serra'kis^0^s
5eub|Wisdom's Leather Helm|cdw|sn||||d^189^Bloodmage Thalnos^5.41^0^s~m^4543^Bloodmage Thalnos^0^s
5euc|Brawler's Leather Legguards|c|n||||c^Leatherworking^125^1255087^f
5eud|Trapper's Leather Legguards|c|sn||||c^Leatherworking^125^1255086^f
5euf|Wisdom's Leather Leggings|c|n||||c^Leatherworking^125^1255082^f
5eug|Skulker's Leather Belt|c|sn||||c^Leatherworking^150^1255080^f
5euh|Stalker's Leather Belt|c|sn||||c^Leatherworking^150^1255079^f
5eui|Skycaller's Leather Belt|c|n||||c^Leatherworking^150^1255076^f
5euj|Mender's Leather Belt|c|n||||c^Leatherworking^150^1255075^f
5euk|Prowler's Leather Gloves|c|n||||c^Leatherworking^175^1255071^f
5eul|Skulker's Leather Gloves|c|n||||c^Leatherworking^175^1255070^f
5eum|Stalker's Leather Gloves|c|n||||c^Leatherworking^175^1255069^f
5eun|Warden's Leather Gloves|c|n||||c^Leatherworking^175^1255068^f
5eup|Skycaller's Leather Gloves|c|n||||c^Leatherworking^175^1255066^f
5euq|Mender's Leather Gloves|c|n||||c^Leatherworking^175^1255065^f
5eur|Skulker's Leather Shoes|c|sn||||c^Leatherworking^200^1255063^f
5eus|Skycaller's Leather Shoes|c|n||||c^Leatherworking^200^1255061^f
5eut|Mender's Leather Shoes|c|n||||c^Leatherworking^200^1255060^f
5euu|Prowler's Leather Shoulders|c|n||||c^Leatherworking^210^1255059^f
5euv|Skulker's Leather Shoulder|c|n||||c^Leatherworking^210^1255058^f
5euw|Warden's Leather Shoulders|c|n||||c^Leatherworking^210^1255057^f
5eux|Skycaller's Leather Shoulders|c|n||||c^Leatherworking^210^1255056^f
5euy|Mender's Leather Shoulders|c|n||||c^Leatherworking^210^1255055^f
5euz|Prowler's Leather Bracers|c|n||||c^Leatherworking^225^1255054^f
5ev0|Skulker's Leather Bracers|c|n||||c^Leatherworking^225^1255053^f
5ev1|Warden's Leather Bracers|c|n||||c^Leatherworking^225^1255052^f
5ev2|Skycaller's Leather Bracers|c|n||||c^Leatherworking^225^1255051^f
5ev3|Mender's Leather Bracers|c|n||||c^Leatherworking^225^1255050^f
5ev4|Tooled Leather Belt|c|n||||c^Leatherworking^235^1255049^f
5ev5|Tooled Leather Boots|c|sn||||c^Leatherworking^240^1255042^f
5ev7|Prowler's Leather Gauntlets|c|n||||c^Leatherworking^250^1255040^f
5ev8|Skulker's Leather Gauntlets|c|n||||c^Leatherworking^250^1255039^f
5ev9|Warden's Leather Gauntlets|c|n||||c^Leatherworking^250^1255038^f
5eva|Skycaller's Leather Gauntlets|c|n||||c^Leatherworking^250^1255037^f
5evb|Mender's Leather Gauntlets|c|n||||c^Leatherworking^250^1255036^f
5eve|Blue Suede Shoulders|c|sn||||c^Leatherworking^260^1255026^f
5evf|Tooled Leather Crown|c|n||||c^Leatherworking^265^1255025^f
5evg|Wicked Leather Shoulders|c|n||||c^Leatherworking^270^1255023^f
5evi|Tooled Leather Epaulets|c|n||||c^Leatherworking^275^1255020^f
5evj|Blue Suede Bracers|c|n||||c^Leatherworking^275^1255019^f
5evk|Tooled Leather Pants|c|n||||c^Leatherworking^280^1255018^f
5evl|Living Crown|c|n||||c^Leatherworking^300^1255016^f
5evm|Stalker's Mail Boots|c|n||||c^Leatherworking^200^1255011^f
5evn|Skycaller's Mail Boots|c|n||||c^Leatherworking^200^1255010^f
5evo|Skirmisher's Mail Boots|c|n||||c^Leatherworking^200^1255009^f
5evp|Mender's Mail Boots|c|n||||c^Leatherworking^200^1255008^f
5evq|Stalker's Mail Shoulders|c|n||||c^Leatherworking^210^1255007^f
5evr|Skycaller's Mail Shoulders|c|n||||c^Leatherworking^210^1255006^f
5evs|Skirmisher's Mail Shoulders|c|n||||c^Leatherworking^210^1255005^f
5evt|Mender's Mail Shoulders|c|n||||c^Leatherworking^210^1255004^f
5evu|Stalker's Mail Bracers|c|n||||c^Leatherworking^225^1255003^f
5evv|Skycaller's Mail Bracers|c|n||||c^Leatherworking^225^1255002^f
5evw|Skirmisher's Mail Bracers|c|n||||c^Leatherworking^225^1255001^f
5evx|Mender's Mail Bracers|c|n||||c^Leatherworking^225^1255000^f
5ew0|Stalker's Mail Sabatons|c|n||||c^Leatherworking^235^1254997^f
5ew1|Skycaller's Mail Sabatons|c|n||||c^Leatherworking^235^1254996^f
5ew2|Skirmisher's Mail Sabatons|c|n||||c^Leatherworking^235^1254995^f
5ew3|Mender's Mail Sabatons|c|n||||c^Leatherworking^235^1254994^f
5ew4|Supple Scorpid Leggings|c|n||||c^Leatherworking^240^1254993^f
5ew5|Charged Scorpid Helm|c|n||||c^Leatherworking^240^1254992^f
5ew8|Stalker's Mail Gauntlets|c|n||||c^Leatherworking^250^1254989^f
5ew9|Skycaller's Mail Gauntlets|c|n||||c^Leatherworking^250^1254988^f
5ewa|Skirmisher's Mail Gauntlets|c|n||||c^Leatherworking^250^1254987^f
5ewb|Mender's Mail Gauntlets|c|n||||c^Leatherworking^250^1254986^f
5ewc|Stalker's Mail Belt|c|n||||c^Leatherworking^250^1254985^f
5ewd|Skycaller's Mail Belt|c|n||||c^Leatherworking^250^1254984^f
5ewe|Skirmisher's Mail Belt|c|n||||c^Leatherworking^250^1254983^f
5ewf|Mender's Mail Belt|c|n||||c^Leatherworking^250^1254982^f
5ewi|Heavy Scorpid Boots|c|sn||||c^Leatherworking^255^1254979^f
5ewl|Supple Scorpid Helm|c|n||||c^Leatherworking^260^1254976^f
5ewn|Supple Scorpid Vest|c|n||||c^Leatherworking^270^1254974^f
5ewo|Charged Scorpid Leggings|c|n||||c^Leatherworking^270^1254973^f
5ews|Blue Dragonscale Helm|c|n||||c^Leatherworking^300^1254969^f
5ewt|Black Dragonscale Helm|c|n||||c^Leatherworking^300^1254968^f
5ewu|Pristine Scorpid Leggings|c|sn||||c^Leatherworking^300^1254967^f
5fwd|Novice Arcanist's Sash|c|sn||||c^Tailoring^50^1257368^f
5fwf|Novice Ardent's Sash|c|sn||||c^Tailoring^50^1257369^f
5fwh|Pristine Boots|c|n||||c^Tailoring^60^1257370^f
5fwj|Silky Boots|c|sn||||c^Tailoring^60^1257371^f
5fwl|Flame Boots|c|n||||c^Tailoring^60^1257372^f
5fwn|Shadow Boots|c|sn||||c^Tailoring^60^1257373^f
5fwp|Pearly Boots|c|n||||c^Tailoring^60^1257374^f
5fwr|Shining Boots|c|n||||c^Tailoring^60^1257375^f
5fwt|Filigreed Pristine Gown|c|n||||c^Tailoring^75^1257376^f
5fwv|Filigreed Silky Gown|c|sn||||c^Tailoring^75^1257377^f
5fwx|Filigreed Flame Gown|c|n||||c^Tailoring^75^1257378^f
5fwz|Filigreed Shadow Gown|c|sn||||c^Tailoring^75^1257379^f
5fx1|Filigreed Pearly Gown|c|n||||c^Tailoring^75^1257380^f
5fx5|Pristine Gloves|c|sn||||c^Tailoring^75^1257382^f
5fx7|Silky Gloves|c|sn||||c^Tailoring^75^1257383^f
5fx9|Flame Gloves|c|n||||c^Tailoring^75^1257384^f
5fxb|Shadow Gloves|c|sn||||c^Tailoring^75^1257385^f
5fxd|Pearly Gloves|c|n||||c^Tailoring^75^1257386^f
5fxh|Pristine Sash|c|n||||c^Tailoring^85^1257388^f
5fxj|Silky Sash|c|n||||c^Tailoring^85^1257389^f
5fxl|Flame Sash|c|n||||c^Tailoring^85^1257390^f
5fxn|Shadow Sash|c|n||||c^Tailoring^85^1257391^f
5fxp|Pearly Sash|c|n||||c^Tailoring^85^1257392^f
5fxt|Filigreed Pristine Leggings|c|n||||c^Tailoring^100^1257394^f
5fxv|Filigreed Silky Leggings|c|sn||||c^Tailoring^100^1257395^f
5fxx|Filigreed Flame Leggings|c|n||||c^Tailoring^100^1257396^f
5fxz|Filigreed Shadow Leggings|c|sn||||c^Tailoring^100^1257397^f
5fy1|Filigreed Pearly Leggings|c|n||||c^Tailoring^100^1257398^f
5fy5|Pristine Circlet|c|n||||c^Tailoring^100^1257400^f
5fy7|Silky Circlet|c|n||||c^Tailoring^100^1257401^f
5fy9|Flame Circlet|c|n||||c^Tailoring^100^1257402^f
5fyb|Shadow Circlet|c|n||||c^Tailoring^100^1257403^f
5fyd|Pearly Circlet|c|sn||||c^Tailoring^100^1257404^f
5fyh|Pristine Gown|c|n||||c^Tailoring^110^1257406^f
5fyj|Silky Gown|c|sn||||c^Tailoring^110^1257407^f
5fyl|Flame Gown|c|n||||c^Tailoring^110^1257408^f
5fyn|Shadow Gown|c|n||||c^Tailoring^110^1257409^f
5fyp|Pearly Gown|c|n||||c^Tailoring^110^1257410^f
5fyv|Filigreed Pristine Circlet|c|n||||c^Tailoring^125^1257413^f
5fyx|Filigreed Silky Circlet|c|n||||c^Tailoring^125^1257414^f
5fyz|Filigreed Flame Circlet|c|n||||c^Tailoring^125^1257415^f
5fz1|Filigreed Shadow Circlet|c|sn||||c^Tailoring^125^1257416^f
5fz3|Filigreed Pearly Circlet|c|n||||c^Tailoring^125^1257417^f
5fz5|Filigreed Shining Circlet|c|sn||||c^Tailoring^125^1257418^f
5fz7|Pristine Leggings|c|n||||c^Tailoring^125^1257419^f
5fz9|Silky Leggings|c|n||||c^Tailoring^125^1257420^f
5fzb|Flame Leggings|c|n||||c^Tailoring^125^1257421^f
5fzd|Shadow Leggings|c|n||||c^Tailoring^125^1257422^f
5fzf|Pearly Leggings|c|n||||c^Tailoring^125^1257423^f
5fzj|Earthen Leggings|c|n||||c^Tailoring^140^1257425^f
5fzl|Gilded Slippers|c|n||||c^Tailoring^140^1257426^f
5fzn|Frothing Slippers|c|n||||c^Tailoring^140^1257427^f
5fzp|Fiery Slippers|c|n||||c^Tailoring^140^1257428^f
5fzr|Black Slippers|c|n||||c^Tailoring^140^1257429^f
5fzt|Golden Slippers|c|n||||c^Tailoring^140^1257430^f
5fzx|Earthen Silk Slippers|c|sn||||c^Tailoring^145^1257432^f
5fzz|Earthen Silk Hood|c|sn||||c^Tailoring^150^1257433^f
5g01|Earthen Silk Gloves|c|sn||||c^Tailoring^160^1257434^f
5g03|Earthen Silk Cuffs|c|n||||c^Tailoring^165^1257435^f
5g05|Gilded Handwraps|c|n||||c^Tailoring^165^1257436^f
5g07|Frothing Handwraps|c|n||||c^Tailoring^165^1257437^f
5g09|Fiery Handwraps|c|n||||c^Tailoring^165^1257438^f
5g0b|Black Handwraps|c|n||||c^Tailoring^165^1257439^f
5g0d|Golden Handwraps|c|n||||c^Tailoring^165^1257440^f
5g0h|Earthen Silk Shoulders|c|n||||c^Tailoring^170^1257442^f
5g0l|Gilded Cord|c|n||||c^Tailoring^190^1257444^f
5g0n|Frothing Cord|c|n||||c^Tailoring^190^1257445^f
5g0p|Fiery Cord|c|n||||c^Tailoring^190^1257446^f
5g0r|Black Cord|c|n||||c^Tailoring^190^1257447^f
5g0t|Golden Cord|c|n||||c^Tailoring^190^1257448^f
5g0x|Nethergeld Shoulders|c|n||||c^Tailoring^195^1257450^f
5g0z|Netherfroth Shoulders|c|n||||c^Tailoring^195^1257451^f
5g11|Netherflame Shoulders|c|n||||c^Tailoring^195^1257452^f
5g13|Netherpearl Shoulders|c|n||||c^Tailoring^195^1257453^f
5g15|Nethershine Shoulders|c|n||||c^Tailoring^195^1257454^f
5g19|Nethergeld Cuffs|c|n||||c^Tailoring^205^1257456^f
5g1b|Netherfroth Cuffs|c|n||||c^Tailoring^205^1257457^f
5g1d|Netherflame Cuffs|c|n||||c^Tailoring^205^1257458^f
5g1f|Netherpearl Cuffs|c|n||||c^Tailoring^205^1257459^f
5g1h|Nethershine Cuffs|c|n||||c^Tailoring^205^1257460^f
5g1l|Ghostweave Cord|c|n||||c^Tailoring^215^1257462^f
5g1n|Earthenweave Gloves|c|n||||c^Tailoring^215^1257463^f
5g1p|Earthenweave Cord|c|n||||c^Tailoring^215^1257464^f
5g1t|Gilded Waistcord|c|n||||c^Tailoring^215^1257466^f
5g1v|Frothing Waistcord|c|n||||c^Tailoring^215^1257467^f
5g1x|Fiery Waistcord|c|n||||c^Tailoring^215^1257468^f
5g1z|Black Waistcord|c|sn||||c^Tailoring^215^1257469^f
5g21|Golden Waistcord|c|n||||c^Tailoring^215^1257470^f
5g25|Earthenweave Boots|c|n||||c^Tailoring^225^1257472^f
5g27|Gilded Gloves|c|n||||c^Tailoring^235^1257473^f
5g29|Frothing Gloves|c|n||||c^Tailoring^235^1257474^f
5g2b|Fiery Gloves|c|n||||c^Tailoring^235^1257475^f
5g2d|Black Gloves|c|n||||c^Tailoring^235^1257476^f
5g2f|Golden Gloves|c|n||||c^Tailoring^235^1257477^f
5g2j|Gilded Sandals|c|n||||c^Tailoring^235^1257479^f
5g2l|Frothing Sandals|c|n||||c^Tailoring^235^1257480^f
5g2n|Fiery Sandals|c|n||||c^Tailoring^235^1257481^f
5g2p|Black Sandals|c|sn||||c^Tailoring^235^1257482^f
5g2r|Golden Sandals|c|n||||c^Tailoring^235^1257483^f
5g2v|Earthenweave Mantle|c|n||||c^Tailoring^240^1257485^f
5g2x|Earthenweave Vest|c|n||||c^Tailoring^250^1257486^f
5g2z|Runecloth Cuffs|c|sn||||c^Tailoring^250^1257487^f
5g31|Earthenweave Leggings|c|n||||c^Tailoring^245^1257488^f
5g33|Ghostweave Mantle|c|n||||c^Tailoring^250^1257489^f
5g35|Ghostweave Boots|c|n||||c^Tailoring^255^1257490^f
5g37|Earthenweave Cuffs|c|n||||c^Tailoring^255^1257491^f
5g3b|Ghostweave Hood|c|n||||c^Tailoring^260^1257493^f
5g3d|Earthenweave Crown|c|n||||c^Tailoring^260^1257494^f
5gl7|A'sharahm, the Roiling Tempest|u|n||||
5ihz|Highlands Defender's Shield|q|sn||||q^93318^WANTED: Vulgara the Insatiable^4^^s
5ii1|Thendal Ranger's Shoes|q|sn||||q^92473^Aggressive Encroachment^3^^s^2521^42.4^25.1^k
5ii7|Thendal Ranger's Belt|q|sn||||q^92473^Aggressive Encroachment^3^^s^2521^42.4^25.1^k
5ii8|Thendal Ranger's Gloves|q|sn||||q^92473^Aggressive Encroachment^3^^s^2521^42.4^25.1^k
5iig|Skychain Belt|q|sn||||q^92469^Return to Rorian^3^^s^2521^47.3^21.9^k
5iih|Worn Greatblade|u|n||||
5iii|Flowing Tunic|u|n||||
5iij|Ranger-Apprentice Cape|u|n||||
5iim|Plain Skirt|u|n||||
5iio|Vuldren Hide Bracers|q|sn||||q^92461^Harmony in Balance^1^^s
5iip|Fur-Lined Shoes|q|sn||||q^92461^Harmony in Balance^1^^s
5iiq|Novice's Quarterstaff|q|sn||||q^92470^Foul Matriarch^2^^s^2521^42.7^23.6^k
5iir|Scout Ranger's Dagger|q||h|2224||q^92470^Foul Matriarch^2^^s^2521^42.7^23.6^k
5ik0|Highlander Gloves|u|n||||
5ik1|Smooth Waistband|u|n||||
5ik2|Homestitched Robe|u|n||||
5ik3|Brass-Banded Bracers|q|sn||||q^92684^Ornery Ornery Galestriders^5^^s^2521^46.7^81.9^k
5ik6|Well-Worn Pants|q|sn||||q^92684^Ornery Ornery Galestriders^5^^s^2521^46.7^81.9^k
5ik7|Windblown Kilt|u|n||||
5ik8|Peacekeeper's Buckler|u|n||||
5ik9|Solid Copper Club|u|n||||
5ika|Valanaar Chain Gloves|u|n||||
5ikb|Skysilk Wristguards|u|n||||
5ikc|Farmer's Field Boots|q|sn||||q^92684^Ornery Ornery Galestriders^5^^s^2521^46.7^81.9^k
5ikd|Wind-Worn Boots|u|n||||
5ike|Elite Peacekeeper's Leggings|q|sn||||q^92640^Desperate Times^6^^s^2521^66.2^76.6^k
5ikf|Balanced Quarterstaff|q|sn||||q^92880^Return to Valanaar^6^^s^2521^69.6^67.1^k
5ikg|Skywatcher's Vestments|q|sn||||q^92640^Desperate Times^6^^s^2521^66.2^76.6^k
5ikh|Honed Greathammer|q|sn||||q^92880^Return to Valanaar^6^^s^2521^69.6^67.1^k
5iki|Quickblade's Dagger|q|sn||||q^92880^Return to Valanaar^6^^s^2521^69.6^67.1^k
5iza|Highlander's Chain Vest|u|n||||
5izb|Prideclaw Hide Armor|u|n||||
5j13|Hunter's Simple Cloak|q|sn||||q^93318^WANTED: Vulgara the Insatiable^4^^s
5jr6|Worn Greatsword|q|sn||||q^92470^Foul Matriarch^2^^s^2521^42.7^23.6^k
5kj6|Deep-Sea Waders|q|sn|h|||q^91610^Winter Frontier Fishery^45^h^s^1447^21.9^52.1^k
5kj7|Berdun's Trusty Rifle|u|n||||
5kj8|Feardred's Cleansed Amulet|q|sn||||q^86777^Quest 86777^48^^s^1447^63^21.5^k
5kqu|Rageroar's Best Club|q|sn||||q^86777^Quest 86777^48^^s^1447^63^21.5^k
5kqv|Adventurer's Lost Boots|q|sn||||q^86777^Quest 86777^48^^s^1447^63^21.5^k
5kqw|Mourner's Shroud|q|sn||||q^86813^Quest 86813^48^^s^1447^41.8^19.6^k
5kqx|Amice of Sorrow|q|sn||||q^86813^Quest 86813^48^^s^1447^41.8^19.6^k
5kqz|Timbermaw Prayer Beads|q|sn||||q^86813^Quest 86813^48^^s^1447^41.8^19.6^k
5kr0|Assassin's Dagger|q|sn||||q^91685^Ley of the Land^49^^s^1447^22.5^51.8^k
5kr6|Honor Guard's Plate|q|sn||||q^91685^Ley of the Land^49^^s^1447^22.5^51.8^k
5kr7|Barkwoven Belt|q|sn||||q^91685^Ley of the Land^49^^s^1447^22.5^51.8^k
5kr8|Scout's Dagger|pq|sn|h|||q^89037^Murloc Thieves^47^^s^1447^50.5^42.8^k~p^1^h^c
5kr9|Sentinel's Plate|q|sn||||q^89037^Murloc Thieves^47^^s^1447^50.5^42.8^k
5kra|Elunar Belt|q|sn||||q^89037^Murloc Thieves^47^^s^1447^50.5^42.8^k
5krb|Sacred Bangle|q|sn||||q^86814^Quest 86814^50^^s^1448^65.2^2.7^k
5krc|Cliff Walker's Cinch|q|sn||||q^86814^Quest 86814^50^^s^1448^65.2^2.7^k
5krd|Hippogryph Hide Boots|q|sn||||q^86814^Quest 86814^50^^s^1448^65.2^2.7^k
5kre|Darkblade|q|sn|h|||q^91548^Quest 91548^50^h^s^1454^48.4^45.8^k
5krn|Headdress of the Damned|q|sn|h|||q^91548^Quest 91548^50^h^s^1454^48.4^45.8^k
5kro|Belt of Shadows|q|sn|h|||q^91548^Quest 91548^50^h^s^1454^48.4^45.8^k
5krt|Highborne Memory Crystal|u|n||||
5krz|Staff of Archmage Selwyn|u|n||||
5ks0|Prelate's Orb|q|sn||||q^88813^The Head of the Serpent^50^^s
5ks1|Truesong's Hammer|q|sn||||q^88813^The Head of the Serpent^50^^s
5ks2|A Bigger Shield|q|sn||||q^91611^Deadliest Catch^51^h^s^1447^21.9^52.1^k~q^89015^Quest 89015^51^^s^1447^12.6^77.4^k
5ks3|Panic Hands|q|sn||||q^91611^Deadliest Catch^51^h^s^1447^21.9^52.1^k~q^89015^Quest 89015^51^^s^1447^12.6^77.4^k
5ks4|Bad Hat|q|sn||||q^91611^Deadliest Catch^51^h^s^1447^21.9^52.1^k~q^89015^Quest 89015^51^^s^1447^12.6^77.4^k
5ks5|Great Bear Claw|q|sn||||q^92069^Claws That Rend, Tusks that Gore^53^^s^1447^42.4^42.7^k
5ks6|Staff of Wild Beasts|q|sn||||q^92069^Claws That Rend, Tusks that Gore^53^^s^1447^42.4^42.7^k
5ks7|Wild Malleus|q|sn||||q^92069^Claws That Rend, Tusks that Gore^53^^s^1447^42.4^42.7^k
5ks8|Ouroboros Ring|u|n||||
5ks9|Eagle's Head Signet|u|n||||
5ksa|Malefactor's End|u|n||||
5ksb|Engraved Band|u|n||||
5mxp|Thendal Watcher's Vest|R|sn||||R^256028^The Lost One^0^s
5mxq|Scout Ranger's Tunic|Rp|sn|h|||R^256028^The Lost One^0^s~p^1^h^c
5mxr|Skyseer's Vest|R|sn||||R^256028^The Lost One^0^s
5mxz|Skyseer's Pants|R|sn||||R^259385^NPC 259385^0^s
5my0|Scout Ranger's Leggings|Rp|sn|h|||R^259385^NPC 259385^0^s~p^1^h^c
5my1|Thendal Watcher's Leggings|R|sn||||R^259385^NPC 259385^0^s
5n61|Windshaped Shield|q|sn||||q^93746^A Firm Response^4^^s^2521^59.1^79.7^k
5n62|Nightclaw Gloves|q|sn||||q^93165^Mercy Falls on Deaf Ears^8^^s
5n63|Shadowgale Pants|q|sn||||q^93165^Mercy Falls on Deaf Ears^8^^s
5n64|Cult Hunter's Boots|q|sn||||q^93165^Mercy Falls on Deaf Ears^8^^s
5n65|Freedom Walkers|q|sn||||q^93172^Free the Hollows^8^^s^2521^54^38.9^k
5n66|Sorrowsong Gloves|q|sn||||q^93172^Free the Hollows^8^^s^2521^54^38.9^k
5n67|Scuffed Cuffs|q|sn||||q^93172^Free the Hollows^8^^s^2521^54^38.9^k
5n68|Planting Shovel|q|sn||||q^92703^Deliver the News^5^^s^2521^47.5^78.5^k
5n69|Trusty Wrench|q|sn||||q^92703^Deliver the News^5^^s^2521^47.5^78.5^k
5n6a|Roofing Hammer|q|sn||||q^92703^Deliver the News^5^^s^2521^47.5^78.5^k
5n6p|Flutterfly Swatter|q|sn||||q^92683^Flutterfly Dust^5^^s^2521^46.7^81.9^k
5n6q|Tracker's Pants|q|sn||||q^92644^Unfortunate News^6^^s^2521^56^58.8^k
5n6s|Elder's Tunic|q|sn||||q^92644^Unfortunate News^6^^s^2521^56^58.8^k
5n6t|Peacekeeper's Mail|q|sn||||q^92644^Unfortunate News^6^^s^2521^56^58.8^k
5n6v|Hunter's Cord|q|sn||||q^92645^Breaking the Breaker^6^^s^2521^69.6^67.1^k
5n6w|Windsong Bangles|q|sn||||q^92645^Breaking the Breaker^6^^s^2521^69.6^67.1^k
5n6x|Breaker's Gauntlets|q|sn||||q^92645^Breaking the Breaker^6^^s^2521^69.6^67.1^k
5n6y|Defender's Bracers|q|sn||||q^93320^Tower Defense^6^^s^2521^66.2^76.6^k
5n6z|Windswept Slippers|q|sn||||q^93320^Tower Defense^6^^s^2521^66.2^76.6^k
5n70|Peacekeeper's Legguards|q|sn||||q^93320^Tower Defense^6^^s^2521^66.2^76.6^k
5n8p|Martyr's Armor|q|sn||||q^92834^Quest 92834^6^^s^2521^66.6^79.9^k
5n8q|Sash of Sorrow|q|sn||||q^92834^Quest 92834^6^^s^2521^66.6^79.9^k
5n8r|Cilice of Regret|q|sn||||q^92834^Quest 92834^6^^s^2521^66.6^79.9^k
5n8s|Bow of Hours|q|sn||||q^92840^Catching Wind^6^^s^2521^66.6^79.9^k
5n8t|Belt of Blades|q|sn||||q^93835^Quest 93835^7^^s^2521^65.2^50.4^k~q^92646^Confront Lorthuna^7^^s^2521^65.2^50.4^k
5n8u|Empyrean Shoes|q|sn||||q^93835^Quest 93835^7^^s^2521^65.2^50.4^k~q^92646^Confront Lorthuna^7^^s^2521^65.2^50.4^k
5n8v|Empyrean Greatsword|q|sn||||q^93835^Quest 93835^7^^s^2521^65.2^50.4^k~q^92646^Confront Lorthuna^7^^s^2521^65.2^50.4^k
5n8w|Exterminator's Vest|q|sn||||q^92463^The Cirrusfly Queen^2^^s^2521^43.4^24.8^k
5n8x|Gardening Pants|q|sn||||q^92463^The Cirrusfly Queen^2^^s^2521^43.4^24.8^k
5n8y|Watcher's Mail Chest|q|sn||||q^92463^The Cirrusfly Queen^2^^s^2521^43.4^24.8^k
5n92|Traveler's Wraps|q|sn||||q^92579^To Valanaar^6^^s^2521^45.6^45.5^k
5n95|Adventurer's Cloak|q|sn||||q^92579^To Valanaar^6^^s^2521^45.6^45.5^k
5n98|Hiking Boots|q|sn||||q^92579^To Valanaar^6^^s^2521^45.6^45.5^k
5n99|Bandit's Jerkin|q|sn||||q^92517^The Criminal Element^4^^s^2521^45.6^45.5^k
5n9a|Patchwork Leggings|q|sn||||q^92517^The Criminal Element^4^^s^2521^45.6^45.5^k
5n9b|Highlands Mail Legguards|q|sn||||q^92517^The Criminal Element^4^^s^2521^45.6^45.5^k
5n9c|Wolfhide Belt|q|sn||||q^92550^Havoc in the Highlands^5^^s
5n9d|Elegant Cuffs|q|sn||||q^92550^Havoc in the Highlands^5^^s
5n9e|Ex-Commander's Gauntlets|q|sn||||q^92550^Havoc in the Highlands^5^^s
5n9g|Dowsing Rod|q|sn||||q^94413^A Magical Affront^4^^s^2521^45^46.4^k
5n9i|Windbough Wand|q|sn||||q^93797^Boughs in the Wind^10^^s^2521^62.9^77.4^k
5n9j|Defender's Aegis|u|n||||
5n9k|Skulker's Shiv|u|n||||
5n9m|Winged Beast Staff|u|n||||
5nnj|Elunar Longstaff|R|sn||||R^250936^Den'dralass^0^s
5nnk|Windforged Shortblade|R|sn||||R^250936^Den'dralass^0^s
5nnl|Skyseeker's Greatstaff|R|sn||||R^250936^Den'dralass^0^s
5o39|Ancient Skyborne Blade|w|snU||||o^an object (ID 618822)^0^s
5q36|Semblance of Twilight|q|sn||||q^94975^A Token of Vengeance^38^^s^2548^33.4^38^k
5qax|Wolfsbane|q|sn||||q^95140^Old Fire-Eye^21^^s^1421^43.4^41^k~q^0^Forever Paladin quest chain (Danitha Morr)^15^^c
5r5w|Moonsilver Blade|q|sn|h|||q^95126^The Moonsilver Blade^20^h^s
5ry5|Elven Chain Wristguards|u|n||||
5ry6|Dwarven Plate|u|n||||
5ry7|Poacher Boots|u|n||||
5s44|Keen Skinning Knife|q|sn||||q^95508^Unwelcome Guests^14^^s^1413^42^11.4^k
5s45|Wildgore Greatsword|q|sn||||q^95508^Unwelcome Guests^14^^s^1413^42^11.4^k
5s4u|Walton's Second-Favorite Gun|q|sn||||q^95508^Unwelcome Guests^14^^s^1413^42^11.4^k
5sc0|Apprentice Wizard's Gown|q|sn|a|||q^176^WANTED: "Hogger"^6^a^s^1429^24.5^74.7^k
5sc1|Rusty Cutlass|u|sn||||
5sc2|Midshipman's Worn Boots|u|sn||||
5sc3|Garrison Cuffs|Q|sn|h|||q^5724^Returning the Lost Satchel^11^h^s
5sc4|Murloc-hide Gloves|q|sn|a|||q^982^Deep Ocean, Vast Sea^13^a^s
5sc5|Monastic Hammer|Q|sn|a|||q^214^Red Silk Bandanas^14^a^s
5sc6|Boots of the People's Militia|q|sn|a|||q^14^The People's Militia^12^a^s^1436^56.3^47.6^k
5sc7|Worn Miner's Waistcord|Q|sn|a|||q^168^Collecting Memories^14^a^s^1453^70.2^40.9^k
5sc8|Heat Resistant Mitts|Q|sn|h|||q^962^Serpentbloom^14^h^s^1456^23^21^k
5sc9|Safety Boots|Q|sn|h|||q^962^Serpentbloom^14^h^s^1456^23^21^k
5sca|Raptorcrest Bracers|q|sn|h|||q^6481^Earthen Arise^15^h^s^1442^47.2^64.1^k
5scb|Embroidered Leggings|q|sn|h|||q^898^Free From the Hold^15^h^s^1413^61.9^54.9^k
5scc|Miner's Workgloves|Q|sn|a|||q^167^Oh Brother...^15^a^s^1453^70.2^40.9^k
5scd|Miner's Workboots|Q|sn|a|||q^167^Oh Brother...^15^a^s^1453^70.2^40.9^k
5sce|Deerhide Pants|q|sn|a|||q^5321^The Sleeper Has Awakened^17^a^s^1439^44.4^76.4^k
5scf|Bravo's Armbands|Q|sn|a|||q^2040^Underground Assault^15^a^s^1453^62.7^34.3^k
5scg|Dreamer's Leggings|Q|sn|a|||q^2040^Underground Assault^15^a^s^1453^62.7^34.3^k
5sci|Hammerbone|Q|sn|h|||q^914^Leaders of the Fang^17^h^s^1456^75.8^31.2^k
5scj|Loch Walkers|q|sn|a|||q^256^WANTED: Chok'sul^17^a^s^1432^37.2^46.5^k
5sck|Gnollhide Pants|q|sn|h|||q^442^Assault on Fenris Isle^19^h^s
5scl|Staghide Armguards|Q|sn|a|||q^1275^Researching the Corruption^19^a^s^1439^38.4^43.1^k
5scm|Archaeologist's Gown|q|sn|a|||q^943^The Absent Minded Prospector^19^a^s^1437^10.8^60.4^k
5scn|Tanned Shoulderpads|Q|sn|h|||q^1098^Deathstalkers in Shadowfang^20^h^s
5sco|Bronzed Shoulderguards|Qd|sn||||q^1098^Deathstalkers in Shadowfang^20^h^s~d^33^Rethilgore^5.56^0^s
5scp|Silvered Gauntlets|Q|sn|a|||q^1199^Twilight Falls^20^a^s^1457^55.2^23.7^k
5scr|Ursine Hammer|Q|sn|a|||q^386^What Comes Around...^22^a^s^1433^21.3^46.7^k
5scs|Harpy Bangles|q|sn|h|||q^6283^Bloodfury Bloodline^21^h^s^1442^47.2^61.1^k
5sct|Town Clerk's Mittens|Q|sn|a|||q^377^Crime and Punishment^22^a^s^1431^72^47.8^k
5scu|Tattered Mittens|Q|sn|h|||q^1013^The Book of Ur^21^h^s^1458^53.9^54.5^k
5scv|Dark Ritual Leggings|Q|sn||||q^6561^Blackfathom Villainy^22^h^s~q^1200^Blackfathom Villainy^22^a^s
5scw|Cultist's Armguards|Q|sn||||q^6561^Blackfathom Villainy^22^h^s~q^1200^Blackfathom Villainy^22^a^s
5scx|Demonhide Bracers|q|sn|a|||q^249^Morganth^22^a^s^1433^79.2^46.7^k
5scy|Shadow Gauntlets|q|sn|a|||q^249^Morganth^22^a^s^1433^79.2^46.7^k
5scz|Reclaimer's Robes|q|sn|a|||q^1059^Reclaiming the Charred Vale^22^a^s^1442^37.1^8^k
5sd0|Magistrate's Pantaloons|Q|sn|a|||q^378^The Fury Runs Deep^22^a^s
5sd1|Smouldering Leggings|q|sn|h|||q^5088^Arikara^24^h^s^1456^70.2^30.9^k
5sd2|Runed Gauntlets|q|sn|h|||q^3514^Horde Presence^24^h^s
5sd3|Raptorclaw Shoulders|q|sn|a|||q^296^Ormer's Revenge^24^a^s^1437^38.1^51.1^k
5sd6|Technician's Bracers|Q|sn||||q^2904^A Fine Mess^25^^s
5sd7|Dreamer's Chestguard|q|sn|h|||q^6922^Baron Aquanis^25^h^s
5sd8|Darkshire Shoulderguards|q|sn|a|||q^253^Bride of the Embalmer^25^a^s^1431^71.9^46.5^k
5sd9|Operator's Gloves|Q|sn|a|||q^2928^Gyrodrillmatic Excavationators^25^a^s^1453^62.6^34.2^k
5sda|Ethereal Mantle|q|sn|h|||q^547^Humbert's Sword^26^h^s^1424^62.7^20.2^k
5sdb|Sentinel's Boots|Q|sn|a|||q^1142^Mortality Wanes^25^a^s
5sdc|Uthil's Cudgel|q|sn|a|||q^1012^Insane Druids^27^a^s^1440^85.3^44.7^k
5sdd|Mavoris's Warstaff|q|sn|a|||q^1012^Insane Druids^27^a^s^1440^85.3^44.7^k
5sde|Fury Ring|q|sn|a|||q^304^A Grim Task^29^a^s^1437^49.8^18.3^k
5sdf|Ladimore Heirloom Ring|q|sn|a|||q^231^A Daughter's Love^30^a^s^1431^74.3^46.5^k
5sdg|Swamp Ring|q|sn||||q^1203^Jarl Needs a Blade^30^^s^1445^55.4^26.3^k
5sdh|Ring of Ruin|q|sn|a|||q^98^The Legend of Stalvan^30^a^s^1431^73.5^46.8^k
5sdi|Cultist's Chestguard|Q|sn|h|||q^6521^An Unholy Alliance^31^h^s^1458^56.3^92.6^k
5sdj|Charged Leather Bracers|Q|sn||||q^2418^Power Stones^31^^s^1418^42.4^52.8^k
5sdk|Stromgarde Librarian Leggings|q|sn|a|||q^682^Stromgarde Badges^32^a^s^1417^45.8^47.5^k
5sdl|Stromgarde Operative Pants|q|sn|a|||q^682^Stromgarde Badges^32^a^s^1417^45.8^47.5^k
5sdn|Restorer's Fine Gloves|Q|sn|a|||q^704^Agmond's Fate^33^a^s^1432^65.8^65.6^k
5sdo|Excavator Gauntlets|Q|sn|a|||q^704^Agmond's Fate^33^a^s^1432^65.8^65.6^k
5sdt|Farseer's Forgotten Shield|q|sn||||q^5943^Gizelton Caravan^33^^s^1443^45.4^75.3^k
5sdu|Tower Boots|q|sn|a|||q^697^Quest 697^34^a^s^1417^46.6^47^k
5sdv|Wild Headdress|q|sn|a|||q^684^WANTED: Marez Cowl^34^a^s
5sdw|Stromgarde Bracers|q|sn|a|||q^684^WANTED: Marez Cowl^34^a^s
5sdx|Mindslicer|q|sn|h|||q^679^Call to Arms^35^h^s^1417^74.2^33.8^k
5sdy|Madman's Blade|q|sn|a|||q^202^Colonel Kurzen^35^a^s
5sdz|Dark Hearted Hammer|q|sn|a|||q^202^Colonel Kurzen^35^a^s
5se0|Alterac Assassin's Gloves|q|sn|a|||q^504^Crushridge Warmongers^35^a^s^1424^49.5^58.7^k
5se1|Stromgarde Cuffs|q|sn|h|||q^673^Foul Magics^35^h^s^1417^74.7^36.3^k
5se2|Doomcaller's Pants|Q|sn||||q^709^Solution to Doom^35^^s^1418^51.3^76.7^k
5se3|Fists of Impending Doom|Q|sn||||q^709^Solution to Doom^35^^s^1418^51.3^76.7^k
5se4|Tidal Bracers|q|sn|a|||q^611^The Curse of the Tides^35^a^s^1434^27.2^77.5^k
5se5|Undertow Legguards|q|sn|a|||q^611^The Curse of the Tides^35^a^s^1434^27.2^77.5^k
5se6|Guardian Staff|Q|sn|a|||q^2240^The Hidden Chamber^35^a^s
5se7|Witchdoctor's Dress|q|sn|h|||q^680^The Real Threat^35^h^s^1417^74^33.2^k
5se8|Arathi Armbands|q|sn|a|||q^685^WANTED: Otto and Falconcrest^35^a^s
5se9|Purified Ring|Q|sn||||q^3636^Bring the Light^39^a^s^1453^50.3^45.6^k~q^3341^Bring the End^37^h^s^1458^74^32.9^k
5sea|Ceremonial Gown|q|sn|h|||q^646^Quest 646^37^h^s
5seb|Blooded Pants|q|sn|h|||q^646^Quest 646^37^h^s
5sec|Master Hunter's Wand|q|sn||||q^208^Big Game Hunter^38^^s^1434^35.7^10.8^k
5sed|Master Hunter's Spellsword|q|sn||||q^208^Big Game Hunter^38^^s^1434^35.7^10.8^k
5see|Oversized Ogre's Mittens|q|sn|h|||q^1166^Overlord Mok'Morokk's Concern^38^h^s^1445^36.3^31.4^k
5sef|Thick Ogre's Belt|q|sn|h|||q^1166^Overlord Mok'Morokk's Concern^38^h^s^1445^36.3^31.4^k
5seg|Thane's Hammer|q|sn|a|||q^762^An Ambassador of Evil^39^a^s
5seh|Ironforge Agent's Gloves|q|sn|a|||q^762^An Ambassador of Evil^39^a^s
5sei|Beggar's Leggings|q|sn||||q^613^Cracking Maury's Foot^39^^s^1434^27.8^77.1^k
5sej|Seadog's Battered Cuffs|q|sn||||q^613^Cracking Maury's Foot^39^^s^1434^27.8^77.1^k
5sek|Blackwater Scimitar|q|sn||||q^608^The Bloodsail Buccaneers^40^^s^1434^27.1^77^k
5sel|Blackwater Cap|q|sn||||q^608^The Bloodsail Buccaneers^40^^s^1434^27.1^77^k
5sem|Black Whelp Boots|q|sn|h|||q^1172^Quest 1172^40^h^s^1445^37.1^33^k
5sen|Medal of Valor|Q|sn|a|||q^1139^The Lost Tablets of Will^40^a^s^1455^77.1^9.9^k
5seo|Rebel Breastplate|q|sn|a|||q^206^Quest 206^41^a^s^1434^37.9^3.6^k
5sep|Archer's Leggings|q|sn|a|||q^206^Quest 206^41^a^s^1434^37.9^3.6^k
5seq|Dank Shoulderpads|Q|sn||||q^2846^Tiara of the Deep^41^^s^1445^46^57.1^k
5ser|Magister Cowl|Q|sn||||q^2768^Divino-matic Rod^42^^s^1446^52.4^28.5^k
5ses|Freebooter's Armband|q|sn||||q^8551^The Captain's Chest^42^^s^1434^26.7^73.6^k
5set|Gnomish Floatation Device|q|sn||||q^836^Rescue OOX-09/HL!^43^^s^1425^49.4^37.8^k
5seu|Projectile Redirectors|q|sn||||q^648^Rescue OOX-17/TN!^43^^s^1446^60.2^64.7^k
5sev|Reloading Assist Armbands|q|sn||||q^648^Rescue OOX-17/TN!^43^^s^1446^60.2^64.7^k
5sew|Stonewalker's Slippers|q|sn|h|||q^3062^Dark Heart^45^h^s^1444^76.1^43.8^k
5sex|Protector's Armguards|q|sn|h|||q^3062^Dark Heart^45^h^s^1444^76.1^43.8^k
5sey|Vicious Throwing Stars|q|sn|h|||q^7850^Dark Vessels^46^h^s^1425^78.2^81.3^k
5sez|Bloodstained Longbow|q|sn|h|||q^7850^Dark Vessels^46^h^s^1425^78.2^81.3^k
5sf0|Bloodied Longmace|q|sn|h|||q^7850^Dark Vessels^46^h^s^1425^78.2^81.3^k
5sf1|Smotts' Pinky Ring|q|sn||||q^8554^Facing Negolash^45^^s^1434^26.7^73.7^k
5sf2|First Mate's Armguards|q|sn||||q^8554^Facing Negolash^45^^s^1434^26.7^73.7^k
5sf3|Forest Troll Leggings|q|sn|h|||q^7847^Return to Primal Torntusk^46^h^s^1425^59.6^77.9^k
5sf4|Gryphon Rider's Crop|q|sn|a|||q^2994^Saving Sharpbeak^46^a^s^1425^9.8^44.5^k
5sf5|Singed Cloth Robe|q|sn||||q^7701^WANTED: Overseer Maltorius^45^^s^1427^37.6^26.7^k
5sf6|Dragonscale Pants|q|sn||||q^3463^Set Them Ablaze!^47^^s^1427^39.1^39.1^k
5sf7|Leggings of Freedom and Sorrow|Q|sn||||q^1446^Jammal'an the Prophet^48^^s^1425^33.7^75.2^k
5sf9|Shapeshifter's Helm|Q|sn||||q^3528^The God Hakkar^48^^s^1446^66.9^22.4^k
5sfa|Cindercloth Gown|Q|sn|a|||q^4242^Abandoned Hope^49^a^s
5sfb|Dark Iron Signet|Q|sn|h|||q^7201^The Last Element^49^h^s^1418^3^47.7^k
5sfc|Boots of Requite|Qd|sn||||q^4201^The Love Potion^50^^s~d^230^Golem Lord Argelmach^10^0^s
5sfd|Private Rocknot's Spare Bracers|Qp|sn|a|||q^4201^The Love Potion^50^^s~p^1^a^c
5sfe|Yesterday's Pants|q|sn||||q^4491^A Little Help From My Friends^50^^s^1449^51.9^49.9^k
5sff|Ragnar's Favorite Hat|Q|sn||||q^4134^Lost Thunderbrew Recipe^50^h^s^1418^3^47.7^k~q^4126^Hurley Blackbreath^50^a^s^1426^46.8^52.4^k
5sfg|Warpwood Bracers|Q|sn||||q^7489^Lethtendris's Web^54^h^s^1444^76.1^43.8^k~q^7488^Lethtendris's Web^54^a^s^1444^30.4^46.1^k
5sfh|Satyrhide Armbands|Q|sn||||q^7489^Lethtendris's Web^54^h^s^1444^76.1^43.8^k~q^7488^Lethtendris's Web^54^a^s^1444^30.4^46.1^k
5sfi|Conqueror's Pendant|Q|sn|h|||q^4132^Operation: Death to Angerforge^53^h^s^1418^5.8^47.5^k
5sfj|Incanter's Pantaloons|Q|sn||||q^7441^Pusillin and the Elder Azj'Tordin^54^^s^1444^76.9^37.3^k
5si9|Jewel of the Guard Captain|q||h|270276||q^7862^Job Opening: Guard Captain of Revantusk Village^46^h^s^1425^79^79^k
5sib|Ephemeral Choker|d|sn||||d^3065^Faldrim Anvilmar^32.14^0^s
5sic|Golemheart Stave|d|sn||||d^3065^Plunder^32^0^s
5sid|Treads of the Protector Golem|d|sn||||d^3065^Plunder^24^0^s
5sie|Kindlegem Girdle|d|sn||||d^3065^Infurnus^46.15^0^s
5sif|Flamefist Grips|d|sn||||d^3065^Infurnus^15.38^0^s
5sj4|Durgen's Crescent Axe|d|sn||||d^3065^Durgen Dirgehammer^20.83^0^s
5sj8|Direhammer Leggings|d|sn||||d^3065^Durgen Dirgehammer^29.17^0^s
5sj9|Robes of the Disgraced Thane|d|sn||||d^3065^Durgen Dirgehammer^50^0^s
5sji|Scale of the Tidebender|u|n||||
5sjn|Cleansed Vilebranch Medallion|q|sn|a|19120||q^2994^Saving Sharpbeak^46^a^s^1425^9.8^44.5^k
5sjo|Cleansed Vilebranch Icon|q|sn|a|270225||q^2994^Saving Sharpbeak^46^a^s^1425^9.8^44.5^k
5t6f|Fang of Magmatus|d|sn||||d^3065^Infurnus^38.46^0^s
5t6g|Aetherwisp Bracers|d|sn||||d^3065^Faldrim Anvilmar^32.14^0^s
5t6h|Spiritwraith Drape|d|sn||||d^3065^Faldrim Anvilmar^35.71^0^s
5t6i|Golemguard Chest|d|sn||||d^3065^Plunder^44^0^s
5t9d|Atrophic Girdle|dw|sn||||d^2999^Witherfang^20.69^0^s~m^250483^Witherfang^0^s
5t9e|Witherbite Bracers|dw|sn||||d^2999^Witherfang^44.83^0^s~m^250483^Witherfang^0^s
5t9f|Segmented Spider Leg|dw|sn||||d^2999^Witherfang^31.03^0^s~m^250483^Witherfang^0^s
5t9g|Meathook Slicer|d|sn||||d^2999^The Butcher^32.26^0^s
5t9h|Abomination Bones|d|sn||||d^2999^The Butcher^16.13^0^s
5t9i|Leftover Abomination Skin|d|sn||||d^2999^The Butcher^51.61^0^s
5t9j|Rotmender's Leggings|dw|sn||||d^2999^The Abandoned^41.38^0^s~m^250631^The Abandoned^0^s
5t9k|Grip of Fear|dw|sn||||d^2999^The Abandoned^24.14^0^s~m^250631^The Abandoned^0^s
5t9l|Bonerust Leggings|dw|sn||||d^2999^Bjork^39.29^0^s~m^256097^Bjork^0^s
5t9m|Tuskwrap Belt|dw|sn||||d^2999^Bjork^32.14^0^s~m^256097^Bjork^0^s
5t9n|Vilewalkers|dw|sn||||d^2999^Viktor the Vile^14.81^0^s~m^256035^Viktor the Vile^0^s
5t9o|Bloodied Chestwraps|dw|sn||||d^2999^Viktor the Vile^37.04^0^s~m^256035^Viktor the Vile^0^s
5t9p|Mirror of Rath'mael|dw|sn||||d^2999^Rath'mael^30.3^0^s~m^250657^Rath'mael^0^s
5t9q|Rotmender's Treads|dw|sn||||d^2999^Rath'mael^39.39^0^s~m^250657^Rath'mael^0^s
5t9r|Coldspire Staff|dw|sn||||d^2999^Rath'mael^30.3^0^s~m^250657^Rath'mael^0^s
5t9s|Scepter of the Abandoned|dw|sn||||d^2999^The Abandoned^34.48^0^s~m^250631^The Abandoned^0^s
5t9u|Vileblood Scimitar|dw|sn||||d^2999^Viktor the Vile^48.15^0^s~m^256035^Viktor the Vile^0^s
5tm3|Thendal Apprentice's Boots|u|n||||
5tm5|Thendal Novice's Boots|u|n||||
5tm8|Hornbeam Heft|Q|sn|a|||q^95646^Horrors in the Highland^26^a^s^1437^56.3^40.4^k
5tm9|Thendal Survivalist's Boots|u|n||||
5tmb|Ironwood Destroyer|Q|sn|a|||q^95646^Horrors in the Highland^26^a^s^1437^56.3^40.4^k
5tme|Curl of Life|Q|sn|a|||q^95646^Horrors in the Highland^26^a^s^1437^56.3^40.4^k
5tno|Explorer's League Dustcover|Q|sn|a|||q^98824^Prehistoric Prism^26^a^s^1437^38.8^52.3^k
5tnq|Linken's Boots of Iron|w|sn||||m^260202^NPC 260202^0^s~m^263886^NPC 263886^0^s
5tnr|Furs of the Earthen Ring|Q|sn|h|||q^98823^Earthen Echo^26^h^s^1456^70.9^33.9^k
5tns|Crocolisk Skin Gaiter|u|nU||||
5tnw|Shen'dorei Magister's Cloak|u|nU||||
5to4|Dirt-Heavy Bracers|Q|sn|h|||q^95682^Open the Maw^26^h^s^1437^51.4^59.3^k
5toc|Knife-Polishing Rag|Q|sn|h|||q^95682^Open the Maw^26^h^s^1437^51.4^59.3^k
5tp2|Heavehammer|Q|sn||||q^98824^Prehistoric Prism^26^a^s^1437^38.8^52.3^k~q^98823^Earthen Echo^26^h^s^1456^70.9^33.9^k
5tp3|Healer's Staff|Q|sn||||q^98824^Prehistoric Prism^26^a^s^1437^38.8^52.3^k~q^98823^Earthen Echo^26^h^s^1456^70.9^33.9^k
5tp4|Songblade Stabilizer|Q|sn|a|||q^95795^Fallen in the Fen^26^a^s
5tp5|Daewyn's Girdle|Q|sn|a|||q^95795^Fallen in the Fen^26^a^s
5tpu|Centaur Spear|q|sn||||q^93045^Quest 93045^35^^s^1443^36.3^79.3^k
5tpv|Wanderer's Broadsword|q|sn||||q^93045^Quest 93045^35^^s^1443^36.3^79.3^k
5tpw|Blade of the Magram Clan|q|sn||||q^92873^Proof of Concept^36^^s^2652^35.8^12.9^k
5tpx|Staff of Revelations|q|sn||||q^92873^Proof of Concept^36^^s^2652^35.8^12.9^k
5tpy|Desperate Barrier|q|sn||||q^92873^Proof of Concept^36^^s^2652^35.8^12.9^k
5tpz|Desert Crawler's Claw|q|sn||||q^93045^Quest 93045^35^^s^1443^36.3^79.3^k
5tq0|Scavenged Magram Armament|q|sn||||q^93196^Khan Jehn^37^^s^2652^35.7^12.8^k
5tq1|Abandoned Ferocity|q|sn||||q^93128^Quest 93128^37^^s^2652^21.1^22.8^k
5tq2|Bludgeon of Betrayed Virtues|q|sn||||q^93128^Quest 93128^37^^s^2652^21.1^22.8^k
5tq3|Greatstaff of the Necrokhans|q|sn||||q^93196^Khan Jehn^37^^s^2652^35.7^12.8^k
5tq4|Soulsplatter Mace|q|sn||||q^93196^Khan Jehn^37^^s^2652^35.7^12.8^k
5tq5|Thrice-Damned Effigy|q|sn||||q^93128^Quest 93128^37^^s^2652^21.1^22.8^k
5tq6|Survivor's Amulet|u|n||||
5tq7|Weathered Necklace|u|n||||
5tq8|Scavenger's Ring|u|n||||
5tq9|Desolate Band|u|n||||
5tqa|Corpsefeeder's Shedding|q|sn||||q^93574^Corpsefeeder's Carapace^40^^s
5tqb|Clacking Carapace Spaulders|q|sn||||q^93574^Corpsefeeder's Carapace^40^^s
5tqc|Discarded Circlet|q|sn||||q^93574^Corpsefeeder's Carapace^40^^s
5tsv|Enriched Seal|ev|sn|a|272061|LSealofBattle|V^263569^69357^a^s~r^2799^4^Theramore Expeditionary Force^f
5tsw|Volunteer's Lucky Seal|ev|sn|a|272062|LSealofBattle|V^263569^23423^a^s~r^2799^4^Theramore Expeditionary Force^f
5tsx|Enriched Seal|ev|sn|a|272059|LSealofBattle|V^263569^23507^a^s~r^2799^4^Theramore Expeditionary Force^f
5tsy|Volunteer's Lucky Seal|ev|sn|a|272060|LSealofBattle|V^263569^70106^a^s~r^2799^4^Theramore Expeditionary Force^f
5tsz|Expeditionary's Cape|ev|sn|a|272063||V^263569^90114^a^s~r^2799^5^Theramore Expeditionary Force^f
5tt0|Theramore Signet|ev|snU|a|272064||V^263569^120578^a^s~r^2799^5^Theramore Expeditionary Force^f
5tt1|Theramore Signet|ev|snU|a|272065||V^263569^64098^a^s~r^2799^5^Theramore Expeditionary Force^f
5tt2|Theramore Signet|ev|snU|a|272066||V^263569^31813^a^s~r^2799^5^Theramore Expeditionary Force^f
5tt3|Theramore Signet|e|nU|a|272067||r^2799^5^Theramore Expeditionary Force^f
5tt5|Militant's Band|ev|snU|a|272068||V^263569^111169^a^s~r^2799^5^Theramore Expeditionary Force^f
5tt6|Militant's Band|ev|snU|a|272069||V^263569^65332^a^s~r^2799^5^Theramore Expeditionary Force^f
5tt7|Militant's Band|ev|snU|a|272070||V^263569^32426^a^s~r^2799^5^Theramore Expeditionary Force^f
5tt8|Militant's Band|e|nU|a|272071||r^2799^5^Theramore Expeditionary Force^f
5tt9|Seal of the Expedition|ev|sn|a|272072||V^263569^112862^a^s~r^2799^5^Theramore Expeditionary Force^f
5tta|Seal of the Expedition|ev|sn|a|272073||V^263569^66323^a^s~r^2799^5^Theramore Expeditionary Force^f
5ttb|Seal of the Expedition|ev|sn|a|272074||V^263569^33800^a^s~r^2799^5^Theramore Expeditionary Force^f
5ttc|Seal of the Expedition|e|n|a|272075||r^2799^5^Theramore Expeditionary Force^f
5ttd|Expeditionary's Cape|ev|sn|a|272076||V^263569^51644^a^s~r^2799^5^Theramore Expeditionary Force^f
5tte|Expeditionary's Cape|ev|sn|a|272077||V^263569^25625^a^s~r^2799^5^Theramore Expeditionary Force^f
5ttf|Expeditionary's Cape|e|n|a|272078||r^2799^5^Theramore Expeditionary Force^f
5ttg|Rebels' Rugged Reaper|ev|sn|a|272079||V^263569^371479^a^s~r^2799^6^Theramore Expeditionary Force^f
5tth|Rebels' Rugged Reaper|ev|sn|a|272080||V^263569^218257^a^s~r^2799^6^Theramore Expeditionary Force^f
5tti|Rebels' Rugged Reaper|ev|sn|a|272081||V^263569^108301^a^s~r^2799^6^Theramore Expeditionary Force^f
5ttj|Rebels' Rugged Reaper|e|n|a|272082||r^2799^6^Theramore Expeditionary Force^f
5ttk|Clever Expeditionary's Spellblade|ev|sn|a|272083||V^263569^301416^a^s~r^2799^6^Theramore Expeditionary Force^f
5ttl|Clever Expeditionary's Spellblade|ev|sn|a|272084||V^263569^160210^a^s~r^2799^6^Theramore Expeditionary Force^f
5ttm|Clever Expeditionary's Spellblade|ev|sn|a|272085||V^263569^79523^a^s~r^2799^6^Theramore Expeditionary Force^f
5ttn|Clever Expeditionary's Spellblade|e|n|a|272086||r^2799^6^Theramore Expeditionary Force^f
5tto|Insurgent's Manifesto|ev|sn|a|272087||V^263569^110731^a^s~r^2799^6^Theramore Expeditionary Force^f
5ttp|Insurgent's Manifesto|ev|sn|a|272088||V^263569^65076^a^s~r^2799^6^Theramore Expeditionary Force^f
5ttq|Insurgent's Manifesto|ev|sn|a|272089||V^263569^32300^a^s~r^2799^6^Theramore Expeditionary Force^f
5ttr|Insurgent's Manifesto|e|n|a|272090||r^2799^6^Theramore Expeditionary Force^f
5tts|Guerrilla's Jagged Mace|ev|sn|a|||V^263569^288690^a^s~r^2799^6^Theramore Expeditionary Force^f
5ttt|Guerrilla's Jagged Mace|ev|sn|a|272092||V^263569^169633^a^s~r^2799^6^Theramore Expeditionary Force^f
5ttu|Guerrilla's Jagged Mace|ev|sn|a|272093||V^263569^84182^a^s~r^2799^6^Theramore Expeditionary Force^f
5ttv|Guerrilla's Jagged Mace|e|n|a|272094||r^2799^6^Theramore Expeditionary Force^f
5ttw|Theramore Gauntlets|ev|sn|a|272095||V^263569^151569^a^s~r^2799^7^Theramore Expeditionary Force^f
5ttx|Theramore Gauntlets|ev|sn|a|272096||V^263569^90762^a^s~r^2799^7^Theramore Expeditionary Force^f
5tu1|Theramore Handwraps|ev|sn|a|272097||V^263569^87667^a^s~r^2799^7^Theramore Expeditionary Force^f
5tu2|Theramore Handwraps|ev|sn|a|272098||V^263569^52499^a^s~r^2799^7^Theramore Expeditionary Force^f
5tu4|Theramore Gloves|ev|sn|a|272099||V^263569^111634^a^s~r^2799^7^Theramore Expeditionary Force^f
5tu5|Theramore Gloves|ev|sn|a|272100||V^263569^60478^a^s~r^2799^7^Theramore Expeditionary Force^f
5tu6|Theramore Handguards|ev|sn|a|272101||V^263569^121128^a^s~r^2799^7^Theramore Expeditionary Force^f
5tu7|Theramore Handguards|ev|sn|a|272102||V^263569^74566^a^s~r^2799^7^Theramore Expeditionary Force^f
5tu9|Theramore Shoulderpads|ev|sn|a|272103||V^263569^125889^a^s~r^2799^7^Theramore Expeditionary Force^f
5tua|Theramore Shoulders|ev|sn|a|272104||V^263569^158370^a^s~r^2799^7^Theramore Expeditionary Force^f
5tub|Theramore Pauldrons|ev|sn|a|272105||V^263569^158959^a^s~r^2799^7^Theramore Expeditionary Force^f
5tuc|Theramore Epaulets|ev|sn|a|272106||V^263569^191778^a^s~r^2799^7^Theramore Expeditionary Force^f
5tud|Theramore Mantle|ev|sn|a|272107||V^263569^223147^a^s~r^2799^7^Theramore Expeditionary Force^f
5tuf|Theramore Spaulders|ev|sn|a|272108||V^263569^224766^a^s~r^2799^7^Theramore Expeditionary Force^f
5tx7|Darkspear Voodoo Seal|ev||h|271905|LSealofBattle|V^263570^23584^h^s
5tx8|Relentless Raider's Seal|ev||h|271906|LSealofBattle|V^263570^70335^h^s
5tx9|Darkspear Voodoo Seal|ev||h|271903|LSealofBattle|V^263570^70578^h^s
5txa|Relentless Raider's Seal|ev||h|271904|LSealofBattle|V^263570^21562^h^s
5txb|Darkspear Raider's Cloak|ev||h|271907||V^263570^84689^h^s
5txc|Insurgent's Band|ev|U|h|271908||V^263570^113345^h^s
5txd|Insurgent's Band|ev|U|h|271909||V^263570^66606^h^s
5txe|Insurgent's Band|ev|U|h|271910||V^263570^33057^h^s
5txf|Insurgent's Band|e|U|h|271911||r^2798^5^Darkspear Raiders^f
5txg|Darkspear Signet|ev|U|h|271913||V^263570^115038^h^s
5txh|Darkspear Signet|ev|U|h|271914||V^263570^67598^h^s
5txi|Darkspear Signet|ev|U|h|271915||V^263570^33547^h^s
5txj|Darkspear Signet|e|U|h|271916||r^2798^5^Darkspear Raiders^f
5txk|Darkspear Warding Pendant|ev||h|271917||V^263570^116720^h^s
5txl|Darkspear Warding Pendant|ev||h|271918||V^263570^68589^h^s
5txm|Darkspear Warding Pendant|ev||h|271919||V^263570^34037^h^s
5txn|Darkspear Warding Pendant|e||h|271920||r^2798^5^Darkspear Raiders^f
5txo|Darkspear Raider's Cloak|ev||h|271921||V^263570^51998^h^s
5txp|Darkspear Raider's Cloak|ev||h|271922||V^263570^25803^h^s
5txq|Darkspear Raider's Cloak|e||h|271923||r^2798^5^Darkspear Raiders^f
5txr|Darkspear Raider's Reaper|ev||h|271924||V^263570^347547^h^s
5txs|Darkspear Raider's Reaper|ev||h|271925||V^263570^204245^h^s
5txt|Darkspear Raider's Reaper|ev||h|271926||V^263570^101373^h^s
5txu|Darkspear Raider's Reaper|e||h|271927||r^2798^6^Darkspear Raiders^f
5txv|Darkspear Insurgent's Spellblade|ev||h|271928||V^263570^282269^h^s
5txw|Darkspear Insurgent's Spellblade|ev||h|271929||V^263570^165874^h^s
5txx|Darkspear Insurgent's Spellblade|ev||h|271930||V^263570^82323^h^s
5txy|Darkspear Insurgent's Spellblade|e||h|271931||r^2798^6^Darkspear Raiders^f
5txz|Tome of the Darkspear Prophecy|ev||h|271932||V^263570^114589^h^s
5ty0|Tome of the Darkspear Prophecy|ev||h|271933||V^263570^67341^h^s
5ty1|Tome of the Darkspear Prophecy|ev||h|271934||V^263570^33420^h^s
5ty2|Tome of the Darkspear Prophecy|e||h|271935||r^2798^6^Darkspear Raiders^f
5ty3|Darkspear Skirmisher's Bludgeon|ev|sn|h|||V^263570^290705^h^s~r^2798^6^Darkspear Raiders^f
5ty4|Darkspear Skirmisher's Bludgeon|ev||h|271937||V^263570^170830^h^s
5ty5|Darkspear Skirmisher's Bludgeon|ev||h|271938||V^263570^84774^h^s
5ty6|Darkspear Skirmisher's Bludgeon|e||h|271939||r^2798^6^Darkspear Raiders^f
5ty7|Raider Gauntlets|ev||h|271940||V^263570^141647^h^s
5ty8|Raider Gauntlets|ev||h|271941||V^263570^84851^h^s
5ty9|Raider Handwraps|ev||h|271945||V^263570^81107^h^s
5tya|Raider Handwraps|ev||h|271946||V^263570^48584^h^s
5tyb|Raider Gloves|ev||h|271948||V^263570^102974^h^s
5tyc|Raider Gloves|ev||h|271949||V^263570^61681^h^s
5tyd|Raider Handguards|ev||h|271950||V^263570^123528^h^s
5tye|Raider Handguards|ev||h|271951||V^263570^73983^h^s
5tyf|Darkspear Shoulderpads|ev||h|271953||V^263570^124455^h^s
5tyg|Darkspear Shoulders|ev||h|271954||V^263570^156572^h^s
5tyh|Darkspear Pauldrons|ev||h|271955||V^263570^157161^h^s
5tyi|Darkspear Epaulets|ev||h|271956||V^263570^189616^h^s
5tyj|Darkspear Mantle|ev||h|271957||V^263570^220641^h^s
5tyk|Darkspear Spaulders|ev||h|271959||V^263570^221462^h^s
5u0j|Greatsword of Great Pasts|q|sn||||q^96060^Tempered Expectations^37^^s
5u0k|Spectral Magister's Commission|q|sn||||q^96060^Tempered Expectations^37^^s
5u0l|Phantasmal Shiv|q|sn||||q^96060^Tempered Expectations^37^^s
5u0o|Amulet of Vengeance|u|n||||
5u0p|Amulet of Forgiveness|u|n||||
5u0q|Overgrown Cuffs|Q|sn||||q^93404^Rot and Regret^44^^s^2652^69.5^71.9^k
5u0r|Thornplated Cord|Q|sn||||q^93404^Rot and Regret^44^^s^2652^69.5^71.9^k
5u6h|Magician's Cord|v|sn||||V^227853^0^^s
5u6i|Penitent's Cinch|v|sn||||V^227853^0^^s
5u6j|Assassin's Waistguard|v|sn||||V^227853^0^^s
5u6k|Shifter's Belt|v|sn||||V^227853^0^^s
5u6l|Ranger's Belt|v|sn||||V^227853^0^^s
5u6m|Caretaker's Cord|v|sn||||V^227853^0^^s
5u6n|Stormseeker's Girdle|v|sn||||V^227853^0^^s
5u6p|Elunite Cord|v|sn||||V^227853^0^^s
5u6q|Prophet's Waistcord|v|sn||||V^227853^0^^s
5u6r|Valiant's Waistguard|v|sn||||V^227853^0^^s
5u6s|Vindicator's Belt|v|sn||||V^227853^0^^s
5u6t|Redeemer's Waistcord|v|sn||||V^227853^0^^s
5u6u|Channeler's Ring|v|snU||||V^227853^0^^s
5u6v|Blessed Band of Light|v|snU||||V^227853^0^^s
5u6w|Cutthroat's Signet|v|snU||||V^227853^0^^s
5u6x|Ring of Awareness|v|snU||||V^227853^0^^s
5u6y|Windseeker's Belt|v|sn||||V^227853^0^^s
5u6z|Arcanoweave Cloak|v|sn||||V^227853^0^^s
5u71|Drape of Recovery|v|sn||||V^227853^0^^s
5u72|Howler's Furs|v|sn||||V^227853^0^^s
5u73|Stalwart Cloak|v|sn||||V^227853^0^^s
5u7p|Adaptive Combat Assistant|v|sn|||LUndermineTrinket|V^227853^0^^s
5u7q|Weakness Analyzer|v|sn|||LUndermineTrinket|V^227853^0^^s
5u7r|Serenity Field|v|sn|||LUndermineTrinket|V^227853^0^^s
5u7s|Defender's Grip Stabilizer|v|sn|||LUndermineTrinket|V^227853^0^^s
5u83|Sergeant's Cloak|p|nU||||p^3^^c
5u84|Premier High Warlord's Blade|pv||h|272693||V^14581^0^^s
5u85|Premier Magus Footwraps|v|sn||||V^12792^0^^s
5u86|Premier Magus Cuffs|v|sn||||V^12792^0^^s
5u87|Premier Magus Gloves|v|sn||||V^12792^0^^s
5u88|Premier Magus Belt|v|sn||||V^12792^0^^s
5u89|Premier Magus Hood|v|sn||||V^12792^0^^s
5u8a|Premier Magus Pants|v|sn||||V^12792^0^^s
5u8b|Premier Magus Robes|v|sn||||V^12792^0^^s
5u8d|Premier Kodohide Armguards|u|n||||
5u8e|Premier Dragonhide Boots|u|n||||
5u8f|Premier Dragonhide Waistband|u|n||||
5u8g|Premier Kodohide Gauntlets|u|n||||
5u8h|Premier Shadowhide Armguards|v|sn||||V^12792^0^^s
5u8j|Premier Shadowhide Vices|v|sn||||V^12792^0^^s
5u8k|Premier Shadowhide Girdle|v|sn||||V^12792^0^^s
5u8l|Premier Dragonhide Spaulders|u|n||||
5u8m|Premier Dragonhide Trousers|u|n||||
5u8n|Premier Dragonhide Helm|u|n||||
5u8o|Premier Dragonhide Breastplate|u|n||||
5u8p|Premier Shadowhide Hauberk|v|sn||||V^12792^0^^s
5u8q|Premier Shadowhide Headguard|v|sn||||V^12792^0^^s
5u8r|Premier Shadowhide Mantle|v|sn||||V^12792^0^^s
5u8s|Premier Shadowhide Leggings|v|sn||||V^12792^0^^s
5u8t|Premier Mortarplate Boots|v|sn||||V^12792^0^^s
5u8u|Premier Mortarplate Gloves|v|sn||||V^12792^0^^s
5u8v|Premier Mortarplate Armor|v|sn||||V^12792^0^^s
5u8w|Premier Mortarplate Headguard|v|sn||||V^12792^0^^s
5u8x|Premier Mortarplate Legguards|v|sn||||V^12792^0^^s
5u8z|Premier Chain Bracers|v|sn||||V^12792^0^^s
5u90|Premier Mail Walkers|u|n||||
5u91|Premier Linked Grips|u|n||||
5u92|Premier Mail Helm|u|n||||
5u93|Premier Mail Chestpiece|u|n||||
5u94|Premier Linked Leggings|u|n||||
5u95|Premier Linked Shoulders|u|n||||
5u96|Premier Chain Breastplate|v|sn||||V^12792^0^^s
5u97|Premier Chain Headguard|v|sn||||V^12792^0^^s
5u98|Premier Chain Leggings|v|sn||||V^12792^0^^s
5u9a|Premier Chain Girdle|v|sn||||V^12792^0^^s
5u9b|Premier Chain Gauntlets|v|sn||||V^12792^0^^s
5u9c|Premier Chain Boots|v|sn||||V^12792^0^^s
5u9d|Premier Linked Wristguards|u|n||||
5u9e|Premier Warlord's Magus Cowl|p||h|272750||p^13^h^c
5u9f|Premier General's Magus Trousers|p||h|272751||p^12^h^c
5u9g|Premier Warlord's Magus Raiment|p||h|272752||p^13^h^c
5u9h|Premier General's Magus Amice|p||h|272753||p^12^h^c
5u9i|Premier Legionnaire's Magus Sash|p||h|272748||p^8^h^c
5u9j|Premier Legionnaire's Magus Cuffs|p||h|272747||p^8^h^c
5u9k|Premier Centurion's Magus Boots|p||h|272746||p^9^h^c
5u9m|Premier Warlord's Mortarplate Armor|p||h|272786||p^13^h^c
5u9n|Premier Warlord's Mortarplate Headpiece|p||h|272787||p^13^h^c
5u9o|Premier General's Mortarplate Leggings|p||h|272788||p^12^h^c
5u9p|Premier General's Mortarplate Shoulders|p||h|272789||p^12^h^c
5u9q|Premier Centurion's Mortarplate Boots|p||h|272792||p^9^h^c
5u9r|Premier Legionnaire's Mortarplate Armguards|p||h|272790||p^8^h^c
5u9s|Premier Legionnaire's Mortarplate Girdle|p||h|272791||p^8^h^c
5u9t|Premier Champion's Mortarplate Gauntlets|p||h|272793||p^10^h^c
5u9u|Premier Warlord's Dragonhide Hauberk|p||h|272761||p^13^h^c
5u9v|Premier Warlord's Dragonhide Helmet|p||h|272760||p^13^h^c
5u9w|Premier General's Dragonhide Epaulets|p||h|272758||p^12^h^c
5u9x|Premier General's Dragonhide Leggings|p||h|272759||p^12^h^c
5u9y|Premier Legionnaire's Dragonhide Bracers|p||h|272754||p^8^h^c
5u9z|Premier Centurion's Dragonhide Boots|p||h|272768||p^9^h^c
5ua0|Premier Champion's Dragonhide Gloves|p||h|272757||p^10^h^c
5ua1|Premier Legionnaire's Dragonhide Belt|p||h|272756||p^8^h^c
5ua2|Premier Legionnaire's Shadowhide Girdle|p||h|272767||p^8^h^c
5ua3|Premier Centurion's Shadowhide Treads|p||h|272755||p^9^h^c
5ua4|Premier Legionnaire's Shadowhide Armsplints|p||h|272769||p^8^h^c
5ua5|Premier Champion's Shadowhide Mitts|p||h|272763||p^10^h^c
5ua6|Premier Warlord's Shadowhide Helm|p||h|272764||p^13^h^c
5ua7|Premier General's Shadowhide Spaulders|p||h|272766||p^12^h^c
5ua8|Premier Warlord's Shadowhide Breastplate|p||h|272762||p^13^h^c
5ua9|Premier General's Shadowhide Legguards|p||h|272765||p^12^h^c
5uaa|Premier Warlord's Chain Chestpiece|p||h|272775||p^13^h^c
5uab|Premier Warlord's Chain Helmet|p||h|272774||p^13^h^c
5uac|Premier General's Chain Legguards|p||h|272776||p^12^h^c
5uad|Premier General's Chain Shoulders|p||h|272777||p^12^h^c
5uae|Premier Centurion's Chain Sabatons|p||h|272771||p^9^h^c
5uaf|Premier Legionnaire's Chain Wristguards|p||h|272770||p^8^h^c
5uag|Premier Champion's Chain Gloves|p||h|272772||p^10^h^c
5uah|Premier Legionnaire's Chain Girdle|p||h|272773||p^8^h^c
5uai|Premier Centurion's Linked Boots|p||h|274183||p^9^h^c
5uaj|Premier Champion's Linked Gauntlets|p||h|274184||p^10^h^c
5uak|Premier Legionnaire's Linked Waistband|p||h|274185||p^8^h^c
5ual|Premier Legionnaire's Linked Bracers|p||h|274186||p^8^h^c
5uam|Premier Warlord's Linked Armor|p||h|274187||p^13^h^c
5uan|Premier Warlord's Linked Helm|p||h|274188||p^13^h^c
5uao|Premier General's Linked Leggings|p||h|274189||p^12^h^c
5uap|Premier General's Linked Spaulders|p||h|274190||p^12^h^c
5uas|Premier Felweave Robe|v|sn||||V^12792^0^^s
5uat|Premier Felweave Shoulders|v|sn||||V^12792^0^^s
5uau|Premier Felweave Belt|v|sn||||V^12792^0^^s
5uav|Premier Felweave Bracers|v|sn||||V^12792^0^^s
5uaw|Premier Felweave Boots|v|sn||||V^12792^0^^s
5uax|Premier Felweave Gloves|v|sn||||V^12792^0^^s
5uay|Premier Centurion's Felweave Boots|p||h|272807||p^9^h^c
5uaz|Premier Legionnaire's Felweave Bracers|p||h|272806||p^8^h^c
5ub0|Premier Champion's Felweave Gloves|p||h|272808||p^10^h^c
5ub1|Premier Legionnaire's Felweave Belt|p||h|272809||p^8^h^c
5ub2|Premier General's Felweave Mantle|p||h|272804||p^12^h^c
5ub3|Premier Warlord's Felweave Hood|p||h|272802||p^13^h^c
5ub4|Premier Warlord's Felweave Robe|p||h|272805||p^13^h^c
5ub5|Premier General's Felweave Pants|p||h|272803||p^12^h^c
5ub6|Premier Satin Cowl|v|sn||||V^12792^0^^s
5ub7|Premier Satin Trousers|v|sn||||V^12792^0^^s
5ub8|Premier Satin Vestments|v|sn||||V^12792^0^^s
5ub9|Premier Satin Shoulderpads|v|sn||||V^12792^0^^s
5uba|Premier Satin Sash|v|sn||||V^12792^0^^s
5ubb|Premier Satin Cuffs|v|sn||||V^12792^0^^s
5ubc|Premier Satin Boots|v|sn||||V^12792^0^^s
5ubd|Premier Satin Gloves|v|sn||||V^12792^0^^s
5ube|Premier Centurion's Satin Boots|p||h|272823||p^9^h^c
5ubf|Premier Legionnaire's Satin Bracers|p||h|272822||p^8^h^c
5ubg|Premier Champion's Satin Gloves|p||h|272824||p^10^h^c
5ubh|Premier Legionnaire's Satin Cinch|p||h|272825||p^8^h^c
5ubi|Premier General's Satin Mantle|p||h|272820||p^12^h^c
5ubj|Premier Warlord's Satin Cowl|p||h|272818||p^13^h^c
5ubk|Premier Warlord's Satin Robes|p||h|272821||p^13^h^c
5ubl|Premier General's Satin Leggings|p||h|272819||p^12^h^c
5ubm|Premier Sergeant's Cloak|pv|sn||||V^12793^0^^s~p^3^^c
5ubn|Premier Mortarplate Bracers|v|sn||||V^12792^0^^s
5ubo|First Sergeant's Plate Bracers|p|nU|h|||p^5^h^c
5ubp|First Sergeant's Mail Wristguards|p|nU|h|||p^5^h^c
5ubq|Premier Dragonhide Armguards|u|n||||
5ubx|Premier Sergeant's Cape|pv|sn||||V^12793^0^^s~p^3^^c
5ubz|Premier High Warlord's Shield Wall|pv||h|272838||V^14581^0^^s
5uc0|Premier High Warlord's Cleaver|pv||h|272839||V^14581^0^^s
5uc1|Premier High Warlord's Battle Axe|pv||h|272840||V^14581^0^^s
5uc2|Premier High Warlord's Recurve|pv||h|272841||V^14581^0^^s
5uc3|Premier High Warlord's Crossbow|pv||h|272842||V^14581^0^^s
5uc4|Premier High Warlord's Razor|pv||h|272843||V^14581^0^^s
5uc5|Premier High Warlord's Right Claw|pv||h|272844||V^14581^0^^s
5uc6|Premier High Warlord's Left Claw|pv||h|272845||V^14581^0^^s
5uc7|Premier High Warlord's Street Sweeper|pv||h|272846||V^14581^0^^s
5uc8|Premier High Warlord's Bludgeon|pv||h|272847||V^14581^0^^s
5uc9|Premier High Warlord's Pulverizer|pv||h|272848||V^14581^0^^s
5uca|Premier High Warlord's Pig Sticker|pv||h|272849||V^14581^0^^s
5ucb|Premier High Warlord's War Staff|pv||h|272850||V^14581^0^^s
5ucc|Premier High Warlord's Greatsword|pv||h|272851||V^14581^0^^s
5uce|Premier Kodohide Treads|u|n||||
5ucg|Premier Shadowhide Walkers|v|sn||||V^12792^0^^s
5uch|Premier Linked Greaves|u|n||||
5ucj|Premier Silken Walkers|v|sn||||V^12792^0^^s
5ucm|Premier Dragonhide Grips|u|n||||
5ucp|Premier Mail Vices|u|n||||
5ucr|Premier Silken Handwraps|v|sn||||V^12792^0^^s
5ucx|Premier Linked Hauberk|u|n||||
5ucy|Premier Kodohide Chestpiece|u|n||||
5ucz|Premier Kodohide Leggings|u|n||||
5ud2|Premier Felweave Legguards|v|sn||||V^12792^0^^s
5ud6|Premier Silken Tunic|v|sn||||V^12792^0^^s
5ud8|Premier Mail Legguards|u|n||||
5ud9|Premier Mortarplate Shoulders|v|sn||||V^12792^0^^s
5udc|Premier Chain Shoulders|v|sn||||V^12792^0^^s
5udd|Premier Kodohide Headguard|u|n||||
5ude|Premier Kodohide Shoulders|u|n||||
5udf|Premier Felweave Cowl|v|sn||||V^12792^0^^s
5udj|Premier Linked Headguard|u|n||||
5udk|Premier Mail Pauldrons|u|n||||
5udl|Premier Silken Hood|v|sn||||V^12792^0^^s
5udm|Premier Silken Mantle|v|sn||||V^12792^0^^s
5uds|Premier Lunarhide Leggings|v|sn||||V^12777^0^^s
5udt|Premier Dreadweave Legguards|v|sn||||V^12777^0^^s
5udz|Premier Silken Legguards|v|sn||||V^12792^0^^s
5ue5|Premier Lunarhide Headguard|v|sn||||V^12777^0^^s
5ue6|Premier Lunarhide Shoulders|v|sn||||V^12777^0^^s
5ue7|Premier Dreadweave Cowl|v|sn||||V^12777^0^^s
5ued|Premier Mooncloth Hood|v|sn||||V^12777^0^^s
5uee|Premier Mooncloth Mantle|v|sn||||V^12777^0^^s
5ueg|Premier Magus Mantle|v|sn||||V^12792^0^^s
5ueh|Premier High Warlord's Battle Mace|pv||h|272857||V^14581^0^^s
5uei|Premier High Warlord's Destroyer|pv||h|272858||V^14581^0^^s
5uej|Premier High Warlord's Spellblade|pv||h|272856||V^14581^0^^s
5uek|Premier High Warlord's Quickblade|pv||h|272859||V^14581^0^^s
5uel|Premier High Warlord's Tome of Destruction|pv||h|278158||V^14581^0^^s
5uem|Premier High Warlord's Tome of Mending|pv||h|278157||V^14581^0^^s
5uet|Premier Grand Marshal's Longsword|pv|sn|a|272452||V^32334^0^^s~p^14^a^c
5uey|Premier Sergeant's Cloak|pv|sn||||V^32333^0^^s~p^3^^c
5uez|Premier Sergeant's Cape|pv|sn||||V^32333^0^^s~p^3^^c
5uf0|Premier Silk Sash|v|sn||||V^12777^0^^s
5uf1|Premier Silk Boots|v|sn||||V^12777^0^^s
5uf3|Premier Silk Gloves|v|sn||||V^12777^0^^s
5uf4|Premier Leather Boots|v|sn||||V^12777^0^^s
5uf5|Premier Beasthide Footwraps|v|sn||||V^12777^0^^s
5uf6|Premier Leather Bracers|v|sn||||V^12777^0^^s
5uf7|Premier Beasthide Armsplints|v|sn||||V^12777^0^^s
5uf8|Premier Leather Gauntlets|v|sn||||V^12777^0^^s
5uf9|Premier Beasthide Gloves|v|sn||||V^12777^0^^s
5ufa|Premier Leather Belt|v|sn||||V^12777^0^^s
5ufb|Premier Beasthide Girdle|v|sn||||V^12777^0^^s
5ufc|Premier Chainmail Girdle|u|n||||
5ufd|Premier Chainmail Boots|u|n||||
5uff|Premier Chainmail Gauntlets|u|n||||
5ufg|Premier Plate Boots|v|sn||||V^12777^0^^s
5ufh|Premier Plate Gauntlets|v|sn||||V^12777^0^^s
5ufi|Premier Chevalier Sabatons|v|sn||||V^12777^0^^s
5ufj|Premier Chevalier Gauntlets|v|sn||||V^12777^0^^s
5ufk|Premier Chevalier Cinch|v|sn||||V^12777^0^^s
5ufl|Premier Chevalier Armsplints|v|sn||||V^12777^0^^s
5ufm|Premier Silk Raiment|v|sn||||V^12777^0^^s
5ufn|Premier Silk Leggings|v|sn||||V^12777^0^^s
5ufo|Premier Silk Spaulders|v|sn||||V^12777^0^^s
5ufp|Premier Silk Crown|v|sn||||V^12777^0^^s
5ufq|Premier Leather Armor|v|sn||||V^12777^0^^s
5ufr|Premier Leather Veil|v|sn||||V^12777^0^^s
5ufs|Premier Leather Legguards|v|sn||||V^12777^0^^s
5uft|Premier Leather Spaulders|v|sn||||V^12777^0^^s
5ufu|Premier Beasthide Tunic|v|sn||||V^12777^0^^s
5ufv|Premier Beasthide Leggings|v|sn||||V^12777^0^^s
5ufw|Premier Beasthide Epaulets|v|sn||||V^12777^0^^s
5ufx|Premier Beasthide Shroud|v|sn||||V^12777^0^^s
5ufy|Premier Chainmail Hauberk|u|n||||
5ufz|Premier Chainmail Leggings|u|n||||
5ug0|Premier Chainmail Pauldrons|u|n||||
5ug1|Premier Chainmail Helmet|u|n||||
5ug2|Premier Plate Helm|v|sn||||V^12777^0^^s
5ug3|Premier Plate Chestguard|v|sn||||V^12777^0^^s
5ug4|Premier Plate Leggings|v|sn||||V^12777^0^^s
5ug5|Premier Plate Pauldrons|v|sn||||V^12777^0^^s
5ug6|Premier Chevalier Breastplate|v|sn||||V^12777^0^^s
5ug7|Premier Chevalier Headguard|v|sn||||V^12777^0^^s
5ug8|Premier Chevalier Leggings|v|sn||||V^12777^0^^s
5ug9|Premier Chevalier Shoulders|v|sn||||V^12777^0^^s
5uga|Premier Knight-Champion's Silk Footwraps|p|n|a|272504||p^9^a^c
5ugb|Premier Knight-Captain's Silk Bracers|p|n|a|272503||p^8^a^c
5ugc|Premier Knight-Captain's Silk Sash|p|n|a|272502||p^8^a^c
5uge|Premier Field Marshal's Silk Coronet|p|n|a|272498||p^13^a^c
5ugf|Premier Marshal's Silk Leggings|p|n|a|272499||p^12^a^c
5ugg|Premier Field Marshal's Silk Vestments|p|n|a|272500||p^13^a^c
5ugh|Premier Marshal's Silk Spaulders|p|n|a|272501||p^12^a^c
5ugi|Premier Knight-Captain's Beasthide Bracers|p|n|a|272518||p^8^a^c
5ugj|Premier Knight-Champion's Leather Footguards|p|n|a|272523||p^9^a^c
5ugk|Premier Knight-Captain's Beasthide Waistguard|p|n|a|272521||p^8^a^c
5ugl|Premier Lieutenant Commander's Beasthide Gauntlets|p|n|a|272520||p^10^a^c
5ugm|Premier Marshal's Beasthide Spaulders|p|n|a|272516||p^12^a^c
5ugn|Premier Marshal's Beasthide Legguards|p|n|a|272517||p^12^a^c
5ugo|Premier Field Marshal's Beasthide Helmet|p|n|a|272515||p^13^a^c
5ugp|Premier Field Marshal's Beasthide Breastplate|p|n|a|272514||p^13^a^c
5ugq|Premier Field Marshal's Leather Chestpiece|p|n|a|272528||p^13^a^c
5ugr|Premier Lieutenant Commander's Leather Handgrips|p|n|a|272525||p^10^a^c
5ugs|Premier Field Marshal's Leather Mask|p|n|a|272526||p^13^a^c
5ugt|Premier Marshal's Leather Leggings|p|n|a|272529||p^12^a^c
5ugu|Premier Marshal's Leather Epaulets|p|n|a|272527||p^12^a^c
5ugv|Premier Knight-Captain's Leather Cinch|p|n|a|272522||p^8^a^c
5ugw|Premier Knight-Champion's Beasthide Boots|p|n|a|272519||p^9^a^c
5ugx|Premier Knight-Captain's Leather Armsplints|p|n|a|272524||p^8^a^c
5ugy|Premier Knight-Captain's Chainmail Bracers|p|n|a|272535||p^8^a^c
5ugz|Premier Knight-Champion's Chainmail Boots|p|n|a|272534||p^9^a^c
5uh0|Premier Lieutenant Commander's Chainmail Grips|p|n|a|272536||p^10^a^c
5uh1|Premier Knight-Captain's Chainmail Girdle|p|n|a|272537||p^8^a^c
5uh2|Premier Field Marshal's Chainmail Helm|p|n|a|272531||p^13^a^c
5uh3|Premier Field Marshal's Chainmail Breastplate|p|n|a|272530||p^13^a^c
5uh4|Premier Marshal's Chainmail Legguards|p|n|a|272532||p^12^a^c
5uh5|Premier Marshal's Chainmail Spaulders|p|n|a|272533||p^12^a^c
5uh6|Premier Knight-Captain's Chevalier Armguards|p|n|a|274234||p^8^a^c
5uh7|Premier Knight-Captain's Chevalier Belt|p|n|a|274235||p^8^a^c
5uh8|Premier Lieutenant Commander's Chevalier Gloves|p|n|a|274236||p^10^a^c
5uh9|Premier Knight-Champion's Chevalier Boots|p|n|a|274237||p^9^a^c
5uha|Premier Field Marshal's Chevalier Chestplate|p|n|a|274238||p^13^a^c
5uhb|Premier Field Marshal's Chevalier Faceguard|p|n|a|274239||p^13^a^c
5uhc|Premier Marshal's Chevalier Legplates|p|n|a|274240||p^12^a^c
5uhd|Premier Marshal's Chevalier Pauldrons|p|n|a|274241||p^12^a^c
5uhe|Premier Field Marshal's Plate Armor|p|n|a|272506||p^13^a^c
5uhf|Premier Field Marshal's Plate Helm|p|n|a|272507||p^13^a^c
5uhg|Premier Marshal's Plate Legguards|p|n|a|272508||p^12^a^c
5uhh|Premier Marshal's Plate Shoulderguards|p|n|a|272509||p^12^a^c
5uhi|Premier Knight-Captain's Plate Bracers|p|n|a|272511||p^8^a^c
5uhj|Premier Knight-Captain's Plate Girdle|p|n|a|272512||p^8^a^c
5uhk|Premier Knight-Champion's Plate Boots|p|n|a|272510||p^9^a^c
5uhl|Premier Lieutenant Commander's Plate Gauntlets|p|n|a|272513||p^10^a^c
5uhm|Premier Dreadweave Boots|v|sn||||V^12777^0^^s
5uhn|Premier Dreadweave Bracers|v|sn||||V^12777^0^^s
5uho|Premier Dreadweave Gloves|v|sn||||V^12777^0^^s
5uhp|Premier Dreadweave Belt|v|sn||||V^12777^0^^s
5uhs|Premier Dreadweave Robe|v|sn||||V^12777^0^^s
5uht|Premier Dreadweave Mantle|v|sn||||V^12777^0^^s
5uhu|Premier Field Marshal's Dreadweave Coronal|p|n|a|272559||p^13^a^c
5uhv|Premier Marshal's Dreadweave Leggings|p|n|a|272561||p^12^a^c
5uhw|Premier Marshal's Dreadweave Shoulders|p|n|a|272558||p^12^a^c
5uhx|Premier Field Marshal's Dreadweave Robe|p|n|a|272560||p^13^a^c
5uhy|Premier Knight-Captain's Dreadweave Cuffs|p|n|a|272555||p^8^a^c
5uhz|Premier Knight-Champion's Dreadweave Boots|p|n|a|272554||p^9^a^c
5ui0|Premier Lieutenant Commander's Dreadweave Gloves|p|n|a|272556||p^10^a^c
5ui1|Premier Knight-Captain's Dreadweave Sash|p|n|a|272557||p^8^a^c
5ui2|Premier Voidcloth Boots|v|sn||||V^12777^0^^s
5ui4|Premier Voidcloth Gloves|v|sn||||V^12777^0^^s
5ui5|Premier Voidcloth Cord|v|sn||||V^12777^0^^s
5ui6|Premier Voidcloth Diadem|v|sn||||V^12777^0^^s
5ui7|Premier Voidcloth Leggings|v|sn||||V^12777^0^^s
5ui8|Premier Voidcloth Robes|v|sn||||V^12777^0^^s
5ui9|Premier Voidcloth Amice|v|sn||||V^12777^0^^s
5uia|Premier Field Marshal's Voidcloth Headdress|p|n|a|272575||p^13^a^c
5uib|Premier Marshal's Voidcloth Pants|p|n|a|272577||p^12^a^c
5uic|Premier Marshal's Voidcloth Mantle|p|n|a|272574||p^12^a^c
5uid|Premier Field Marshal's Voidcloth Vestments|p|n|a|272576||p^13^a^c
5uie|Premier Knight-Captain's Voidcloth Bracers|p|n|a|272571||p^8^a^c
5uif|Premier Knight-Champion's Voidcloth Sandals|p|n|a|272570||p^9^a^c
5uig|Premier Lieutenant Commander's Voidcloth Gloves|p|n|a|272572||p^10^a^c
5uih|Premier Knight-Captain's Voidcloth Sash|p|n|a|272573||p^8^a^c
5uik|Premier Plate Wristguards|v|sn||||V^12777^0^^s
5uim|Premier Chainmail Armguards|u|n||||
5uiq|Premier Dreamhide Armsplints|v|sn||||V^12777^0^^s
5uir|Premier Lunarhide Armsplints|v|sn||||V^12777^0^^s
5uiu|Premier Grand Marshal's Aegis|pv|sn|a|272591||V^32334^0^^s~p^14^a^c
5uiv|Premier Grand Marshal's Handaxe|pv|sn|a|272592||V^32334^0^^s~p^14^a^c
5uiw|Premier Grand Marshal's Sunderer|pv|sn|a|272593||V^32334^0^^s~p^14^a^c
5uix|Premier Grand Marshal's Bullseye|pv|sn|a|272594||V^32334^0^^s~p^14^a^c
5uiy|Premier Grand Marshal's Repeater|pv|sn|a|272595||V^32334^0^^s~p^14^a^c
5uiz|Premier Grand Marshal's Dirk|pv|sn|a|272596||V^32334^0^^s~p^14^a^c
5uj0|Premier Grand Marshal's Right Hand Blade|pv|sn|a|272597||V^32334^0^^s~p^14^a^c
5uj1|Premier Grand Marshal's Left Hand Blade|pv|sn|a|272598||V^32334^0^^s~p^14^a^c
5uj2|Premier Grand Marshal's Hand Cannon|pv|sn|a|272599||V^32334^0^^s~p^14^a^c
5uj3|Premier Grand Marshal's Punisher|pv|sn|a|272600||V^32334^0^^s~p^14^a^c
5uj4|Premier Grand Marshal's Battle Hammer|pv|sn|a|272601||V^32334^0^^s~p^14^a^c
5uj5|Premier Grand Marshal's Glaive|pv|sn|a|272602||V^32334^0^^s~p^14^a^c
5uj6|Premier Grand Marshal's Stave|pv|sn|a|272603||V^32334^0^^s~p^14^a^c
5uj7|Premier Grand Marshal's Claymore|pv|sn|a|272604||V^32334^0^^s~p^14^a^c
5uj8|Premier Luminous Breastplate|v|sn||||V^12777^0^^s
5uj9|Premier Luminous Leggings|v|sn||||V^12777^0^^s
5uja|Premier Luminous Headguard|v|sn||||V^12777^0^^s
5ujb|Premier Luminous Shoulders|v|sn||||V^12777^0^^s
5ujc|Premier Grand Marshal's Mageblade|pv|sn|a|272683||V^32334^0^^s~p^14^a^c
5ujd|Premier Grand Marshal's Warhammer|pv|sn|a|272681||V^32334^0^^s~p^14^a^c
5uje|Premier Grand Marshal's Demolisher|pv|sn|a|272682||V^32334^0^^s~p^14^a^c
5ujf|Premier Grand Marshal's Swiftblade|pv|sn|a|272684||V^32334^0^^s~p^14^a^c
5um5|Theramore Shoulderguards|ev|sn|a|272958||V^263569^194609^a^s~r^2799^7^Theramore Expeditionary Force^f
5um6|Darkspear Shoulderguards|ev||h|272957||V^263570^195317^h^s
5un8|Trogg Scepter|dw|sn||||d^389^Oggleflint^43.33^0^s~m^11517^Oggleflint^0^s
5una|Bone Knuckles|dw|sn||||d^389^Oggleflint^36.67^0^s~m^11517^Oggleflint^0^s
5unb|Barbaric Crossbow|dw|sn||||d^389^Oggleflint^20^0^s~m^11517^Oggleflint^0^s
5unf|Searing Dagger|dw|sn||||d^389^Bazzalan^30^0^s~m^11519^Bazzalan^0^s
5unh|Satyrskin Cloak|dw|sn||||d^389^Bazzalan^46.67^0^s~m^11519^Bazzalan^0^s
5unj|Chasm Walkers|dw|sn||||d^389^Bazzalan^23.33^0^s~m^11519^Bazzalan^0^s
5uny|Supple Bellyskin Leggings|d|sn||||d^2998^Saltspine^47.62^0^s
5unz|Saltscale Girdle|d|sn||||d^2998^Saltspine^9.52^0^s
5uo0|Glinteye Slippers|d|sn||||d^2998^Saltspine^42.86^0^s
5uo1|Raptorclaw Greaves|d|sn||||d^2998^Shadetooth^60^0^s
5uo2|Garb of Florid Feathers|d|sn||||d^2998^Shadetooth^10^0^s
5uo3|Raptor's Gaze|d|sn||||d^2998^Shadetooth^30^0^s
5uo4|Reliquary Mantle|d|sn||||d^2998^Relic Guardian^40^0^s
5uo5|Golemsight Long Gun|d|sn||||d^2998^Relic Guardian^20^0^s
5uo6|Ring of Power Regulation|d|sn||||d^2998^Relic Guardian^40^0^s
5uo7|Runemender's Seal|d|sn||||d^2959^Arcane Anomaly^35^0^s
5uo8|Bonebinder's Signet|d|sn||||d^2959^Atrexis the Grave Knight^42.86^0^s
5uo9|Gravespike Repeater|d|sn||||d^2959^Atrexis the Grave Knight^33.33^0^s
5uoa|Ephemeral Grips|d|sn||||d^2959^Arcane Anomaly^35^0^s
5uob|Mana-Warped Chain Shirt|d|sn||||d^2959^Arcane Anomaly^30^0^s
5uoc|Graveweave Bindings|d|sn||||d^2959^Atrexis the Grave Knight^23.81^0^s
5uod|Felbough Arm|d|sn||||d^2959^Fel Ancient^33.33^0^s
5uoe|Garb of Fallen Felbark|d|sn||||d^2959^Fel Ancient^14.29^0^s
5uof|Blightleaf Rope|d|sn||||d^2959^Fel Ancient^52.38^0^s
5uog|Spine of the Devourer|d|sn||||d^2959^Mana Devourer^42.11^0^s
5uoh|Slitherwrap Girdle|d|sn||||d^2959^Mana Devourer^26.32^0^s
5uoi|Manascale Treads|d|sn||||d^2959^Mana Devourer^31.58^0^s
5uoj|Wand of Mana Concentration|d|sn||||d^2959^Mana Elemental^25^0^s
5uok|Violet Sorcerer's Robes|d|sn||||d^2959^Mana Elemental^35^0^s
5uol|Drape of Shifting Energy|d|sn||||d^2959^Mana Elemental^40^0^s
5uom|Guardian's Dualblade|d|sn||||d^2959^Unstable Sentinel^55^0^s
5uon|Unstable Crystalline Shoulderpads|d|sn||||d^2959^Unstable Sentinel^10^0^s
5uoo|Refractory Scaleguards|d|sn||||d^2959^Unstable Sentinel^35^0^s
5uop|Archmagister's Faceted Pendant|d|sn||||d^2959^Shade of the Archmage^25^0^s
5uor|Violet Sorcerer's Mantle|d|sn||||d^2959^Shade of the Archmage^45^0^s
5uos|Ponderous Orb|d|sn||||d^2959^Shade of the Archmage^30^0^s
5uot|Tendonscraper Dagger|d|sn||||d^2959^Lyn the Ignored^25^0^s
5uou|Cartilage Shapers|d|sn||||d^2959^Lyn the Ignored^37.5^0^s
5uov|Bonepile Gaze|d|sn||||d^2959^Lyn the Ignored^37.5^0^s
5ups|Snake Eye Kaleidoscope|dw|sn||||d^43^Lady Anacondra^51.11^0^s~m^3671^Lady Anacondra^0^s
5upt|Slither Cord|dw|sn||||d^43^Lord Pythas^30.23^0^s~m^3670^Lord Pythas^0^s
5ur5|Skum's Bucket|dw|sn||||d^43^Skum^28.21^0^s~m^3674^Skum^0^s
5uvd|Ogre Loincloth|dw|sn||||d^36^Rhahk'Zor^41.46^0^s~m^644^Rhahk'Zor^0^s
5uvh|Bandsaw Wristbands|dw|sn||||d^36^Sneed^51.22^0^s~m^643^Sneed^0^s
5uvl|Goblin Hammer|dw|sn||||d^36^Gilnid^39.02^0^s~m^1763^Gilnid^0^s
5uwc|Premier Mortarplate Girdle|v|sn||||V^12792^0^^s
5uwd|Premier Plate Girdle|v|sn||||V^12777^0^^s
5uwf|Premier Knight-Captain's Luminous Armguards|p|n|a|274248||p^8^a^c
5uwg|Premier Knight-Captain's Luminous Belt|p|n|a|274249||p^8^a^c
5uwh|Premier Lieutenant Commander's Luminous Gloves|p|n|a|274250||p^10^a^c
5uwi|Premier Knight-Champion's Luminous Boots|p|n|a|274251||p^9^a^c
5uwj|Premier Field Marshal's Luminous Chestplate|p|n|a|274252||p^13^a^c
5uwk|Premier Field Marshal's Luminous Faceguard|p|n|a|274253||p^13^a^c
5uwl|Premier Marshal's Luminous Legplates|p|n|a|274254||p^12^a^c
5uwm|Premier Marshal's Luminous Pauldrons|p|n|a|274255||p^12^a^c
5uwo|Premier Centurion's Mail Boots|p||h|274198||p^9^h^c
5uwp|Premier Champion's Mail Gauntlets|p||h|274199||p^10^h^c
5uwq|Premier Legionnaire's Mail Waistband|p||h|274200||p^8^h^c
5uwr|Premier Legionnaire's Mail Bracers|p||h|274201||p^8^h^c
5uws|Premier Warlord's Mail Armor|p||h|274202||p^13^h^c
5uwt|Premier Warlord's Mail Helm|p||h|274203||p^13^h^c
5uwu|Premier General's Mail Leggings|p||h|274204||p^12^h^c
5uwv|Premier General's Mail Spaulders|p||h|274205||p^12^h^c
5uww|Premier Centurion's Ringmail Boots|p||h|274206||p^9^h^c
5uwx|Premier Champion's Ringmail Gauntlets|p||h|274207||p^10^h^c
5uwy|Premier Legionnaire's Ringmail Waistband|p||h|274208||p^8^h^c
5uwz|Premier Legionnaire's Ringmail Bracers|p||h|274209||p^8^h^c
5ux0|Premier Warlord's Ringmail Armor|p||h|274210||p^13^h^c
5ux1|Premier Warlord's Ringmail Helm|p||h|274211||p^13^h^c
5ux2|Premier General's Ringmail Leggings|p||h|274212||p^12^h^c
5ux3|Premier General's Ringmail Spaulders|p||h|274213||p^12^h^c
5ux4|Premier Linked Girdle|u|n||||
5ux5|Premier Mail Wristguards|u|n||||
5ux7|Premier Ringmail Walkers|u|n||||
5ux8|Premier Ringmail Helm|u|n||||
5ux9|Premier Ringmail Chestpiece|u|n||||
5uxa|Premier Ringmail Vices|u|n||||
5uxb|Premier Ringmail Legguards|u|n||||
5uxc|Premier Ringmail Pauldrons|u|n||||
5uxd|Premier Ringmail Wristguards|u|n||||
5uxe|Premier Ringmail Girdle|u|n||||
5uxf|Premier Luminous Gauntlets|v|sn||||V^12777^0^^s
5uxg|Premier Luminous Armsplints|v|sn||||V^12777^0^^s
5uxh|Premier Luminous Sabatons|v|sn||||V^12777^0^^s
5uxi|Premier Luminous Cinch|v|sn||||V^12777^0^^s
5uxj|Premier Kodohide Waistband|u|n||||
5uxk|Premier Lunarhide Gloves|v|sn||||V^12777^0^^s
5uxl|Premier Lunarhide Girdle|v|sn||||V^12777^0^^s
5uxm|Premier Lunarhide Footwraps|v|sn||||V^12777^0^^s
5uxn|Premier Lunarhide Tunic|v|sn||||V^12777^0^^s
5uxo|Premier Mail Girdle|u|n||||
5uxp|Premier Dreamhide Leggings|v|sn||||V^12777^0^^s
5uxq|Premier Dreamhide Headguard|v|sn||||V^12777^0^^s
5uxr|Premier Dreamhide Shoulders|v|sn||||V^12777^0^^s
5uxt|Premier Dreamhide Gloves|v|sn||||V^12777^0^^s
5uxu|Premier Dreamhide Girdle|v|sn||||V^12777^0^^s
5uxv|Premier Dreamhide Footwraps|v|sn||||V^12777^0^^s
5uxw|Premier Dreamhide Tunic|v|sn||||V^12777^0^^s
5uxx|Premier Wyrmhide Armguards|u|n||||
5uxy|Premier Wyrmhide Gauntlets|u|n||||
5uxz|Premier Wyrmhide Treads|u|n||||
5uy0|Premier Wyrmhide Chestpiece|u|n||||
5uy1|Premier Wyrmhide Leggings|u|n||||
5uy2|Premier Wyrmhide Headguard|u|n||||
5uy3|Premier Wyrmhide Shoulders|u|n||||
5uy4|Premier Wyrmhide Waistband|u|n||||
5uy5|Premier Knight-Captain's Lunarhide Bracers|p|n|a|273409||p^8^a^c
5uy6|Premier Knight-Captain's Lunarhide Waistguard|p|n|a|273412||p^8^a^c
5uy7|Premier Lieutenant Commander's Lunarhide Gauntlets|p|n|a|273411||p^10^a^c
5uy8|Premier Marshal's Lunarhide Spaulders|p|n|a|273407||p^12^a^c
5uy9|Premier Marshal's Lunarhide Legguards|p|n|a|273408||p^12^a^c
5uya|Premier Field Marshal's Lunarhide Helmet|p|n|a|273406||p^13^a^c
5uyb|Premier Field Marshal's Lunarhide Breastplate|p|n|a|273405||p^13^a^c
5uyc|Premier Knight-Champion's Lunarhide Boots|p|n|a|273410||p^9^a^c
5uyd|Premier Knight-Captain's Dreamhide Bracers|p|n|a|273417||p^8^a^c
5uye|Premier Knight-Captain's Dreamhide Waistguard|p|n|a|273420||p^8^a^c
5uyf|Premier Lieutenant Commander's Dreamhide Gauntlets|p|n|a|273419||p^10^a^c
5uyg|Premier Marshal's Dreamhide Spaulders|p|n|a|273415||p^12^a^c
5uyh|Premier Marshal's Dreamhide Legguards|p|n|a|273416||p^12^a^c
5uyi|Premier Field Marshal's Dreamhide Helmet|p|n|a|273414||p^13^a^c
5uyj|Premier Field Marshal's Dreamhide Breastplate|p|n|a|273413||p^13^a^c
5uyk|Premier Knight-Champion's Dreamhide Boots|p|n|a|273418||p^9^a^c
5uyl|Premier Warlord's Wyrmhide Hauberk|p||h|273395||p^13^h^c
5uym|Premier Warlord's Wyrmhide Helmet|p||h|273394||p^13^h^c
5uyn|Premier General's Wyrmhide Epaulets|p||h|273392||p^12^h^c
5uyo|Premier General's Wyrmhide Leggings|p||h|273393||p^12^h^c
5uyp|Premier Legionnaire's Wyrmhide Bracers|p||h|273389||p^8^h^c
5uyq|Premier Centurion's Wyrmhide Boots|p||h|273396||p^9^h^c
5uyr|Premier Champion's Wyrmhide Gloves|p||h|273391||p^10^h^c
5uys|Premier Legionnaire's Wyrmhide Belt|p||h|273390||p^8^h^c
5uyt|Premier Warlord's Kodohide Hauberk|p||h|273403||p^13^h^c
5uyu|Premier Warlord's Kodohide Helmet|p||h|273402||p^13^h^c
5uyv|Premier General's Kodohide Epaulets|p||h|273400||p^12^h^c
5uyw|Premier General's Kodohide Leggings|p||h|273401||p^12^h^c
5uyx|Premier Legionnaire's Kodohide Bracers|p||h|273397||p^8^h^c
5uyy|Premier Centurion's Kodohide Boots|p||h|273404||p^9^h^c
5uyz|Premier Champion's Kodohide Gloves|p||h|273399||p^10^h^c
5uz0|Premier Legionnaire's Kodohide Belt|p||h|273398||p^8^h^c
5uz1|Premier Field Marshal's Mooncloth Headdress|p|n|a|273434||p^13^a^c
5uz2|Premier Marshal's Mooncloth Pants|p|n|a|273436||p^12^a^c
5uz3|Premier Marshal's Mooncloth Mantle|p|n|a|273433||p^12^a^c
5uz4|Premier Field Marshal's Mooncloth Vestments|p|n|a|273435||p^13^a^c
5uz5|Premier Knight-Captain's Mooncloth Bracers|p|n|a|273430||p^8^a^c
5uz6|Premier Knight-Champion's Mooncloth Sandals|p|n|a|273429||p^9^a^c
5uz7|Premier Lieutenant Commander's Mooncloth Gloves|p|n|a|273431||p^10^a^c
5uz8|Premier Knight-Captain's Mooncloth Sash|p|n|a|273432||p^8^a^c
5uz9|Premier Centurion's Silken Boots|p||h|273426||p^9^h^c
5uza|Premier Legionnaire's Silken Bracers|p||h|273425||p^8^h^c
5uzb|Premier Champion's Silken Gloves|p||h|273427||p^10^h^c
5uzc|Premier Legionnaire's Silken Cinch|p||h|273428||p^8^h^c
5uzd|Premier General's Silken Mantle|p||h|273423||p^12^h^c
5uze|Premier Warlord's Silken Cowl|p||h|273421||p^13^h^c
5uzf|Premier Warlord's Silken Robes|p||h|273424||p^13^h^c
5uzg|Premier General's Silken Leggings|p||h|273422||p^12^h^c
5uzn|Premier Mooncloth Boots|v|sn||||V^12777^0^^s
5uzo|Premier Mooncloth Cuffs|v|sn||||V^12777^0^^s
5uzp|Premier Mooncloth Gloves|v|sn||||V^12777^0^^s
5uzr|Premier Mooncloth Leggings|v|sn||||V^12777^0^^s
5uzs|Premier Mooncloth Robes|v|sn||||V^12777^0^^s
5uzt|Premier Mooncloth Cord|v|sn||||V^12777^0^^s
5uzu|Premier Silken Cuffs|v|sn||||V^12792^0^^s
5v00|Cell Keeper's Claws|dw|sn||||d^33^Rethilgore^55.56^0^s~m^3914^Rethilgore^0^s
5v01|Sorcerer Collar|dw|sn||||d^33^Rethilgore^16.67^0^s~m^3914^Rethilgore^0^s
5v51|Blade of Silverlaine|dw|sn||||d^33^Baron Silverlaine^36.11^0^s~m^3887^Baron Silverlaine^0^s
5v57|Worgenbane Talisman|dw|sn||||d^33^Commander Springvale^27.78^0^s~m^4278^Commander Springvale^0^s
5v59|Blindwatcher's Sight|dw|sn||||d^33^Odo the Blindwatcher^30.56^0^s~m^4279^Odo the Blindwatcher^0^s
5v5a|Half-Eaten Boots|dw|sn||||d^33^Fenrus the Devourer^25.71^0^s~m^4274^Fenrus the Devourer^0^s
5v5b|Worgpelt Leggings|dw|sn||||d^33^Wolf Master Nandos^36.11^0^s~m^3927^Wolf Master Nandos^0^s
5v5i|Crystal Thread Cloak|q|sn||||q^96260^Stronger than Steel^24^^s^1412^32.5^20.1^k
5v9k|Thomas's Ring|q|sn|a|||q^96077^Belle's Ring^54^a^s^2482^15.5^52.1^k
5v9o|Executioner Mantle|dw|sn||||d^34^Targorr the Dread^33.33^0^s~m^1696^Targorr the Dread^0^s
5v9p|Blackrock Harness|dw|sn||||d^34^Targorr the Dread^48.48^0^s~m^1696^Targorr the Dread^0^s
5v9q|Dark Horde Band|dw|sn||||d^34^Targorr the Dread^18.18^0^s~m^1696^Targorr the Dread^0^s
5v9r|Demolition Girdle|dw|sn||||d^34^Kam Deepfury^24.14^0^s~m^1666^Kam Deepfury^0^s
5v9s|Bridgebreaker Bindings|dw|sn||||d^34^Kam Deepfury^44.83^0^s~m^1666^Kam Deepfury^0^s
5v9t|Hamhock's Cleaver|dw|sn||||d^34^Hamhock^27.59^0^s~m^1717^Hamhock^0^s
5v9u|Ogre Grips|dw|sn||||d^34^Hamhock^20.69^0^s~m^1717^Hamhock^0^s
5v9v|Repurposed Rack|dw|sn||||d^34^Hamhock^51.72^0^s~m^1717^Hamhock^0^s
5va0|Apprentice's Blouse|u|n||||
5va1|Graverobber's Shovel|dw|snU||||d^34^Dextren Ward^44.44^0^s~m^1663^Dextren Ward^0^s
5va8|Defias Jailbreakers|dw|sn||||d^34^Bazil Thredd^29.63^0^s~m^1716^Bazil Thredd^0^s
5va9|Red Wool Cloak|dw|sn||||d^34^Bazil Thredd^29.63^0^s~m^1716^Bazil Thredd^0^s
5vab|Debt Collector|dw|sn||||d^34^Bazil Thredd^14.81^0^s~m^1716^Bazil Thredd^0^s
5vad|Concealed Hand Crossbow|dw|sn||||d^34^Bazil Thredd^33.33^0^s~m^1716^Bazil Thredd^0^s
5van|Spiked Shell Band|dw|sn||||d^48^Ghamoo-ra^37.74^0^s~m^4887^Ghamoo-ra^0^s
5vap|Twilight Maul|dw|sn||||d^48^Lorgus Jett^0^0^s~m^12902^Lorgus Jett^0^s
5vaq|Treacherous Treads|dw|sn||||d^48^Lorgus Jett^0^0^s~m^12902^Lorgus Jett^0^s
5var|Fallenroot Longbow|dw|sn||||d^48^Geilhast^3.7^0^s~d^48^Lorgus Jett^0^0^s
5vau|Twilight Lord Girdle|dw|sn||||d^48^Twilight Lord Kelris^32.69^0^s~m^4832^Twilight Lord Kelris^0^s
5vbn|Empyrean Treads|q|sn||||q^93835^Quest 93835^7^^s^2521^65.2^50.4^k~q^92646^Confront Lorthuna^7^^s^2521^65.2^50.4^k
5vbo|Broken Cultist Gloves|q|sn||||q^92640^Desperate Times^6^^s^2521^66.2^76.6^k
5vbp|Windswept Shortbow|q|sn||||q^92528^Among the Faithful^5^^s^2521^46.9^56.2^k
5vbr|Refined Shortbow|q|sn||||q^92470^Foul Matriarch^2^^s^2521^42.7^23.6^k
5vbw|Grovekeeper Trousers|c|n|||LArtisansTier|c^Leatherworking^300^1292920^f
5vbx|Grovekeeper Grips|c|n|||LArtisansTier|c^Leatherworking^300^1292921^f
5vby|Grovekeeper Shoulderpads|c|n|||LArtisansTier|c^Leatherworking^300^1292923^f
5vbz|Grovekeeper Stompers|c|n|||LArtisansTier|c^Leatherworking^300^1292924^f
5vc0|Grovekeeper Kilt|c|n|||LArtisansTier|c^Leatherworking^300^1292925^f
5vc1|Grovekeeper Mitts|c|n|||LArtisansTier|c^Leatherworking^300^1292926^f
5vc2|Grovekeeper Mantle|c|n|||LArtisansTier|c^Leatherworking^300^1292927^f
5vc3|Grovekeeper Sandals|c|n|||LArtisansTier|c^Leatherworking^300^1292928^f
5vc4|Grovekeeper Legguards|c|n|||LArtisansTier|c^Leatherworking^300^1292929^f
5vc5|Grovekeeper Handguards|c|n|||LArtisansTier|c^Leatherworking^300^1292930^f
5vc6|Grovekeeper Pauldrons|c|n|||LArtisansTier|c^Leatherworking^300^1292931^f
5vc7|Grovekeeper Boots|c|n|||LArtisansTier|c^Leatherworking^300^1292932^f
5vc8|Grovekeeper Leggings|c|n|||LArtisansTier|c^Leatherworking^300^1292933^f
5vc9|Grovekeeper Gauntlets|c|n|||LArtisansTier|c^Leatherworking^300^1292934^f
5vca|Grovekeeper Spaulders|c|n|||LArtisansTier|c^Leatherworking^300^1292935^f
5vcb|Grovekeeper Treads|c|n|||LArtisansTier|c^Leatherworking^300^1292936^f
5vcc|Wildstalker's Legguards|c|n|||LArtisansTier|c^Leatherworking^300^1292937^f
5vcd|Wildstalker's Gauntlets|c|n|||LArtisansTier|c^Leatherworking^300^1292938^f
5vce|Wildstalker's Spaulders|c|n|||LArtisansTier|c^Leatherworking^300^1292939^f
5vcf|Wildstalker's Greaves|c|n|||LArtisansTier|c^Leatherworking^300^1292940^f
5vcg|Manaflare Pants|c|n|||LArtisansTier|c^Tailoring^300^1292941^f
5vch|Manaflare Gloves|c|n|||LArtisansTier|c^Tailoring^300^1292942^f
5vci|Manaflare Mantle|c|n|||LArtisansTier|c^Tailoring^300^1292943^f
5vcj|Manaflare Boots|c|n|||LArtisansTier|c^Tailoring^300^1292944^f
5vck|Justice Leggings|c|n|||LArtisansTier|c^Blacksmithing^300^1292945^f
5vcl|Justice Gauntlets|c|n|||LArtisansTier|c^Blacksmithing^300^1292946^f
5vcm|Justice Spaulders|c|n|||LArtisansTier|c^Blacksmithing^300^1292947^f
5vcn|Justice Greaves|c|n|||LArtisansTier|c^Blacksmithing^300^1292948^f
5vco|Justice Legplates|c|n|||LArtisansTier|c^Blacksmithing^300^1292949^f
5vcp|Justice Gloves|c|n|||LArtisansTier|c^Blacksmithing^300^1292950^f
5vcq|Justice Epaulets|c|n|||LArtisansTier|c^Blacksmithing^300^1292951^f
5vcr|Justice Treads|c|n|||LArtisansTier|c^Blacksmithing^300^1292952^f
5vcs|Justice Legguards|c|n|||LArtisansTier|c^Blacksmithing^300^1292953^f
5vct|Justice Handguards|c|n|||LArtisansTier|c^Blacksmithing^300^1292954^f
5vcu|Justice Pauldrons|c|n|||LArtisansTier|c^Blacksmithing^300^1292955^f
5vcv|Justice Sabatons|c|n|||LArtisansTier|c^Blacksmithing^300^1292956^f
5vcw|Pants of Conviction|c|n|||LArtisansTier|c^Tailoring^300^1292957^f
5vcy|Mantle of Conviction|c|n|||LArtisansTier|c^Tailoring^300^1292959^f
5vcz|Treads of Conviction|c|n|||LArtisansTier|c^Tailoring^300^1292960^f
5vd0|Leggings of Conviction|c|n|||LArtisansTier|c^Tailoring^300^1292961^f
5vd1|Handguards of Conviction|c|n|||LArtisansTier|c^Tailoring^300^1292962^f
5vd2|Pauldrons of Conviction|c|n|||LArtisansTier|c^Tailoring^300^1292963^f
5vd3|Boots of Conviction|c|n|||LArtisansTier|c^Tailoring^300^1292964^f
5vd4|Grimstitch Pants|c|n|||LArtisansTier|c^Leatherworking^300^1292965^f
5vd5|Grimstitch Gloves|c|n|||LArtisansTier|c^Leatherworking^300^1292966^f
5vd6|Grimstitch Spaulders|c|n|||LArtisansTier|c^Leatherworking^300^1292967^f
5vd7|Grimstitch Boots|c|n|||LArtisansTier|c^Leatherworking^300^1292968^f
5vd8|Spiritcaller Leggings|c|n|||LArtisansTier|c^Leatherworking^300^1292969^f
5vd9|Spiritcaller Grips|c|n|||LArtisansTier|c^Leatherworking^300^1292970^f
5vda|Spiritcaller Spaulders|c|n|||LArtisansTier|c^Leatherworking^300^1292971^f
5vdb|Spiritcaller Treads|c|n|||LArtisansTier|c^Leatherworking^300^1292972^f
5vdc|Spiritcaller Pants|c|n|||LArtisansTier|c^Leatherworking^300^1292973^f
5vdd|Spiritcaller Gauntlets|c|n|||LArtisansTier|c^Leatherworking^300^1292974^f
5vde|Spiritcaller Epaulets|c|n|||LArtisansTier|c^Leatherworking^300^1292975^f
5vdf|Spiritcaller Greaves|c|n|||LArtisansTier|c^Leatherworking^300^1292976^f
5vdg|Demonheart Leggings|c|n|||LArtisansTier|c^Tailoring^300^1292977^f
5vdh|Demonheart Gloves|c|n|||LArtisansTier|c^Tailoring^300^1292978^f
5vdi|Demonheart Spaulders|c|n|||LArtisansTier|c^Tailoring^300^1292979^f
5vdj|Demonheart Boots|c|n|||LArtisansTier|c^Tailoring^300^1292980^f
5vdk|Legplates of Glory|c|n|||LArtisansTier|c^Blacksmithing^300^1292981^f
5vdl|Gauntlets of Glory|c|n|||LArtisansTier|c^Blacksmithing^300^1292982^f
5vdm|Shoulders of Glory|c|n|||LArtisansTier|c^Blacksmithing^300^1292983^f
5vdn|Greaves of Glory|c|n|||LArtisansTier|c^Blacksmithing^300^1292984^f
5vdo|Legguards of Glory|c|n|||LArtisansTier|c^Blacksmithing^300^1292985^f
5vdp|Handguards of Glory|c|n|||LArtisansTier|c^Blacksmithing^300^1292986^f
5vdq|Pauldrons of Glory|c|n|||LArtisansTier|c^Blacksmithing^300^1292987^f
5vdr|Sabatons of Glory|c|n|||LArtisansTier|c^Blacksmithing^300^1292988^f
5vg3|Staghide Drape|q|sn||||q^95611^Rites of Respect^54^^s^2482^73.3^81.8^k
5vga|Skullduggery Belt|dw|sn||||d^90^Grubbis^11.11^0^s~m^7361^Grubbis^0^s
5vgb|Irradiated Shield|dw|sn||||d^90^Grubbis^48.15^0^s~m^7361^Grubbis^0^s
5vh0|Thermaplugg Medal of Honor|dw|sn||||d^90^Crowd Pummeler 9-60^51.85^0^s~m^6229^Crowd Pummeler 9-60^0^s
5vha|Boar Signet|Q|sn||||q^1144^Willix the Importer^25^^s
5vhg|Quilboar Blaster|Q|sn||||q^1102^A Vengeful Fate^29^h^s^1456^36.3^59.8^k~q^1101^The Crone of the Kraul^29^a^s^1444^89.6^46.5^k
5vj9|Thornweaver Drape|dw|sn||||d^47^Roogug^24^0^s~m^6168^Roogug^0^s
5vjc|Roogug's Severed Head|dw|sn||||d^47^Roogug^40^0^s~m^6168^Roogug^0^s
5vjf|Geomancer Headdress|dw|sn||||d^47^Roogug^32^0^s~m^6168^Roogug^0^s
5vji|Death Prophet Spine|dw|sn||||d^47^Aggem Thorncurse^16.67^0^s~m^4424^Aggem Thorncurse^0^s
5vjj|Thorncursed Grips|dw|sn||||d^47^Aggem Thorncurse^46.67^0^s~m^4424^Aggem Thorncurse^0^s
5vjk|Quilrager Throwing Axe|dw|sn||||d^47^Agathelos the Raging^24.14^0^s~m^4422^Agathelos the Raging^0^s
5vjl|Quillord Mail Leggings|dw|sn||||d^47^Overlord Ramtusk^56.67^0^s~m^4420^Overlord Ramtusk^0^s
5vk0|Premier Scalemail Walkers|v|sn||||V^12777^0^^s
5vk1|Premier Flatmail Grips|v|sn||||V^12777^0^^s
5vk2|Premier Scalemail Helm|v|sn||||V^12777^0^^s
5vk3|Premier Scalemail Chestpiece|v|sn||||V^12777^0^^s
5vk4|Premier Flatmail Leggings|v|sn||||V^12777^0^^s
5vk5|Premier Flatmail Shoulders|v|sn||||V^12777^0^^s
5vk6|Premier Flatmail Wristguards|v|sn||||V^12777^0^^s
5vk7|Premier Knight-Champion's Flatmail Boots|p|n|a|272538||p^9^a^c
5vk8|Premier Lieutenant Commander's Flatmail Gauntlets|p|n|a|272539||p^10^a^c
5vk9|Premier Knight-Captain's Flatmail Waistband|p|n|a|272540||p^8^a^c
5vka|Premier Knight-Captain's Flatmail Bracers|p|n|a|272541||p^8^a^c
5vkb|Premier Field Marshal's Flatmail Armor|p|n|a|272542||p^13^a^c
5vkc|Premier Field Marshal's Flatmail Helm|p|n|a|272543||p^13^a^c
5vkd|Premier Marshal's Flatmail Leggings|p|n|a|272544||p^12^a^c
5vke|Premier Marshal's Flatmail Spaulders|p|n|a|272545||p^12^a^c
5vkg|Premier Flatmail Greaves|v|sn||||V^12777^0^^s
5vkh|Premier Scalemail Vices|v|sn||||V^12777^0^^s
5vki|Premier Flatmail Hauberk|v|sn||||V^12777^0^^s
5vkj|Premier Scalemail Legguards|v|sn||||V^12777^0^^s
5vkk|Premier Flatmail Headguard|v|sn||||V^12777^0^^s
5vkl|Premier Scalemail Pauldrons|v|sn||||V^12777^0^^s
5vkm|Premier Knight-Champion's Scalemail Boots|p|n|a|273336||p^9^a^c
5vkn|Premier Lieutenant Commander's Scalemail Gauntlets|p|n|a|273337||p^10^a^c
5vko|Premier Knight-Captain's Scalemail Waistband|p|n|a|273338||p^8^a^c
5vkp|Premier Knight-Captain's Scalemail Bracers|p|n|a|273339||p^8^a^c
5vkq|Premier Field Marshal's Scalemail Armor|p|n|a|273340||p^13^a^c
5vkr|Premier Field Marshal's Scalemail Helm|p|n|a|273341||p^13^a^c
5vks|Premier Marshal's Scalemail Leggings|p|n|a|273342||p^12^a^c
5vkt|Premier Marshal's Scalemail Spaulders|p|n|a|273343||p^12^a^c
5vku|Premier Knight-Champion's Linkmail Boots|p|n|a|273344||p^9^a^c
5vkv|Premier Lieutenant Commander's Linkmail Gauntlets|p|n|a|273345||p^10^a^c
5vkw|Premier Knight-Captain's Linkmail Waistband|p|n|a|273346||p^8^a^c
5vkx|Premier Knight-Captain's Linkmail Bracers|p|n|a|273347||p^8^a^c
5vky|Premier Field Marshal's Linkmail Armor|p|n|a|273348||p^13^a^c
5vkz|Premier Field Marshal's Linkmail Helm|p|n|a|273349||p^13^a^c
5vl0|Premier Marshal's Linkmail Leggings|p|n|a|273350||p^12^a^c
5vl1|Premier Marshal's Linkmail Spaulders|p|n|a|273351||p^12^a^c
5vl2|Premier Flatmail Girdle|v|sn||||V^12777^0^^s
5vl3|Premier Scalemail Wristguards|v|sn||||V^12777^0^^s
5vl5|Premier Linkmail Walkers|v|sn||||V^12777^0^^s
5vl6|Premier Linkmail Helm|v|sn||||V^12777^0^^s
5vl7|Premier Linkmail Chestpiece|v|sn||||V^12777^0^^s
5vl8|Premier Linkmail Vices|v|sn||||V^12777^0^^s
5vl9|Premier Linkmail Legguards|v|sn||||V^12777^0^^s
5vla|Premier Linkmail Pauldrons|v|sn||||V^12777^0^^s
5vlb|Premier Linkmail Wristguards|v|sn||||V^12777^0^^s
5vlc|Premier Linkmail Girdle|v|sn||||V^12777^0^^s
5vld|Premier Scalemail Girdle|v|sn||||V^12777^0^^s
5vle|Premier Scaled Sabatons|v|sn||||V^12792^0^^s
5vlf|Premier Scaled Gauntlets|v|sn||||V^12792^0^^s
5vlg|Premier Scaled Cinch|v|sn||||V^12792^0^^s
5vlh|Premier Scaled Armsplints|v|sn||||V^12792^0^^s
5vli|Premier Scaled Breastplate|v|sn||||V^12792^0^^s
5vlj|Premier Scaled Headguard|v|sn||||V^12792^0^^s
5vlk|Premier Scaled Leggings|v|sn||||V^12792^0^^s
5vll|Premier Scaled Shoulders|v|sn||||V^12792^0^^s
5vlm|Premier Legionnaire's Scaled Armguards|p||h|272778||p^8^h^c
5vln|Premier Legionnaire's Scaled Belt|p||h|272779||p^8^h^c
5vlo|Premier Champion's Scaled Gloves|p||h|272780||p^10^h^c
5vlp|Premier Centurion's Scaled Boots|p||h|272781||p^9^h^c
5vlq|Premier Warlord's Scaled Chestplate|p||h|272782||p^13^h^c
5vlr|Premier Warlord's Scaled Faceguard|p||h|272783||p^13^h^c
5vls|Premier General's Scaled Legplates|p||h|272784||p^12^h^c
5vlt|Premier General's Scaled Pauldrons|p||h|272785||p^12^h^c
5vlw|Premier Lamellar Breastplate|v|sn||||V^12792^0^^s
5vlx|Premier Lamellar Leggings|v|sn||||V^12792^0^^s
5vly|Premier Lamellar Headguard|v|sn||||V^12792^0^^s
5vlz|Premier Lamellar Shoulders|v|sn||||V^12792^0^^s
5vm0|Premier Legionnaire's Lamellar Armguards|p||h|273327||p^8^h^c
5vm1|Premier Legionnaire's Lamellar Belt|p||h|273328||p^8^h^c
5vm2|Premier Champion's Lamellar Gloves|p||h|273329||p^10^h^c
5vm3|Premier Centurion's Lamellar Boots|p||h|273330||p^9^h^c
5vm4|Premier Warlord's Lamellar Chestplate|p||h|273331||p^13^h^c
5vm5|Premier Warlord's Lamellar Faceguard|p||h|273332||p^13^h^c
5vm6|Premier General's Lamellar Legplates|p||h|273333||p^12^h^c
5vm7|Premier General's Lamellar Pauldrons|p||h|273334||p^12^h^c
5vm8|Premier Lamellar Gauntlets|v|sn||||V^12792^0^^s
5vm9|Premier Lamellar Armsplints|v|sn||||V^12792^0^^s
5vma|Premier Lamellar Sabatons|v|sn||||V^12792^0^^s
5vmb|Premier Lamellar Cinch|v|sn||||V^12792^0^^s
5vmh|Brush Cutter|q|sn||||q^91923^Celastrus the Bitter^54^^s
5vmm|Weed Whacker|q|sn||||q^91923^Celastrus the Bitter^54^^s
5vn6|Painwalker Buckler|dw|sn||||d^189^Interrogator Vishas^15.38^0^s~m^3983^Interrogator Vishas^0^s
5vn7|Polished Skullcap|dw|sn||||d^189^Bloodmage Thalnos^29.73^0^s~m^4543^Bloodmage Thalnos^0^s
5vn8|Houndmaster Boomerang|dw|sn||||d^189^Houndmaster Loksey^7.69^0^s~m^3974^Houndmaster Loksey^0^s
5vn9|Spellsever Crossbow|dw|sn||||d^189^Arcanist Doan^26.09^0^s~m^6487^Arcanist Doan^0^s
5vna|Library Walkers|dw|sn||||d^189^Arcanist Doan^43.48^0^s~m^6487^Arcanist Doan^0^s
5vnb|Band of Crimson Light|dw|sn||||d^189^Herod^20^0^s~m^3975^Herod^0^s
5vpo|Decaying Flesh Bands|dw|sn||||d^129^Plaguemaw the Rotting^33.33^0^s~m^7356^Plaguemaw the Rotting^0^s
5vpp|Coldbringer Spine|dw|sn||||d^129^Amnennar the Coldbringer^60^0^s~m^7358^Amnennar the Coldbringer^0^s
5vpr|Kanai's Knife|q|sn||||q^96558^Quest 96558^56^^s^2482^27.5^50.9^k
5vps|Illegible Dogtags|q|sn||||q^96558^Quest 96558^56^^s^2482^27.5^50.9^k
5vpt|Abomination Chain|dw|sn||||d^129^Glutton^70^0^s~m^8567^Glutton^0^s
5vpu|Toy Soldier|q|sn||||q^96558^Quest 96558^56^^s^2482^27.5^50.9^k
5vqp|Barkskin Baubles|v|sn||||V^256629^0^^s
5vqq|Burrow Barricade|v|sn||||V^256629^0^^s
5vqr|Bear Poking Stick|v|sn||||V^256629^0^^s
5vqs|Wisepaw Totem|v|sn||||V^256629^0^^s
5vqx|White Obsidian Wand|dw|sn||||d^70^Obsidian Sentinel^25^0^s~m^7023^Obsidian Sentinel^0^s
5vr0|Dark Golem Breastplate|dw|sn||||d^70^Obsidian Sentinel^18.75^0^s~m^7023^Obsidian Sentinel^0^s
5vr2|Rock Sentinel Slicer|dw|sn||||d^70^Obsidian Sentinel^50^0^s~m^7023^Obsidian Sentinel^0^s
5vr3|Sandstorm Staff|dw|sn||||d^70^Ancient Stone Keeper^22.22^0^s~m^7206^Ancient Stone Keeper^0^s
5vr4|Stone Keeper Spire|dw|sn||||d^70^Archaedas^61.11^0^s~m^2748^Archaedas^0^s
5vsk|Axe of Inevitable Ruin|dw|sn||||d^70^Ironaya^12.5^0^s~m^7228^Ironaya^0^s
5vsl|Axe of Lingering Dread|dw|sn||||d^70^Obsidian Sentinel^6.25^0^s~m^7023^Obsidian Sentinel^0^s
5vsq|Centaur Hoofwarmers|c|n||||c^Leatherworking^165^1294289^f
5vvq|Bloodslash Axe|w|sn||||m^258905^NPC 258905^0^s
5vvr|Oathbound Bracers|w|sn||||m^258905^NPC 258905^0^s
5vvs|Berserker Shackles|w|sn||||m^258905^NPC 258905^0^s
5vvt|Harpoon of Command|w|sn||||m^258924^NPC 258924^0^s
5vvu|Brinebelly Leggings|w|sn||||m^258924^NPC 258924^0^s
5vvv|Dreadfrost Saber|w|sn||||m^260042^NPC 260042^0^s
5vvw|Frosty Blunderbuss|w|sn||||m^260042^NPC 260042^0^s
5vvx|Briny Sash|w|sn||||m^260042^NPC 260042^0^s
5vvy|Bloodspine Staff|w|sn||||m^260202^NPC 260202^0^s
5vvz|Viscera Spaulders|w|sn||||m^260202^NPC 260202^0^s
5vw0|Maw of Min'loth|w|sn||||m^260243^NPC 260243^0^s
5vw1|Serpentbane Crown|w|sn||||m^260243^NPC 260243^0^s
5vw2|Ritual-Binder's Gloves|w|sn||||m^260243^NPC 260243^0^s
5vw3|Robe of the Drowned|w|sn||||m^263886^NPC 263886^0^s
5vw4|Waterlogged Burial Shroud|w|sn||||m^263886^NPC 263886^0^s
5vw5|Priestess Cloak|w|sn||||m^258924^NPC 258924^0^s
5vw6|Knucklebone Ring|w|sn||||m^260202^NPC 260202^0^s
5vwu|Sandfury Pauldrons|dw|sn||||d^209^Theka the Martyr^29.17^0^s~m^7272^Theka the Martyr^0^s
5vwv|Sacrificial Chain Vest|dw|sn||||d^209^Theka the Martyr^33.33^0^s~m^7272^Theka the Martyr^0^s
5vwx|Theka's Last Breath|dw|sn||||d^209^Theka the Martyr^37.5^0^s~m^7272^Theka the Martyr^0^s
5vwy|Blood Ritual Ring|dw|sn||||d^209^Witch Doctor Zum'rah^27.27^0^s~m^7271^Witch Doctor Zum'rah^0^s
5vwz|Gutcutter Hatchet|dw|sn||||d^209^Nekrum Gutchewer^31.25^0^s~d^209^Shadowpriest Sezz'ziz^22.22^0^s
5vx0|Undying Headdress|dw|sn||||d^209^Nekrum Gutchewer^31.25^0^s~d^209^Shadowpriest Sezz'ziz^22.22^0^s
5vx1|Desert Ziggurat Drape|dw|sn||||d^209^Nekrum Gutchewer^37.5^0^s~d^209^Shadowpriest Sezz'ziz^11.11^0^s
5vx2|Arch of the Covenant|dw|sn||||d^209^Nekrum Gutchewer^25^0^s~d^209^Shadowpriest Sezz'ziz^22.22^0^s
5vx3|Farraki Kris|dw|sn||||d^209^Shadowpriest Sezz'ziz^22.22^0^s~d^209^Nekrum Gutchewer^18.75^0^s
5vx7|Zealot Plate|dw|sn||||d^209^Hydromancer Velratha^27.27^0^s~m^7795^Hydromancer Velratha^0^s
5vx8|Wall of Water|dw|sn||||d^209^Hydromancer Velratha^36.36^0^s~m^7795^Hydromancer Velratha^0^s
5vx9|Deep Ritual Girdle|dw|sn||||d^209^Hydromancer Velratha^36.36^0^s~m^7795^Hydromancer Velratha^0^s
5vxa|Sandfury Guillotine|dw|sn||||d^209^Chief Ukorz Sandscalp^36.84^0^s~m^7797^Ruuzlu^0^s
5vxb|Peacekeeper Wand|dw|sn||||d^209^Chief Ukorz Sandscalp^31.58^0^s~m^7797^Ruuzlu^0^s
5vxd|Hydra Leather Legs|dw|sn||||d^209^Gahz'rilla^37.5^0^s~m^7273^Gahz'rilla^0^s
5vxe|Dune Hacker|Rd|sn||||d^209^^0^0^s~R^10082^Zerillis^0^s
5vxf|Bloodsand Belt|Rd|sn||||d^209^Hydromancer Velratha^4.55^0^s~R^10080^Sandarr Dunereaver^0^s
5vxg|Sandarr's Shoulders|Rd|sn||||d^209^^0^0^s~R^10080^Sandarr Dunereaver^0^s
5vz2|Lost Veteran's Sabatons|u|n||||
5vz3|Forgotten Trompers|u|n||||
5vz4|Abandoned Boots|u|n||||
5vz5|Tattered Sandals|q|sn||||q^95769^Threading a Solution^54^^s^2482^13.7^53.2^k
5vzo|Quilted Cloak|ev|sn||||V^265574^4068^^s~r^470^4^Ratchet^f
5vzp|Rumpled Kilt|ev|sn||||V^265574^5445^^s~r^470^4^Ratchet^f
5vzq|Ratchet Wristwraps|ev|sn||||V^265574^3442^^s~r^470^4^Ratchet^f
5vzr|Defective Samophlange|ev|sn||||V^265574^6581^^s~r^470^5^Ratchet^f
5vzs|Barrens Basher|ev|sn||||V^265574^16516^^s~r^470^5^Ratchet^f
5vzt|Deckswabber's Mitts|ev|sn||||V^265575^11042^^s~r^21^4^Booty Bay^f
5vzu|Sea Giant's Toe Ring|ev|sn||||V^265575^14775^^s~r^21^4^Booty Bay^f
5vzv|Soggy Boots|ev|sn||||V^265575^10322^^s~r^21^4^Booty Bay^f
5vzw|Booty Bay Bruiser's Buckshot|ev|sn||||V^265575^31088^^s~r^21^5^Booty Bay^f
5vzx|Souvenir Sea Shell|ev|sn||||V^265575^16643^^s~r^21^5^Booty Bay^f
5vzy|Reflective Wristguards|ev|sn||||V^265576^27439^^s~r^369^4^Gadgetzan^f
5vzz|Sunburn Spaulders|ev|sn||||V^265576^29423^^s~r^369^4^Gadgetzan^f
5w00|Sandstorm Cover|ev|sn||||V^265576^23565^^s~r^369^4^Gadgetzan^f
5w01|Jhordy's Misplaced Screwdriver|ev|sn||||V^265576^94614^^s~r^369^5^Gadgetzan^f
5w02|Suspicious Spare Part|ev|sn||||V^265576^37989^^s~r^369^5^Gadgetzan^f
5w03|Steamwheedle Grips|ev|sn||||V^265577^30955^^s~r^577^4^Everlook^f
5w04|Impractical Headwarmer|ev|sn||||V^265577^58416^^s~r^577^4^Everlook^f
5w05|Substandard Belt Chain|ev|sn||||V^265577^46779^^s~r^577^4^Everlook^f
5w06|Coldmetal Guard|ev|sn||||V^265577^109560^^s~r^577^4^Everlook^f
5w4j|Sacristan Band|q|sn||||q^95615^In Memoriam^36^^s^2548^61.8^83.2^k
5w4k|Verger Greaves|q|sn||||q^95615^In Memoriam^36^^s^2548^61.8^83.2^k
5w4n|Neophyte's Wand|q|sn||||q^94877^Saving Sunnyglade^36^^s^2548^66.6^81^k
5w4o|Twilight Carver|q|sn||||q^94877^Saving Sunnyglade^36^^s^2548^66.6^81^k
5w4w|Curly's Chopper|q|sn||||q^94861^Helping Hands^36^^s^2548^41.3^64.5^k
5w4z|Fur-Lined Bracers|q|sn||||q^95913^Fit for a Princess^36^^s^2548^63.8^82.3^k
5w50|Coyote Hide Wraps|q|sn||||q^95913^Fit for a Princess^36^^s^2548^63.8^82.3^k
5w56|Gnollhide Tunic|q|sn||||q^94679^Snargl's Snout^36^^s^2548^39.5^74.7^k
5w57|Southern Watch Leggings|q|sn||||q^94679^Snargl's Snout^36^^s^2548^39.5^74.7^k
5w58|Unbalanced Fighting Stick|q|sn||||q^94679^Snargl's Snout^36^^s^2548^39.5^74.7^k
5w59|Bristle Hills Mystic Robe|q|sn||||q^94679^Snargl's Snout^36^^s^2548^39.5^74.7^k
5w5a|Bristlepelt Vest|q|sn||||q^94533^Snargl's Snout^36^^s^2548^60.5^47.8^k
5w5b|Gnoll Crusher Leggings|q|sn||||q^94533^Snargl's Snout^36^^s^2548^60.5^47.8^k
5w5c|Bloodsnout Striker|q|sn||||q^94533^Snargl's Snout^36^^s^2548^60.5^47.8^k
5w5e|Gnollblood Robe|q|sn||||q^94533^Snargl's Snout^36^^s^2548^60.5^47.8^k
5w5g|Bottle of Powderfuse Port|q|sn||||q^95267^The Monster Surfaces^38^^s^2548^79.9^52.5^k
5w5k|Jom-jom's Gabbar|q|sn||||q^94556^Jom-jom's Escape^37^^s^2548^73.4^24.7^k
5w5n|Clobrok's Block Rock|q|sn||||q^94556^Jom-jom's Escape^37^^s^2548^73.4^24.7^k
5w5p|Lumber Luggers|q|sn||||q^96009^High Stakes^36^^s^2548^63.3^80.6^k
5w5r|Farholde Horns|q|sn||||q^95064^Preventative Measures^36^^s^2548^59.5^63.9^k
5w5t|Brute Slayer Band|q|sn||||q^95064^Preventative Measures^36^^s^2548^59.5^63.9^k
5w5u|Crocskin Waders|q|sn||||q^95992^WANTED: Ghostmaw^38^^s^2548^59.5^47^k~q^95991^WANTED: Ghostmaw^38^^s^2548^65.6^80.8^k
5w60|Premier Senior Sergeant's Insignia|pv||h|274969||V^12793^0^^s
5w61|Premier Master Sergeant's Insignia|pv|sn|a|274968||V^32333^0^^s~p^4^a^c
5w6r|Slavecrusher Scepter|w|sn||||m^258966^NPC 258966^0^s
5w6s|Resistance Breaker Spaulder|w|sn||||m^258966^NPC 258966^0^s
5w6t|Chain of Binding|w|sn||||m^258966^NPC 258966^0^s
5w6u|Shadowlight Athame|w|sn||||m^258972^NPC 258972^0^s
5w6v|Shadecaster's Leggings|w|sn||||m^258972^NPC 258972^0^s
5w6w|Zarmok's Plated Signet|w|sn||||m^258972^NPC 258972^0^s
5w6x|Bloodied Gutslicer|w|sn||||m^259281^NPC 259281^0^s
5w6y|War Handler's Gaze|w|sn||||m^259281^NPC 259281^0^s
5w6z|Worgbinder's Treads|w|sn||||m^259281^NPC 259281^0^s
5w70|Chain of the Corruptor|w|sn||||m^258964^NPC 258964^0^s
5w71|Krol'dok Warplate Chest|w|sn||||m^258964^NPC 258964^0^s
5w72|Krol'dok Warplate Helmet|w|sn||||m^258964^NPC 258964^0^s
5w73|Mugg's Jabber|w|sn||||m^258968^NPC 258968^0^s
5w74|Mugg's Crosser|w|sn||||m^258968^NPC 258968^0^s
5w75|Emblem of Slamming|w|sn||||m^258968^NPC 258968^0^s
5w76|Strongly Scented Hood|w|sn||||m^258968^NPC 258968^0^s
5w77|Thud Hammer|q|sn||||q^95433^Death to the Executioner^41^^s^2548^27.4^36.9^k
5w7h|Prisoner Handwraps|q|sn||||q^94927^Dunston Checks Out^39^^s
5w7j|Bolder'ok Loincloth|q|sn||||q^94927^Dunston Checks Out^39^^s
5w7l|Dunston's Ogre Duster|q|sn||||q^94927^Dunston Checks Out^39^^s
5w7o|Twilight Mine Light|q|sn||||q^96015^A Miner Problem^38^^s
5w7w|Pauldron of Order|q|sn|a|||q^94926^Quest 94926^40^a^s
5w80|Head-Harvest Crossbow|u|n||||
5w81|Bloodied Sash|u|n||||
5w83|Bloodmaster's Ring|q|sn||||q^95063^Bloodmaster's Ring^40^^s^2548^65.6^21.3^k
5w84|Bloodsport Band|q|sn||||q^95063^Bloodmaster's Ring^40^^s^2548^65.6^21.3^k
5w85|Ogre Horn Ring|q|sn||||q^95063^Bloodmaster's Ring^40^^s^2548^65.6^21.3^k
5w86|Twilight Overlord Drape|q|sn||||q^94890^Bring Me His Head^41^^s^2548^30.7^49.1^k
5w89|Farholde Bastion|q|sn||||q^94890^Bring Me His Head^41^^s^2548^30.7^49.1^k
5w8a|Cloak of the Cult|q|sn||||q^94768^Bring Me His Head^41^^s^2548^33.4^38^k
5w8b|Twilight Barrier|q|sn||||q^94768^Bring Me His Head^41^^s^2548^33.4^38^k
5w8c|Orc Bone Bow|q|sn||||q^95066^The Rog'mar Situation^36^^s^2548^59.5^63.9^k
5wey|Stormforged Protector|q|sn||||q^94003^The Skybreaker Bulwark^10^^s^2521^59.8^72.8^k
5wez|Staff of the Deeproar|u|n||||
5wf1|Barkskin Scepter|u|n||||
5wf4|Deadwood Boomstick|u|n||||
5whq|Shallow Bindings|u|n||||
5wiy|Murkborn Girdle|u|n||||
5wj1|Premier Silken Sash|v|sn||||V^12792^0^^s
5wj2|Greaves of Mourning|q|sn||||q^92449^Blight No More^54^^s^2482^15.6^54.7^k
5wj3|Blunderflame Bone Bow|q|sn||||q^95027^Feathers in Flight^54^^s^2482^15.6^50.2^k
5wno|Venomspew Gloves|c|n||||c^Tailoring^285^1297120^f
5wnp|Venomspew Cord|c|n||||c^Tailoring^290^1297121^f
5wnq|Venomspew Footpads|c|n||||c^Tailoring^295^1297122^f
5wnr|Swarmtender's Gloves|c|n||||c^Tailoring^285^1297123^f
5wns|Swarmtender's Cord|c|n||||c^Tailoring^290^1297124^f
5wnt|Swarmtender's Footpads|c|n||||c^Tailoring^295^1297125^f
5wnw|Bileblister Boots|c|n||||c^Leatherworking^295^1297128^f
5wnx|Hivethrasher's Claws|c|n||||c^Leatherworking^285^1297129^f
5wnz|Hivethrasher's Boots|c|n||||c^Leatherworking^295^1297131^f
5wo0|Scalegut Clenchers|c|n||||c^Leatherworking^285^1297132^f
5wo1|Scalegut Belt|c|n||||c^Leatherworking^290^1297133^f
5wo2|Scalegut Treaders|c|n||||c^Leatherworking^295^1297134^f
5wo4|Broodwatcher's Belt|c|n||||c^Leatherworking^290^1297136^f
5wo5|Broodwatcher's Treaders|c|n||||c^Leatherworking^295^1297137^f
5wo6|Goregasher Grips|c|n||||c^Blacksmithing^285^1297138^f
5wo7|Goregasher Support|c|n||||c^Blacksmithing^290^1297139^f
5wo8|Goregasher Stompers|c|n||||c^Blacksmithing^295^1297140^f
5woa|Clutchlord's Support|c|n||||c^Blacksmithing^290^1297142^f
5wob|Clutchlord's Stompers|c|n||||c^Blacksmithing^295^1297143^f
5woe|Depleted Eye of Influence|q|sn||||q^96003^Drawing Down the Malevolent^55^^s^2482^43.8^32.3^k
5wov|Cleansed Ritual Kris|q|sn||||q^92533^Twisted Tools^56^^s^2482^69^47.4^k
5wow|Purified Gnarlybark Staff|q|sn||||q^92533^Twisted Tools^56^^s^2482^69^47.4^k
5wpe|Whitemane's Plateau|q|sn||||q^93127^Summit Sentries^55^^s^2482^68.9^50.4^k
5wpg|Summit Drape|q|sn||||q^93127^Summit Sentries^55^^s^2482^68.9^50.4^k
5wpx|Stormwind Intelligence Seal|q|sn|a|||q^96676^Unsealing Blackthorne Pact^54^a^s^1453^78.5^70.7^k
5wqa|Yaely's Mending Tool|q|sn||||q^92329^Drum Up Trouble^55^^s^2482^60.2^61.4^k
5wqc|Glaive Thrower Muffler|q|sn||||q^92329^Drum Up Trouble^55^^s^2482^60.2^61.4^k
5wqd|Copper Plated Pipe|q|sn||||q^92329^Drum Up Trouble^55^^s^2482^60.2^61.4^k
5wqk|Ghansurok Hide Tunic|q|sn||||q^93444^Bait the Beast^56^^s^2482^68.6^44.2^k
5wqn|Chimaera Wing Cape|q|sn||||q^93444^Bait the Beast^56^^s^2482^68.6^44.2^k
5wqr|Rocket Pilot Gloves|q|sn||||q^93383^Contents Under Pressure^54^^s^2482^25.5^74.6^k
5wqx|Rocketeer Leggings|q|sn||||q^93383^Contents Under Pressure^54^^s^2482^25.5^74.6^k
5wrc|Horn of Ve'han|q|sn||||q^93848^Work Well Done^55^^s^2482^68.9^50.5^k
5wrd|Hermit's Pauldron|q|sn||||q^93848^Work Well Done^55^^s^2482^68.9^50.5^k
5wre|Jereman's Bauble|q|sn||||q^99670^Return to Jereman^55^^s
5wrf|Wild Wristguards|q|sn||||q^93848^Work Well Done^55^^s^2482^68.9^50.5^k
5wrg|Ring of Nature's Cycles|q|sn||||q^93848^Work Well Done^55^^s^2482^68.9^50.5^k
5wrh|Ketharas' Linked Belt|q|sn||||q^93848^Work Well Done^55^^s^2482^68.9^50.5^k
5wri|Demonbane Blade|q|sn||||q^91794^Flags of Our Forebears^54^^s^2482^13.7^53.1^k
5wts|Wardcleaver|u|n||||
5wtv|Wool-Stitched Waistband|q|sn||||q^96674^Ewe Wandered Off^54^^s^2482^15.8^52.8^k
5wtz|Highfeather Bangle|q|sn||||q^96252^Tarnished Treasures^55^^s
5wu0|Crowfeather Tunic|q|sn||||q^95316^The Experimental Method^54^^s^2482^48.2^85.8^k
5wu4|Acolyte Blade|q|sn||||q^95318^Taste of Ash^54^^s
5wu5|Felflick's Fire Flicker|q|sn||||q^96322^A Revenge Now Bitter^54^^s^2482^49.3^77.2^k
5wu6|Dirtwalker Pendant|q|sn||||q^96322^A Revenge Now Bitter^54^^s^2482^49.3^77.2^k
5wuw|Putridus Wall|dw|sn||||d^349^Lord Vyletongue^33.33^0^s~m^12236^Lord Vyletongue^0^s
5wxs|Initiate's Signet of Ferocity|e|n|||LWatchersRing|r^2819^4^The Watchers^f
5wxt|Initiate's Signet of Brilliance|e|n|||LWatchersRing|r^2819^4^The Watchers^f
5wxu|Initiate's Signet of Resolve|e|n|||LWatchersRing|r^2819^4^The Watchers^f
5wxv|Initiate's Signet of Vigilance|e|n|||LWatchersRing|r^2819^4^The Watchers^f
5wxw|Tracker's Signet of Ferocity|e|n|||LWatchersRing|r^2819^5^The Watchers^f
5wxx|Tracker's Signet of Brilliance|e|n|||LWatchersRing|r^2819^5^The Watchers^f
5wxy|Tracker's Signet of Resolve|e|n|||LWatchersRing|r^2819^5^The Watchers^f
5wxz|Tracker's Signet of Vigilance|e|n|||LWatchersRing|r^2819^5^The Watchers^f
5wy0|Watcher's Signet of Ferocity|e|n|||LWatchersRing|r^2819^6^The Watchers^f
5wy1|Watcher's Signet of Brilliance|e|n|||LWatchersRing|r^2819^6^The Watchers^f
5wy3|Watcher's Signet of Resolve|e|n|||LWatchersRing|r^2819^6^The Watchers^f
5wy4|Watcher's Signet of Vigilance|e|n|||LWatchersRing|r^2819^6^The Watchers^f
5wy5|Warden's Signet of Ferocity|e|n|||LWatchersRing|r^2819^7^The Watchers^f
5wy6|Warden's Signet of Brilliance|e|n|||LWatchersRing|r^2819^7^The Watchers^f
5wy7|Warden's Signet of Resolve|e|n|||LWatchersRing|r^2819^7^The Watchers^f
5wy8|Warden's Signet of Vigilance|e|n|||LWatchersRing|r^2819^7^The Watchers^f
5x0l|Gravetoll Gavel|w|sn||||m^10433^Marduk Blackpool^0^s
5x0n|The Black Helm|w|sn||||m^10433^Marduk Blackpool^0^s
5x0o|Soulwoven Drape|u|n||||
5x0p|Band of the Damned|w|sn||||m^10432^Vectus^0^s
5x1l|Scoutmaster's Eyepatch|q|sn||||q^95882^WANTED: Scoutmaster Vargas^38^^s
5x48|Crawler's Clackers|ev|sn||||V^255897^27439^^s~r^2827^4^Powderfuse^f
5x49|Misplaced Pantaloons|ev|sn||||V^255897^47136^^s~r^2827^4^Powderfuse^f
5x4a|Disengagement Ring|ev|sn||||V^255897^31544^^s~r^2827^4^Powderfuse^f
5x4b|Primitive Fishing Pole|ev|sn||||V^255897^118729^^s~r^2827^5^Powderfuse^f
5x4c|Thrash's Trash|ev|sn||||V^255897^61019^^s~r^2827^5^Powderfuse^f
5x6a|Surfer Shoes|v|sn||||V^15078^0^^s
5x7w|Abigail's Hope|q|sn|h|||q^97007^Quest 97007^54^h^s^1458^69.6^43.3^k
5x7x|Sawyer Family Seal|q|sn|h|||q^97007^Quest 97007^54^h^s^1458^69.6^43.3^k
5x7y|Hand-Hewn Buckler|q|sn|h|||q^97007^Quest 97007^54^h^s^1458^69.6^43.3^k
5x7z|Polished Doomguard Edge|q|sn||||q^96983^Yashiro's Windwalk^56^^s^2482^49.3^32.7^k
5x80|Yashiro's Spirit Bead|q|sn||||q^96983^Yashiro's Windwalk^56^^s^2482^49.3^32.7^k
5x81|Thaelemaches' Talisman|q|sn||||q^97010^Blind Vengeance^56^^s^2482^63.3^25.9^k
5x82|Claw of Shalla'kal|q|sn||||q^93615^Kits and Cats^54^^s^2482^31.4^50.3^k
5x83|Cured Staghide Leggings|q|sn||||q^93617^Prey and Predator^54^^s^2482^28.6^43.1^k
5x84|Blademaster Hakama|u|n||||
5x85|Plaguecrusher Greaves|q|sn||||q^95026^Blight No More^54^^s^2482^13.9^54.8^k
5x9m|Luxurious Smoking Jacket|dw|sn||||d^329^Ezra Grimm^50^0^s~m^11058^Fras Siabi^0^s
5x9n|Grimm's Packing Gloves|dw|sn||||d^329^Ezra Grimm^50^0^s~d^33^^0^0^s
5x9o|Ezra's Seal of Authenticity|w|sn||||m^11058^Fras Siabi^0^s
5x9p|Hand of the Zealous|dw|sn||||d^329^Malor the Zealous^0^0^s~m^11032^Malor the Zealous^0^s
5x9q|Scarlet Malice|dw|sn||||d^329^Malor the Zealous^70^0^s~m^11032^Malor the Zealous^0^s
5x9r|Plate of the Scarlet Bastion|dw|sn||||d^329^Malor the Zealous^30^0^s~m^11032^Malor the Zealous^0^s
5x9v|Scarlet Bonebreaker|dw|sn||||d^329^Crimson Hammersmith^33.33^0^s~m^11120^Crimson Hammersmith^0^s
5x9w|Masterwork Crimson Hammer|dw|sn||||d^329^Crimson Hammersmith^44.44^0^s~m^11120^Crimson Hammersmith^0^s
5xab|Lightcrest Hammer|dw|sn||||d^329^Crimson Hammersmith^22.22^0^s~d^33^^0^0^s
5xaq|Black Guard Skullcap|dw|sn||||d^329^Black Guard Swordsmith^44.44^0^s~m^11121^Black Guard Swordsmith^0^s
5xbc|Plague Defiled Buckler|dw|sn||||d^329^Black Guard Swordsmith^33.33^0^s~m^11121^Black Guard Swordsmith^0^s
5xdm|Spiritcaller Kilt|c|n|||LArtisansTier|c^Leatherworking^300^1299914^f
5xdn|Spiritcaller Gloves|c|n|||LArtisansTier|c^Leatherworking^300^1299915^f
5xdo|Spiritcaller Mantle|c|n|||LArtisansTier|c^Leatherworking^300^1299916^f
5xdp|Spiritcaller Boots|c|n|||LArtisansTier|c^Leatherworking^300^1299917^f
5xg7|Coldflame Saber|u|n||||
5xg8|Wit's Edge|u|n||||
5xhp|Militia Bow|q|sn|a|||q^91777^Rare Books^2^a^s^1429^42.1^66^k
5xhy|Captain Sander's Lucky Shooter|u|sn||||
5xhz|Harvester's Pestslayer|q|sn|a|||q^9^The Killing Fields^10^a^s^1436^56^31.2^k
5xio|Criminal's Pauldrons|q|sn|h|||q^549^WANTED: Syndicate Personnel^17^h^s^1424^62.6^20.7^k
5xiq|Gnoll Shackles|q|sn|h|||q^442^Assault on Fenris Isle^19^h^s
5xir|Wise Gauntlets|q|sn|h|||q^451^A Recipe For Death^13^h^s^1421^42.9^40.9^k
5xis|Trophy Belt|q|sn|h|||q^501^Elixir of Pain^21^h^s^1424^61.5^19.2^k
5xiv|Glistening Stompers|q|sn|h|||q^515^Elixir of Agony^25^h^s^1458^48.7^69.4^k
5xj0|Alcaz Willcrusher|w|sn||||m^255391^NPC 255391^0^s
5xj1|Grips of Control|w|sn||||m^255391^NPC 255391^0^s
5xj2|Wrex's Pinky Ring|w|sn||||m^255391^NPC 255391^0^s
5xj3|Tidesong Wand|w|sn||||m^255997^NPC 255997^0^s
5xj4|Seascale Bracers|w|sn||||m^255997^NPC 255997^0^s
5xj5|Cloak of the Tidemistress|w|sn||||m^255997^NPC 255997^0^s
5xj6|Katerina's Shanker|w|sn||||m^257016^NPC 257016^0^s
5xj7|Cutthroat Chestguard|w|sn||||m^257016^NPC 257016^0^s
5xj8|Sentimental Locket|w|sn||||m^257016^NPC 257016^0^s
5xj9|Defias Enforcer's Shoulderpads|w|sn||||m^256236^NPC 256236^0^s
5xja|Girdle of Extracted Answers|w|sn||||m^256236^NPC 256236^0^s
5xjb|Fingerbreaker Stamp|w|sn||||m^256236^NPC 256236^0^s
5xjc|Zarla's Snack Pouch|w|sn||||m^255702^NPC 255702^0^s
5xje|Defias Enforcer's Legguards|w|sn||||m^255702^NPC 255702^0^s
5xjm|Sunderbark Vigil|q|sn||||q^92959^The Dying Ancients^55^^s^2482^53.6^84.3^k
5xn1|Brewmancer Nightcap|dw|sn||||d^230^Plugger Spazzring^0^0^s~m^9499^Plugger Spazzring^0^s
5xn3|Backroom Bulwark|dw|sn||||d^230^Phalanx^0^0^s~m^9502^Phalanx^0^s
5xn8|Verek's Loyal Wraps|Rd|sn||||d^230^Warder Stilgiss^33.33^0^s~R^9042^Verek^0^s
5xna|Chol'aruk's Trophy Sword|q|sn||||q^97005^Chol'aruk the Ravener^16^^s~q^97003^Chol'aruk the Ravener^16^^s^1413^52.6^29.1^k
5xnb|Big Bad Basher|q|sn||||q^97005^Chol'aruk the Ravener^16^^s~q^97003^Chol'aruk the Ravener^16^^s^1413^52.6^29.1^k
5xnc|Quilboar Toothpick|q|sn||||q^97005^Chol'aruk the Ravener^16^^s~q^97003^Chol'aruk the Ravener^16^^s^1413^52.6^29.1^k
5xnd|Thornwoven Shield|q|sn||||q^97005^Chol'aruk the Ravener^16^^s~q^97003^Chol'aruk the Ravener^16^^s^1413^52.6^29.1^k
5xnl|A Lesson in Destruction|u|n||||
5xnm|Salve and Salvation|Q|sn||||q^96800^Past Due^33^^s^1416^9.7^62.6^k
5xnn|Knucklebound Thimble|Q|sn||||q^96800^Past Due^33^^s^1416^9.7^62.6^k
5xno|Denric's Dog Tags|Q|sn||||q^96812^Thicker Than Water^49^^s
5xnp|Uncle's Heroism|Q|sn||||q^96812^Thicker Than Water^49^^s
5xnq|Youngster's First Bow|Q|sn||||q^96812^Thicker Than Water^49^^s
5xnr|Shimmerwine Shanker|Q|sn||||q^96609^A Taste of Home^47^^s^1416^18.4^65.8^k
5xns|Shimmerwine Spirits|Q|sn||||q^96609^A Taste of Home^47^^s^1416^18.4^65.8^k
5xq8|Cloudy Skyforged Chainmail|c|n||||c^Blacksmithing^60^1301421^f
5xq9|Cloudy Skyforged Wristguards|c|n||||c^Blacksmithing^50^1301422^f
5xqa|Cloudy Skyforged Gauntlets|c|n||||c^Blacksmithing^55^1301423^f
5xqb|Cloudy Skyforged Chain|c|n||||c^Blacksmithing^50^1301424^f
5xqc|Cloudy Skyforged Legguards|c|n||||c^Blacksmithing^60^1301425^f
5xqd|Cloudy Skyforged Greaves|c|n||||c^Blacksmithing^55^1301426^f
5xqe|Cloudy Gustwoven Harness|c|n||||c^Leatherworking^60^1301427^f
5xqf|Cloudy Gustwoven Bracers|c|n||||c^Leatherworking^50^1301428^f
5xqg|Cloudy Gustwoven Gloves|c|sn||||c^Leatherworking^55^1301429^f
5xqh|Cloudy Gustwoven Belt|c|n||||c^Leatherworking^50^1301430^f
5xqi|Cloudy Gustwoven Trousers|c|n||||c^Leatherworking^60^1301431^f
5xqj|Cloudy Gustwoven Boots|c|sn||||c^Leatherworking^55^1301432^f
5xqk|Cloudy Windraveled Jerkin|c|sn||||c^Leatherworking^60^1301433^f
5xql|Cloudy Windraveled Armguards|c|n||||c^Leatherworking^50^1301434^f
5xqm|Cloudy Windraveled Mitts|c|sn||||c^Leatherworking^55^1301435^f
5xqn|Cloudy Windraveled Strap|c|n||||c^Leatherworking^50^1301436^f
5xqo|Cloudy Windraveled Pants|c|n||||c^Leatherworking^60^1301437^f
5xqp|Cloudy Windraveled Footwraps|c|sn||||c^Leatherworking^55^1301438^f
5xqq|Cloudy Stormsewn Vest|c|sn||||c^Tailoring^60^1301439^f
5xqt|Cloudy Stormsewn Cord|c|sn||||c^Tailoring^50^1301442^f
5xqu|Cloudy Stormsewn Leggings|c|sn||||c^Tailoring^60^1301443^f
5xqw|Azure Skyforged Chainmail|c|n||||c^Blacksmithing^60^1301445^f
5xqx|Azure Skyforged Wristguards|c|n||||c^Blacksmithing^50^1301446^f
5xqy|Azure Skyforged Gauntlets|c|n||||c^Blacksmithing^55^1301447^f
5xqz|Azure Skyforged Chain|c|n||||c^Blacksmithing^50^1301448^f
5xr0|Azure Skyforged Legguards|c|n||||c^Blacksmithing^60^1301449^f
5xr1|Azure Skyforged Greaves|c|n||||c^Blacksmithing^55^1301450^f
5xr2|Azure Gustwoven Harness|c|sn||||c^Leatherworking^60^1301451^f
5xr3|Azure Gustwoven Bracers|c|sn||||c^Leatherworking^50^1301452^f
5xr4|Azure Gustwoven Gloves|c|sn||||c^Leatherworking^55^1301453^f
5xr5|Azure Gustwoven Belt|c|sn||||c^Leatherworking^50^1301454^f
5xr6|Azure Gustwoven Trousers|c|sn||||c^Leatherworking^60^1301455^f
5xr7|Azure Gustwoven Boots|c|sn||||c^Leatherworking^55^1301456^f
5xr8|Azure Windraveled Jerkin|c|sn||||c^Leatherworking^60^1301457^f
5xr9|Azure Windraveled Armguards|c|sn||||c^Leatherworking^50^1301458^f
5xra|Azure Windraveled Mitts|c|sn||||c^Leatherworking^55^1301459^f
5xrd|Azure Windraveled Footwraps|c|sn||||c^Leatherworking^55^1301462^f
5xrh|Azure Stormsewn Cord|c|sn||||c^Tailoring^50^1301466^f
5xri|Azure Stormsewn Leggings|c|sn||||c^Tailoring^60^1301468^f
5xrl|Cloudy Skyforged Pauldrons|c|n||||c^Blacksmithing^175^1301527^f
5xrm|Cloudy Gustwoven Hood|c|n||||c^Leatherworking^175^1301528^f
5xrn|Cloudy Gustwoven Spaulders|c|n||||c^Leatherworking^175^1301529^f
5xrp|Cloudy Windraveled Drapes|c|n||||c^Leatherworking^175^1301531^f
5xrr|Cloudy Stormsewn Epaulets|c|n||||c^Tailoring^175^1301533^f
5xrt|Azure Skyforged Pauldrons|c|n||||c^Blacksmithing^175^1301535^f
5xru|Azure Gustwoven Hood|c|n||||c^Leatherworking^175^1301536^f
5xrv|Azure Gustwoven Spaulders|c|n||||c^Leatherworking^175^1301537^f
5xrx|Azure Windraveled Drapes|c|n||||c^Leatherworking^175^1301539^f
5xrz|Azure Stormsewn Epaulets|c|n||||c^Tailoring^175^1301541^f
5xs0|Al'Aketh Chainmail|u|n||||
5xs1|Al'Aketh Wristguards|u|n||||
5xs2|Al'Aketh Gauntlets|u|n||||
5xs3|Al'Aketh Chain|u|n||||
5xs4|Al'Aketh Legguards|u|n||||
5xs5|Al'Aketh Greaves|u|n||||
5xs6|Al'Aketh Harness|u|n||||
5xs7|Al'Aketh Bracers|u|n||||
5xs8|Al'Aketh Gloves|w|sn||||m^253622^Commander Haalien^0^s
5xs9|Al'Aketh Belt|u|n||||
5xsa|Al'Aketh Trousers|u|n||||
5xsb|Al'Aketh Boots|u|n||||
5xsc|Al'Aketh Jerkin|u|n||||
5xsd|Al'Aketh Armguards|u|n||||
5xse|Al'Aketh Mitts|u|n||||
5xsf|Al'Aketh Strap|u|n||||
5xsg|Al'Aketh Pants|u|n||||
5xsh|Al'Aketh Footwraps|u|n||||
5xsi|Al'Aketh Vestments|u|n||||
5xsk|Al'Aketh Handwraps|u|n||||
5xsl|Al'Aketh Cord|u|n||||
5xsm|Al'Aketh Leggings|u|n||||
5xsn|Al'Aketh Shoes|u|n||||
5xso|Zephrali Chainmail|v|sn||||V^271478^1009^^s
5xsp|Zephrali Wristguards|v|sn||||V^271478^506^^s
5xsq|Zephrali Gauntlets|v|sn||||V^271478^508^^s
5xsr|Zephrali Chain|v|sn||||V^271478^510^^s
5xss|Zephrali Legguards|v|sn||||V^271478^1024^^s
5xst|Zephrali Greaves|v|sn||||V^271478^775^^s
5xsu|Zephrali Harness|v|sn||||V^271483^860^^s
5xsv|Zephrali Bracers|v|sn||||V^271483^435^^s
5xsw|Zephrali Gloves|v|sn||||V^271483^437^^s
5xsx|Zephrali Belt|v|sn||||V^271483^438^^s
5xsy|Zephrali Trousers|v|sn||||V^271483^873^^s
5xsz|Zephrali Boots|v|sn||||V^271483^659^^s
5xt0|Zephrali Jerkin|v|sn||||V^271483^880^^s
5xt1|Zephrali Armguards|v|sn||||V^271483^445^^s
5xt2|Zephrali Mitts|v|sn||||V^271483^458^^s
5xt3|Zephrali Strap|v|sn||||V^271483^460^^s
5xt4|Zephrali Pants|v|sn||||V^271483^916^^s
5xt5|Zephrali Footwraps|v|sn||||V^271483^691^^s
5xt6|Zephrali Vest|v|sn||||V^271480^738^^s
5xt7|Zephrali Cuffs|v|sn||||V^271480^370^^s
5xt8|Zephrali Handwraps|v|sn||||V^271480^336^^s
5xt9|Zephrali Cord|v|sn||||V^271480^337^^s
5xta|Zephrali Leggings|v|sn||||V^271480^678^^s
5xtb|Zephrali Shoes|v|sn||||V^271480^510^^s
5xtc|Zephrali Greatsword|v|sn||||V^271465^2135^^s
5xte|Zephrali Smasher|v|sn||||V^271465^2151^^s
5xtf|Zephrali Bludgeon|v|sn||||V^271465^1727^^s
5xtg|Zephrali Knife|v|sn||||V^271465^1734^^s
5xth|Zephrali Greatstaff|v|sn||||V^271465^2176^^s
5xti|Zephrali Bow|v|sn||||V^271465^1345^^s
5xtj|Zephrali Crossbow|v|sn||||V^271465^1350^^s
5xtp|Savage Gladiator Shoulders|w|sn||||m^9028^Grizzle^0^s
5xw2|Artifact Seeker's Pendant|u|n||||
5xw3|Scholarly Pendant|q|sn||||q^78150^Friend of the Library^1^^s
5xw4|Erudite's Amulet|q|sn||||q^78150^Friend of the Library^1^^s
5xw5|Cloak of the Divine Storm|q|sn|a|||q^78093^Quest 78093^25^a^s^1440^89.4^77^k
5xw6|Brilliant Cloak|q|sn|a|||q^95534^Strahnbrad Mystery^31^a^s
5xw7|Well-Weathered Cloak|q|sn||||q^78830^Terror of the Desert Skies^35^^s^1434^35.7^10.8^k
5xw8|Determined Band|q|sn||||q^79242^No Honor Among Thieves^35^^s
5xw9|Ponderous Loop|q|sn||||q^78830^Terror of the Desert Skies^35^^s^1434^35.7^10.8^k
5xwa|Pyrewood Signet Ring|q|sn||||q^78307^The Horn of Xelthos^1^^s^1421^47.1^71^k
5xwb|Dudd's Thinkin' Cap|q|sn||||q^95385^Torn Mystical Scroll^38^^s
5xwc|Soulwoven Epaulets|u|n||||
5xwd|Dro'zem's Tunic|R|sn||||R^214456^Dro'zem the Blasphemous^0^s
5xwe|Crusty Cuffs|q|sn||||q^97048^Returning to Port^33^^s^1434^44.3^8^k
5xwf|Plain Handwraps|q|sn|h|||q^96999^Wrap Return^54^h^s^2482^13.9^54.8^k
5xwg|Cross-Stitched Cord|q|sn|h|||q^92878^Lost for Words^38^h^s^1444^74.9^44^k
5xwh|Patchy Pants|u|n||||
5xwi|Incinerator's Boots|q|sn|a|||q^95999^WANTED: Incinerator Gar'im^20^a^s^1433^24.4^46.3^k
5xwj|Solomon's Comfortable Hat|u|n||||
5xwk|Shabby Spaulders|q|sn|h|||q^92878^Lost for Words^38^h^s^1444^74.9^44^k
5xwl|Grimtotem Naturalist's Tunic|q|sn|h|||q^92878^Lost for Words^38^h^s^1444^74.9^44^k
5xwm|War Painted Cuffs|q|sn|h|||q^96999^Wrap Return^54^h^s^2482^13.9^54.8^k
5xwn|Traveled Gloves|q|sn||||q^79242^No Honor Among Thieves^35^^s
5xwo|Kurzen Headshrinker's Cinch|q|sn||||q^97048^Returning to Port^33^^s^1434^44.3^8^k
5xwp|Feathered Leggings|u|n||||
5xwq|Disjointed Shoes|q|sn|a|||q^95999^WANTED: Incinerator Gar'im^20^a^s^1433^24.4^46.3^k
5xwr|Magistrate's Chain Hood|u|n||||
5xws|Snakescale Pauldrons|u|n||||
5xwt|Enduring Chain Vest|u|n||||
5xwu|Grayscale Bracers|u|n||||
5xwv|Conductive Gauntlets|u|n||||
5xww|Jailer's Discarded Chain|q|sn||||q^97048^Returning to Port^33^^s^1434^44.3^8^k
5xwx|Clinking Mail Legguards|u|n||||
5xwy|Alacritous Treads|q|sn|a|||q^95999^WANTED: Incinerator Gar'im^20^a^s^1433^24.4^46.3^k
5xwz|Soldier's Visor|q|sn||||q^79242^No Honor Among Thieves^35^^s
5xx0|Pauldrons of Vindication|u|n||||
5xx1|Inspiring Chestplate|u|n||||
5xx2|Shimmering Bracers|u|n||||
5xx3|Bejeweled Punchers|u|n||||
5xx4|Gilded Plate Belt|u|n||||
5xx5|Double-Plated Legplates|u|n||||
5xx6|Silverrune Greaves|u|n||||
5xx7|Silverbane Slicer|u|n||||
5xx8|Guardian's Maulers|u|n||||
5xx9|Swampspine Crusher|u|n||||
5xxa|Ruby-Adorned Blade|q|sn||||q^78699^The Eye of Bhossca^25^^s^1421^47.1^71^k
5xxb|Mug of Muddled Memories|q|sn||||q^98545^Leonid's Letter^10^^s^1420^22^44.8^k
5xxc|Notched Ritual Rib|u|n||||
5xxe|The Skullcracker|u|n||||
5xxi|Truthseeker's Bow|q|sn||||q^82208^Quest 82208^35^^s^1458^73.4^33^k
5xxj|Misplaced Shooter|q|sn||||q^98545^Leonid's Letter^10^^s^1420^22^44.8^k
5xxk|Dudd's Second-Favorite Wand|q|sn||||q^95384^Partial Mystical Notes^35^^s
5xxl|Raven Hill Crest|u|n||||
5xxm|Crest of Elucidation|q|sn||||q^82208^Quest 82208^35^^s^1458^73.4^33^k
5xxn|Fermented Restoration Potion|u|n||||
5xxo|Researcher's Night Light|q|sn||||q^82208^Quest 82208^35^^s^1458^73.4^33^k
5xye|Encroacher's Claim|q|sn|h|||q^97250^Wrongly Blamed, Justly Corrected^18^h^s^1413^44.6^59.2^k
5xyg|Pathfinder's Clearway|q|sn|h|||q^97250^Wrongly Blamed, Justly Corrected^18^h^s^1413^44.6^59.2^k
5xyh|Traveler's Shawl|q|sn|h|||q^97250^Wrongly Blamed, Justly Corrected^18^h^s^1413^44.6^59.2^k
5y4q|Aka'rai's Tattered Vestments|q|sn||||q^97265^Hate the Hatefury^28^^s^1443^25.3^67.2^k
5y4r|Dagger of Deals|q|sn||||q^97265^Hate the Hatefury^28^^s^1443^25.3^67.2^k
5y5z|Shen'dralar Relic|d|n||||d^429^^0^0^c
5y94|Rough Copper Chain Boots|c|sn||||c^Blacksmithing^50^1302598^f
5yhn|Mauler's Mutton|q|sn||||q^97405^Quest 97405^39^^s^1434^50.8^35.8^k~q^97386^The Offense of Grom'gol^39^h^s^1434^32.2^28.8^k
5yho|Ogre Bone|q|sn||||q^97405^Quest 97405^39^^s^1434^50.8^35.8^k~q^97386^The Offense of Grom'gol^39^h^s^1434^32.2^28.8^k
5yhp|Souvenir Ogre Tooth|q|sn||||q^97405^Quest 97405^39^^s^1434^50.8^35.8^k~q^97386^The Offense of Grom'gol^39^h^s^1434^32.2^28.8^k
5yhw|Hoof-Holstered Blade|q|sn||||q^76240^Stalk With The Earthmother^6^^s^1456^39.6^65.8^k
5yia|Valley Cosh|q|sn||||q^76240^Stalk With The Earthmother^6^^s^1456^39.6^65.8^k
5yiq|Renegotiated Ring|q|sn||||q^97332^Twice Misplaced Trust^36^^s^1434^26.4^73.6^k
5yir|Apology Ring|q|sn||||q^97332^Twice Misplaced Trust^36^^s^1434^26.4^73.6^k
5yml|Premier Grand Marshal's Tome of Restoration|pv|sn|a|272686||V^32334^0^^s~p^14^a^c
5ymm|Premier Grand Marshal's Tome of Power|pv|sn|a|272685||V^32334^0^^s~p^14^a^c
5ynv|Moonwoven Leggings|w|sn||||m^249790^NPC 249790^0^s
5ynw|Wildkeeper's Cord|u|n||||
5ynx|Longwatch Handguards|u|n||||
5yny|Dreamcaller's Visage|u|n||||
5ynz|Ironoak Breastplate|u|n||||
5yo0|Seed of Eternity|w|sn||||m^249790^NPC 249790^0^s
5yo2|Moonwake Bands|u|n||||
5yo5|Stormroot Bindings|u|n||||
5yo7|Drape of the Black Thorn|u|n||||
5yo8|Bulwark of Lost Seasons|u|n||||
5yoa|Rumination|u|n||||
5yob|Featherstorm Longbow|u|n||||
5yoc|Stormwraith's Talon|u|n||||
5yod|Eventide Blade|u|n||||
5yoe|Beastbreaker|u|n||||
5yog|Yjn'raathma, Sword of the Still Wind|u|n||||
5yoi|Wand of Forgotten Wails|u|n||||
5yoj|Dreadmire Hatchet|u|n||||
5yok|Halberd of Regret|u|n||||
5yos|Robe of Withered Boughs|u|n||||
5yot|Mask of Festering Madness|u|n||||
5yov|Grips of Fading Life|u|n||||
5yow|Rootbound Girdle|u|n||||
5yp6|Sporebloom Bracers|u|n||||
5yp7|Blightbark Hauberk|u|n||||
5ypa|Footwraps of the Fallen Watch|u|n||||
5ypb|Echoesworn Brigandine|u|n||||
5ypc|Belt of Endless Marches|u|n||||
5ypd|Spiritbound Wristguards|u|n||||
5ype|Greathelm of the Colossus|u|n||||
5ypf|Phantom Commander Cloak|u|n||||
5ypg|Wraithfang Knives|u|n||||
5ypj|Spritewing Mantle|u|n||||
5ypn|Legguards of the Last Stand|u|n||||
5ypo|Girdle of Living Granite|u|n||||
5ypp|Basaltus' Seal|u|n||||
5ypq|Decayer's Drape|u|n||||
5ypr|Seed of Unreason|u|n||||
5yps|Belt of Restorative Gales|u|n||||
5ypt|Roostkeeper's Visage|u|n||||
5ypu|Summitrider Footpads|u|n||||
5ypv|Cuirass of the Broken Oath|u|n||||
5ypx|Huntmaster's Gauntlets|u|n||||
5yq0|Tempestwing Circlet|u|n||||
5yqe|Dusksong Dungarees|u|n||||
5yqf|Girdle of Soothing Winds|u|n||||
5yqg|Aerieguard Breastplate|u|n||||
5yqh|Thundercrest Pauldrons|u|n||||
5yqi|Skywarden Pendant|u|n||||
5yqj|Robe of Veiled Stars|u|n||||
5yqk|Astral Bindings|u|n||||
5yql|Phasewalkers|u|n||||
5yqm|Crown of the Crescent Hunt|u|n||||
5yqn|Shattering Star Girdle|u|n||||
5yqo|Prism of Duality|u|n||||
5yqp|Wand of Pale Light|u|n||||
5yqq|Moonstep Slippers|u|n||||
5yqr|Starshaper Vestments|u|n||||
5yqs|Moonsplitter Cord|u|n||||
5yqu|Gauntlets of Lunar Resolve|u|n||||
5yqv|Ring of Last Light|u|n||||
5yqw|Frozen Shoulderpads|u|n||||
5yqz|Helm of the Unbreakable|u|n||||
5yr0|Froststride Sabatons|u|n||||
5yr1|Shroud of Vitality|u|n||||
5yr2|Headdress of Enduring Faith|u|n||||
5yr3|Leggings of the White Summit|u|n||||
5yr4|Waistband of Ala'ro|u|n||||
5yr5|Snowdrift Bindings|u|n||||
5yr6|Bearclaw Bracers|u|n||||
5yr7|Great Bear's Mark|u|n||||
5yt1|Wildweave Pants|u|n||||
5yt2|Godhunter Grips|u|n||||
5yt4|Grovemender's Cinch|u|n||||
5yt5|Primeval Beast Girdle|u|n||||
5yt6|Drake Root Pauldrons|u|n||||
5yt7|Band of the Bound Wyrm|u|n||||
5yth|Despair's End|u|n||||
5ytj|Gloves of Flourishing Grace|u|n||||
5ytk|Chaps of Faded Reverie|u|n||||
5ytl|Ashleaf Treads|u|n||||
5ytm|Spaulders of the King's Hunt|u|n||||
5ytn|Legplates of Predatory Instinct|u|n||||
5yto|Cloak of the Unerring|u|n||||
5ytp|Mirewoven Mitts|u|n||||
5ytq|Miststalker Leggings|u|n||||
5yts|Belt of Faded Steps|u|n||||
5ytt|Helm of the Murkwatch|u|n||||
5ytu|Suffocating Gauntlets|w|sn||||m^250070^NPC 250070^0^s
5ytw|Robe of Unseen Whispers|u|n||||
5ytx|Spaulders of Lost Paths|u|n||||
5yty|Gloomhide Chestguard|u|n||||
5yu0|Girdle of the Drowned|w|sn||||m^250070^NPC 250070^0^s
5yu1|Patient Terror Pauldrons|u|n||||
5yu2|Gloomrunner's Ring|u|n||||
5yu3|Worldspine Maul|u|n||||
5yu4|Cincture of Possession|u|n||||
5yu6|Rothide Handguards|u|n||||
5yu7|Pauldrons of the Hollow God|u|n||||
5yu8|Helm of the Empty Vessel|u|n||||
5yu9|Loop of Lingering Echoes|u|n||||
5yua|Specterskin Bracers|d|n||||d^109^^0^0^c
5yub|Bands of the Abyss|d|n||||d^109^^0^0^c
5yuc|Leggings of Borrowed Flesh|d|n||||d^109^^0^0^c
5yue|Soulwake Gauntlets|d|n||||d^109^^0^0^c
5yuf|Monolith Sabatons|d|n||||d^109^^0^0^c
5yuh|Dreamless Sky Epaulets|d|n||||d^109^^0^0^c
5yui|Sunken Spaulders|d|n||||d^109^^0^0^c
5yuj|Leggings of Ancient Council|u|n||||
5yuk|Boots of Emerald Lightning|u|n||||
5yul|Vambraces of Bound Spirit|u|n||||
5yum|Cloak of the Verdant Conclave|u|n||||
5yun|Sacred Glade Talwar|u|n||||
5yuo|Lucid Slumber Leggings|u|n||||
5yup|Tunic of the Restless|u|n||||
5yur|Crown of Vigilance|u|n||||
5yus|Warplate of Burden|u|n||||
5yut|Whisperchain Amulet|u|n||||
5yuv|Footwraps of Serenity|u|n||||
5yux|Starsong Circlet|u|n||||
5yuy|Bracers of Natural Order|u|n||||
5yuz|Direclaw Greaves|u|n||||
5yv1|Secare'alas, Edge of Shattering Skies|u|n||||
5yv3|Shriekstep Slippers|u|n||||
5yv4|Gloves of Bitter Service|u|n||||
5yv8|Premier Grand Marshal's Barricade|pv|sn|a|278469||V^32334^0^^s~p^14^a^c
5yv9|Premier High Warlord's Barricade|pv||h|278468||V^14581^0^^s
5yvd|Sky-Shorn Bracers|u|n||||
5yve|Legplates of Mourning|u|n||||
5yvf|Gorget of Remorse|u|n||||
5yvg|Bark of the Scale|u|n||||
5yvh|Sorlandris, Branch of a Thousand Shapes|u|n||||
5yvi|Temerabor, Greatsword of Reckoning|u|n||||
5yvk|Foreststalker Treads|u|n||||
5yvl|Final Bloom Spaulders|u|n||||
5yvq|Mortal King Legguards|u|n||||
5yvz|King's Covenant|u|n||||
5yw0|Starbreaker Gauntlets|w|sn||||m^249790^NPC 249790^0^s
5yw1|Cord of Ancient Burden|u|n||||
5yw2|Astraea's Promise|u|n||||
5yw3|Kindred Bands|u|n||||
5yw4|Convergence Plate|u|n||||
5yw5|Blackthorne Boots|u|n||||
5yw6|Stillwind's Bindings|u|n||||
5yw7|Boots of Hidden Tracks|u|n||||
5yw9|Shackles of Lost Sisters|u|n||||
5ywa|Ring of Root and Star|u|n||||
5ywb|Dream Prison Shackles|u|n||||
5ywc|Last Seer's Handwraps|u|n||||
5ywd|Vest of the Lightless Sky|u|n||||
5ywe|Thunderwake Handguards|u|n||||
5ywf|Kaldorei Resistance Leggings|u|n||||
5ywh|Belt of Fallen Kingdoms|w|sn||||m^249790^NPC 249790^0^s
5ywi|Shroud of Bygone Thrones|u|n||||
5ywn|Votive Ring|u|n||||
5ywo|Moonscribe Trousers|u|n||||
5ywq|Footpads of the Sisterhood|u|n||||
5yws|Moon Guard Warhelm|u|n||||
5ywu|Pauldrons of Zin-Azshari|u|n||||
5yx5|Great-Horn Gauntlets|u|n||||
5yx6|Oath of Elune|u|n||||
5yx7|Astral Veil|u|n||||
5yx8|Starlight Throwing Knives|u|n||||
5yx9|Vest of Unshackled Beasts|u|n||||
5yxa|Dreamsap Wristguards|u|n||||
5yxc|Wildfang Chainmail|u|n||||
5yxe|Shockseed Amulet|u|n||||
5yxf|Nighthunt Signet|u|n||||
5yxg|Sash of the Broodmother|u|n||||
5yxh|Bracers of Royal Authority|u|n||||
5yxi|Regent's Veil|u|n||||
5yxn|Deepscar Knucklebreaker|u|n||||
5yxz|Stromgarde Hood|q|sn|a|||q^92867^Ground to Keep^34^a^s^1417^27.1^57^k
5yy2|Mardenholde Armbands|u|n||||
5yz3|Auroral Epaulets|u|n||||
5yz7|Legguards of Bitter Cold|w|sn||||m^259867^NPC 259867^0^s
5yza|Strataspike|u|n||||
5yzb|Crown of the Hollow Queen|u|n||||
5yzc|Winterhide Cinch|u|n||||
5z0h|Deepwell Armguards|u|n||||
5z0i|Crystalline Rampart|u|n||||
5z0j|Webwoven Sash|u|n||||
5z0k|Twin Fang Mantle|u|n||||
5z0l|Hexcalibur|u|n||||
5z0m|Garb of Endless Gleam|u|n||||
5z0n|Cabochon-Stitched Leggings|u|n||||
5z0q|Crystalstring Hornbow|w|sn||||m^259867^NPC 259867^0^s
5z0r|Sorrow's Reflection|u|n||||
5z0t|Blackmaw Chopper|u|n||||
5z7m|Crystalheart Skullcap|u|n||||
5z7q|Gemcutter's Grips|u|n||||
5z7r|Pulsewalker Boots|u|n||||
5z7s|Talusguard Legplates|u|n||||
5z7t|Ring of Violet Diamonds|u|n||||
5z7z|Purified Loop|u|n||||
5z80|Manaflow Bracers|u|n||||
5z82|Stillwater Striders|u|n||||
5z83|Breastplate of the Drowned Moon|u|n||||
5z84|Undertow Legplates|u|n||||
5z85|Riptide Pendant|u|n||||
5z86|Dreadspun Legwraps|u|n||||
5z87|Scarletfang Vest|u|n||||
5z88|Mask of the Dreadmother|u|n||||
5z8b|The Hanging Thread|u|n||||
5z8e|Gravesilk Mantle|u|n||||
5z8j|Hands of the Ancestors|u|n||||
5z8u|Greatbear Legguards|u|n||||
5z8w|Crown of the Blackmaw|u|n||||
5z8x|Earthshaker Sabatons|u|n||||
5z8y|Omenfur Pelt|u|n||||
5z9r|Ancient Verdict|u|n||||
5z9s|Barrow Bastion|u|n||||
5zbb|Black Court Bindings|u|n||||
5zgu|Torch of Light|c|n||||c^Enchanting^300^1306520^f
5zh0|Elderwild Waistcord|c|n||||c^Leatherworking^300^1306526^f
5zh1|Outlaw's Collar|c|n||||c^Leatherworking^300^1306527^f
5zh2|Elderwild Pants|c|n||||c^Leatherworking^300^1306528^f
5zh3|Eternity Pauldrons|c|n||||c^Leatherworking^300^1306529^f
5zh4|Tranquil Wristguards|c|n||||c^Leatherworking^300^1306530^f
5zh5|Mourning Handguards|c|n||||c^Leatherworking^300^1306531^f
5zh7|Ironwood Blade|c|n||||c^Blacksmithing^300^1306533^f
5zh8|Forest Defender's Axe|c|n||||c^Blacksmithing^300^1306534^f
5zh9|Greenhammer|c|n||||c^Blacksmithing^300^1306535^f
5zha|Evergreen Shield|c|n||||c^Blacksmithing^300^1306536^f
5zhb|Depleted Thorium Sabatons|c|n||||c^Blacksmithing^300^1306537^f
5zhc|Heavy Thorium Gauntlets|c|n||||c^Blacksmithing^300^1306538^f
5zhd|Azerothium Legplates|c|n||||c^Blacksmithing^300^1306539^f
5zhe|Robes of Fiery Devastation|c|n||||c^Tailoring^300^1306540^f
5zhf|Mana-infused Cord|c|n||||c^Tailoring^300^1306541^f
5zhg|Rime-encrusted Boots|c|n||||c^Tailoring^300^1306542^f
5zhh|Fel Cape|c|n||||c^Tailoring^300^1306543^f
5zhi|Cloak of Earth and Sky|c|n||||c^Tailoring^300^1306544^f
5zhl|Hyper Deluxe Sniper Rifle Mk XVII|c|n||||c^Engineering^300^1306547^f
5zks|Brewer's Bracers|q|sn|a|||q^98071^Brewer's Trade^23^a^s^1424^52.1^58.7^k
5zkv|Taurajo Headband|q|sn|h|||q^98093^Field to Clear^18^h^s
5zkw|Glimmer|u|n||||
5zkx|Frostfall|u|n||||
5zmg|Bloodsplattered Bandana|q|sn|h|||q^96334^Blood Red Bandanas^48^h^s^1445^70.3^19^k
5zn5|Makeshift Belt|q|sn|h|||q^96334^Blood Red Bandanas^48^h^s^1445^70.3^19^k
5zn6|Dustwallow Dirk|q|sn||||q^95483^Thrall Needs to Know^48^h^s^1445^70.4^19.1^k~q^95264^Shaw Needs To Know^48^a^s^1445^63.5^42.4^k
5znc|Bigger Rock on Bigger Stick|q|sn||||q^94982^Eye of Mugg^40^^s~q^94968^Eye of Mugg^40^^s^2548^59.4^45.7^k
5zne|Mantle of Malignant Ascension|u|n||||
5zng|Shawl of the Seventh Vision|u|n||||
5znh|Gloves of Unbound Thought|u|n||||
5zni|Dynastic Breastplate|u|n||||
5znj|Shoulders of the First Priestess|u|n||||
5znk|Nightsaber Leggings|u|n||||
5znl|Starcaller Cord|u|n||||
5znm|Vanguard Greathelm|u|n||||
5znn|Stagspeaker Sash|u|n||||
5zno|Boots of Gentle Rain|u|n||||
5znp|Chillhowl's Dominion|u|n||||
5znq|Vambraces of Echoing Stone|u|n||||
5znr|Leggings of Overwhelming Power|u|n||||
5zns|Broodweaver's Sabatons|u|n||||
5znt|Warbelt of the Wildlord|u|n||||
5zo7|Rootsilk Cuffs|u|sn||||
5zo8|Ring of Feral Hunger|w|sn||||m^266598^NPC 266598^0^s
5zo9|Dream's Divide|u|n||||
5zoa|Springtide Sash|u|n||||
5zoc|Overgrowth Leggings|u|n||||
5zoe|Nordrassil's Ward|u|n||||
5zww|Kor'kron Battle Gauntlets|q|sn||||q^96332^A Little Payback^48^^s^1445^70.3^19^k
5zwx|Theramore Defender's Gauntlets|q|sn||||q^96381^A Bit of Wet Work^48^^s^1445^63.5^42.4^k
5zwy|Marshdweller's Pants|q|sn||||q^96381^A Bit of Wet Work^48^^s^1445^63.5^42.4^k~q^96332^A Little Payback^48^^s^1445^70.3^19^k
5zx1|Naga Scale Spaulders|q|sn||||q^96381^A Bit of Wet Work^48^^s^1445^63.5^42.4^k~q^96332^A Little Payback^48^^s^1445^70.3^19^k
5zx3|Fatebound Buckler|q|sn||||q^95483^Thrall Needs to Know^48^h^s^1445^70.4^19.1^k~q^95264^Shaw Needs To Know^48^a^s^1445^63.5^42.4^k
5zx5|Courier's Clasp|q|sn||||q^95483^Thrall Needs to Know^48^h^s^1445^70.4^19.1^k~q^95264^Shaw Needs To Know^48^a^s^1445^63.5^42.4^k
5zx7|Vine Pruner's Cloak|Q|sn|a|||q^92456^A Green Sample^28^a^s^1453^31.4^63^k
5zx8|Thorn Protecting Girdle|Q|sn|a|||q^92456^A Green Sample^28^a^s^1453^31.4^63^k
5zx9|Fallen Guard's Pendant|Q|sn||||q^92457^Starving Arcane^28^^s^1421^68.6^45.2^k
5zxa|Arcane Infused Rod|Q|sn||||q^92457^Starving Arcane^28^^s^1421^68.6^45.2^k
5zxb|Spellguard Pauldrons|Q|sn||||q^92458^Heart of Disruption^28^^s^1421^68.6^45.2^k
5zxc|Renewing Footpads|Q|sn||||q^92458^Heart of Disruption^28^^s^1421^68.6^45.2^k
5zxd|Defender of Dalaran|Q|sn||||q^92458^Heart of Disruption^28^^s^1421^68.6^45.2^k
5zxe|Battle Spaulders|Q|sn|h|||q^96984^Heart of Disruption^28^h^s^1421^68.6^45.2^k
5zxf|Enchanted Sandals|Q|sn|h|||q^96984^Heart of Disruption^28^h^s^1421^68.6^45.2^k
5zxg|Striking Staff|Q|sn|h|||q^96984^Heart of Disruption^28^h^s^1421^68.6^45.2^k
5zxh|Solid Gold Band|Q|sn|h|||q^96987^Opportunistic Education^28^h^s
5zxi|Larcenist's Belt|Q|sn|h|||q^96987^Opportunistic Education^28^h^s
5zxj|Unstable Power Core|Q|sn|h|||q^96988^Source of Power^28^h^s^1458^46.6^74.3^k
5zxk|Construct Cloak|Q|sn|h|||q^96988^Source of Power^28^h^s^1458^46.6^74.3^k
5zxl|Runebound Gloves|Q|sn|a|||q^92489^Power Overwhelming^28^a^s^1453^48.9^87.7^k
5zxm|Curio-Adorned Necklace|q|sn||||q^94998^Curios of Curiosity^38^^s
5zxo|Rock on Stick|q|sn||||q^94982^Eye of Mugg^40^^s~q^94968^Eye of Mugg^40^^s^2548^59.4^45.7^k
5zxp|Stick No Rock|q|sn||||q^94982^Eye of Mugg^40^^s~q^94968^Eye of Mugg^40^^s^2548^59.4^45.7^k
5zxq|Twilight Initiate's Belt|q|sn||||q^94984^Tome of Twilight^39^^s^2548^66.7^81.1^k
5zxr|Torn Cultist Cloak|q|sn||||q^94984^Tome of Twilight^39^^s^2548^66.7^81.1^k
5zxt|Kroog's Backscratcher|u|n||||
5zxv|Indoctrinated Choker|q|sn||||q^94972^Tome of Twilight^39^^s
5zxw|Convert's Bindings|q|sn||||q^94972^Tome of Twilight^39^^s
5zxz|Black Horn Necklace|w|sn||||m^262716^NPC 262716^0^s
5zy0|Monstrous Cleaver|Qq|sn||||q^97290^Unending Torment^16^h^s~q^95250^Abominable Creatures^16^a^s
5zy1|Grave Shroud|Qq|sn||||q^97290^Unending Torment^16^h^s~q^95250^Abominable Creatures^16^a^s
5zy3|Slain Baron's Signet|Qq|sn||||q^97290^Unending Torment^16^h^s~q^95250^Abominable Creatures^16^a^s
5zy4|Duty Bound Leggings|Q|sn|a|||q^95195^Bloodied Insignia^17^a^s
5zy5|Remembrance Armor|Q|sn|a|||q^95195^Bloodied Insignia^17^a^s
5zy6|Tarnished Locket|q|sn|a|||q^95161^Remember That I Love You^17^a^s^1453^56.3^54.2^k
5zya|The Stitcher|Q|sn||||q^92421^Light's Justice^17^^s^1458^57.9^89.6^k
5zyb|Spare Part Bindings|Q|sn||||q^92421^Light's Justice^17^^s^1458^57.9^89.6^k
5zyc|Plaguefang|Q|sn||||q^95216^The New Plague^17^^s^1458^46.5^71.7^k
5zyd|Blight Gloves|Q|sn||||q^95216^The New Plague^17^^s^1458^46.5^71.7^k
5zye|Apprentice Sorcerer's Slacks|q|sn|a|||q^95798^The Web of Magic^35^a^s^1424^50.5^57^k
5zyf|Rune-Etched Epaulets|q|sn|a|||q^95798^The Web of Magic^35^a^s^1424^50.5^57^k
5zyg|Ancient Voodoo Pouch|q|sn|a|||q^95799^Findings for the Explorer's League^35^a^s^1424^50.5^57^k
5zyh|Intrepid Explorer's Chainmail|q|sn|a|||q^95799^Findings for the Explorer's League^35^a^s^1424^50.5^57^k
5zyi|Rusted Troll War Belt|q|sn||||q^95789^Shady Saltseers^35^^s
5zyj|Mutinous Cuffs|q|sn||||q^95791^The Saltseer Captain^35^^s^1434^27^77.2^k
5zyk|South Seas Shroud|q|sn||||q^95791^The Saltseer Captain^35^^s^1434^27^77.2^k
5zyl|Ceremonial Mallet|q|sn|h|||q^96078^A Tale Spun Around the Fire^35^h^s^1434^32.2^27.8^k
5zym|Sacrificial Sword|q|sn|h|||q^96078^A Tale Spun Around the Fire^35^h^s^1434^32.2^27.8^k
5zyn|I'lalai Flayer|q|sn|h|||q^96078^A Tale Spun Around the Fire^35^h^s^1434^32.2^27.8^k
5zyo|Tidesoaked Leggings|q|sn|h|||q^95776^The Only Good Brinescale...^33^h^s^1434^32.2^28.8^k
5zyp|Naga Priestess's Mantle|q|sn|h|||q^95776^The Only Good Brinescale...^33^h^s^1434^32.2^28.8^k
5zyr|Guidance of Ursoc|q|sn||||q^92066^Quest 92066^50^^s^1447^41.4^20.1^k
5zys|Wisdom of Ursol|q|sn||||q^92066^Quest 92066^50^^s^1447^41.4^20.1^k
5zyt|Nama's Cherished Necklace|q|sn||||q^92070^Quest 92070^50^^s
5zyu|Calibrated Blunderbuss|Q|sn|a|||q^96393^Old Ironforge Incursion^11^a^s^1426^64.8^58.4^k
5zyv|Ironforge Greathammer|Q|sn|a|||q^96393^Old Ironforge Incursion^11^a^s^1426^64.8^58.4^k
5zyw|Deepblaze|Q|sn|a|||q^96393^Old Ironforge Incursion^11^a^s^1426^64.8^58.4^k
5zyx|Dusty Belt|Q|sn||||q^96394^The Restless Dead^10^^s
5zyy|Dwarven Tome|Q|sn||||q^96403^Important Heirlooms^10^^s
5zyz|Catacomb Cloak|Q|sn||||q^96395^An Ancient Grudge^10^^s
5zz0|Deepgrave Trousers|Q|sn||||q^96395^An Ancient Grudge^10^^s
5zz1|Expeditionary Legplates|q|sn|a|279902||q^95790^Digestible Research^55^a^s
5zz2|Reinforced Muck Protectors|q||h|279901||q^97049^Essence of Seeping Slimes^55^h^s^1458^47.5^73^k
5zz3|Diemetradon Scale Spaulders|q|sn|a|||q^95924^Panic at the Digsite^55^a^s^1455^71.5^15.7^k
5zz4|Crystalline Pauldrons|q|sn||||q^95928^Crystalline Elements^55^^s^1412^34.9^22^k
5zz5|Ravasaur Hide Footpads|q|sn|a|||q^95924^Panic at the Digsite^55^a^s^1455^71.5^15.7^k
5zz6|Potent Treads|q|sn||||q^95928^Crystalline Elements^55^^s^1412^34.9^22^k
5zz8|Crystal-Infused Cleaver|q|sn||||q^95926^The Dark Crystal^55^h^s^1458^48.6^69.5^k~q^95925^Mapping the Way Forward^55^a^s^1455^71.8^16.4^k
5zza|Beastslayer's Trident|q|sn||||q^95926^The Dark Crystal^55^h^s^1458^48.6^69.5^k~q^95925^Mapping the Way Forward^55^a^s^1455^71.8^16.4^k
5zzc|Faintly Glowing Orb|q|sn||||q^95926^The Dark Crystal^55^h^s^1458^48.6^69.5^k~q^95925^Mapping the Way Forward^55^a^s^1455^71.8^16.4^k
5zzu|Saltseer's Helm|q|sn||||q^95789^Shady Saltseers^35^^s
5zzv|Lost Researcher's Hood|q|sn|a|279932||q^95790^Digestible Research^55^a^s
5zzw|Slime-Resistant Shroud|q||h|279931||q^97049^Essence of Seeping Slimes^55^h^s^1458^47.5^73^k
6022|Gargantuan Wristguards|w|sn||||m^253201^NPC 253201^0^s
6023|Deeproar Cord|w|sn||||m^253201^NPC 253201^0^s
6024|Talon of Tor'Rel|w|sn||||m^261811^NPC 261811^0^s
6025|Frostfang Mail Vest|w|sn||||m^261811^NPC 261811^0^s
6026|Raptorscale Bulwark|w|sn||||m^261811^NPC 261811^0^s
6027|Venomvessel Ring|w|sn||||m^261813^NPC 261813^0^s
6028|Spiderchitin Wrap|w|sn||||m^261813^NPC 261813^0^s
6029|Octoclaw Chain Boots|w|sn||||m^261813^NPC 261813^0^s
602a|Hammer of Thundering Hooves|w|sn||||m^261812^NPC 261812^0^s
602b|Dinofrill Casque|w|sn||||m^261812^NPC 261812^0^s
602c|Deep Jungle Rifle|w|sn||||m^261812^NPC 261812^0^s
602d|Tooth of the Matriarch|w|sn||||m^262127^NPC 262127^0^s
602e|Scaleguard Scimitar|w|sn||||m^262127^NPC 262127^0^s
602f|Nanaya's Control Spire|w|sn||||m^261809^NPC 261809^0^s
602g|Legplates of Reinforced Crystal|w|sn||||m^261809^NPC 261809^0^s
602h|Leggings of Curation|w|sn||||m^261809^NPC 261809^0^s
602i|Albinofur Grips|w|sn||||m^262297^NPC 262297^0^s~m^272561^NPC 272561^0^s
602j|Crownroar Chestplate|w|sn||||m^262297^NPC 262297^0^s~m^272561^NPC 272561^0^s
602k|Heartflame Gauntlets|w|sn||||m^261974^NPC 261974^0^s~m^272561^NPC 272561^0^s
602l|Cinderedge Crescent|w|sn||||m^261974^NPC 261974^0^s~m^272561^NPC 272561^0^s
602n|Sparklance Wand|w|sn||||m^262081^NPC 262081^0^s~m^272561^NPC 272561^0^s
6031|Regal Direhorn Drape|w|sn||||m^262127^NPC 262127^0^s
603c|Flameslash Crescent|w|sn||||m^247206^NPC 247206^0^s
603d|Robes of Dark Summons|w|sn||||m^247206^NPC 247206^0^s
603e|Impish Chain Hood|w|sn||||m^247206^NPC 247206^0^s
603f|Tuskblade Halberd|w|sn||||m^247198^NPC 247198^0^s
603g|Lucky Shovelnose Tuft|w|sn||||m^247198^NPC 247198^0^s
603h|Spike Crested Bracers|w|sn||||m^247198^NPC 247198^0^s
603i|Cloak of the Fleshborer|w|sn||||m^247195^NPC 247195^0^s
603j|Bloodfur Bulwark|w|sn||||m^247195^NPC 247195^0^s
603k|Withering Grips|w|sn||||m^247195^NPC 247195^0^s
603l|Behemoth Bones|u|sn||||
603m|Trousers of the Ebon Giant|u|sn||||
603n|Blackmaw Chain Belt|u|sn||||
603o|Bloody Claws of Attack|w|sn||||m^247209^NPC 247209^0^s
603p|Shamanic Wristguards|w|sn||||m^247209^NPC 247209^0^s
603q|Veilpiercer Girdle|w|sn||||m^247209^NPC 247209^0^s
603s|Cowl of Dark Ambition|w|sn||||m^247231^NPC 247231^0^s
603t|Burnished Pridescales|w|sn||||m^247231^NPC 247231^0^s
603u|Scalding Flamehoof|w|sn||||m^247234^NPC 247234^0^s
603v|Bleak Eye Shoulderplates|w|sn||||m^247234^NPC 247234^0^s
603w|Horns of Varrox|w|sn||||m^247234^NPC 247234^0^s
603x|Fist of Revelation|w|sn||||m^269111^NPC 269111^0^s
603y|Apprentice's Protective Treads|w|sn||||m^269111^NPC 269111^0^s
6041|Sad-Sack Sandals|u|n||||
6042|Staff of Sorrow|u|n||||
6043|Truesight Rifle|u|n||||
6044|Furbolg Rib Protector|w|sn||||m^269151^NPC 269151^0^s
6045|Tunnelweb Pincer|w|sn||||m^250034^NPC 250034^0^s
6046|Octofinger Gauntlets|w|sn||||m^250034^NPC 250034^0^s
604f|Cryptwalker Bracers|Q|sn||||q^96394^The Restless Dead^10^^s
604g|Tomb Robber's Gloves|Q|sn||||q^96403^Important Heirlooms^10^^s
607h|Cloak of Wild Majesty|u|n||||
607l|Gloves of Stolen Divinity|u|n||||
607n|Bracers of Borrowed Power|u|n||||
607p|Darkened Apotheosis Signet|u|n||||
60a8|Invisible Dagger|u|n||||
60ea|Manaflare Robes|u|n||||
60eb|Manaflare Gloves|u|n||||
60ec|Manaflare Boots|u|n||||
60ee|Manaflare Mantle|u|n||||
60ef|Manaflare Crown|u|n||||
60ft|Old Leather Jacket|q|sn|a|||q^92867^Ground to Keep^34^a^s^1417^27.1^57^k
60ik|Rage of the Storm|q|sn||||q^96016^The Tempest's Weapons^35^^s^1417^59.8^27.6^k~q^79442^Quest 79442^35^h^s^1441^46.1^51.6^k
60il|Tidebringer's Claw|q|sn||||q^96016^The Tempest's Weapons^35^^s^1417^59.8^27.6^k~q^79442^Quest 79442^35^h^s^1441^46.1^51.6^k
60in|Lightning's Grasp|q|sn||||q^96016^The Tempest's Weapons^35^^s^1417^59.8^27.6^k~q^79442^Quest 79442^35^h^s^1441^46.1^51.6^k
60l4|Elementalist's Guard|q|sn||||q^96016^The Tempest's Weapons^35^^s^1417^59.8^27.6^k~q^79442^Quest 79442^35^h^s^1441^46.1^51.6^k
60o5|Serrated Raptor Claw|Q|sn|h|||q^95697^Changing Tastes^26^h^s^1454^57.4^53.4^k
60q0|Grimstitch Pants|u|n||||
60q3|Grimstitch Gloves|u|n||||
60q4|Grimstitch Spaulders|u|n||||
60q5|Grimstitch Mask|u|n||||
60q6|Grimstitch Boots|u|n||||
60q7|Grimstitch Chestpiece|u|n||||
60qa|Demonheart Spaulders|u|n||||
60qb|Demonheart Robes|u|n||||
60qe|Demonheart Leggings|u|n||||
60qf|Demonheart Skullcap|u|n||||
60qg|Demonheart Gloves|u|n||||
60qh|Demonheart Boots|u|n||||
60ql|Wildstalker's Gauntlets|u|n||||
60qn|Wildstalker's Legguards|u|n||||
60qo|Wildstalker's Breastplate|u|n||||
60qp|Wildstalker's Spaulders|u|n||||
60qq|Wildstalker's Helm|u|n||||
60qr|Gauntlets of Glory|u|n||||
60qs|Greaves of Glory|u|n||||
60qt|Legplates of Glory|u|n||||
60qu|Breastplate of Glory|u|n||||
60qv|Shoulders of Glory|u|n||||
60qw|Helm of Glory|u|n||||
60qx|Handguards of Glory|u|n||||
60qy|Sabatons of Glory|u|n||||
60qz|Legguards of Glory|u|n||||
60r0|Chestguard of Glory|u|n||||
60r1|Pauldrons of Glory|u|n||||
60r2|Greathelm of Glory|u|n||||
60r4|Robes of Conviction|u|n||||
60r5|Handguards of Conviction|u|n||||
60r6|Boots of Conviction|u|n||||
60r7|Leggings of Conviction|u|n||||
60r9|Pauldrons of Conviction|u|n||||
60ra|Halo of Conviction|u|n||||
60rb|Garb of Conviction|u|n||||
60rd|Treads of Conviction|u|n||||
60re|Pants of Conviction|u|n||||
60rf|Mantle of Conviction|u|n||||
60rg|Crown of Conviction|u|n||||
60rh|Justice Gauntlets|u|n||||
60ri|Justice Greaves|u|n||||
60rj|Justice Leggings|u|n||||
60rk|Justice Breastplate|u|n||||
60rl|Justice Spaulders|u|n||||
60rn|Justice Gloves|u|n||||
60ro|Justice Treads|u|n||||
60rp|Justice Legplates|u|n||||
60rq|Justice Tunic|u|n||||
60rr|Justice Epaulets|u|n||||
60rs|Justice Headpiece|u|n||||
60rt|Justice Greathelm|u|n||||
60ru|Justice Handguards|u|n||||
60rv|Justice Sabatons|u|n||||
60rw|Justice Legguards|u|n||||
60rx|Justice Chestguard|u|n||||
60ry|Justice Pauldrons|u|n||||
60s1|Spiritcaller Greaves|u|n||||
60s5|Spiritcaller Gauntlets|u|n||||
60s6|Spiritcaller Breastplate|u|n||||
60s7|Spiritcaller Helmet|u|n||||
60sa|Spiritcaller Leggings|u|n||||
60sc|Spiritcaller Spaulders|u|n||||
60sd|Spiritcaller Crown|u|n||||
60se|Spiritcaller Gloves|u|n||||
60sf|Spiritcaller Boots|u|n||||
60sg|Spiritcaller Kilt|u|n||||
60sh|Spiritcaller Embrace|u|n||||
60si|Spiritcaller Mantle|u|n||||
60sj|Spiritcaller Headdress|u|n||||
60sr|Grovekeeper Legguards|u|n||||
60su|Grovekeeper Chestguard|u|n||||
60sw|Grovekeeper Pauldrons|u|n||||
60sx|Grovekeeper Cover|u|n||||
60t6|Grovekeeper Headdress|u|n||||
60t7|Grovekeeper Spaulders|u|n||||
60t9|Grovekeeper Leggings|u|n||||
60ta|Grovekeeper Treads|u|n||||
60tb|Grovekeeper Gauntlets|u|n||||
60th|Grovekeeper Mitts|u|n||||
60ti|Grovekeeper Cowl|u|n||||
60tk|Grovekeeper Vest|u|n||||
60tl|Grovekeeper Trousers|u|n||||
60tm|Grovekeeper Stompers|u|n||||
60tn|Grovekeeper Grips|u|n||||
610i|Forest Oracle's Cloak|q|sn|a|||q^940^Teldrassil^6^a^s
610j|Courier's Wristguards|q|sn|a|||q^86574^Stonetalon Supply Run^20^a^s^1442^48.7^39.9^k
610k|Harpy Claw Ring|q|sn|h|||q^86576^Bloodfury Trinkets^21^h^s^1442^47.2^61.1^k
610l|Mountaineer's Greataxe|q|sn|a|||q^86585^Banner of the Fallen^12^a^s^1432^31.8^86.2^k
610m|Invader's Mace|q|sn|a|||q^86585^Banner of the Fallen^12^a^s^1432^31.8^86.2^k
610o|Repurposed Hair Band|q|sn|a|||q^86614^Silver of the Waves^15^a^s
610p|Daggerfang's Daggerfang|q|sn|a|||q^86758^Twisting the Knife^12^a^s^1432^81.8^61.8^k
610q|Essene's Hope|u|n||||
610r|Stonard Stompers|q|sn|h|||q^87451^Quest 87451^50^h^s
610s|Ancestral Waistcord|q|sn|h|||q^87451^Quest 87451^50^h^s
610t|Crystal-flecked Cord|q|sn||||q^87494^Microcrystal Contamination^50^^s
610u|Crystal-flecked Waistguard|q|sn||||q^87494^Microcrystal Contamination^50^^s
610v|Wicked Lich's Finger|u|n||||
610w|Ghastly Bow|u|n||||
610x|Roadwatcher's Confidence|q|sn|h|||q^95981^Watching the Roads^15^h^s
610y|Furred Belt|q|sn|h|||q^96130^Chakuyak^4^h^s^1412^46.9^59.6^k
610z|Raptorscale Pants|q|sn|h|||q^97223^Bloodtalon Matriarch^5^h^s^1411^55.2^75.5^k
6110|Depleted Ritual Band|q|sn|h|||q^97225^Forgotten Loa Idols^4^h^s^1411^55.9^74.5^k
6112|Thra's Friendship Bracelet|q|sn||||q^97326^Rocks to Rests^10^^s^1454^37.1^28.7^k
6113|Puk's Friendship Bracelet|q|sn||||q^97326^Rocks to Rests^10^^s^1454^37.1^28.7^k
6114|Brog's Friendship Bracelet|q|sn||||q^97326^Rocks to Rests^10^^s^1454^37.1^28.7^k
6115|Migi's Friendship Bracelet|q|sn||||q^97326^Rocks to Rests^10^^s^1454^37.1^28.7^k
6116|Makeshift Stormcaller|q|sn||||q^97282^Stormy Potential^6^^s^1411^46.4^22.9^k
6117|Mantle of Scaleslaying|q|sn|h|||q^97378^Mirrorscale^45^h^s^1456^61.4^80.6^k
6118|Pauldrons of Scaleslaying|q|sn|h|||q^97378^Mirrorscale^45^h^s^1456^61.4^80.6^k
6119|Shoulders of Scaleslaying|q|sn|h|||q^97378^Mirrorscale^45^h^s^1456^61.4^80.6^k
611a|Shoulderplates of Scaleslaying|q|sn|h|||q^97378^Mirrorscale^45^h^s^1456^61.4^80.6^k
611b|Hailgiant's Fists|q|sn||||q^97490^Halt the Hail^56^^s^1452^61.9^38.2^k
611c|Mountain Climbers|q|sn||||q^97490^Halt the Hail^56^^s^1452^61.9^38.2^k
611d|Frost's Whisper Pendant|q|sn||||q^97490^Halt the Hail^56^^s^1452^61.9^38.2^k
611f|Patchwing Pants|q|sn|h|||q^97558^Hides for the Forsaken^6^h^s
611g|Howlhide Vest|q|sn|h|||q^97558^Hides for the Forsaken^6^h^s
611h|Finscale Soles|q|sn|h|||q^97558^Hides for the Forsaken^6^h^s
611i|High Order Pendant|q|sn||||q^97987^Stormwind's High Order^53^^s^1423^50.9^11.6^k
611j|Windshaper Pendant|q|sn||||q^97988^Orgrimmar's Windshapers^53^^s^1423^50.9^11.6^k
611k|Shen'dorei Signet|q|sn||||q^97988^Orgrimmar's Windshapers^53^^s^1423^50.9^11.6^k~q^97987^Stormwind's High Order^53^^s^1423^50.9^11.6^k
611l|Swordfeather Cloak|q|sn|a|||q^98025^WANTED: Jai'vhanel^10^a^s^1439^37.2^44.2^k
611m|Replica Crescent Necklace|q|sn|a|||q^98027^Gleaming Crescent Necklace^22^a^s^1440^63^71.6^k
611n|Mathystra Channeling Orb|q|sn|a|||q^98028^Baron Marinous^17^a^s
611o|Onu's Patience|q|sn|a|||q^98028^Baron Marinous^17^a^s
611p|Weathered Deathstalker's Blade|q|sn||||q^98095^Valuable Vantages^20^^s^1424^64.1^53.8^k
611q|Expended Apothecary Vial|q|sn||||q^98095^Valuable Vantages^20^^s^1424^64.1^53.8^k
611r|Pelt Pants|q|sn|a|||q^98156^Packaged Pristine Pelts^24^a^s
611s|Knight's Lance|pq|sn|a|||q^98191^A Friend of the Family^20^a^s~p^6^a^c
611t|Royal Dagger|q|sn|a|||q^98191^A Friend of the Family^20^a^s
611u|Ti'ik's Tattered Trousers|q|sn||||q^98203^Witch Doctor Ti'ik^45^^s^1425^77.9^77.9^k
611v|Profane Ritual Robes|q|sn||||q^98203^Witch Doctor Ti'ik^45^^s^1425^77.9^77.9^k
611x|Sacrificial Shackles|q|sn||||q^98203^Witch Doctor Ti'ik^45^^s^1425^77.9^77.9^k
611y|Whelpscale Necklace|q|sn||||q^98205^Whelps are the Worst!^39^^s^1445^40.9^75.7^k
611z|Bleached Scale Vest|q|sn||||q^98205^Whelps are the Worst!^39^^s^1445^40.9^75.7^k
6120|Prospector's Signet|q|sn|a|||q^98216^Understanding Our Present^26^a^s^1437^38.8^52.3^k
6121|Excavation Cloak|q|sn|a|||q^98216^Understanding Our Present^26^a^s^1437^38.8^52.3^k
6122|Flamescarred Spellbook|q|sn|a|||q^98223^Old Habits^26^a^s^1437^53.5^54.5^k
6123|Dragonmaw Buckler|q|sn|a|||q^98223^Old Habits^26^a^s^1437^53.5^54.5^k
6125|Razormaw Shorts|q|sn|a|||q^98283^Carnage^25^a^s^1437^56.3^40.4^k
6126|Carnage Trousers|q|sn|a|||q^98283^Carnage^25^a^s^1437^56.3^40.4^k
6128|Fallen Dragon's Scepter|q|sn||||q^98297^Stopping the Cycle^29^^s^1437^49.4^42.1^k
6129|Trusty Sword|q|sn||||q^98297^Stopping the Cycle^29^^s^1437^49.4^42.1^k
612a|Subdued Dragon's Fang|q|sn||||q^98297^Stopping the Cycle^29^^s^1437^49.4^42.1^k
612b|Foulfur Gloves|q|sn|h|||q^98298^Quest 98298^11^h^s
612c|Glimmerchain Trousers|u|n||||
612d|Redstone Boots|u|n||||
612e|Bouquet of Auberdine Flowers|q|sn||||q^98208^Bloom of the Heavens^24^^s^1437^8^55.9^k
612f|Golem War Cloak|q|sn|a|||q^98310^Gleaning Our Future^27^a^s
612g|Rune-Etched Ring|q|sn|a|||q^98310^Gleaning Our Future^27^a^s
612h|Giantstone Medallion|q|sn|a|||q^98310^Gleaning Our Future^27^a^s
612i|Frosthowl's Footwarmers|q|sn|a|||q^98326^Frosthowl^5^a^s
612j|Spirit-buckle Belt|u|n||||
612k|Sailing Tunic|u|n||||
618j|Bear Fur Cowl|q|sn|h|||q^97404^Quest 97404^55^h^s
619u|Elderwild Construction Hammer|q|sn||||q^92446^Head Scratcher^55^^s^2482^13.9^54.8^k
619v|Greatflank Flayer|q|sn||||q^92446^Head Scratcher^55^^s^2482^13.9^54.8^k
619w|Nature's Cull|q|sn||||q^92446^Head Scratcher^55^^s^2482^13.9^54.8^k
61a6|Rusthowl's Worn Collar|R|sn||||R^263935^NPC 263935^0^s
61a7|Ragged Colors|u|n||||
61a8|Wail of Death|R|sn||||R^249226^Death Wailer^0^s
61b0|Blade of Bandarion|u|n||||
61b6|Field Researcher's Loop|q|sn||||q^79536^Quest 79536^20^^s^1458^73.4^33^k
61b7|Philanthropist's Ring|q|sn||||q^79536^Quest 79536^20^^s^1458^73.4^33^k
61b8|Museum Keeper's Chain|u|n||||
61b9|Antique Bulwark|u|n||||
61bk|Gul'gash's Greathammer|R|sn||||R^259758^Gul'gash^0^s
61bm|Dragonscale Buckler|R|sn||||R^263141^Scaldaron^0^s
61bt|Corrupted Riverglades Pendant|R|sn||||R^257034^Mad Marrius^0^s
61bw|Iron Star|q|sn||||q^79980^Scramble^19^^s
61bx|Well-Worn Pitchfork|R|sn||||R^256410^Reginald Holmsby^0^s
61c1|Twilight Forgehammer|R|sn||||R^258032^Twilight Forgemaster^0^s
61c2|Robes of the Blind Cultist|R|sn||||R^256892^Kargra the Blind^0^s
61c9|Loop of Sacrifice|q|sn||||q^95885^The Offering of Blood^20^^s^1421^58.1^69.8^k
61cb|Lakeshire Firefighter's Headband|u|n||||
61cc|Rog'mar Trainee Shoulderpads|R|sn||||R^259801^Mosh'gra^0^s
61cl|Restored Cloth Helm|u|n||||
61cm|Restored Cloth Shoulders|u|n||||
61cn|Restored Cloth Vest|u|n||||
61co|Restored Cloth Bracers|u|n||||
61cp|Restored Cloth Handwraps|u|n||||
61cq|Restored Cloth Belt|u|n||||
61cr|Restored Cloth Pants|u|n||||
61ct|Restored Leather Hood|u|n||||
61cu|Restored Leather Spaulders|u|n||||
61cw|Restored Leather Wristcuffs|u|n||||
61cx|Restored Leather Gloves|u|n||||
61cy|Restored Leather Strap|u|n||||
61cz|Restored Leather Chaps|u|n||||
61d0|Restored Leather Boots|u|n||||
61d1|Restored Mail Coif|u|n||||
61d2|Restored Mail Shoulderguards|u|n||||
61d3|Restored Mail Chestpiece|u|n||||
61d4|Restored Mail Wristguards|u|n||||
61d5|Restored Mail Clasps|u|n||||
61d6|Restored Mail Belt|u|n||||
61d7|Restored Mail Legguards|u|n||||
61d8|Restored Mail Boots|u|n||||
61dh|Restored Cloak|u|n||||
61dk|Restored Chopper|u|n||||
61dl|Restored Cleaver|u|n||||
61dm|Restored Dagger|u|n||||
61dn|Restored Basher|u|n||||
61do|Restored Smasher|u|n||||
61ds|Restored Shortsword|u|n||||
61dv|Restored Buckler|u|n||||
61dw|Restored Bow|u|n||||
61dx|Restored Wand|u|n||||
61ea|Kurmokk's Pelt|u|n||||
61ee|Murloc Oracle's Dagger|u|n||||
61ib|Fishscale Hauberk|u|n||||
61ig|Surveyor's Gloves|R|sn||||R^14492^Verifonix^0^s
61j9|Whelpfire Wand|R|sn||||R^14272^Snarlflare^0^s
61ja|Bound Bracers|R|sn||||R^14269^Seeker Aqualon^0^s
61jb|Boulderheart Band|R|sn||||R^14273^Boulderheart^0^s
61l5|Gnoll Hide Boots|R|sn||||R^100^Gruff Swiftbite^0^s
61lf|Lost Chieftain's Greatsword|u|n||||
61lg|Flesheater's Scales|u|n||||
61lh|Saltwater Shawl|u|n||||
61lj|Emerald Watcher's Dreamstaff|u|n||||
61lk|Wyrmak's Cuirass|u|n||||
61ll|Ravaged Leather Leggings|u|n||||
61lm|Tusk of Grunter|u|nU||||
61lo|Corsepickers|u|n||||
61lq|Twisted Shadow Staff|u|n||||
61lv|Braided Seer Stones|u|n||||
61lw|Stonegaze Wand|u|n||||
61lx|Dreadscorn's Spaulders|u|n||||
61lz|Clack's Claw|u|n||||
61m2|Unyielding Battle Signet|u|n||||
61m3|Scales of the Devourer|u|n||||
61m5|Reaver's Repeater|u|n||||
61mo|Ragged Dark Iron Cuffs|u|n||||
61mp|Deathmaw's Guise|R|sn||||R^10077^Deathmaw^0^s
61n4|Tim's Lost Rib|q|sn||||q^98545^Leonid's Letter^10^^s^1420^22^44.8^k
61na|Gruklash's Basher|u|n||||
61nb|Shin Slicers|u|n||||
61ne|Ogre Sorcerer Belt|u|n||||
61nk|Flame Seared Signet|R|sn||||R^10078^Terrorspark^0^s
61np|Dragonblood Greatsword|u|n||||
61ns|Heart of Smoldar|u|n||||
61ny|Blackheart's Vest|u|n||||
61o1|Unbreakable Golem Grips|u|n||||
61t7|Malignant Root|u|sn||||
61t8|Webwood Slicer|q|sn|a|||q^98403^Twisted Hatred^7^a^s^1438^55.5^56.9^k
620m|Combat Tuning Wrench|u|n||||
620n|Golem Fist|R|snr||||R^2751^War Golem^0^s
620r|Shadowforge Shield|u|n||||
620s|Groundshaker's Bindings|u|n||||
620t|Broken Tooth's Flayed Hide|u|n||||
620u|Firebird's Cowl|R|sn||||R^2931^Zaricotl^0^s
620w|Earth-Infused Rockguards|R|sn||||R^2754^Anathemus^0^s
620x|Siegebreaker's Blaster|R|sn||||R^2749^Siege Golem^0^s
6214|Fireflare Handwraps|R|sn||||R^8277^Rekk'tilac^0^s
622v|Xorothian Footwraps|u|n||||
622w|Scalding Staff|u|n||||
622x|Mastrogonde's Sinister Gown|u|n||||
6230|Silkspun Gloves|u|n||||
6233|Emogg's "Crusher"|u|n||||
6236|Feather-Stitched Moccasins|Rd|sn||||d^33^^0^0^s~R^211965^Carrodin^0^s
623h|Dissolved Locket|u|n||||
623i|Gnawed Bone|u|nU||||
623j|Bog Pickers|R|sn||||R^14424^Mirelow^0^s
623m|Dragonmaw Battle Shroud|R|sn||||R^1037^Dragonmaw Battlemaster^0^s
624s|Shadow Scalper|u|nr||||
624u|Molok's Masher|u|n||||
624v|Needletooth's Needletooth|R|snr||||R^217836^Needletooth^0^s
624w|Shadow Council Apprentice's Mantle|u|n||||
624x|Ruul's Secondstone|u|n||||
624y|Rotting Meat|u|n||||
6252|Dun Garok Rifle|R|sn||||R^14275^Tamra Stormpike^0^s
6253|Naga Maiden's Gown|R|sn||||R^14277^Lady Zephris^0^s
6255|Bloodstained Pants|R|sn||||R^14281^Jimmy the Bleeder^0^s
6258|Imbued Scaled Cuffs|u|n||||
6259|Durable Bearhide Pauldrons|R|sn||||R^14280^Big Samras^0^s
625d|Gnoll Shaman's Staff|R|sn||||R^14278^Ro'Bark^0^s
62k5|Denmother's Hide|u|n||||
62k6|Heart of Alterac|u|n||||
62k7|Syndicate Executioner's Slicer|u|n||||
62kb|Bearhide Vicegrips|R|sn||||R^12432^Old Vicejaw^0^s
62n5|Gorefang's Runners|R|sn||||R^12431^Gorefang^0^s
62pw|Decaying Flesh Belt|R|sn||||R^271080^Blightsculler^0^s
62py|Bayne's Bite|R|sn||||R^10356^Bayne^0^s
62q7|Fellicent's Bindings|R|sn||||R^10358^Fellicent's Shade^0^s
62q9|Batwing Bindings|R|sn||||R^10357^Ressan the Needler^0^s
62qg|Cracked Carapace Hauberk|R|sn||||R^10359^Sri'skulk^0^s
62s9|Moonchaser's Headdress|u|n||||
6360|Cliff Jumpers|u|n||||
6361|Ironback Signet|u|n||||
6362|Eluvi'tor|u|nU||||
6363|Dissolved Link Legguards|u|n||||
6366|Witherheart's Stabber|u|n||||
636a|High Elf's Recurve|u|sn||||
636l|Berserker's Wraps|u|n||||
636n|Witherbark Hatecleaver|R|sn||||R^8219^Zul'arek Hatefowler^0^s
636o|Cliffbreaker's Pauldrons|u|n||||
636p|Crown of Maldazzar|u|n||||
636q|Husk of the Husk|u|n||||
636r|Rusted Family Memento|u|n||||
636u|Dreadwhisper's Touch|u|n||||
6373|High Clerist's Seal|u|n||||
637a|Scarlet Executioner's Guise|u|n||||
637f|Scarlet Forgemaster's Bindings|R|sn||||R^1843^Foreman Jerris^0^s
637l|Everstaring Abomination Eye|u|n||||
637o|Horseman's Unyielding Shroud|u|n||||
637p|Blade of Senseless Slaughter|u|n||||
637q|Signet of the Soulless Rider|u|n||||
637s|Cultist's Cuffs|u|n||||
637t|Wildhammer Soldier's Spaulders|u|n||||
6396|Unmovable Sabatons|u|n||||
6399|Ranger Lord's Longsword|u|n||||
639a|Mossflayer Warlord's Girdle|R|sn||||R^10822^Warlord Thresh'jin^0^s
639d|Treads of Rotting Flesh|u|n||||
639h|Duskstalker's Hide|R|sn||||R^14430^Duskstalker^0^s
639i|Gnarlpine War Staff|u|sn||||
639j|Blackmoss Robes|u|n||||
639p|Impcaster's Staff|R|sn||||R^2191^Licillin^0^s
639q|Serrated Shadowclaw|u|n||||
639t|Sinslayer's Smasher|R|sn||||R^7017^Lord Sinslayer^0^s
63a1|Greymist Gauntlets|u|n||||
63a3|Crazed Firecaller's Cloak|u|n||||
63a8|Furbolg Loincloth|u|n||||
63a9|Moongazer's Wand|u|nr||||
63ad|Hide of Mongress|u|n||||
63af|Death Howl's Guise|u|n||||
63av|Ancient Lichen Vestments|R|sn||||R^7104^Dessecus^0^s
63ay|Slime-Coated Gloves|u|n||||
63b8|Vial of Vile Liquid|R|sn||||R^14340^Alshirr Banebreath^0^s
63ba|Rage Paw|u|n||||
63bx|Eternally Frozen Band|R|snU||||R^10198^Kashoch the Reaver^0^s
63c1|Icesworn Decapitator|u|n||||
63c5|Magically Fortified Legguards|u|n||||
63c6|Howling Hide|u|n||||
63ca|Wintersaber Hide Lined Gloves|R|sn||||R^10200^Rak'shiri^0^s
63cc|Furbolg Shaman's Girdle|u|n||||
63ce|Ancient Giant's Gaze|u|n||||
63cq|Queen Guard's Royal Seal|u|n||||
63cr|Horn of Antilos|u|n||||
63ct|Feardred's Gauntlets|u|n||||
63cu|Battleguard Captain's Sticker|R|sn||||R^5824^Captain Flat Tusk^0^s
63cv|Felweaver's Staff|R|sn||||R^5822^Felweaver Scornn^0^s
63ds|Flayed Scorpid Bands|u|n||||
63dt|Centaur Raider's Axe|R|sn||||R^5808^Warlord Kolkanis^0^s
63du|Invading Marine's Shield|R|sn||||R^5809^Watch Commander Zalaphil^0^s
63dv|Geolord's Mitts|R|sn||||R^5826^Geolord Mottle^0^s
63ex|Venture Company Legguards|R|sn||||R^5787^Enforcer Emilgund^0^s
63fi|Budding Leaf Belt|R|sn||||R^4030^Vengeful Ancient^0^s
63fj|Faerie Dragon's Skin|u|n||||
63fm|Whipfang's Skinsearer|R|sn||||R^5932^Taskmaster Whipfang^0^s
63fz|Seared Grove Shoulderpads|R|sn||||R^5930^Sister Riven^0^s
63g0|Foreman's Helm|R|sn||||R^5931^Foreman Rigger^0^s
63g1|Sorrow's Shroud|u|n||||
63g3|Shapeshifting Sentinel's Strides|R|sn||||R^5916^Sentinel Amarassan^0^s
63hn|Dendweller's Hammer|u|n||||
63kt|Ursol'lok's Paws|u|n||||
63ku|Snapped Branch Wand|u|n||||
63l7|Ankle Slicers|u|n||||
63nf|Flame Seared Sword|u|n||||
63ng|Apothecary's Concoction|R|sn||||R^3735^Apothecary Falthis^0^s
63o8|Carved Furbolg Tooth|u|n||||
63o9|Arcane Charged Robes|u|n||||
63ob|Still Water Band|u|n||||
63oc|Den Guardian's Crusher|u|n||||
63oe|Slimy Sword|u|n||||
63og|Frostbitten Staff|u|n||||
63oj|Basilisk Sinew Belt|u|n||||
63ok|Demonstrike Emblem|u|n||||
63oo|Hyena Hide Helm|u|n||||
63op|Accursed Legguards|u|n||||
63or|First Mate Band|dw|sn||||d^36^Mr. Smite^7.32^0^s~m^646^Mr. Smite^0^s
63os|Band of the Better Half|u|n||||
63ot|Royal Satyr Slicer|u|n||||
63sb|Sturdy Bearhide Legguards|u|n||||
63sf|Hippogryph Down Leggings|R|sn||||R^5347^Antilus the Soarer^0^s
63sg|Diamond Studded Belt|u|n||||
63si|Naga Caster's Staff|u|n||||
63sr|Silithid Sinew Crossbow|u|n||||
63sy|Windserpent Scaled Cloak|u|n||||
63xv|Snarling Fang|u|n||||
63xz|Yeti Hide Stompers|R|sn||||R^5346^Bloodroar the Stalker^0^s
63yf|Black Brood Battleguards|u|n||||
63yi|Ooze Rummagers|u|n||||
63z4|Ooze Dripping Robes|u|n||||
63z5|Swamp Roamer's Band|u|n||||
63z9|Ripscaled Cuffs|u|n||||
63zb|Twitching Eye|R|sn||||R^14230^Burgle Eye^0^s
63zg|Serrated Raptor Teeth|u|n||||
63zh|Rot-Fused Greaves|R|sn||||R^14235^The Rot^0^s
63zi|Darkmist Dirk|u|n||||
63zj|Marsh Serpent's Scales|u|n||||
641l|Nature's Sting Legguards|u|n||||
641y|Wyvern Heart Band|u|n||||
641z|Banished Centaur's Pauldrons|R|sn||||R^5933^Achellios the Banished^0^s
6420|Kobold Firestarter|u|n||||
642k|Foulmountain Family Hammer|u|sn||||
6430|Mystmane's Pelt|R|sn||||R^259388^Mystmane^0^s
6438|Worn Ranger's Dagger|R|sn||||R^255887^Slydris^0^s
643a|Chipped Spellstaff|R|sn||||R^255887^Slydris^0^s
643b|Explorer's Shortsword|R|sn||||R^255887^Slydris^0^s
643p|Skyseer's Gloves|R|sn||||R^259398^Galemender Delanea^0^s
643q|Scout Ranger's Gloves|p|sn|h|||p^1^h^c
643r|Thendal Watcher's Gloves|R|sn||||R^259398^Galemender Delanea^0^s
6440|Skyseer's Slippers|R|sn||||R^259394^Snapbeak the Quick^0^s
6444|Scout Ranger's Boots|Rp|sn|h|||R^259394^Snapbeak the Quick^0^s~p^1^h^c
6445|Thendal Watcher's Boots|u|n||||
6448|Skyseer's Belt|u|n||||
6449|Scout Ranger's Belt|Rp|sn|h|||R^256492^Fernfeather^0^s~p^1^h^c
644a|Thendal Watcher's Belt|u|n||||
644f|Cracked Blacksmith Hammer|c|n||||c^Blacksmithing^110^1317962^f
644s|Dull Sawblade|dw|sn||||d^36^Sneed^34.15^0^s~m^642^Sneed's Shredder^0^s
645s|Taurenbane's Family Cleaver|R|sn||||R^5859^Hagg Taurenbane^0^s
645t|Raptor Hide Cloak|R|sn||||R^5842^Takk the Leaper^0^s
645u|Signet of the Zhevra|R|sn||||R^5831^Swiftmane^0^s
645v|Mark of the Pack Leader|u|n||||
645w|Puncturing Spear|u|sn||||
6462|Kodohide Legguards|R|sn||||R^5827^Brontus^0^s
6463|Centaur War Chain|R|sn||||R^5841^Rocklance^0^s
6468|Guard Captain's Barrier|R|sn||||R^5851^Captain Gerogg Hammertoe^0^s
6469|Feather Padded Treads|R|sn||||R^5830^Sister Rathtalon^0^s
646a|Alliance Outrunner's Sword|R|sn||||R^5798^Thora Feathermoon^0^s
646b|Alliance Outrunner Bow|R|sn||||R^5797^Aean Swiftriver^0^s
646c|Alliance Outrunner Healing Rod|R|sn||||R^5799^Hannah Bladeleaf^0^s
646e|Alliance Outrunner Staff|R|sn||||R^5800^Marcus Bel^0^s
646f|Foreman's Enforcers|R|sn||||R^5835^Foreman Grills^0^s
64zs|Sword of Mourning|q|sn||||q^99187^Quest 99187^53^^s^1420^17.6^67.5^k
650a|Honorbound Cloak|q||h|286427||q^93739^Exploring the Horde^8^h^s^1454^32^37.8^k
650b|Cloak of the Honored Guest|q|sn|a|286426||q^93963^Exploring the Alliance^8^a^s^1453^80.1^38.5^k
650c|Band of Bossman|w|sn||||m^264773^NPC 264773^0^s
650d|Big-Belly Belt|w|sn||||m^264773^NPC 264773^0^s
650e|Toofbreaker|w|sn||||m^264773^NPC 264773^0^s
6539|Cheetah Hide Grips|R|sn||||R^5865^Dishu^0^s
653a|Silithid Piercer|R|sn||||R^3253^Silithid Harvester^0^s
653b|Sludge-Stained Band|R|sn||||R^3295^Sludge Beast^0^s
653c|Heckler's Hide|R|sn||||R^5829^Snort the Heckler^0^s
653d|Thunderstomp's Horn|R|snr||||R^5832^Thunderstomp^0^s
653g|The Skyblade|u|n||||
653h|Bael'dun Tankard|R|sn||||R^5848^Malgin Barleybrew^0^s
653s|Sandcaster's Mantle|R|sn||||R^8200^Jin'Zallah the Sandbringer^0^s
653u|Warleader's Signet|R|sn||||R^8199^Warleader Krazzilak^0^s
653w|Winds of Tanaris|u|n||||
6549|Firebird Leggings|R|sn||||R^8207^Greater Firebird^0^s
654a|Silithid Flesh Bindings|R|sn||||R^8205^Haarka the Ravenous^0^s
654b|Silithid Hauberk|u|n||||
654c|Ogre Casting Cloak|u|n||||
654u|Silithid Queen's Husk|u|n||||
6551|Calm Air Band|u|nU||||
655d|Krellack's Carapace|u|n||||
655g|Sand-Covered Silk Sash|u|n||||
655h|King Mosh's Tooth|u|n||||
655i|Gruff's Tough Tongue|u|n||||
655k|Matriarch's Prowlers|u|n||||
655m|Clutchmother's Guards|u|n||||
655n|Big Basher's Belt|R|sn||||R^6585^Uhk'loc^0^s
6567|Ambassador's Bloodrobes|R|sn||||R^7895^Ambassador Bloodrage^0^s
6568|High Priestess's Kilt|u|n||||
6569|Cannibal's Cleaver|u|n||||
656d|Reforged Atal'ai Spear|u|n||||
656e|Gill's Gills|w|sn||||m^264177^NPC 264177^0^s
656h|Tidebound Dagger|w|sn||||m^264177^NPC 264177^0^s
656i|Pyromancer's Baton|w|sn||||m^260468^NPC 260468^0^s
656j|Flamestarter's Signet|w|sn||||m^260468^NPC 260468^0^s
656q|Umbral Scaled Belt|w|sn||||m^264172^NPC 264172^0^s
656u|Deep-Dweller's Grips|w|sn||||m^264172^NPC 264172^0^s
658o|Kolkar Hammer|q|sn|h|||q^99123^Lost in the Shadows^4^h^s^1411^46.3^78.7^k
658p|Kolkar Bow|q|sn|h|||q^99123^Lost in the Shadows^4^h^s^1411^46.3^78.7^k
658q|Pristine Orcish Dagger|q|sn|h|||q^99052^Threat from Below^8^h^s
658r|Aggor's Refitted Belt|q|sn|h|||q^99052^Threat from Below^8^h^s
658t|Fightin' Fish|q|sn|a|||q^99130^An Enticing Offer^4^a^s
6590|Proud Brave's Guard|q|sn|h|||q^99082^The High Chieftain^6^h^s
6593|Riptear's Spare Arm|q|sn|h|||q^99156^Rear Guard Patrol^10^h^s^1420^65.5^60.2^k
6594|Thrice-Stitched Flesh|q|sn|h|||q^99156^Rear Guard Patrol^10^h^s^1420^65.5^60.2^k
6595|Furlfeather Ring|R|sn||||R^276194^Dustwind Eggtender^0^s
6598|Bristlebark Bow|R|sn||||R^276189^Matriarch Bristlefur^0^s
6599|Wrathroot|R|sn||||R^276099^Wrathvine^0^s
659a|Wisesight Wand|u|n||||
659b|Ghostfang's Steps|R|sn||||R^276111^Ghostfang^0^s
659c|Igleggings|R|sn||||R^276108^Thornstarter Igleg^0^s
659d|Snarlsnout Shooter|R|sn||||R^276109^Snarlsnout^0^s
659e|Ukta's Conduit|R|sn||||R^276105^Stormherald Ukta^0^s
659f|Helm Splitter|R|sn||||R^276089^The Condemned One^0^s
65fl|Sword of the Fallen|dw|sn||||d^2999^Bjork^7.14^0^s~d^2999^Rath'mael^6.06^0^s
65fm|Rotmender's Garb|dw|sn||||d^2999^Witherfang^6.9^0^s~d^2999^The Abandoned^6.9^0^s
65fn|Rotmender's Gloves|dw|sn||||d^2999^Witherfang^6.9^0^s~d^2999^Rath'mael^6.06^0^s
65fo|Rotmender's Sash|dw|sn||||d^2999^Bjork^7.14^0^s~d^2999^The Abandoned^6.9^0^s
65fp|Death Bindings|d|sn||||d^2999^Viktor the Vile^3.7^0^s
65fq|Unearthed Barrier|w|sn||||m^260803^Highland Spider^0^s
65fr|Ancient Cleaver|u|sn||||
65fs|Mark of the Marsh|u|sn||||
65ft|Thicket Bindings|w|sn||||m^260801^NPC 260801^0^s
65fu|Abandoned Leggings|d|n||||d^2959^^0^0^c
65fv|Violet Sorcerer's Sandals|d|sn||||d^2959^^0^0^s
65fw|Violet Sorcerer's Leggings|d|sn||||d^2959^^0^0^s
65fx|Violet Sorcerer's Wraps|d|sn||||d^2959^Arcane Anomaly^5^0^s
65fy|Arcane Remnant Leggings|d|n||||d^2959^^0^0^c
65fz|Roused Nature Footwraps|w|sn||||m^255066^NPC 255066^0^s
65g0|Construct's Grips|d|sn||||d^2959^^0^0^s
65g1|Suffused Bindings|w|sn||||m^247003^NPC 247003^0^s
65g2|Tattered Kirin Tor Cloak|w|sn||||m^246664^NPC 246664^0^s~m^255066^NPC 255066^0^s
65g3|Guardian's Emblem|d|sn||||d^2959^^0^0^s
65g4|City Guard's Tarnished Blade|d|sn||||d^2959^^0^0^s
65g5|Depth-Risen Leggings|w|sn||||m^258797^NPC 258797^0^s
65g6|Deep Flora Bindings|w|sn||||m^259979^NPC 259979^0^s
65g7|Deathcrawler's Chest|w|sn||||m^258799^NPC 258799^0^s~m^259979^NPC 259979^0^s
65g8|Skin-Flayed Footguards|w|sn||||m^263899^NPC 263899^0^s
65g9|Waterlogged Shoulderpads|w|sn||||m^263899^NPC 263899^0^s
65ga|Risen Sentry's Links|w|sn||||m^258792^NPC 258792^0^s
65gb|Corroded Handguards|w|sn||||m^258792^NPC 258792^0^s~m^258799^NPC 258799^0^s
65gc|Touch of the Depths|w|sn||||m^258799^NPC 258799^0^s~m^258804^NPC 258804^0^s
65gd|Sword of Dismemberment|u|sn||||
65ge|Resurged Axe|w|sn||||m^258792^NPC 258792^0^s
65gf|Stretched Footpads|w|sn||||m^258040^NPC 258040^0^s~m^258042^NPC 258042^0^s
65gg|Ogre Magi's Mantle|w|sn||||m^257885^NPC 257885^0^s~m^258042^NPC 258042^0^s
65gh|Twilight Enforcer's Legs|w|sn||||m^258042^NPC 258042^0^s~m^257900^NPC 257900^0^s
65gi|Outrider's Gloves|w|sn||||m^258102^NPC 258102^0^s
65gj|Guise of Battle|w|sn||||m^257885^NPC 257885^0^s~m^257900^NPC 257900^0^s
65gk|Krol'dok Warplate Gauntlets|d|sn||||d^33^^0^0^s
65gl|Krol'dok Warplate Legplates|w|sn||||m^258687^NPC 258687^0^s~m^258042^NPC 258042^0^s
65gm|Krol'dok Warplate Pauldrons|w|sn||||m^258687^NPC 258687^0^s~m^258042^NPC 258042^0^s
65gn|Supreme Smasher|w|sn||||m^258100^NPC 258100^0^s~m^258104^NPC 258104^0^s
65go|Shadow-Seer Orb|w|sn||||m^258040^NPC 258040^0^s~m^258102^NPC 258102^0^s
65gp|Chaplain's Mitre|w|sn||||m^255276^NPC 255276^0^s
65gq|Compound Gloves|u|n||||
65gr|Defias Enforcer's Mask|w|sn||||m^255995^NPC 255995^0^s~m^255377^NPC 255377^0^s
65gs|Defias Enforcer's Chest|w|sn||||m^255262^NPC 255262^0^s~m^255271^NPC 255271^0^s
65gt|Defias Enforcer's Prowlers|w|sn||||m^255267^NPC 255267^0^s~m^255271^NPC 255271^0^s
65gu|Spaulders of Containment|w|sn||||m^255373^NPC 255373^0^s~m^255377^NPC 255377^0^s
65gv|Iron-Wrought Cuffs|u|n||||
65gw|Mark of Captivity|w|sn||||m^255271^NPC 255271^0^s
65gx|Enchantresses' Spire|w|sn||||m^255373^NPC 255373^0^s
65gy|Escape Plan|w|sn||||m^255271^NPC 255271^0^s
65h0|Tormented Cuffs|u|n||||
65h1|Nature Guardian's Legguards|u|n||||
65h2|Blackmaw Bindings|u|n||||
65h3|Spearfisher's Waders|w|sn||||m^280423^Blackmaw Thrall^0^s
65h4|Den Champion's Binding|u|n||||
65h5|Furbolg Berserker's Boots|w|sn||||m^280424^Blackmaw Headhunter^0^s
65h6|Grove Subjugator's Blade|w|sn||||m^255347^Legashi Slayer^0^s~m^247248^NPC 247248^0^s
65h7|Demon Worshipper's Necklace|w|sn||||m^247235^NPC 247235^0^s
65h8|Satyr's Touch|w|sn||||m^247235^NPC 247235^0^s~m^247248^NPC 247248^0^s
65h9|Shaper's Robe|u|n||||
65ha|Naturopathy Footpads|u|n||||
65hb|Tattered Explorer's Cuffs|u|n||||
65hc|Dinosaur Hide Belt|u|n||||
65hd|Time-Forgotten Bindings|u|n||||
65he|Pauldrons of the Stone Guardian|u|n||||
65hf|Predaceous Band|u|n||||
65hg|Predator's Shroud|u|n||||
65hh|Ancient Mattock|u|n||||
65hi|Pylon Poker|u|n||||
65hv|Footman's Pocketknife|q|sn|a|||q^11^Riverpaw Gnoll Bounty^6^a^s^1429^24.3^74.5^k
65hx|Cheese Knife|q|sn|a|||q^224^In Defense of the King's Lands^10^a^s^1432^22.1^73^k
65hy|Darnassian Knife|q|sn|a|||q^98025^WANTED: Jai'vhanel^10^a^s^1439^37.2^44.2^k
65hz|Serrated Knife|v|sn||||V^257422^3612^^s
65i0|Beastculler's Knife|q|sn|h|||q^98093^Field to Clear^18^h^s
65i2|Wizlo's Tuning Wrench|q|sn|h|||q^5151^Hypercapacitor Gizmo^25^h^s^1441^21.5^32.5^k
65i3|Dragonmaw Skinflayer|q|sn|a|||q^474^Defeat Nek'rosh^27^a^s^1437^47.5^46.8^k
65i4|Excavated Dagger|w|sn||||m^260804^Highland Lurker^0^s
65i5|Yeti Skinner|q|sn|a|||q^565^Bartolo's Yeti Fur Cloak^29^a^s^1424^49.5^55.6^k
65i6|Skypierce Javelin|u|sn||||
65i8|Bladewhisper's Namesake|q|sn||||q^95912^WANTED: Blademaster Kaijo^38^^s^2548^65.9^81.1^k
65i9|Orwin's Axe|q|sn|h|||q^2987^Gordunni Cobalt^38^h^s^1444^75.7^44.3^k
65ib|Belgrom's Revenge|q|sn|h|||q^91531^Quest 91531^50^h^s^1447^22.3^51.5^k
65ic|Noggle's Razorblade|q|sn||||q^8282^Quest 8282^54^^s^1451^51.7^38.6^k
680t|Berdun's Trusty Rifle|q|sn||||q^91608^Gettin' Buzzed^45^h^s^1447^21.9^52.1^k~q^89013^Gettin' Buzzed^45^^s^1447^12.6^77.3^k]==]
ns.gfVendor = {[225]="Gavin Gnarltree^1431^73.7^48.9",[1243]="Hegnar Rumbleshot^1426^40.8^65.1",[2482]="Zarena Cromwind^1434^28.4^75.4",[2483]="Jaquilina Dramet^1434^35.7^10.7",[2684]="Rizz Loosebolt^1416^47.4^35.2",[2845]="Fargon Mortalak^1434^29^75",[2849]="Qixdi Goodstitch^1434^28.2^77.5",[3096]="Captured Servant of Azora^1433^69.2^79.5",[3134]="Kzixx^1431^81.9^19.9",[3160]="Huklah^1411^40.6^67.8",[3161]="Rarc^1411^40.5^67.9",[3166]="Cutac^1411^53.1^41",[3167]="Wuark^1411^52^41.1",[3180]="Dark Iron Entrepreneur^1437^46.6^18.2",[3315]="Tor'phan^1454^62.6^50.4",[3316]="Handor^1454^62.8^44.8",[3359]="Kiro^1454^73.1^42.2",[3491]="Ironzar^1413^62.2^37.5",[3493]="Grazlix^1413^62.2^38.4",[3534]="Wallace the Blind^1421^43.8^84.5",[3536]="Kris Legace^1424^80.1^38.9",[3658]="Lizzarik^1413^61.8^38.3",[3683]="Kiknikle^1413^41.8^38.6",[3684]="Pizznukle^1413^41.8^38.6",[3952]="Aeolynn^1440^34.5^49.6",[3953]="Tandaan Lightmane^1440^34.6^49.8",[4085]="Nizzik^1442^62.8^40.2",[4086]="Veenix^1442^58.3^51.7",[4164]="Cylania^1457^59.1^45.8",[4187]="Harlon Thornguard^1439^37.1^41.3",[4232]="Glorandiir^1457^63.9^58.9",[4236]="Cyridan^1457^53^80.4",[4240]="Caynrus^1457^56.9^76.1",[5122]="Skolmin Goldfury^1455^71.7^66.1",[5156]="Maeva Snowbraid^1455^38.7^5.4",[7976]="Thalgus Thunderfist^1455^61.4^89.1",[8129]="Wrinkle Goodsteel^1446^50.8^27.6",[11555]="Gorn One Eye^1448^65.2^2.7",[11874]="Masat T'andr^1435^26.3^31.6",[12023]="Kharedon^1450^56.6^29.8",[12024]="Meliri^1450^51.3^42.3",[12029]="Narianna^1450^53.3^42.7",[12777]="Captain Dirgehammer^1453^75.9^67",[12792]="Lady Palanseer^1454^37.2^64.7",[12793]="Brave Stonehide^1454^36.6^65.9",[12799]="Sergeant Ba'sha^1454^41.5^68.6",[12805]="Officer Areyn^1453^76.8^65.9",[12957]="Blimo Gadgetspring^1447^45.3^90.8",[13217]="Thanthaldis Snowgleam^1416^39.5^81.7",[13219]="Jekyll Flandring^1416^62.8^59.4",[14581]="Sergeant Thunderhorn^1454^36.9^67.1",[14753]="Illiyana Moonblaze^1440^61.5^83.8",[14754]="Kelm Hargunth^1413^46.7^8.4",[14828]="Gelvas Grimegate^1429^41.5^69",[14846]="Lhara^1429^41.3^69.8",[15078]="Jang^1434^27.4^76.9",[15126]="Rutherford Twing^1417^73.4^29.8",[15127]="Samuel Hawke^1417^46^45.4",[28990]="Anthony Durain^1416^20.2^63.7",[32333]="NPC 32333^1416^16.2^70.6",[32334]="Nixi Fireclaw^1416^16.2^71.2",[227853]="Pix Xizzix^1434^28.5^75.8",[230319]="Deliana^1455^43.7^52.2",[251364]="Destin Thriceforged^2521^43.4^23.6",[251365]="Jolee Brightmeadows^2521^43.4^23.6",[251965]="Fevrath Skyhammer^2521^43.4^23.5",[251981]="Sheddle Glossgleam^1416^16.4^65.5",[251997]="Norvin Alderman^1416^15.9^65.5",[252000]="Brammold Deepmine^1416^15.9^68.7",[252019]="Abra Cadabra^1416^12.1^70.3",[255897]="Friz Frazzlespark^2548^77.2^52.9",[256507]="Belann Windwood^2521^62.9^77.3",[256629]="Dala Fairmaw^2482^21^78.4",[257422]="Railee Thriceforged^2521^59^75.5",[260566]="Fizzix Boomshot^2548^78.6^53.6",[263569]="Bryanna Embreeze^1413^63.4^58.7",[263570]="Creeg Bothunk^1413^65^34.6",[265574]="Winklespark^1413^62.5^37.6",[265575]="Gezzy Gunkgear^1434^28.3^74.9",[265576]="Rettrick^1446^51.7^28.7",[265577]="Zippie Fizzbolt^1452^61.4^38.6",[271465]="Falfaan Halfwind^2521^59.4^75.8",[271478]="Elaria Anvilwind^2521^59.6^76.1",[271480]="Taliaa Brightsky^2521^59.3^76.2",[271483]="Ergaan Eastwind^2521^59.7^76",[275598]="Valerie Langrom^1416^12.6^71.1",[275622]="Kerta the Bold^1416^14.8^70.8",[275625]="Bartram Haller^1416^14.8^71.2"}
ns.gfExtra = {[6473]="s38:2,5:2",[10410]="s38:2,5:2",[10411]="s38:2,5:2",[10412]="s38:2,5:2",[10413]="s38:2,5:2",[11726]="s32:0.17,38:3.33",[11728]="s32:0.17,38:3.33",[11729]="s32:0.17,38:3.33",[11730]="s32:0.17,38:3.33",[11731]="s32:0.17,38:3.33",[12939]="s38:25",[12940]="s38:25",[13255]="p31:30:r",[13388]="s31:0.2,45:4.6",[13389]="s31:0.2,45:4.6",[13390]="s31:0.2,45:4.6",[13391]="s31:0.2,45:4.6",[13392]="s31:0.2,45:4.6",[13965]="p32:14:mr",[13968]="p32:14:s",[14611]="s38:2",[14612]="s38:2",[14614]="s38:2",[14615]="s38:2",[14616]="s38:2",[14620]="s12:0.6",[14621]="s12:0.6",[14622]="s12:0.6",[14623]="s12:0.6",[14624]="s12:0.6",[14626]="s45:4.6",[14629]="s45:4.6",[14631]="s45:4.6",[14632]="s45:4.6",[14633]="s45:4.6",[14636]="s31:0.4,38:2",[14637]="s31:0.4,38:2",[14638]="s31:0.4,38:2",[14640]="s31:0.4,38:2",[14641]="s31:0.4,38:2",[15045]="s43:1",[15046]="s43:1",[15048]="s45:9.33",[15049]="s45:9.33",[15050]="s31:0.33",[15051]="s31:0.33",[15052]="s31:0.33",[15062]="s31:1",[15063]="s31:1",[15066]="s45:10",[15067]="s45:10",[17754]="p31:10:r",[18296]="p31:10:r",[18388]="p31:10:r",[18537]="p38:30:mr",[19120]="p38:14:mr",[20041]="s7:1.67",[20042]="s7:1.67",[20043]="s7:1.67",[20044]="s32:0.33,7:1.67",[20045]="s7:1.67",[20046]="s32:0.33,7:1.67",[20047]="s32:0.33,7:1.67",[20048]="s7:1.67",[20049]="s7:1.67",[20050]="s7:1.67",[20051]="s32:0.33,7:1.67",[20052]="s7:1.67",[20053]="s32:0.33,7:1.67",[20054]="s32:0.33,7:1.67",[20055]="s7:1.67",[20057]="s7:1.67",[20058]="s7:1.67",[20059]="s7:1.67",[20060]="s32:0.33,7:1.67",[20061]="s32:0.33,7:1.67",[20150]="s7:1.67",[20154]="s7:1.67",[20158]="s7:1.67",[20159]="s32:0.33,7:1.67",[20163]="s32:0.33,7:1.67",[20167]="s32:0.33,7:1.67",[20171]="s32:0.33,7:1.67",[20175]="s32:0.33,7:1.67",[20176]="s32:0.33,7:1.67",[20177]="s7:1.67",[20181]="s7:1.67",[20184]="s7:1.67",[20186]="s7:1.67",[20190]="s7:1.67",[20194]="s7:1.67",[20195]="s32:0.33,7:1.67",[20199]="s32:0.33,7:1.67",[20204]="s7:1.67",[20208]="s7:1.67",[20212]="s7:1.67",[20295]="s45:9.33",[20296]="s43:1",[22207]="p31:10:r",[22301]="s45:2.88,armor:25",[22302]="s45:2.88,armor:25",[22303]="s45:2.88,armor:25",[22304]="s45:2.88,armor:25",[22305]="s45:2.88,armor:25",[22306]="s45:2.88,armor:25",[22311]="s45:2.88,armor:25",[22313]="s45:2.88,armor:25",[22843]="s3:3.33,7:3.33",[22855]="s45:3.83,7:3.33",[22856]="s38:6.67,7:3.33",[22858]="s38:6.67,7:3.33",[22864]="s38:6.67,7:3.33",[22865]="s45:3.83,7:3.33",[22867]="s38:6.67,7:3.33",[22868]="s38:6.67,7:3.33",[22872]="s38:6.67,7:3.33",[22873]="s38:6.67,7:3.33",[22874]="s3:3.33,7:3.33",[22875]="s3:3.33,7:3.33",[22876]="s38:6.67,7:3.33",[22879]="s38:6.67,7:3.33",[22880]="s38:6.67,7:3.33",[22881]="s45:3.83,7:3.33",[22884]="s45:3.83,7:3.33",[22887]="s38:6.67,7:3.33",[23243]="s38:6.67,7:3.33",[23244]="s38:6.67,7:3.33",[23251]="s3:3.33,7:3.33",[23252]="s3:3.33,7:3.33",[23255]="s45:3.83,7:3.33",[23256]="s45:3.83,7:3.33",[23257]="s38:6.67,7:3.33",[23258]="s38:6.67,7:3.33",[23259]="s38:6.67,7:3.33",[23260]="s38:6.67,7:3.33",[23272]="s45:3.83,7:3.33",[23273]="s45:3.83,7:3.33",[23274]="s45:3.83,7:3.33",[23275]="s45:3.83,7:3.33",[23276]="s45:3.83,7:3.33",[23277]="s45:3.83,7:3.33",[23278]="s3:3.33,7:3.33",[23282]="s45:3.83,7:3.33",[23283]="s45:3.83,7:3.33",[23284]="s38:6.67,7:3.33",[23285]="s38:6.67,7:3.33",[23286]="s38:6.67,7:3.33",[23287]="s38:6.67,7:3.33",[23292]="s3:3.33,7:3.33",[23293]="s3:3.33,7:3.33",[23296]="s45:3.83,7:3.33",[23297]="s45:3.83,7:3.33",[23298]="s38:6.67,7:3.33",[23299]="s38:6.67,7:3.33",[23300]="s38:6.67,7:3.33",[23301]="s38:6.67,7:3.33",[23306]="s3:3.33,7:3.33",[23307]="s3:3.33,7:3.33",[23310]="s45:3.83,7:3.33",[23311]="s45:3.83,7:3.33",[23312]="s38:6.67,7:3.33",[23313]="s38:6.67,7:3.33",[23314]="s38:6.67,7:3.33",[23315]="s38:6.67,7:3.33",[220840]="s41:5.5,7:2.5",[220846]="s45:3,7:2.5",[220860]="s38:5,7:2.5",[220861]="s38:5,7:2.5",[227133]="s45:3.83,7:3.33",[227139]="s45:3.83,7:3.33",[227152]="s41:7.33,7:3.33",[227170]="s41:7.33,7:3.33",[227187]="s45:3.83,7:3.33",[227198]="s41:7.33,7:3.33",[231569]="s38:6.67,7:3.33",[231575]="s3:3.33,7:3.33",[231578]="s3:3.33,7:3.33",[231613]="s45:3.83,7:3.33",[231617]="s45:3.83,7:3.33",[231623]="s7:3.33",[231633]="s7:3.33",[231650]="s38:6.67,7:3.33",[231656]="s38:6.67,7:3.33",[231661]="s45:3.83,7:3.33",[231676]="s7:3.33",[231688]="s38:6.67,7:3.33",[231694]="s38:6.67,7:3.33",[231700]="s45:3.83,7:3.33",[234548]="p38:358:mr",[234570]="p38:358:mr",[270275]="p38:14:mr",[271207]="s5:2",[271214]="s5:2",[272453]="s45:3.83,7:3.33",[272455]="s45:3.83,7:3.33",[272457]="s45:3.83,7:3.33",[272458]="s45:3.83,7:3.33",[272459]="s45:3.83,7:3.33",[272462]="s38:6.67,7:3.33",[272464]="s7:3.33",[272467]="s38:6.67,7:3.33",[272469]="s38:6.67,7:3.33",[272470]="s38:6.67,7:3.33",[272471]="s38:6.67,7:3.33",[272472]="s38:6.67,7:3.33",[272473]="s38:6.67,7:3.33",[272474]="s38:6.67,7:3.33",[272475]="s38:6.67,7:3.33",[272476]="s38:6.67,7:3.33",[272477]="s38:6.67,7:3.33",[272478]="s38:6.67,7:3.33",[272479]="s38:6.67,7:3.33",[272480]="s38:6.67,7:3.33",[272481]="s38:6.67,7:3.33",[272484]="s45:3.83,7:3.33",[272485]="s38:6.67,7:3.33",[272486]="s45:3.83,7:3.33",[272487]="s45:3.83,7:3.33",[272488]="s38:6.67,7:3.33",[272489]="s38:6.67,7:3.33",[272490]="s3:3.33,7:3.33",[272491]="s3:3.33,7:3.33",[272492]="s3:3.33,7:3.33",[272495]="s3:3.33,7:3.33",[272496]="s3:3.33,7:3.33",[272498]="s45:3.83,7:3.33",[272499]="s45:3.83,7:3.33",[272500]="s45:3.83,7:3.33",[272501]="s45:3.83,7:3.33",[272504]="s45:3.83,7:3.33",[272506]="s38:6.67,7:3.33",[272507]="s38:6.67,7:3.33",[272508]="s38:6.67,7:3.33",[272509]="s38:6.67,7:3.33",[272510]="s38:6.67,7:3.33",[272513]="s38:6.67,7:3.33",[272514]="s38:6.67,7:3.33",[272515]="s38:6.67,7:3.33",[272516]="s38:6.67,7:3.33",[272517]="s38:6.67,7:3.33",[272519]="s38:6.67,7:3.33",[272520]="s38:6.67,7:3.33",[272523]="s38:6.67,7:3.33",[272525]="s38:6.67,7:3.33",[272526]="s38:6.67,7:3.33",[272527]="s38:6.67,7:3.33",[272528]="s38:6.67,7:3.33",[272529]="s38:6.67,7:3.33",[272530]="s3:3.33,7:3.33",[272531]="s3:3.33,7:3.33",[272532]="s3:3.33,7:3.33",[272533]="s3:3.33,7:3.33",[272534]="s3:3.33,7:3.33",[272536]="s3:3.33,7:3.33",[272538]="s38:6.67,7:3.33",[272539]="s38:6.67,7:3.33",[272542]="s38:6.67,7:3.33",[272543]="s38:6.67,7:3.33",[272544]="s38:6.67,7:3.33",[272545]="s38:6.67,7:3.33",[272548]="s45:3.83,7:3.33",[272549]="s45:3.83,7:3.33",[272552]="s45:3.83,7:3.33",[272553]="s45:3.83,7:3.33",[272554]="s45:3.83,7:3.33",[272556]="s45:3.83,7:3.33",[272558]="s45:3.83,7:3.33",[272559]="s45:3.83,7:3.33",[272560]="s45:3.83,7:3.33",[272561]="s45:3.83,7:3.33",[272562]="s45:3.83,7:3.33",[272563]="s45:3.83,7:3.33",[272564]="s45:3.83,7:3.33",[272565]="s45:3.83,7:3.33",[272568]="s45:3.83,7:3.33",[272569]="s45:3.83,7:3.33",[272570]="s45:3.83,7:3.33",[272572]="s45:3.83,7:3.33",[272574]="s45:3.83,7:3.33",[272575]="s45:3.83,7:3.33",[272576]="s45:3.83,7:3.33",[272577]="s45:3.83,7:3.33",[272606]="s7:3.33",[272608]="s38:6.67,7:3.33",[272609]="s38:6.67,7:3.33",[272611]="s7:3.33",[272614]="s38:6.67,7:3.33",[272617]="s45:3.83,7:3.33",[272619]="s7:3.33",[272625]="s38:6.67,7:3.33",[272626]="s7:3.33",[272627]="s7:3.33",[272630]="s45:3.83,7:3.33",[272634]="s7:3.33",[272636]="s45:3.83,7:3.33",[272637]="s38:6.67,7:3.33",[272640]="s3:3.33,7:3.33",[272641]="s7:3.33",[272642]="s7:3.33",[272643]="s45:3.83,7:3.33",[272647]="s38:6.67,7:3.33",[272648]="s45:3.83,7:3.33",[272649]="s7:3.33",[272650]="s7:3.33",[272656]="s45:3.83,7:3.33",[272657]="s45:3.83,7:3.33",[272663]="s7:3.33",[272669]="s45:3.83,7:3.33",[272670]="s45:3.83,7:3.33",[272671]="s45:3.83,7:3.33",[272677]="s7:3.33",[272678]="s7:3.33",[272680]="s45:3.83,7:3.33",[272701]="s45:3.83,7:3.33",[272703]="s45:3.83,7:3.33",[272704]="s38:6.67,7:3.33",[272705]="s38:6.67,7:3.33",[272708]="s38:6.67,7:3.33",[272709]="s38:6.67,7:3.33",[272713]="s3:3.33,7:3.33",[272715]="s3:3.33,7:3.33",[272716]="s38:6.67,7:3.33",[272717]="s38:6.67,7:3.33",[272718]="s45:3.83,7:3.33",[272719]="s45:3.83,7:3.33",[272722]="s45:3.83,7:3.33",[272723]="s45:3.83,7:3.33",[272724]="s45:3.83,7:3.33",[272725]="s45:3.83,7:3.33",[272726]="s38:6.67,7:3.33",[272727]="s38:6.67,7:3.33",[272728]="s38:6.67,7:3.33",[272729]="s38:6.67,7:3.33",[272730]="s38:6.67,7:3.33",[272731]="s38:6.67,7:3.33",[272732]="s38:6.67,7:3.33",[272733]="s38:6.67,7:3.33",[272734]="s3:3.33,7:3.33",[272735]="s3:3.33,7:3.33",[272736]="s3:3.33,7:3.33",[272737]="s3:3.33,7:3.33",[272738]="s38:6.67,7:3.33",[272739]="s38:6.67,7:3.33",[272740]="s38:6.67,7:3.33",[272741]="s38:6.67,7:3.33",[272742]="s45:3.83,7:3.33",[272743]="s45:3.83,7:3.33",[272744]="s45:3.83,7:3.33",[272745]="s45:3.83,7:3.33",[272746]="s45:3.83,7:3.33",[272750]="s45:3.83,7:3.33",[272751]="s45:3.83,7:3.33",[272752]="s45:3.83,7:3.33",[272753]="s45:3.83,7:3.33",[272755]="s38:6.67,7:3.33",[272757]="s38:6.67,7:3.33",[272758]="s38:6.67,7:3.33",[272759]="s38:6.67,7:3.33",[272760]="s38:6.67,7:3.33",[272761]="s38:6.67,7:3.33",[272762]="s38:6.67,7:3.33",[272763]="s38:6.67,7:3.33",[272764]="s38:6.67,7:3.33",[272765]="s38:6.67,7:3.33",[272766]="s38:6.67,7:3.33",[272768]="s38:6.67,7:3.33",[272771]="s3:3.33,7:3.33",[272772]="s3:3.33,7:3.33",[272774]="s3:3.33,7:3.33",[272775]="s3:3.33,7:3.33",[272776]="s3:3.33,7:3.33",[272777]="s3:3.33,7:3.33",[272780]="s45:3.83,7:3.33",[272781]="s45:3.83,7:3.33",[272782]="s45:3.83,7:3.33",[272783]="s45:3.83,7:3.33",[272784]="s45:3.83,7:3.33",[272785]="s45:3.83,7:3.33",[272786]="s38:6.67,7:3.33",[272787]="s38:6.67,7:3.33",[272788]="s38:6.67,7:3.33",[272789]="s38:6.67,7:3.33",[272792]="s38:6.67,7:3.33",[272793]="s38:6.67,7:3.33",[272794]="s45:3.83,7:3.33",[272796]="s45:3.83,7:3.33",[272800]="s45:3.83,7:3.33",[272801]="s45:3.83,7:3.33",[272802]="s45:3.83,7:3.33",[272803]="s45:3.83,7:3.33",[272804]="s45:3.83,7:3.33",[272805]="s45:3.83,7:3.33",[272807]="s45:3.83,7:3.33",[272808]="s45:3.83,7:3.33",[272810]="s45:3.83,7:3.33",[272812]="s45:3.83,7:3.33",[272814]="s45:3.83,7:3.33",[272815]="s45:3.83,7:3.33",[272816]="s45:3.83,7:3.33",[272817]="s45:3.83,7:3.33",[272818]="s45:3.83,7:3.33",[272819]="s45:3.83,7:3.33",[272820]="s45:3.83,7:3.33",[272821]="s45:3.83,7:3.33",[272823]="s45:3.83,7:3.33",[272824]="s45:3.83,7:3.33",[272852]="s7:3.33",[272853]="s7:3.33",[272854]="s7:3.33",[272855]="s7:3.33",[273044]="s6:2",[273051]="s6:2",[273329]="s7:3.33",[273330]="s7:3.33",[273331]="s7:3.33",[273332]="s7:3.33",[273333]="s7:3.33",[273334]="s7:3.33",[273336]="s45:3.83,7:3.33",[273337]="s45:3.83,7:3.33",[273340]="s45:3.83,7:3.33",[273341]="s45:3.83,7:3.33",[273342]="s45:3.83,7:3.33",[273343]="s45:3.83,7:3.33",[273344]="s7:3.33",[273345]="s7:3.33",[273348]="s7:3.33",[273349]="s7:3.33",[273350]="s7:3.33",[273351]="s7:3.33",[273355]="s7:3.33",[273356]="s7:3.33",[273357]="s7:3.33",[273358]="s7:3.33",[273359]="s7:3.33",[273360]="s7:3.33",[273363]="s7:3.33",[273365]="s7:3.33",[273368]="s45:3.83,7:3.33",[273370]="s45:3.83,7:3.33",[273371]="s45:3.83,7:3.33",[273373]="s7:3.33",[273374]="s7:3.33",[273375]="s7:3.33",[273377]="s7:3.33",[273379]="s7:3.33",[273380]="s7:3.33",[273382]="s45:3.83,7:3.33",[273383]="s45:3.83,7:3.33",[273384]="s45:3.83,7:3.33",[273385]="s45:3.83,7:3.33",[273386]="s45:3.83,7:3.33",[273387]="s45:3.83,7:3.33",[273391]="s45:3.83,7:3.33",[273392]="s45:3.83,7:3.33",[273393]="s45:3.83,7:3.33",[273394]="s45:3.83,7:3.33",[273395]="s45:3.83,7:3.33",[273396]="s45:3.83,7:3.33",[273399]="s7:3.33",[273400]="s7:3.33",[273401]="s7:3.33",[273402]="s7:3.33",[273403]="s7:3.33",[273404]="s7:3.33",[273405]="s45:3.83,7:3.33",[273406]="s45:3.83,7:3.33",[273407]="s45:3.83,7:3.33",[273408]="s45:3.83,7:3.33",[273410]="s45:3.83,7:3.33",[273411]="s45:3.83,7:3.33",[273413]="s7:3.33",[273414]="s7:3.33",[273415]="s7:3.33",[273416]="s7:3.33",[273418]="s7:3.33",[273419]="s7:3.33",[273421]="s7:3.33",[273422]="s7:3.33",[273423]="s7:3.33",[273424]="s7:3.33",[273426]="s7:3.33",[273427]="s7:3.33",[273429]="s7:3.33",[273431]="s7:3.33",[273433]="s7:3.33",[273434]="s7:3.33",[273435]="s7:3.33",[273436]="s7:3.33",[273443]="s7:3.33",[273445]="s7:3.33",[273447]="s7:3.33",[273448]="s7:3.33",[273817]="p38:12:mr",[274176]="s45:3.83,7:3.33",[274177]="s38:6.67,7:3.33",[274178]="s45:3.83,7:3.33",[274179]="s45:3.83,7:3.33",[274180]="s38:6.67,7:3.33",[274181]="s38:6.67,7:3.33",[274183]="s38:6.67,7:3.33",[274184]="s38:6.67,7:3.33",[274187]="s38:6.67,7:3.33",[274188]="s38:6.67,7:3.33",[274189]="s38:6.67,7:3.33",[274190]="s38:6.67,7:3.33",[274192]="s38:6.67,7:3.33",[274193]="s45:3.83,7:3.33",[274194]="s38:6.67,7:3.33",[274195]="s45:3.83,7:3.33",[274196]="s38:6.67,7:3.33",[274197]="s45:3.83,7:3.33",[274198]="s45:3.83,7:3.33",[274199]="s45:3.83,7:3.33",[274202]="s45:3.83,7:3.33",[274203]="s45:3.83,7:3.33",[274204]="s45:3.83,7:3.33",[274205]="s45:3.83,7:3.33",[274206]="s7:3.33",[274207]="s7:3.33",[274210]="s7:3.33",[274211]="s7:3.33",[274212]="s7:3.33",[274213]="s7:3.33",[274217]="s7:3.33",[274218]="s7:3.33",[274219]="s7:3.33",[274220]="s7:3.33",[274221]="s7:3.33",[274222]="s7:3.33",[274226]="s45:3.83,7:3.33",[274227]="s45:3.83,7:3.33",[274230]="s45:3.83,7:3.33",[274231]="s45:3.83,7:3.33",[274232]="s45:3.83,7:3.33",[274233]="s45:3.83,7:3.33",[274236]="s45:3.83,7:3.33",[274237]="s45:3.83,7:3.33",[274238]="s45:3.83,7:3.33",[274239]="s45:3.83,7:3.33",[274240]="s45:3.83,7:3.33",[274241]="s45:3.83,7:3.33",[274244]="s7:3.33",[274245]="s7:3.33",[274246]="s7:3.33",[274247]="s7:3.33",[274250]="s7:3.33",[274251]="s7:3.33",[274252]="s7:3.33",[274253]="s7:3.33",[274254]="s7:3.33",[274255]="s7:3.33",[274256]="s7:3.33",[274258]="s7:3.33",[275005]="s12:1,armor:20",[275006]="s12:1,armor:20",[276741]="s7:3",[276746]="s7:3",[277117]="s32:0.17,38:3.33",[278433]="p38:36:mr",[278611]="p32:14:mrs",[278930]="p32:14:mrs",[280450]="s31:0.17,45:2.33",[280451]="s31:0.17,45:2.33",[280452]="s31:0.17,45:2.33",[280454]="s31:0.17,45:2.33",[280455]="s31:0.17,45:2.33",[280872]="s31:0.17,38:4",[280875]="s31:0.17,38:4",[280876]="s31:0.17,38:4",[280877]="s31:0.17,38:4",[280878]="s31:0.17,38:4",[280879]="s31:0.17,38:4",[280882]="s31:0.17,45:2.33",[280883]="s31:0.17,45:2.33",[280886]="s31:0.17,45:2.33",[280887]="s31:0.17,45:2.33",[280888]="s31:0.17,45:2.33",[280889]="s31:0.17,45:2.33",[280893]="s38:4",[280895]="s38:4",[280896]="s38:4",[280897]="s38:4",[280898]="s38:4",[280899]="s38:4",[280900]="s38:4",[280901]="s38:4",[280902]="s38:4",[280903]="s38:4",[280904]="s38:4",[280919]="s31:0.17,45:2.33",[280921]="s31:0.17,45:2.33",[280922]="s31:0.17,45:2.33",[280923]="s31:0.17,45:2.33",[280924]="s31:0.17,45:2.33",[280925]="s38:4",[280926]="s38:4",[280927]="s38:4",[280928]="s38:4",[280929]="s38:4",[280954]="s38:4",[280956]="s38:4",[280957]="s38:4",[280958]="s31:0.17,45:2.33",[280959]="s31:0.17,45:2.33",[280960]="s31:0.17,45:2.33",[280961]="s31:0.17,45:2.33",[280962]="s31:0.17,45:2.33",[280963]="s31:0.17,45:2.33",[280997]="s38:4",[280998]="s31:0.17,45:2.33",[281000]="s31:0.17,45:2.33",[281001]="s31:0.17,45:2.33",[281002]="s31:0.17,45:2.33",[281003]="s31:0.17,45:2.33",[286978]="s5:2",[286979]="s5:2",[286980]="s5:2",[286987]="s6:2",[286988]="s6:2",[286989]="s6:2",[287012]="s12:1,armor:20",[287013]="s12:1,armor:20",[287014]="s12:1,armor:20",[287019]="s7:3",[287020]="s7:3",[287021]="s7:3"}
ns.gfInst = {[33]="Shadowfang Keep^dungeon^1421^44.72^67.77^Silverpine Forest^f^Rethilgore;Razorclaw the Butcher;Baron Silverlaine;Commander Springvale;Odo the Blindwatcher;Fenrus the Devourer;Wolf Master Nandos;Archmage Arugal",[34]="Stormwind Stockade^dungeon^1429^19.81^35.55^Elwynn Forest^f^Targorr the Dread;Kam Deepfury;Hamhock;Dextren Ward;Bazil Thredd",[36]="Deadmines^dungeon^1436^38.16^77.48^Westfall^f^Rhahk'Zor;Sneed;Miner Johnson;Gilnid;Captain Greenskin;Mr. Smite;Cookie;Edwin VanCleef",[43]="Wailing Caverns^dungeon^1413^47.69^34.98^The Barrens^f^Lady Anacondra;Lord Cobrahn;Kresh;Lord Pythas;Skum;Lord Serpentis;Verdan the Everliving;Mutanus the Devourer",[47]="Razorfen Kraul^dungeon^1413^42.27^89.87^The Barrens^f^Roogug;Aggem Thorncurse;Death Speaker Jargba;Overlord Ramtusk;Agathelos the Raging;Charlga Razorflank",[48]="Blackfathom Deeps^dungeon^1440^16.5^11.03^Ashenvale^f^Ghamoo-ra;Lady Sarevess;Geilhast;Lorgus Jett;Old Serra'kis;Twilight Lord Kelris;Aku'mai",[70]="Uldaman^dungeon^1418^35.21^10.29^Badlands^f^Revelosh;The Lost Dwarves;Ironaya;Obsidian Sentinel;Ancient Stone Keeper;Galgann Firehammer;Grimlok;Archaedas",[90]="Gnomeregan^dungeon^1426^17.67^39.15^Dun Morogh^f^Viscous Fallout;Electrocutioner 6000;Crowd Pummeler 9-60;Mekgineer Thermaplugg;Grubbis",[109]="Sunken Temple^dungeon^1435^77.3^35.92^Swamp of Sorrows^f^Atal'alarion;Avatar of Hakkar;Shade of Eranikus;Hazzas;Morphaz;Weaver;Dreamscythe;Jammal'an the Prophet",[129]="Razorfen Downs^dungeon^1413^50.91^92.88^The Barrens^f^Tuten'kash;Plaguemaw the Rotting;Mordresh Fire Eye;Ragglesnout;Glutton;Amnennar the Coldbringer",[189]="Scarlet Monastery^dungeon^1420^85.08^31.38^Tirisfal Glades^f^Interrogator Vishas;Bloodmage Thalnos;Houndmaster Loksey;Arcanist Doan;Herod;High Inquisitor Fairbanks;High Inquisitor Whitemane",[209]="Zul'Farrak^dungeon^1446^38.73^19.9^Tanaris^f^Hydromancer Velratha;Gahz'rilla;Antu'sul;Theka the Martyr;Witch Doctor Zum'rah;Nekrum Gutchewer;Shadowpriest Sezz'ziz;Chief Ukorz Sandscalp",[229]="Blackrock Spire^dungeon^1428^32.99^25.17^Burning Steppes^f^Highlord Omokk;Shadow Hunter Vosh'gajin;War Master Voone;Mother Smolderweb;Urok Doomhowl;Quartermaster Zigris;Halycon;Gizrul the Slavener;Overlord Wyrmthalak;Pyroguard Emberseer;Warchief Rend Blackhand;The Beast;General Drakkisath;Lord Valthalak;Mor Grayhoof",[230]="Blackrock Depths^dungeon^1427^27.15^72.48^Searing Gorge^f^High Interrogator Gerstahn;Lord Roccor;Houndmaster Grebmar;Ring of Law;Theldren;Pyromancer Loregrain;Lord Incendius;Warder Stilgiss;Fineous Darkvire;Bael'Gar;General Angerforge;Golem Lord Argelmach;Hurley Blackbreath;Phalanx;Ribbly Screwspigot;Plugger Spazzring;The Vault;Ambassador Flamelash;The Seven;Magmus;Princess Moira Bronzebeard;Emperor Dagran Thaurissan",[249]="Onyxia's Lair^raid^1445^52.9^77.71^Dustwallow Marsh^f^Onyxia",[289]="Scholomance^dungeon^1422^69.05^72.97^Western Plaguelands^f^Kirtonos;Jandice Barov;Rattlegore;Marduk Blackpool;Vectus;Kormok;Ras Frostwhisperer;Instructor Malicia;Doctor Theolen Krastinov;Lorekeeper Polkelt;The Ravenian;Lord Alexei Barov;Lady Illucia Barov;Darkmaster Gandling",[329]="Stratholme^dungeon^1423^26.09^10.44^Eastern Plaguelands^f^Hearthsinger Forresten;Timmy the Cruel;Malor the Zealous;Cannon Master Willey;Archivist Galford;Balnazzar;The Unforgiven;Baroness Anastari;Nerub'enkan;Maleki the Pallid;Magistrate Barthilas;Ramstein the Gorger;Baron Rivendare;Black Guard Swordsmith;Crimson Hammersmith;Ezra Grimm;Postmaster Malown;Skul;Stonespine;Jarien and Sothos",[349]="Maraudon^dungeon^1443^29.1^62.87^Desolace^f^Noxxion;Razorlash;Tinkerer Gizlock;Lord Vyletongue;Celebras the Cursed;Landslide;Rotgrip;Princess Theradras",[389]="Ragefire Chasm^dungeon^1454^52.96^48.87^Orgrimmar^f^Oggleflint;Taragaman the Hungerer;Jergosh the Invoker;Bazzalan",[429]="Dire Maul^dungeon^1444^62.04^33.27^Feralas^f^Zevrim Thornhoof;Hydrospawn;Lethtendris;Pusillin;Alzzin the Wildshaper;Isalien;Tendris Warpwood;Illyanna Ravenoak;Magister Kalendris;Immol'thar;Prince Tortheldrin;Guard Mol'dar;Stomper Kreeg;Guard Fengus;Guard Slip'kik;Captain Kromcrush;Cho'Rush the Observer;King Gordok;Lord Hel'nurath;Tsu'zee",[2959]="City of Dalaran^dungeon^1421^69.6^46.1^Silverpine Forest^f^Arcane Anomaly;Fel Ancient;Mana Devourer;Mana Elemental;Unstable Sentinel;Lyn the Ignored;Atrexis the Grave Knight;Mana Wraith;Shade of the Archmage",[2998]="Excavation Site: Wetlands^dungeon^1437^24.5^73.4^Wetlands^f^Saltspine;Shadetooth;Highland Horror;Relic Guardian",[2999]="Ruins of Lordaeron^dungeon^1420^63.3^67.5^Tirisfal Glades^f^Witherfang;The Abandoned;The Butcher;Lordaeron Captain;Viktor the Vile;Bjork;Rath'mael",[3065]="The Hall of Thanes^dungeon^1455^77.1^51.3^Ironforge^f^Faldrim Anvilmar;Infurnus;Plunder;Durgen Dirgehammer"}
ns.gfRare = {[61]="Thuros Lightfingers^1429,52.7,58.9;1429,28.6,59.9;1429,29.2,58;1429,30.8,57.1;1429,50.5,82.9;1429,89.9,79.5;1429,89.3,79.3",[79]="Narg the Taskmaster^1429,40.9,77.5",[99]="Morgaine the Sly^1429,30.8,64.7",[100]="Gruff Swiftbite^1429,27.7,86;1429,26.3,86.7;1429,27.9,88.2;1429,25.4,89.8;1429,25.9,92.6",[471]="Mother Fang^1429,62.1,48.1",[472]="Fedfennel^1429,69.1,38.9;1429,67.9,39.5;1429,66.5,40.9;1429,68.1,44.9",[506]="Sergeant Brashclaw^1436,36.9,31.9",[507]="Fenros^1431,61.7,36.8;1431,61.5,39;1431,60.7,40.7;1431,60.8,43.7;1431,62.2,45.9;1431,61.2,49.9;1431,63.9,51.8;1431,63.7,47.1",[519]="Slark^1436,47,10.9",[520]="Brack^1436,27.3,44.5",[521]="Lupos^1431,32.6,25.8;1431,70.6,26.6;1431,67.3,26.8;1431,64.5,26.7;1431,62,24.9;1431,61.2,22.8;1431,38.3,25.3;1431,36.3,24.4",[573]="Foe Reaper 4000^1436,44.8,35.4;1436,51.4,68.4;1436,50.5,69.3;1436,50.1,67.1;1436,47.7,68.9;1436,47.3,67;1436,46.4,66;1436,46.2,63.2",[574]="Naraxis^1431,86.4,47.6",[584]="Kazon^1433,29.8,8.3;1433,31.8,12;1433,31.3,9.4;1433,29.9,6.7",[596]="Brainwashed Noble^1436,44,78.3",[599]="Marisa du'Paige^1436,42.2,79.9;1436,43.9,79.1;1436,44.2,76.8",[616]="Chatter^1433,47,45.2;1433,47,32.6;1433,45.5,34.6;1433,46.3,38.7;1433,47.4,36.1;1433,50.1,37.7;1433,49.7,41.8;1433,53.2,48.3",[723]="Mosh'Ogg Butcher^1434,49.8,30.9",[771]="Commander Felstrom^1431,18,37.9;1431,13.2,36.2;1431,14.8,36.5;1431,16.3,37.4;1431,18.5,35.7;1431,16.5,35.7;1431,16.8,34.3;1431,14.8,33.3",[1037]="Dragonmaw Battlemaster^1437,52.9,54",[1112]="Leech Widow^1437,47.3,59.2",[1119]="Hammerspine^1426,71.5,51.3",[1130]="Bjarn^1426,55.6,58.5;1426,62.6,58.4;1426,59.4,58.4;1426,52.8,58.5",[1132]="Timber^1426,34.2,41.8;1426,33.5,43.7;1426,34.1,42.6",[1137]="Edan the Howler^1426,39,47.5;1426,42.2,49.4",[1140]="Razormaw Matriarch^1437,69.9,29.2",[1260]="Great Father Arctikus^1426,22.8,52.1;1426,21.6,51.8;1426,22.5,54.2;1426,23.8,51;1426,24.2,52.6;1426,23.5,54.6",[1424]="Master Digger^1436,46.4,19.1",[1425]="Grizlak^",[1531]="Lost Soul^1420,53.2,48.4;1420,53.3,45.6;1420,44.6,40.5",[1533]="Tormented Spirit^1420,45.6,31.6",[1839]="Scarlet High Clerist^1422,55,23.7",[1843]="Foreman Jerris^1422,45.6,9.2",[1910]="Muad^1420,36.5,42.4",[1936]="Farmer Solliden^1420,38,49.6;1420,34.1,52.1;1420,37.1,49.5;1420,38,52.2",[1944]="Rot Hide Bruiser^1421,64.7,23",[2090]="Ma'ruk Wyrmscale^1437,48.1,74.7",[2108]="Garneg Charskull^1437,38.4,46.1",[2191]="Licillin^1439,45.7,36.4",[2283]="Ravenclaw Regent^1421,56.8,70.2",[2453]="Lo'Grosh^1416,52.1,46.9;1416,47.5,32.3",[2541]="Lord Sakrasis^1434,28.3,62.6;1434,28.9,62",[2600]="Singer^1417,32.3,31",[2603]="Kovork^1417,30.4,43.8;1417,33,44;1417,31.8,46.2",[2606]="Nimar the Slayer^1417,64.6,73.2;1417,64.4,74.7;1417,61.3,72.5;1417,60.2,72.3;1417,63.9,68.6;1417,63.2,67.7;1417,66.4,64;1417,65.6,63.5",[2749]="Siege Golem^1418,19.9,56.6;1418,15.9,59.2;1418,11.6,59.1;1418,8.6,61.8;1418,5.5,59.5;1418,15.8,65.3;1418,19.1,60.6;1418,24.6,55.6",[2751]="War Golem^1418,52.4,19.5;1418,49.4,12.1;1418,45.4,33.5",[2752]="Rumbler^1418,14.7,89.3;1418,13.9,86.1;1418,4.8,81.8;1427,80.9,75.6",[2754]="Anathemus^1418,23.7,74.2",[2931]="Zaricotl^1418,56.1,61.7;1418,35.4,66.5;1418,34.5,53.7",[3056]="Ghost Howl^1412,34.7,34.2;1412,47.1,47.8;1412,46.7,25.5",[3068]="Mazzranache^1412,49.1,48.7",[3253]="Silithid Harvester^1413,43.1,70.1",[3270]="Elder Mystic Razorsnout^1413,59.2,24.4",[3295]="Sludge Beast^1413,56.7,8.2",[3398]="Gesharahan^1413,46.5,39.5",[3470]="Rathorian^1413,48,19.2",[3735]="Apothecary Falthis^1440,33.2,21.1;1440,32.6,22;1440,33.2,21.9",[3792]="Terrowulf Packlord^1440,49.8,39.6",[4015]="Pridewing Patriarch^1442,53.8,36.3;1442,47.8,46.7",[4030]="Vengeful Ancient^1442,30.4,68.1",[4132]="Silithid Ravager^1441,68.4,82.3",[4438]="Razorfen Spearhide^",[5346]="Bloodroar the Stalker^1444,52,60.9",[5347]="Antilus the Soarer^1444,55.6,74.2",[5350]="Qirot^1444,76.7,66.2",[5785]="Sister Hatelash^1443,90,37.1",[5787]="Enforcer Emilgund^1412,40.7,26.3",[5797]="Aean Swiftriver^1413,48.5,79.7",[5798]="Thora Feathermoon^1413,48.5,79.7",[5799]="Hannah Bladeleaf^1413,48.5,79.7",[5800]="Marcus Bel^1413,48.5,79.7",[5808]="Warlord Kolkanis^1411,47.9,77.4;1411,49.9,80.6;1411,46.4,79",[5809]="Watch Commander Zalaphil^1411,59.2,58.5;1411,59.9,59",[5822]="Felweaver Scornn^1411,52.8,9;1411,53,7.3;1411,51.7,9.6",[5824]="Captain Flat Tusk^1411,42.6,39;1411,44.9,50.5;1411,38.7,54",[5826]="Geolord Mottle^1411,43.2,39.3;1411,47.2,49.9;1411,43.8,50.5",[5827]="Brontus^1413,47.3,73.2",[5829]="Snort the Heckler^1413,41.2,22.2",[5830]="Sister Rathtalon^1413,40.1,17",[5831]="Swiftmane^1413,61.2,34.5",[5832]="Thunderstomp^1413,48.1,79.8",[5835]="Foreman Grills^1413,56.4,8.2",[5837]="Stonearm^1413,42,24.7;1413,46.6,23;1413,42.2,27.3",[5838]="Brokespear^1413,57.1,41.2;1413,54.4,46.5;1413,53.4,40;1413,56.7,43.7;1413,53,44.6",[5841]="Rocklance^1413,53.6,45.5",[5842]="Takk the Leaper^1413,59.6,8.3",[5847]="Heggin Stonewhisker^1413,47.1,84",[5848]="Malgin Barleybrew^1413,49.6,84.3",[5849]="Digger Flameforge^1413,47.5,85.5",[5851]="Captain Gerogg Hammertoe^1413,49.5,83.9",[5859]="Hagg Taurenbane^1413,43.2,83.2;1413,44.3,82.9;1413,41.6,78.8",[5863]="Geopriest Gukk'rok^1413,43.2,52.1",[5865]="Dishu^1413,49.6,15.8",[5916]="Sentinel Amarassan^1442,35.3,15",[5930]="Sister Riven^1442,29.6,69.4",[5931]="Foreman Rigger^1442,66.7,52.3",[5932]="Taskmaster Whipfang^1442,64.5,54.2",[5933]="Achellios the Banished^1441,22.7,37.5",[6118]="Varo'then's Ghost^1447,13.2,74.2",[6488]="Fallen Champion^",[6489]="Ironspine^",[6490]="Azshir the Sleepless^",[6583]="Gruff^1449,38.1,75.5",[6585]="Uhk'loc^1449,68.5,12.7",[7016]="Lady Vespira^1439,57.8,21.4;1439,61.5,18.7;1439,58.8,16.6;1439,61,21.8;1439,57.9,18.5;1439,59.9,15.8;1439,59.9,23.4",[7017]="Lord Sinslayer^1439,56.6,34.9;1439,55.5,36.3",[7104]="Dessecus^1448,57.8,22.3",[7895]="Ambassador Bloodrage^1413,47.7,90.7",[8199]="Warleader Krazzilak^1446,38.8,21.7",[8200]="Jin'Zallah the Sandbringer^1446,36.6,24.6",[8202]="Cyclok the Mad^1446,41.3,54.7",[8205]="Haarka the Ravenous^1446,53.3,73.8",[8207]="Greater Firebird^1446,49.4,36",[8217]="Mith'rethis the Enchanter^1425,63.9,77.6",[8219]="Zul'arek Hatefowler^1425,32.4,56.9",[8277]="Rekk'tilac^1427,61.9,73.2;1427,53,70.9;1427,30.3,73;1427,35,28;1427,59.7,29.3",[8503]="Gibblewilt^1426,24.2,43.6;1426,26.4,36.4",[9042]="Verek^",[10077]="Deathmaw^1428,87.4,50.5;1428,82.7,30.3;1428,75.5,32.9;1428,81.5,56.7",[10078]="Terrorspark^1428,41.9,46.5;1428,42.3,44.7;1428,45.9,43.5;1428,49.1,43.1;1428,68.4,31.4;1428,63.6,37.8;1428,51.2,42.9",[10080]="Sandarr Dunereaver^",[10081]="Dustwraith^",[10082]="Zerillis^",[10198]="Kashoch the Reaver^1452,63.4,70.2",[10200]="Rak'shiri^1452,51.1,10.8",[10356]="Bayne^1420,39.9,42.2",[10357]="Ressan the Needler^1420,42.9,67.6",[10358]="Fellicent's Shade^1420,77,60.4",[10359]="Sri'skulk^1420,88.2,51.4",[10822]="Warlord Thresh'jin^1423,63.3,8.8",[12431]="Gorefang^1421,59.5,7.6",[12432]="Old Vicejaw^1421,53.8,51.9",[14230]="Burgle Eye^1445,57.9,15.8;1445,59.1,9.3;1445,62.5,19.2;1445,63.9,27",[14235]="The Rot^1445,51.6,59;1445,52.8,54.1;1445,51,50.9;1445,52.3,55.8;1445,52.9,57.4",[14267]="Emogg the Crusher^1432,73.1,27",[14269]="Seeker Aqualon^1433,55,56.2;1433,57.3,61.2;1433,62,71.4",[14270]="Squiddic^1433,33.6,56.3;1433,33.1,54.3;1433,33.3,52.7;1433,34.6,53.2;1433,36.7,51.1;1433,37.1,50.5;1433,38.1,51.5;1433,40.2,50.4",[14271]="Ribchaser^1433,11.1,65.3;1433,10.3,66.4;1433,9,65.5;1433,8.5,62.5;1433,9.3,61.1;1433,11.4,63;1433,14.5,61.7;1433,25.7,80.5",[14272]="Snarlflare^1433,37.4,31;1433,42.6,33.5;1433,42.9,35.1;1433,44.5,33.1;1433,39.1,33.3;1433,37.6,33.4;1433,35.1,32.7;1433,38.9,29.7",[14273]="Boulderheart^1433,83.8,66.8",[14275]="Tamra Stormpike^1424,70.7,78.1;1424,73.3,81.1;1424,72.3,82.3",[14277]="Lady Zephris^1424,64.5,79.7",[14278]="Ro'Bark^1424,65.7,60.2",[14280]="Big Samras^1424,86,39.9",[14281]="Jimmy the Bleeder^1416,58.6,69.3",[14340]="Alshirr Banebreath^1448,40.2,85.2",[14424]="Mirelow^1437,23.7,29.4;1437,20.7,33.2;1437,21.2,35.4;1437,23.5,35.6;1437,25.4,37.8;1437,24.2,26.2;1437,20.9,24;1437,26.8,30.4",[14430]="Duskstalker^1438,58.1,76.6",[14431]="Fury Shelda^1438,34.4,34.7",[14432]="Threggil^1438,52,50.5",[14492]="Verifonix^1434,36.5,57.1;1434,37,53.8;1434,35.9,54.5;1434,34.9,56;1434,36.4,55.9",[211965]="Carrodin^",[214456]="Dro'zem the Blasphemous^",[217836]="Needletooth^",[249226]="Death Wailer^",[250936]="Den'dralass^",[255887]="Slydris^",[256028]="The Lost One^",[256410]="Reginald Holmsby^",[256492]="Fernfeather^",[256892]="Kargra the Blind^",[257034]="Mad Marrius^",[258032]="Twilight Forgemaster^",[259385]="Rare #259385^",[259388]="Mystmane^",[259394]="Snapbeak the Quick^",[259398]="Galemender Delanea^",[259758]="Gul'gash^",[259801]="Mosh'gra^",[263141]="Scaldaron^",[263935]="Old Rusthowl^",[271080]="Blightsculler^",[276061]="Decrepit Harvester^",[276089]="The Condemned One^",[276099]="Wrathvine^",[276105]="Stormherald Ukta^",[276108]="Thornstarter Igleg^",[276109]="Snarlsnout^",[276111]="Ghostfang^",[276189]="Matriarch Bristlefur^",[276194]="Dustwind Eggtender^"}
