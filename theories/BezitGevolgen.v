(** * Consequences of possession: art. 3:120 - 3:125 BW.

    Source: BWBR0005291, version 2025-07-01_0 (see [Bezit.v] and sources/).

    Amounts are integers in eurocents ([Z]), as in the income-tax slice.
    What a court must assess (the value of fruits and benefits, the
    enrichment claim of art. 6:212, how much of the full compensation would
    be "onbillijke bevoordeling", "beter recht", force or secrecy) is an
    INPUT; this file only fixes how the statute combines those inputs.

    Everything is split at the moment the rightholder invoked his right
    against the bezitter ("ingeroepen", art. 3:121 lid 3): from then on
    art. 3:121 also applies to a bezitter te goeder trouw. *)
From Stdlib Require Import ZArith Lia.
Open Scope Z_scope.

(** ** Art. 3:120 - 3:121: fruits, costs and damages *)
Record Afrekening := mkAfrekening {
  (** afgescheiden natuurlijke en opeisbaar geworden burgerlijke vruchten,
      before and after the rightholder invoked his right *)
  vruchten_voor : Z;
  vruchten_na : Z;
  (** "overige voordelen die hij ter zake heeft genoten" (3:120 lid 2) *)
  overige_voordelen : Z;
  (** costs "ten behoeve van het goed" and for winning the fruits
      (3:120 lid 2, 3:121 lid 2), before and after invocation *)
  kosten_voor : Z;
  kosten_na : Z;
  (** damages for which the bezitter is liable to third parties under
      Boek 6 titel 3 because of his possession (3:120 lid 2), arising
      before and after invocation *)
  schade_derden_voor : Z;
  schade_derden_na : Z;
  (** what the bezitter could claim for [kosten_na] under ongerechtvaardigde
      verrijking (art. 6:212), an input (3:121 lid 2 via lid 3) *)
  verrijking_na : Z;
  (** the same for all his costs, used for a bezitter not te goeder trouw
      (3:121 lid 2), an input *)
  verrijking_totaal : Z;
  (** the part of the full 3:120 compensation whose payment would be
      "onbillijke bevoordeling" of the bezitter: the most the court may
      cut (3:120 lid 2, second sentence), an input *)
  onbillijk_deel : Z
}.

(** 3:120 lid 4: the article also applies to whoever believed and could
    believe he had acquired possession lawfully, even if he knows the acts
    needed for delivery of the right did not take place.  This bit is what
    the functions below take as [gt]. *)
Definition goede_trouw_voor_3_120 (goede_trouw_3_118 meent_en_mocht_menen : bool) : bool :=
  orb goede_trouw_3_118 meent_en_mocht_menen.

Theorem lid4_als_goede_trouw_3_120 : forall gt118,
  goede_trouw_voor_3_120 gt118 true = true.
Proof. intros []; reflexivity. Qed.

(** Fruits to hand over to the rightholder.  Under 3:120 lid 1 the bezitter
    te goeder trouw keeps the fruits up to invocation; from then on
    3:121 lid 1 applies (lid 3).  A bezitter not te goeder trouw hands over
    all fruits (3:121 lid 1). *)
Definition af_te_geven_vruchten (gt : bool) (a : Afrekening) : Z :=
  if gt then vruchten_na a else vruchten_voor a + vruchten_na a.

(** 3:120 lid 2, first sentence, for what arose before invocation: costs
    and third-party damages, to the extent the bezitter is not already
    compensated by the fruits and other benefits he enjoyed. *)
Definition volle_vergoeding_3_120 (a : Afrekening) : Z :=
  Z.max 0 (kosten_voor a + schade_derden_voor a - (vruchten_voor a + overige_voordelen a)).

(** The court's reduction (3:120 lid 2, second sentence), bounded: never
    negative, never more than the unfair part, never more than the full
    compensation. *)
Definition toegestane_beperking (a : Afrekening) (beperking : Z) : Z :=
  Z.min (Z.min (Z.max 0 beperking) (Z.max 0 (onbillijk_deel a))) (volle_vergoeding_3_120 a).

(** Costs after invocation: only via ongerechtvaardigde verrijking
    (3:121 lid 2, applied to the good-faith bezitter by lid 3);
    third-party damages after invocation are not reimbursed. *)
Definition vergoeding_na (a : Afrekening) : Z :=
  Z.min (Z.max 0 (kosten_na a)) (Z.max 0 (verrijking_na a)).

(** Compensation owed by the rightholder. *)
Definition vergoeding (gt : bool) (a : Afrekening) (beperking : Z) : Z :=
  if gt then volle_vergoeding_3_120 a - toegestane_beperking a beperking + vergoeding_na a
  else Z.min (Z.max 0 (kosten_voor a + kosten_na a)) (Z.max 0 (verrijking_totaal a)).

Theorem vergoeding_nonneg : forall gt a b, 0 <= vergoeding gt a b.
Proof.
  intros [|] a b; unfold vergoeding, toegestane_beperking, volle_vergoeding_3_120, vergoeding_na; lia.
Qed.

(** The judge can only reduce, and at most by the unfair part. *)
Theorem beperking_begrensd_3_120_lid2 : forall a b,
  volle_vergoeding_3_120 a - Z.max 0 (onbillijk_deel a) + vergoeding_na a
    <= vergoeding true a b
  /\ vergoeding true a b <= volle_vergoeding_3_120 a + vergoeding_na a.
Proof. intros a b. unfold vergoeding, toegestane_beperking, volle_vergoeding_3_120, vergoeding_na. lia. Qed.

Theorem geen_beperking_volle_vergoeding : forall a,
  vergoeding true a 0 = volle_vergoeding_3_120 a + vergoeding_na a.
Proof. intros a. unfold vergoeding, toegestane_beperking, volle_vergoeding_3_120, vergoeding_na. lia. Qed.

(** If the fruits and benefits cover the costs and damages before
    invocation, only the post-invocation enrichment claim is owed. *)
Theorem vruchten_dekken_kosten_3_120_lid2 : forall a b,
  kosten_voor a + schade_derden_voor a <= vruchten_voor a + overige_voordelen a ->
  vergoeding true a b = vergoeding_na a.
Proof. intros a b H. unfold vergoeding, toegestane_beperking, volle_vergoeding_3_120, vergoeding_na. lia. Qed.

(** 3:121 lid 3 with lid 2: after invocation even a bezitter te goeder
    trouw gets his costs only up to the enrichment claim, and no
    third-party damages. *)
Theorem na_inroepen_alleen_verrijking_3_121_lid3 : forall a b x,
  vergoeding true a b
  = vergoeding true (mkAfrekening (vruchten_voor a) (vruchten_na a) (overige_voordelen a)
                       (kosten_voor a) (kosten_na a) (schade_derden_voor a) x
                       (verrijking_na a) (verrijking_totaal a) (onbillijk_deel a)) b
  /\ vergoeding_na a <= Z.max 0 (verrijking_na a).
Proof. intros a b x. split; [reflexivity|]. unfold vergoeding_na. lia. Qed.

(** 3:121 lid 2: the bezitter not te goeder trouw gets at most his costs,
    and at most the enrichment claim. *)
Theorem kwade_trouw_vergoeding_begrensd_3_121_lid2 : forall a b,
  vergoeding false a b <= Z.max 0 (kosten_voor a + kosten_na a)
  /\ vergoeding false a b <= Z.max 0 (verrijking_totaal a).
Proof. intros a b. unfold vergoeding. lia. Qed.

(** 3:121 lid 2: no third-party damages are reimbursed to a bezitter not
    te goeder trouw (unlike 3:120 lid 2).  Holds by definition. *)
Theorem kwade_trouw_geen_schade_derden_3_121 : forall a b x y,
  vergoeding false a b
  = vergoeding false (mkAfrekening (vruchten_voor a) (vruchten_na a) (overige_voordelen a)
                       (kosten_voor a) (kosten_na a) x y
                       (verrijking_na a) (verrijking_totaal a) (onbillijk_deel a)) b.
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

(** ** Art. 3:122: the rightholder may, at his own cost, transfer the good
    to the bezitter to free himself from the compensation of 3:120-3:121;
    the bezitter must cooperate.  Modelled only as "the compensation is
    then not owed"; the transfer costs and the duty to cooperate are not
    modelled. *)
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
    a zaak, the bezitter may remove them, "mits hij de zaak in de oude
    toestand terugbrengt".  [tv], [tn] = the parts of [kosten_voor] and
    [kosten_na] that concern those additions.  The choice to remove only
    counts if the old state is restored ([herstelt]). *)
Definition zonder_toevoegingen (a : Afrekening) (tv tn : Z) : Afrekening :=
  mkAfrekening (vruchten_voor a) (vruchten_na a) (overige_voordelen a)
               (kosten_voor a - tv) (kosten_na a - tn)
               (schade_derden_voor a) (schade_derden_na a)
               (verrijking_na a) (verrijking_totaal a) (onbillijk_deel a).

Definition vergoeding_3_123 (wegnemen herstelt : bool) (gt : bool) (a : Afrekening)
  (tv tn b : Z) : Z :=
  if andb wegnemen herstelt then vergoeding gt (zonder_toevoegingen a tv tn) b
  else vergoeding gt a b.

(** Taking the additions away (and restoring) never increases the
    compensation. *)
Theorem wegnemen_vermindert_vergoeding_3_123 : forall gt a tv tn b,
  0 <= tv -> 0 <= tn -> vergoeding_3_123 true true gt a tv tn b <= vergoeding_3_123 false true gt a tv tn b.
Proof.
  intros [|] a tv tn b Hv Hn; unfold vergoeding_3_123, vergoeding, toegestane_beperking,
    volle_vergoeding_3_120, vergoeding_na, zonder_toevoegingen; simpl; lia.
Qed.

(** Without restoring the old state, removal is not the 3:123 option. *)
Theorem wegnemen_zonder_herstel_3_123 : forall w gt a tv tn b,
  vergoeding_3_123 w false gt a tv tn b = vergoeding gt a b.
Proof. intros [] gt a tv tn b; reflexivity. Qed.

(** ** Art. 3:124 (stub): a houder sued by a third person claiming as
    rightholder is treated under 3:120-3:123 as a bezitter, "met
    inachtneming van de rechtsverhouding" with the person for whom he
    holds.  That adjustment is an arbitrary input [aanpassing]; nothing is
    proved about it. *)
Definition vergoeding_houder_3_124 (aanpassing : Z -> Z) (gt : bool) (a : Afrekening) (b : Z) : Z :=
  aanpassing (vergoeding gt a b).

Theorem houder_zonder_aanpassing_3_124 : forall gt a b,
  vergoeding_houder_3_124 (fun x => x) gt a b = vergoeding gt a b.
Proof. reflexivity. Qed.

(** ** Art. 3:125: possessory actions *)

(** Calendar dates as (year, month, day), compared lexicographically.
    Dates are not validated (month 13 is accepted). *)
Record Datum := mkDatum { jaar : Z; maand : Z; dag : Z }.

Definition datum_leb (d1 d2 : Datum) : bool :=
  (jaar d1 <? jaar d2)
  || ((jaar d1 =? jaar d2)
      && ((maand d1 <? maand d2) || ((maand d1 =? maand d2) && (dag d1 <=? dag d2)))).

(** "binnen het jaar na het verlies of de stoornis": on or after the day
    of loss and on or before the same calendar date one year later.
    INTERPRETIVE CHOICE: for a loss on 29 February the last day is
    28 February (that date does not exist the next year; no statutory
    rule found).  The weekend/holiday extension of the Algemene
    termijnenwet is not applied: its art. 4 sub a excludes terms
    expressed in years. *)
Definition binnen_het_jaar (verlies instelling : Datum) : bool :=
  datum_leb verlies instelling
  && datum_leb instelling (mkDatum (jaar verlies + 1) (maand verlies) (dag verlies)).

(** Lid 1 and 2: the conditions THIS ARTICLE sets for a possessory action:
    (i) the claimant had acquired possession, (ii) the loss came after
    that acquisition ("daarna ingetreden"), (iii) the action is brought
    within the year, (iv) it is not dismissed under lid 2 (defendant with a
    better right who did not take possession by force or secretly).
    Whether the action, being "dezelfde rechtsvorderingen" as the
    rightholder's, is otherwise well founded is not modelled; so this is
    a necessary check, not a judgment that the claim is granted.
    "beter recht" and "geweld of heimelijk" are inputs. *)
Definition voorwaarden_3_125
  (bezit_verkregen : Prop) (verkrijging verlies instelling : Datum)
  (beter_recht_verweerder geweld_of_heimelijk : Prop) : Prop :=
  bezit_verkregen
  /\ datum_leb verkrijging verlies = true
  /\ binnen_het_jaar verlies instelling = true
  /\ ~ (beter_recht_verweerder /\ ~ geweld_of_heimelijk).

Theorem voorwaarden_3_125_vervuld : forall (B R G : Prop) k v i,
  B -> datum_leb k v = true -> binnen_het_jaar v i = true -> ~ R ->
  voorwaarden_3_125 B k v i R G.
Proof. intros B R G k v i HB Hk Hj HR. repeat split; auto. intros [H _]. contradiction. Qed.

(** Lid 2, "tenzij": force or secrecy defeats the defendant's better right. *)
Theorem geweld_breekt_beter_recht_3_125_lid2 : forall (B R G : Prop) k v i,
  B -> datum_leb k v = true -> binnen_het_jaar v i = true -> G ->
  voorwaarden_3_125 B k v i R G.
Proof. intros B R G k v i HB Hk Hj HG. repeat split; auto. intros [_ H]. contradiction. Qed.

Theorem beter_recht_wint_3_125_lid2 : forall (B R G : Prop) k v i,
  R -> ~ G -> ~ voorwaarden_3_125 B k v i R G.
Proof. intros B R G k v i HR HG [_ [_ [_ H]]]. apply H. split; assumption. Qed.

Theorem te_laat_3_125_lid1 : forall (B R G : Prop) k v i,
  binnen_het_jaar v i = false -> ~ voorwaarden_3_125 B k v i R G.
Proof. intros B R G k v i Hj [_ [_ [H _]]]. congruence. Qed.

(** A loss before the possession was acquired gives no possessory action. *)
Theorem verlies_voor_verkrijging_3_125_lid1 : forall (B R G : Prop) k v i,
  datum_leb k v = false -> ~ voorwaarden_3_125 B k v i R G.
Proof. intros B R G k v i Hk [_ [H _]]. congruence. Qed.

(** Without an acquired possession the conditions fail (a propositional
    fact about the input [B]; that a houder has no action, only the tort
    action of lid 3, is not modelled beyond this). *)
Theorem zonder_bezitsverkrijging_3_125 : forall (B R G : Prop) k v i,
  ~ B -> ~ voorwaarden_3_125 B k v i R G.
Proof. intros B R G k v i HB [H _]. contradiction. Qed.
