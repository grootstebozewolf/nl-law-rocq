(** * Consequences of possession: art. 3:120 - 3:125 BW.

    Source: BWBR0005291, version 2025-07-01_0 (see [Bezit.v] and sources/).

    Amounts are integers in eurocents ([Z]), as in the income-tax slice.
    What a court must assess (the value of fruits and benefits, the
    enrichment claim of art. 6:212, the judicial reduction of art. 3:120
    lid 2, "onbillijke bevoordeling") is an INPUT; this file only fixes how
    the statute combines those inputs.

    Simplification: costs are not split into before/after the moment the
    rightholder invoked his right (art. 3:121 lid 3); only the fruits are. *)
From Stdlib Require Import ZArith Lia.
Open Scope Z_scope.

(** ** Art. 3:120 - 3:121: fruits and costs *)
Record Afrekening := mkAfrekening {
  (** afgescheiden natuurlijke en opeisbaar geworden burgerlijke vruchten,
      before and after the rightholder invoked his right against the
      bezitter (art. 3:121 lid 3) *)
  vruchten_voor : Z;
  vruchten_na : Z;
  (** "overige voordelen die hij ter zake heeft genoten" (3:120 lid 2) *)
  overige_voordelen : Z;
  (** "ten behoeve van het goed gemaakte kosten" (3:120 lid 2), including
      costs of winning the fruits (3:121 lid 2) *)
  kosten : Z;
  (** damages for which the bezitter is liable to third parties under
      Boek 6 titel 3 because of his possession (3:120 lid 2) *)
  schade_derden : Z;
  (** what the bezitter could claim under ongerechtvaardigde verrijking
      (art. 6:212), an input (3:121 lid 2) *)
  verrijkingsvordering : Z
}.

(** Fruits to hand over to the rightholder.  A bezitter te goeder trouw
    keeps the fruits (3:120 lid 1) until the rightholder invokes his right,
    and from then on is treated as not in good faith (3:121 lid 3).  A
    bezitter not te goeder trouw hands over all fruits (3:121 lid 1). *)
Definition af_te_geven_vruchten (gt : bool) (a : Afrekening) : Z :=
  if gt then vruchten_na a else vruchten_voor a + vruchten_na a.

(** 3:120 lid 2, first sentence: full compensation to a bezitter te
    goeder trouw, to the extent he is not already compensated by the
    fruits and other benefits he enjoyed. *)
Definition volle_vergoeding_3_120 (a : Afrekening) : Z :=
  Z.max 0 (kosten a + schade_derden a - (vruchten_voor a + overige_voordelen a)).

(** Compensation owed by the rightholder.  [beperking] is the judicial
    reduction of 3:120 lid 2, second sentence (an input; only allowed
    against "onbillijke bevoordeling", which is not decided here).  For a
    bezitter not te goeder trouw, 3:121 lid 2: only costs, and only as far
    as ongerechtvaardigde verrijking reaches. *)
Definition vergoeding (gt : bool) (a : Afrekening) (beperking : Z) : Z :=
  if gt then Z.max 0 (volle_vergoeding_3_120 a - Z.max 0 beperking)
  else Z.min (Z.max 0 (kosten a)) (Z.max 0 (verrijkingsvordering a)).

Theorem vergoeding_nonneg : forall gt a b, 0 <= vergoeding gt a b.
Proof. intros [|] a b; unfold vergoeding, volle_vergoeding_3_120; lia. Qed.

(** The judge can only reduce, never increase, the 3:120 compensation. *)
Theorem beperking_vermindert_3_120_lid2 : forall a b,
  vergoeding true a b <= volle_vergoeding_3_120 a.
Proof. intros a b. unfold vergoeding, volle_vergoeding_3_120. lia. Qed.

Theorem geen_beperking_volle_vergoeding : forall a,
  vergoeding true a 0 = volle_vergoeding_3_120 a.
Proof. intros a. unfold vergoeding, volle_vergoeding_3_120. lia. Qed.

(** If the fruits and benefits cover costs and damages, nothing is owed. *)
Theorem vruchten_dekken_kosten_3_120_lid2 : forall a b,
  kosten a + schade_derden a <= vruchten_voor a + overige_voordelen a ->
  vergoeding true a b = 0.
Proof. intros a b H. unfold vergoeding, volle_vergoeding_3_120. lia. Qed.

(** 3:121 lid 2: the bezitter not te goeder trouw gets at most his costs,
    and at most the enrichment claim. *)
Theorem kwade_trouw_vergoeding_begrensd_3_121_lid2 : forall a b,
  vergoeding false a b <= Z.max 0 (kosten a)
  /\ vergoeding false a b <= Z.max 0 (verrijkingsvordering a).
Proof. intros a b. unfold vergoeding. lia. Qed.

(** 3:121 lid 2: no third-party damages are reimbursed to a bezitter not
    te goeder trouw (unlike 3:120 lid 2). *)
Theorem kwade_trouw_geen_schade_derden_3_121 : forall a b x,
  vergoeding false a b
  = vergoeding false (mkAfrekening (vruchten_voor a) (vruchten_na a)
                       (overige_voordelen a) (kosten a) x
                       (verrijkingsvordering a)) b.
Proof. reflexivity. Qed.

(** Good faith never makes you hand over more fruits. *)
Theorem goede_trouw_minder_vruchten : forall a,
  0 <= vruchten_voor a ->
  af_te_geven_vruchten true a <= af_te_geven_vruchten false a.
Proof. intros a H. unfold af_te_geven_vruchten. lia. Qed.

(** 3:120 lid 3: a bezitter te goeder trouw may suspend handing over the
    good while the compensation owed to him is unpaid. *)
Definition opschortingsrecht_3_120_lid3 (gt : bool) (a : Afrekening)
  (beperking betaald : Z) : Prop :=
  gt = true /\ betaald < vergoeding true a beperking.

Theorem opschorting_eindigt_bij_betaling : forall a b betaald,
  vergoeding true a b <= betaald -> ~ opschortingsrecht_3_120_lid3 true a b betaald.
Proof. intros a b betaald H [_ H']. lia. Qed.

Theorem geen_opschorting_3_120_bij_kwade_trouw : forall a b betaald,
  ~ opschortingsrecht_3_120_lid3 false a b betaald.
Proof. intros a b betaald [H _]. discriminate. Qed.

(** 3:120 lid 4: the article also applies to whoever believed and could
    believe he had acquired possession lawfully, even if he knows the acts
    needed for delivery of the right did not take place.  The resulting
    "good faith for 3:120" is the disjunction. *)
Definition goede_trouw_voor_3_120 (goede_trouw_3_118 meent_en_mocht_menen : Prop) : Prop :=
  goede_trouw_3_118 \/ meent_en_mocht_menen.

(** ** Art. 3:122: the rightholder may, at his own cost, transfer the good
    to the bezitter to free himself from the compensation of 3:120-3:121;
    the bezitter must cooperate. *)
Inductive Afwikkeling := Opeisen | OverdragenAanBezitter.

Definition verschuldigd_3_122 (k : Afwikkeling) (gt : bool) (a : Afrekening) (b : Z) : Z :=
  match k with
  | Opeisen => vergoeding gt a b
  | OverdragenAanBezitter => 0
  end.

Theorem overdracht_bevrijdt_3_122 : forall gt a b,
  verschuldigd_3_122 OverdragenAanBezitter gt a b = 0.
Proof. reflexivity. Qed.

Theorem overdracht_nooit_duurder_3_122 : forall gt a b,
  verschuldigd_3_122 OverdragenAanBezitter gt a b <= verschuldigd_3_122 Opeisen gt a b.
Proof. intros. simpl. apply vergoeding_nonneg. Qed.

(** ** Art. 3:123: instead of compensation for alterations or additions to
    a zaak, the bezitter may remove them, provided he restores the old
    state.  [t] = the part of [kosten] that concerns those additions. *)
Definition zonder_toevoegingen (a : Afrekening) (t : Z) : Afrekening :=
  mkAfrekening (vruchten_voor a) (vruchten_na a) (overige_voordelen a)
               (kosten a - t) (schade_derden a) (verrijkingsvordering a).

Definition vergoeding_3_123 (wegnemen : bool) (gt : bool) (a : Afrekening) (t b : Z) : Z :=
  if wegnemen then vergoeding gt (zonder_toevoegingen a t) b else vergoeding gt a b.

(** Taking the additions away never increases the compensation. *)
Theorem wegnemen_vermindert_vergoeding_3_123 : forall gt a t b,
  0 <= t -> vergoeding_3_123 true gt a t b <= vergoeding_3_123 false gt a t b.
Proof.
  intros [|] a t b Ht; unfold vergoeding_3_123, vergoeding, volle_vergoeding_3_120,
    zonder_toevoegingen; simpl; lia.
Qed.

(** The right to remove is conditional on restoring the old state. *)
Definition wegnemen_toegestaan_3_123 (herstelt_oude_toestand : Prop) : Prop :=
  herstelt_oude_toestand.

(** ** Art. 3:124 (partial): a houder sued by a third person claiming as
    rightholder is treated under 3:120-3:123 as a bezitter, "met
    inachtneming van de rechtsverhouding" with the person for whom he holds.
    That adjustment is an input [aanpassing]. *)
Definition vergoeding_houder_3_124 (aanpassing : Z -> Z) (gt : bool) (a : Afrekening) (b : Z) : Z :=
  aanpassing (vergoeding gt a b).

Theorem houder_zonder_aanpassing_3_124 : forall gt a b,
  vergoeding_houder_3_124 (fun x => x) gt a b = vergoeding gt a b.
Proof. reflexivity. Qed.

(** ** Art. 3:125: possessory actions *)

(** Calendar dates as (year, month, day), compared lexicographically. *)
Record Datum := mkDatum { jaar : Z; maand : Z; dag : Z }.

Definition datum_leb (d1 d2 : Datum) : bool :=
  (jaar d1 <? jaar d2)
  || ((jaar d1 =? jaar d2)
      && ((maand d1 <? maand d2) || ((maand d1 =? maand d2) && (dag d1 <=? dag d2)))).

(** "binnen het jaar na het verlies of de stoornis": on or after the day
    of loss and on or before the same calendar date one year later.
    (Interpretive choice; for 29 February the end date is 28 February.) *)
Definition binnen_het_jaar (verlies instelling : Datum) : bool :=
  datum_leb verlies instelling
  && datum_leb instelling (mkDatum (jaar verlies + 1) (maand verlies) (dag verlies)).

(** Lid 1 and 2: the action is allowed when (i) the claimant had acquired
    possession, (ii) it is brought within the year, and (iii) it is not the
    case that the defendant has a better right to hold the good without
    having taken it by force or secretly.  All three inputs are Props or
    dates; "beter recht" and "geweld of heimelijk" are not decided here. *)
Definition bezitsvordering_toewijsbaar_3_125
  (bezit_verkregen : Prop) (verlies instelling : Datum)
  (beter_recht_verweerder geweld_of_heimelijk : Prop) : Prop :=
  bezit_verkregen
  /\ binnen_het_jaar verlies instelling = true
  /\ ~ (beter_recht_verweerder /\ ~ geweld_of_heimelijk).

Theorem bezitsvordering_3_125 : forall (B R G : Prop) v i,
  B -> binnen_het_jaar v i = true -> ~ R ->
  bezitsvordering_toewijsbaar_3_125 B v i R G.
Proof. intros B R G v i HB Hj HR. repeat split; auto. intros [H _]. contradiction. Qed.

(** Lid 2, "tenzij": force or secrecy defeats the defendant's better right. *)
Theorem geweld_breekt_beter_recht_3_125_lid2 : forall (B R G : Prop) v i,
  B -> binnen_het_jaar v i = true -> G ->
  bezitsvordering_toewijsbaar_3_125 B v i R G.
Proof. intros B R G v i HB Hj HG. repeat split; auto. intros [_ H]. contradiction. Qed.

Theorem beter_recht_wint_3_125_lid2 : forall (B R G : Prop) v i,
  R -> ~ G -> ~ bezitsvordering_toewijsbaar_3_125 B v i R G.
Proof. intros B R G v i HR HG [_ [_ H]]. apply H. split; assumption. Qed.

Theorem te_laat_3_125_lid1 : forall (B R G : Prop) v i,
  binnen_het_jaar v i = false -> ~ bezitsvordering_toewijsbaar_3_125 B v i R G.
Proof. intros B R G v i Hj [_ [H _]]. congruence. Qed.

(** Only someone who acquired possession has the action (a houder does
    not; he keeps the tort action of lid 3, which is not modelled). *)
Theorem alleen_bezitter_3_125 : forall (B R G : Prop) v i,
  ~ B -> ~ bezitsvordering_toewijsbaar_3_125 B v i R G.
Proof. intros B R G v i HB [H _]. contradiction. Qed.
