include "./ShadowSpecial.asm"

scope SHADOW {
    // insert _IDLE,"moveset/IDLE.bin"; Moveset.GO_TO(_IDLE) // loops

    insert SPARKLE_, "moveset/SPARKLE.bin"; Moveset.GO_TO(SPARKLE_)
    insert SHIELD_BREAK_, "moveset/SHIELD_BREAK.bin"; Moveset.GO_TO(SPARKLE_)
    insert STUN_, "moveset/STUN.bin"; Moveset.GO_TO(STUN_) // loops
    insert SLEEP_, "moveset/SLEEP.bin"; Moveset.GO_TO(SLEEP_) // loops

    GRAB_:;    Moveset.THROW_DATA(GRAB_RELEASE_DATA); Moveset.GO_TO(GRAB)
    THROW_F_:; Moveset.THROW_DATA(THROW_F_DATA); Moveset.GO_TO(THROW_F)
    THROW_B_:;  Moveset.THROW_DATA(BTHROW_DATA); Moveset.GO_TO(BTHROW)

    // @ Description
    // SHADOW's extra actions
    scope Action {
        constant Jab3(0x0DC)
        constant JabLoopStart(0x0DC)
        constant JabLoop(0x0DD)
        constant JabLoopEnd(0x0DE)
        constant Appear1(0x0DF)
        constant Appear2(0x0E0)
        constant Gun(0x0E1)
        constant GunAir(0x0E2)
        constant ChaosControlStartAir(0x0E3)
        constant ChaosControlStart(0x0E4)
        constant ReadyingFireFox(0x0E5)
        constant ChaosControl(0x0E6)
        constant FireFox(0x0E7)
        constant ChaosControlAir(0x0E8)
        constant FireFoxEnd(0x0E9)
        constant FireFoxEndAir(0x0EA)
        constant LandingFireFoxAir(0x0EB)
        constant ReflectorStart(0x0EC)
        constant Reflecting(0x0ED)
        constant ReflectorEnd(0x0EE)
        constant ReflectorLoop(0x0EF)
        constant ReflectorTurn(0x0F0)
        constant ReflectorStartAir(0x0F1)
        constant ReflectingAir(0x0F2)
        constant ReflectorEndAir(0x0F3)
        constant ReflectorAir(0x0F4)
        constant ReflectorTurnAir(0x0F5)

        // strings!
        string_0x0E1:; String.insert("Gun")
        string_0x0E2:; String.insert("GunAir")
        string_0x0E3:; String.insert("ChaosControlStartAir")
        string_0x0E4:; String.insert("ChaosControlStart")
        string_0x0E5:; String.insert("ReadyingFireFox")
        string_0x0E6:; String.insert("ChaosControl")
        string_0x0E7:; String.insert("FireFox")
        string_0x0E8:; String.insert("ChaosControlAir")
        string_0x0E9:; String.insert("FireFoxEnd")
        string_0x0EA:; String.insert("FireFoxEndAir")
        string_0x0EB:; String.insert("FireFoxBounce")
        string_0x0EC:; String.insert("ReflectorStart")
        string_0x0ED:; String.insert("Reflecting")
        string_0x0EE:; String.insert("ReflectorEnd")
        string_0x0EF:; String.insert("ReflectorLoop")
        string_0x0F0:; String.insert("ReflectorTurn")
        string_0x0F1:; String.insert("ReflectorStartAir")
        string_0x0F2:; String.insert("ReflectingAir")
        string_0x0F3:; String.insert("ReflectorEndAir")
        string_0x0F4:; String.insert("ReflectorAir")
        string_0x0F5:; String.insert("ReflectorTurnAir")

        action_string_table:
        dw Action.COMMON.string_jabloopstart
        dw Action.COMMON.string_jabloop
        dw Action.COMMON.string_jabloopend
        dw Action.COMMON.string_appear1
        dw Action.COMMON.string_appear2
        dw Action.COMMON.string_jab3
        dw string_0x0E1
        dw string_0x0E2
        dw string_0x0E3
        dw string_0x0E4
        dw string_0x0E5
        dw string_0x0E6
        dw string_0x0E7
        dw string_0x0E8
        dw string_0x0E9
        dw string_0x0EA
        dw string_0x0EB
        dw string_0x0EC
        dw string_0x0ED
        dw string_0x0EE
        dw string_0x0EF
        dw string_0x0F0
        dw string_0x0F1
        dw 0 //dw string_0x0F2
        dw string_0x0F3
        dw string_0x0F4
        dw string_0x0F5
    }

    // Modify Action Parameters               // Action                     // Animation                            // Moveset Data                     // Flags
    Character.edit_action_parameters(SHADOW, Action.Idle,            File.SONIC_IDLE,            -1,                       -1)
    Character.edit_action_parameters(SHADOW, 0x06,                   File.SONIC_IDLE,            -1,                       -1)
    Character.edit_action_parameters(SHADOW, Action.ReviveWait,      File.SONIC_IDLE,            -1,                       -1)
    Character.edit_action_parameters(SHADOW, Action.Crouch,          File.SONIC_CROUCH,          -1,                         -1)
    Character.edit_action_parameters(SHADOW, Action.CrouchIdle,      File.SONIC_CROUCH_IDLE,     -1,                         -1)
    Character.edit_action_parameters(SHADOW, Action.CrouchEnd,       File.SONIC_CROUCH_END,      -1,                         -1)
    Character.edit_action_parameters(SHADOW, Action.Walk1,           File.SONIC_WALK1,           -1,                         -1)
    Character.edit_action_parameters(SHADOW, Action.Walk2,           File.SONIC_WALK2,           -1,                         -1)
    Character.edit_action_parameters(SHADOW, Action.Walk3,           File.SONIC_WALK3,           -1,                         -1)
    Character.edit_action_parameters(SHADOW, Action.Run,             File.SONIC_RUN,             -1,                        -1)
    Character.edit_action_parameters(SHADOW, Action.RunBrake,        File.SONIC_RUN_BRAKE,       RUNSTOP,                    -1)
    Character.edit_action_parameters(SHADOW, Action.TurnRun,         File.SONIC_RUN_TURN,        TURNRUN,                    -1)
    Character.edit_action_parameters(SHADOW, Action.Taunt,                 -1,                                     TAUNT,                              -1)
    Character.edit_action_parameters(SHADOW, Action.JumpF,                 File.SONIC_JUMP_F,          JUMP,                       -1)
    Character.edit_action_parameters(SHADOW, Action.JumpB,                 File.SONIC_JUMP_B,          JUMP,                       -1)
    Character.edit_action_parameters(SHADOW, Action.JumpAerialF,           File.SONIC_JUMP_AF,                                     JUMP_AIR,                           -1)
    Character.edit_action_parameters(SHADOW, Action.JumpAerialB,           File.SONIC_JUMP_AB,                                     JUMP_AIR,                           -1)
    Character.edit_action_parameters(SHADOW, Action.Fall,            File.SONIC_FALL,            -1,                         -1)
    Character.edit_action_parameters(SHADOW, Action.FallAerial,      File.SONIC_FALL2,           -1,                         -1)
    Character.edit_action_parameters(SHADOW, Action.Tech,                  -1,                                     TECH,                               -1)
    Character.edit_action_parameters(SHADOW, Action.TechF,                 -1,                                     TECH_FB,                            -1)
    Character.edit_action_parameters(SHADOW, Action.TechB,                 -1,                                     TECH_FB,                            -1)
    Character.edit_action_parameters(SHADOW, Action.RollF,                 -1,                                     ROLL_F,                             -1)
    Character.edit_action_parameters(SHADOW, Action.RollB,                 -1,                                     ROLL_B,                             -1)
    Character.edit_action_parameters(SHADOW, Action.Grab,                  -1,                                     GRAB_,                              -1)
    Character.edit_action_parameters(SHADOW, Action.ThrowF,                -1,                                     THROW_F_,                           -1)
    Character.edit_action_parameters(SHADOW, Action.ThrowB,          File.SONIC_THROWB,          BTHROW,                     -1)
    Character.edit_action_parameters(SHADOW, Action.Jab1,             File.SONIC_JAB1,            JAB1,                       -1)
    Character.edit_action_parameters(SHADOW, Action.Jab2,             File.SONIC_JAB2,            JAB2,                       -1)
    Character.edit_action_parameters(SHADOW, 0xDC,                    File.SONIC_JAB3,            JAB3,                       -1)
    Character.edit_action_parameters(SHADOW, Action.FSmashHigh,       File.SONIC_FSMASH_HIGH,     FSMASH_HIGH,                0x00000000)
    Character.edit_action_parameters(SHADOW, Action.FSmashMidHigh,    File.SONIC_FSMASH_MID_HIGH, FSMASH_MID_HIGH,            0x00000000)
    Character.edit_action_parameters(SHADOW, Action.FSmash,           File.SONIC_FSMASH,          FSMASH,                     0x00000000)
    Character.edit_action_parameters(SHADOW, Action.FSmashMidLow,     File.SONIC_FSMASH_MID_LOW,  FSMASH_MID_LOW,             0x00000000)
    Character.edit_action_parameters(SHADOW, Action.FSmashLow,        File.SONIC_FSMASH_LOW,      FSMASH_LOW,                 0x00000000)
    Character.edit_action_parameters(SHADOW, Action.DashAttack,       File.SONIC_DASH_ATTACK,     DASH_ATTACK,                -1)
    Character.edit_action_parameters(SHADOW, Action.FTiltHigh,       File.SONIC_FTILT_HIGH,      FTILT_HIGH,                 -1)
    Character.edit_action_parameters(SHADOW, Action.FTiltMidHigh,    0,                          0x80000000,                  0)
    Character.edit_action_parameters(SHADOW, Action.FTilt,           File.SONIC_FTILT,           FTILT,                      -1)
    Character.edit_action_parameters(SHADOW, Action.FTiltMidLow,     0,                          0x80000000,                  0)
    Character.edit_action_parameters(SHADOW, Action.FTiltLow,        File.SONIC_FTILT_LOW,       FTILT_LOW,                  -1)
    Character.edit_action_parameters(SHADOW, Action.DTilt,           File.SONIC_DTILT,           DTILT,                      -1)
    Character.edit_action_parameters(SHADOW, Action.Teeter,                -1,                                     TEETER,                             -1)
    Character.edit_action_parameters(SHADOW, Action.AttackAirU,            File.PEPPY_UAIR,                        UAIR,                               -1)
    Character.edit_action_parameters(SHADOW, Action.AttackAirF,      File.SONIC_FAIR,            FAIR,                       -1)

    Character.edit_action_parameters(SHADOW,    Action.FallSpecial,       File.WOLF_FALLSPECIAL,    -1,                       -1)

    Character.edit_action_parameters(SHADOW,  0xE3,                       File.WOLF_USP_1,            USP_1,               			0x00000000)
	Character.edit_action_parameters(SHADOW,  0xE8,                       File.WOLF_USP_2,            USP_2,               			0x00000000)
    Character.edit_action_parameters(SHADOW,  0xE4,                       File.WOLF_USP_1,            USP_1,               			0x00000000)
	Character.edit_action_parameters(SHADOW,  0xE6,                       File.WOLF_USP_2,            USP_2,               			0x00000000)

    Character.edit_action_parameters(SHADOW, Action.ShieldBreak,           -1,                                     SHIELD_BREAK_,                      -1)
    Character.edit_action_parameters(SHADOW, Action.ShieldBreakFall,       -1,                                     SPARKLE_,                           -1)
    Character.edit_action_parameters(SHADOW, Action.Stun,                  -1,                                     STUN_,                              -1)
    Character.edit_action_parameters(SHADOW, Action.Sleep,                 -1,                                     SLEEP_,                             -1)

    Character.edit_action_parameters(SHADOW, Action.Gun,                 -1,                                     LASER,                              -1)
    Character.edit_action_parameters(SHADOW, Action.GunAir,              -1,                                     LASER_AIR,                          -1)

    Character.edit_action_parameters(SHADOW, Action.ReflectorLoop,         -1,                                     DSP_LOOP,                           -1)
    Character.edit_action_parameters(SHADOW, Action.ReflectorTurn,         -1,                                     DSP_LOOP,                           -1)
    Character.edit_action_parameters(SHADOW, Action.ReflectorAir,          -1,                                     DSP_LOOP,                           -1)
    Character.edit_action_parameters(SHADOW, Action.ReflectorTurnAir,      -1,                                     DSP_LOOP,                           -1)

     // Modify Actions                   // Action           // Staling ID   // Main ASM                 // Interrupt/Other ASM              // Movement/Physics ASM     // Collision ASM
    Character.edit_action(SHADOW,  0xE4,              -1,             SHADOWUSP.main_air,           SHADOWUSP.change_direction_,      SHADOWUSP.physics_,              SHADOWUSP.collision_)
	Character.edit_action(SHADOW,  0xE3,              -1,             SHADOWUSP.main_ground,        SHADOWUSP.change_direction_,      SHADOWUSP.physics_,              SHADOWUSP.collision_)
	Character.edit_action(SHADOW,  0xE6,              -1,             SHADOWUSP.main_2,             SHADOWUSP.change_direction_,      SHADOWUSP.physics_,              SHADOWUSP.collision_)
	Character.edit_action(SHADOW,  0xE8,              -1,             SHADOWUSP.main_2,             SHADOWUSP.change_direction_,      SHADOWUSP.physics_,              SHADOWUSP.collision_)


    // NOTE: Shadow has no custom idle anim/assets (File.SHADOW_ANIM_IDLE and
    // _IDLE do not exist), so the SHADOW_ANIM lines stay commented. Shadow's
    // model is Wolf-based (see reqlist: Wolf Character), so base Fox idle
    // anims crash it on CSS (bonus section) and in-match. Use Wolf idle anim
    // with base Fox moveset (-1) instead, same precedent as WOLF_DTILT etc.
    Character.edit_action_parameters(SHADOW, Action.Idle,                  File.SONIC_IDLE,                 -1,                              -1)
    Character.edit_action_parameters(SHADOW, Action.Entry,                 File.SONIC_IDLE,                 -1,                              -1)
    Character.edit_action_parameters(SHADOW, Action.ReviveWait,            File.SONIC_IDLE,                 -1,                              -1)
    Character.edit_action_parameters(SHADOW, 0x06,                         File.SONIC_IDLE,                 -1,                              -1)

    // Modify Menu Action Parameters               // Action    // Animation                        // Moveset Data         // Flags
    Character.edit_menu_action_parameters(SHADOW, 0x0,         File.SONIC_IDLE,             -1,                  -1)
    Character.edit_menu_action_parameters(SHADOW, 0x1,         -1,                                 VICTORY1,               -1)
    Character.edit_menu_action_parameters(SHADOW, 0x2,         -1,                                 VICTORY2,               -1)
    Character.edit_menu_action_parameters(SHADOW, 0x3,         -1,                                 VICTORY3,               -1)
    Character.edit_menu_action_parameters(SHADOW, 0x4,         -1,                                 SELECTED,               -1)
    Character.edit_menu_action_parameters(SHADOW, 0x5,         -1,                                 0,                      -1) // Clap
    // Character.edit_menu_action_parameters(SHADOW, 0x9,         File.SHADOW_ANIM_PUPPET_FALL,      -1,                     -1)
    // Character.edit_menu_action_parameters(SHADOW, 0xA,         File.SHADOW_ANIM_PUPPET_REVIVE,    -1,                     -1)
    // Character.edit_menu_action_parameters(SHADOW, 0xD,         File.SHADOW_ANIM_1P_POSE,          SPPOSE,                 -1)
    // Character.edit_menu_action_parameters(SHADOW, 0xE,         File.SHADOW_ANIM_1P_CPU_POSE,      CPU_POSE,               -1)

    // Set crowd chant FGM.
    // Character.table_patch_start(crowd_chant_fgm, Character.id.SHADOW, 0x2)
    // dh FGM.CHANT
    // OS.patch_end()

    // Set action strings
    Character.table_patch_start(action_string, Character.id.SHADOW, 0x4)
    dw Action.action_string_table
    OS.patch_end()

    // Set menu zoom size.
    Character.table_patch_start(menu_zoom, Character.id.SHADOW, 0x4)
    float32 0.95
    OS.patch_end()

    // Set entry script
    Character.table_patch_start(entry_script, Character.id.SHADOW, 0x4)
    dw 0x8013DD68   // skips entry script
    OS.patch_end()

    Character.table_patch_start(air_usp, Character.id.SHADOW, 0x4)
    dw      SHADOWUSP.initial_air
    OS.patch_end()
	Character.table_patch_start(ground_usp, Character.id.SHADOW, 0x4)
    dw      SHADOWUSP.initial_ground
    OS.patch_end()

    // Set default costumes
    Character.set_default_costumes(Character.id.SHADOW, 0, 4, 1, 2, 0, 1, 2)
    Teams.add_team_costume(YELLOW, SHADOW, 0x4)

    // Set default costume shield colors
    Character.set_costume_shield_colors(SHADOW, RED, BLUE, GREEN, BLACK, YELLOW, NA, NA, NA)

    // Reflector structs and routines
    OS.align(16)
    reflect_graphic_struct:
    dw  0x060F0000
    dw  Character.SHADOW_file_7_ptr
    OS.copy_segment(0xA98F4, 0x8)
    dw  reflector_graphic_routine
    dw  0x80014038
    dw  0x000002B0
    dw  0x00000000
    dw  0x00000340
    dw  0x00000000

    reflector_graphic_routine:
    OS.copy_segment(0x7C6D0, 0x70)
    jal     reflector_graphic_subroutine
    sw      a2, 0x0024(sp)
    OS.copy_segment(0x7C748, 0x34)
    jal     reflector_graphic_subroutine
    sw      a2, 0x0024(sp)
    OS.copy_segment(0x7C784, 0x20)

    reflector_graphic_subroutine:
    OS.copy_segment(0x7C684, 0x10)
    sw      a1, 0x0018(v0)
    li      t7, reflector_struct
    addu    t7, t7, t6
    lw      t7, 0x0000(t7)
    li      t8, Character.SHADOW_file_7_ptr
    lw      t8, 0x0000(t8)
    OS.copy_segment(0x7C6AC, 0x28)

    reflector_struct:
    dw  0x00000320
    dw  0x000004C0
    dw  0x000003A0
    dw  0x00000430

    DSP_GFX:
    dw 0x3C001FB0;
    GFXRoutine.OVERLAY(0xFF000050);
    GFXRoutine.WAIT(1);
    GFXRoutine.CLEAR_OVERLAY();
    GFXRoutine.WAIT(1);
    GFXRoutine.OVERLAY(0x00000030);
    GFXRoutine.WAIT(1);
    GFXRoutine.GO_TO(DSP_GFX);
}