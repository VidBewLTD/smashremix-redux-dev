// Sans.asm - minimal action/animation mapping to prevent crashes
// Sans is a NESS clone with 36 custom animations. Previously main.asm was empty,
// so the game used base Ness animations on Sans' custom model for every action,
// which crashes on actions where the bone layout differs. Map all available
// custom anims and keep everything else on base Ness data (-1).

scope Sans {
    // Insert Moveset files
    insert UTILT, "moveset/UTILT.bin"
    insert DSMASH, "moveset/DSMASH.bin"
    insert NEUTRAL2, "moveset/NEUTRAL2.bin"
    insert UAIR, "moveset/UAIR.bin"
    insert USMASH, "moveset/USMASH.bin"
    insert FSMASH, "moveset/FSMASH.bin"
    insert PKTHUNDER2, "moveset/PKTHUNDER2.bin"

    // -1 means no change from the character from which this one was cloned
    // Modify Action Parameters             // Action               // Animation                // Moveset Data             // Flags
    Character.edit_action_parameters(SANS, Action.Jab2,            -1,                         NEUTRAL2,                   -1)
    Character.edit_action_parameters(SANS, Action.AttackAirU,      -1,                         UAIR,                       -1)
    Character.edit_action_parameters(SANS, Action.UTilt,           -1,                         UTILT,                      -1)
    Character.edit_action_parameters(SANS, Action.USmash,          -1,                         USMASH,                     -1)
    Character.edit_action_parameters(SANS, Action.DSmash,          -1,                         DSMASH,                     -1)
    Character.edit_action_parameters(SANS, Action.FSmash,          -1,                         FSMASH,                     -1)
    Character.edit_action_parameters(SANS, 0xEC,                   -1,                         PKTHUNDER2,                 -1)
    Character.edit_action_parameters(SANS, 0xE7,                   -1,                         PKTHUNDER2,                 -1)

    // Modify Menu Action Parameters        // Action          // Animation                // Moveset Data             // Flags


    // Skip base-Ness entry script (custom model has no matching entry choreography).
    Character.table_patch_start(entry_script, Character.id.SANS, 0x4)
    dw 0x8013DD68
    OS.patch_end()

    // Crowd chant (CHANT.aifc). Must be 0x2 with dh, matching all other characters.
    Character.table_patch_start(crowd_chant_fgm, Character.id.SANS, 0x2)
    dh FGM.CHANT
    OS.patch_end()
}
