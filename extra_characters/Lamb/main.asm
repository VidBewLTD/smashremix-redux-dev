// Lamb.asm - minimal action/animation mapping to prevent crashes
// Lamb is a MARIO clone with 36 custom animations. Previously main.asm was empty,
// so the game used base Mario animations on Lamb's custom model for every action,
// which crashes on actions where the bone layout differs. Map all available
// custom anims and keep everything else on base Mario data (-1).

scope Lamb {

    insert SPARKLE_, "moveset/SPARKLE.bin"; Moveset.GO_TO(SPARKLE_)
    insert SHIELD_BREAK_, "moveset/SHIELD_BREAK.bin"; Moveset.GO_TO(SPARKLE_)
    insert STUN_, "moveset/STUN.bin"; Moveset.GO_TO(STUN_) // loops
    insert SLEEP_, "moveset/SLEEP.bin"; Moveset.GO_TO(SLEEP_) // loops

    // Locomotion / grounded
    Character.edit_action_parameters(LAMB, Action.Idle,                  File.GOEMON_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.Entry,                 File.GOEMON_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.ReviveWait,            File.GOEMON_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(LAMB, 0x06,                         File.GOEMON_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.Walk1,                 File.LAMB_ANIM_WALK1,                  -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.Walk2,                 File.LAMB_ANIM_WALK2,                  -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.Walk3,                 File.LAMB_ANIM_WALK3,                  -1,                         -1)
    Character.edit_action_parameters(LAMB, 0x0E,                         File.LAMB_ANIM_WALK_END,               -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.Dash,                  File.LAMB_ANIM_DASH,                   -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.Run,                   File.LAMB_ANIM_RUN,                    -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.RunBrake,              File.LAMB_ANIM_RUN_BRAKE,              -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.Turn,                  File.LAMB_ANIM_TURN,                   -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.TurnRun,               File.LAMB_ANIM_RUN_TURN,               -1,                         -1)

    // Air / jump / fall
    Character.edit_action_parameters(LAMB, Action.JumpSquat,             File.LAMB_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.ShieldJumpSquat,       File.LAMB_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.JumpF,                 File.LAMB_ANIM_JUMP_F,                 jump,                         -1)
    Character.edit_action_parameters(LAMB, Action.JumpB,                 File.LAMB_ANIM_JUMP_B,                 jump,                         -1)
    Character.edit_action_parameters(LAMB, Action.JumpAerialF,           File.LAMB_ANIM_JUMP_AF,                jump_aerial,                         -1)
    Character.edit_action_parameters(LAMB, Action.JumpAerialB,           File.LAMB_ANIM_JUMP_AB,                jump_aerial,                         -1)
    Character.edit_action_parameters(LAMB, Action.Fall,                  File.LAMB_ANIM_FALL,                   -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.FallAerial,            File.LAMB_ANIM_FALL_AIR,               -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.FallSpecial,           File.LAMB_ANIM_FALL_SPECIAL,           -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.LandingLight,          File.LAMB_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.LandingHeavy,          File.LAMB_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.Pass,                  File.LAMB_ANIM_PASS,                   -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.ShieldDrop,            File.LAMB_ANIM_PASS,                   -1,                         -1)
    Character.edit_action_parameters(LAMB,   0xDC,                   -1,                         jab3,                 -1)
    Character.edit_action_parameters(LAMB,   0xDF,                   -1,                         neutral_b,                 -1)
    Character.edit_action_parameters(LAMB,   0xE0,                   -1,                         neutral_b,                    -1)
    Character.edit_action_parameters(LAMB,   0xE3,                   -1,                         tornado,                    -1)
    Character.edit_action_parameters(LAMB,   0xE4,                   -1,                        tornado,                    -1)
    Character.edit_action_parameters(LAMB, Action.CliffCatch,        -1,                   cliffcatch,                         -1)
    Character.edit_action_parameters(LAMB, Action.CliffAttackQuick2,        -1,                   cliffattackquick2,                         -1)

    // Crouch / teeter
    Character.edit_action_parameters(LAMB, Action.Crouch,                File.LAMB_ANIM_CROUCH,                 -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.CrouchIdle,            File.LAMB_ANIM_CROUCH_IDLE,            -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.CrouchEnd,             File.LAMB_ANIM_CROUCH_END,             -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.Teeter,                File.LAMB_ANIM_TEETER,                 -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.TeeterStart,           File.LAMB_ANIM_TEETER_START,           -1,                         -1)

    // Downed / damage-adjacent (only what we have custom anims for)
    Character.edit_action_parameters(LAMB, Action.DownBounceU,           File.LAMB_ANIM_DOWNBOUNCE_U,           -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.DownStandU,            File.LAMB_ANIM_DOWNSTAND_U,            -1,                         -1)
    Character.edit_action_parameters(LAMB, Action.Tech,                  -1,                   tech,                         -1)
    Character.edit_action_parameters(LAMB, Action.TechB,                  -1,                   tech,                         -1)
    Character.edit_action_parameters(LAMB, Action.TechF,                  -1,                   techf,                         -1)
    Character.edit_action_parameters(LAMB,    Action.ShieldBreak,     -1,                         SHIELD_BREAK_,               -1)
    Character.edit_action_parameters(LAMB,    Action.ShieldBreakFall,     -1,                         SPARKLE,               -1)
    Character.edit_action_parameters(LAMB,    Action.Stun,            File.GOEMON_STUN,           STUN_,                       -1)
    Character.edit_action_parameters(LAMB,    Action.Sleep,           File.GOEMON_STUN,           SLEEP_,                     -1)
    Character.edit_action_parameters(LAMB,    Action.Taunt,           File.GOEMON_TAUNT,          Goemon.TAUNT,                      -1)

    Character.edit_menu_action_parameters(LAMB, 0x1,            File.LAMB_ANIM_VICTORY1,        noherewego,                         -1)
    Character.edit_menu_action_parameters(LAMB, 0x2,            File.LAMB_ANIM_VICTORY2,        noherewego,                         -1)
    Character.edit_menu_action_parameters(LAMB, 0x3,            File.LAMB_ANIM_CSS,             noherewego,                         -1)
    Character.edit_menu_action_parameters(LAMB, 0x4,            File.LAMB_ANIM_CSS,             -1,                         -1)
    Character.edit_menu_action_parameters(LAMB, 0x5,            File.LAMB_ANIM_CLAP,            -1,                         -1)
    Character.edit_menu_action_parameters(LAMB, 0x9,            File.LAMB_ANIM_PUPPET_FALL,     -1,                         -1)
    Character.edit_menu_action_parameters(LAMB, 0xA,            File.LAMB_ANIM_PUPPET_REVIVE,   -1,                         -1)
    Character.edit_menu_action_parameters(LAMB, 0xD,            File.LAMB_ANIM_1P_POSE,         -1,                         -1)
    Character.edit_menu_action_parameters(LAMB, 0xE,            File.LAMB_ANIM_1P_CPU_POSE,     -1,                         -1)

    scope DPad {
        constant LEFT(Character.id.NONE)

        if {defined Character.CHARACTER_ADDED_GOAT} {
            constant UP(Character.id.GOAT)
        } else {
            constant UP(Character.id.NONE)
        }

        constant RIGHT(Character.id.NONE)

        constant DOWN(Character.id.NONE)
    }

    Character.table_patch_start(variants, Character.id.LAMB, 0x4)
    db      DPad.UP    // set as SPECIAL variant for GOAT
    db      DPad.DOWN
    db      DPad.LEFT
    db      DPad.RIGHT
    OS.patch_end()

    // Set menu zoom size.
    Character.table_patch_start(menu_zoom, Character.id.LAMB, 0x4)
    float32 1.10
    OS.patch_end()

    // Skip base-Mario entry script (custom model has no matching entry choreography).
    Character.table_patch_start(entry_script, Character.id.LAMB, 0x4)
    dw 0x8013DD68
    OS.patch_end()

    // Crowd chant (CHANT.aifc). Must be 0x2 with dh, matching all other characters.
    Character.table_patch_start(crowd_chant_fgm, Character.id.LAMB, 0x2)
    dh FGM.CHANT
    OS.patch_end()
}
