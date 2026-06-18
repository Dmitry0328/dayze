class CfgPatches
{
	class VilnyiZSelaPVE
	{
		requiredAddons[] =
		{
			"DZ_Data",
			"DZ_Scripts"
		};
	};
};

class CfgMods
{
	class VilnyiZSelaPVE
	{
		dir = "VilnyiZSelaPVE";
		name = "Вільний з села PVE";
		author = "Sportik_Tort1k";
		version = "1.0";
		type = "mod";

		dependencies[] =
		{
			"Mission"
		};

		class defs
		{
			class missionScriptModule
			{
				value = "";
				files[] =
				{
					"VilnyiZSelaPVE/scripts/5_Mission"
				};
			};
		};
	};
};