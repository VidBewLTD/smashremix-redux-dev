// Lizzy.asm

// This file contains file inclusions, action edits, and assembly for Lizzy.

scope Lizzy {
    // Model Commands
    scope MODEL {
        scope HAND_L {
            constant DEFAULT(0xA0500000)
            constant OPEN(0xA0500001)
            constant RYO(0xA0500002)
            constant POINT(0xA0500003)
        }
        scope HAND_R {
            constant DEFAULT(0xA0800000)
            constant OPEN(0xA0800001)
            constant RYO(0xA0800002)
            constant POINT(0xA0800003)
        }
        scope YOYO {
            constant HIDE(0xA127FFFF)
            constant SHOW(0xA1200000)
        }
        scope FACE {
            constant NORMAL(0xAC000000)
            constant HURT(0xAC000001)
            constant IDLE_BLINK(0xAC000002)
            constant SLEEP(0xAC000003)
            constant ATTACK(0xAC000004)
            constant ATTACK_2(0xAC000005)
            constant DIZZY(0xAC000006)
        }
    }

    // @ Description
    // Lizzy's extra actions
    scope Action {
        constant Jab3(0x0DC)
        constant Entry_R(0x0DD)
        constant Entry_L(0x0DE)
        constant USP(0x0DF)
        // constant USPTurn(0x0E0)
        constant USPAttack(0x0E0)
        constant USPJump(0x0E1)
        constant USPEscape(0x0E2)

        // strings!
        string_0x0DC:; String.insert("Jab3")
        string_0x0DE:; String.insert("Entry")
        string_0x0DF:; String.insert("MagicCloudRide")
        string_0x0E0:; String.insert("MagicCloudAttack")
        string_0x0E1:; String.insert("MagicCloudJump")
        string_0x0E2:; String.insert("MagicCloudEscape")
        string_0x0E5:; String.insert("RyoTossGroundBegin")
        string_0x0E6:; String.insert("RyoTossGroundWait")
        string_0x0E7:; String.insert("RyoTossGroundWalk1")
        string_0x0E8:; String.insert("RyoTossGroundWalk2")
        string_0x0E9:; String.insert("RyoTossGroundBWalk1")
        string_0x0EA:; String.insert("RyoTossGroundBWalk2")
        string_0x0EB:; String.insert("RyoTossGroundEnd")
        string_0x0EC:; String.insert("RyoTossAirBegin")
        string_0x0ED:; String.insert("RyoTossAirIdle")
        string_0x0EE:; String.insert("RyoTossAirEnd")
        string_0x0EF:; String.insert("ChainPipeGround")
        string_0x0F0:; String.insert("ChainPipeGroundPull")
        string_0x0F1:; String.insert("ChainPipeGroundWallPull")
        string_0x0F2:; String.insert("ChainPipeAttack")
        string_0x0F3:; String.insert("ChainPipeBreak")
        string_0x0F4:; String.insert("ChainPipeAir")
        string_0x0F5:; String.insert("ChainPipeAirPull")
        string_0x0F6:; String.insert("ChainPipeAirWallPull")
        string_0x0F7:; String.insert("ChainPipeAirAttack")
        string_0x0F8:; String.insert("ChainPipeAirBreak")
        string_0x0F9:; String.insert("ChainPipeEnd")


        action_string_table:
        dw string_0x0DC
        dw Action.COMMON.string_jabloop
        dw string_0x0DE
        dw string_0x0DF
        dw string_0x0E0
        dw string_0x0E1
        dw string_0x0E2
        dw Action.COMMON.string_jabloop
        dw Action.COMMON.string_jabloop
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
        dw string_0x0F2
        dw string_0x0F3
        dw string_0x0F4
        dw string_0x0F5
        dw string_0x0F6
        dw string_0x0F7
        dw string_0x0F8
        dw string_0x0F9
    }

    // Modify Action Parameters                 // Action               // Animation                // Moveset Data             // Flags
    Character.edit_action_parameters(LIZZY,    Action.Entry,           File.GOEMON_IDLE,           Goemon.ENTRY,                       -1)
    Character.edit_action_parameters(LIZZY,    0x006,                  File.GOEMON_IDLE,           IDLE,                       -1)
    Character.edit_action_parameters(LIZZY,    Action.Idle,            File.GOEMON_IDLE,           IDLE,                       -1)
    Character.edit_action_parameters(LIZZY,    Action.ReviveWait,      File.GOEMON_IDLE,           IDLE,                       -1)
    Character.edit_action_parameters(LIZZY,    Action.Crouch,          File.GOEMON_CROUCH_BEGIN,   -1,                         -1)
    Character.edit_action_parameters(LIZZY,    Action.CrouchIdle,      File.GOEMON_CROUCH_IDLE,    -1,                         -1)
    Character.edit_action_parameters(LIZZY,    Action.CrouchEnd,       File.GOEMON_CROUCH_END,     -1,                         -1)
    Character.edit_action_parameters(LIZZY,    Action.JumpF,           File.GOEMON_JUMP_F,         Goemon.JUMP_1,                     -1)
    Character.edit_action_parameters(LIZZY,    Action.JumpB,           File.GOEMON_JUMP_B,         Goemon.JUMP_1,                     -1)
    Character.edit_action_parameters(LIZZY,    Action.JumpAerialF,     File.GOEMON_JUMP_AIR_F,     Goemon.JUMP_2,                     -1)
    Character.edit_action_parameters(LIZZY,    Action.JumpAerialB,     File.GOEMON_JUMP_AIR_B,     Goemon.JUMP_2,                     -1)
    Character.edit_action_parameters(LIZZY,    Action.Fall,            File.GOEMON_FALL,           -1,                         -1)
    Character.edit_action_parameters(LIZZY,    Action.FallAerial,      File.GOEMON_FALL_AERIAL,    -1,                         -1)
    Character.edit_action_parameters(LIZZY,    Action.FallSpecial,     File.GOEMON_SFALL,          -1,                         -1)
    Character.edit_action_parameters(LIZZY,    Action.Teeter,          File.GOEMON_TEETER,         Goemon.TEETER,                     -1)
    Character.edit_action_parameters(LIZZY,    Action.TeeterStart,     File.GOEMON_TEETER_START,   -1,                         -1)
    Character.edit_action_parameters(LIZZY,    Action.TechF,           -1,                         Goemon.TECH_ROLL,                  -1)
    Character.edit_action_parameters(LIZZY,    Action.TechB,           -1,                         Goemon.TECH_ROLL,                  -1)
    Character.edit_action_parameters(LIZZY,    Action.Tech,            -1,                         Goemon.TECH,                       -1)
    Character.edit_action_parameters(LIZZY,    Action.ShieldBreak,     -1,                         Goemon.SHIELD_BREAK,               -1)
    Character.edit_action_parameters(LIZZY,    Action.Stun,            File.GOEMON_STUN,           Goemon.STUN,                       -1)
    Character.edit_action_parameters(LIZZY,    Action.Sleep,           File.GOEMON_STUN,           Goemon.ASLEEP,                     -1)
    Character.edit_action_parameters(LIZZY,    Action.Taunt,           File.GOEMON_TAUNT,          Goemon.TAUNT,                      -1)
    Character.edit_action_parameters(LIZZY,    Action.Dash,            File.GOEMON_DASH,           -1,                         -1)
    Character.edit_action_parameters(LIZZY,    Action.Run,             File.GOEMON_RUN,            -1,                         -1)
    Character.edit_action_parameters(LIZZY,    Action.RunBrake,        File.GOEMON_RUN_BRAKE,      -1,                         -1)
    //Character.edit_action_parameters(LIZZY,    Action.Turn,            File.GOEMON_TURN,           -1,                         -1)
    Character.edit_action_parameters(LIZZY,    Action.TurnRun,         File.GOEMON_TURN_RUN,       -1,                         -1)

    Character.edit_action_parameters(LIZZY,    Action.JumpSquat,       File.GOEMON_JUMPSQUAT,      -1,                         0)
    Character.edit_action_parameters(LIZZY,    Action.ShieldJumpSquat, File.GOEMON_JUMPSQUAT,      -1,                         0)
    Character.edit_action_parameters(LIZZY,    Action.LandingLight,    File.GOEMON_JUMPSQUAT,      -1,                         0)
    Character.edit_action_parameters(LIZZY,    Action.LandingHeavy,    File.GOEMON_JUMPSQUAT,      -1,                         0)
    Character.edit_action_parameters(LIZZY,    Action.LandingSpecial,  File.GOEMON_JUMPSQUAT,      -1,                         0)
    Character.edit_action_parameters(LIZZY,    Action.LandingAirB,     File.GOEMON_JUMPSQUAT,      -1,                         0)
    Character.edit_action_parameters(LIZZY,    Action.LandingAirU,     File.GOEMON_JUMPSQUAT,      -1,                         0)
    Character.edit_action_parameters(LIZZY,    Action.LandingAirD,     File.GOEMON_JUMPSQUAT,      -1,                         0)
    Character.edit_action_parameters(LIZZY,    Action.LandingAirX,     File.GOEMON_JUMPSQUAT,      -1,                         0)

    Character.edit_action_parameters(LIZZY, Action.EnterPipe,              File.GOEMON_ENTER_PIPE,             -1,             -1)
    Character.edit_action_parameters(LIZZY, Action.ExitPipe,               File.GOEMON_EXIT_PIPE,              -1,             -1)
    Character.edit_action_parameters(LIZZY, Action.CliffWait,              File.GOEMON_CLIFF_WAIT,             -1,             -1)
    Character.edit_action_parameters(LIZZY, Action.CliffClimbQuick2,       File.GOEMON_CLIFF_CLIMB_QUICK_2,    -1,             -1)
    Character.edit_action_parameters(LIZZY, Action.CliffClimbSlow2,        File.GOEMON_CLIFF_CLIMB_SLOW_2,     -1,             -1)
    Character.edit_action_parameters(LIZZY, Action.CliffAttackQuick1,      File.GOEMON_CLIFF_ATTACK_QUICK_1,   -1,             -1)
    Character.edit_action_parameters(LIZZY, Action.CliffAttackQuick2,      File.GOEMON_CLIFF_ATTACK_QUICK_2,   Goemon.CLIFF_ATTACK_F,             -1)
    Character.edit_action_parameters(LIZZY, Action.CliffAttackSlow2,       File.GOEMON_CLIFF_ATTACK_SLOW_2,    Goemon.CLIFF_ATTACK_S,             -1)
    Character.edit_action_parameters(LIZZY, Action.CliffEscapeQuick2,      File.GOEMON_CLIFF_ESCAPE_QUICK_2,   -1,             -1)
    Character.edit_action_parameters(LIZZY, Action.CliffEscapeSlow1,       File.GOEMON_CLIFF_ESCAPE_SLOW_1,    -1,             -1)
    Character.edit_action_parameters(LIZZY, Action.CliffEscapeSlow2,       File.GOEMON_CLIFF_ESCAPE_SLOW_2,    Goemon.CLIFF_ESCAPE_S2,            -1)
    Character.edit_action_parameters(LIZZY, Action.DownAttackD,            File.GOEMON_DOWN_ATTACK_D,          Goemon.DOWN_ATTACK_D,  -1)
    Character.edit_action_parameters(LIZZY, Action.DownAttackU,            File.GOEMON_DOWN_ATTACK_U,          Goemon.DOWN_ATTACK_U,  -1)
    Character.edit_action_parameters(LIZZY, Action.DownStandD,             File.GOEMON_DOWN_STAND_D,           -1,             -1)
    Character.edit_action_parameters(LIZZY, Action.DownStandU,             File.GOEMON_DOWN_STAND_U,           -1,             -1)
    Character.edit_action_parameters(LIZZY, Action.DownForwardD,           File.GOEMON_DOWN_FORWARD_D,         -1,             -1)
    Character.edit_action_parameters(LIZZY, Action.DownForwardU,           File.GOEMON_DOWN_FORWARD_U,         -1,             -1)
    Character.edit_action_parameters(LIZZY, Action.DownBackD,              File.GOEMON_DOWN_BACK_D,            -1,             -1)
    Character.edit_action_parameters(LIZZY, Action.DownBackU,              File.GOEMON_DOWN_BACK_U,            -1,             -1)


    Character.edit_action_parameters(LIZZY,    Action.EggLay,          File.GOEMON_IDLE,           -1,                         -1)

    Character.edit_action_parameters(LIZZY,    Action.Jab1,            File.GOEMON_JAB1,           Goemon.JAB_1,                      -1)
    Character.edit_action_parameters(LIZZY,    Action.Jab2,            File.GOEMON_JAB2,           Goemon.JAB_2,                      -1)
    Character.edit_action_parameters(LIZZY,    Action.DashAttack,      File.GOEMON_DASH_ATTACK,    Goemon.DASH_ATTACK,                0x40000000)
    Character.edit_action_parameters(LIZZY,    Action.FTiltHigh,       File.GOEMON_FTILT_HIGH,     Goemon.FTILT_HIGH,                 0x10000000)
    Character.edit_action_parameters(LIZZY,    Action.FTilt,           File.GOEMON_FTILT,          Goemon.FTILT,                      0x10000000)
    Character.edit_action_parameters(LIZZY,    Action.FTiltLow,        File.GOEMON_FTILT_LOW,      Goemon.FTILT_LOW,                  0x10000000)
    Character.edit_action_parameters(LIZZY,    Action.UTilt,           File.GOEMON_UTILT,          Goemon.UTILT,                      0x00000000)
    Character.edit_action_parameters(LIZZY,    Action.DTilt,           File.GOEMON_DTILT,          Goemon.DTILT,                      0x00000000)
    Character.edit_action_parameters(LIZZY,    Action.FSmashHigh,      0,                          0x80000000,                 0x00000000)
    Character.edit_action_parameters(LIZZY,    Action.FSmashMidHigh,   0,                          0x80000000,                 0x00000000)
    Character.edit_action_parameters(LIZZY,    Action.FSmash,          File.GOEMON_FSMASH,         Goemon.FSMASH,                     0x00000000)
    Character.edit_action_parameters(LIZZY,    Action.FSmashMidLow,    0,                          0x80000000,                 0x00000000)
    Character.edit_action_parameters(LIZZY,    Action.FSmashLow,       0,                          0x80000000,                 0x00000000)
    Character.edit_action_parameters(LIZZY,    Action.USmash,          File.GOEMON_USMASH,         Goemon.USMASH,                     0x00000000)
    Character.edit_action_parameters(LIZZY,    Action.DSmash,          File.GOEMON_DSMASH,         Goemon.DSMASH,                     0x00000000)
    Character.edit_action_parameters(LIZZY,    Action.AttackAirN,      File.GOEMON_NAIR,           Goemon.NAIR,                       -1)
    Character.edit_action_parameters(LIZZY,    Action.AttackAirF,      File.GOEMON_FAIR,           Goemon.FAIR,                       -1)
    Character.edit_action_parameters(LIZZY,    Action.AttackAirB,      File.GOEMON_BAIR,           Goemon.BAIR,                       -1)
    Character.edit_action_parameters(LIZZY,    Action.AttackAirU,      File.GOEMON_UAIR,           Goemon.UAIR,                       -1)
    Character.edit_action_parameters(LIZZY,    Action.AttackAirD,      File.GOEMON_DAIR,           Goemon.DAIR,                       0x00000000)
    Character.edit_action_parameters(LIZZY,    Action.BatSmash,        -1,                         Goemon.BAT_SMASH,                  -1)
    Character.edit_action_parameters(LIZZY,    Action.HeavyItemThrowF, -1,                         Goemon.HEAVY_ITEM_THROW_F,         -1)
    Character.edit_action_parameters(LIZZY,    Action.HeavyItemThrowB, -1,                         Goemon.HEAVY_ITEM_THROW_B,         -1)
    Character.edit_action_parameters(LIZZY,    Action.HeavyItemThrowSmashF, -1,                    Goemon.HEAVY_ITEM_THROW_SMASH_F,   -1)
    Character.edit_action_parameters(LIZZY,    Action.HeavyItemThrowSmashB, -1,                    Goemon.HEAVY_ITEM_THROW_SMASH_B,   -1)
    Character.edit_action_parameters(LIZZY,    Action.Grab,            File.GOEMON_GRAB,           Goemon.GRAB,                         -1)
    Character.edit_action_parameters(LIZZY,    Action.GrabPull,        File.GOEMON_GRAB_PULL,      -1,                         -1)
    Character.edit_action_parameters(LIZZY,    Action.ThrowF,          File.GOEMON_THROW_FORWARD,  Goemon.FTHROW,                     -1)
    Character.edit_action_parameters(LIZZY,    Action.ThrowB,          File.GOEMON_THROW_BACKWARD, Goemon.BTHROW,                     -1)
    Character.edit_action_parameters(LIZZY,    Action.Jab3,            File.GOEMON_JAB3,           Goemon.JAB_3,                      -1)
    Character.edit_action_parameters(LIZZY,    Action.USP,             File.GOEMON_USP_LOOP,       Goemon.USP_IDLE,                    0)
    // Character.edit_action_parameters(LIZZY,    Action.USPTurn,         0x1FB,                      0x80000000,               0)
    Character.edit_action_parameters(LIZZY,    Action.USPAttack,       File.GOEMON_USP_ATTACK,     Goemon.USP_ATTACK,                  0)
    Character.edit_action_parameters(LIZZY,    Action.USPJump,         File.GOEMON_USP_JUMP,       Goemon.USP_JUMP,                    0)
    Character.edit_action_parameters(LIZZY,    Action.USPEscape,       File.GOEMON_USP_ESCAPE,     Goemon.USP_ESCAPE,                  0)
    Character.edit_action_parameters(LIZZY,    Action.Entry_R,         File.GOEMON_ENTRY,          Goemon.ENTRY,                 -1)
    Character.edit_action_parameters(LIZZY,    Action.Entry_L,         File.GOEMON_ENTRY,          Goemon.ENTRY,                 -1)
    Character.edit_action_parameters(LIZZY,    Action.ShieldOn, 		File.GOEMON_SHIELD_ON,   	-1,                         -1)
	Character.edit_action_parameters(LIZZY,    Action.ShieldOff, 		File.GOEMON_SHIELD_OFF,   	-1,                         -1)


    // Modify Actions             // Action             // Staling ID   // Main ASM                     // Interrupt/Other ASM          // Movement/Physics ASM         // Collision ASM
    Character.edit_action(LIZZY, Action.USP,           0x11,           GoemonUSP.main_,                GoemonUSP.interrupt_,           GoemonUSP.physics_,             GoemonUSP.collision_)
    // Character.edit_action(LIZZY, Action.USPTurn,       0x11,           GoemonUSP.turn_main_,           GoemonUSP.interrupt_,           GoemonUSP.physics_,             GoemonUSP.collision_)
    Character.edit_action(LIZZY, Action.USPAttack,     0x11,           GoemonUSP.attack_main_,         0,                              GoemonUSP.physics_,             GoemonUSP.collision_)
    Character.edit_action(LIZZY, Action.USPJump,       0x11,           GoemonUSP.jump_main_,           0,                              GoemonUSP.jump_physics_,        GoemonUSP.collision_)
    Character.edit_action(LIZZY, Action.USPEscape,     0x11,           GoemonUSP.escape_main_,         0,                              0x800D9160,                     GoemonUSP.collision_)

    // Add Action Parameters                // Action Name      // Base Action  // Animation                // Moveset Data             // Flags
    Character.add_new_action_params(LIZZY, DSPGround,          -1,             File.GOEMON_DSPG,           Goemon.DSP,                        0x1FF00000)
    Character.add_new_action_params(LIZZY, DSPGroundPull,      -1,             File.GOEMON_DSP_PULL,       Goemon.DSP_PULL,                   0x5FF00000)
    Character.add_new_action_params(LIZZY, DSPGAttack,         -1,             File.GOEMON_DSPG_ATTACK,    Goemon.DSP_ATTACK,                 0x00000000)
    Character.add_new_action_params(LIZZY, DSPGBreak,          -1,             File.GOEMON_DSPG_BREAK,     Goemon.DSP_BREAK,                  0x1FF00000)
    Character.add_new_action_params(LIZZY, DSPAir,             -1,             File.GOEMON_DSPA,           Goemon.DSP_AIR,                    0x1FF00000)
    Character.add_new_action_params(LIZZY, DSPAirPull,         -1,             File.GOEMON_DSP_PULL,       Goemon.DSP_PULL,                   0x5FF00000)
    Character.add_new_action_params(LIZZY, DSPAAttack,         -1,             File.GOEMON_DSPA_ATTACK,    Goemon.DSP_ATTACK,                 0x00000000)
    Character.add_new_action_params(LIZZY, DSPABreak,          -1,             File.GOEMON_DSPA_BREAK,     Goemon.DSP_BREAK,                  0x1FF00000)
    Character.add_new_action_params(LIZZY, DSPEnd,             -1,             File.GOEMON_DSP_END,        0x80000000,                 0x00000000)

    // Add Actions                   // Action Name     // Base Action  //Parameters                    // Staling ID   // Main ASM                     // Interrupt/Other ASM          // Movement/Physics ASM             // Collision ASM
    Character.add_new_action(LIZZY, DSPGround,         -1,             ActionParams.DSPGround,         0x1E,           GoemonDSP.main_,                0,                              0x800D8BB4,                         GoemonDSP.ground_collision_)
    Character.add_new_action(LIZZY, DSPGroundPull,     -1,             ActionParams.DSPGroundPull,     0x1E,           GoemonDSP.pull_main_,           0,                              0x800D8C14,                         GoemonDSP.shared_ground_collision_)
    Character.add_new_action(LIZZY, DSPGroundWallPull, -1,             ActionParams.DSPGroundPull,     0x1E,           GoemonDSP.wall_pull_main_,      0,                              0x800D8C14,                         GoemonDSP.shared_ground_collision_)
    Character.add_new_action(LIZZY, DSPGAttack,        -1,             ActionParams.DSPGAttack,        0x1E,           0x800D94C4,                     0,                              0x800D8BB4,                         GoemonDSP.shared_ground_collision_)
    Character.add_new_action(LIZZY, DSPGBreak,         -1,             ActionParams.DSPGBreak,         0x1E,           0x800D94C4,                     0,                              0x800D8BB4,                         GoemonDSP.shared_ground_collision_)
    Character.add_new_action(LIZZY, DSPAir,            -1,             ActionParams.DSPAir,            0x1E,           GoemonDSP.main_,                0,                              0x800D90E0,                         GoemonDSP.air_collision_)
    Character.add_new_action(LIZZY, DSPAirPull,        -1,             ActionParams.DSPAirPull,        0x1E,           GoemonDSP.pull_main_,           0,                              0x800D93E4,                         GoemonDSP.shared_air_collision_)
    Character.add_new_action(LIZZY, DSPAirWallPull,    -1,             ActionParams.DSPAirPull,        0x1E,           GoemonDSP.wall_pull_main_,      0,                              0x800D93E4,                         GoemonDSP.shared_air_collision_)
    Character.add_new_action(LIZZY, DSPAAttack,        -1,             ActionParams.DSPAAttack,        0x1E,           0x800D94E8,                     0,                              0x800D91EC,                         GoemonDSP.shared_air_collision_)
    Character.add_new_action(LIZZY, DSPABreak,         -1,             ActionParams.DSPABreak,         0x1E,           0x800D94E8,                     0,                              0x800D90E0,                         GoemonDSP.shared_air_collision_)
    Character.add_new_action(LIZZY, DSPEnd,            -1,             ActionParams.DSPEnd,            0x1E,           0x800D94E8,                     0,                              0x800D9160,                         GoemonDSP.end_collision_)

    // Modify Menu Action Parameters                    // Action       // Animation                    // Moveset Data    // Flags
    Character.edit_menu_action_parameters(LIZZY,       0x0,            File.GOEMON_IDLE,               IDLE,           -1)
    Character.edit_menu_action_parameters(LIZZY,       0x1,            File.GOEMON_VICTORY_2,                -1,            -1)
    Character.edit_menu_action_parameters(LIZZY,       0x2,            File.GOEMON_VICTORY_2,          Goemon.VICTORY_2,      -1)
    Character.edit_menu_action_parameters(LIZZY,       0x3,            File.GOEMON_VICTORY_3,          Goemon.SUDDEN_IMPACT,  -1)
    Character.edit_menu_action_parameters(LIZZY,       0x4,            File.GOEMON_CSS,                Goemon.CSS,            -1)
    Character.edit_menu_action_parameters(LIZZY,       0x5,            File.GOEMON_CLAP,                -1,            -1)
    Character.edit_menu_action_parameters(LIZZY,       0xD,            File.GOEMON_1P_POSE,            Goemon.ONEP,           -1)
    Character.edit_menu_action_parameters(LIZZY,       0xE,            File.GOEMON_1P_CPU,             Goemon.CPU,            -1)
    Character.edit_menu_action_parameters(LIZZY,       0xA,            File.GOEMON_PUPPET_UP,          -1,             -1)

    Character.table_patch_start(ground_usp, Character.id.LIZZY, 0x4)
    dw      GoemonUSP.ground_initial_
    OS.patch_end()
    Character.table_patch_start(air_usp, Character.id.LIZZY, 0x4)
    dw      GoemonUSP.air_initial_
    OS.patch_end()
    Character.table_patch_start(ground_dsp, Character.id.LIZZY, 0x4)
    dw      GoemonDSP.ground_initial_
    OS.patch_end()
    Character.table_patch_start(air_dsp, Character.id.LIZZY, 0x4)
    dw      GoemonDSP.air_initial_
    OS.patch_end()
    
    // Setting original variant to Goemon
    Character.table_patch_start(variant_original, Character.id.LIZZY, 0x4)
    dw      Character.id.GOEMON
    OS.patch_end()

    // Allows Goemon to use his entry which is similar to Link
    Character.table_patch_start(entry_action, Character.id.LIZZY, 0x8)
    dw Action.Entry_R, Action.Entry_L
    OS.patch_end()
    Character.table_patch_start(entry_script, Character.id.LIZZY, 0x4)
    dw Goemon.goemon_entry_routine_
    OS.patch_end()

    // Set crowd chant FGM.
    Character.table_patch_start(crowd_chant_fgm, Character.id.LIZZY, 0x2)
    dh  0x0557
    OS.patch_end()

    // Set Kirby hat_id
    Character.table_patch_start(kirby_inhale_struct, 0x2, Character.id.LIZZY, 0xC)
    dh 0x22
    OS.patch_end()

    // Set default costumes
    Character.set_default_costumes(Character.id.LIZZY, 0, 1, 2, 3, 4, 1, 2)
    Teams.add_team_costume(YELLOW, LIZZY, 0x0)

    // Shield colors for costume matching
    Character.set_costume_shield_colors(LIZZY, BROWN, BLUE, GREEN, WHITE, PINK, BLACK, NA, NA)

    // Set action strings
    Character.table_patch_start(action_string, Character.id.LIZZY, 0x4)
    dw  Action.action_string_table
    OS.patch_end()

    // Set Remix 1P ending music
    Character.table_patch_start(remix_1p_end_bgm, Character.id.LIZZY, 0x2)
    dh {MIDI.id.KAI_HIGHWAY}
    OS.patch_end()
}
