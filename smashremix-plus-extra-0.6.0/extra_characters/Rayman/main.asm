// Rayman.asm - minimal action/animation mapping to prevent crashes
// Rayman is a MARIO clone with 36 custom animations. Previously main.asm was empty,
// so the game used base Mario animations on Rayman's custom model for every action,
// which crashes on actions where the bone layout differs. Map all available
// custom anims and keep everything else on base Mario data (-1).

scope Rayman {

    insert SPARKLE_, "moveset/SPARKLE.bin"; Moveset.GO_TO(SPARKLE_)
    insert SHIELD_BREAK_, "moveset/SHIELD_BREAK.bin"; Moveset.GO_TO(SPARKLE_)
    insert STUN_, "moveset/STUN.bin"; Moveset.GO_TO(STUN_) // loops
    insert SLEEP_, "moveset/SLEEP.bin"; Moveset.GO_TO(SLEEP_) // loops

    // Locomotion / grounded
    Character.edit_action_parameters(RAYMAN, Action.Idle,                  File.GOEMON_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.Entry,                 File.GOEMON_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.ReviveWait,            File.GOEMON_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(RAYMAN, 0x06,                         File.GOEMON_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.Walk1,                 File.RAYMAN_ANIM_WALK1,                  -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.Walk2,                 File.RAYMAN_ANIM_WALK2,                  -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.Walk3,                 File.RAYMAN_ANIM_WALK3,                  -1,                         -1)
    Character.edit_action_parameters(RAYMAN, 0x0E,                         File.RAYMAN_ANIM_WALK_END,               -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.Dash,                  File.RAYMAN_ANIM_DASH,                   -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.Run,                   File.RAYMAN_ANIM_RUN,                    -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.RunBrake,              File.RAYMAN_ANIM_RUN_BRAKE,              -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.Turn,                  File.RAYMAN_ANIM_TURN,                   -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.TurnRun,               File.RAYMAN_ANIM_RUN_TURN,               -1,                         -1)

    // Air / jump / fall
    Character.edit_action_parameters(RAYMAN, Action.JumpSquat,             File.RAYMAN_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.ShieldJumpSquat,       File.RAYMAN_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.JumpF,                 File.RAYMAN_ANIM_JUMP_F,                 jump,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.JumpB,                 File.RAYMAN_ANIM_JUMP_B,                 jump,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.JumpAerialF,           File.RAYMAN_ANIM_JUMP_AF,                jump_aerial,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.JumpAerialB,           File.RAYMAN_ANIM_JUMP_AB,                jump_aerial,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.Fall,                  File.RAYMAN_ANIM_FALL,                   -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.FallAerial,            File.RAYMAN_ANIM_FALL_AIR,               -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.FallSpecial,           File.RAYMAN_ANIM_FALL_SPECIAL,           -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.LandingLight,          File.RAYMAN_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.LandingHeavy,          File.RAYMAN_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.Pass,                  File.RAYMAN_ANIM_PASS,                   -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.ShieldDrop,            File.RAYMAN_ANIM_PASS,                   -1,                         -1)
    Character.edit_action_parameters(RAYMAN,   0xDC,                   -1,                         jab3,                 -1)
    Character.edit_action_parameters(RAYMAN,   0xDF,                   -1,                         neutral_b,                 -1)
    Character.edit_action_parameters(RAYMAN,   0xE0,                   -1,                         neutral_b,                    -1)
    Character.edit_action_parameters(RAYMAN,   0xE3,                   -1,                         tornado,                    -1)
    Character.edit_action_parameters(RAYMAN,   0xE4,                   -1,                        tornado,                    -1)
    Character.edit_action_parameters(RAYMAN, Action.CliffCatch,        -1,                   cliffcatch,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.CliffAttackQuick2,        -1,                   cliffattackquick2,                         -1)

    // Crouch / teeter
    Character.edit_action_parameters(RAYMAN, Action.Crouch,                File.RAYMAN_ANIM_CROUCH,                 -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.CrouchIdle,            File.RAYMAN_ANIM_CROUCH_IDLE,            -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.CrouchEnd,             File.RAYMAN_ANIM_CROUCH_END,             -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.Teeter,                File.RAYMAN_ANIM_TEETER,                 -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.TeeterStart,           File.RAYMAN_ANIM_TEETER_START,           -1,                         -1)

    // Downed / damage-adjacent (only what we have custom anims for)
    Character.edit_action_parameters(RAYMAN, Action.DownBounceU,           File.RAYMAN_ANIM_DOWNBOUNCE_U,           -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.DownStandU,            File.RAYMAN_ANIM_DOWNSTAND_U,            -1,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.Tech,                  -1,                   tech,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.TechB,                  -1,                   tech,                         -1)
    Character.edit_action_parameters(RAYMAN, Action.TechF,                  -1,                   techf,                         -1)
    Character.edit_action_parameters(RAYMAN,    Action.ShieldBreak,     -1,                         SHIELD_BREAK_,               -1)
    Character.edit_action_parameters(RAYMAN,    Action.ShieldBreakFall,     -1,                         SPARKLE,               -1)
    Character.edit_action_parameters(RAYMAN,    Action.Stun,            File.GOEMON_STUN,           STUN_,                       -1)
    Character.edit_action_parameters(RAYMAN,    Action.Sleep,           File.GOEMON_STUN,           SLEEP_,                     -1)
    Character.edit_action_parameters(RAYMAN,    Action.Taunt,           File.GOEMON_TAUNT,          Goemon.TAUNT,                      -1)

    Character.edit_menu_action_parameters(RAYMAN, 0x1,            File.RAYMAN_ANIM_VICTORY1,        noherewego,                         -1)
    Character.edit_menu_action_parameters(RAYMAN, 0x2,            File.RAYMAN_ANIM_VICTORY2,        noherewego,                         -1)
    Character.edit_menu_action_parameters(RAYMAN, 0x3,            File.RAYMAN_ANIM_CSS,             noherewego,                         -1)
    Character.edit_menu_action_parameters(RAYMAN, 0x4,            File.RAYMAN_ANIM_CSS,             -1,                         -1)
    Character.edit_menu_action_parameters(RAYMAN, 0x5,            File.RAYMAN_ANIM_CLAP,            -1,                         -1)
    Character.edit_menu_action_parameters(RAYMAN, 0x9,            File.RAYMAN_ANIM_PUPPET_FALL,     -1,                         -1)
    Character.edit_menu_action_parameters(RAYMAN, 0xA,            File.RAYMAN_ANIM_PUPPET_REVIVE,   -1,                         -1)
    Character.edit_menu_action_parameters(RAYMAN, 0xD,            File.RAYMAN_ANIM_1P_POSE,         -1,                         -1)
    Character.edit_menu_action_parameters(RAYMAN, 0xE,            File.RAYMAN_ANIM_1P_CPU_POSE,     -1,                         -1)

    // Set menu zoom size.
    Character.table_patch_start(menu_zoom, Character.id.RAYMAN, 0x4)
    float32 1.10
    OS.patch_end()

    // Skip base-Mario entry script (custom model has no matching entry choreography).
    Character.table_patch_start(entry_script, Character.id.RAYMAN, 0x4)
    dw 0x8013DD68
    OS.patch_end()

    // Crowd chant (CHANT.aifc). Must be 0x2 with dh, matching all other characters.
    Character.table_patch_start(crowd_chant_fgm, Character.id.RAYMAN, 0x2)
    dh FGM.CHANT
    OS.patch_end()
}
