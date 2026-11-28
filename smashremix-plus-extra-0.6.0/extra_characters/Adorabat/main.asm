// Adorabat.asm - minimal action/animation mapping to prevent crashes
// Adorabat is a MARIO clone with 36 custom animations. Previously main.asm was empty,
// so the game used base Mario animations on Adorabat's custom model for every action,
// which crashes on actions where the bone layout differs. Map all available
// custom anims and keep everything else on base Mario data (-1).

scope Adorabat {

    insert SPARKLE_, "moveset/SPARKLE.bin"; Moveset.GO_TO(SPARKLE_)
    insert SHIELD_BREAK_, "moveset/SHIELD_BREAK.bin"; Moveset.GO_TO(SPARKLE_)
    insert STUN_, "moveset/STUN.bin"; Moveset.GO_TO(STUN_) // loops
    insert SLEEP_, "moveset/SLEEP.bin"; Moveset.GO_TO(SLEEP_) // loops

    // Locomotion / grounded
    Character.edit_action_parameters(ADORABAT, Action.Idle,                  File.ADORABAT_ANIM_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.Entry,                 File.ADORABAT_ANIM_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.ReviveWait,            File.ADORABAT_ANIM_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(ADORABAT, 0x06,                         File.ADORABAT_ANIM_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.Walk1,                 File.ADORABAT_ANIM_WALK1,                  -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.Walk2,                 File.ADORABAT_ANIM_WALK2,                  -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.Walk3,                 File.ADORABAT_ANIM_WALK3,                  -1,                         -1)
    Character.edit_action_parameters(ADORABAT, 0x0E,                         File.ADORABAT_ANIM_WALK_END,               -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.Dash,                  File.ADORABAT_ANIM_DASH,                   -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.Run,                   File.ADORABAT_ANIM_RUN,                    -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.RunBrake,              File.ADORABAT_ANIM_RUN_BRAKE,              -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.Turn,                  File.ADORABAT_ANIM_TURN,                   -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.TurnRun,               File.ADORABAT_ANIM_RUN_TURN,               -1,                         -1)

    // Air / jump / fall
    Character.edit_action_parameters(ADORABAT, Action.JumpSquat,             File.ADORABAT_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.ShieldJumpSquat,       File.ADORABAT_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.JumpF,                 File.ADORABAT_ANIM_JUMP_F,                 jump,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.JumpB,                 File.ADORABAT_ANIM_JUMP_B,                 jump,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.JumpAerialF,           File.ADORABAT_ANIM_JUMP_AF,                jump2,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.JumpAerialB,           File.ADORABAT_ANIM_JUMP_AB,                jump2,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.Fall,                  File.ADORABAT_ANIM_FALL,                   -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.FallAerial,            File.ADORABAT_ANIM_FALL_AIR,               -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.FallSpecial,           File.ADORABAT_ANIM_FALL_SPECIAL,           -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.LandingLight,          File.ADORABAT_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.LandingHeavy,          File.ADORABAT_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.Pass,                  File.ADORABAT_ANIM_PASS,                   -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.ShieldDrop,            File.ADORABAT_ANIM_PASS,                   -1,                         -1)
    Character.edit_action_parameters(ADORABAT, 0xDC,                         -1,                                        jab3,                       -1)
    Character.edit_action_parameters(ADORABAT, 0xE3,                   File.WARIO_NAIR,                         DSP,                    -1)
    Character.edit_action_parameters(ADORABAT, 0xE4,                   File.WARIO_NAIR,                        DSP,                    -1)
    Character.edit_action_parameters(ADORABAT, Action.CliffCatch,        -1,                   cliffcatch,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.CliffAttackQuick2,        -1,                   cliffattackquick2,                         -1)

    // Crouch / teeter
    Character.edit_action_parameters(ADORABAT, Action.Crouch,                File.ADORABAT_ANIM_CROUCH,                 -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.CrouchIdle,            File.ADORABAT_ANIM_CROUCH_IDLE,            -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.CrouchEnd,             File.ADORABAT_ANIM_CROUCH_END,             -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.Teeter,                File.ADORABAT_ANIM_TEETER,                 -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.TeeterStart,           File.ADORABAT_ANIM_TEETER_START,           -1,                         -1)

    // Downed / damage-adjacent (only what we have custom anims for)
    Character.edit_action_parameters(ADORABAT, Action.DownBounceU,           File.ADORABAT_ANIM_DOWNBOUNCE_U,           -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.DownStandU,            File.ADORABAT_ANIM_DOWNSTAND_U,            -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.Stun,                  File.ADORABAT_ANIM_STUN,                   -1,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.Tech,                   -1,                   tech,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.TechB,                  -1,                   tech,                         -1)
    Character.edit_action_parameters(ADORABAT, Action.TechF,                  -1,                   techf,                         -1)
    Character.edit_action_parameters(ADORABAT,    Action.ShieldBreak,     -1,                         SHIELD_BREAK_,               -1)
    Character.edit_action_parameters(ADORABAT,    Action.ShieldBreakFall,     -1,                         SPARKLE,               -1)
    Character.edit_action_parameters(ADORABAT,    Action.Stun,            File.GOEMON_STUN,           STUN_,                       -1)
    Character.edit_action_parameters(ADORABAT,    Action.Sleep,           File.GOEMON_STUN,           SLEEP_,                     -1)
    Character.edit_action_parameters(ADORABAT,    Action.Taunt,           File.GOEMON_TAUNT,          Goemon.TAUNT,                      -1)


    // Menu / results / 1P
    Character.edit_menu_action_parameters(ADORABAT, 0x0,            File.ADORABAT_ANIM_IDLE,            -1,                         -1)
    Character.edit_menu_action_parameters(ADORABAT, 0x1,            File.ADORABAT_ANIM_VICTORY1,        -1,                         -1)
    Character.edit_menu_action_parameters(ADORABAT, 0x2,            File.ADORABAT_ANIM_VICTORY2,        -1,                         -1)
    Character.edit_menu_action_parameters(ADORABAT, 0x3,            File.ADORABAT_ANIM_CSS,             -1,                         -1)
    Character.edit_menu_action_parameters(ADORABAT, 0x4,            File.ADORABAT_ANIM_CSS,             -1,                         -1)
    Character.edit_menu_action_parameters(ADORABAT, 0x5,            File.ADORABAT_ANIM_CLAP,            -1,                         -1)
    Character.edit_menu_action_parameters(ADORABAT, 0x9,            File.ADORABAT_ANIM_PUPPET_FALL,     -1,                         -1)
    Character.edit_menu_action_parameters(ADORABAT, 0xA,            File.ADORABAT_ANIM_PUPPET_REVIVE,   -1,                         -1)
    Character.edit_menu_action_parameters(ADORABAT, 0xD,            File.ADORABAT_ANIM_1P_POSE,         -1,                         -1)
    Character.edit_menu_action_parameters(ADORABAT, 0xE,            File.ADORABAT_ANIM_1P_CPU_POSE,     -1,                         -1)

    // Skip base-Mario entry script (custom model has no matching entry choreography).
    Character.table_patch_start(entry_script, Character.id.ADORABAT, 0x4)
    dw 0x8013DD68
    OS.patch_end()

    // Set menu zoom size.
    Character.table_patch_start(menu_zoom, Character.id.ADORABAT, 0x4)
    float32 0.65
    OS.patch_end()

    // Crowd chant (CHANT.aifc). Must be 0x2 with dh, matching all other characters.
    Character.table_patch_start(crowd_chant_fgm, Character.id.ADORABAT, 0x2)
    dh FGM.CHANT
    OS.patch_end()
}
