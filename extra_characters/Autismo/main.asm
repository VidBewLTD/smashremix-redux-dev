include "./AUTISMOSpecial.asm"

scope AUTISMO {
    // NOTE: moveset/IDLE.bin is auto-inserted as IDLE by character_appender.py
    // (as moveset_IDLE: insert IDLE,"moveset/IDLE.bin"), so do NOT re-insert it here.
    // A duplicate `insert IDLE` would redefine the IDLE symbol and fail the build.

    insert SPARKLE_, "moveset/SPARKLE.bin"; Moveset.GO_TO(SPARKLE_)
    insert SHIELD_BREAK_, "moveset/SHIELD_BREAK.bin"; Moveset.GO_TO(SPARKLE_)
    insert STUN_, "moveset/STUN.bin"; Moveset.GO_TO(STUN_) // loops
    insert SLEEP_, "moveset/SLEEP.bin"; Moveset.GO_TO(SLEEP_) // loops

    GRAB_:;    Moveset.THROW_DATA(GRAB_RELEASE_DATA); Moveset.GO_TO(GRAB)
    THROW_F_:; Moveset.THROW_DATA(THROW_F_DATA); Moveset.GO_TO(THROW_F)
    THROW_B_:;  Moveset.THROW_DATA(THROW_B_DATA); Moveset.GO_TO(THROW_B)

    // @ Description
    // AUTISMO's extra actions
    scope Action {
        constant JabLoopStart(0x0DC)
        constant JabLoop(0x0DD)
        constant JabLoopEnd(0x0DE)
        constant Appear1(0x0DF)
        constant Appear2(0x0E0)
        constant GunBuster(0x0E1)
        constant GunBusterAir(0x0E2)
        constant ShieldBreaker6000StartAir(0x0E3)
        constant ShieldBreaker6000Start(0x0E4)
        constant ReadyingFireFox(0x0E5)
        constant ShieldBreaker6000(0x0E6)
        constant FireFox(0x0E7)
        constant ShieldBreaker6000Air(0x0E8)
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
        string_0x0E1:; String.insert("GunBuster")
        string_0x0E2:; String.insert("GunBusterAir")
        string_0x0E3:; String.insert("ShieldBreaker6000StartAir")
        string_0x0E4:; String.insert("ShieldBreaker6000Start")
        string_0x0E5:; String.insert("ReadyingFireFox")
        string_0x0E6:; String.insert("ShieldBreaker6000")
        string_0x0E7:; String.insert("FireFox")
        string_0x0E8:; String.insert("ShieldBreaker6000Air")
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
    Character.edit_action_parameters(AUTISMO, 0xDF,                           File.AUTISMO_ANIM_ENTRY_LEFT,             APPEAR,                                  -1)
    Character.edit_action_parameters(AUTISMO, 0xE0,                           File.AUTISMO_ANIM_ENTRY_RIGHT,            APPEAR,                                  -1)
    Character.edit_action_parameters(AUTISMO, Action.Taunt,                 File.WOLF_TAUNT,                                     TAUNT,                              -1)
    Character.edit_action_parameters(AUTISMO, Action.Dash,                  File.SSONIC_DASH,                  -1,                              -1)
    Character.edit_action_parameters(AUTISMO, Action.Run,                   File.SSONIC_RUN,                   -1,                              -1)
    Character.edit_action_parameters(AUTISMO, Action.RunBrake,              File.SONIC_RUN_BRAKE,       -1,              -1)
    Character.edit_action_parameters(AUTISMO, Action.JumpAerialF,           -1,                                     JUMP_AIR,                           -1)
    Character.edit_action_parameters(AUTISMO, Action.JumpAerialB,           -1,                                     JUMP_AIR,                           -1)
    Character.edit_action_parameters(AUTISMO, Action.Tech,                  -1,                                     TECH,                               -1)
    Character.edit_action_parameters(AUTISMO, Action.TechF,                 -1,                                     TECH_FB,                            -1)
    Character.edit_action_parameters(AUTISMO, Action.TechB,                 -1,                                     TECH_FB,                            -1)
    Character.edit_action_parameters(AUTISMO, Action.RollF,                 -1,                                     ROLL_F,                             -1)
    Character.edit_action_parameters(AUTISMO, Action.RollB,                 -1,                                     ROLL_B,                             -1)
    Character.edit_action_parameters(AUTISMO, Action.Grab,                  -1,                                     GRAB_,                              -1)
    Character.edit_action_parameters(AUTISMO, Action.ThrowF,                -1,                                     THROW_F_,                           -1)
    Character.edit_action_parameters(AUTISMO, Action.ThrowB,                File.AUTISMO_ANIM_THROW_B,                                     THROW_B_,                           -1)
    Character.edit_action_parameters(AUTISMO, Action.DTilt,                 File.WOLF_DTILT,                        DTILT,                              -1)
    Character.edit_action_parameters(AUTISMO, Action.FSmash,                File.FALCO_FSMASH,                      FORWARD_SMASH,                             -1)
    Character.edit_action_parameters(AUTISMO, Action.USmash,             File.CONKER_USMASH,             USMASH,                     0x00000000)
    Character.edit_action_parameters(AUTISMO, Action.Teeter,                -1,                                     TEETER,                             -1)
    Character.edit_action_parameters(AUTISMO, Action.AttackAirU,            File.PEPPY_UAIR,                        UAIR,                               -1)
    Character.edit_action_parameters(AUTISMO, Action.AttackAirF,            -1,                                     FAIR,                               -1)

    Character.edit_action_parameters(AUTISMO,    Action.FallSpecial,       File.WOLF_FALLSPECIAL,    -1,                       -1)

    Character.edit_action_parameters(AUTISMO,  0xE3,                       File.WOLF_USP_1,            USP_1,               			0x00000000)
	Character.edit_action_parameters(AUTISMO,  0xE8,                       File.WOLF_USP_2,            USP_2,               			0x00000000)
    Character.edit_action_parameters(AUTISMO,  0xE4,                       File.WOLF_USP_1,            USP_1,               			0x00000000)
	Character.edit_action_parameters(AUTISMO,  0xE6,                       File.WOLF_USP_2,            USP_2,               			0x00000000)

    Character.edit_action_parameters(AUTISMO, Action.ShieldBreak,           -1,                                     SHIELD_BREAK_,                      -1)
    Character.edit_action_parameters(AUTISMO, Action.ShieldBreakFall,       -1,                                     SPARKLE_,                           -1)
    Character.edit_action_parameters(AUTISMO, Action.Stun,                  -1,                                     STUN_,                              -1)
    Character.edit_action_parameters(AUTISMO, Action.Sleep,                 -1,                                     SLEEP_,                             -1)

    Character.edit_action_parameters(AUTISMO, Action.GunBuster,                 -1,                                     LASER,                              -1)
    Character.edit_action_parameters(AUTISMO, Action.GunBusterAir,              -1,                                     LASER_AIR,                          -1)

    Character.edit_action_parameters(AUTISMO, Action.ReflectorLoop,         -1,                                     DSP_LOOP,                           -1)
    Character.edit_action_parameters(AUTISMO, Action.ReflectorTurn,         -1,                                     DSP_LOOP,                           -1)
    Character.edit_action_parameters(AUTISMO, Action.ReflectorAir,          -1,                                     DSP_LOOP,                           -1)
    Character.edit_action_parameters(AUTISMO, Action.ReflectorTurnAir,      -1,                                     DSP_LOOP,                           -1)

    // Modify Actions                   // Action           // Staling ID   // Main ASM                 // Interrupt/Other ASM              // Movement/Physics ASM     // Collision ASM
    Character.edit_action(AUTISMO,      Action.GunBuster,       0x12,           AUTISMONSP.main_,           0x8015BBD8,                         0x800D8BB4,                 0x800DDF44) // GunBuster
    Character.edit_action(AUTISMO,      Action.GunBusterAir,    0x12,           AUTISMONSP.main_,           0x8015BBD8,                         0x800D90E0,                 0x800DE934) // GunBuster (Air)
    Character.edit_action(AUTISMO,  0xE4,              -1,             AUTISMOUSP.main_air,           AUTISMOUSP.change_direction_,      AUTISMOUSP.physics_,              AUTISMOUSP.collision_)
	Character.edit_action(AUTISMO,  0xE3,              -1,             AUTISMOUSP.main_ground,        AUTISMOUSP.change_direction_,      AUTISMOUSP.physics_,              AUTISMOUSP.collision_)
	Character.edit_action(AUTISMO,  0xE6,              -1,             AUTISMOUSP.main_2,             AUTISMOUSP.change_direction_,      AUTISMOUSP.physics_,              AUTISMOUSP.collision_)
	Character.edit_action(AUTISMO,  0xE8,              -1,             AUTISMOUSP.main_2,             AUTISMOUSP.change_direction_,      AUTISMOUSP.physics_,              AUTISMOUSP.collision_)


    Character.edit_action_parameters(AUTISMO, Action.Idle,                  File.FALCO_IDLE,                 IDLE,                              -1)
    Character.edit_action_parameters(AUTISMO, Action.Entry,                 File.FALCO_IDLE,                 IDLE,                              -1)
    Character.edit_action_parameters(AUTISMO, Action.ReviveWait,            File.FALCO_IDLE,                 IDLE,                              -1)
    Character.edit_action_parameters(AUTISMO, 0x06,                         File.FALCO_IDLE,                 IDLE,                              -1)

    // Modify Menu Action Parameters               // Action    // Animation                        // Moveset Data         // Flags
    Character.edit_menu_action_parameters(AUTISMO, 0x0,         File.FALCO_IDLE,             IDLE,                  -1)
    Character.edit_menu_action_parameters(AUTISMO, 0x1,         -1,                                 VICTORY1,               -1)
    Character.edit_menu_action_parameters(AUTISMO, 0x2,         -1,                                 VICTORY2,               -1)
    Character.edit_menu_action_parameters(AUTISMO, 0x3,         -1,                                 VICTORY3,               -1)
    Character.edit_menu_action_parameters(AUTISMO, 0x4,         -1,                                 SELECTED,               -1)
    Character.edit_menu_action_parameters(AUTISMO, 0x5,         -1,                                 0,                      -1) // Clap
    // Character.edit_menu_action_parameters(AUTISMO, 0x9,         File.AUTISMO_ANIM_PUPPET_FALL,      -1,                     -1)
    // Character.edit_menu_action_parameters(AUTISMO, 0xA,         File.AUTISMO_ANIM_PUPPET_REVIVE,    -1,                     -1)
    // Character.edit_menu_action_parameters(AUTISMO, 0xD,         File.AUTISMO_ANIM_1P_POSE,          SPPOSE,                 -1)
    // Character.edit_menu_action_parameters(AUTISMO, 0xE,         File.AUTISMO_ANIM_1P_CPU_POSE,      CPU_POSE,               -1)

    scope DPad {
        constant LEFT(Character.id.NONE)

        if {defined Character.CHARACTER_ADDED_ANNISA} {
            constant UP(Character.id.ANNISA)
        } else {
            constant UP(Character.id.NONE)
        }

        constant RIGHT(Character.id.NONE)

        constant DOWN(Character.id.NONE)
    }

    Character.table_patch_start(variants, Character.id.AUTISMO, 0x4)
    db      DPad.UP    // set as SPECIAL variant for ANNISA
    db      DPad.DOWN
    db      DPad.LEFT
    db      DPad.RIGHT
    OS.patch_end()

    // Set crowd chant FGM.
    Character.table_patch_start(crowd_chant_fgm, Character.id.AUTISMO, 0x2)
    dh FGM.CROWD
    OS.patch_end()

    // Set action strings
    Character.table_patch_start(action_string, Character.id.AUTISMO, 0x4)
    dw Action.action_string_table
    OS.patch_end()

    // Set entry script
    Character.table_patch_start(entry_script, Character.id.AUTISMO, 0x4)
    dw 0x8013DD68   // skips entry script
    OS.patch_end()

    // Set menu zoom size.
    Character.table_patch_start(menu_zoom, Character.id.AUTISMO, 0x4)
    float32 1.0
    OS.patch_end()

    Character.table_patch_start(air_usp, Character.id.AUTISMO, 0x4)
    dw      AUTISMOUSP.initial_air
    OS.patch_end()
	Character.table_patch_start(ground_usp, Character.id.AUTISMO, 0x4)
    dw      AUTISMOUSP.initial_ground
    OS.patch_end()


    // Reflector structs and routines
    OS.align(16)
    reflect_graphic_struct:
    dw  0x060F0000
    dw  Character.AUTISMO_file_7_ptr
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
    li      t8, Character.AUTISMO_file_7_ptr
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