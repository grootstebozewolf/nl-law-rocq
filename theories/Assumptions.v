(** * Assumption audit: every headline theorem is closed under the global context. *)
From NLLaw Require Import Params2026 Box1 Kortingen Combined Marginal AOW Examples.
From NLLaw Require Import Bezit Vermoedens BezitGevolgen BezitVoorbeelden.
From NLLaw Require Import Verjaring105 Verjaring105Wijziging.
From NLLaw Require Import Eigendom Natrekking RoerendeZaken Vinding Onroerend EigendomSamenhang EigendomVoorbeelden.
From NLLaw Require Import Specificatie516 Specificatie516Wijziging.
From NLLaw Require Import TariefKolomIII TariefKolomIIIWijziging.
From NLLaw Require Import ArbeidskortingVenster ArbeidskortingWijziging.
From NLLaw Require Import JonggehandicaptenOuderenkorting JonggehandicaptenOuderenkortingWijziging.
From NLLaw Require Import PartnerOpname PartnerOpnameWijziging.
From NLLaw Require Import PartnerRangorde PartnerRangordeWijziging.
From NLLaw Require Import LoonbelastingArbeidskorting LoonbelastingArbeidskortingWijziging.
From NLLaw Require Import InvesteringsaftrekCaribisch InvesteringsaftrekCaribischWijziging.
From NLLaw Require Import DesinvesteringBosbedrijf DesinvesteringBosbedrijfWijziging DesinvesteringPerAftrek DesinvesteringPerAftrekWijziging.
From NLLaw Require Import StartersaftrekArbeidsongeschiktheid StartersaftrekArbeidsongeschiktheidWijziging.
From NLLaw Require Import InflatiecorrectieGezinshulp InflatiecorrectieGezinshulpWijziging.
From NLLaw Require Import Zorgkostendrempel ZorgkostendrempelWijziging.
From NLLaw Require Import AhkDrempelVerwijzing AhkDrempelVerwijzingWijziging.
From NLLaw Require Import Meewerkaftrek MeewerkaftrekWijziging.
From NLLaw Require Import ZelfstandigenaftrekAow ZelfstandigenaftrekAowWijziging.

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

(** ** Slice 3: eigendom, BW 5:1 - 5:24. *)
Print Assumptions verstreken_monotoon.
Print Assumptions datum_leb_trans.
Print Assumptions binnen_het_jaar_verstreken.
Print Assumptions jaar_na_29_februari.
Print Assumptions vrij_gebruik_uniek_5_1_lid2.
Print Assumptions gebruik_begrensd_5_1_lid2.
Print Assumptions vruchten_bezitter_te_goeder_trouw_3_120_5_1.
Print Assumptions vruchten_kwade_trouw_eigenaar_5_1_lid3.
Print Assumptions opeisen_ook_van_houder_5_2.
Print Assumptions eigenaar_vindt_wederpartij_5_2.
Print Assumptions geen_opeising_bij_recht_5_2.
Print Assumptions alleen_eigenaar_eist_op_5_2.
Print Assumptions bestanddeel_volgt_5_3.
Print Assumptions bestanddeel_transitief_5_3.
Print Assumptions wet_anders_5_3.
Print Assumptions eig_5_3_stabiel.
Print Assumptions natrekking_via_5_3.
Print Assumptions occupatie_5_4.
Print Assumptions geen_eigendom_door_inbezitneming_van_andermans_zaak.
Print Assumptions geen_occupatie_onroerend_5_4.
Print Assumptions vinder_niet_binnen_jaar_5_6_lid1.
Print Assumptions vinder_wordt_eigenaar_5_6_lid1.
Print Assumptions vinder_blijft_eigenaar_5_6.
Print Assumptions geen_melding_geen_eigendom_5_6.
Print Assumptions trage_aangifte_geen_eigendom_5_6.
Print Assumptions rechthebbende_tijdig_5_6_lid4.
Print Assumptions lid2_sluit_lid1_uit_5_6.
Print Assumptions niet_kostbaar_drie_maanden_5_6_lid2.
Print Assumptions vinder_of_burgemeester_5_6.
Print Assumptions geen_beloning_na_afgifte_5_7.
Print Assumptions beloning_vereist_plichten_5_10_lid2.
Print Assumptions dier_twee_weken_5_8_lid3.
Print Assumptions tijdig_betaald_5_10.
Print Assumptions vinder_tijdig_5_11.
Print Assumptions schat_gelijke_delen_5_13_lid1.
Print Assumptions schat_eigen_grond_5_13_lid1.
Print Assumptions schat_geen_derde_5_13.
Print Assumptions waarde_alleen_niet_strijdig.
Print Assumptions strijdige_gronden_5_14_lid3.
Print Assumptions hoofdzaak_eigenaar_5_14_lid1.
Print Assumptions waarde_bepaalt_hoofdzaak_5_14_lid3.
Print Assumptions mede_eigendom_5_14_lid2.
Print Assumptions geen_derde_5_14.
Print Assumptions zelfde_eigenaar_5_14.
Print Assumptions vorming_voor_zichzelf_5_16_lid2.
Print Assumptions geringe_kosten_5_16_lid2.
Print Assumptions eigen_materiaal_5_16_lid1.
Print Assumptions prijsgeven_met_oogmerk_5_18.
Print Assumptions prijsgeven_zonder_oogmerk_5_18.
Print Assumptions prijsgeven_door_niet_eigenaar_5_18.
Print Assumptions prijsgeven_dan_occupatie.
Print Assumptions tam_dier_niet_verwilderd_5_19_lid1.
Print Assumptions wild_dier_achtervolgd_5_19_lid2.
Print Assumptions dier_verloren_dan_occupatie.
Print Assumptions onroerend_nooit_onbeheerd_5_24.
Print Assumptions andere_eigenaar_5_24.
Print Assumptions geen_occupatie_onroerend_5_4_5_24.
Print Assumptions opeising_weerlegt_3_119_5_2.
Print Assumptions vermoeden_blokkeert_opeising_3_119_5_2.
Print Assumptions opeising_juist_5_2.
Print Assumptions verkrijger_3_105_heeft_5_1.
Print Assumptions eigenaar_klok_onbepaald_huidig.
Print Assumptions eigenaar_bepaald_gewijzigd.
Print Assumptions klok_tom_geen_revindicatie.
Print Assumptions portemonnee_eigenaar.
Print Assumptions portemonnee_schrikkel_grens.
Print Assumptions wiel_5_3.
Print Assumptions wiel_geen_revindicatie.
Print Assumptions wijn_strijdig.
Print Assumptions beeld_dief_eigenaar.
Print Assumptions boom_frank.
Print Assumptions kabel_netbeheerder.
Print Assumptions hert_bert.
Print Assumptions kavel_geen_occupatie.
Print Assumptions dossier_los_beide.

(** ** Cycle 2, 2026-12-07 (docs/cycles/2026-12-07-specificatie-5-16-kwade-trouw.md):
    5:16 lid 2 launders stolen material past 3:86. *)
Print Assumptions huidig_vorming_sluit_3_86_uit.
Print Assumptions qex_5_16_witwassen.
Print Assumptions qex_5_16_arbeid_beslist.
Print Assumptions qex_5_16_kwade_koper_beter_af.
Print Assumptions gewijzigd_gelijk_zonder_kwade_trouw.
Print Assumptions gewijzigd_arbeid_irrelevant.
Print Assumptions gewijzigd_kwade_trouw_als_geringe_kosten.
Print Assumptions gewijzigd_gelijk_goede_trouw_vormer.
Print Assumptions gewijzigd_gelijk_zonder_vorming.
Print Assumptions gewijzigd_vorming_neutraal.
Print Assumptions gewijzigd_kwade_koper_niet_beschermd.
Print Assumptions gewijzigd_qex_witwassen.
Print Assumptions gewijzigd_qex_arbeid.

(** ** Cycle 3, 2026-12-08 (docs/cycles/2026-12-08-tarief-kolom-iii-daling.md):
    column III of art. 2.10 / 2.10a / 2.12 IB 2001 is rounded down, so the
    tariff drops at each row boundary. *)
Print Assumptions art_2_10_is_ib_box1.
Print Assumptions kolomIII_onder_vorige_regel_2026.
Print Assumptions qex_2_10_bram_betaalt_minder.
Print Assumptions qex_2_10_netto_ook_lager.
Print Assumptions huidig_2_10_daling_na_b1.
Print Assumptions huidig_2_10_daling_na_b2.
Print Assumptions qex_2_10a_meer_inkomen_minder_belasting.
Print Assumptions qex_2_12_meer_inkomen_minder_belasting.
Print Assumptions tarief_gewijzigd_ge_huidig_3.
Print Assumptions tarief_gewijzigd_qex_2_10.
Print Assumptions tarief_gewijzigd_qex_2_10_netto.
Print Assumptions tarief_gewijzigd_qex_2_10a.
Print Assumptions tarief_gewijzigd_qex_2_12.
Print Assumptions tarief_gewijzigd_2_10_monotoon_2026.
Print Assumptions tarief_gewijzigd_2_10a_monotoon_2026.
Print Assumptions tarief_gewijzigd_2_12_monotoon_2026.
Print Assumptions tarief_gewijzigd_2_10_gelijk_buiten_vensters.
Print Assumptions tarief_gewijzigd_2_10a_gelijk_buiten_vensters.
Print Assumptions tarief_gewijzigd_2_12_gelijk_buiten_venster.
Print Assumptions tarief_gewijzigd_2_10_meer_begrensd.
Print Assumptions tarief_gewijzigd_2_10_niet_boven_ongerond.
Print Assumptions tarief_gewijzigd_lezingen_gelijk_2026.

(** Cycle 4 (2026-12-09): arbeidskorting maximum of onderdeel a vs threshold of b. *)
Print Assumptions ak_a_is_10_7_lid_2_afgerond.
Print Assumptions ak_a_onder_quotient.
Print Assumptions ak_a_nog_niet_maximaal_bij_drempel.
Print Assumptions ak_a_maximaal_vanaf_41_cent.
Print Assumptions qex_fenna_betaalt_minder.
Print Assumptions qex_verschil.
Print Assumptions ak_stijgt_sneller_dan_heffing_in_venster.
Print Assumptions net_in_venster.
Print Assumptions huidig_net_daling_in_venster.
Print Assumptions net_niet_monotoon_in_venster.
Print Assumptions venster_in_vijf_van_dertien_jaren.

(** Cycle 4 Green: art. 10.7 lid 8, percentage of onderdeel a rounded up. *)
Print Assumptions opgerond_naar_boven_bereikt.
Print Assumptions opgerond_naar_boven_minimaal.
Print Assumptions ak_a_nieuw_is_8325.
Print Assumptions ak_a_nieuw_maximaal_voor_drempel.
Print Assumptions ak_a_nieuw_maximaal_vanaf_drempel.
Print Assumptions qex_fenna_betaalt_niet_minder.
Print Assumptions net_nieuw_venster_niet_dalend.
Print Assumptions ak_nieuw_gelijk_vanaf_41_cent.
Print Assumptions net_nieuw_gelijk_vanaf_41_cent.
Print Assumptions ak_nieuw_hoogstens_11_97_cent_meer.
Print Assumptions net_nieuw_hoogstens_11_97_cent_minder.
Print Assumptions monotoon_uit_stappen.
Print Assumptions ak_nieuw_stap.
Print Assumptions net_nieuw_stap_tot_b1.
Print Assumptions net_nieuw_monotoon_tot_b1.
Print Assumptions geen_venster_in_enig_jaar_2014_2026.
Print Assumptions geen_venster_algemeen.

(** Cycle 6 Red: art. 8.16a lid 1 with art. 8.17, jonggehandicaptenkorting and ouderenkorting. *)
Print Assumptions qex_ouderenkorting_nihil.
Print Assumptions qex_wanda_totaal_nihil.
Print Assumptions qex_wanda_vorig_jaar_krijgt_923.
Print Assumptions qex_ouder_worden_kost_923.
Print Assumptions ouderen_ten_minste_jongg_tot.
Print Assumptions ouderen_minder_dan_jongg_vanaf.
Print Assumptions ouderen_nihil_vanaf.
Print Assumptions ouderen_positief_tot.
Print Assumptions huidig_minder_dan_jongg_alleen.
Print Assumptions huidig_nihil_vanaf.

(** Cycle 6 Green: art. 8.16a, jonggehandicaptenkorting reduced by the ouderenkorting. *)
Print Assumptions nieuw_wanda.
Print Assumptions nieuw_wanda_niet_slechter_dan_vorig_jaar.
Print Assumptions nieuw_is_het_grootste.
Print Assumptions behoud_zonder_aow_leeftijd.
Print Assumptions behoud_zonder_wajong_recht.
Print Assumptions behoud_zolang_ouderenkorting_ten_minste.
Print Assumptions behoud_tot_53628_66.
Print Assumptions nieuw_nooit_minder.
Print Assumptions verschil_alleen_waar_ouderenkorting_lager.
Print Assumptions nieuw_hoogstens_het_grootste.
Print Assumptions nieuw_antitoon.
Print Assumptions totaal_met_mono.

(** Cycle 7 Red: art. 1.2 lid 5, "de in dat onderdeel bedoelde inschrijving". *)
Print Assumptions geen_referent_2011.
Print Assumptions geen_referent_2026.
Print Assumptions referent_wijd_2011.
Print Assumptions referent_wijd_2026.
Print Assumptions lid5_nooit_2011.
Print Assumptions lid5_nooit_2026.
Print Assumptions qex_partnerschap_eindigt_2026.
Print Assumptions qex_partnerschap_eindigt_2011.
Print Assumptions lid5_laat_5a_awr_ongemoeid_2026.
Print Assumptions qex_wijd_2011.
Print Assumptions wijd_2026_zou_helpen.

(** Cycle 7 Green: art. 1.2 lid 5, "in dat lid" instead of "in dat onderdeel". *)
Print Assumptions nieuw_referent_2011.
Print Assumptions nieuw_referent_2026.
Print Assumptions nieuw_qex_2011.
Print Assumptions nieuw_qex_2026.
Print Assumptions nieuw_is_5a_of_voorwaarden.
Print Assumptions nieuw_behoud_voorwaarde_faalt.
Print Assumptions nieuw_behoud_5a_awr.
Print Assumptions nieuw_niet_minder.

(** Cycle 8 Red: art. 1.2 lid 3, the tie-break among several partner candidates. *)
Print Assumptions geval_geen_a_twee_kandidaten.
Print Assumptions geval_twee_a_twee_kandidaten.
Print Assumptions qex_geen_a_niemand_gekozen.
Print Assumptions qex_geen_a_ruim_drie_uitkomsten.
Print Assumptions qex_geen_a_streng_geen_uitkomst.
Print Assumptions qex_twee_a_twee_gekozen.
Print Assumptions qex_twee_a_geen_uitkomst_ruim.
Print Assumptions qex_twee_a_geen_uitkomst_streng.
Print Assumptions gekozen_5a_gaat_voor.

(** Cycle 8 Green: art. 1.2 lid 3, complete tie-break (first onderdeel, oldest, aanwijzing). *)
Print Assumptions nieuw_hoogstens_een_partner.
Print Assumptions nieuw_qex_geen_a.
Print Assumptions nieuw_qex_twee_a_oudste.
Print Assumptions nieuw_qex_twee_a_gelijk_aangewezen.
Print Assumptions nieuw_qex_twee_a_gelijk_zonder_aanwijzing.
Print Assumptions nieuw_5a_gaat_voor.
Print Assumptions nieuw_gelijk_bij_hoogstens_een_kandidaat.
Print Assumptions nieuw_behoudt_enige_gekozene.
Print Assumptions nieuw_kiest_kandidaat.

(** Cycle 9 Red: art. 22a lid 2 onderdeel c Wet LB 1964, the undefined base "arbeidsinkomen". *)
Print Assumptions lezing_jaarbasis_is_ak.
Print Assumptions qex_jaarbasis.
Print Assumptions qex_tijdvak.
Print Assumptions qex_ib.
Print Assumptions qex_lezingen_verschillen.
Print Assumptions qex_verschil_variant1.
Print Assumptions lb_ak_grondslag_spreiding.
Print Assumptions lb_ak_grondslag_spreiding_hoogstens_385.
Print Assumptions lb_ak_grondslag_spreiding_bereikt.

(** Cycle 9 Green: art. 22a lid 2 onderdeel c, base "dat loon ... op jaarbasis". *)
Print Assumptions nieuw_is_lezing_jaarbasis.
Print Assumptions nieuw_qex_onafhankelijk.
Print Assumptions nieuw_qex_esther.
Print Assumptions nieuw_gelijk_ak_als_arbeidsinkomen_is_loon.
Print Assumptions nieuw_gelijk_zolang_c_niet_telt.
Print Assumptions nieuw_tussen_lezingen.
Print Assumptions nieuw_grenzen.

(** Cycle 9 Refactor: shared lemmas. *)
Print Assumptions lb_ak_met_gelijk_ak.
Print Assumptions lb_ak_mono_grondslag.

(** Cycle 10 Red: art. 10.10 lid 1 IB 2001 deviates from all of art. 3.45 lid 1 onderdeel a (also the bosbedrijf, onder 1°); "artikel 3.51, eerste lid". *)
Print Assumptions vi_qex_tekst_2026.
Print Assumptions vi_qex_2003_2011.
Print Assumptions vi_qex_binnenland.
Print Assumptions vi_bos_uitsluiting_vervalt.
Print Assumptions vi_verschil_alleen_bosbedrijf.
Print Assumptions vi_tekst_2026_ruimer.
Print Assumptions vi_tekst_2026_negeert_bosbedrijf.
Print Assumptions vi_3_51_eerste_lid_2003.
Print Assumptions vi_3_51_eerste_lid_leeg.

(** Cycle 10 Green: art. 10.10 lid 1, deviation from "onderdeel a, onder 2°" only; "artikel 3.51". *)
Print Assumptions vi_nieuw_is_2003_2011.
Print Assumptions vi_nieuw_qex.
Print Assumptions vi_nieuw_qex_alle_aftrek.
Print Assumptions vi_nieuw_dta_blijft_weg.
Print Assumptions vi_nieuw_als_binnenland_zonder_dta.
Print Assumptions vi_nieuw_bosbedrijf_uitgesloten.
Print Assumptions vi_nieuw_behoud.
Print Assumptions vi_nieuw_behoud_kia.
Print Assumptions vi_nieuw_3_51.

(** Cycle 10 Refactor: sound enumeration checker for statements about every asset and aftrek. *)
Print Assumptions voor_alle_bools_juist.
Print Assumptions voor_alle_bm_juist.
Print Assumptions voor_alle_aftrek_juist.

(** Cycle 11 Red: art. 3.47 lid 3 IB 2001 claws back the investeringsaftrek for onder 2° of art. 3.45 lid 1 a, not for the bosbedrijf (onder 1°). *)
Print Assumptions dv_kia_2026.
Print Assumptions dv_kia_bos_bij_aanvang.
Print Assumptions dv_qex_geen_bijtelling.
Print Assumptions dv_buitenland_wel_bijtelling.
Print Assumptions dv_kia_dirk.
Print Assumptions dv_qex_verzoek_eindigt.
Print Assumptions dv_lid3_blind_voor_bosbedrijf.
Print Assumptions dv_alleen_bos_nooit_gelijkgesteld.
Print Assumptions dv_asymmetrie.

(** Cycle 11 Green: art. 3.47 lid 3, new onderdeel d (onder 1° of art. 3.45 lid 1 a, by a change of destination or the end of a 3.11 lid 2 verzoek). *)
Print Assumptions dv_nieuw_qex_bert.
Print Assumptions dv_nieuw_qex_dirk.
Print Assumptions dv_nieuw_na_termijn.
Print Assumptions dv_nieuw_uitbreiding.
Print Assumptions dv_nieuw_elders_gelijk.
Print Assumptions dv_nieuw_bijtelling_elders_gelijk.
Print Assumptions dv_nieuw_1_en_2_gelijk.
Print Assumptions dv_nieuw_niets_veranderd.
Print Assumptions dv_nieuw_d_alleen_bij_overgang.

(** Cycle 11 Refactor: art. 3.47 lid 3 as a list of onderdelen; current and amended lid 3 as instances. *)
Print Assumptions gelijkgesteld_met_app.
Print Assumptions gelijkgesteld_2026_formule.
Print Assumptions lid3_nieuw_letters.
Print Assumptions gelijkgesteld_nieuw_eq.
Print Assumptions lid3_d_door_bestemming.

(** Cycle 12 Red: art. 3.47 lid 3 onderdeel b IB 2001 joins the KIA exclusion of art. 3.45 lid 2 a and the EIA/MIA exclusion of lid 4 a; lid 1 claws back one percentage. *)
Print Assumptions pa_femke_kia.
Print Assumptions pa_3_45_verhuurd_binnenland.
Print Assumptions pa_qex_disjunctief.
Print Assumptions pa_qex_conjunctief.
Print Assumptions pa_qex_elke_lezing.
Print Assumptions pa_gijs_kia_nul.
Print Assumptions pa_gijs_disjunctief.
Print Assumptions pa_hanna_conjunctief.
Print Assumptions pa_iris_beide_lezingen.
Print Assumptions pa_lezingen_verschillen.

(** Cycle 12 Green: art. 3.47 lid 3 onderdeel b with "of" and, for that gelijkstelling, only the kinds of aftrek art. 3.45 lid 2 a / lid 4 a exclude. *)
Print Assumptions gelijkgesteld_pa_2026.
Print Assumptions pn_qex_femke.
Print Assumptions pn_gijs_hanna.
Print Assumptions pn_iris.
Print Assumptions pn_na_termijn.
Print Assumptions pn_zonder_b_gelijk.
Print Assumptions pn_a_of_c_gelijk.
Print Assumptions pn_beide_gelijk.
Print Assumptions pn_niet_meer_dan_disjunctief.
Print Assumptions pn_volgt_3_45_vanuit_eigen_gebruik.
Print Assumptions pn_met_onderdeel_d.

(** Cycle 12 Refactor: generic lemmas on the bijtelling of art. 3.47 lid 1 (all or nothing, depends on the verdict only, monotone in the aftrek) and the per-kind aftrek. *)
Print Assumptions bijtelling_alles_of_niets.
Print Assumptions bijtelling_regel_ext.
Print Assumptions bijtelling_mono_aftrek.
Print Assumptions bijtelling_pa_formule.
Print Assumptions aftrek_per_soort_totaal.
Print Assumptions aftrek_per_soort_le.
Print Assumptions lid3_b_conj_le.

(** Cycle 13 Red: art. 3.78a lid 1 IB 2001 lets the startersaftrek bij arbeidsongeschiktheid gelden with no cap, while lid 4 states an amount only for 0, 1 or 2 prior years. *)
Print Assumptions sa_lid4_bepaald_tot_twee.
Print Assumptions sa_lid4_geen_vanaf_drie.
Print Assumptions sa_lid4_drie.
Print Assumptions sa_plafond_voorbeeld.
Print Assumptions sa_qex_lid1.
Print Assumptions sa_qex_lid4.
Print Assumptions sa_qex_aftrek.
Print Assumptions sa_qex_oa.
Print Assumptions sa_qex_mkb.
Print Assumptions sa_grens_twee.
Print Assumptions sa_gap.

(** Cycle 13 Green: art. 3.78a lid 1, at most twice in the five preceding years, so lid 4 always has an amount where the deduction applies. *)
Print Assumptions sa_nieuw_qex_lid1.
Print Assumptions sa_nieuw_qex_nul.
Print Assumptions sa_nieuw_qex_oa.
Print Assumptions sa_nieuw_qex_mkb.
Print Assumptions sa_nieuw_lid4_bepaald.
Print Assumptions sa_nieuw_totaal.
Print Assumptions sa_nieuw_oa_totaal.
Print Assumptions sa_nieuw_mkb_totaal.
Print Assumptions sa_nieuw_gelijk_tot_twee.
Print Assumptions sa_nieuw_gelijk_zonder_lid1.
Print Assumptions sa_nieuw_verschil_alleen_gat.

(** Cycle 13 Refactor: the prior-use cap is a parameter of lid 1 (no cap, or at most twice); lid 4 has an amount exactly then. *)
Print Assumptions sa_lid1_met_geen.
Print Assumptions sa_aftrek_is_met.
Print Assumptions sa_bedrag_some_iff.
Print Assumptions sa_cap_twee_le.
Print Assumptions sa_lid1_nieuw_met.
Print Assumptions sa_aftrek_nieuw_met.
Print Assumptions sa_aftrek_met_totaal.
Print Assumptions sa_aftrek_met_gelijk.

(** Cycle 14 Red: art. 10.1 lid 1 IB 2001 cites art. 6.17 lid 4 for the inflation indexation, but lid 4 has no euro amount; the extra-gezinshulp thresholds stand in lid 3. *)
Print Assumptions ig_tien_leden.
Print Assumptions ig_lid3_drie_drempels.
Print Assumptions ig_lid4_geen_bedragen.
Print Assumptions ig_lid6_023.
Print Assumptions ig_lid7_925.
Print Assumptions ig_lid4_vacuous.
Print Assumptions ig_101_indexeert_niets.
Print Assumptions ig_101_niet_lid3.
Print Assumptions ig_101_laat_lid3_staan.
Print Assumptions ig_qex_2025.
Print Assumptions ig_qex_2026.
Print Assumptions ig_qex_kloof.

(** Cycle 14 Green: art. 10.1 lid 1 cites art. 6.17 lid 3 again, so the indexation reaches the three extra-gezinshulp thresholds. *)
Print Assumptions ig_nieuw_verwijst_lid3.
Print Assumptions ig_nieuw_lid3_drie.
Print Assumptions ig_nieuw_niet_vacuous.
Print Assumptions ig_nieuw_index_wijzigt.
Print Assumptions ig_nieuw_qex.
Print Assumptions ig_nieuw_lid4_onaangetast.
Print Assumptions ig_nieuw_lid6_onaangetast.
Print Assumptions ig_nieuw_lid7_onaangetast.
Print Assumptions ig_nieuw_andere_leden.
Print Assumptions ig_nieuw_overige_gelijk.

(** Cycle 14 Refactor: the cited lid of art. 6.17 is a parameter of art. 10.1 lid 1; vacuity follows from an empty amount list; the drempel is 0 at or below the first threshold. *)
Print Assumptions ig_vacuous_van_leeg.
Print Assumptions ig_101_bedragen_is_met.
Print Assumptions ig_pct_tot_d1.
Print Assumptions ig_pct_tot_d2.
Print Assumptions ig_drempel_tot_d1.
Print Assumptions ig_101_bedragen_nieuw_met.

(** Cycle 15 Red: art. 6.20 lid 1 Wet IB 2001: the flat drempel of onderdeel a lies above 1,65% of the first threshold, so the drempel drops when income crosses that threshold. *)
Print Assumptions zk_165_van_9680_onder_166.
Print Assumptions zk_qex_drempel_daling.
Print Assumptions zk_qex_aftrek_stijgt.
Print Assumptions zk_qex_belastbaar_daling.
Print Assumptions zk_qex_belasting_lager.
Print Assumptions zk_qex_partner_drempel_daling.
Print Assumptions zk_venster_380.
Print Assumptions zk_partner_venster_761.
Print Assumptions zk_2009_geen_daling.
Print Assumptions zk_2010_tot_2026_daling.
Print Assumptions zk_bc_continu_2026.

(** Cycle 15 Green: onderdeel a becomes 1,65% of the first threshold, so the drempel is monotone for any 0 <= g1 <= g2 and agrees with current law above that threshold. *)
Print Assumptions zk_nieuw_qex_drempel_niet_lager.
Print Assumptions zk_nieuw_qex_partner_niet_lager.
Print Assumptions zk_nieuw_monotoon.
Print Assumptions zk_nieuw_gelijk_single.
Print Assumptions zk_nieuw_gelijk_partner.
Print Assumptions zk_nieuw_onder_a_lager_dan_flat.

(** Cycle 15 Refactor: the drempel is a schema; current and amended rules are instances; a one-euro drop is 1,65% of the next euro against the flat amount. *)
Print Assumptions zk_drempel_met_schema.
Print Assumptions zk_schema_gelijk_boven_g1.
Print Assumptions zk_daling_iff.
Print Assumptions zk_drempel_nieuw_met_schema.

(** Cycle 16 Red: art. 10.6b lid 3 IB 2001 cites "artikel 8,10" for the income threshold of the algemene heffingskorting; "8,10" is not an article number, so the 108% rule does not set the € 29.736 of art. 8.10 lid 2. *)
Print Assumptions ad_810_in.
Print Assumptions ad_komma_niet_in.
Print Assumptions ad_artikelen_zonder_komma.
Print Assumptions ad_qex_lid3_duidt_niet.
Print Assumptions ad_qex_drempel_gedrukt.
Print Assumptions ad_qex_kloof.
Print Assumptions ad_qex_formule_niet_drempel.
Print Assumptions ad_qex_ahk_vol.

(** Cycle 16 Green: lid 3 cites "artikel 8.10, tweede lid", so the 108% rule sets that threshold. *)
Print Assumptions ad_nieuw_lid3_duidt.
Print Assumptions ad_nieuw_drempel_is_formule.
Print Assumptions ad_nieuw_niet_gedrukt.
Print Assumptions ad_nieuw_zelfde_als_lid1.
Print Assumptions ad_nieuw_ahk_vol.
Print Assumptions ad_nieuw_altijd_formule.

(** Cycle 16 Refactor: a citation denotes a token and a lid; the threshold is a schema of that token; a comma keeps a token out of the article-number list. *)
Print Assumptions ad_duidt_810_is.
Print Assumptions ad_drempel_van_schema.
Print Assumptions ad_schema_stelt.
Print Assumptions ad_schema_laat.
Print Assumptions ad_in_zonder_komma.
Print Assumptions ad_drempel_nieuw_schema.

(** Cycle 17 Red: art. 3.78 lid 1 IB 2001 lets the meewerkaftrek gelden whenever the partner performs unpaid labour, while lid 2's table states an amount only from 525 hours. *)
Print Assumptions mw_lid2_bepaald_vanaf_525.
Print Assumptions mw_lid2_geen_onder_525.
Print Assumptions mw_lid2_banden.
Print Assumptions mw_qex_lid1.
Print Assumptions mw_qex_lid2.
Print Assumptions mw_qex_aftrek.
Print Assumptions mw_qex_oa.
Print Assumptions mw_qex_mkb.
Print Assumptions mw_grens_525.
Print Assumptions mw_gap.

(** Cycle 17 Green: art. 3.78 lid 1, at least 525 hours, so lid 2 always has an amount where the deduction applies. *)
Print Assumptions mw_nieuw_qex_lid1.
Print Assumptions mw_nieuw_qex_nul.
Print Assumptions mw_nieuw_qex_oa.
Print Assumptions mw_nieuw_qex_mkb.
Print Assumptions mw_nieuw_lid2_bepaald.
Print Assumptions mw_nieuw_totaal.
Print Assumptions mw_nieuw_oa_totaal.
Print Assumptions mw_nieuw_mkb_totaal.
Print Assumptions mw_nieuw_gelijk_vanaf_525.
Print Assumptions mw_nieuw_gelijk_zonder_lid1.
Print Assumptions mw_nieuw_verschil_alleen_gat.
Print Assumptions mw_nieuw_grens_525.

(** Cycle 17 Refactor: the 525-hour test is a parameter of lid 1 (no test, or at least 525 hours); lid 2 has an amount exactly then. *)
Print Assumptions mw_lid1_met_geen.
Print Assumptions mw_aftrek_is_met.
Print Assumptions mw_bedrag_some_iff.
Print Assumptions mw_drempel_525_le.
Print Assumptions mw_lid1_nieuw_met.
Print Assumptions mw_aftrek_nieuw_met.
Print Assumptions mw_aftrek_met_totaal.
Print Assumptions mw_aftrek_met_gelijk.
Print Assumptions zsa_qex_strikt.
Print Assumptions zsa_qex_ruim.
Print Assumptions zsa_gap.
Print Assumptions zsa_lezingen_eens_onder_aow.
Print Assumptions zsa_nieuw_qex.
Print Assumptions zsa_nieuw_totaal.
Print Assumptions zsa_nieuw_gelijk_onder_aow.
Print Assumptions zsa_nieuw_gelijk_zonder_urencrit.
Print Assumptions zsa_nieuw_gelijk_ruim.
Print Assumptions zsa_aftrek_met_onder_aow.
Print Assumptions zsa_aftrek_met_zonder_urencrit.
Print Assumptions zsa_aftrek_met_totaal.
From NLLaw Require Import BankspaarVerrekening BankspaarVerrekeningWijziging.
Print Assumptions qex_10bis_twee_uitkomsten.
Print Assumptions qex_10bis_precies_twee.
Print Assumptions qex_10bis_beschrijvend.
Print Assumptions bs_huidig_niet_eenduidig.
Print Assumptions bs_twee_uitkomsten_bij_feiten.
Print Assumptions bs_geen_feiten_eenduidig.
Print Assumptions qex_10bis_zonder_rekening.
Print Assumptions bs_nieuw_qex.
Print Assumptions bs_nieuw_eenduidig.
Print Assumptions bs_nieuw_consistent.
Print Assumptions bs_nieuw_gelijk_geen_feiten.
Print Assumptions bs_nieuw_gelijk_beschrijvend.
Print Assumptions bs_nieuw_consistent_huidig.
Print Assumptions bs_nieuw_qex_zonder_rekening.
Print Assumptions bs_consistent_huidig_met.
