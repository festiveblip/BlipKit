# BlipKit

A modular utility kit for **WoW: Forever 1.60.1**.

## Install

In WoWUp, choose **Install from URL** and enter `https://github.com/festiveblip/BlipKit`. For manual installation, unzip the versioned release into `World of Warcraft/<Forever client>/Interface/AddOns`; the resulting path should be `BlipKit/BlipKit.toc` under AddOns. Enable BlipKit, reload, and open your bank once to build the per-character inventory snapshot.

## Modules and commands

Open **BlipKit Settings** with `/bk` or `/blip`, by left-clicking the **BK** minimap button, or from **Options → AddOns → BlipKit**. If you use a minimap button collector such as EllesmereUI's, look for **BK** in its button group. From settings you can enable modules, change their options, open the Dungeon Browser, and use tools like marker refresh and item diagnostics. Drag the button around the map to reposition it when it's not in a collector; hide or reset it from **General**.

**New in 1.3.30:** **Onyxia Buff Alert** plays a raid-warning sound on the Master channel and shows an on-screen warning when you gain Rallying Cry of the Dragonslayer. A refresh to two hours alerts only if the old buff had **less than 90 minutes** left. A buff you already have when you log in, reload, or change zones won't trigger it. Turn it off in `/bk` → **Onyxia Buff Alert** or with `/bk disable onyxia`.

**New in 1.3.27:** BlipKit's settings and overlays, including Combat Text's Hurricane count, use EllesmereUI's global font when installed. Without EllesmereUI, they keep their usual WoW fonts.

**New in 1.3.20:** Save your main's chat settings and apply them on your alts from the **Chat Settings** tab.

**New in 1.3.16:** Guide Target runs Polestar targeting whether action buttons fire on key press or on release.

**New in 1.3.13:** Combat Text starts farther inside the right side of the screen and keeps the full scrolling labels visible at the edges.

**New in 1.3.10:** DialogKey no longer blocks movement keys when the instance removal countdown is on screen.

**New in 1.3.8:** Guide Target combines Polestar, RestedXP, and normal enemy targeting on one key.

**New in 1.3.6:** Kill Indicator’s Ferocious Bite estimate accounts for attack power, talents, and enemy armor.

**New in 1.3.4:** Combat Text scrolls up the right side with larger outlined lettering, a brighter Hurricane count, and an adjustable font size.

**New in 1.3.3:** Item overlays use outlined, color-coded letter badges instead of tiny icons, including on Blizzard's bank buttons.

**New in 1.3.2:** DialogKey shows the number key next to each selectable NPC gossip and quest greeting choice.

**New in 1.3.0:** Combat Text shows likely misses, resists, and immunities and estimates how many visible enemies each Hurricane tick hits.

**New in 1.2.2:** BlipKit handles restricted combat data and protected UI operations more safely during boss fights. Proc Alerts keeps readable buff details and countdowns even when the full aura scan is restricted.

**New in 1.2.1:** BlipKit registers its launcher with LibDataBroker and LibDBIcon so minimap button collectors can find it. Existing visibility and position settings carry over. The Trinket Menu bar and flyout now use a flat, borderless style. Kill Indicator replaces the static 20% tick with an estimate of remaining DoT damage and a skull when that damage is expected to be lethal.

All modules are enabled by default. Run `/bk modules` to list the toggleable modules and `/bk enable <module>` or `/bk disable <module>` to change one: `gear` (Gear Upgrades), `tsm` (TSM Markers), `dungeons` (Dungeon Browser), `dialogkey` (DialogKey), `guidetarget` (Guide Target), `procs` (Proc Alerts), `onyxia` (Onyxia Buff Alert), `combattext` (Combat Text), `killindicator` (Kill Indicator), `trinkets` (Trinket Menu), `fishing` (Fishing), `lootrolls` (Group Loot Rolls), or `chat` (Chat Settings). Sparkles is always on. Choices are saved per character. The browser can still compare against owned gear when gear badges are disabled. Every `/bk` command also works with `/blip`.

- `/bk help` lists the commands. `/bk toggle` suspends or resumes both kinds of item markers and their tooltip lines without changing individual module settings or disabling other features.
- On your main, open **Chat Settings** and click **Save from this character**. Log into an alt on the same WoW account and installation, select the snapshot, and click **Apply snapshot**. Confirm outside combat, then `/reload`. The copy replaces your alt's chat tabs, message groups and channel filters, fonts, colors, and supported chat preferences, including timestamps and class colors. Save your alt's setup first if you want a backup. Temporary conversations, chat history, the main chat frame's Edit Mode placement, and third-party chat addon profiles are not copied. Channels restricted to a zone, guild, community, or password may need to be joined manually.
- The same actions are available as `/bk chat save`, `/bk chat list`, `/bk chat apply <character-realm>`, and `/bk chat delete <character-realm>`. Saving twice from one character updates that character's account-wide snapshot.
- `/bk refresh` rescores with current weights and the latest accessible bank contents, and refreshes TSM prices. Closing the bank retains the last scanned contents; reopen it after bank changes made on another character.
- `/bk status` shows the version, marker state, and scoring provider for each spec.
- `/bk debug <item link>` shows the item's scores and competing owned items, plus TSM group, expiration count, limits, and watch diagnostics, even for non-gear items. Open the bag or bank containing the item first to include the button's binding status.
- `/bk trinkets` (or `/bk tm`) toggles the Trinket Menu. Left-click an equipped trinket to use it, or hover its slot to pick a replacement from your bags. The flyout anchors to the hovered slot and opens toward the nearer screen edge when there's room. Swaps selected in combat are queued until combat ends; right-click the slot to cancel. The bar position is shared across characters. Use `lock` / `unlock` to control dragging, `orient` to rotate, or `reset` to restore the default position for all characters.

## Markers

- **Spec badges along the bottom:** **M** is Moonkin (Balance), **C** is Feral Cat, and **B** is Feral Bear. Hover to see the matching specs. Forever Leveling BiS supplies the verdict when installed; otherwise, the addon compares equipped gear, bags, and cached bank itself. Gear Upgrades never equips, moves, or sells anything.
- **Character sheet and Alt-hover:** hold Alt over a slot to see the same badges on its equipment alternatives. Equipped spec badges are at the top of the slot, or at the bottom if EllesmereUI puts item levels at the top. Equipped items can get **D**, but never **V** or **E**. Other players' Inspect slots are unchanged.
- **Best owned:** bag, bank, character-sheet, and Alt-hover badges identify one best owned setup per spec, not every item that beats what's equipped. Rings and trinkets can each have at most two winners.
- **Item data:** disenchant markers update when delayed quality data arrives. Cosmetic gear, including Green Winter Hat, is excluded from upgrade scoring. Unresolved items do not cause repeated load requests and inventory refreshes.
- **V — Vendor:** an unbound item has a positive TSM `DBMarket` at or below 110% of its positive `VendorSell` value. The tooltip explains the badge. No usable TSM prices means no badge; it is not a sale recommendation and does not flag high-value items.
- **D — Disenchant:** TSM's `Destroy` value must beat `VendorSell`. For unbound gear it must also beat a usable `DBMarket` value. Soulbound gear and bind-on-pickup rewards skip the AH comparison. **D** replaces **V** when both qualify, never appears with a spec badge, and shows the relevant values in the tooltip.
- **E — Expired:** a known unbound item has met or exceeded the Max Expires limit for every enabled Auctioning operation assigned to its TSM group. Items without an explicit group use the Base Group's operations, just as they do in a TSM post scan. A zero limit means that operation can still post, so there is no badge. Hover for the count and highest applicable limit. **E** can appear alongside **V** or **D**.

The bag and bank overlays work on Blizzard's standard buttons and through the EllesmereUI v10.1.4 painter API (suite or standalone).

**E** reads TSM's live `NumExpires` price source: expired **units** since the last recorded non-vendor sale, not cancelled auctions. TSM drops expiration records older than 180 days when it loads its ledger. TSM 4.15.13 has public item, group, profile and price APIs but no public operation API, so the badge reads the active group's operation settings from `TradeSkillMasterDB` without modifying them. A TSM update that changes this layout may hide the badge. After editing operations, use `/bk refresh` to update visible badges.

Loot rolls, the loot window, merchants and buyback, quest item rewards, the first item shown on an inbox row, open-mail attachments, and incoming trade slots show specs for gear that would improve the comparison setup if acquired. Each offer is compared as a new copy. Unusable items are not marked as upgrades. **V** on these panels is limited to loot known to remain unbound and incoming tradable items; it does not assess merchant or buyback prices.

## Group Loot Rolls

Color-coded numbers on the buttons in each standard group loot prompt show how many players chose Need, Greed, or Pass. The white number on the timer shows how many have yet to choose. The tracker uses Blizzard's loot history when it can match the item and otherwise counts roll messages received in chat; in that case the waiting count is estimated from the group size. For identical copies rolling at the same time, each prompt shows the same combined chat counts, marked `×N` for the number of copies. Once a copy closes, the tracker clears the combined total and hides the waiting number for the remaining copies, since chat doesn't identify which copy received each previous choice. To hide the counts, turn off **Group Loot Rolls** in `/bk`.

## Dungeon Browser

Use `/bk dungeons` (or `/bk dg`) and select a dungeon or raid to see upgrades grouped by boss. To open an instance directly, use `/bk dg <exact dungeon or raid name>`. Hover an item for its normal tooltip. Each icon and gain shows how a new copy compares with your best owned gear for that spec. The browser requires Forever Leveling BiS (FLB) and updates as item data loads.

The browser combines FLB's named dungeon/raid drop sources for known item IDs with confirmed Forever drops from the bundled ForeverDB loot snapshot, including explicitly identified instance trash. It does not assume Classic drop tables or list unconfirmed clues, so an instance with incomplete source data may omit drops.

The selector lists **Dungeons** highest level first (by minimum, then maximum), followed by **Raids**. Level ranges use WoW's difficulty colors relative to your level. Check **Hide low-level dungeons** to leave dungeons whose maximum level is gray out of the list; this preference is saved per character and does not affect raids or direct `/bk dg <name>` commands. Dire Maul, Stratholme, Blackrock Spire, and Scarlet Monastery have separate wing entries. Boss and rare drops appear in their wing; instance-wide trash is listed under each wing. Ranges come from ForeverDB's loot and wing data, with missing instance ranges filled from FLB's Forever instance data.

## Scoring

The multi-spec tooltip headed **Forever Leveling BiS** comes from Thunder's addon, not edlsh's **ForeverBiS**. With Forever Leveling BiS API v4 or newer, BlipKit uses the first configured line for each of Balance, Feral Cat, and Feral Bear. It uses [FLB's API](https://github.com/thunder426/ForeverLevelingBiS-API) to check eligibility and score original item links, including random suffixes.

Best-owned badges and tooltip lines use the same selection across equipped gear, bags, and the last scanned bank. For a single-item slot, FLB lines set to compare against bags or bank rank eligible items by their gain against that common baseline, then by item score. An item in FLB's comparison set can win with zero gain. Other lines and paired slots rank by item score. Exact ties favor equipped gear, then bag and bank order. Rings and trinkets honor unique-equip limits. Missing spec lines get no badges; a known-slot item that's still loading can delay that slot's badges. Only when a compatible FLB API is absent do we use the bundled scoring below.

Dungeon drops and acquisition badges (loot, merchant, quest, mail, and trade) compare a new copy against the best eligible gear across equipped items, bags, and the last scanned bank, even if FLB's own tooltip compares against worn gear. FLB's public API does not let us override that tooltip scope, so we use its verdict to check eligibility and its per-item scores to calculate the gain. Rings and trinkets compare against the best compatible pair, including unique-equip limits within the pair. These gains compare slot scores, not full-set bonuses or cross-slot effects.

For Druid weapons and held off-hands, BlipKit compares whole setups: a two-hander on its own, or a main hand plus the best usable off-hand. It uses FLB's verdict to check eligibility and its item scores from the same configured spec line for both setups. The upgrade gain is relative to the best weapon setup across equipped gear, bags, and the last scanned bank. A carried weapon can also be badged when it participates in that best setup. The sum of FLB item scores is not a full loadout simulation; it may differ from FLB's tooltip gain, which can model set changes.

edlsh's ForeverBiS v3.10.0 does not publish rankings or a multi-spec tracking setting. This companion enables the three Druid profiles above and reads the saved ForeverBiS weight mode when present; otherwise it uses Leveling below 60 and PvE at 60. Balance and Bear use the pinned ForeverDB Balance/Feral Combat weights, packed gear stats and effects, and published ladder scores where those meaningfully differ from the reconstructed score. Gear need not be on the ladder to be compared. Feral Cat uses the separately published [ForeverDB Cat simulator](https://foreverdb.net/sim/druid/feral) profile (AP scale), not Bear weights. Cat has one profile regardless of mode. If the pinned snapshot lacks an item, the addon falls back to mapped client item stats. For random suffixes it compares the unenchanted item-link stats to the base item's stats. If the client stat table omits the suffix's spell damage or spell power, the addon also checks the item tooltip.

This is an item-score comparison, not a simulator: it does not optimize full-set bonuses or stat caps, enchantment effects on ordinary items, or special effects absent from its dataset. It does not reproduce all of ForeverBiS's source and pick logic. Bank items that cannot currently be read or equipped cannot be reliably ranked; first visit the bank and refresh if the client is still loading item data.

## Sparkles

Sparkles is always on and is not affected by `/bk toggle` or module commands. It keeps the native quest-loot sparkle setting on after graphics changes without changing your outline mode. As you approach an interactable object, the game picks one nearby interaction target. Sparkles keeps its native interaction icon and adds the object's name above it; herbs, ore and quest objects also get green, copper and gold glints. The glints dim out of reach and turn grey when the game reports an in-range object you can't use.

While Fishing Mode is active, Fishing controls soft targeting and Sparkles hides its custom effects. Native quest-loot sparkles stay enabled.

Sparkles forces the client interaction-targeting settings it needs. Its custom effects are suspended in combat. It pauses soft targeting around living units that could receive a spell, but leaves the Interact Key available for non-attackable NPCs such as vendors outside combat. It also pauses soft targeting when entering combat if the client still allows the change; it never writes settings during combat lockdown. It doesn't reveal distant nodes or interact for you. Disable the standalone sparkle addons to avoid conflicting settings or duplicate glints.

Inspired by [Forever Loot Sparkles](https://github.com/svengabr/ForeverLootSparkles) by conoar (GPL-3.0) and [Forever Loot Sparkles: Herbs & Ores](https://github.com/N3zr0k/ForeverLootSparkles_Coloring) by N3zr0k (GPL-3.0-or-later). Neither is required.

## DialogKey

Press Space to use the primary button on a quest or confirmation dialog, or to choose the first gossip option. Press the number shown next to an NPC dialog choice to select it, or press 1–9 to select a quest reward without turning in the quest. DialogKey leaves keys alone while typing, in combat, or when the dialog has no usable action for that key.

Use `/bk dialogkey` to see your settings, `/bk dialogkey key F8` to change the primary key (or `key off` to turn it off), and `/bk dialogkey numberkeys` to toggle numeric choices.

## Proc Alerts

`/bk procs` (or `/bk proc`) opens the per-character settings. Alerts show pulsing aura arcs and available remaining time for active player buffs, emphasizing Clearcasting by default. The other presets are Nature's Grace, Predator's Swiftness (also matches Predatory Strikes), Shadow Trance, and Quick Shots. You can change size, opacity, labels, combat-only display, and which procs show a timer or play a sound. Sound requires both **Play Sound** and the proc's **Sound** checkbox; an active buff refresh does not replay it.

- `/bk procs test` previews Clearcasting for six seconds.
- `/bk procs unlock` lets you drag the alert anchor; `/bk procs lock` makes it click-through again.
- `/bk procs add <spell name or ID>` and `/bk procs remove <spell name or ID>` manage custom buffs. Use the settings to turn presets off.
- `/bk procs reset` restores defaults, including position and the watch list.

## Combat Text

Combat Text shows likely outgoing immunities, full resists, misses, and other failed attacks (such as dodges or absorbs). Forever doesn't identify the attacker in these events, so BlipKit only shows results that line up with your own recent attack or Hurricane tick. In a group or with a pet, it requires a recent cast of yours on the same enemy and skips results inferred from swings or channel ticks alone.

`Hurricane ~N` estimates how many enemies a tick hit, counting only enemies with visible nameplates. Enable enemy nameplates for the most useful count. Other nearby damage can affect the estimate, and enemies without visible plates aren't counted.

When Forever supplies readable player combat-log text, BlipKit recognizes English miss lines directly and avoids showing a second copy from unit events. When the text is hidden, BlipKit falls back to matching unit events to your attacks.

Use `/bk ct debug` or **Log Combat Text events in chat** in the Combat Text settings to troubleshoot missing results. The trace shows casts, unit combat events, and which source showed or suppressed a result. It never prints damage amounts.

Combat Text scrolls upward and fades on the right side by default. The update moves the old default and positions that would clip to the new default once; usable custom positions are kept. In `/bk → Combat Text`, you can toggle the module, change its font size, or choose **Unlock the Combat Text anchor** to drag it. The new position is saved, but the drag handle locks and hides again when settings close or the UI reloads. Use **Reset anchor position** to return to the right side. The anchor commands are `/bk combattext lock`, `/bk combattext unlock`, and `/bk combattext reset`.

## Kill Indicator

Kill Indicator estimates the damage left in your DoTs, including Moonfire, Insect Swarm, Rake, Rip, Corruption, and Serpent Sting. On Blizzard and EllesmereUI target frames and nameplates, an orange segment shows that damage extending from current health toward empty. A skull means the tracked DoTs are expected to finish the enemy without another attack. The DoT overlay is hidden when the enemy has no tracked DoTs.

For Druids who know Ferocious Bite, `Bite: N` estimates how much damage the ability would deal to the current enemy. It appears on the target frame and nameplate only in Cat Form, with at least one combo point and a positive damage estimate, even without DoTs. The skull means Bite alone is projected to kill. Turn off **Show Ferocious Bite damage** under `/bk → Kill Indicator` to keep just the DoT overlay.

- Starts with the low end of the highest learned rank's English Forever tooltip for the current combo points, adds its damage per extra energy above the cost when energy is readable, and adds `0.037 × combo points × Cat attack power`. The [Forever 1.60.1 log measurements](https://github.com/wowsims/forever/blob/784897e1083b0a2cb0cc1bba9c969c92bdd29cf6/docs/evidence/EV-0036-druid-shares-and-mark-of-the-chosen-levels-55-56.md) supply the AP coefficient the tooltip omits. The last readable Cat AP is used when combat hides it.
- Applies Naturalist (+2% per rank), Rend and Tear (+3% per rank when your bleed is tracked on that target), and Feral Aggression (+3% per rank) if the talent is present in the active tree. Other players' bleeds and some hidden auras aren't detected.
- Uses readable effective armor when available. Otherwise it interpolates from [Forever creature armor by level](https://github.com/wowsims/forever/blob/784897e1083b0a2cb0cc1bba9c969c92bdd29cf6/sim/core/base_stats_auto_gen.go), discounts it by 19% for non-boss mana users, and assumes skull bosses are three levels above you. Those are estimates, not lookups for each mob. The [WoWSims Forever mitigation model](https://github.com/wowsims/forever/blob/784897e1083b0a2cb0cc1bba9c969c92bdd29cf6/sim/core/spell_resistances.go#L176-L192) leaves `max(25%, K / (K + armor))` of the hit, where `K = 400 + 85 × your level`. Armor debuffs and penetration can make the estimate differ from the actual hit, especially when armor is hidden.
- When the damage meter provides an eligible completed fight, BlipKit blends a bounded correction per Bite rank and target category. It skips mixed categories, overkill, and fights where any tracked Bite used counted-only combo points or unreadable energy. It normalizes the aggregate by the expected contribution of crits; it does not predict crits or identify each crit individually. Combo-point counting can miss bonus points or count avoided attacks.

In Forever combat, Kill Indicator starts from the English spell tooltip and estimates only the ticks still due. It saves learned tick damage by spell rank (and by combo points for finishers), times later ticks from observed hits, and can learn from unambiguous completed damage-meter sessions when tick damage is hidden. The estimate accounts for Agony's increasing ticks and tracked effects such as Curse of the Elements and Rend and Tear. Missed combat events, hidden values, and untracked effects can still make the estimate differ from actual damage. Use `/bk disable killindicator` or `/bk enable killindicator` to toggle it.

Tracking and StatusBar projection are adapted from [DoesItDie](https://github.com/swirllyman/DoesItDie) by Joe Greive ([MIT license](BlipKit/DoesItDie-LICENSE.txt)).

## Fishing

Two-keybind, Angleur-style one-button fishing:

- **Toggle keybind:** bind **Toggle Fishing Mode** in BlipKit Settings or under **Key Bindings → AddOns → BlipKit** (or use `/bk fishing togglekey <KEY>`). Turning Fishing Mode on swaps in your best fishing pole and fishing gear (saving both main hand and off-hand), enables Soft Target Interact CVars (`SoftTargetInteract`, `SoftTargetInteractArc`, `SoftTargetInteractRange`) and optional auto-loot, and activates the one-button action override. Turning it off releases the override, restores CVars, and re-equips your previous gear.
- **Cast / Catch keybind:** defaults to `MOUSEWHEELDOWN` (change with `/bk fishing key <KEY>`, supporting mouse wheel and modifiers). While Fishing Mode is on, the key casts Fishing when idle and switches to `INTERACTTARGET` while channeling to reel in the bobber, pausing automatically while mounted, shapeshifted into Travel/Aquatic/Flight form, swimming, dead, or in combat.
- **Custom fishing gear:** auto-detects carried fishing poles (including WoW: Forever poles) and known fishing hats/boots by default. Use `/bk fishing save [slots]` (e.g. `/bk fishing save head hands feet`) to include enchanted items, `/bk fishing clear` to return to auto-detect, `/bk fishing hud` to toggle the draggable status badge, and `/bk fishing status` to inspect current bindings.

## Guide Target

Bind **Guide Target** under **Key Bindings → AddOns → BlipKit**. You can bind Tab to replace its default targeting action; BlipKit does not change any key automatically. The module runs the current left-click macro from Polestar's target button when it has configured targets for the step. Otherwise it uses RestedXP's `RXPTargeting` macro when that macro has target commands. If neither guide has a targeting action, if you are in combat, or if you turn the module off in `/bk`, the bound key targets the nearest enemy.

## Development

Add a Lua file to `BlipKit/BlipKit.toc` and call `ns.RegisterModule(id, { name = "…", init = …, setEnabled = …, commands = … })` to add a module. The core owns slash dispatch and persistence; `init(settings)` can initialize defaults and `setEnabled(enabled)` can update UI immediately. Modules can subscribe through `ns.OnEvent` and `ns.OnRefresh`, and use `ns.IsEnabled(id)` to gate their work.

From the repo root, run `texlua tests/rules.lua`, `texlua tests/runtime.lua`, `texlua tests/procs.lua`, `texlua tests/trinkets.lua`, `texlua tests/fishing.lua`, `texlua tests/combattext.lua`, `texlua tests/guidetarget.lua`, `texlua tests/lootrolls.lua`, and `texlua tests/chatcopy.lua`.

For a UI smoke test in the WoW Forever build of wow-ui-sim, run `wow-sim --no-saved-vars --addons-path "$PWD" --exec-lua @"$PWD/tests/settings-wowf.lua" lua-errors`.

**Data from ForeverDB.net (https://foreverdb.net)** — pinned to edlsh's v3.10.0 bundled snapshot, client build 1.60.1.71346, ForeverDB data version 2026-12-11.9e8e42fc, ForeverDB Helper 1.11.0. `Data/Gear.lua`, `Data/GearSources.lua`, `Data/Loot.lua`, and `Data/HelperGear.lua` (upstream Helper/Gear.lua) are shipped unchanged. See `Data/LICENSE.txt`, `Data/NOTICE.txt`, and `Data/COPYING.txt` for GPL-3.0 and attribution terms. BlipKit source is distributed under GPL-3.0.
