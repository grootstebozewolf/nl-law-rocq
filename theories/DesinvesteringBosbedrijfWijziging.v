(** * Cycle 11 (2026-12-16), GREEN: art. 3.47 lid 3 Wet IB 2001 also treats
      as a vervreemding that an asset comes to fall under the bosbedrijf
      exclusion of art. 3.45 lid 1 onderdeel a onder 1°.

    Proposed amendment (suggested wetswijziging, see
    docs/cycles/2026-12-16-desinvestering-bosbedrijf.md):

      Artikel 3.47, derde lid, van de Wet inkomstenbelasting 2001 wordt als
      volgt gewijzigd:
      1. In onderdeel b wordt «vierde lid, onderdeel a, en» vervangen door:
         vierde lid, onderdeel a,.
      2. In onderdeel c wordt «onder 2°.» vervangen door: onder 2°, en.
      3. Na onderdeel c wordt een onderdeel toegevoegd, luidende:
         d. het gaan voldoen van een goed aan de omschrijving van artikel
         3.45, eerste lid, onderdeel a, onder 1°, doordat de bestemming van
         het goed wordt gewijzigd of doordat artikel 3.11, eerste lid, weer
         op de belastingplichtige van toepassing wordt.

    Lid 4 (waarde in het economische verkeer) then applies to onderdeel d
    without change.  Lid 7 (the minister may switch off onderdeel c) is
    deliberately not extended: the matching power in art. 3.45 lid 5 covers
    onder 2° only, so onder 1° stays outside both.

    This file proves, on the model of [DesinvesteringBosbedrijf]: both QEX
    are resolved (Bert's tractor and Dirk's machine give the bijtelling a
    move abroad gives); the amended lid 3 only adds cases to the current one;
    it differs from it only for an event by which the asset comes to fall
    under onder 1°; a change of destination into onder 1° and into onder 2°
    are now treated alike; and an event that leaves the asset's facts
    unchanged and withdraws nothing is still no vervreemding.  Nothing is
    claimed about current practice.  "Hoofdzakelijk [...] gebruikt voor de
    uitoefening van het bosbedrijf", "onttrekken" and "wijzigen van de
    bestemming" stay inputs. *)

From Stdlib Require Import ZArith List Bool.
Import ListNotations.
From NLLaw Require Import InvesteringsaftrekCaribisch DesinvesteringBosbedrijf.

(** "doordat artikel 3.11, eerste lid, weer op de belastingplichtige van
    toepassing wordt": a verzoek under art. 3.11 lid 2 was in force, and no
    longer is. *)
Definition bos_weer_vrijgesteld (o : Overgang) : bool :=
  st_bos_in_winst (voor o) && negb (st_bos_in_winst (na o)).

(** The new onderdeel d. *)
Definition lid3_d (o : Overgang) : bool :=
  gaat_voldoen omschrijving_1a1 (voor o) (na o)
  && (bestemming_gewijzigd o || bos_weer_vrijgesteld o).

(** Art. 3.47 lid 3 as amended: onderdelen a to c unchanged, plus d. *)
Definition lid3_nieuw : list Gelijkstelling := lid3_2026 ++ [ mkG 4 lid3_d ].

Definition gelijkgesteld_nieuw (o : Overgang) : bool := gelijkgesteld_met lid3_nieuw o.

(** d is the fourth onderdeel, after a to c (in the model: new and free). *)
Lemma lid3_nieuw_letters : map g_letter lid3_nieuw = [1; 2; 3; 4]%nat.
Proof. reflexivity. Qed.

Lemma gelijkgesteld_nieuw_eq : forall o,
  gelijkgesteld_nieuw o = gelijkgesteld_2026 o || lid3_d o.
Proof.
  intros o. unfold gelijkgesteld_nieuw, lid3_nieuw. rewrite gelijkgesteld_met_app.
  f_equal. unfold gelijkgesteld_met. cbn. apply orb_false_r.
Qed.

(** Under onderdeel d, a change of destination into onder 1° is the same
    pattern as onderdeel c for onder 2°. *)
Lemma lid3_d_door_bestemming : forall o,
  door_bestemming omschrijving_1a1 o = true -> lid3_d o = true.
Proof.
  intros o H. unfold door_bestemming in H. apply andb_true_iff in H as [Hb Hg].
  unfold lid3_d. now rewrite Hg, Hb.
Qed.

Local Open Scope Z_scope.

(** QEX 1 resolved: Bert's move into the exempt bosbedrijf gives the same
    € 11.200 as Carla's move abroad. *)
Theorem dv_nieuw_qex_bert :
  bijtelling gelijkgesteld_nieuw bert_2027 1400000 5000000 4000000 true = 1120000
  /\ bijtelling gelijkgesteld_nieuw carla_2027 1400000 5000000 4000000 true = 1120000.
Proof. split; reflexivity. Qed.

(** QEX 2 resolved: the end of Dirk's verzoek is a deemed vervreemding,
    28% of € 45.000 = € 12.600. *)
Theorem dv_nieuw_qex_dirk :
  bijtelling gelijkgesteld_nieuw dirk_2028 1400000 5000000 4500000 true = 1260000.
Proof. reflexivity. Qed.

(** After the five years nothing changes (lid 2). *)
Theorem dv_nieuw_na_termijn :
  bijtelling gelijkgesteld_nieuw bert_2027 1400000 5000000 4000000 false = 0.
Proof. reflexivity. Qed.

(** The amendment only adds: every current deemed vervreemding stays one. *)
Theorem dv_nieuw_uitbreiding : forall o,
  gelijkgesteld_2026 o = true -> gelijkgesteld_nieuw o = true.
Proof. intros o H. rewrite gelijkgesteld_nieuw_eq, H. reflexivity. Qed.

(** And it adds nothing outside onder 1°: when the asset does not come to
    fall under onder 1°, the amended rule is the current one. *)
Theorem dv_nieuw_elders_gelijk : forall o,
  gaat_voldoen omschrijving_1a1 (voor o) (na o) = false ->
  gelijkgesteld_nieuw o = gelijkgesteld_2026 o.
Proof.
  intros o H. rewrite gelijkgesteld_nieuw_eq. unfold lid3_d. rewrite H.
  apply orb_false_r.
Qed.

(** The same for the bijtelling itself, for every amount. *)
Theorem dv_nieuw_bijtelling_elders_gelijk : forall o aftrek invest wev t,
  gaat_voldoen omschrijving_1a1 (voor o) (na o) = false ->
  bijtelling gelijkgesteld_nieuw o aftrek invest wev t = bijtelling gelijkgesteld_2026 o aftrek invest wev t.
Proof.
  intros o aftrek invest wev t H. unfold bijtelling. rewrite (dv_nieuw_elders_gelijk o H). reflexivity.
Qed.

(** Onder 1° and onder 2° are now treated alike: a change of destination by
    which the asset comes to fall under either is a deemed vervreemding. *)
Theorem dv_nieuw_1_en_2_gelijk : forall o,
  bestemming_gewijzigd o = true ->
  gaat_voldoen omschrijving_1a1 (voor o) (na o) = true \/ gaat_voldoen omschrijving_1a2 (voor o) (na o) = true ->
  gelijkgesteld_nieuw o = true.
Proof.
  intros o Hb [H|H]; rewrite gelijkgesteld_nieuw_eq.
  - rewrite (lid3_d_door_bestemming o) by (unfold door_bestemming; now rewrite Hb, H).
    apply orb_true_r.
  - rewrite gelijkgesteld_2026_formule, H, Hb. now rewrite !orb_true_r.
Qed.

(** An event that leaves every fact of the asset as it was and withdraws
    nothing is no vervreemding, under the amended rule as under the current
    one. *)
Theorem dv_nieuw_niets_veranderd : forall s bg,
  gelijkgesteld_nieuw (mkOv s s false bg) = false
  /\ gelijkgesteld_2026 (mkOv s s false bg) = false.
Proof. intros [[] [] [] [] []] []; split; reflexivity. Qed.

(** The amendment does not reach back: an asset that already fell under
    onder 1° before the event (and so had no aftrek) is not caught by d. *)
Theorem dv_nieuw_d_alleen_bij_overgang : forall o,
  omschrijving_1a1 (voor o) = true -> lid3_d o = false.
Proof. intros o H. unfold lid3_d, gaat_voldoen. rewrite H. reflexivity. Qed.
