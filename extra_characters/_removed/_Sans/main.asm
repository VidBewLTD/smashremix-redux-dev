// Sans.asm
// JNess-based setup (same skeleton family, so base Ness animations are safe).
// Mirrors src/JNess/JNess.asm: only the 7 JNess movesets are overridden,
// everything else (including PK Fire / PK Thunder) intentionally uses base
// Ness data (-1) exactly like JNess does. Do NOT point Sans at File.LUCAS_*
// assets: Lucas has a different bone layout and that crashes at PC 8016E1F8.

scope Sans {
    // NOTE: do NOT manually `insert` moveset files here. character_appender.py
    // auto-inserts every moveset/*.bin (as moveset_X: insert X,"moveset/X.bin"),
    // so a manual insert redefines the symbol and fails with
    // "constant cannot be modified". The 7 JNess movesets
    // (UTILT/DSMASH/NEUTRAL2/UAIR/USMASH/FSMASH/PKTHUNDER2, byte-identical to
    // src/JNess/Moveset/) are referenced by label below.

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

    // Use Ness's action strings (same IDs as JNess).
    Character.table_patch_start(action_string, Character.id.SANS, 0x4)
    dw  Action.NESS.action_string_table
    OS.patch_end()

    // Skip base-Ness entry script (custom model has no matching entry choreography).
    Character.table_patch_start(entry_script, Character.id.SANS, 0x4)
    dw 0x8013DD68
    OS.patch_end()

    // Crowd chant (CHANT.aifc). Must be 0x2 with dh, matching all other characters.
    Character.table_patch_start(crowd_chant_fgm, Character.id.SANS, 0x2)
    dh FGM.CHANT
    OS.patch_end()

    // Remix 1P ending music (same as JNess).
    Character.table_patch_start(remix_1p_end_bgm, Character.id.SANS, 0x2)
    dh {MIDI.id.POLLYANNA}
    OS.patch_end()

    // Ness-style double-jump physics (same as JNess).
    Character.table_patch_start(ness_jump, Character.id.SANS, 0x1)
    db      OS.TRUE;     OS.patch_end();
}
