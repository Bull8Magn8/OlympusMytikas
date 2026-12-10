-- ===========================================================================
-- Olympus Mytikas 2.0 - Shell.lua
-- The one window. Header, three tabs with the ink underline, the textured
-- KoS pill, and the page container. Pages register themselves and are built
-- lazily on first view, exactly like the approved mockup.
-- ===========================================================================

local ADDON, OM = ...
local shell, content, active
local tabButtons, pages = {}, {}

-- ---------------------------------------------------------------- tabs
-- Order, left to right: Start here, Recruit, Kill on Sight - and the KoS
-- pill sits at the end of the bar as a button, not a fourth tab.
-- Fixed slots so the third tab can never run into the KoS pill:
--   Start here 24-134 · Recruit 150-240 · Kill on Sight 256-386 · pill 406-536
local TABS = {
	{ key = "guide",   label = "Start here",     x = 24,  w = 110 },
	{ key = "recruit", label = "Recruit",        x = 150, w = 90 },
	{ key = "kos",     label = "Kill on Sight",  x = 256, w = 130 },
}

local function KosEnabled()
	return OlympusMytikasDB ~= nil and OlympusMytikasDB.kosEnabled ~= false
end

local function SetKosEnabled(on)
	on = on and true or false
	OlympusMytikasDB = OlympusMytikasDB or {}
	OlympusMytikasDB.kosEnabled = on
	-- let the engine release its pins and stop its timers too
	if type(OM.SetEnabled) == "function" then pcall(OM.SetEnabled, on) end
	if shell and shell.kosPill then
		shell.kosPill:SetText(on and "KoS ON" or "KoS OFF")
		shell.kosPill:SetStyle(on and "pill-on" or "pill-off")
	end
	if shell and shell.tabButtons and shell.tabButtons.kos then
		if on then shell.tabButtons.kos:Show() else shell.tabButtons.kos:Hide() end
	end
	if not on and active == "kos" then OM.Show("recruit") end
	OM.Say("Kill on Sight is now " .. (on and "ON" or "OFF") .. ".")
end
OM.SetKosEnabled = SetKosEnabled

local function BuildShell()
	if shell then return shell end
	local okS, errS = pcall(function()
		local f = OM.Window("OlympusMytikasFrame", 560, 920, "DIALOG")
		OM.Header(f, "Olympus Mytikas", "GUILD OPERATIONS", OM.LOGO_ART)

	-- the tab bar: text tabs + the textured KoS pill, exactly like the mockup
	local bar = CreateFrame("Frame", nil, f)
	bar:SetSize(560, 34)
	bar:SetPoint("TOPLEFT", f, "TOPLEFT", 0, -92)

	f.tabButtons = {}
	tabButtons = f.tabButtons
	for i = 1, #TABS do
		local t = TABS[i]
		local b = OM.Button(bar, t.label, t.w, 24, "tab")
		b:SetPoint("TOPLEFT", bar, "TOPLEFT", t.x, -4)
		b.tabLine = b:CreateTexture(nil, "OVERLAY", nil, 2)
		b.tabLine:SetColorTexture(OM.INK[1], OM.INK[2], OM.INK[3])
		b.tabLine:SetHeight(3)
		b.tabLine:SetPoint("BOTTOMLEFT", b, "BOTTOMLEFT", 0, 1)
		b.tabLine:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", 0, 1)
		b.tabLine:Hide()
		b:SetScript("OnClick", function() OM.Show(t.key) end)
		OM.Tip(b, t.label, t.key == "guide" and "How the guild works, in plain words."
			or t.key == "recruit" and "Choose an ad and post it to /1 General and /2 Trade."
			or "Enemies who killed guild members, and the bounties on them.")
		tabButtons[t.key] = b
	end

	local pill = OM.Button(bar, KosEnabled() and "KoS ON" or "KoS OFF", 130, 28,
		KosEnabled() and "pill-on" or "pill-off")
	pill:SetPoint("TOPRIGHT", bar, "TOPRIGHT", -24, -3)
	pill:SetScript("OnClick", function() SetKosEnabled(not KosEnabled()) end)
	OM.Tip(pill, "Kill on Sight: " .. (KosEnabled() and "ON" or "OFF"),
		"Click to turn it " .. (KosEnabled() and "off" or "on") .. ".",
		"Off = no kill notices, no board sync, no badges or pins. Recruit keeps working.")
	f.kosPill = pill

	-- the page container
	content = CreateFrame("Frame", nil, f)
	content:SetSize(560, 770)
	content:SetPoint("TOPLEFT", f, "TOPLEFT", 0, -135)
	f.content = content

	shell = f
	end)
	if not okS then
		OM.Say("|cffff3333window error: " .. tostring(errS) .. "|r")
		return nil
	end
	if not shell then return shell end
	-- one-time diagnostic: which font face actually loaded on this client
	if not shell.fontSaid then
		shell.fontSaid = true
		OM.Say("font: " .. tostring(OM.fontUsed or "unknown"))
	end
	return shell
end

-- ---------------------------------------------------------------- pages
-- A page registers a builder; the builder fills the page frame once and the
-- frame is shown/hidden from then on.
function OM.RegisterPage(key, builder)
	local old = pages[key]
	if old and old.frame then
		-- a ported page replaces a placeholder that was already built: hide
		-- and release the stale frame so it can never show through
		old.frame:Hide()
		old.frame:SetParent(nil)
		pages[key].frame = nil
	end
	pages[key] = { build = builder }
end

function OM.Show(key)
	if key ~= "guide" and key ~= "recruit" and key ~= "kos" then
		key = "guide"
	end
	if key == "kos" and not KosEnabled() then key = "recruit" end
	BuildShell()
	local p = pages[key]
	if not p then return shell end
	if p.frame and p.builtFor ~= p.build then
		-- the registered builder changed (a page was ported): rebuild
		p.frame:Hide()
		p.frame:SetParent(nil)
		p.frame = nil
	end
	if not p.frame then
		local pf = CreateFrame("Frame", nil, content)
		pf:SetAllPoints(content)
		p.builtFor = p.build
		local ok, err = pcall(p.build, pf)
		if not ok then
			-- the half-built page is wiped; the error goes ON the page so a
			-- screenshot alone is a diagnosis - no chat-pasting needed
			pf:Hide()
			pf:SetParent(nil)
			local ef = CreateFrame("Frame", nil, content)
			ef:SetAllPoints(content)
			local cardOk = pcall(function()
				local head = OM.Label(ef, 16, key .. " failed to build", 0.72, 0.10, 0.10)
				head:SetPoint("TOPLEFT", ef, "TOPLEFT", 24, -24)
				local body = OM.Label(ef, 11, tostring(err), 0.72, 0.10, 0.10, "LEFT")
				body:SetPoint("TOPLEFT", ef, "TOPLEFT", 24, -56)
				body:SetPoint("TOPRIGHT", ef, "TOPRIGHT", -24, -56)
				body:SetJustifyH("LEFT")
				body:SetWordWrap(true)
			end)
			OM.Say("|cffff3333" .. key .. " page error: " .. tostring(err) .. "|r")
			if cardOk then p.frame = ef end
		else
			-- THE critical line: a successful build must store its frame, or
			-- the show loop finds nothing and the hide loop blanks the tab
			p.frame = pf
		end
	end
	for k, pg in pairs(pages) do
		if pg.frame then
			if k == key then pg.frame:Show() else pg.frame:Hide() end
		end
	end
	-- belt and braces: hide EVERY child of the content area, so a half-built
	-- page (a build that errored part-way) can never stay visible behind the
	-- page the player switched to
	for _, child in ipairs({ content:GetChildren() }) do
		if child ~= pages[key].frame and child.Hide then child:Hide() end
	end
	if tabButtons.guide then
		if key == "guide" then tabButtons.guide.tabLine:Show() else tabButtons.guide.tabLine:Hide() end
		if key == "recruit" then tabButtons.recruit.tabLine:Show() else tabButtons.recruit.tabLine:Hide() end
		if key == "kos" then tabButtons.kos.tabLine:Show() else tabButtons.kos.tabLine:Hide() end
	end
	active = key
	if OlympusMytikasDB == nil then OlympusMytikasDB = {} end
	OlympusMytikasDB.lastTab = key
	shell:Show()
	return shell
end
OM.Show = OM.Show

-- ---------------------------------------------------------------- guide page
-- A real guide: every tab, every button, one short line each, plain words.
-- Written for people who do not like reading.
OM.RegisterPage("guide", function(p)
	local ink, sub = OM.INK, OM.SUB

	local title = OM.Label(p, 16, "Start here - what every button does", ink[1], ink[2], ink[3], "LEFT", nil, true)
	title:SetPoint("TOPLEFT", p, "TOPLEFT", 24, -30)

	-- live numbers + the money rules, so nobody has to ask
	local dataCard = OM.Card(p, 24, -48, -24, -(48 + 52))
	local dataLine = OM.Label(dataCard, 12, "", ink[1], ink[2], ink[3])
	dataLine:SetPoint("TOPLEFT", dataCard, "TOPLEFT", 16, -8)
	local dataNote = OM.Label(dataCard, 9, "", sub[1], sub[2], sub[3])
	dataNote:SetPoint("TOPLEFT", dataCard, "TOPLEFT", 16, -30)
	dataNote:SetWidth(470)
	local function UpdateData()
		local total, live, perm = 0, 0, 0
		local db = rawget(_G, "KillOnSightDB")
		local scopes = type(db) == "table" and db.scopes or nil
		if type(scopes) == "table" then
			for _, sc in pairs(scopes) do
				local entries = type(sc) == "table" and sc.entries or nil
				if type(entries) == "table" then
					for _, e in pairs(entries) do
						if type(e) == "table" then
							total = total + 1
							local f = tonumber(e.funded) or 0
							if f > 0 and not e.paid and not e.refunded and not e.refundDue then
								live = live + 1
							end
							if e.kos then perm = perm + 1 end
						end
					end
				end
			end
		end
		dataLine:SetText(string.format(
			"Your board right now: %d tracked killers - %d live bounties - %d permanent KoS",
			total, live, perm))
		dataNote:SetText("A 1g bounty goes LIVE the moment you ask. On a kill the bank keeps 30%, the hunter's 70% joins the pool, and the top hunter wins it at month end.")
	end
	local okData = pcall(UpdateData)
	p:SetScript("OnShow", function()
		pcall(UpdateData)
	end)

	-- one numbered card per section; every line = one button, name first
	local function Section(top, num, heading, lines)
		local rh = 26 + #lines * 16 + 8
		local card = OM.Card(p, 24, -top, -24, -(top + rh))
		local sq = card:CreateTexture(nil, "BACKGROUND", nil, 2)
		sq:SetColorTexture(ink[1], ink[2], ink[3])
		sq:SetPoint("TOPLEFT", card, "TOPLEFT", 10, -10)
		sq:SetPoint("BOTTOMRIGHT", card, "TOPLEFT", 42, -(rh - 10))
		local numL = OM.Label(card, 14, tostring(num), 0.98, 0.98, 0.99, "CENTER")
		numL:SetPoint("TOPLEFT", card, "TOPLEFT", 10, -10)
		numL:SetPoint("BOTTOMRIGHT", card, "TOPLEFT", 42, -(rh - 10))
		local h = OM.Label(card, 12, heading, ink[1], ink[2], ink[3], "LEFT", nil, true)
		h:SetPoint("TOPLEFT", card, "TOPLEFT", 54, -8)
		local y = 26
		for i = 1, #lines do
			local L = OM.Label(card, 10, lines[i], ink[1], ink[2], ink[3], "LEFT", nil, false)
			L:SetPoint("TOPLEFT", card, "TOPLEFT", 54, -y)
			y = y + 16
		end
		return rh
	end

	local y = 108
	y = y + Section(y, 1, "RECRUIT - the ads", {
		"Today's ad - click the card to flip through the ads",
		"Post this ad - sends it to /1 General and /2 Trade",
		"Post a random ad - picks a different one and posts it",
		"Raid ad ON/OFF - the serious raid ad has its own switch",
		"Your own ad - type it, press Add ad; Del removes the one shown",
		"Nothing posts by itself - only a click by you posts",
	}) + 8
	y = y + Section(y, 2, "THE BOARD - kill on sight", {
		"Left-click a name - select him; his info shows underneath",
		"Right-click a name - a 1g bounty goes LIVE at once",
		"Shift + right-click - put him on the Permanent list instead",
		"< and > - page through the names",
		"LAST KNOWN LOCATION - where he was last seen; pins fade in 30 min",
		"Ask layer invite - whispers the requester to invite you over",
	}) + 8
	y = y + Section(y, 3, "THE OTHER TABS", {
		"Hunter Board - this month's prize pool and the top hunters",
		"Ledger - who owes the bank; paid-up rows stay listed",
		"Permanent KoS - standing kill orders; type a name, Add name",
		"Post list to guild - posts the whole permanent list at once",
	}) + 8
	y = y + Section(y, 4, "THE BOTTOM BUTTONS - what they do", {
		"Put up 1g - the selected enemy gets a live bounty",
		"Announce - posts him to guild chat: level, layer, place",
		"Mark paid - the requester handed the gold; GM or Valar clears it",
		"Start refund - 7 days unclaimed and the 1g goes back",
		"Post owed - shows the officers exactly who owes",
		"Sync - pulls every guildmate's board into one list",
		"Delete - gone for everyone; GM or Valar only, never undo",
	}) + 8
	y = y + Section(y, 5, "SMALL PRINT", {
		"Commands: /kos opens the board · /om recruitment · /kos owed who owes",
		"Minimap badge: left click opens · right click posts an ad · drag moves it",
		"The KoS ON pill top-right turns the whole kill-on-sight half off",
		"Rank dragons: gold Eru Iluvatar, silver Valar, bronze Maiar, red Eonwe",
		"Chode wears none. Chat, nameplates, portraits - /mytikas dragons on|off",
	})
end)

-- ---------------------------------------------------------------- minimap
-- The guild's badge around (or outside) the minimap: left click opens the
-- window, drag moves it anywhere - rim, inside or well past the minimap -
-- the angle AND radius are saved per account.
local minimapBtn
local function UpdateMapPosition(btn)
	local db = OlympusMytikasDB or {}
	local angle = db.minimapAngle or 200
	local radius = db.minimapRadius or 78
	if radius < 0 then radius = 0 elseif radius > 700 then radius = 700 end
	local x = math.cos(math.rad(angle)) * radius
	local y = math.sin(math.rad(angle)) * radius
	btn:SetPoint("CENTER", Minimap, "CENTER", x, y)
end
local function BuildMinimap()
	if minimapBtn or type(Minimap) ~= "table" then return minimapBtn end
	local b = CreateFrame("Button", "OlympusMytikasMinimap", Minimap)
	-- click area: a 31x31 button (OneForAll collects 18-48px square buttons)
	b:SetSize(31, 31)
	b:SetFrameStrata("MEDIUM")
	b:SetFrameLevel(8)
	-- the emblem lives on a bigger transparent frame child so the gold ring
	-- overhangs the button like every other minimap button's does. The art is
	-- drawn by us end to end (gold ring + ink roundel + mountain) - no
	-- tracking-border texture and no SetNormalTexture, which is where the
	-- square face behind the mark came from.
	local art = CreateFrame("Frame", nil, b)
	art:SetSize(34, 34)
	art:SetPoint("CENTER", b, "CENTER", 0, 0)
	if b.GetFrameLevel then art:SetFrameLevel(b:GetFrameLevel() + 1) end
	local artTex = art:CreateTexture(nil, "ARTWORK")
	artTex:SetAllPoints(art)
	artTex:SetTexture("Interface\\AddOns\\OlympusMytikas\\Media\\minimap-art")
	b.artFrame = art
	b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	b:RegisterForDrag("LeftButton")
	UpdateMapPosition(b)
	b:SetScript("OnClick", function(self, button)
		if button == "RightButton" and OM.PostRandomAd then
			OM.PostRandomAd()
		else
			OM.Show(OlympusMytikasDB and OlympusMytikasDB.lastTab or "guide")
		end
	end)
	OM.Tip(b, "Olympus Mytikas",
		"Left click: the window. Right click: post a random ad.",
		"Drag: move me anywhere - on the minimap or out past it.")
	b:SetScript("OnDragStart", function(self)
		self:SetScript("OnUpdate", function(self2)
			local mx, my = Minimap:GetCenter()
			local px, py = GetCursorPosition()
			local scale = Minimap:GetEffectiveScale() or 1
			px, py = px / scale, py / scale
			local dx, dy = px - mx, py - my
			OlympusMytikasDB = OlympusMytikasDB or {}
			OlympusMytikasDB.minimapAngle = math.deg(math.atan2(dy, dx))
			local r = math.sqrt(dx * dx + dy * dy)
			-- anywhere from the centre out to well past the minimap
			if r < 0 then r = 0 elseif r > 700 then r = 700 end
			OlympusMytikasDB.minimapRadius = r
			UpdateMapPosition(self2)
		end)
	end)
	b:SetScript("OnDragStop", function(self)
		self:SetScript("OnUpdate", nil)
	end)
	minimapBtn = b
	return b
end
-- /kos minimap calls this to show or hide the button.
function OlympusMytikas_Minimap(on)
	OlympusMytikasDB = OlympusMytikasDB or {}
	OlympusMytikasDB.minimap = on and true or false
	local b = BuildMinimap()
	if b then if on then b:Show() else b:Hide() end end
end
local mapFrame = CreateFrame("Frame")
mapFrame:RegisterEvent("PLAYER_LOGIN")
mapFrame:SetScript("OnEvent", function(self, event)
	if event == "PLAYER_LOGIN" then
		BuildMinimap()
		if OlympusMytikasDB and OlympusMytikasDB.minimap == false and minimapBtn then
			minimapBtn:Hide()
		end
	end
end)

-- ===========================================================================
-- The shell features: the quiet chat filter, the
-- /mytikas + /omg shortcuts, the new-version check (OMVER) and the keybind
-- globals.
-- ===========================================================================

-- ---- the quiet chat filter -----------------------------------------------
local commandDepth = 0
local hiddenChat = {}
local HIDDEN_MAX = 50
local wrappedCommands = {}

local function StripColors(s)
	return tostring(s or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
end

local function IsOlympusLocal(text)
	local s = StripColors(text):gsub("^%s+", "")
	return s:match("^Olympus:") ~= nil
		or s:match("^Olympus%s") ~= nil
		or s:match("^%[Olympus") ~= nil
		or s:match("^%[KoS%]") ~= nil
		or s:match("^Montgomery's Tool Box:") ~= nil
		or s:match("^Bones:") ~= nil
		or s:match("^%[Arena") ~= nil
		or s:match("^%[Arène") ~= nil
		or s:match("^%[Арена") ~= nil
end

local function RecordHidden(text)
	if text == nil or text == "" then return end
	hiddenChat[#hiddenChat + 1] = tostring(text)
	if #hiddenChat > HIDDEN_MAX then table.remove(hiddenChat, 1) end
end

local function ShouldWrapCommand(key)
	if type(key) ~= "string" then return false end
	if key:find("OLYMPUS", 1, true) or key:find("KOS", 1, true) then return true end
	for i = 1, 12 do
		local alias = _G["SLASH_" .. key .. i]
		if type(alias) ~= "string" then break end
		local a = alias:lower()
		if a:match("^/om") or a:match("^/kos") or a:match("^/mytikas") or a:match("^/oly") then
			return true
		end
	end
	return false
end

local function Pack(...)
	return { n = select("#", ...), ... }
end

local function WrapCommand(key)
	if type(SlashCmdList) ~= "table" then return end
	local fn = SlashCmdList[key]
	if type(fn) ~= "function" or wrappedCommands[key] == fn then return end
	local original = fn
	SlashCmdList[key] = function(...)
		commandDepth = commandDepth + 1
		local results = Pack(pcall(original, ...))
		commandDepth = commandDepth - 1
		if not results[1] then error(results[2], 0) end
		return unpack(results, 2, results.n)
	end
	wrappedCommands[key] = SlashCmdList[key]
end

local function WrapCommands()
	if type(SlashCmdList) ~= "table" then return end
	for key in pairs(SlashCmdList) do
		if ShouldWrapCommand(key) then WrapCommand(key) end
	end
end

-- A line is only turned into text when every argument is a plain value. A table can carry its
-- own __tostring (and this client has secret values that throw when they are read), so anything
-- unusual is left alone: the message is forwarded exactly as it arrived, like any other addon's.
local function PlainArg(v)
	if type(issecretvalue) == "function" then
		local ok, secret = pcall(issecretvalue, v)
		if ok and secret then return nil end
	end
	local t = type(v)
	if t == "string" or t == "number" or t == "boolean" then return tostring(v) end
	return nil
end

local function LocalText(...)
	local n = select("#", ...)
	local parts = {}
	for i = 1, n do
		local piece = PlainArg((select(i, ...)))
		if not piece then return nil end
		parts[i] = piece
	end
	return table.concat(parts, " ")
end

local realPrint = print
if type(realPrint) == "function" then
	print = function(...)
		local text = LocalText(...)
		if text and commandDepth == 0 and IsOlympusLocal(text) then RecordHidden(text) return end
		return realPrint(...)
	end
end

local realAddMessage = DEFAULT_CHAT_FRAME and DEFAULT_CHAT_FRAME.AddMessage or nil
if realAddMessage then
	DEFAULT_CHAT_FRAME.AddMessage = function(self, text, ...)
		local line = LocalText(text, ...)
		if line and commandDepth == 0 and IsOlympusLocal(line) then RecordHidden(line) return end
		return realAddMessage(self, text, ...)
	end
end

-- OM.SayDirect: skip the hiding filter. Used only for the newer-version
-- notice and the loaded line, which must be seen even though every other
-- Olympus line is held for /mytikas hidden.
function OM.SayDirect(msg)
	local text = "|cffffffffOlympus|r: " .. tostring(msg)
	if DEFAULT_CHAT_FRAME then
		if realAddMessage then
			pcall(realAddMessage, DEFAULT_CHAT_FRAME, text)
		else
			pcall(DEFAULT_CHAT_FRAME.AddMessage, DEFAULT_CHAT_FRAME, text)
		end
	end
end

OlympusMytikasChat = { hidden = hiddenChat, wrap = WrapCommands, isOlympus = IsOlympusLocal }
WrapCommands()

-- ---- the new-version check (OMVER, the same wire as 1.x) ------------------
local VER_PREFIX = "OMVER"
local VER_ASK_AFTER = 15
local VER_LOGIN_WINDOW = 180

local function VerNow()
	if type(GetTime) == "function" then return GetTime() end
	return 0
end

local function MyVersion()
	local v
	if type(C_AddOns) == "table" and type(C_AddOns.GetAddOnMetadata) == "function" then
		v = C_AddOns.GetAddOnMetadata("OlympusMytikas", "Version")
	end
	if (type(v) ~= "string" or v == "") and type(GetAddOnMetadata) == "function" then
		v = GetAddOnMetadata("OlympusMytikas", "Version")
	end
	if type(v) ~= "string" or v == "" then v = "2.0.1" end
	return v
end

local function ParseVersion(v)
	if type(v) ~= "string" then return nil end
	local nums = v:match("^%s*v?(%d+%.%d+%.%d+)%s*$") or v:match("^%s*v?(%d+%.%d+)%s*$")
	if not nums then return nil end
	local t = {}
	for n in nums:gmatch("%d+") do t[#t + 1] = tonumber(n) end
	return #t > 0 and t or nil
end

local function NewerVersion(a, b)
	for i = 1, math.max(#a, #b) do
		local x, y = a[i] or 0, b[i] or 0
		if x ~= y then return x > y end
	end
	return false
end

local myVersion = MyVersion()
local myNums = ParseVersion(myVersion) or { 0 }
local verLoginAt, verLastSeen
local verTold, verReports, verLastAnswer = {}, {}, {}

local function VersionEnabled()
	return OlympusMytikasDB.versionNotice ~= false
end

local function AnnounceVersion(v)
	if verTold[v] then return end
	verTold[v] = true
	OM.SayDirect("|cffffffffA newer version of Olympus Mytikas is available: " .. tostring(v)
		.. " (you have " .. myVersion .. ").|r")
end

local function ConfirmVersion(v)
	if not VersionEnabled() then return end
	if verLoginAt and VerNow() - verLoginAt <= VER_LOGIN_WINDOW then
		AnnounceVersion(v)
		return
	end
	local old = ParseVersion(OlympusMytikasDB.pendingNewVersion)
	local t = ParseVersion(v)
	if t and (not old or NewerVersion(t, old)) then
		OlympusMytikasDB.pendingNewVersion = v
	end
end

local function SendVersion(msg, dist)
	if type(C_ChatInfo) ~= "table" or type(C_ChatInfo.SendAddonMessage) ~= "function" then return end
	pcall(C_ChatInfo.SendAddonMessage, VER_PREFIX, msg, dist)
end

local function AskVersion()
	local q = "Q\t" .. myVersion
	if type(IsInGuild) == "function" and IsInGuild() then SendVersion(q, "GUILD") end
	if type(IsInRaid) == "function" and IsInRaid() then
		SendVersion(q, "RAID")
	elseif type(IsInGroup) == "function" and IsInGroup() then
		SendVersion(q, "PARTY")
	end
end

local function AnswerVersion(dist)
	if not dist then return end
	local t = VerNow()
	if verLastAnswer[dist] and t - verLastAnswer[dist] < 60 then return end
	verLastAnswer[dist] = t
	local function go()
		SendVersion("V\t" .. myVersion, dist)
	end
	if type(C_Timer) == "table" and type(C_Timer.After) == "function" then
		pcall(C_Timer.After, 1 + math.random() * 5, go)
	else
		go()
	end
end

local function OnVersionReport(v, sender, dist)
	if dist ~= "GUILD" and dist ~= "PARTY" and dist ~= "RAID" then return end
	local t = ParseVersion(v)
	if not (t and NewerVersion(t, myNums)) then return end
	verLastSeen = v
	if verTold[v] then return end
	local seen = verReports[v] or {}
	verReports[v] = seen
	seen[tostring(sender or "?")] = true
	ConfirmVersion(v)
end

local function OnVersionMessage(prefix, msg, dist, sender)
	if prefix ~= VER_PREFIX or type(msg) ~= "string" then return end
	if dist ~= "GUILD" and dist ~= "PARTY" and dist ~= "RAID" then return end
	local kind, v = msg:match("^(%a)\t(.+)$")
	if not kind or (kind ~= "Q" and kind ~= "V") then return end
	OnVersionReport(v, sender, dist)
	if kind == "Q" then
		local t = ParseVersion(v)
		if t and NewerVersion(myNums, t) then AnswerVersion(dist) end
	end
end

local function RegisterVersionPrefix()
	if type(C_ChatInfo) == "table" and type(C_ChatInfo.RegisterAddonMessagePrefix) == "function" then
		pcall(C_ChatInfo.RegisterAddonMessagePrefix, VER_PREFIX)
	end
end

local function StartVersionCheck()
	verLoginAt = VerNow()
	RegisterVersionPrefix()
	if type(C_Timer) ~= "table" or type(C_Timer.After) ~= "function" then return end
	pcall(C_Timer.After, 8, function()
		if VersionEnabled() then
			OM.SayDirect("|cffffffffOlympus Mytikas " .. myVersion .. " loaded.|r")
		end
		local p = OlympusMytikasDB.pendingNewVersion
		OlympusMytikasDB.pendingNewVersion = nil
		local t = ParseVersion(p)
		if t and NewerVersion(t, myNums) and VersionEnabled() then AnnounceVersion(p) end
	end)
	pcall(C_Timer.After, VER_ASK_AFTER, AskVersion)
end

local function VersionCommand(arg)
	arg = tostring(arg or ""):lower()
	if arg == "off" then
		OlympusMytikasDB.versionNotice = false
		OM.Say("new-version notice OFF")
	elseif arg == "on" then
		OlympusMytikasDB.versionNotice = true
		OM.Say("new-version notice ON")
	else
		OM.Say("version " .. myVersion .. "; newest seen: " .. (verLastSeen or "none")
			.. "; notice " .. (VersionEnabled() and "ON" or "OFF"))
		AskVersion()
	end
end

OlympusMytikasVersion = {
	prefix = VER_PREFIX,
	mine = myVersion,
	ask = AskVersion,
	onMessage = OnVersionMessage,
	announce = AnnounceVersion,
	command = VersionCommand,
}

-- ---- the /mytikas and /omg shortcuts --------------------------------------
do
	SLASH_OLYMPUSMYTIKAS1 = "/mytikas"
	SLASH_OLYMPUSMYTIKAS2 = "/omg"
	SlashCmdList["OLYMPUSMYTIKAS"] = function(msg)
		local full = tostring(msg or ""):lower()
		local cmd = full:match("^%s*(%S*)") or ""
		if cmd == "recruit" or cmd == "om" then
			OM.Show("recruit")
		elseif cmd == "kos" or cmd == "board" then
			OM.Show("kos")
		elseif cmd == "guide" then
			OM.Show("guide")
		elseif cmd == "version" or cmd == "ver" then
			VersionCommand(full:match("^%s*%S+%s+(%S*)") or "")
		elseif cmd == "dragons" then
			if type(OM.RankDragons) == "table" and type(OM.RankDragons.Command) == "function" then
				OM.RankDragons.Command(full:match("^%s*%S+%s+(.*)$") or "")
			else
				OM.Say("rank dragons are not loaded - restart the game")
			end
		elseif cmd == "hidden" or cmd == "chat" then
			OM.Say("hidden Olympus addon messages (oldest first):")
			if #hiddenChat == 0 then
				OM.Say("(none)")
			else
				for i = 1, #hiddenChat do OM.Say(hiddenChat[i]) end
			end
		else
			OM.Show(OlympusMytikasDB and OlympusMytikasDB.lastTab or "guide")
		end
	end
end

-- Recruit and KoS register their slash commands after this file loads, so wrap
-- them again once PLAYER_LOGIN has seen every addon in the folder.
WrapCommands()

local parityFrame = CreateFrame("Frame")
OlympusMytikasEventFrame = parityFrame
parityFrame:RegisterEvent("ADDON_LOADED")
parityFrame:RegisterEvent("PLAYER_LOGIN")
parityFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
parityFrame:RegisterEvent("CHAT_MSG_ADDON")
parityFrame:SetScript("OnEvent", function(_, event, a1, a2, a3, a4)
	if event == "ADDON_LOADED" and a1 ~= "OlympusMytikas" then return end
	if event == "CHAT_MSG_ADDON" then
		pcall(OnVersionMessage, a1, a2, a3, a4)
		return
	end
	if event == "PLAYER_LOGIN" then pcall(StartVersionCheck) end
	if event == "ADDON_LOADED" or event == "PLAYER_LOGIN" or event == "PLAYER_ENTERING_WORLD" then
		WrapCommands()
		RegisterVersionPrefix()
	end
end)
