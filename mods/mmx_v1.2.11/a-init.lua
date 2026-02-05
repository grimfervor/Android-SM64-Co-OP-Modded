-- MODELS
E_model_charge_pre = smlua_model_util_get_id("charge_pre_geo")
E_model_charge2 = smlua_model_util_get_id("charge2_geo")
E_model_charge2_front = smlua_model_util_get_id("charge2_front_geo")
E_model_charge2_back = smlua_model_util_get_id("charge2_back_geo")
E_model_charge3_front_lightarmor = smlua_model_util_get_id("charge3_front_lightarmor_geo")
E_model_charge3_back_lightarmor = smlua_model_util_get_id("charge3_back_lightarmor_geo")
E_model_energy_charge1 = smlua_model_util_get_id("energy_charge1_geo")
E_model_energy_charge2 = smlua_model_util_get_id("energy_charge2_geo")
E_model_energy_charge3_lightarmor = smlua_model_util_get_id("energy_charge3_lightarmor_geo")
E_model_shot1 = smlua_model_util_get_id("shot1_geo")
E_model_shot2 = smlua_model_util_get_id("shot2_geo")
E_model_shot3 = smlua_model_util_get_id("shot3_geo")
E_model_shot3_particle = smlua_model_util_get_id("shot3_particle_geo")
E_model_shot_max = smlua_model_util_get_id("shot_max_geo")
E_model_giga_pink_shot = smlua_model_util_get_id("giga_pink_shot_geo")
E_model_shot3_ring = smlua_model_util_get_id("shot3_ring_geo")
E_model_shot_max_bubble = smlua_model_util_get_id("shot_max_bubble_geo")
E_model_shot_gaea_charged = smlua_model_util_get_id("shot_gaea_charged_geo")
E_model_shot_gaea_trail = smlua_model_util_get_id("shot_gaea_trail_geo")
E_model_shot_gaea_ring = smlua_model_util_get_id("shot_gaea_ring_geo")
E_model_shot_gaea_weak = smlua_model_util_get_id("gaea_shot_weak_geo")
E_model_shot_shadow_shuriken = smlua_model_util_get_id("shadow_shuriken_geo")
E_model_wallspark = smlua_model_util_get_id("wallspark_geo")
E_model_shot_dmg = smlua_model_util_get_id("shot_dmg_geo")
E_model_saber_dmg = smlua_model_util_get_id("saber_dmg_geo")
E_model_vulcan_shot = smlua_model_util_get_id("vulcan_shot_geo")
E_model_cannon_shot = smlua_model_util_get_id("cannon_shot_geo")
E_model_leg_napalm = smlua_model_util_get_id("leg_napalm_geo")
E_model_leg_fire_bomb = smlua_model_util_get_id("leg_fire_bomb_geo")
E_model_mmx_x_dash_fx = smlua_model_util_get_id("x_dash_fx_geo")
E_model_mmx_zero_dash_fx = smlua_model_util_get_id("zero_dash_fx_geo")
E_model_mmx_vile_dash_fx = smlua_model_util_get_id("vile_dash_fx_geo")
E_model_gfx_flame = smlua_model_util_get_id("gfx_flame_geo")

-- SOUNDS
SOUND_X_CHARGE = audio_sample_load("x_charge.mp3")
SOUND_X_LAND = audio_sample_load("x_land.mp3")
SOUND_X_DASH = audio_sample_load("x_dash.mp3")
SOUND_X_WALLHIT = audio_sample_load("x_wallhit.mp3")
SOUND_X_WALLKICK = audio_sample_load("x_wallkick.mp3")
SOUND_ALIA_WALLKICK = audio_sample_load("alia_wallkick.mp3")
SOUND_X_SHOT1 = audio_sample_load("x_shot1.mp3")
SOUND_X_SHOT2 = audio_sample_load("x_shot2.mp3")
SOUND_X_SHOT3 = audio_sample_load("x_shot3.mp3")
SOUND_X_SHOT_MAX = audio_sample_load("x_shot_max.mp3")
SOUND_X_CHARGE_BEGIN = audio_sample_load("x_charge_begin.mp3")
SOUND_X_CHARGE_LOOP = audio_sample_load("x_charge_loop.mp3")
SOUND_X_CHARGE_MAX_BEGIN = audio_sample_load("x_charge_max_begin.mp3")
SOUND_X_CHARGE_MAX_LOOP = audio_sample_load("x_charge_max_loop.mp3")
SOUND_X_GIGA_CHARGE_HOLD = audio_sample_load("x_giga_charge_hold.mp3")
SOUND_X_JUMP = audio_sample_load("x_sfx_jump.mp3")
SOUND_X_GAEA_GIGA1 = audio_sample_load("x_gaea_giga1.mp3")
SOUND_X_GAEA_GIGA2 = audio_sample_load("x_gaea_giga2.mp3")
SOUND_X_SHADOW_SABER = audio_sample_load("shadow_saber.mp3")
SOUND_X_SHADOW_GIGA_MAIN = audio_sample_load("shadowgiga_main.mp3")
SOUND_X_SHADOW_GIGA_BG = audio_sample_load("shadowgiga_bg.mp3")
SOUND_X_SHADOW_SHURIKEN = audio_sample_load("shadow_shuriken.mp3")

SOUND_SHOT_HIT = audio_sample_load("shot_hit.mp3")
SOUND_CLANK_HIT = audio_sample_load("clank_hit.mp3")
SOUND_SHOT_DESTROY = audio_sample_load("shot_destroy.mp3")

SOUND_VILE_SHOT = audio_sample_load("vile_shot.mp3")
SOUND_VILE_CANNON = audio_sample_load("vile_cannon.mp3")
SOUND_VILE_STEP = audio_sample_load("vile_step.mp3")
SOUND_VILE_JUMP = audio_sample_load("vile_sfx_jump.mp3")
SOUND_VILE_NAPALM_SHOT = audio_sample_load("vile_napalm_shot.mp3")
SOUND_VILE_NAPALM_EXPLODE = audio_sample_load("vile_napalm_explode.mp3")
SOUND_VILE_DASH = audio_sample_load("vile_dash.mp3")
SOUND_VILEMK2_FLAMEROUND = audio_sample_load("vilemk2_flameround.mp3")
SOUND_VILEMK2_DASH = audio_sample_load("vilemk2_dash.mp3")

SOUND_ZERO_RAIKOUSEN = audio_sample_load("zero_raikousen.mp3")
SOUND_ZERO_SLASH1 = audio_sample_load("zero_slash1.mp3")
SOUND_ZERO_SLASH2 = audio_sample_load("zero_slash2.mp3")
SOUND_ZERO_SLASH3 = audio_sample_load("zero_slash3.mp3")
SOUND_ZERO_RYUENJIN = audio_sample_load("zero_ryuenjin.mp3")
SOUND_ZERO_DASH = audio_sample_load("zero_dash.mp3")
SOUND_ZERO_JUMP = audio_sample_load("zero_sfx_jump.mp3")
SOUND_ZERO_KICK_WALL = audio_sample_load("zero_kick_wall.mp3")
--SOUND_ZERO_HIT_WALL = audio_sample_load("zero_hit_wall.mp3")
SOUND_ZERO_SABER_HIT = audio_sample_load("zero_saber_hit.mp3")
SOUND_ZERO_SABER_DESTROY = audio_sample_load("saber_destroy.mp3")
SOUND_ZERO_HYOURETSUZAN_IMPACT = audio_sample_load("zero_hyouretsuzan_impact.mp3")
SOUND_ZERO_LAND = audio_sample_load("zero_land.mp3")
SOUND_ZERO_SENTSUIZAN_LAND = audio_sample_load("zero_sentsuizan_land.mp3")
SOUND_ZERO_REKKOHA = audio_sample_load("zero_rekkoha.mp3")

-- CONSTANTS
MODEL_Y_OFFSET = 31
MODEL_Y_OFFSET_ZERO = 33
DEFAULTHANDS_TABLE = {
    [ACT_JUMBO_STAR_CUTSCENE] = true,
    [ACT_STAR_DANCE_EXIT] = true,
    [ACT_STAR_DANCE_NO_EXIT] = true,
    [ACT_STAR_DANCE_WATER] = true,
    [ACT_END_PEACH_CUTSCENE] = true,
    [ACT_END_WAVING_CUTSCENE] = true,
}

GROUND_ACTIONS_TABLE = {
    [ACT_IDLE] = true,
    [ACT_WALKING] = true,
    [ACT_DECELERATING] = true,
    [ACT_BRAKING] = true,
    [ACT_BRAKING_STOP] = true,
    [ACT_TURNING_AROUND] = true,
    [ACT_PANTING] = true,
    [ACT_STANDING_AGAINST_WALL] = true,
    [ACT_CROUCHING] = true,
    [ACT_CROUCH_SLIDE] = true,
    [ACT_START_CROUCHING] = true,
    [ACT_STOP_CROUCHING] = true,
    [ACT_FREEFALL_LAND_STOP] = true,
    [ACT_JUMP_LAND] = true,
    [ACT_FREEFALL_LAND] = true,
}

GROUND_HOLD_ACTIONS_TABLE = {
    [ACT_HOLD_IDLE] = true,
    [ACT_HOLD_WALKING] = true,
    [ACT_HOLD_DECELERATING] = true,
}


HOOK_PROCESS_TRANSLATE_STAGE_MAT_OUT_OF_VIEW = 100
HOOK_PROCESS_TRANSLATE_MARIO_MAT_NEAR_CAMERA = 95
HOOK_PROCESS_TRANSLATE_OBJS_MATS_NEAR_CAMERA = 96
HOOK_PROCESS_TRANS_FX_ANCHOR = 129
HOOK_PROCESS_SAVE_RIGHTLEG_BOOST_MAT = 130
HOOK_PROCESS_SAVE_BACK_BOOST_MAT = 131
HOOK_PROCESS_PLAYER = 200
HOOK_RENDER_INVISIBLE = 71
HOOK_RENDER_NEAR_CAMERA = 72
HOOK_RENDER_RESTORE_FROM_NEAR_CAMERA = 73
HOOK_RENDER_SPEEDLINES = 174
HOOK_RENDER_FX_ANCHOR = 223


define_custom_obj_fields({
    oOwner = 's32',
    oShotType = 'f32',
    oOwnerChar = 's32',
    oShotInitOffset = 'f32',
    oShotInitRotPhase = 'f32',
    oShotDestroyNextFrame = 's32',
    oChargeSize = 'f32',
    -- Also used for light armor shot initial phase
    oChargeRot = 'f32',
    oChargeMinSize = 'f32',
    oChargeScaleDownFactor = 'f32',
    oChargeIndex = 's32',

    oDashIsGrounded = 's32',

    oFurthestHitbox = 's32',
    oSaberIndex = 's32',

    oMmxHealth = 'f32',
    oMmxInitialHealth = 'f32',
    oMmxHealthInitialized = 's32',
    oDestroyNextFrame = 's32',

    oHitboxGlobalIndex = 's32',
    oHitboxPositionIndex = 's32',
    oHitboxIsMultiHit = 's32',
    oHitboxDamage = 'f32',
    oHitboxType = 's32',
    oHitboxCanHitTimer = 's32',
    oHitboxWaitTimesBetweenHits = 's32',
    oHitboxHitstop = 's32',
    oHitboxPosX = 'f32',
    oHitboxPosY = 'f32',
    oHitboxPosZ = 'f32',
    oHitboxYaw = 'f32',
    oHitboxPitch = 'f32',
    oHitboxOgRadius = 'f32',
    oHitboxOgHeight = 'f32',
    oHitboxOgDownOffset = 'f32',
    oHitboxSizeMultiplier = 'f32',
    oHitboxInteractsWithOthers = 's32',

    oObjScaleX = 'f32',
    oObjScaleY = 'f32',
    oObjScaleZ = 'f32',
    oOgFlags = 'u32',


    oM00 = 'f32',
    oM01 = 'f32',
    oM02 = 'f32',
    oM03 = 'f32',
    oM10 = 'f32',
    oM11 = 'f32',
    oM12 = 'f32',
    oM13 = 'f32',
    oM20 = 'f32',
    oM21 = 'f32',
    oM22 = 'f32',
    oM23 = 'f32',
    oM30 = 'f32',
    oM31 = 'f32',
    oM32 = 'f32',
    oM33 = 'f32',
})