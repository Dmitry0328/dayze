modded class MissionServer
{
	override void InvokeOnConnect(PlayerBase player, PlayerIdentity identity)
	{
		super.InvokeOnConnect(player, identity);

		GetGame().GetCallQueue(CALL_CATEGORY_SYSTEM).CallLater(VZS_StartGear.Give, 1000, false, player);
	}
}
