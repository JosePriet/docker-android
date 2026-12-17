package fr.testudo.spacecorsair.mod;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.view.View;
import android.widget.Toast;
import fr.testudo.spacecorsair.business.loot.*;
import fr.testudo.spacecorsair.business.player.Inventory;
import fr.testudo.spacecorsair.business.world.station.Station;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.game.StaticStation;
import java.lang.reflect.Field;
import java.util.TreeMap;
import static fr.testudo.spacecorsair.mod.ModLaunchPanel.tr;

/** One explicit shelf in the visible BUY or STORE tab. Never edit a shared enum Price. */
final class ModOffer {
    final Station shop;
    final Inventory bag;
    final SpaceObjectType type;
    final long period;
    final int unit, qty, charge;
    final boolean weekly;
    private boolean used;

    private ModOffer(Station shop, SpaceObjectType t, boolean weekly, long period) {
        this.shop = shop; this.type = t; this.period = period; this.weekly = weekly;
        bag = ObjectRegistry.INSTANCE.game.playerCurrentShipInventory;
        unit = t.getObjectPrice().getBuyPrice();
        qty = ModMarket.quantity(unit,weekly);
        charge = ModMarket.due(unit,weekly);
    }

    private static Object field(Activity a, String name) throws Exception {
        Field f = ModQol.findField(a.getClass(),name);
        f.setAccessible(true);
        return f.get(a);
    }

    static ModOffer visible(Activity a) {
        if (a.isFinishing() || ModPrologue.active || ModTestMode.profileUncertain) return null;
        try {
            boolean store = ((View)field(a,"lstStore")).isShown();
            if (!store && !((View)field(a,"lstBuyables")).isShown()) return null;
            Station shop = store ? StaticStation.getInappStation() : (Station)field(a,"currentStation");
            if (shop == null || shop.inventory == null) return null;
            boolean weekly = store || Boolean.TRUE.equals(field(a,"isInappStation"));
            long period = ModMarket.period(System.currentTimeMillis(),weekly);
            if (weekly) {
                if (!ModMarket.WEEKLY || shop != StaticStation.getInappStation()) return null;
                SpaceObjectType pick = weeklyPick(shop.inventory,period);
                return pick == null ? null : quote(shop,pick,true,period);
            }
            if (!ModMarket.DAILY || !ModWeapons.factionShop(shop)) return null;
            return quote(shop, SpaceObjectType.valueOf(ModMarket.sku(period)),false,period);
        } catch (Exception unavailable) { return null; }
    }

    static SpaceObjectType weeklyPick(Inventory stock, long period) {
        // Prefer 4 and 5. If neither is stocked, rotate among equally close eligible prices.
        TreeMap<String,SpaceObjectType> gear = new TreeMap<String,SpaceObjectType>();
        int nearest = Integer.MAX_VALUE;
        for (SpaceObjectType t : SpaceObjectType.ALL_INAPP) {
            if (!t.isInappMoney() || !t.isEquipable() || t.isConsommable()
                || t.getGearSpec() == null || t.getGearSpec() instanceof fr.testudo.spacecorsair.business.loot.stuff.playerShip.PlayerShipSpec)
                continue;
            int unit = t.getObjectPrice().getBuyPrice();
            if (!ModMarket.matches(t.name(),true,true,period,unit,stock.getQuantityOf(t))) continue;
            int distance = ModMarket.distance(unit);
            if (distance > nearest) continue;
            if (distance < nearest) { nearest = distance; gear.clear(); }
            gear.put(t.name(),t);
        }
        if (gear.isEmpty()) return null;
        int index = (int)(period % gear.size());
        for (SpaceObjectType t : gear.values()) if (index-- == 0) return t;
        return null;
    }

    static ModOffer quote(Station shop, SpaceObjectType t, boolean weekly, long period) {
        int unit = t.getObjectPrice().getBuyPrice();
        if (!ModMarket.matches(t.name(), t.isInappMoney(), weekly, period, unit, shop.inventory.getQuantityOf(t))) return null;
        return new ModOffer(shop,t,weekly,period);
    }

    String badge() { return weekly ? tr("Weekly −5%","Semanal −5%") : tr("Daily −10%","Diaria −10%"); }

    static void show(final Activity a) {
        final ModOffer offer = visible(a);
        if (offer == null) { expired(a); return; }
        String faction = offer.weekly ? tr("Alien credits","Créditos alienígenas")
            : ModV34.factionName(ModMarket.FACTIONS[ModMarket.faction(offer.period)]);
        String currency = offer.weekly ? tr(" alien credits"," créditos alienígenas") : " cr";
        long balance = offer.weekly ? offer.bag.getCreditInApp() : offer.bag.getCredit();
        String label = offer.weekly ? offer.type.getLocalizedLabel() : ModWeapons.label(offer.type);
        new AlertDialog.Builder(a).setTitle(offer.badge() + "  ·  " + faction)
            .setMessage(offer.qty + " × " + label + "\n" + offer.qty * offer.unit + "  →  " + offer.charge + currency
                + "\n" + tr("Balance  ","Saldo  ") + balance + currency)
            .setNegativeButton(tr("Cancel","Cancelar"),null)
            .setPositiveButton(tr("Buy","Comprar"),new DialogInterface.OnClickListener() {
                public void onClick(DialogInterface d, int button) { offer.buy(a); }
            }).show();
    }

    private static void expired(Activity a) {
        Toast.makeText(a,tr("Offer changed. Check the market again.","La oferta cambió. Vuelve a consultar el mercado."),Toast.LENGTH_SHORT).show();
        ModUi.refreshBar(a);
    }

    // StationActivity serializes purchases on the UI thread. Inventory.removeObject returns void
    // and can silently ignore absent stock. Verify the reservation before granting any cargo.
    static boolean settle(Inventory stock, Inventory bag, SpaceObject order, int charge, boolean weekly) {
        SpaceObjectType type = order.getSpaceObjectType();
        int qty = order.getQuantity(), before = stock.getQuantityOf(type), held = bag.getQuantityOf(type);
        long balance = weekly ? bag.getCreditInApp() : bag.getCredit();
        if (stock == bag || qty <= 0 || before < qty || charge <= 0 || balance < charge
            || held > Integer.MAX_VALUE - qty || !bag.canFit(order)) return false;
        boolean paid = false;
        try {
            stock.removeObject(new SpaceObject(type,qty));
            if (stock.getQuantityOf(type) != before - qty) return false;
            if (!bag.addObject(order) || bag.getQuantityOf(type) != held + qty) return false;
            if (weekly) bag.removeCreditInApp(charge);
            else bag.removeCredit(charge);
            paid = (weekly ? bag.getCreditInApp() : bag.getCredit()) == balance - charge;
            return paid;
        } catch (RuntimeException failure) {
            ModFault.log("market.settle",failure);
            return false;
        } finally {
            if (!paid) {
                // Check actual deltas, including a throw after the underlying mutation.
                try {
                    if (bag.getQuantityOf(type) == held + qty) bag.removeObject(new SpaceObject(type,qty));
                    if (bag.getQuantityOf(type) == held && stock.getQuantityOf(type) == before - qty)
                        stock.forceAddObject(new SpaceObject(type,qty,false));
                    if ((weekly ? bag.getCreditInApp() : bag.getCredit()) == balance - charge) {
                        if (weekly) bag.addCreditInApp(charge);
                        else bag.addCredit(charge);
                    }
                } catch (RuntimeException rollback) { ModFault.log("market.rollback",rollback); }
                // A void inventory operation may also fail silently. Never duplicate goods
                // by replenishing the shop while the order is still in the pilot's cargo.
                try {
                    if (bag.getQuantityOf(type) != held || stock.getQuantityOf(type) != before
                            || (weekly ? bag.getCreditInApp() : bag.getCredit()) != balance)
                        ModFault.log("market.rollback.incomplete",new IllegalStateException());
                } catch (RuntimeException unreadable) {
                    ModFault.log("market.rollback.unreadable",unreadable);
                }
            }
        }
    }

    // Same UI thread and inventory as StationActivity's quantity picker. Gear only. Stock Inventory.buy
    // debits BOTH wallets for in-app gear, so use its individual inventory primitives for this shelf.
    private void buy(Activity a) {
        if (used) return;
        used = true;
        ModOffer now = visible(a);
        if (now == null || now.period != period || now.shop != shop || now.bag != bag || now.type != type
            || now.weekly != weekly || now.unit != unit || now.charge != charge) { expired(a); return; }
        SpaceObject order = new SpaceObject(type,qty);
        if (!settle(shop.inventory,bag,order,charge,weekly)) {
            Toast.makeText(a,tr("Check your balance and cargo space.","Revisa el saldo y el espacio en la bodega."),Toast.LENGTH_SHORT).show();
            return;
        }
        try {
            if (ObjectRegistry.INSTANCE.currentMission != null)
                ObjectRegistry.INSTANCE.currentMission.missionEngine.onPlayerBuyItem(order);
        } catch (RuntimeException e) { ModFault.log("market.mission", e); }
        try { fr.testudo.spacecorsair.game.achievements.AchievementEventListener.onPlayerBuyStuff(order); }
        catch (RuntimeException e) { ModFault.log("market.achievement", e); }
        try {
            java.lang.reflect.Method m = fr.testudo.spacecorsair.activity.StationActivity.class.getDeclaredMethod("updateListviews");
            m.setAccessible(true);
            m.invoke(a);
        } catch (Exception e) { ModFault.log("market.refresh",e); }
        ModUi.refreshBar(a);
        Toast.makeText(a,tr("Purchase complete","Compra realizada"),Toast.LENGTH_SHORT).show();
    }
}
