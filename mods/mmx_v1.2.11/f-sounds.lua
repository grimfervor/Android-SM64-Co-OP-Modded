--From here on this is all SMS Alfredo's custom voice resource

--How many snores the sleep-talk has, or rather, how long the sleep-talk lasts
--If you omit the sleep-talk you can ignore this

--Define what actions play what voice clips
--If an action has more than one voice clip, put those clips inside a table
--CHAR_SOUND_SNORING3 requires two or three voice clips to work properly...
--but you can omit it if your character does not sleep-talk
X_CUSTOM_VOICETABLE = {
    [CHAR_SOUND_ATTACKED] = {'x_hurt1.mp3', 'x_hurt2.mp3'},
    [CHAR_SOUND_DOH] = 'x_hurt7.mp3',
    [CHAR_SOUND_DYING] = {'x_dead.mp3'},
    [CHAR_SOUND_GAME_OVER] = {'silent.mp3'},
    [CHAR_SOUND_GROUND_POUND_WAH] = {'x_groundpound.mp3'},
    [CHAR_SOUND_HAHA] = 'x_longjump.mp3',
    [CHAR_SOUND_HAHA_2] = 'x_alright.mp3',
    [CHAR_SOUND_HERE_WE_GO] = {'x_missionaccomplished.mp3',},
    [CHAR_SOUND_HOOHOO] = 'x_doublejump.mp3',
    [CHAR_SOUND_HRMM] = 'x_ledge.mp3',
    [CHAR_SOUND_LETS_A_GO] = 'x_herewego.mp3',
    [CHAR_SOUND_MAMA_MIA] = 'x_notdoneyet.mp3',
    [CHAR_SOUND_ON_FIRE] = {'x_hurt5.mp3',},
    [CHAR_SOUND_OOOF] = 'x_hurt1.mp3',
    [CHAR_SOUND_OOOF2] = 'x_hurt6.mp3',
    [CHAR_SOUND_PUNCH_HOO] = {'x_attack3.mp3',},
    [CHAR_SOUND_PUNCH_WAH] = 'x_attack2.mp3',
    [CHAR_SOUND_PUNCH_YAH] = 'x_doublejump.mp3',
    [CHAR_SOUND_SO_LONGA_BOWSER] = {'x_timetogohome.mp3'},
    [CHAR_SOUND_TWIRL_BOUNCE] = {'x_triplejump.mp3'},
    [CHAR_SOUND_UH] = 'x_hurt3.mp3',
    [CHAR_SOUND_UH2] = {'x_jump1.mp3',},
    [CHAR_SOUND_UH2_2] = 'x_hurt7.mp3',
    [CHAR_SOUND_WAAAOOOW] = 'x_fall2.mp3',
    [CHAR_SOUND_WAH2] = 'x_jump1.mp3',
    [CHAR_SOUND_WHOA] = 'x_ledge.mp3',
    [CHAR_SOUND_YAHOO] = {'x_longjump.mp3',},
    [CHAR_SOUND_YAHOO_WAHA_YIPPEE] = {'x_triplejump.mp3', 'x_longjump.mp3'},
    [CHAR_SOUND_YAH_WAH_HOO] = {'x_jump1.mp3', 'x_jump2.mp3'},
}


ZERO_CUSTOM_VOICETABLE = {
    [CHAR_SOUND_ATTACKED] = {'zero_oof.mp3', 'zero_ouch.mp3'},
    [CHAR_SOUND_DOH] = 'zero_bonk.mp3', -- Bonk into walls
    [CHAR_SOUND_DYING] = {'zero_death.mp3'},
    [CHAR_SOUND_GROUND_POUND_WAH] = {'zero_ha.mp3'},
    [CHAR_SOUND_HAHA] = 'zero_ha.mp3', -- Landing after backflip
    [CHAR_SOUND_HAHA_2] = 'zero_hya.mp3', -- Landing on Water after a fall
    [CHAR_SOUND_HERE_WE_GO] = {'zero_pieceofcake.mp3',}, -- Star Get + Obtaining Power-up
    [CHAR_SOUND_HOOHOO] = 'zero_mhx_hya.mp3', -- 2nd Jump + Dive Attack
    [CHAR_SOUND_HRMM] = 'zero_mhx_ha.mp3', -- Object Pick-up
    [CHAR_SOUND_LETS_A_GO] = 'zero_mhx_hereigo.mp3', -- Level Select
    [CHAR_SOUND_MAMA_MIA] = 'zero_mhx_gah.mp3', -- Getting up after thrown out of level
    [CHAR_SOUND_ON_FIRE] = {'zero_burned.mp3',}, -- Touch Fire
    [CHAR_SOUND_OOOF] = 'zero_oof.mp3',
    [CHAR_SOUND_OOOF2] = 'zero_oof.mp3', -- Landing After a Bonk + Thrown out of level
    [CHAR_SOUND_PUNCH_HOO] = {'zero_yaa.mp3',}, -- Kick
    [CHAR_SOUND_PUNCH_WAH] = 'zero_ha.mp3', --2nd Punch
    [CHAR_SOUND_PUNCH_YAH] = 'zero_ya.mp3', -- 1st Punch
    [CHAR_SOUND_SNORING1] = 'zero_hya.mp3',
    [CHAR_SOUND_SNORING2] = 'zero_hiya.mp3',
    [CHAR_SOUND_SNORING3] = {'zero_mhx_hya.mp3'},
    [CHAR_SOUND_SO_LONGA_BOWSER] = {'zero_mhx_takethis.mp3'}, --Bowser Throw
    [CHAR_SOUND_TWIRL_BOUNCE] = {'zero_hya.mp3'}, -- Boing
    [CHAR_SOUND_UH] = 'zero_oof.mp3', --Drop off of ledge
    [CHAR_SOUND_UH2] = {'zero_mhx_ha.mp3',}, -- Throw Object (?) + Quick get up ledge
    [CHAR_SOUND_UH2_2] = 'zero_phew.mp3', -- Landing after Long Jump
    [CHAR_SOUND_WAAAOOOW] = 'zero_mhx_death.mp3', -- Falling
    [CHAR_SOUND_WAH2] = 'zero_ya.mp3',
    [CHAR_SOUND_WHOA] = 'zero_phew.mp3', -- Ledge Grab
    [CHAR_SOUND_YAHOO] = {'zero_mhx_hya.mp3'}, -- Long Jump
    [CHAR_SOUND_YAHOO_WAHA_YIPPEE] = {'zero_hiya2.mp3', 'zero_hya2.mp3'}, -- 3rd Jump(s)
    [CHAR_SOUND_YAH_WAH_HOO] = {'zero_mhx_ha.mp3', 'zero_ha.mp3'}, -- 1st Jump(s)
}



VILE_CUSTOM_VOICETABLE = {
    [CHAR_SOUND_ATTACKED] = {'vile_mhx_dmg.mp3', 'vile_mhx_dmg2.mp3'},
    [CHAR_SOUND_DOH] = 'vile_oof.mp3', -- Bonk into walls
    [CHAR_SOUND_DYING] = {'vile_choke.mp3'},
    [CHAR_SOUND_EEUH] = {'vile_mhx_uh.mp3',}, -- Slow Get up from ledge
    [CHAR_SOUND_GROUND_POUND_WAH] = {'vile_ha.mp3'},
    [CHAR_SOUND_HAHA] = 'vile_haha.mp3', -- Landing after backflip
    [CHAR_SOUND_HAHA_2] = 'vile_hahahaa.mp3', -- Landing on Water after a fall
    [CHAR_SOUND_HERE_WE_GO] = {'vile_ahahaha.mp3',}, -- Star Get + Obtaining Power-up
    [CHAR_SOUND_HOOHOO] = 'vile_hiya.mp3', -- 2nd Jump + Dive Attack
    [CHAR_SOUND_HRMM] = 'vile_mhx_grunt2.mp3', -- Object Pick-up
    [CHAR_SOUND_LETS_A_GO] = 'vile_letshavesomefun.mp3', -- Level Select
    [CHAR_SOUND_MAMA_MIA] = 'vile_notdoneyet.mp3', -- Getting up after thrown out of level
    [CHAR_SOUND_ON_FIRE] = {'vile_ugh.mp3',}, -- Touch Fire
    [CHAR_SOUND_OOOF] = 'vile_mhx_dmg.mp3',
    [CHAR_SOUND_OOOF2] = 'vile_mhx_dmg2.mp3', -- Landing After a Bonk + Thrown out of level
    [CHAR_SOUND_PUNCH_HOO] = {'vile_mhx_eatthis.mp3',}, -- Kick
    [CHAR_SOUND_PUNCH_WAH] = 'vile_mhx_takethis.mp3', --2nd Punch
    [CHAR_SOUND_PUNCH_YAH] = 'vile_mhx_grunt1.mp3', -- 1st Punch
    [CHAR_SOUND_SNORING1] = 'vile_mhx_here.mp3',
    [CHAR_SOUND_SNORING2] = 'vile_mhx_haa.mp3',
    [CHAR_SOUND_SO_LONGA_BOWSER] = {'vile_mhx_maniaclaugh.mp3'}, --Bowser Throw
    [CHAR_SOUND_TWIRL_BOUNCE] = {'vile_hahahaa.mp3'}, -- Boing
    [CHAR_SOUND_UH] = 'vile_oof.mp3', --Drop off of ledge
    [CHAR_SOUND_UH2] = {'vile_mhx_grunt1.mp3',}, -- Throw Object (?) + Quick get up ledge
    [CHAR_SOUND_UH2_2] = 'vile_mhx_uh.mp3', -- Landing after Long Jump
    [CHAR_SOUND_WAAAOOOW] = 'vile_fall.mp3', -- Falling
    [CHAR_SOUND_WAH2] = 'vile_mhx_grunt1.mp3',
    [CHAR_SOUND_WHOA] = 'vile_mhx_uh.mp3', -- Ledge Grab
    [CHAR_SOUND_YAHOO] = {'vile_hiya.mp3',}, -- Long Jump
    [CHAR_SOUND_YAHOO_WAHA_YIPPEE] = {'vile_yeah.mp3', 'vile_hahahaa.mp3'}, -- 3rd Jump(s)
    [CHAR_SOUND_YAH_WAH_HOO] = {'vile_mhx_grunt1.mp3', 'vile_mhx_grunt2.mp3', 'vile_mhx_atk1.mp3'}, -- 1st Jump(s)
}


ALIA_CUSTOM_VOICETABLE = {
    [CHAR_SOUND_ATTACKED] = {'alia_ouch.mp3', 'alia_ouch.mp3'},
    [CHAR_SOUND_DOH] = 'alia_ouch.mp3', -- Bonk into walls
    [CHAR_SOUND_DYING] = {'alia_please.mp3'},
    [CHAR_SOUND_EEUH] = {'alia_oof.mp3',}, -- Slow Get up from ledge
    [CHAR_SOUND_GAME_OVER] = {'silent.mp3'},
    [CHAR_SOUND_GROUND_POUND_WAH] = {'alia_ya.mp3'},
    [CHAR_SOUND_HAHA] = 'alia_ya.mp3', -- Landing after backflip
    [CHAR_SOUND_HAHA_2] = 'alia_yay.mp3', -- Landing on Water after a fall
    [CHAR_SOUND_HELLO] = 'silent.mp3',
    [CHAR_SOUND_HERE_WE_GO] = {'alia_missionaccomplished.mp3',}, -- Star Get + Obtaining Power-up
    [CHAR_SOUND_HOOHOO] = 'alia_haa.mp3', -- 2nd Jump + Dive Attack
    [CHAR_SOUND_HRMM] = 'alia_hmm.mp3', -- Object Pick-up
    [CHAR_SOUND_IMA_TIRED] = 'silent.mp3',
    [CHAR_SOUND_LETS_A_GO] = 'alia_letsgetem.mp3', -- Level Select
    [CHAR_SOUND_MAMA_MIA] = 'alia_wontgiveup.mp3', -- Getting up after thrown out of level
    [CHAR_SOUND_ON_FIRE] = {'alia_fall.mp3',}, -- Touch Fire
    [CHAR_SOUND_OOOF] = 'alia_oof.mp3',
    [CHAR_SOUND_OOOF2] = 'alia_ouch.mp3', -- Landing After a Bonk + Thrown out of level
    [CHAR_SOUND_PANTING] = {'silent.mp3',}, -- Low Health
    [CHAR_SOUND_PANTING_COLD] = 'silent.mp3',
    [CHAR_SOUND_PRESS_START_TO_PLAY] = {'silent.mp3', 'silent.mp3'},
    [CHAR_SOUND_PUNCH_HOO] = {'alia_ya.mp3',}, -- Kick
    [CHAR_SOUND_PUNCH_WAH] = 'alia_ha.mp3', --2nd Punch
    [CHAR_SOUND_PUNCH_YAH] = 'alia_hmm.mp3', -- 1st Punch
    [CHAR_SOUND_SNORING1] = 'silent.mp3',
    [CHAR_SOUND_SNORING2] = 'silent.mp3',
    [CHAR_SOUND_SNORING3] = {'silent.mp3', 'silent.mp3'},
    [CHAR_SOUND_SO_LONGA_BOWSER] = {'alia_heregoesnothing.mp3'}, --Bowser Throw
    [CHAR_SOUND_TWIRL_BOUNCE] = {'alia_hahaa.mp3'}, -- Boing
    [CHAR_SOUND_UH] = 'alia_oof.mp3', --Drop off of ledge
    [CHAR_SOUND_UH2] = {'alia_ya.mp3',}, -- Throw Object (?) + Quick get up ledge
    [CHAR_SOUND_UH2_2] = 'alia_hmm.mp3', -- Landing after Long Jump
    [CHAR_SOUND_WAAAOOOW] = 'alia_fall.mp3', -- Falling
    [CHAR_SOUND_WAH2] = 'alia_ha.mp3',
    [CHAR_SOUND_WHOA] = 'alia_hmm.mp3', -- Ledge Grab
    [CHAR_SOUND_YAHOO] = {'alia_haa.mp3',}, -- Long Jump
    [CHAR_SOUND_YAHOO_WAHA_YIPPEE] = {'alia_hahaa.mp3', 'alia_yaaaa.mp3'}, -- 3rd Jump(s)
    [CHAR_SOUND_YAH_WAH_HOO] = {'alia_ha.mp3', 'alia_ha2.mp3'}, -- 1st Jump(s)
    [CHAR_SOUND_YAWNING] = 'silent.mp3',
}

-- Rest of code not executed of CS is loaded
if _G.charSelectExists then return 0 end

-- Agent X's new sounds code

local TYPE_STRING = "string"
local TYPE_USERDATA = "userdata"
local TYPE_TABLE = "table"

local type = type
local audio_sample_stop = audio_sample_stop
local audio_sample_load = audio_sample_load
local audio_sample_play = audio_sample_play
local math_random = math.random
local is_game_paused = is_game_paused

local function check_sound_exists(sound)
    if sound == nil then return false end
    local t = type(sound)
    if t == TYPE_USERDATA and sound._pointer ~= nil then
        return true
    elseif t == TYPE_STRING then
        return mod_file_exists("sound/" .. sound)
    end
    return false
end

local playerSample = {}
for i = 0, MAX_PLAYERS - 1 do
    playerSample[i] = nil
end

function character_get_voice(m)
    local s = gPlayerSyncTable[m.playerIndex]
    if not s or not s.enable_model or not enable_sounds then return nil end

    if s.character == "x" then
        if s.x_is_alia == 1 then
            return ALIA_CUSTOM_VOICETABLE
        end
        return X_CUSTOM_VOICETABLE

    elseif s.character == "zero" then
        return ZERO_CUSTOM_VOICETABLE

    elseif s.character == "vile" then
        return VILE_CUSTOM_VOICETABLE
    end

    return nil
end

local function custom_character_sound(m, sound)
    local index = m.playerIndex

    local s = gPlayerSyncTable[index]

    if s.character == "none" then
        return
    end

    if check_sound_exists(playerSample[index]) and type(playerSample[index]) ~= TYPE_STRING then
        audio_sample_stop(playerSample[index])
    end

    -- get the voice table
    local voiceTable = character_get_voice(m)
    if voiceTable == nil then return end
    -- load samples that haven't been loaded
    for voice, name in pairs(voiceTable) do
        if check_sound_exists(voiceTable[voice]) and type(voiceTable[voice]) == "string" then
            local load = audio_sample_load(name)
            if load ~= nil then
                voiceTable[voice] = load
            end
        end
    end

    -- get the sample to play
    local voice = voiceTable[sound]
    if voice == nil then return NO_SOUND end
    playerSample[index] = voice
    -- if there's no pointer then it must be a sound clip table
    if voice._pointer == nil and type(voice) ~= TYPE_STRING then
        -- run through each sample and load in any samples that haven't been loaded
        for i, name in pairs(voice) do
            if check_sound_exists(voice[i]) and type(voice[i]) == "string" then
                local load = audio_sample_load(name)
                if load ~= nil then
                    voice[i] = load
                end
            end
        end
        if #voice ~= 0 then
            -- choose a random sample
            playerSample[index] = voice[math_random(#voice)]
        end
    end

    -- Play the sample
    if check_sound_exists(playerSample[index]) then
        if sound == CHAR_SOUND_SNORING1 or sound == CHAR_SOUND_SNORING2 or sound == CHAR_SOUND_SNORING3 then
            audio_sample_play(playerSample[index], m.pos, 0.5)
        else
            audio_sample_play(playerSample[index], m.pos, 1.0)
        end
        return NO_SOUND
    end
end

local function stop_all_custom_character_sounds()
    for i = 0, MAX_PLAYERS - 1 do
        local sample = playerSample[i]
        if check_sound_exists(sample) and type(sample) ~= TYPE_STRING then
            audio_sample_stop(sample)
        end
    end
end

local function update()
    if is_game_paused() then
        stop_all_custom_character_sounds()
    end
end


hook_event(HOOK_UPDATE, update)
hook_event(HOOK_ON_LEVEL_INIT, stop_all_custom_character_sounds)
hook_event(HOOK_CHARACTER_SOUND, custom_character_sound)