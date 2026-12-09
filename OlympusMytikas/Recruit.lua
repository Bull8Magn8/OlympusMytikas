local OM = _G.OlympusMytikas
local ADS = {
	"<Olympus Mytikas> Looking for players who want a steady raid group. We progress together, keep loot fair and help new members learn the fights. Raids, dungeons and PvP every week. Whisper me if you want to join.",
	"<Olympus Mytikas> Everyone's recruiting gods. We're recruiting people who can be on time. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We're not hardcore. We're consistent. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We're not selling a dream. We're selling a raid slot. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Our recruitment pitch: we log in. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Less \"elite\", more \"on time\". Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We're not Mythic. We're mythic-adjacent. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Olympus is a mountain, not a personality test. Climb it with us. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Altitude high, attitude reasonable. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Summit views, dungeon queues, zero loot drama. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Your last guild had a great name too. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We've seen your pug logs. We're not scared. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> You've been carried by worse. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> No interview, no entrance fee. Just don't be the reason we wipe. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Wanted: people who read the tactic before the pull. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We don't recruit numbers. We recruit people who don't stand in fire. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Gear is replaceable. The person who reads chat is not. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Bring flasks, bring opinions. Only one of those is welcome. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> If your last guild died, we know. We're the ones still here. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We don't promise server firsts. We promise nobody raids alone. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We're not gods. We're the ones the gods ask for advice. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Great view, mid-tier egos. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We're not the biggest guild on the peak. Just the one that doesn't fall off. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> No gods, no carries, no drama on the climb. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Bring a working mic and a working character. That's the entry exam. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We down it, we split it, we log off. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> You bring the effort, we bring the repairs. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We're the guild you join when the last one stopped logging in. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Consistency beats talent. The peak knows the difference. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We raid like people with jobs, not like gods with worshippers. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> The mountain doesn't make gods. It makes regulars. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Highest peak on Olympus. We need climbers, not tourists. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> THE SUMMIT IS CLAIMED IN BLOOD! Join our ranks, crush our enemies, and carve your legend into Azeroth. Steel in our hands. Thunder in our hearts. No mercy. Raids, PVP, Dungeons. Community at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Is Recruiting! Peak Olympus! Join for the events, the banter, and our shared disdain for the Red Menace. Other guilds judge by Race and Class; here you are an Equal. Raids, PVP, Dungeons. Community at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say we want everyone on this server in the guild. They are right and you are behind schedule. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They call it mass recruitment spam. We call it a queue. Read the ad, join the queue. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They built an addon to mute us. Install it. We will still be raiding. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say we lag the server. Six hundred of us in one zone. Bring a friend, we will crash yours too. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say we are a cult. Cults keep their members. Your guild loses theirs. Pick one. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say we are Twitch chat with a tabard. Twitch chat outnumbers your raid team. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say we are taking over the server. We are still taking applications. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They want us permabanned. Your guild cannot fill a raid. Those are the two facts. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say our recruitment is a plague. Plagues spread. Consider yourself exposed. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say we ruined trade chat. Trade chat was ruined before we logged in. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say the tag is a blacklist. Every blacklist makes the roster tighter. Get in. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say we ruin Alliance. Alliance was already ruined. We are just louder about it. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say we break the player limit. Limits exist to be broken. Come help. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They are renaming us to dodge the addon filters. The roster is not being renamed. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say we are brainrot. We are just Right. And we take your raiders. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> There is a thread about us on the subreddit. It has more comments than your guild has members. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They wrote three paragraphs about why we should be banned. Nobody in their guild has cleared the raid. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They are petitioning the developers to remove us. The developers have a queue. So do we. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They report every ad we post. We post another one. That is the entire relationship. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> The people who want us banned have never beaten a boss we have not beaten twice. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They call it harassment. We call it trade chat with a personality. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> The complaint thread has four hundred upvotes and eleven of them play on this server. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> You can report an ad. You cannot report a clear time. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They quote the rules at us. We quote the logs at them. Only one of these matters. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Every complaint about us is written by someone who has never organised anything bigger than a dungeon group. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Half the posts about us are from people who quit this server before we were formed. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We are recruiting. You are complaining. Only one of us is doing something. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Nobody in the game says your guild's name. They say ours. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
}

local RAID_AD_INDEX = 1   -- ad 1 is the sincere raid recruitment ad the user picked
local DEFAULTS = { custom = {}, lastPick = 0, minimap = true, minimapAngle = 200, raidAd = true }
local frame = CreateFrame("Frame")
--============================== per-character settings ========================
-- SavedVariables on this client are per ACCOUNT, so every setting used to be
-- shared with every alt. The ones that belong to a single character are kept in
-- OlympusRecruitDB.chars["<realm>-<name>"] instead, and EnsureDB() hands out a
-- view of the database that reads and writes those keys there. The rest of the
-- addon keeps saying db.minimap / db.minimapAngle and never has to care.
--
-- Nothing here can touch a chat channel: the post always goes to /1 and /2.
local PERCHAR = {
	minimap = true, minimapAngle = true,
}

-- a brand-new character inherits the account-wide settings
local INHERIT = {
	minimap = true, minimapAngle = true,
}
local function SafeText(fn, ...)
	if type(fn) ~= "function" then return nil end
	local ok, v = pcall(fn, ...)
	if ok and type(v) == "string" and v ~= "" then return v end
	return nil
end

-- the player's name is not available on the very first frames of a login, and
-- UnitName can hand back a secret value on this client, so it is read through a
-- pcall and the account-wide table is used until there is a name to key on
local function CharKey()
	local name = SafeText(UnitName, "player")
	if not name then return nil end
	local realm = SafeText(GetRealmName)
	if not realm then return name end
	-- a secret value throws on any operation, concatenation included
	local ok, key = pcall(function() return realm .. "-" .. name end)
	if ok and type(key) == "string" and key ~= "" then return key end
	return nil
end
local dbCache

local function EnsureDB()
	-- Old or corrupt saved data can hold anything, even a string. Anything that is not a
	-- table is replaced by a fresh one so the addon can never crash on its own profile.
	if type(OlympusRecruitDB) ~= "table" then OlympusRecruitDB = {} end
	local g = OlympusRecruitDB
	for k, v in pairs(DEFAULTS) do
		-- a field of the wrong type is replaced by the default, so "custom = false" or
		-- "chars = 42" from an ancient profile becomes a usable table
		if type(g[k]) ~= type(v) then
			if type(v) == "table" then
				local t = {}
				for i = 1, #v do t[i] = v[i] end
				g[k] = t
			else
				g[k] = v
			end
		end
	end

	local key = CharKey()
	local c = dbCache
	if c and c.g == g and c.key == key then return c.proxy end

	local p
	if key then
		if type(g.chars) ~= "table" then g.chars = {} end
		p = g.chars[key]
		if type(p) ~= "table" then
			p = nil
		end
		if not p then
			-- first time this character is seen since the update: keep whatever it
			-- was using, so nothing changes under the player
			p = {}
			for k in pairs(INHERIT) do
				if g[k] ~= nil then p[k] = g[k] end
			end
			g.chars[key] = p
		end
	end

	local proxy = setmetatable({}, {
		__index = function(_, k)
			if p and PERCHAR[k] then
				local v = p[k]
				if v ~= nil then return v end
			end
			return g[k]
		end,
		__newindex = function(_, k, v)
			if p and PERCHAR[k] then p[k] = v else g[k] = v end
		end,
	})

	dbCache = { g = g, key = key, p = p, proxy = proxy }
	return proxy
end

-- The sincere raid ad follows this character's Recruit settings. Switching it
-- off skips only that one entry; the other ads and all posting stay as they are.

-- ===========================================================================
-- Olympus Mytikas 2.0 - Recruit.lua
-- The recruitment engine. Same ads, same per-character
-- storage (OlympusRecruitDB), same two literal channel sends, same rules:
--   * posts go to /1 General and /2 Trade, both in ONE pass
--   * no channel is scanned, joined, left or moved
--   * both sends happen inside the player's own click - there is no auto-post
--   * the client refuses channel messages that are not a real key press or
--     mouse click, which is why nothing here posts from a timer
-- ===========================================================================


local Recruit = {}
OM.Recruit = Recruit

local ECHO_WAIT = 4    -- how long the client gets to echo our own post back
local SLOT_GENERAL = 1   -- /1
local SLOT_TRADE = 2     -- /2

---- the ads ----------------------------------------------------------------
local ADS = {
	"<Olympus Mytikas> Looking for players who want a steady raid group. We progress together, keep loot fair and help new members learn the fights. Raids, dungeons and PvP every week. Whisper me if you want to join.",
	"<Olympus Mytikas> Everyone's recruiting gods. We're recruiting people who can be on time. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We're not hardcore. We're consistent. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We're not selling a dream. We're selling a raid slot. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Our recruitment pitch: we log in. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Less \"elite\", more \"on time\". Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We're not Mythic. We're mythic-adjacent. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Olympus is a mountain, not a personality test. Climb it with us. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Altitude high, attitude reasonable. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Summit views, dungeon queues, zero loot drama. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Your last guild had a great name too. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We've seen your pug logs. We're not scared. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> You've been carried by worse. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> No interview, no entrance fee. Just don't be the reason we wipe. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Wanted: people who read the tactic before the pull. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We don't recruit numbers. We recruit people who don't stand in fire. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Gear is replaceable. The person who reads chat is not. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Bring flasks, bring opinions. Only one of those is welcome. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> If your last guild died, we know. We're the ones still here. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We don't promise server firsts. We promise nobody raids alone. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We're not gods. We're the ones the gods ask for advice. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Great view, mid-tier egos. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We're not the biggest guild on the peak. Just the one that doesn't fall off. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> No gods, no carries, no drama on the climb. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Bring a working mic and a working character. That's the entry exam. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We down it, we split it, we log off. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> You bring the effort, we bring the repairs. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We're the guild you join when the last one stopped logging in. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Consistency beats talent. The peak knows the difference. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We raid like people with jobs, not like gods with worshippers. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> The mountain doesn't make gods. It makes regulars. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Highest peak on Olympus. We need climbers, not tourists. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> THE SUMMIT IS CLAIMED IN BLOOD! Join our ranks, crush our enemies, and carve your legend into Azeroth. Steel in our hands. Thunder in our hearts. No mercy. Raids, PVP, Dungeons. Community at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Is Recruiting! Peak Olympus! Join for the events, the banter, and our shared disdain for the Red Menace. Other guilds judge by Race and Class; here you are an Equal. Raids, PVP, Dungeons. Community at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say we want everyone on this server in the guild. They are right and you are behind schedule. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They call it mass recruitment spam. We call it a queue. Read the ad, join the queue. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They built an addon to mute us. Install it. We will still be raiding. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say we lag the server. Six hundred of us in one zone. Bring a friend, we will crash yours too. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say we are a cult. Cults keep their members. Your guild loses theirs. Pick one. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say we are Twitch chat with a tabard. Twitch chat outnumbers your raid team. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say we are taking over the server. We are still taking applications. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They want us permabanned. Your guild cannot fill a raid. Those are the two facts. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say our recruitment is a plague. Plagues spread. Consider yourself exposed. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say we ruined trade chat. Trade chat was ruined before we logged in. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say the tag is a blacklist. Every blacklist makes the roster tighter. Get in. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say we ruin Alliance. Alliance was already ruined. We are just louder about it. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say we break the player limit. Limits exist to be broken. Come help. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They are renaming us to dodge the addon filters. The roster is not being renamed. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They say we are brainrot. We are just Right. And we take your raiders. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> There is a thread about us on the subreddit. It has more comments than your guild has members. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They wrote three paragraphs about why we should be banned. Nobody in their guild has cleared the raid. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They are petitioning the developers to remove us. The developers have a queue. So do we. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They report every ad we post. We post another one. That is the entire relationship. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> The people who want us banned have never beaten a boss we have not beaten twice. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They call it harassment. We call it trade chat with a personality. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> The complaint thread has four hundred upvotes and eleven of them play on this server. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> You can report an ad. You cannot report a clear time. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> They quote the rules at us. We quote the logs at them. Only one of these matters. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Every complaint about us is written by someone who has never organised anything bigger than a dungeon group. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Half the posts about us are from people who quit this server before we were formed. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> We are recruiting. You are complaining. Only one of us is doing something. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
	"<Olympus Mytikas> Nobody in the game says your guild's name. They say ours. Raids, PVP, Dungeons. Community built at the top. Whisper me for an invite.",
}

local RAID_AD_INDEX = 1   -- ad 1 is the sincere raid recruitment ad the user picked
local DEFAULTS = { custom = {}, lastPick = 0, minimap = true, minimapAngle = 200, raidAd = true }
local frame = CreateFrame("Frame")
--============================== per-character settings ========================
-- SavedVariables on this client are per ACCOUNT, so every setting used to be
-- shared with every alt. The ones that belong to a single character are kept in
-- OlympusRecruitDB.chars["<realm>-<name>"] instead, and EnsureDB() hands out a
-- view of the database that reads and writes those keys there. The rest of the
-- addon keeps saying db.minimap / db.minimapAngle and never has to care.
--
-- Nothing here can touch a chat channel: the post always goes to /1 and /2.
local PERCHAR = {
	minimap = true, minimapAngle = true,
}

-- a brand-new character inherits the account-wide settings
local INHERIT = {
	minimap = true, minimapAngle = true,
}
local function SafeText(fn, ...)
	if type(fn) ~= "function" then return nil end
	local ok, v = pcall(fn, ...)
	if ok and type(v) == "string" and v ~= "" then return v end
	return nil
end

-- the player's name is not available on the very first frames of a login, and
-- UnitName can hand back a secret value on this client, so it is read through a
-- pcall and the account-wide table is used until there is a name to key on
local function CharKey()
	local name = SafeText(UnitName, "player")
	if not name then return nil end
	local realm = SafeText(GetRealmName)
	if not realm then return name end
	-- a secret value throws on any operation, concatenation included
	local ok, key = pcall(function() return realm .. "-" .. name end)
	if ok and type(key) == "string" and key ~= "" then return key end
	return nil
end
local dbCache

local function EnsureDB()
	-- Old or corrupt saved data can hold anything, even a string. Anything that is not a
	-- table is replaced by a fresh one so the addon can never crash on its own profile.
	if type(OlympusRecruitDB) ~= "table" then OlympusRecruitDB = {} end
	local g = OlympusRecruitDB
	for k, v in pairs(DEFAULTS) do
		-- a field of the wrong type is replaced by the default, so "custom = false" or
		-- "chars = 42" from an ancient profile becomes a usable table
		if type(g[k]) ~= type(v) then
			if type(v) == "table" then
				local t = {}
				for i = 1, #v do t[i] = v[i] end
				g[k] = t
			else
				g[k] = v
			end
		end
	end

	local key = CharKey()
	local c = dbCache
	if c and c.g == g and c.key == key then return c.proxy end

	local p
	if key then
		if type(g.chars) ~= "table" then g.chars = {} end
		p = g.chars[key]
		if type(p) ~= "table" then
			p = nil
		end
		if not p then
			-- first time this character is seen since the update: keep whatever it
			-- was using, so nothing changes under the player
			p = {}
			for k in pairs(INHERIT) do
				if g[k] ~= nil then p[k] = g[k] end
			end
			g.chars[key] = p
		end
	end

	local proxy = setmetatable({}, {
		__index = function(_, k)
			if p and PERCHAR[k] then
				local v = p[k]
				if v ~= nil then return v end
			end
			return g[k]
		end,
		__newindex = function(_, k, v)
			if p and PERCHAR[k] then p[k] = v else g[k] = v end
		end,
	})

	dbCache = { g = g, key = key, p = p, proxy = proxy }
	return proxy
end

-- The sincere raid ad follows this character's Recruit settings. Switching it
-- off skips only that one entry; the other ads and all posting stay as they are.
---- the pool ---------------------------------------------------------------
local function RaidAdOn()
	local db = EnsureDB()
	return db.raidAd ~= false
end

local function ShippedCount()
	return #ADS - (RaidAdOn() and 0 or 1)
end

local function SetRaidAd(on)
	local db = EnsureDB()
	db.raidAd = on and true or false
	db.lastPick = 0
	return db.raidAd
end
Recruit.SetRaidAd = SetRaidAd
Recruit.RaidAdOn = RaidAdOn

local function Say(msg)
	OM.Say(msg)
end

-- pool = shipped ads + anything the user added
local function Pool()
	local pool = {}
	local db = EnsureDB()
	local skip = (db.raidAd == false) and RAID_AD_INDEX or 0
	for i = 1, #ADS do
		if i ~= skip then pool[#pool + 1] = ADS[i] end
	end
	if db and db.custom then
		for i = 1, #db.custom do pool[#pool + 1] = db.custom[i] end
	end
	return pool
end
Recruit.Pool = Pool

-- One place where a saved ad is validated, shared by the page's text box, so
-- both survive a relog (db.custom is SavedVariables).
local TAG = "<Olympus Mytikas>"
local AD_LIMIT = 255   -- the client refuses a channel message longer than this

local function AddAd(text)
	text = tostring(text or ""):gsub("^%s+", ""):gsub("%s+$", "")
	text = text:gsub("%s+", " ")
	if text == "" then return nil, "nothing typed" end
	-- every ad has to name the guild; the player's wording is kept as typed
	local tagged = false
	if text:sub(1, #TAG) ~= TAG then
		text = TAG .. " " .. text
		tagged = true
	end
	if #text > AD_LIMIT then
		return nil, "too long: " .. #text .. " bytes, the limit is " .. AD_LIMIT .. " bytes"
	end
	local db = EnsureDB()
	db.custom = db.custom or {}
	for i = 1, #db.custom do
		if db.custom[i] == text then
			return nil, "that ad is already in the list (number " .. (ShippedCount() + i) .. ")"
		end
	end
	db.custom[#db.custom + 1] = text
	db.lastPick = 0
	return ShippedCount() + #db.custom, tagged
end
Recruit.AddAd = AddAd

local function DelAd(n)
	local db = EnsureDB()
	db.custom = db.custom or {}
	local first = ShippedCount() + 1
	if not n or n ~= math.floor(n) then return false, "no ad selected" end
	if n < first or n > ShippedCount() + #db.custom then
		return false, "only your own ads (number " .. first .. " and up) can be deleted"
	end
	table.remove(db.custom, n - ShippedCount())
	return true
end
Recruit.DelAd = DelAd

-- returns index, text. Never returns the same index twice in a row.
local function Pick(force)
	local pool = Pool()
	if #pool == 0 then return nil end
	if force and pool[force] then return force, pool[force] end
	local db = EnsureDB()
	local i = math.random(#pool)
	if #pool > 1 and db and i == db.lastPick then
		i = i % #pool + 1
	end
	if db then db.lastPick = i end
	return i, pool[i]
end

---- the post ---------------------------------------------------------------
-- Two sends, /1 then /2, in the same pass. Both must be inside the player's
-- action: this client refuses a channel message that does not come from a
-- real key press or mouse click, which is why there is no auto-post.

local pending   -- the post we are waiting to see echo back into chat
local lastBlock -- the last action the client blocked, e.g. "a send"
local blockSaid = {}

local function PostAll(forceIndex, quiet)
	local idx, msg = Pick(forceIndex)
	if not msg then
		Say("the ad pool is empty")
		return
	end

	local p = { texts = { [msg] = true }, sent = 0, seen = {} }
	pending = p

	-- THE POST: both channels, one pass, nothing between them
	if pcall(SendChatMessage, msg, "CHANNEL", nil, SLOT_GENERAL) then p.sent = p.sent + 1 end
	if pcall(SendChatMessage, msg, "CHANNEL", nil, SLOT_TRADE) then p.sent = p.sent + 1 end

	if not quiet then
		Say("posted ad " .. idx .. "/" .. #Pool() .. " to /1 General + /2 Trade")
	end

	-- The client echoes our own post back through CHAT_MSG_CHANNEL; that echo
	-- is the only proof it landed. Reading events is not restricted - sending
	-- from a timer would be.
	if type(C_Timer) == "table" and type(C_Timer.After) == "function" then
		C_Timer.After(ECHO_WAIT + 1, function()
			if pending ~= p or quiet then return end
			local got = (p.seen[SLOT_GENERAL] and 1 or 0) + (p.seen[SLOT_TRADE] and 1 or 0)
			if p.sent < 2 then
				Say("the client refused " .. (2 - p.sent) .. " of the two sends - a post needs a click or a key press")
			end
			if got == 0 then
				Say("no echo came back from /1 or /2 - nothing appeared in either channel")
				if lastBlock then
					Say("the client blocked " .. lastBlock .. " - that send needs a click or a key press")
				else
					Say("check that General is on /1 and Trade is on /2 in your chat settings")
				end
			elseif got == 1 then
				Say("only one echo came back - one of /1 or /2 did not take it")
			end
		end)
	end
	return idx
end
Recruit.PostAll = PostAll
Recruit.PostRandomAd = function() PostAll() end

-- /om and /olympus open the Recruit tab; "/om post" posts the shown ad.
SLASH_OLYMPUSMYTIKASOM1 = "/om"
SLASH_OLYMPUSMYTIKASOM2 = "/olympus"
SlashCmdList["OLYMPUSMYTIKASOM"] = function(msg)
	OM.Show("recruit")
	if msg == "post" then PostAll() end
end

-- The keybind globals Bindings.xml calls. The names are the ones 1.x used, so a
-- player's existing keybinds keep working after the update.
function OlympusRecruit_Post() PostAll() end
function OlympusRecruit_UI() OM.Show("recruit") end

-- the echo + the block report
local frame = CreateFrame("Frame")
frame:RegisterEvent("CHAT_MSG_CHANNEL")
frame:RegisterEvent("PLAYER_LOGIN")
frame:RegisterEvent("ADDON_ACTION_BLOCKED")
frame:RegisterEvent("ADDON_ACTION_FORBIDDEN")
frame:SetScript("OnEvent", function(self, event, msg1, _, _, _, _, _, _, _, _, _, _, _, arg15)
	if event == "CHAT_MSG_CHANNEL" and pending and type(msg1) == "string" then
		if pending.texts[msg1] then
			local num = tonumber(arg15)
			if num then pending.seen[num] = true end
		end
		return
	end
	if event == "PLAYER_LOGIN" then
		return
	end
	if (event == "ADDON_ACTION_BLOCKED" or event == "ADDON_ACTION_FORBIDDEN") and type(msg1) == "string" then
		-- only our own name matters; anything else is somebody else's problem
		if msg1:find("OlympusMytikas", 1, true) then
			lastBlock = msg1
			if not blockSaid[msg1] then
				blockSaid[msg1] = true
			end
		end
		return
	end
end)

---- the page ---------------------------------------------------------------
local uiPage = 1
local ui = {}

local function Shown()
	return Pool()[uiPage] or Pool()[#Pool()] or ""
end

local function RefreshPage()
	if not ui.counter or not ui.adText then return end
	ui.counter:SetText(uiPage .. " / " .. #Pool())
	ui.adText:SetText(Shown())
	if ui.status then
		ui.status:SetText(ShippedCount() .. " built-in ads" ..
			((EnsureDB().custom and #EnsureDB().custom > 0) and (" + " .. #EnsureDB().custom .. " of yours") or "")
			.. "   ·   click the ad card to see the next one")
	end
	if ui.raid then
		ui.raid:SetText("Raid ad: " .. (RaidAdOn() and "ON" or "OFF"))
	end
end

OM.RegisterPage("recruit", function(p)
	local ink, sub, soft = OM.INK, OM.SUB, OM.SOFT

	local title = OM.Label(p, 18, "Today's ad", ink[1], ink[2], ink[3], "LEFT", nil, true)
	title:SetPoint("TOPLEFT", p, "TOPLEFT", 24, -36)
	ui.counter = OM.Label(p, 10, "", sub[1], sub[2], sub[3])
	ui.counter:SetPoint("TOPRIGHT", p, "TOPRIGHT", -24, -40)

	-- the ad card: click it to see the next ad
	local card = OM.CardButton(p, 24, -74, -24, -(74 + 150))
	local strip = card:CreateTexture(nil, "OVERLAY", nil, 2)
	strip:SetColorTexture(ink[1], ink[2], ink[3])
	strip:SetPoint("TOPLEFT", card, "TOPLEFT", 0, 0)
	strip:SetPoint("BOTTOMRIGHT", card, "BOTTOMLEFT", 4, 0)
	ui.adText = OM.Label(card, 13, "", ink[1], ink[2], ink[3])
	ui.adText:SetPoint("TOPLEFT", card, "TOPLEFT", 20, -16)
	ui.adText:SetPoint("BOTTOMRIGHT", card, "BOTTOMRIGHT", -16, -22)
	ui.adText:SetJustifyH("LEFT")
	ui.adText:SetJustifyV("TOP")
	ui.adText:SetWordWrap(true)
	ui.status = OM.Label(card, 9, "", soft[1], soft[2], soft[3])
	ui.status:SetPoint("BOTTOMLEFT", card, "BOTTOMLEFT", 20, 8)
	card:SetScript("OnClick", function()
		local pool = Pool()
		if #pool > 1 then uiPage = uiPage % #pool + 1 end
		RefreshPage()
	end)
	OM.Tip(card, "The ad that will post", "Click to look at the next ad. Post this ad sends exactly what you see here.")

	-- the channel strip: the two slots, no detection anywhere
	local chan = OM.Card(p, 24, -240, -24, -(240 + 44))
	local c1 = OM.Label(chan, 13, "1  General", ink[1], ink[2], ink[3])
	c1:SetPoint("TOPLEFT", chan, "TOPLEFT", 16, -13)
	local plus = OM.Label(chan, 13, "+", sub[1], sub[2], sub[3])
	plus:SetPoint("TOPLEFT", chan, "TOPLEFT", 130, -13)
	local c2 = OM.Label(chan, 13, "2  Trade", ink[1], ink[2], ink[3])
	c2:SetPoint("TOPLEFT", chan, "TOPLEFT", 160, -13)
	local both = OM.Label(chan, 9, "one click posts both", soft[1], soft[2], soft[3])
	both:SetPoint("TOPRIGHT", chan, "TOPRIGHT", -16, -15)

	-- the serious raid ad, on its own toggle
	ui.raid = OM.Button(p, "Raid ad: ON", 110, 30, "ghost")
	ui.raid:SetPoint("TOPLEFT", p, "TOPLEFT", 24, -296)
	ui.raid:SetScript("OnClick", function()
		SetRaidAd(not RaidAdOn())
		RefreshPage()
		OM.Say("the sincere raid ad is " .. (RaidAdOn() and "ON" or "OFF"))
	end)
	OM.Tip(ui.raid, "Raid ad on/off",
		"The sincere raid recruitment ad ships as ad 1. This toggle only takes that one ad out of the pool.",
		"Nothing else changes: your own ads and the other 60 stay.")
	local rnote = OM.Label(p, 10, "serious raid ad on its own toggle", sub[1], sub[2], sub[3])
	rnote:SetPoint("TOPLEFT", p, "TOPLEFT", 144, -304)

	-- your own ad
	local ytitle = OM.Label(p, 13, "Your own ad", ink[1], ink[2], ink[3], "LEFT", nil, true)
	ytitle:SetPoint("TOPLEFT", p, "TOPLEFT", 24, -338)
	local ynote = OM.Label(p, 9, "saved with the character", soft[1], soft[2], soft[3])
	ynote:SetPoint("TOPRIGHT", p, "TOPRIGHT", -24, -342)

	local box = OM.Card(p, 24, -360, -24, -(360 + 48))
	local bstrip = box:CreateTexture(nil, "OVERLAY", nil, 2)
	bstrip:SetColorTexture(ink[1], ink[2], ink[3])
	bstrip:SetPoint("TOPLEFT", box, "TOPLEFT", 0, 0)
	bstrip:SetPoint("BOTTOMRIGHT", box, "BOTTOMLEFT", 4, 0)

	local eb = CreateFrame("EditBox", nil, box)
	eb:SetPoint("TOPLEFT", box, "TOPLEFT", 20, -10)
	eb:SetPoint("BOTTOMRIGHT", box, "BOTTOMRIGHT", -16, 10)
	-- EditBox:SetFont on this client demands the flags argument and errors
	-- without it - the font object route always works, and the colour is ours
	eb:SetFontObject(GameFontHighlightSmall)
	eb:SetTextColor(ink[1], ink[2], ink[3])
	eb:SetJustifyH("LEFT")
	eb:SetAutoFocus(false)
	eb:EnableMouse(true)
	local hint = OM.Label(box, 12, "type your own ad here, then Enter", soft[1], soft[2], soft[3])
	hint:SetPoint("TOPLEFT", box, "TOPLEFT", 20, -16)
	hint:SetAlpha(0.9)
	local function Hint()
		local empty = eb:GetText() == ""
		if empty then hint:Show() else hint:Hide() end
	end
	local function SaveTyped()
		local text = eb:GetText()
		local n, tagged = AddAd(text)
		if not n then
			Say("not added: " .. tostring(tagged))
			if text:match("^%s*$") then eb:SetText("") end
			Hint()
			return
		end
		Say("saved as ad " .. n .. " (" .. #Pool() .. " in pool)"
			.. (tagged and " - it now starts with <Olympus Mytikas>" or ""))
		eb:SetText("")
		uiPage = n
		Hint()
		RefreshPage()
	end
	eb:SetScript("OnTextChanged", Hint)
	eb:SetScript("OnEnterPressed", function(self)
		SaveTyped()
		self:ClearFocus()
	end)
	eb:SetScript("OnEscapePressed", function(self)
		self:SetText("")
		self:ClearFocus()
		Hint()
	end)
	Hint()

	local addBtn = OM.Button(p, "Add ad", 110, 34, "primary")
	addBtn:SetPoint("TOPLEFT", p, "TOPLEFT", 24, -420)
	addBtn:SetScript("OnClick", SaveTyped)
	OM.Tip(addBtn, "Add ad", "Saves the text you typed into the ad list. It does not post anything.")

	local delBtn = OM.Button(p, "Del", 64, 34, "ghost")
	delBtn:SetPoint("TOPLEFT", p, "TOPLEFT", 138, -420)
	delBtn:SetScript("OnClick", function()
		local ok, why = DelAd(uiPage)
		if not ok then
			Say(why)
			return
		end
		Say("deleted ad " .. uiPage .. " (" .. #Pool() .. " in pool)")
		if uiPage > #Pool() then uiPage = #Pool() end
		RefreshPage()
	end)
	OM.Tip(delBtn, "Del", "Deletes the ad shown above if it is yours. The built-in ads cannot be deleted.",
		"Click the ad card until the ad you want to remove is showing.")

	-- the post buttons
	local postBtn = OM.Button(p, "Post this ad", 220, 42, "primary")
	postBtn:SetPoint("TOPLEFT", p, "TOPLEFT", 24, -560)
	postBtn:SetScript("OnClick", function() PostAll(uiPage) end)
	OM.Tip(postBtn, "Post this ad", "Sends the ad shown above once to /1 General and /2 Trade. Nothing posts by itself.")

	local randBtn = OM.Button(p, "Post a random ad", 220, 42, "ghost")
	randBtn:SetPoint("TOPLEFT", p, "TOPLEFT", 260, -560)
	randBtn:SetScript("OnClick", function() PostAll() end)
	OM.Tip(randBtn, "Post a random ad", "Picks a different ad from the pool and posts it the same way.")

	local note = OM.Label(p, 9, "no auto-post - the click above is the post", soft[1], soft[2], soft[3])
	note:SetPoint("TOPLEFT", p, "TOPLEFT", 24, -612)

	local footer = OM.Label(p, 9, "Olympus Mytikas", soft[1], soft[2], soft[3])
	footer:SetPoint("BOTTOMLEFT", p, "BOTTOMLEFT", 24, 22)

	RefreshPage()
end)
