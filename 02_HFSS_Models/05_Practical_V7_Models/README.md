# V7 HFSS projects

Original AEDT project files supplied on 18 December 2026. The Two_Mode_Baseline folder preserves the ON/OFF V7 baseline. Angular_10Modes contains eight projects corresponding to successful angular runs, including the verified OFF 0-degree ten-mode repeat added 19 December 2026. The unsuccessful OFF Theta45 model (Student Edition mesh limit) is kept separately under Unsuccessful_Run; use the FreshMesh project for the successful 45-degree OFF case. These are project files only; no .aedtresults folders were supplied. The models have been byte-verified, not re-solved in HFSS.

See [angular data and provenance](../../03_Simulation_Data/04_V7_Angular_Characterization/README.md).

The new OFF 0° repeat was inspected for saved settings; convergence and response are supported by the user's supplied screenshots and exact CSV exports. See [verification note](../../03_Simulation_Data/04_V7_Angular_Characterization/HFSS_OFF_Theta00_Verification.md).

## 25 December 2026: intermediate-angle models

Five successful model definitions (including original and verified 37.5° OFF) were added to Angular_10Modes. Two mesh-limited attempts are in Unsuccessful_Run. Prefer `RIS_Unit_Cell_Practical_OFF_V7_Theta37p5_Verification.aedt` for 37.5° OFF. All seven files were byte-verified and settings inspected. No solved-result folders supplied. See [raw CSV verification](../../HFSS_Intermediate_Angle_CSV_Verification.md).
