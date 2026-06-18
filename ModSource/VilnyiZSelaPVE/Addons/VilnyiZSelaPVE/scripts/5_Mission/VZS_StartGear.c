class VZS_StartGear
{
	static bool HasKitchenKnife(PlayerBase player)
	{
		if (!player)
			return false;

		array<EntityAI> inventoryItems = new array<EntityAI>;
		player.GetInventory().EnumerateInventory(InventoryTraversalType.PREORDER, inventoryItems);

		for (int i = 0; i < inventoryItems.Count(); i++)
		{
			EntityAI inventoryItem = inventoryItems.Get(i);
			if (inventoryItem && inventoryItem.GetType() == "KitchenKnife")
				return true;
		}

		return false;
	}

	static void Give(PlayerBase player)
	{
		if (!player || HasKitchenKnife(player))
			return;

		EntityAI itemClothing;
		EntityAI itemEnt;

		itemClothing = player.FindAttachmentBySlotName("Body");

		if (itemClothing)
		{
			itemEnt = itemClothing.GetInventory().CreateInInventory("KitchenKnife");
		}

		if (!itemEnt)
		{
			itemEnt = player.GetInventory().CreateInInventory("KitchenKnife");
		}

		if (itemEnt)
		{
			player.SetQuickBarEntityShortcut(itemEnt, 4);
			Print("[VZS] KitchenKnife added to start gear");
		}
		else
		{
			Print("[VZS] Failed to add KitchenKnife to start gear");
		}
	}
}
