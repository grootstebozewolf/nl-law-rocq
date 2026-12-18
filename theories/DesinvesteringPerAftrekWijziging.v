(** * Cycle 12 (2026-12-17), GREEN: art. 3.47 lid 3 onderdeel b Wet IB 2001
      claws back, per kind, the investeringsaftrek that art. 3.45 would
      have refused for the new destination.

    Proposed amendment (suggested wetswijziging, see
    docs/cycles/2026-12-17-desinvestering-per-aftrek.md):

      In artikel 3.47, derde lid, onderdeel b, van de Wet
      inkomstenbelasting 2001 wordt «tweede lid, onderdeel a, en vierde lid,
      onderdeel a» vervangen door: tweede lid, onderdeel a, of vierde lid,
      onderdeel a, met dien verstande dat ter zake van deze gelijkstelling
      voor de toepassing van het eerste lid als investeringsaftrek
      uitsluitend in aanmerking wordt genomen de
      kleinschaligheidsinvesteringsaftrek indien het goed gaat voldoen aan
      de omschrijving van artikel 3.45, tweede lid, onderdeel a, en de
      energie-investeringsaftrek en de milieu-investeringsaftrek indien het
      goed gaat voldoen aan de omschrijving van artikel 3.45, vierde lid,
      onderdeel a.

    So onderdeel b becomes disjunctive ("of"), and the percentage of lid 1
    is, for this gelijkstelling only, the percentage of the kinds that
    art. 3.45 excludes for the new destination.  Onderdelen a and c (and the
    onderdeel d of cycle 11, if adopted) keep the whole percentage.

    This file proves, on the model of [DesinvesteringPerAftrek]: the QEX is
    resolved (Femke: the KIA part, € 11.200); the single-kind cases come
    out as art. 3.45 says (Gijs € 0, Hanna € 11.200); where both exclusions
    apply, or onderdeel a or c applies, or onderdeel b does not apply, the
    amended rule gives what the current rule gives; it never gives more than
    the current rule read disjunctively (for non-negative amounts); from own
    use, the kinds clawed back are exactly those art. 3.45 excludes for the
    new destination; and it composes with onderdeel d of cycle 11.  Nothing
    is claimed about practice.  "Ter beschikking stellen aan derden", the
    residence of the lessee and "wijzigen van de bestemming" stay inputs. *)

From Stdlib Require Import ZArith List Bool Lia.
Import ListNotations.
From NLLaw Require Import InvesteringsaftrekCaribisch DesinvesteringBosbedrijf
  DesinvesteringBosbedrijfWijziging DesinvesteringPerAftrek.

Local Open Scope Z_scope.

(** The onderdelen of lid 3 other than b, which keep the whole percentage:
    [vol_2026] = a and c (current law); with cycle 11, also d. *)
Definition vol_2026 : list Gelijkstelling := [ mkG 1 lid3_a; mkG 3 lid3_c ].
Definition vol_met_d : list Gelijkstelling := vol_2026 ++ [ mkG 4 lid3_d ].

(** The aftrek whose percentage lid 1 applies after the amendment. *)
Definition aftrek_per_soort (vol : list Gelijkstelling) (o : Overgang) (a : AftrekPerSoort) : Z :=
  if gelijkgesteld_met vol o then af_totaal a
  else (if door_bestemming omschrijving_2a o then af_kia a else 0)
       + (if door_bestemming omschrijving_4a o then af_eia_mia a else 0).

(** Amended lid 3: b read disjunctively (the "of" of the amendment), with
    the onderdelen of [vol]; amended lid 1 for b: [aftrek_per_soort]. *)
Definition gelijkgesteld_pa (vol : list Gelijkstelling) (o : Overgang) : bool :=
  gelijkgesteld_met vol o || lid3_b o.

Definition bijtelling_pa (vol : list Gelijkstelling) (o : Overgang)
    (a : AftrekPerSoort) (invest wev : Z) (t : bool) : Z :=
  bijtelling (gelijkgesteld_pa vol) o (aftrek_per_soort vol o a) invest wev t.

(** With a and c, the amended lid 3 catches what the current lid 3 (read
    disjunctively) catches. *)
Lemma gelijkgesteld_pa_2026 : forall o, gelijkgesteld_pa vol_2026 o = gelijkgesteld_2026 o.
Proof.
  intros o. unfold gelijkgesteld_pa, gelijkgesteld_2026, gelijkgesteld_met, vol_2026, lid3_2026; cbn.
  destruct (lid3_a o), (lid3_b o), (lid3_c o); reflexivity.
Qed.

(** QEX resolved: Femke's lease to a Dutch company gives back the KIA part,
    28% of € 40.000. *)
Theorem pn_qex_femke :
  bijtelling_pa vol_2026 femke_2027 femke_aftrek 5000000 4000000 true = 1120000.
Proof. reflexivity. Qed.

(** Single kinds: Gijs keeps his EIA, Hanna's KIA comes back. *)
Theorem pn_gijs_hanna :
  bijtelling_pa vol_2026 femke_2027 gijs_aftrek 50000000 40000000 true = 0
  /\ bijtelling_pa vol_2026 femke_2027 hanna_aftrek 5000000 4000000 true = 1120000.
Proof. split; reflexivity. Qed.

(** Iris (lease to a Belgian company): both kinds, as now. *)
Theorem pn_iris :
  bijtelling_pa vol_2026 iris_2027 femke_aftrek 5000000 4000000 true = 2720000.
Proof. reflexivity. Qed.

(** After the five years of lid 2 still nothing. *)
Theorem pn_na_termijn :
  bijtelling_pa vol_2026 femke_2027 femke_aftrek 5000000 4000000 false = 0.
Proof. reflexivity. Qed.

(** The amended rule, written as the current bijtelling with the per-kind
    aftrek: all theorems below go through this and the lemmas on
    [bijtelling] in [DesinvesteringBosbedrijf]. *)
Lemma bijtelling_pa_formule : forall o a i w t,
  bijtelling_pa vol_2026 o a i w t = bijtelling gelijkgesteld_2026 o (aftrek_per_soort vol_2026 o a) i w t.
Proof. intros. apply bijtelling_regel_ext, gelijkgesteld_pa_2026. Qed.

(** Where a or c applies, or the asset comes under both exclusions, the
    per-kind aftrek is the whole aftrek. *)
Lemma aftrek_per_soort_totaal : forall vol o a,
  gelijkgesteld_met vol o = true
  \/ (door_bestemming omschrijving_2a o = true /\ door_bestemming omschrijving_4a o = true) ->
  aftrek_per_soort vol o a = af_totaal a.
Proof.
  intros vol o a [H | [H2 H4]]; unfold aftrek_per_soort; [now rewrite H|].
  rewrite H2, H4. now destruct (gelijkgesteld_met vol o).
Qed.

(** And never more than the whole aftrek, for non-negative amounts. *)
Lemma aftrek_per_soort_le : forall vol o a,
  0 <= af_kia a -> 0 <= af_eia_mia a -> aftrek_per_soort vol o a <= af_totaal a.
Proof.
  intros vol o a Hk He. unfold aftrek_per_soort, af_totaal.
  destruct (gelijkgesteld_met vol o), (door_bestemming omschrijving_2a o),
    (door_bestemming omschrijving_4a o); lia.
Qed.

(** Outside onderdeel b, the conjunctive reading of the current text does
    not catch the event either. *)
Lemma lid3_b_conj_le : forall o, lid3_b o = false -> lid3_b_conj o = false.
Proof.
  intros o. unfold lid3_b, lid3_b_conj, door_bestemming, gaat_voldoen.
  destruct (bestemming_gewijzigd o), (omschrijving_2a (voor o)), (omschrijving_4a (voor o)),
    (omschrijving_2a (na o)), (omschrijving_4a (na o)); cbn; easy.
Qed.

(** Unchanged where onderdeel b does not apply: equal to the current rule,
    in either reading of the "en". *)
Theorem pn_zonder_b_gelijk : forall o a i w t,
  lid3_b o = false ->
  bijtelling_pa vol_2026 o a i w t = bijtelling_lid1 gelijkgesteld_2026 o a i w t
  /\ bijtelling_pa vol_2026 o a i w t = bijtelling_lid1 gelijkgesteld_2026_conj o a i w t.
Proof.
  intros o a i w t Hb. pose proof (lid3_b_conj_le o Hb) as Hc.
  assert (Hg : gelijkgesteld_2026 o = gelijkgesteld_2026_conj o).
  { unfold gelijkgesteld_2026_conj, gelijkgesteld_2026, gelijkgesteld_met, lid3_2026, lid3_2026_conj; cbn.
    now rewrite Hb, Hc. }
  assert (Ha : aftrek_per_soort vol_2026 o a = af_totaal a \/ gelijkgesteld_2026 o = false).
  { destruct (gelijkgesteld_met vol_2026 o) eqn:Hv; [left; apply aftrek_per_soort_totaal; now left|].
    right. rewrite <- gelijkgesteld_pa_2026. unfold gelijkgesteld_pa. now rewrite Hv, Hb. }
  rewrite bijtelling_pa_formule. unfold bijtelling_lid1.
  rewrite <- (bijtelling_regel_ext gelijkgesteld_2026 gelijkgesteld_2026_conj o _ i w t Hg).
  destruct Ha as [-> | Hf]; [split; reflexivity|].
  unfold bijtelling. rewrite Hf. split; reflexivity.
Qed.

(** Unchanged where onderdeel a or c applies: the whole percentage. *)
Theorem pn_a_of_c_gelijk : forall o a i w t,
  gelijkgesteld_met vol_2026 o = true ->
  bijtelling_pa vol_2026 o a i w t = bijtelling_lid1 gelijkgesteld_2026 o a i w t.
Proof.
  intros o a i w t H. rewrite bijtelling_pa_formule, aftrek_per_soort_totaal by now left.
  reflexivity.
Qed.

(** Unchanged where the asset comes under both lid 2 a and lid 4 a: the
    whole percentage, as now. *)
Theorem pn_beide_gelijk : forall o a i w t,
  door_bestemming omschrijving_2a o = true -> door_bestemming omschrijving_4a o = true ->
  bijtelling_pa vol_2026 o a i w t = bijtelling_lid1 gelijkgesteld_2026 o a i w t.
Proof.
  intros o a i w t H2 H4. rewrite bijtelling_pa_formule, aftrek_per_soort_totaal by now right.
  reflexivity.
Qed.

(** Never more than the current rule read disjunctively, for non-negative
    amounts. *)
Theorem pn_niet_meer_dan_disjunctief : forall o a i w t,
  0 <= af_kia a -> 0 <= af_eia_mia a ->
  bijtelling_pa vol_2026 o a i w t <= bijtelling_lid1 gelijkgesteld_2026 o a i w t.
Proof.
  intros o a i w t Hk He. rewrite bijtelling_pa_formule.
  apply bijtelling_mono_aftrek, aftrek_per_soort_le; assumption.
Qed.

(** From own use (no exclusion of art. 3.45 lid 2 a or 4 a before), the
    amended lid 3 b claws back exactly the kinds that art. 3.45 (the table
    of [InvesteringsaftrekCaribisch]) excludes for the new destination, for
    an asset outside the bosbedrijf and the double-taxation exclusion. *)
Theorem pn_volgt_3_45_vanuit_eigen_gebruik : forall (s : GoedStand) a,
  st_bos s = false -> st_dta s = false ->
  aftrek_per_soort vol_2026 (mkOv eigen_gebruik s false true) a =
    (if uitgesloten [] KIA (bm_van s) then af_kia a else 0)
    + (if uitgesloten [] EIA (bm_van s) then af_eia_mia a else 0)
  /\ uitgesloten [] MIA (bm_van s) = uitgesloten [] EIA (bm_van s).
Proof.
  intros [b w d r l] a Hb Hd; cbn in Hb, Hd; subst b d.
  destruct w, r, l; split; reflexivity.
Qed.

(** Composition with cycle 11: with onderdeel d added, Femke's case is
    still resolved, and Bert's move into the exempt bosbedrijf (KIA only)
    still gives € 11.200, now through d with the whole percentage. *)
Theorem pn_met_onderdeel_d :
  bijtelling_pa vol_met_d femke_2027 femke_aftrek 5000000 4000000 true = 1120000
  /\ bijtelling_pa vol_met_d bert_2027 hanna_aftrek 5000000 4000000 true = 1120000
  /\ bijtelling_pa vol_met_d iris_2027 femke_aftrek 5000000 4000000 true = 2720000.
Proof. repeat split; reflexivity. Qed.
