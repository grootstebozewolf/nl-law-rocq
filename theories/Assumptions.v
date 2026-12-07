(** * Assumption audit: every headline theorem is closed under the global context. *)
From NLLaw Require Import Params2026 Box1 Kortingen Combined Marginal AOW Examples.
From NLLaw Require Import Bezit Vermoedens BezitGevolgen BezitVoorbeelden.
From NLLaw Require Import Verjaring105 Verjaring105Wijziging.

Print Assumptions ib_box1_nonneg.
Print Assumptions levy_nonneg.
Print Assumptions ib_cont_monotone.
Print Assumptions colIII_2_is_floor.
Print Assumptions colIII_3_is_floor.
Print Assumptions ib_box1_vs_cont.
Print Assumptions ib_box1_not_monotone_b1.
Print Assumptions ib_box1_monotone_off_windows.
Print Assumptions ahk_bounds.
Print Assumptions ak_bounds.
Print Assumptions ahk_antitone.
Print Assumptions ahk_zero.
Print Assumptions ak_zero.
Print Assumptions ak_plateau.
Print Assumptions applied_le_levy.
Print Assumptions net_nonneg.
Print Assumptions cap_binds_low.
Print Assumptions net_pos_above.
Print Assumptions mr_B1b.
Print Assumptions mr_B7.
Print Assumptions mr_B9.
Print Assumptions marginal_exceeds_top_rate.
Print Assumptions step_bounds.
Print Assumptions step_in_ak_window.
Print Assumptions net_not_monotone.
Print Assumptions max_rate_attained.
Print Assumptions ahk_aow_below_published.
Print Assumptions colIII_pre46_floor.

(** ** Possession slice, BW Boek 3 Titel 5 (art. 3:107 - 3:125).
    The headline list; scripts/audit.sh also audits every theorem,
    lemma and example automatically. *)
Print Assumptions stap_wf.
Print Assumptions verloop_wf.
Print Assumptions bezit_onmiddellijk_of_middellijk.
Print Assumptions onmiddellijk_niet_middellijk.
Print Assumptions houder_onmiddellijk_of_middellijk.
Print Assumptions bezitter_uniek.
Print Assumptions houdt_bezit_of_houder.
Print Assumptions bezit_slechts_verkregen_door.
Print Assumptions bezit_verloop_verkregen_door.
Print Assumptions houder_wordt_bezitter_alleen_door_titelwijziging_3_111.
Print Assumptions eigen_handeling_houder_geen_effect.
Print Assumptions houder_eigen_handelingen_geen_effect.
Print Assumptions tegenspraak_3_111.
Print Assumptions tegenspraak_niet_kenbaar_3_111.
Print Assumptions tegenspraak_niet_gericht_3_111.
Print Assumptions tegenspraak_zonder_titel_kwade_trouw.
Print Assumptions verkrijging_krachtens_rechtsverhouding_3_110.
Print Assumptions verkrijging_voor_bezitter_behoudt_houders_3_110.
Print Assumptions verkrijging_voor_nieuwe_bezitter_3_110.
Print Assumptions inbezitneming_3_113.
Print Assumptions terugneming_door_bezitter.
Print Assumptions losse_machtsuitoefening_3_113_lid2.
Print Assumptions feitelijke_overdracht_3_114.
Print Assumptions constitutum_possessorium_3_115_a.
Print Assumptions brevi_manu_3_115_b.
Print Assumptions longa_manu_zonder_erkenning_3_115_c.
Print Assumptions longa_manu_3_115_c.
Print Assumptions geen_3_115_voor_rechten.
Print Assumptions opvolging_bezit_3_116.
Print Assumptions opvolging_houderschap_3_116.
Print Assumptions opvolging_erfgenaam_in_keten_3_116.
Print Assumptions opvolging_houder_erft_van_bezitter_3_116.
Print Assumptions opvolging_vermenging.
Print Assumptions bezitsverlies_3_117.
Print Assumptions trouw_bit_onveranderd_zelfde_bezitter.
Print Assumptions goede_trouw_blijft_3_118_lid2.
Print Assumptions goede_trouw_blijft_verloop_3_118_lid2.
Print Assumptions vermoeden_bezit_3_109.
Print Assumptions vermoeden_bezit_wijkt_3_109.
Print Assumptions vermoeden_bezit_juist_bij_volledig_dossier.
Print Assumptions vermoeden_recht_3_119.
Print Assumptions vermoeden_recht_wijkt_3_119.
Print Assumptions vermoeden_recht_wijkt_registergoed_3_119_lid2.
Print Assumptions registergoed_lid2_niet_vastgesteld_3_119.
Print Assumptions vermoeden_recht_juist_bij_volledig_dossier.
Print Assumptions vermoeden_recht_juist_beslisbaar.
Print Assumptions goede_trouw_vereist_redelijkheid_3_118_lid1.
Print Assumptions vermoeden_goede_trouw_3_118_lid3.
Print Assumptions bewijs_kwade_trouw_3_118_lid3.
Print Assumptions vergoeding_nonneg.
Print Assumptions beperking_begrensd_3_120_lid2.
Print Assumptions vruchten_dekken_kosten_3_120_lid2.
Print Assumptions na_inroepen_alleen_verrijking_3_121_lid3.
Print Assumptions kwade_trouw_vergoeding_begrensd_3_121_lid2.
Print Assumptions goede_trouw_minder_vruchten.
Print Assumptions lid4_als_goede_trouw_3_120.
Print Assumptions opschorting_eindigt_bij_betaling.
Print Assumptions overdracht_bevrijdt_3_122.
Print Assumptions wegnemen_vermindert_vergoeding_3_123.
Print Assumptions wegnemen_zonder_herstel_3_123.
Print Assumptions voorwaarden_3_125_vervuld.
Print Assumptions geweld_breekt_beter_recht_3_125_lid2.
Print Assumptions beter_recht_wint_3_125_lid2.
Print Assumptions te_laat_3_125_lid1.
Print Assumptions verlies_voor_verkrijging_3_125_lid1.
Print Assumptions fiets_vermoeden_is_geen_waarheid.
Print Assumptions auto_eigen_wil.
Print Assumptions auto_terugneming.
Print Assumptions schilderij_constitutum.
Print Assumptions erfgenaam_kwade_trouw_algemeen.
Print Assumptions erfgenaam_in_keten.
Print Assumptions erfgenaam_houder_van_bezitter.
Print Assumptions woning_vermoeden_blijft.
Print Assumptions termijn_29_februari.

(** ** Cycle 2026-12-07 (docs/cycles/2026-12-07-verjaring-3-105-lid2-cirkel.md):
    3:105 lid 2 and 3:125 lid 2 decide each other. *)
Print Assumptions qex_3_105_lid2_twee_uitkomsten.
Print Assumptions qex_3_105_lid2_precies_twee.
Print Assumptions huidig_niet_eenduidig.
Print Assumptions gewijzigd_eenduidig.
Print Assumptions gewijzigd_kiest_huidige_uitkomst.
Print Assumptions gewijzigd_gelijk_bij_eenduidig.
Print Assumptions huidig_dubbelzinnig_precies.
Print Assumptions gewijzigd_qex_klok.
Print Assumptions gewijzigd_qex_klok_enige.
