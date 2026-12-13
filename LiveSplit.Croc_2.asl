state("Croc2", "OG-US") {
	int CrocX               :  0xA8C3C, 0x14, 0x28, 0x2c;
	int CrocY               :  0xA8C3C, 0x14, 0x28, 0x30;
	int CrocZ               :  0xA8C3C, 0x14, 0x28, 0x34;
	int CurTribe            :  0xA8C44;
	int CurLevel            :  0xA8C48;
	int CurMap              :  0xA8C4C;
	int CurType             :  0xA8C50;
	int GameOver            :  0xB7880; // AKA InGameState
	bool DebugMode          :  0xB788C; // AKA IsCheatMenuOpen
	bool IsMapLoaded        :  0xB78C4;
	int NewGameState        :  0xB7930;
	int IsNewGameStateValid :  0xB7934;
	int GameState           :  0xB793C; // AKA MainState
	uint GameFrame          :  0xB7EAC;
	int Inputs              : 0x12A590;
	int GemCounter          : 0x12AECC;
	int ExtraCount          : 0x12AEE0; // AKA GobboCounter
	int AllowReturnToHub    : 0x12AEFC;
	int CurSaveSlotIdx      : 0x2220FC;
}

state("Croc2", "OG-EU") {
	int CrocX               :  0xA9C3C, 0x14, 0x28, 0x2c;
	int CrocY               :  0xA9C3C, 0x14, 0x28, 0x30;
	int CrocZ               :  0xA9C3C, 0x14, 0x28, 0x34;
	int CurTribe            :  0xA9C44;
	int CurLevel            :  0xA9C48;
	int CurMap              :  0xA9C4C;
	int CurType             :  0xA9C50;
	int GameOver            :  0xBEA70;
	bool DebugMode          :  0xBEA7C;
	bool IsMapLoaded        :  0xBEAB4;
	int NewGameState        :  0xBEB20;
	int IsNewGameStateValid :  0xBEB24;
	int GameState           :  0xBEB2C;
	uint GameFrame          :  0xBF09C;
	int Inputs              : 0x131780;
	int GemCounter          : 0x1320BC;
	int ExtraCount          : 0x1320D0;
	int AllowReturnToHub    : 0x1320EC;
	int CurSaveSlotIdx      : 0x2292EC;
}

state("croc2", "HD-STEAM-LAUNCH")
{
	int GameState           : 0xB5D5E8; 
	int CrocX               : 0xBC7CE8, 0x4C;
	int CrocY               : 0xBC7CE8, 0x50;
	int CrocZ               : 0xBC7CE8, 0x54;
	uint GameFrame          : 0xBC86FC;
		// OG: counts up by 1 at 30hz 
		// HD: counts up by 2 at 30hz
	int CurTribe            : 0xBC87D4;
	int CurLevel            : 0xBC87D8;
	int CurMap              : 0xBC87DC;
	int CurType             : 0xBC87E0;
	bool DebugMode          : 0xB8E0F8;
		// OG (int):  menu closed = 0, open = 1
		// HD (int):  menu closed = 0, open = -1 (0xFFFFFFFF)
		// Switching this to a bool, so behaviour is the same between OG and HD
	int GameOver            : 0xB90D30;
	int NewGameState        : 0xB90D3C;
	// int IsNewGameStateValid : 0x;
		// FIXME: find this for save slot start, if you can
	long CurrentMap         : 0xB90D70;
		// This was a candidate for load removal, but is currently unused.
		// Leaving it in here for the moment; seems useful.
		// (needs a better name tho; this will get mixed up with CurMap)
	int NewTribe            : 0xBA9B04;
	int NewLevel            : 0xBA9B08;
	int NewMap              : 0xBA9B0C;
	int NewType             : 0xBA9B10;
		// NOTE: Watch out for GOA screen; it behaves differently
		// FIXME: Is NewWAD present in og?
		//        Also, think about if NewWAD could be useful for race condition prevention (or for other parts of the autosplitter)
	int Inputs              : 0xBC4B54;
	int ExtraCount          : 0xBC4C6C;
	int GemCounter          : 0xBC4DAC;
}

state("croc2", "HD-STEAM-PATCH")
{
	int GameState           : 0xB7B628; 
	int CrocX               : 0xBE67C8, 0x4C;
	int CrocY               : 0xBE67C8, 0x50;
	int CrocZ               : 0xBE67C8, 0x54;
	uint GameFrame          : 0xBE71DC;
	int CurTribe            : 0xBE72B4;
	int CurLevel            : 0xBE72B8;
	int CurMap              : 0xBE72BC;
	int CurType             : 0xBE72C0;
	bool DebugMode          : 0xBACBB8;
	int GameOver            : 0xBAF810;
	int NewGameState        : 0xBAF81C;
	long CurrentMap         : 0xBAF850;
	int NewTribe            : 0xBC85E4;
	int NewLevel            : 0xBC85E8;
	int NewMap              : 0xBC85EC;
	int NewType             : 0xBC85F0;
	int Inputs              : 0xBE3634;
	int ExtraCount          : 0xBE374C;
	int GemCounter          : 0xBE388C;
}

// GameState address is -0x3000; the rest are -0x2D00 (relative to HD-STEAM-LAUNCH)
state("croc2", "HD-GOG")
{
	int GameState           : 0xB5A5E8;
	int CrocX               : 0xBC4FE8, 0x4C;
	int CrocY               : 0xBC4FE8, 0x50;
	int CrocZ               : 0xBC4FE8, 0x54;
	uint GameFrame          : 0xBC59FC;
	int CurTribe            : 0xBC5AD4;
	int CurLevel            : 0xBC5AD8;
	int CurMap              : 0xBC5ADC;
	int CurType             : 0xBC5AE0;
	bool DebugMode          : 0xB8B3F8;
	int GameOver            : 0xB8E030;
	int NewGameState        : 0xB8E03C;
	long CurrentMap         : 0xB8E070;
	int NewTribe            : 0xBA6E04;
	int NewLevel            : 0xBA6E08;
	int NewMap              : 0xBA6E0C;
	int NewType             : 0xBA6E10;
	int Inputs              : 0xBC1E54;
	int ExtraCount          : 0xBC1F6C;
	int GemCounter          : 0xBC20AC;
}
// FIXME: state variables are getting quite lengthy...
// consider switching to a MemoryWatcherList to save space:
// https://discord.com/channels/313375426112389123/408694062862958592/1571366821070766250

startup {
	// For the time being, we are pickling OG load removal code as-is. See:
	// https://discord.com/channels/313375426112389123/408694062862958592/1569319116995559437
	vars.USE_OLD_LRT_FOR_OG = true;

	// Start
	settings.Add("RequireUnusedBossWarps", true,
		"Do not start timer if any boss warp has already been used");
	settings.SetToolTip("RequireUnusedBossWarps",
		"Argonaut appears to have fixed this bug in HD," +
		"\nbut this setting still works, were the bug to occur.");

	settings.Add("SaveSlotStart", true,
		"Save slot start");
	settings.SetToolTip("SaveSlotStart",
		"Starts timer on creating a new save file");

	settings.Add("InputStart", false,
		"Start on any input");
	settings.SetToolTip("InputStart",
		"Useful for testing / timing things");

	settings.Add("ILstart", false,
		"IL start");
	settings.SetToolTip("ILstart",
		"Starts timer on map change when you enter a level");
	settings.Add("ILstart_Plane", false,
		"Allow Inca Plane", "ILstart");
	settings.Add("ILstart_Dungeon", false,
		"Allow Inca Dungeon", "ILstart");
	settings.Add("ILstart_Goo", false,
		"Allow Inca Goo", "ILstart");

	settings.Add("OTSstart", false,
		"OTS start");
	settings.SetToolTip("OTSstart",
		"Starts timer on map change when you enter hub" +
		"\n\n(note: used to record times for the Overworld Times Sheet)" +
		"\n(note: secret is currently disabled, as its OTS isn't set up yet)");
	settings.Add("OTSstart_SMP", false,
		"Also start on SMP entry", "OTSstart");

	settings.Add("IWstart", false,
		"IW start");
	settings.SetToolTip("IWstart",
		"Starts timer on map change when you exit SMP to hub" +
		"\n\n(note: using the cheat menu to warp is equivalent)" +
		"\n(fun fact: WW, SQ, GOA, (and sometimes DA) are not equivalent;" +
		"\nthey give a different hub spawn!)");

	// Split
	settings.Add("SplitOnMapChange", true,
		"IL/OTS end split");
	settings.SetToolTip("SplitOnMapChange",
		"Splits timer on any relevant map change to end an IL or OTS run" +
		"\n\nThis can also be used in fullgame runs, to chain multiple IL and OTS segments together!" +
		"\n(\"IL style splits\")");
	settings.Add("SplitOnMapChange_literal", false,
		"Split on literally any map change", "SplitOnMapChange");

	settings.Add("SplitOnObjectiveCompletion", false,
		"Split on objective completion");
	settings.SetToolTip("SplitOnObjectiveCompletion",
		"(note: you probably want to disable this if doing IL style splits)");
	settings.Add("SplitOnSMPEntry", false,
		"IW end split", "SplitOnObjectiveCompletion");
	settings.SetToolTip("SplitOnSMPEntry",
		"Splits timer on map change into SMP" +
		"\n\n(note: this option is redundant if IL/OTS end split is enabled!)");
	settings.Add("SplitOnGoldenGobbo", false,
		"100% (require Golden Gobbo)", "SplitOnObjectiveCompletion");
	settings.Add("SplitOnDanteCrystals", false,
		"Split on collecting crystals in Dante's World", "SplitOnObjectiveCompletion");

	settings.Add("SplitOnDoor", false,
		"Split on every door inside a level");
	settings.SetToolTip("SplitOnDoor",
		"Useful for IL runs");

	settings.Add("SplitOnGem", false,
		"Split on collecting gems");
	settings.SetToolTip("SplitOnGem",
		"Useful for IL runs");

	settings.Add("BabiesSubsplits", false,
		"Babies Subsplits");
	for (int i = 1; i <= 30; i++)
	{
		settings.Add("BabiesSubsplits_" + i.ToString(), false,
			i.ToString() + " / 30", "BabiesSubsplits");
	}

	// Debug
	settings.Add("DebugOutput", false,
		"Debug output");
	settings.SetToolTip("DebugOutput",
		"Prints debug info in Dbgview.exe" +
		"\n\n(note: allows you to see which changes happened in the same ASL cycle)");
	settings.Add("DO_TimerDetails", true,
		"Timer details", "DebugOutput");
	settings.Add("DO_MapChanges", true,
		"Map changes", "DebugOutput");
	settings.SetToolTip("DO_MapChanges",
		"Both CurWAD and NewWAD. NewWAD is currently only supported on HD.");
	settings.Add("DO_WADB4GH", true,
		"WADB4GH changes", "DebugOutput");
	settings.Add("DO_PrevTribeSSX", true,
		"PrevTribeSSX changes (OG only)", "DebugOutput");
	settings.Add("DO_GameState", true,
		"GameState changes", "DebugOutput");
	settings.Add("DO_NewGameState", true,
		"NewGameState changes", "DebugOutput");
	settings.Add("DO_IsNewGameStateValid", true,
		"IsNewGameStateValid changes (not yet found on HD)", "DebugOutput");
	settings.Add("DO_GameOver", true,
		"GameOver changes", "DebugOutput");
	settings.Add("DO_DebugMode", true,
		"DebugMode changes", "DebugOutput");
	settings.Add("DO_AllowReturnToHub", true,
		"AllowReturnToHub changes (OG only)", "DebugOutput");
	settings.Add("DO_IsMapLoaded", true,
		"IsMapLoaded changes (OG only)", "DebugOutput");
	settings.Add("DO_CurrentMap", true,
		"CurrentMap changes (HD only)", "DebugOutput");
		
	settings.Add("SpeedDisplay", false,
		"Display Croc's speed in a LiveSplit text component");
		settings.SetToolTip("SpeedDisplay",
		"note 1: The text component is created automatically once Croc starts walking around" +
		"\n\nnote 2: Croc 2 runs at 30fps. This display catches most but NOT ALL of the frames" +
		"\n\nnote 3: Unfortunately, when Croc isn't moving the display just holds the last non-zero value");

	settings.Add("ObjectiveFlagsDisplay", false,
		"Display objective flags in a LiveSplit text component");

	// SetTextComponent is taken from: https://github.com/zment4/DefyGravityASL
	vars.SetTextComponent = (Action<string, string, bool>)((id, text, create) => {
		dynamic textSetting = timer.Layout.Components
			.Where(x => x.GetType().Name == "TextComponent")
			.Select(x => (x as dynamic).Settings)
			.FirstOrDefault(x => (x as dynamic).Text1 == id);
			
		if (textSetting == null && create) 
		{
			var textComponentAssembly = Assembly.LoadFrom("Components\\LiveSplit.Text.dll");
			dynamic textComponent = Activator.CreateInstance(textComponentAssembly.GetType("LiveSplit.UI.Components.TextComponent"), timer);
			timer.Layout.LayoutComponents.Add(new LiveSplit.UI.Components.LayoutComponent("LiveSplit.Text.dll", textComponent as LiveSplit.UI.Components.IComponent));
			
			textSetting = textComponent.Settings;
			textSetting.Text1 = id;
		}
		
		if (textSetting != null)
			textSetting.Text2 = text;
	});

	// Returns true iff the current map ID changed
	vars.HasCurWADChanged = new Func<dynamic, dynamic, bool>((state1, state2) =>
		state1.CurTribe != state2.CurTribe || state1.CurLevel != state2.CurLevel ||
		state1.CurMap != state2.CurMap || state1.CurType != state2.CurType);

	vars.AllDFCrystalsJustPlaced = new Func<Process, dynamic, bool>((Memory, Vars) =>
	{
		// In "Dante's Final Fight", we cannot simply monitor the objective
		// completion flag to detect the split, as there is an unacceptable
		// delay between the placement of the final crystal and the flag being set.
		// Instead, we take advantage of the unique occurrence of a specific
		// short byte pattern within this map's ASL bytecode.
		// Once a crystal is successfully placed, its program counter remains
		// indefinitely at the memory address where this byte pattern is located.
		// For split detection, we therefore iterate over all strats and count
		// how many of them currently have their program counter pointing to
		// this byte pattern. Once this count reaches 5, we trigger the split.

		bool allCrystalsPlaced = false;
		int crystalStratsAtFinalPC = 0;
		var expectedBytes = new byte[] {
			0x0A, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x28 };
		IntPtr strat;
		if (!Vars.PtrToFirstStrat.DerefOffsets(Memory, out strat))
			return false;
		for
		(
			;
			strat != IntPtr.Zero;
			strat = Memory.ReadPointer(strat + (int)Vars.OffsetOfPtrToNextStrat)
		)
		{
			var pc = Memory.ReadPointer(strat + (int)Vars.OffsetOfStratPCField);
			if (pc == IntPtr.Zero)
				continue;
			var bytesAtPC = Memory.ReadBytes(pc, expectedBytes.Length);
			if (bytesAtPC == null)
				continue;
			int byteIdx;
			for (byteIdx = 0; byteIdx < bytesAtPC.Length; ++byteIdx)
			{
				if (bytesAtPC[byteIdx] != expectedBytes[byteIdx])
					break;
			}
			if (byteIdx < bytesAtPC.Length)
				continue;
			if (++crystalStratsAtFinalPC == 5)
			{
				allCrystalsPlaced = true;
				break;
			}
		}

		object wereAllCrystalsPlaced;
		((IDictionary<string, object>)Vars).TryGetValue(
			"AllDFCrystalsPlaced", out wereAllCrystalsPlaced);
		Vars.AllDFCrystalsPlaced = allCrystalsPlaced;

		return allCrystalsPlaced &&
			(wereAllCrystalsPlaced == null || !(bool)wereAllCrystalsPlaced);
	});

	// Returns true iff map has specified map ID
	vars.IsThisMap = new Func<dynamic, int, int, int, int, bool>(
		(state, tribe, level, map, type) =>
		state.CurTribe == tribe && state.CurLevel == level &&
		state.CurMap == map && state.CurType == type);
		
	// Returns true iff map is a gobbo hub map
	vars.IsGobboHub = new Func<dynamic, bool>(state =>
		state.CurTribe >= 1 && state.CurTribe <= 4 &&
		state.CurLevel == 1 && state.CurMap == 1 && state.CurType == 0);

	// Returns true iff map is "Swap Meet Pete's General Store"
	vars.IsShopMap = new Func<dynamic, bool>(state =>
		state.CurTribe >= 1 && state.CurTribe <= 4 &&
		state.CurLevel == 1 && state.CurMap == 4 && state.CurType == 0);
		
	// Returns true iff a wrong warp is being performed
	vars.IsWrongWarp = new Func<dynamic, dynamic, bool>((oldState, curState) =>
		// old map is not hub map - can't use functions in functions :(
		// FIXME: you *can* use fns in fns! see GenerateWAD() below.
		//        just define the Func locally in this scope before adding it to vars.
		!(oldState.CurTribe >= 1 && oldState.CurTribe <= 4 &&
		oldState.CurLevel == 1 && oldState.CurMap == 1 && oldState.CurType == 0) &&
		// new map is hub map
		curState.CurTribe >= 1 && curState.CurTribe <= 4 &&
		curState.CurLevel == 1 && curState.CurMap == 1 && curState.CurType == 0 &&
		// return to hub option enabled (usually set to 0 on door, but will stick if ww)
		curState.AllowReturnToHub == 1 &&
		// saveslot PrevTribe is already 0 (this is the main indicator)
		// (in fact, this might be what actually causes the wrong warp!)
		curState.PrevTribeSSX == 0);

	// Used for uninitialized WAD integers (Tribe, Level, Map, Type)
	// (maybe try using `int?`s plus actual `null`s?)
	const int NULL_VAL = -1;
	vars.NULL_VAL = NULL_VAL;

	// Convert WAD ID integers (Tribe, Level, Map, Type) into their filename
	// See here for documentation of the naming scheme:
	// https://github.com/hdc0/Croc-2-mods/blob/master/doc/wad_files.md#naming-scheme
    Func<int, int, int, int, string> GenerateWADString = (Tribe, Level, Map, Type) => {
		// FIXME: use actual null, instead of vars.NULL_VAL?
		if (Tribe == NULL_VAL || Level == NULL_VAL || Map == NULL_VAL || Type == NULL_VAL)
		{
			return "[ null ]";
		}
		else
		{
			char typeChar = '?';
			switch (Type) {
				case 0: typeChar = 'l'; break; // l(evel)
				case 1: typeChar = 'b'; break; // b(oss)
				case 2: typeChar = 's'; break; // s(ecret jigsaw)
				case 3: typeChar = 'i'; break; // i(ntro)
			}
			return string.Format("t{0}{1}{2}m{3:D3}", Tribe, typeChar, Level, Map);
		}
    };
	vars.GenerateWADString = GenerateWADString;

	// Takes in the four WAD ID ints and returns a packaged ExpandoObject
	Func<int, int, int, int, dynamic> GenerateWAD = (Tribe, Level, Map, Type) => {
		dynamic WAD = new System.Dynamic.ExpandoObject();
		WAD.Tribe = Tribe;
		WAD.Level = Level;
		WAD.Map   = Map;
		WAD.Type  = Type;
		WAD.ID    = GenerateWADString(Tribe, Level, Map, Type);
		return WAD;
	};
	vars.GenerateWAD = GenerateWAD;

	// Returns CurWAD as a packaged ExpandoObject
	vars.CurWAD = new Func<dynamic, dynamic>(state => GenerateWAD(
		state.CurTribe, state.CurLevel, state.CurMap, state.CurType));

	// Returns NewWAD as a packaged ExpandoObject
	vars.NewWAD = new Func<dynamic, dynamic>(state => GenerateWAD(
		state.NewTribe, state.NewLevel, state.NewMap, state.NewType));

	// Returns IGT
	vars.getGameTime = new Func<uint, uint, TimeSpan>((GameFrame, StartFrame) =>
		new TimeSpan(TimeSpan.TicksPerSecond * (GameFrame - StartFrame) /
			vars.GameFramesPerTick / vars.GameTicksPerSecond)
	);

	// Define GameOver constants (found inside the HD croc2.exe)
	// FIXME: give this the same treatment at GameState below, so we can have nice debug output
	vars.GO_NORMAL        = 0;
	vars.GO_CONTINUE      = 1;
	vars.GO_GAMEOVER      = 2;
	vars.GO_LEVELCOMPLETE = 3;
	vars.GO_CREDITS       = 4;
	vars.GO_RESETLEVEL    = 5;
	vars.GO_DOOR          = 6;
	vars.GO_NEWLEVEL      = 7;
	vars.GO_TITLE         = 8;
	vars.GO_LEVELSELECT   = 9;

	// ==== Define GameState mappings (ref: C2SN "GameState" article) ====
	var mappings = new List<object>();

	Func<string, int?, int?, object> createMapping = (name, hd, og) => {
		dynamic m = new System.Dynamic.ExpandoObject();
		m.Name = name;
		m.HD = hd;
		m.OG = og;
		return m;
	};

	// Official symbols        state name           HD  OG
	mappings.Add(createMapping("GS_NONE",           0,  0));
	mappings.Add(createMapping("GS_INIT",           1,  8));
	mappings.Add(createMapping("GS_LANGUAGE",       2,  13));
	mappings.Add(createMapping("GS_TITLE",          3,  16));
	mappings.Add(createMapping("GS_GAME",           4,  11));
	mappings.Add(createMapping("GS_DEMO",           5,  5));
	mappings.Add(createMapping("GS_OPTIONS",        6,  14));
	mappings.Add(createMapping("GS_INITIALS",       7,  9));
	mappings.Add(createMapping("GS_CHOOSELOAD",     8,  1));
	mappings.Add(createMapping("GS_CONTINUE",       9,  3));
	mappings.Add(createMapping("GS_INTRO",          10, null));
	mappings.Add(createMapping("GS_GAMEOVER",       11, 12));
	mappings.Add(createMapping("GS_CREDITS",        12, 4));
	mappings.Add(createMapping("GS_NEXTLEVEL",      13, null));
	mappings.Add(createMapping("GS_LEVELSELECT",    14, 18));
	mappings.Add(createMapping("GS_GO_TO_TITLE",    15, 19));
	mappings.Add(createMapping("GS_GO_TO_HUB4",     16, 20));
	mappings.Add(createMapping("GS_EXIT_SLIDESHOW", 17, 6));
	mappings.Add(createMapping("GS_BONUS_CONTENT",  18, null));
	mappings.Add(createMapping("GS_LOAD_SCREEN",    19, null));
	mappings.Add(createMapping("GS_SPLASH",         20, null));

	// Symbols made up by Thermospore
	mappings.Add(createMapping("GS_CHOOSENEW",      null, 2));
	mappings.Add(createMapping("GS_SLIDESHOW_END",  null, 7));

	vars.GameStateMappings = mappings;

	// Given an int GameState, returns its symbol as a string
	vars.GetGameStateSymbol = new Func<int, bool, string>((GameState, IsOG) => {
		foreach (dynamic mapping in mappings)
		{
			int? v = IsOG ? mapping.OG : mapping.HD;
			if (v.HasValue && v.Value == GameState)
			{
				return mapping.Name;
			}
		}
		return "★★★UNKNOWN★★★";
	});
}

init {
	var firstModule = modules.First();
	var baseAddr = firstModule.BaseAddress;

	// Detect game version
	// FIXME: SURELY there is a way to remove the redundant vars.AddrCurWAD definitions?
	//        (the same addresses are defined up top as state variables)
	//        Could maybe switch to a MemoryWatcherList like hdc0 uses here:
	//        https://discord.com/channels/313375426112389123/408694062862958592/1571366821070766250
	switch (firstModule.ModuleMemorySize)
	{
		case 0x23A000:
			version = "OG-US";
			vars.IsOG = true;

			vars.AddrCurTribe        = baseAddr +  0xA8C44;
			vars.AddrCurLevel        = baseAddr +  0xA8C48;
			vars.AddrCurMap          = baseAddr +  0xA8C4C;
			vars.AddrCurType         = baseAddr +  0xA8C50;
			vars.AddrSaveSlots       = baseAddr + 0x2040C0;
			vars.AddrIntrosTriggered = baseAddr + 0x222D50; // AKA UsedBossWarps
			vars.PtrToFirstStrat = new DeepPointer(baseAddr + 0xB78BC, 0x20);
			break;

		case 0x242000: // 2000 original + 2026 classic (GOG)
		case 0x271000: // 2026 classic (Steam)
			version = "OG-EU";
			vars.IsOG = true;

			vars.AddrCurTribe        = baseAddr +  0xA9C44;
			vars.AddrCurLevel        = baseAddr +  0xA9C48;
			vars.AddrCurMap          = baseAddr +  0xA9C4C;
			vars.AddrCurType         = baseAddr +  0xA9C50;
			vars.AddrSaveSlots       = baseAddr + 0x20B2B0;
			vars.AddrIntrosTriggered = baseAddr + 0x229F40;
			vars.PtrToFirstStrat = new DeepPointer(baseAddr + 0xBEAAC, 0x20);
			break;

		case 0xC80000:
			version = "HD-STEAM-LAUNCH";
			vars.IsOG = false;

			vars.AddrSaveSlot        = baseAddr + 0xBA9878;
				// Your save data seems to be stored here; it gets saved to:
				// `\AppData\Roaming\Croc 2\saves\76561198041092660\game_X.sav`
				// where X is replaced with the save slot #
			vars.AddrIntrosTriggered = baseAddr + 0xBC86C8;
			vars.AddrCurTribe        = baseAddr + 0xBC87D4;
			vars.AddrCurLevel        = baseAddr + 0xBC87D8;
			vars.AddrCurMap          = baseAddr + 0xBC87DC;
			vars.AddrCurType         = baseAddr + 0xBC87E0;
			vars.PtrToFirstStrat = new DeepPointer(baseAddr + 0xBC7D20, 0);
			break;

		case 0xCA1000:
			version = "HD-STEAM-PATCH";
			vars.IsOG = false;

			vars.AddrSaveSlot        = baseAddr + 0xBC8358;
			vars.AddrIntrosTriggered = baseAddr + 0xBE71A8;
			vars.AddrCurTribe        = baseAddr + 0xBE72B4;
			vars.AddrCurLevel        = baseAddr + 0xBE72B8;
			vars.AddrCurMap          = baseAddr + 0xBE72BC;
			vars.AddrCurType         = baseAddr + 0xBE72C0;
			vars.PtrToFirstStrat = new DeepPointer(baseAddr + 0xBE6800, 0);
			break;

		case 0xC43000:
			version = "HD-GOG";
			vars.IsOG = false;
			
			vars.AddrSaveSlot        = baseAddr + 0xBA6B78;
			vars.AddrIntrosTriggered = baseAddr + 0xBC59C8;
			vars.AddrCurTribe        = baseAddr + 0xBC5AD4;
			vars.AddrCurLevel        = baseAddr + 0xBC5AD8;
			vars.AddrCurMap          = baseAddr + 0xBC5ADC;
			vars.AddrCurType         = baseAddr + 0xBC5AE0;
			vars.PtrToFirstStrat = new DeepPointer(baseAddr + 0xBC5020, 0);
			break;

		default:
			vars.UnknownVersionErrorString =
				"★ AUTOSPLITTER ERROR:\n" +
				"★ UNKNOWN CROC 2 VERSION\n" +
				"★ firstModule.ModuleMemorySize: 0x" +
				firstModule.ModuleMemorySize.ToString("X");
			return;
	}

	// Set GameState constants
	foreach (dynamic mapping in vars.GameStateMappings)
	{
		int? gamestate = vars.IsOG ? mapping.OG : mapping.HD;
		((IDictionary<string, object>)vars)[mapping.Name] = gamestate;
	}

	// Set GameFrame related constants
	vars.GameTicksPerSecond = 30;
	vars.GameFramesPerTick = vars.IsOG ? 1 : 2;

	// Set constant for indexing into progress list
	vars.ProgressListOffset = vars.IsOG ? 0x2d0 : 0x30C;

	// Set constants for dante yellow crystal detection
	vars.OffsetOfStratPCField   = vars.IsOG ? 0x00C : 0x000;
	vars.OffsetOfPtrToNextStrat = vars.IsOG ? 0x000 : 0x008;

	// Initialize variable for speed display
	vars.curMS = 0;
	
	// Set flag for initialization of custom state variables (see comments there for info)
	vars.customStateVarsAreInitialized = false;
}

update {
	if (version == "")
	{
		print(vars.UnknownVersionErrorString);
		return false;
	}

	// ==== Race condition detection + correction ====
	//
	// This is done first thing in the cycle, to prevent corrupt map IDs from leaking in
	//
	// description of the issue we are solving:
	// https://discord.com/channels/313375426112389123/408694062862958592/880900162250211338
	
	// == Manually read the map ID again (currentPlusAlpha) ==
	// We will use it to verify LiveSplit's read (current)
	dynamic currentPlusAlphaCurWAD = vars.GenerateWAD(
		memory.ReadValue<int>((IntPtr)vars.AddrCurTribe),
		memory.ReadValue<int>((IntPtr)vars.AddrCurLevel),
		memory.ReadValue<int>((IntPtr)vars.AddrCurMap),
		memory.ReadValue<int>((IntPtr)vars.AddrCurType)
	);
	
	// == Race condition detection ==
	// current is a race condition read iff old != current != currentPlusAlpha, assuming:
	// 1. the game is able progress between current and currentPlusAlpha
	// 2. LiveSplit is polling fast enough that you can't legitimately traverse through 3 different maps lol
	//
	// Here is a diagram of all possible scenarios:
	//
	// o = old, c = current, a = currentPlusAlpha
	// ------------ time ----------->
	//
	// And for example let's say:
	// old map ID = 0, 0, 5, 0 (4 ints)
	// new map ID = 4, 1, 1, 0
	//
	// Haven't hit the new map yet. o == c == a == 0, 0, 5, 0 (the old map ID)
	//  o   c a
	// old map  |  new map
	//
	// currentPlusAlpha got a race condition read, so it is a mixture of the old and new ID,
	// for example like 0, 0, 1, 0. But current is still valid (0, 0, 5, 0), and that's all that matters
	//    o   c a
	// old map  |  new map
	//
	// currentPlusAlpha read the next map (4, 1, 1, 0). who cares.
	//     o   c a
	// old map  |  new map
	//
	// !!! current got a race condition read !!!
	// this is the only situation where o != c != a, so that's how we can tell
	//      o   c a
	// old map  |  new map
	//
	// This is a standard map change! o and c are squarely in the old and new maps
	//        o   c a
	// old map  |  new map
	//
	// This is not possible, because o is just c from last cycle,
	// and we will clean any race conditions out of c
	//          o   c a
	// old map  |  new map
	if (vars.HasCurWADChanged(old, current) &&
		currentPlusAlphaCurWAD.ID != vars.CurWAD(current).ID)
	{
		print("★★★★ RACE CONDITION DETECTED ★★★★\n\n  " +
			vars.CurWAD(old).ID       + " - old.CurWAD\n  " + 
			vars.CurWAD(current).ID   + " - current.CurWAD (INVALID!)\n  " + 
			currentPlusAlphaCurWAD.ID + " - currentPlusAlphaCurWAD\n\n" +
			"OVERWRITING current.CurWAD\n" +
			"WITH currentPlusAlphaCurWAD\n" +
			"★★★★★★★★★★★★★★★★★★★★★");
		
		// == Race condition correction ==
		//
		// Historically, up until now when the race condition occurred:
		// we split on the first map change (old map -> race condition),
		// then blocked the double split from the immediately following map change (race condition -> new map)
		//
		// So instead of overwriting current with old (thus delaying the map change / split until next cycle),
		// let's overwrite it with currentPlusAlpha (so we split right away like we historically have,
		// while still correcting the corrupt data!)
		current.CurTribe = currentPlusAlphaCurWAD.Tribe;
		current.CurLevel = currentPlusAlphaCurWAD.Level;
		current.CurMap   = currentPlusAlphaCurWAD.Map;
		current.CurType  = currentPlusAlphaCurWAD.Type;
	}
	// == misc notes ==
	//
	// I've assumed that the game slowly writes the 4 map ID ints one by one,
	// then LiveSplit suddenly comes in and reads memory while the game has its pants down.
	// BUT, it's possible it could be the other way around? as in: 
	// LiveSplit slowly reads the 4 addresses one by one, then the game suddenly writes memory in the middle of that.
	// If that's the case, the race condition could potentially be solved simply by
	// reading the map ID in LiveSplit as a single 4 int block...
	//
	// Also, it's possible that "race condition" isn't the right terminology for what's happening here,
	// but at this point we've been calling it that for years *shrug*
	//
	// An easy place to test is at the entrance of Masher;
	// Just put a rubber band on your controller to hold analog stick right + pause,
	// and you will go hub -> cutscene -> masher -> hub in a loop.
	// But still it will probably take ~5 minutes to get it even once...
	//
	// ==== (end race condition detection + correction) ====
	
	// Initialization of custom state variables
	//
	// Unfortunately this can't simply be initialized in `startup` or `init`,
	// because when livesplit detects the EU version, the old/current variables get wiped.
	// FIXME: ↑ give this another shot
	if (!vars.customStateVarsAreInitialized)
	{
		// Initialize PrevTribeSSX
		// Currently it's just used for detecting wrong warps
		old.PrevTribeSSX = vars.NULL_VAL;
		current.PrevTribeSSX = vars.NULL_VAL;
		
		// Initialize WADB4GH (WAD Before GOA or Hub)
		// WADB4GH is used for detecting re-entry for wrong warp, or if you GOA'd in the hub.
		old.WADB4GH = vars.GenerateWAD(
			vars.NULL_VAL, vars.NULL_VAL, vars.NULL_VAL, vars.NULL_VAL);
		current.WADB4GH = vars.GenerateWAD(
			vars.NULL_VAL, vars.NULL_VAL, vars.NULL_VAL, vars.NULL_VAL);
		
		vars.customStateVarsAreInitialized = true;
	}
	
	// OG only updates
	if (vars.IsOG)
	{
		// Update addrSaveSlot
		const int SaveSlotSize = 0x2000;
		vars.AddrSaveSlot = vars.AddrSaveSlots + (current.CurSaveSlotIdx * SaveSlotSize);
		
		// Update PrevTribeSSX
		const int offsetPrevTribeSSX = 0x2B4;
		var addrPrevTribeSSX = vars.AddrSaveSlot + offsetPrevTribeSSX;
		current.PrevTribeSSX = memory.ReadValue<int>((IntPtr)addrPrevTribeSSX);
	}
	
	// Update WADB4GH
	if (vars.HasCurWADChanged(old, current) &&
		(
			// now on GOA screen
			vars.IsThisMap(current, 0, 0, 2, 3) ||
			// or hub (but not if we were already on GOA screen)
			(vars.IsGobboHub(current) && !vars.IsThisMap(old, 0, 0, 2, 3)))
		)
	{
		current.WADB4GH = vars.GenerateWAD(
			old.CurTribe, old.CurLevel, old.CurMap, old.CurType);
	}
	
	// Speed display
	// FIXME: see if you can simplify this by using GameFrame
	// FIXME: are flickers due to race condition?
	// Maybe move this to a Cheat Engine GUI or a separate asl script or something?
	//      https://wiki.cheatengine.org/index.php?title=Tutorial:LuaFormGUI
	if (settings["SpeedDisplay"])
	{
		// Calculate number of in game frames since the last livesplit cycle
		// (there is probably some variable built into in livesplit we can replace oldMS/curMS with...)
		vars.oldMS = vars.curMS;
		vars.curMS = DateTime.Now.Ticks / TimeSpan.TicksPerMillisecond;
		vars.ingameframes = (vars.curMS - vars.oldMS)/1000.0 / (1.0/30.0);
		
		// (units per frame)
		// Only looks at Croc's distance on the XZ plane (ignores vertical movement)
		vars.upf2D = Math.Sqrt(
				Math.Pow(current.CrocX-old.CrocX, 2.0) +
				Math.Pow(current.CrocZ-old.CrocZ, 2.0));
		
		// Includes vertical movement (full 3D movement)
		vars.upf3D = Math.Sqrt(
				Math.Pow(current.CrocX-old.CrocX, 2.0) +
				Math.Pow(current.CrocZ-old.CrocZ, 2.0) +
				Math.Pow(current.CrocY-old.CrocY, 2.0));
		
		// We are oversampling (livesplit is ~60fps while the game is 30fps).
		// If we sample the game again before it is on the next frame, then croc's position will not have changed,
		// so we can toss out any results where upf3D == 0 (no movement).
		//
		// (an unfortunate side effect of this is that even if croc is legitimately not moving, the display will hold the last non-zero value...)
		//
		// Conversely, if it has been any more than the length of 1 game frame since the last livesplit cycle,
		// then we *could* have 2 or more frames of Croc movement in our result,
		// so we require it has been less than 1 in game frame since the last cycle
		if (vars.upf3D != 0 &&	vars.ingameframes < 1.0)
		{
			// print("units per frame 2D: " + vars.upf2D.ToString() +
			// 	"\nunits per frame 3D: " + vars.upf3D.ToString());
			vars.SetTextComponent("UPF (2D)", vars.upf2D.ToString("0.0000"), true);
			vars.SetTextComponent("UPF (3D)", vars.upf3D.ToString("0.0000"), true);
		}
	}	

	// Objective completion display
	if (settings["ObjectiveFlagsDisplay"])
	{
		// Initialize with arbitrary value
		if (!((IDictionary<string, object>)old).ContainsKey("ObjectiveFlagsText"))
			old.ObjectiveFlagsText = "X";

		// Update objective flags text, if progress list exists
		if (((IDictionary<string, object>)old).ContainsKey("ProgressList"))
		{
			int i = current.CurTribe * 40 + current.CurLevel * 4 + current.CurType;
			int ObjectiveFlags = current.ProgressList[i];
			current.ObjectiveFlagsText = "(+" + i.ToString("X") + ") " +
				Convert.ToString(ObjectiveFlags, 2);
		}
		else
			current.ObjectiveFlagsText = "-";

		// Only update livesplit element if the text has changed
		if (current.ObjectiveFlagsText != old.ObjectiveFlagsText)
		{
			vars.SetTextComponent("Objective Flags", current.ObjectiveFlagsText, true);
		}
	}
	
	// Debug output
	if (settings["DebugOutput"])
	{
		string debugText = "";

		// CurWAD changes
		if (settings["DO_MapChanges"] &&
			vars.HasCurWADChanged(old, current))
		{
			debugText +=
				"\n┃CurWAD:  " + vars.CurWAD(old).ID + " →" +
				"\n┃         " + vars.CurWAD(current).ID + 
				" (" + currentPlusAlphaCurWAD.ID + ")";
		}

		// NewWAD changes
		if (settings["DO_MapChanges"] && !vars.IsOG &&
			vars.NewWAD(old).ID != vars.NewWAD(current).ID)
		{
			debugText +=
				"\n┃NewWAD:  " + vars.NewWAD(old).ID + " →" +
				"\n┃         " + vars.NewWAD(current).ID;
		}

		// WADB4GH changes
		if (settings["DO_WADB4GH"] &&
			old.WADB4GH.ID != current.WADB4GH.ID)
		{
			debugText +=
				"\n┃WADB4GH: " + old.WADB4GH.ID + " →" +
				"\n┃         " + current.WADB4GH.ID;
		}
		
		// PrevTribeSSX changes
		if (settings["DO_PrevTribeSSX"] && vars.IsOG &&
			old.PrevTribeSSX != current.PrevTribeSSX)
		{
			debugText += "\n┃PrevTribeSSX: " + old.PrevTribeSSX.ToString() +
				" → " + current.PrevTribeSSX.ToString();
		}
		
		// NewGameState changes
		if (settings["DO_NewGameState"] &&
			old.NewGameState != current.NewGameState)
		{
			debugText +=
				"\n┃NewGameState: " + vars.GetGameStateSymbol(old.NewGameState, vars.IsOG) + 
				" (" + old.NewGameState.ToString() + ") →" +
				"\n┃              " + vars.GetGameStateSymbol(current.NewGameState, vars.IsOG) + 
				" (" + current.NewGameState.ToString() + ")";
		}
		
		// GameState changes
		if (settings["DO_GameState"] &&
			old.GameState != current.GameState)
		{
			debugText +=
				"\n┃GameState: " + vars.GetGameStateSymbol(old.GameState, vars.IsOG) + 
				" (" + old.GameState.ToString() + ") →" +
				"\n┃           " + vars.GetGameStateSymbol(current.GameState, vars.IsOG) + 
				" (" + current.GameState.ToString() + ")";
		}
		
		// IsNewGameStateValid changes
		// FIXME: enable this for HD, if you can find it. update the settings text too.
		if (settings["DO_IsNewGameStateValid"] && vars.IsOG &&
			old.IsNewGameStateValid != current.IsNewGameStateValid)
		{
			debugText += "\n┃IsNewGameStateValid: " + old.IsNewGameStateValid.ToString() +
				" → " + current.IsNewGameStateValid.ToString();
		}

		// GameOver changes
		if (settings["DO_GameOver"] &&
			old.GameOver != current.GameOver)
		{
			debugText += "\n┃GameOver: " + old.GameOver.ToString() +
				" → " + current.GameOver.ToString();
		}
		
		// DebugMode changes
		if (settings["DO_DebugMode"] &&
			old.DebugMode != current.DebugMode)
		{
			debugText += "\n┃DebugMode: " + old.DebugMode.ToString() +
				" → " + current.DebugMode.ToString();
		}
		
		// AllowReturnToHub changes
		if (settings["DO_AllowReturnToHub"] && vars.IsOG &&
			old.AllowReturnToHub != current.AllowReturnToHub)
		{
			debugText += "\n┃AllowReturnToHub: " + old.AllowReturnToHub.ToString() +
				" → " + current.AllowReturnToHub.ToString();
		}
		
		// IsMapLoaded changes
		if (settings["DO_IsMapLoaded"] && vars.IsOG &&
			old.IsMapLoaded != current.IsMapLoaded)
		{
			debugText += "\n┃IsMapLoaded: " + old.IsMapLoaded.ToString() +
				" → " + current.IsMapLoaded.ToString();
		}
		
		// CurrentMap changes
		if (settings["DO_CurrentMap"] && !vars.IsOG &&
			old.CurrentMap != current.CurrentMap)
		{
			debugText += "\n┃CurrentMap: " + old.CurrentMap.ToString("X") +
				" → " + current.CurrentMap.ToString("X");
		}
		
		// Print output
		if (debugText != "")
		{
			// Timer details
			if (settings["DO_TimerDetails"])
			{
				var RTA = timer.CurrentTime.RealTime;
				if (RTA == TimeSpan.Zero)
				{
					debugText = "\n┃     [ TIMER IS RESET ]" + debugText;
				}
				else
				{
					// NOTE: `Update` block runs before `gameTime` block.
					//       So if we simply grab timer.CurrentTime.GameTime here,
					//       we will get the outdated value from the last livesplit cycle.
					var IGT = vars.getGameTime(current.GameFrame, vars.StartFrame);
					var diff = RTA - IGT;

					debugText =
						"\n┃RTA: " + string.Format("{0:h\\:mm\\:ss\\.fff}", RTA) +
						 " ┃Loads: "  + string.Format("{0:h\\:mm\\:ss\\.fff}", diff) +
						"\n┃IGT: " + string.Format("{0:h\\:mm\\:ss\\.fff}", IGT) +
						 " ┃GameFrame: " + (current.GameFrame - vars.StartFrame).ToString("N0") +
						debugText;
				}
			}

			string TimerWarning = (vars.IsOG && vars.USE_OLD_LRT_FOR_OG) ?
				" (using old LRT instead of IGT)" : "";

			string HorizontalBar = vars.HasCurWADChanged(old, current) ?
				"━━━━━━━━━━━━━━━━━━━━━━━━━━━" : "";

			print("┏━ " + version.ToString() + TimerWarning +
					debugText +
				"\n┗━" + HorizontalBar);
		}
	}
	
	return true;
}

start {
	// Reset progress list
	((IDictionary<string, object>)current).Remove("ProgressList");

	// Do not start timer if any boss warp has already been used
	if (settings["RequireUnusedBossWarps"] &&
		memory.ReadValue<int>((IntPtr)vars.AddrIntrosTriggered) != 0)
	{
		// FIXME: add some sort of alert here, so ppl know why the timer isn't starting?
		return false;
	}

	// Start on new game
	if (settings["SaveSlotStart"])
	{
		if (vars.IsOG)
		{
			// When GameState is in transition from new game save slot screen -> in-game
			if (current.GameState == vars.GS_CHOOSENEW &&
				current.IsNewGameStateValid != 0 &&
				current.NewGameState == vars.GS_GAME)
			{
				return true;
			}
		}
		else
		{
			// GS_CHOOSENEW doesn't exist in HD
			// (because the new game / load game screens were merged with the main menu)
			// So instead, we can check if the new game cutscene is being loaded
			if (current.GameState == vars.GS_TITLE &&
				// current.IsNewGameStateValid != 0 &&
				current.NewGameState == vars.GS_GAME &&
				vars.NewWAD(current).ID == "t1i1m002")
			{
				return true;
			}

			// Have yet to find the HD address for IsNewGameStateValid. Would be nice to include it in the logic here to be safe (because, yeah, sometimes NewGameState gets stuck on invalid values while on the main menu). However, we seem fine without it.
		}
	}

	// The following start condition checks assume the game is running
	// and the current map is an ingame tribe and not a cutscene
	if (current.GameState != vars.GS_GAME ||
		current.CurTribe < 1 || current.CurTribe > 5 || current.CurType == 3)
	{
		return false;
	}
	
	// Start on any input
	if (settings["InputStart"] &&
		current.Inputs != old.Inputs)
	{
		return true;
	}

	// IL start
	if (settings["ILstart"] && 
		vars.HasCurWADChanged(old, current) &&
		// Current map is a non-village map of Dante's World
		// or a non-village level of the Gobbo tribes
		(current.CurTribe == 5 ?
			current.CurMap > 1 :
			(current.CurType != 0 || current.CurLevel > 1)) &&
		// Individual settings for the final boss stretch
		(!vars.IsThisMap(current, 4, 1, 1, 1) || settings["ILstart_Plane"]) &&
		(!vars.IsThisMap(current, 4, 5, 1, 0) || settings["ILstart_Dungeon"]) &&
		(!vars.IsThisMap(current, 4, 6, 1, 0) || settings["ILstart_Goo"]))
	{
		return true;
	}
	
	// OTS start (on hub entry)
	if (settings["OTSstart"] &&
		// entering hub
		// (no secret village for now; its OTS isn't set up yet)
		!vars.IsGobboHub(old) && vars.IsGobboHub(current) &&
		// disallow starting on cheat menu warp
		// (technically a valid SMP->__ segment start, but more intrusive than useful)
		!current.DebugMode &&
		// disallow starting after the opening cutscene when you start a new game
		!vars.IsThisMap(old, 1, 1, 2, 3) &&
		// disallow starting after loading a save
		!vars.IsThisMap(old, 0, 0, 4, 3) && // OG (save slot screen)
		!vars.IsThisMap(old, 0, 0, 0, 3) && // HD (main menu)
		// disallow starting after GOA in gobbo hub or secret hub (invalid spawn)
		!(
			// was on GOA screen
			vars.IsThisMap(old, 0, 0, 2, 3) &&
			// map before GOA is equal to current map (which is already constrained to hub)
			current.WADB4GH.ID == vars.CurWAD(current).ID
		) &&
		// disallow starting on doing a wrong warp (invalid spawn)
		!(vars.IsOG && vars.IsWrongWarp(old, current)))
	{
		return true;
	}
	
	// OTS start (on SMP entry)
	if (settings["OTSstart_SMP"] &&
		vars.HasCurWADChanged(old, current) && vars.IsShopMap(current))
	{
		return true;
	}

	// IW start
	if (settings["IWstart"] &&
		// advancing to a later village
		old.CurTribe < current.CurTribe &&
		// was in one of these places
		(
			// SMP
			vars.IsShopMap(old) ||
			// anywhere, as long as the cheat menu was used
			old.DebugMode
		) &&
		// now in one of these places
		(
			// hub of cossack, caveman, or inca
			(vars.IsGobboHub(current) && current.CurTribe != 1) ||
			// hub of secret sailor
			vars.IsThisMap(current, 5, 2, 1, 0)
		))
	{
		return true;
	}
}

onStart
{
	vars.StartFrame = current.GameFrame;
}

split {
	// Split on literally any map change
	if (settings["SplitOnMapChange_literal"] &&
		vars.HasCurWADChanged(old, current))
	{
		return true;
	}
	
	// Cancel if GameState is not GS_GAME or
	// current tribe is not an ingame tribe
	if (current.GameState != vars.GS_GAME ||
		current.CurTribe < 1 || current.CurTribe > 5)
	{
		((IDictionary<string, object>)current).Remove("ProgressList");
		return false;
	}

	// Prevent IL/OTS end from being skipped when exiting via GOA
	// (is "old progress list" not available during this map change? which is why this must go up here?)
	if (settings["SplitOnMapChange"] &&
		vars.HasCurWADChanged(old, current) &&
		// was on GOA screen
		vars.IsThisMap(old, 0, 0, 2, 3) &&
		// disallow split after GOAing in gobbo hub or secret hub (invalid spawn)
		!(
			(
				vars.IsGobboHub(current) ||
				(current.CurTribe == 5 &&
				current.CurLevel >= 2 && current.CurLevel <= 4 &&
				current.CurMap == 1 &&
				current.CurType == 0)
			) &&
			// map before GOA is equal to current map (hub)
			current.WADB4GH.ID == vars.CurWAD(current).ID
		))
	{
		return true;
	}
	
	// Prevent IL/OTS end from being skipped when exiting credits screen (ex: into Inca hub after beating Dante)
	// (the "old progress list" is not available when this map change happens)
	if (settings["SplitOnMapChange"] &&
		vars.HasCurWADChanged(old, current) &&
		// we came from the credits screen
		vars.IsThisMap(old, 0, 0, 5, 0))
	{
		return true;
	}
	
	// Read progress list
	const int ProgressListSize = 0xf0;
	vars.AddrProgressList = vars.AddrSaveSlot + vars.ProgressListOffset;
	current.ProgressList = memory.ReadBytes((IntPtr)vars.AddrProgressList, ProgressListSize);

	// Cancel if old progress list is not available
	if (!((IDictionary<string, object>)old).ContainsKey("ProgressList")) return false;

	// IL/OTS end
	if (settings["SplitOnMapChange"] &&
		vars.HasCurWADChanged(old, current) &&
		// disallow a split coming out of the main menu
		!vars.IsThisMap(old, 0, 0, 0, 3) &&
		// disallow the split after the opening cutscene when you start a new game
		!vars.IsThisMap(old, 1, 1, 2, 3) &&
		// disallow the split between dante and ending cutscene
		!(vars.IsThisMap(old, 4, 2, 1, 1) && vars.IsThisMap(current, 4, 2, 1, 3)) &&
		// disallow when changing maps within soveena, flytrap, and masher
		!(
			(current.CurTribe == 1 || current.CurTribe == 3) &&
			(current.CurLevel == 1 || current.CurLevel == 2) &&
			old.CurMap == 1 && current.CurMap == 2 &&
			current.CurType == 1
		) &&
		// disallow when re-entering for wrong warp
		// (not relevant for HD, cos you can only WW in OG (afaik...))
		!(vars.IsOG &&(
			// General case
			(
				vars.IsGobboHub(old) && !vars.IsGobboHub(current) &&
				old.WADB4GH.Tribe == current.CurTribe &&
				old.WADB4GH.Level == current.CurLevel &&
					// (allow the map to be different, so this works for levels like flytrap)
				old.WADB4GH.Type == current.CurType &&
				current.AllowReturnToHub == 1
			) ||
			// Masher (the only wrong warpable level with a cutscene)
			(
				// entered caveman hub from masher
				current.WADB4GH.Tribe == 3 &&
				current.WADB4GH.Level == 2 &&
					// (allow the map to be different, so this works for overworld or boss room)
				current.WADB4GH.Type == 1 &&
				// entering masher from caveman hub
				(
					// caveman hub -> masher cutscene
					(vars.IsThisMap(old, 3, 1, 1, 0) &&
					vars.IsThisMap(current, 3, 1, 1, 3)) ||
					// (caveman hub -> ) masher cutscene -> masher overworld
					(vars.IsThisMap(old, 3, 1, 1, 3) &&
					vars.IsThisMap(current, 3, 2, 1, 1))
				) &&
				// masher objective is complete
				current.ProgressList[129] % 2 == 1
			)
		)) &&
		// disallow when doing a wrong warp (invalid spawn)
		!(vars.IsOG && vars.IsWrongWarp(old, current)))
	{		
		return true;
	}

	// IW end
	// note that this is a suboption of objective style splits
	// (because it is redundant to use it with IL style splits)
	if (settings["SplitOnSMPEntry"] &&
		// was in hub, now in SMP
		vars.IsGobboHub(old) && vars.IsShopMap(current) &&
		// restrict to sailor through caveman
		// (inca ends on yellow dante crystal; secret ends on final egg)
		current.CurTribe >= 1 && current.CurTribe <= 3)
	{
		return true;
	}

	// Babies subsplits
	if (settings["BabiesSubsplits"] &&
		vars.IsThisMap(current, 4, 2, 1, 0) &&
		old.ExtraCount != current.ExtraCount &&
		settings["BabiesSubsplits_" + current.ExtraCount.ToString()])
	{
		return true;
	}

	// Split on every door inside a level (useful for IL runs)
	if (settings["SplitOnDoor"] && (
		// General case
		(old.GameOver == vars.GO_DOOR && current.GameOver == vars.GO_NORMAL) || (
		// Case for levels with multiple maps (ex: soveena, masher, etc)
		old.CurTribe == current.CurTribe &&
		old.CurLevel == current.CurLevel &&
		old.CurMap   != current.CurMap   &&
		old.CurType  == current.CurType)))
	{
		return true;
	}
	
	// Split on collecting a gem (useful for IL runs)
	if (settings["SplitOnGem"] &&
		current.GemCounter == old.GemCounter+1)
	{
		return true;
	}

	// "Dante's Final Fight": Split when all crystals are placed
	if (vars.IsThisMap(current, 4, 2, 1, 1))
	{
		if (vars.AllDFCrystalsJustPlaced(memory, vars))
		{
			return true;
		}
	}
	
	// Split on final egg (for 100% / Max%)
	if (vars.IsThisMap(current, 5, 4, 1, 0))
	{
		const int SecretCavemanIdx = (5 * 40) + (4 * 4) + 0;
		int oldFlags = old.ProgressList[SecretCavemanIdx];
		int newFlags = current.ProgressList[SecretCavemanIdx];
		
		const int CrystalFlags = 0x1f;
		if ((oldFlags & ~CrystalFlags) != (newFlags & ~CrystalFlags))
		{
			return true;
		}
	}
	
	// Objective style splits
	if (settings["SplitOnObjectiveCompletion"] &&
		// Disable for "Dante's Final Fight"
		// (because we split on yellow crystal placement instead)
		!vars.IsThisMap(current, 4, 2, 1, 1))
	{
		for (int tribe = 1; tribe <= 5; ++tribe)
		for (int level = 1; level <= 7; ++level)
		for (int type  = 0; type  <= 3; ++type)
		{
			// Index into progress list
			int i = tribe * 40 + level * 4 + type;

			// Skip unchanged entries
			int oldFlags = old.ProgressList[i], newFlags = current.ProgressList[i];
			if (oldFlags == newFlags) continue;
			
			// Dante's World (Secret Village)
			if (tribe == 5)
			{
				const int CrystalFlags = 0x1f;
				
				// Split on both gems and eggs
				if (settings["SplitOnDanteCrystals"])
				{
					return true;
				}
				// Or only split on eggs
				else if ((oldFlags & ~CrystalFlags) != (newFlags & ~CrystalFlags))
				{
					return true;
				}
			}

			// Split on any progress change for certain levels
			else if (
				// Boss level or secret level (as in Jigsaw)
				type != 0 ||
				// "Bride of the Dungeon of Defright" or "Goo Man Chu's Tower"
				(tribe == 4 && (level == 5 || level == 6)))
			{
				return true;
			}
			
			// Other levels
			else
			{
				// Check for main objective and possibly Golden Gobbo
				int checkFlags = settings["SplitOnGoldenGobbo"] ? 5 : 1;
				int currentFlags = newFlags & checkFlags;
				// Split if all flags are set now and were not set previously
				if (currentFlags == checkFlags &&
					currentFlags != (oldFlags & checkFlags))
				{
					return true;
				}
			}
		}
	}
}

isLoading {
	return (vars.IsOG && vars.USE_OLD_LRT_FOR_OG) ? (
		// Old load removal code
		current.GameState == vars.GS_GAME && (
		current.GameOver == vars.GO_DOOR || current.GameOver == vars.GO_NEWLEVEL ||
		!current.IsMapLoaded)
	) : true;
}

gameTime
{
	return (vars.IsOG && vars.USE_OLD_LRT_FOR_OG) ? null :
		vars.getGameTime(current.GameFrame, vars.StartFrame);

	// FIXME: known issues with new load removal (getGameTime)
	// - During a run, if you close and re-open croc 2 (for example if it crashed), GameFrame resets to 0, messing up your IGT. As a potential fix, on game exit you could set `vars.StartFrame -= current.GameFrame`, so when the game boots up again the timer will pick up where you left off. Crashes do happen occasionally, so this is important to consider.
	// - If livesplit re-loads the autosplitter while the timer is running, vars.StartFrame gets wiped (it is set on timer start), and thus trying to access vars.StartFrame gives an error, and you have to reset the timer. I don't think this will come up during a run, because you generally won't be editing / re-loading the autosplitter during a run. But it is annoying when developing the autosplitter (cos every time you save the asl file, the timer crashes and must be reset lol)
	// - On OG, if the game window is inactive (ex if you alt tab away, or if you are using DXWnd and focus another window) then GameFrame freezes and thus the timer stops. GameFrame also freezes on HD while you drag the window around
	// - When you pause the timer in livesplit, the timer greys out, but IGT keeps running
}