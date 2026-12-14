(** * Cycle 5 (2026-12-10), GREEN: art. 8.14a lid 1 onderdeel c Wet IB 2001,
      "een lager arbeidsinkomen heeft dan zijn partner" replaced by "een
      arbeidsinkomen heeft dat niet hoger is dan dat van zijn partner".

    Proposed rule (suggested wetswijziging in docs/cycles/2026-12-10-*.md):
    onderdeel c is met when the belastingplichtige has no partner or an
    arbeidsinkomen that is not HIGHER than the partner's.  Lid 3 stays as it
    is; it then has work to do: with equal arbeidsinkomens both partners
    pass onderdeel c and lid 3 leaves only the oldest.

    Open-textured notions stay inputs: [kind] (onderdeel b and the rest of
    the article), the arbeidsinkomen, and "de oudste" (birth day number).
    NOT resolved by this amendment, and not claimed: two partners of the SAME
    age (birth day) with equal arbeidsinkomen: lid 3 then names both and
    both pass ([gelijk_even_oud_beiden], a statement of the remaining gap). *)

From Stdlib Require Import ZArith Lia.
From NLLaw Require Import Params2026 CombinatiekortingGelijk.
Open Scope Z_scope.

(** Onderdeel c, amended: no partner, or an arbeidsinkomen not higher than
    the partner's: the instance [Z.le] of [onderdeel_c_met]. *)
Definition onderdeel_c_nieuw (b : Belastingplichtige) : Prop :=
  onderdeel_c_met Z.le b.

Definition geldt_nieuw (kind : Prop) (b : Belastingplichtige) : Prop :=
  geldt_met Z.le kind b.

(** Widening the comparison of onderdeel c only widens the entitlement
    (general: any two comparisons). *)
Lemma geldt_met_mono : forall (v1 v2 : Z -> Z -> Prop) kind b,
  (forall x y, v1 x y -> v2 x y) -> geldt_met v1 kind b -> geldt_met v2 kind b.
Proof.
  intros v1 v2 kind b H [A [K [C L]]]. repeat split; auto.
  unfold onderdeel_c_met in *. destruct (partner b); [exact I|apply H; exact C].
Qed.

(** ** The QEX case is resolved: of Anna and Bram (equal arbeidsinkomen,
    Anna the older) exactly Anna has the credit. *)
Theorem nieuw_anna : forall kind, kind -> geldt_nieuw kind anna.
Proof.
  intros kind Hk. unfold geldt_nieuw, geldt_met, onderdeel_a, onderdeel_c_nieuw, onderdeel_c_met, lid3,
    anna, drempel_iack, euro; simpl.
  repeat split; try assumption; lia.
Qed.

Theorem nieuw_bram_niet : forall kind, ~ geldt_nieuw kind bram.
Proof.
  intros kind [_ [_ [_ H3]]]. unfold lid3, bram in H3; simpl in H3.
  specialize (H3 eq_refl). lia.
Qed.

(** The amount is the one that lid 2 gives: unchanged by the amendment
    (lid 2 is not touched). *)
Theorem nieuw_anna_bedrag : iack_bedrag (arbeidsinkomen anna) = sc (euro 3032).
Proof. exact qex_bedrag_zou_maximum_zijn. Qed.

(** ** Existing behaviour elsewhere is kept. *)

(** Without a partner, or with a partner whose arbeidsinkomen differs, the
    amended rule gives the same answer as the current text. *)
Theorem behoud_zonder_gelijk_inkomen : forall kind b,
  (match partner b with
   | GeenPartner => True
   | MetPartner pa _ => arbeidsinkomen b <> pa
   end) ->
  (geldt_nieuw kind b <-> geldt_huidig kind b).
Proof.
  intros kind b H. unfold geldt_nieuw, geldt_huidig, geldt_met,
    onderdeel_c_nieuw, onderdeel_c, onderdeel_c_met.
  destruct (partner b) as [|pa gp]; [tauto|]. split; intros [A [K [C L]]];
    repeat split; auto; lia.
Qed.

(** The amendment only adds entitlements, never removes any. *)
Theorem nieuw_verruimt : forall kind b,
  geldt_huidig kind b -> geldt_nieuw kind b.
Proof.
  intros kind b H. eapply geldt_met_mono; [|exact H]. intros x y; apply Z.lt_le_incl.
Qed.

(** And the entitlements it adds are exactly those of a belastingplichtige
    with a partner of equal arbeidsinkomen who is the oldest. *)
Theorem nieuw_alleen_gelijk_inkomen_erbij : forall kind b,
  geldt_nieuw kind b -> ~ geldt_huidig kind b ->
  exists gp, partner b = MetPartner (arbeidsinkomen b) gp /\
             geboortedag b <= gp.
Proof.
  intros kind b [A [K [C L]]] N.
  unfold onderdeel_c_nieuw, onderdeel_c_met in C. unfold lid3 in L.
  destruct (partner b) as [|pa gp] eqn:Hp.
  - exfalso. apply N. unfold geldt_huidig, geldt_met, onderdeel_c, onderdeel_c_met, lid3.
    rewrite Hp. auto.
  - assert (E : arbeidsinkomen b = pa).
    { destruct (Z.eq_dec (arbeidsinkomen b) pa) as [E|Ne]; [exact E|].
      exfalso. apply N. unfold geldt_huidig, geldt_met, onderdeel_c, onderdeel_c_met, lid3.
      rewrite Hp. repeat split; auto. lia. }
    exists gp. split; [rewrite E; reflexivity|]. apply L. exact E.
Qed.

(** ** The couple: with equal arbeidsinkomen and different ages exactly one
    partner has the credit (as far as this article goes: [kind] holds for
    both). *)
Definition partners (x y : Belastingplichtige) : Prop :=
  partner x = MetPartner (arbeidsinkomen y) (geboortedag y) /\
  partner y = MetPartner (arbeidsinkomen x) (geboortedag x).

Theorem gelijk_ongelijke_leeftijd_precies_een : forall kind x y,
  partners x y -> arbeidsinkomen x = arbeidsinkomen y ->
  onderdeel_a x -> kind -> geboortedag x <> geboortedag y ->
  (geldt_nieuw kind x /\ ~ geldt_nieuw kind y) \/
  (geldt_nieuw kind y /\ ~ geldt_nieuw kind x).
Proof.
  intros kind x y [Hx Hy] He Ha K Hg.
  assert (Ha' : onderdeel_a y) by (unfold onderdeel_a in *; lia).
  assert (Lx : lid3 x <-> geboortedag x <= geboortedag y).
  { unfold lid3; rewrite Hx. split; intro H; [apply H; exact He|intro; exact H]. }
  assert (Ly : lid3 y <-> geboortedag y <= geboortedag x).
  { unfold lid3; rewrite Hy. split; intro H; [apply H; lia|intro; exact H]. }
  assert (Cx : onderdeel_c_nieuw x) by (unfold onderdeel_c_nieuw, onderdeel_c_met; rewrite Hx; lia).
  assert (Cy : onderdeel_c_nieuw y) by (unfold onderdeel_c_nieuw, onderdeel_c_met; rewrite Hy; lia).
  destruct (Z_lt_ge_dec (geboortedag x) (geboortedag y)) as [Lt|Ge].
  - left. split.
    + repeat split; auto. apply Lx. lia.
    + intros [_ [_ [_ H]]]. apply Ly in H. lia.
  - right. split.
    + repeat split; auto. apply Ly. lia.
    + intros [_ [_ [_ H]]]. apply Lx in H. lia.
Qed.

(** The remaining gap, stated and not closed: same arbeidsinkomen and the
    same birth day, then lid 3 names both and both have the credit. *)
Theorem gelijk_even_oud_beiden : forall kind x y,
  partners x y -> arbeidsinkomen x = arbeidsinkomen y ->
  geboortedag x = geboortedag y ->
  onderdeel_a x -> kind ->
  geldt_nieuw kind x /\ geldt_nieuw kind y.
Proof.
  intros kind x y [Hx Hy] He Hg Ha K.
  assert (Ha' : onderdeel_a y) by (unfold onderdeel_a in *; lia).
  split; repeat split; auto.
  - unfold onderdeel_c_nieuw, onderdeel_c_met; rewrite Hx; lia.
  - unfold lid3; rewrite Hx; intro; lia.
  - unfold onderdeel_c_nieuw, onderdeel_c_met; rewrite Hy; lia.
  - unfold lid3; rewrite Hy; intro; lia.
Qed.

(** With different arbeidsinkomens, the partner with the lower one (and only
    that one) has the credit, as in the current text: no change for couples
    that are not in the equal-income case. *)
Theorem hoger_inkomen_geen_korting : forall kind b pa gp,
  partner b = MetPartner pa gp -> pa < arbeidsinkomen b ->
  ~ geldt_nieuw kind b.
Proof.
  intros kind b pa gp Hp Hlt [_ [_ [C _]]].
  unfold onderdeel_c_nieuw, onderdeel_c_met in C. rewrite Hp in C. lia.
Qed.
