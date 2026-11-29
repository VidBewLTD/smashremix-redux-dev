// Goat.asm - minimal action/animation mapping to prevent crashes
// Goat is a MARIO clone with 36 custom animations. Previously main.asm was empty,
// so the game used base Mario animations on Goat's custom model for every action,
// which crashes on actions where the bone layout differs. Map all available
// custom anims and keep everything else on base Mario data (-1).

scope Goat {

    insert SPARKLE_, "moveset/SPARKLE.bin"; Moveset.GO_TO(SPARKLE_)
    insert SHIELD_BREAK_, "moveset/SHIELD_BREAK.bin"; Moveset.GO_TO(SPARKLE_)
    insert STUN_, "moveset/STUN.bin"; Moveset.GO_TO(STUN_) // loops
    insert SLEEP_, "moveset/SLEEP.bin"; Moveset.GO_TO(SLEEP_) // loops

    // Locomotion / grounded
    Character.edit_action_parameters(GOAT, Action.Idle,                  File.GOEMON_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.Entry,                 File.GOEMON_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.ReviveWait,            File.GOEMON_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(GOAT, 0x06,                         File.GOEMON_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.Walk1,                 File.GOAT_ANIM_WALK1,                  -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.Walk2,                 File.GOAT_ANIM_WALK2,                  -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.Walk3,                 File.GOAT_ANIM_WALK3,                  -1,                         -1)
    Character.edit_action_parameters(GOAT, 0x0E,                         File.GOAT_ANIM_WALK_END,               -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.Dash,                  File.GOAT_ANIM_DASH,                   -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.Run,                   File.GOAT_ANIM_RUN,                    -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.RunBrake,              File.GOAT_ANIM_RUN_BRAKE,              -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.Turn,                  File.GOAT_ANIM_TURN,                   -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.TurnRun,               File.GOAT_ANIM_RUN_TURN,               -1,                         -1)

    // Air / jump / fall
    Character.edit_action_parameters(GOAT, Action.JumpSquat,             File.GOAT_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.ShieldJumpSquat,       File.GOAT_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.JumpF,                 File.GOAT_ANIM_JUMP_F,                 jump,                         -1)
    Character.edit_action_parameters(GOAT, Action.JumpB,                 File.GOAT_ANIM_JUMP_B,                 jump,                         -1)
    Character.edit_action_parameters(GOAT, Action.JumpAerialF,           File.GOAT_ANIM_JUMP_AF,                jump_aerial,                         -1)
    Character.edit_action_parameters(GOAT, Action.JumpAerialB,           File.GOAT_ANIM_JUMP_AB,                jump_aerial,                         -1)
    Character.edit_action_parameters(GOAT, Action.Fall,                  File.GOAT_ANIM_FALL,                   -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.FallAerial,            File.GOAT_ANIM_FALL_AIR,               -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.FallSpecial,           File.GOAT_ANIM_FALL_SPECIAL,           -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.LandingLight,          File.GOAT_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.LandingHeavy,          File.GOAT_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.Pass,                  File.GOAT_ANIM_PASS,                   -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.ShieldDrop,            File.GOAT_ANIM_PASS,                   -1,                         -1)
    Character.edit_action_parameters(GOAT,   0xDC,                   -1,                         jab3,                 -1)
    Character.edit_action_parameters(GOAT,   0xDF,                   -1,                         neutral_b,                 -1)
    Character.edit_action_parameters(GOAT,   0xE0,                   -1,                         neutral_b,                    -1)
    Character.edit_action_parameters(GOAT,   0xE3,                   -1,                         tornado,                    -1)
    Character.edit_action_parameters(GOAT,   0xE4,                   -1,                        tornado,                    -1)
    Character.edit_action_parameters(GOAT, Action.CliffCatch,        -1,                   cliffcatch,                         -1)
    Character.edit_action_parameters(GOAT, Action.CliffAttackQuick2,        -1,                   cliffattackquick2,                         -1)

    // Crouch / teeter
    Character.edit_action_parameters(GOAT, Action.Crouch,                File.GOAT_ANIM_CROUCH,                 -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.CrouchIdle,            File.GOAT_ANIM_CROUCH_IDLE,            -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.CrouchEnd,             File.GOAT_ANIM_CROUCH_END,             -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.Teeter,                File.GOAT_ANIM_TEETER,                 -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.TeeterStart,           File.GOAT_ANIM_TEETER_START,           -1,                         -1)

    // Downed / damage-adjacent (only what we have custom anims for)
    Character.edit_action_parameters(GOAT, Action.DownBounceU,           File.GOAT_ANIM_DOWNBOUNCE_U,           -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.DownStandU,            File.GOAT_ANIM_DOWNSTAND_U,            -1,                         -1)
    Character.edit_action_parameters(GOAT, Action.Tech,                  -1,                   tech,                         -1)
    Character.edit_action_parameters(GOAT, Action.TechB,                  -1,                   tech,                         -1)
    Character.edit_action_parameters(GOAT, Action.TechF,                  -1,                   techf,                         -1)
    Character.edit_action_parameters(GOAT,    Action.ShieldBreak,     -1,                         SHIELD_BREAK_,               -1)
    Character.edit_action_parameters(GOAT,    Action.ShieldBreakFall,     -1,                         SPARKLE,               -1)
    Character.edit_action_parameters(GOAT,    Action.Stun,            File.GOEMON_STUN,           STUN_,                       -1)
    Character.edit_action_parameters(GOAT,    Action.Sleep,           File.GOEMON_STUN,           SLEEP_,                     -1)
    Character.edit_action_parameters(GOAT,    Action.Taunt,           File.GOEMON_TAUNT,          Goemon.TAUNT,                      -1)

    Character.edit_menu_action_parameters(GOAT, 0x1,            File.GOAT_ANIM_VICTORY1,        noherewego,                         -1)
    Character.edit_menu_action_parameters(GOAT, 0x2,            File.GOAT_ANIM_VICTORY2,        noherewego,                         -1)
    Character.edit_menu_action_parameters(GOAT, 0x3,            File.GOAT_ANIM_CSS,             noherewego,                         -1)
    Character.edit_menu_action_parameters(GOAT, 0x4,            File.GOAT_ANIM_CSS,             -1,                         -1)
    Character.edit_menu_action_parameters(GOAT, 0x5,            File.GOAT_ANIM_CLAP,            -1,                         -1)
    Character.edit_menu_action_parameters(GOAT, 0x9,            File.GOAT_ANIM_PUPPET_FALL,     -1,                         -1)
    Character.edit_menu_action_parameters(GOAT, 0xA,            File.GOAT_ANIM_PUPPET_REVIVE,   -1,                         -1)
    Character.edit_menu_action_parameters(GOAT, 0xD,            File.GOAT_ANIM_1P_POSE,         -1,                         -1)
    Character.edit_menu_action_parameters(GOAT, 0xE,            File.GOAT_ANIM_1P_CPU_POSE,     -1,                         -1)

    if {defined Character.CHARACTER_ADDED_LAMB} {
        Character.table_patch_start(variant_original, Character.id.GOAT, 0x4)
        dw      Character.id.LAMB // set The Lamb as original character (not Mario, who GOAT is a clone of)
        OS.patch_end()
    }

    // Set menu zoom size.
    Character.table_patch_start(menu_zoom, Character.id.GOAT, 0x4)
    float32 1.10
    OS.patch_end()

    // Skip base-Mario entry script (custom model has no matching entry choreography).
    Character.table_patch_start(entry_script, Character.id.GOAT, 0x4)
    dw 0x8013DD68
    OS.patch_end()

    // Crowd chant (CHANT.aifc). Must be 0x2 with dh, matching all other characters.
    Character.table_patch_start(crowd_chant_fgm, Character.id.GOAT, 0x2)
    dh FGM.CHANT
    OS.patch_end()
}
