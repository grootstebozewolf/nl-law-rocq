(** * Cycle 15 (2026-12-20), GREEN: art. 6.20 lid 1 onderdeel a Wet IB 2001
      writes the drempel as 1,65% of the first threshold, matching the
      style of onderdeel c, so the drempel no longer drops when
      verzamelinkomen crosses that threshold.

    Proposed rule (suggested wetswijziging in
    docs/cycles/2026-12-20-zorgkostendrempel-6-20.md):
      1. In artikel 6.20, eerste lid, onderdeel a, wordt «€ 166»
         vervangen door «1,65% van € 9.680».
      2. In artikel 6.20, tweede lid, vervalt «en wordt in het eerste
         lid, onderdeel a, het bedrag van € 166 vervangen door € 332».
    Lid 2 already replaces € 9.680 by € 19.360 in onderdelen a and b,
    so the amended onderdeel a becomes 1,65% of € 19.360 for partners.
    Onderdelen b and c are not rewritten.

    The amended drempel is 1,65% of the first threshold up to that
    threshold, then the current onderdelen b and c.  It agrees with
    the current statute for every income above the first threshold.
    It is monotone for every pair of incomes and every
    0 <= g1 <= g2, so a later art. 10.1 replacement of the two
    thresholds cannot reopen a cliff.

    NOT claimed: that 1,65% of € 9.680 equals the printed € 166
    (it is € 159,72), or that the amendment leaves the deduction of
    incomes at or below the first threshold unchanged. *)

From Stdlib Require Import ZArith Lia.
From NLLaw Require Import Params2026 Zorgkostendrempel.
Local Open Scope Z_scope.

(** Art. 6.20 lid 1, amended: onderdeel a is 1,65% of [g1], not a
    separate flat amount.  Onderdelen b and c stay the current rule. *)
Definition zk_drempel_nieuw_met (g1 g2 y : Z) : Z :=
  if y <=? g1 then zk_r165 * g1
  else if y <=? g2 then zk_r165 * y
  else zk_r165 * g2 + zk_r575 * (y - g2).

Definition zk_drempel_nieuw (y : Z) : Z :=
  zk_drempel_nieuw_met zk_g1 zk_g2 y.

Definition zk_drempel_partner_nieuw (y : Z) : Z :=
  zk_drempel_nieuw_met zk_g1p zk_g2 y.

Definition zk_aftrek_nieuw (y uit : Z) : Z :=
  zk_aftrek_met (zk_drempel_nieuw y) uit.

Definition zk_belastbaar_nieuw (vi uit : Z) : Z :=
  sc vi - zk_aftrek_nieuw vi uit.

Lemma zk_drempel_nieuw_a : forall g1 g2 y,
  y <= g1 -> zk_drempel_nieuw_met g1 g2 y = zk_r165 * g1.
Proof.
  intros g1 g2 y H. unfold zk_drempel_nieuw_met.
  assert ((y <=? g1) = true) as -> by (apply Z.leb_le; exact H).
  reflexivity.
Qed.

Lemma zk_drempel_nieuw_b : forall g1 g2 y,
  g1 < y -> y <= g2 -> zk_drempel_nieuw_met g1 g2 y = zk_r165 * y.
Proof.
  intros g1 g2 y H1 H2. unfold zk_drempel_nieuw_met.
  assert ((y <=? g1) = false) as -> by (apply Z.leb_gt; exact H1).
  assert ((y <=? g2) = true) as -> by (apply Z.leb_le; exact H2).
  reflexivity.
Qed.

Lemma zk_drempel_nieuw_c : forall g1 g2 y,
  g2 < y -> g1 <= g2 ->
  zk_drempel_nieuw_met g1 g2 y = zk_r165 * g2 + zk_r575 * (y - g2).
Proof.
  intros g1 g2 y Hgt Hle. unfold zk_drempel_nieuw_met.
  assert (g1 < y) as Hg1 by lia.
  assert ((y <=? g1) = false) as -> by (apply Z.leb_gt; exact Hg1).
  assert ((y <=? g2) = false) as -> by (apply Z.leb_gt; exact Hgt).
  reflexivity.
Qed.

(** Above the first threshold the amended drempel is the current one:
    onderdelen b and c are untouched. *)
Theorem zk_nieuw_gelijk_boven_g1 : forall g1 flat g2 y,
  g1 < y ->
  zk_drempel_nieuw_met g1 g2 y = zk_drempel_met g1 flat g2 y.
Proof.
  intros g1 flat g2 y Hy.
  unfold zk_drempel_nieuw_met, zk_drempel_met.
  assert ((y <=? g1) = false) as -> by (apply Z.leb_gt; exact Hy).
  reflexivity.
Qed.

Theorem zk_nieuw_gelijk_single : forall y,
  zk_g1 < y -> zk_drempel_nieuw y = zk_drempel y.
Proof.
  intros y Hy. unfold zk_drempel_nieuw, zk_drempel.
  apply zk_nieuw_gelijk_boven_g1. exact Hy.
Qed.

Theorem zk_nieuw_gelijk_partner : forall y,
  zk_g1p < y -> zk_drempel_partner_nieuw y = zk_drempel_partner y.
Proof.
  intros y Hy. unfold zk_drempel_partner_nieuw, zk_drempel_partner.
  apply zk_nieuw_gelijk_boven_g1. exact Hy.
Qed.

(** ** The amended drempel is monotone for every income and every
    0 <= g1 <= g2. *)

Theorem zk_nieuw_monotoon : forall g1 g2 y1 y2,
  0 <= g1 -> g1 <= g2 -> y1 <= y2 ->
  zk_drempel_nieuw_met g1 g2 y1 <= zk_drempel_nieuw_met g1 g2 y2.
Proof.
  intros g1 g2 y1 y2 Hg1 Hg12 Hy.
  destruct (Z_le_gt_dec y2 g1) as [H2a | H2a].
  - (* both in onderdeel a *)
    assert (y1 <= g1) by lia.
    rewrite (zk_drempel_nieuw_a g1 g2 y1) by assumption.
    rewrite (zk_drempel_nieuw_a g1 g2 y2) by assumption.
    apply Z.le_refl.
  - destruct (Z_le_gt_dec y1 g1) as [H1a | H1a].
    + (* y1 in a, y2 above g1 *)
      rewrite (zk_drempel_nieuw_a g1 g2 y1) by lia.
      destruct (Z_le_gt_dec y2 g2) as [H2b | H2b].
      * rewrite (zk_drempel_nieuw_b g1 g2 y2) by lia.
        unfold zk_r165. lia.
      * rewrite (zk_drempel_nieuw_c g1 g2 y2) by lia.
        unfold zk_r165, zk_r575. lia.
    + (* both above g1 *)
      destruct (Z_le_gt_dec y2 g2) as [H2b | H2b].
      * assert (y1 <= g2) by lia.
        rewrite (zk_drempel_nieuw_b g1 g2 y1) by lia.
        rewrite (zk_drempel_nieuw_b g1 g2 y2) by lia.
        unfold zk_r165. lia.
      * destruct (Z_le_gt_dec y1 g2) as [H1b | H1b].
        -- rewrite (zk_drempel_nieuw_b g1 g2 y1) by lia.
           rewrite (zk_drempel_nieuw_c g1 g2 y2) by lia.
           unfold zk_r165, zk_r575. lia.
        -- rewrite (zk_drempel_nieuw_c g1 g2 y1) by lia.
           rewrite (zk_drempel_nieuw_c g1 g2 y2) by lia.
           unfold zk_r575. lia.
Qed.

Theorem zk_nieuw_monotoon_2026 : forall y1 y2,
  y1 <= y2 -> zk_drempel_nieuw y1 <= zk_drempel_nieuw y2.
Proof.
  intros y1 y2 Hy. unfold zk_drempel_nieuw.
  apply zk_nieuw_monotoon; unfold zk_g1, zk_g2, euro; lia.
Qed.

Theorem zk_nieuw_monotoon_partner_2026 : forall y1 y2,
  y1 <= y2 ->
  zk_drempel_partner_nieuw y1 <= zk_drempel_partner_nieuw y2.
Proof.
  intros y1 y2 Hy. unfold zk_drempel_partner_nieuw.
  apply zk_nieuw_monotoon; unfold zk_g1p, zk_g2, euro; lia.
Qed.

(** ** The QEX is resolved. *)

Theorem zk_nieuw_qex_drempel_anna :
  zk_drempel_nieuw zk_anna_vi = zk_r165 * zk_g1.
Proof. vm_compute. reflexivity. Qed.

Theorem zk_nieuw_qex_drempel_bram :
  zk_drempel_nieuw zk_bram_vi = zk_r165 * zk_bram_vi.
Proof. vm_compute. reflexivity. Qed.

Theorem zk_nieuw_qex_drempel_niet_lager :
  zk_drempel_nieuw zk_anna_vi <= zk_drempel_nieuw zk_bram_vi.
Proof. vm_compute. discriminate. Qed.

Theorem zk_nieuw_qex_aftrek_niet_hoger :
  zk_aftrek_nieuw zk_bram_vi zk_qex_uit
  <= zk_aftrek_nieuw zk_anna_vi zk_qex_uit.
Proof. vm_compute. discriminate. Qed.

Theorem zk_nieuw_qex_belastbaar_niet_lager :
  zk_belastbaar_nieuw zk_anna_vi zk_qex_uit
  <= zk_belastbaar_nieuw zk_bram_vi zk_qex_uit.
Proof. vm_compute. discriminate. Qed.

Theorem zk_nieuw_qex_partner_niet_lager :
  zk_drempel_partner_nieuw zk_partner_laag
  <= zk_drempel_partner_nieuw zk_partner_hoog.
Proof. vm_compute. discriminate. Qed.

(** The 2026 windows of the current rule are gone: on those incomes
    the amended drempel is at least the drempel at the threshold. *)
Theorem zk_nieuw_venster_single : forall y,
  euro 9681 <= y <= euro 10060 ->
  zk_drempel_nieuw zk_g1 <= zk_drempel_nieuw y.
Proof.
  intros y Hy. apply zk_nieuw_monotoon_2026. unfold zk_g1, euro in *; lia.
Qed.

Theorem zk_nieuw_venster_partner : forall y,
  euro 19361 <= y <= euro 20121 ->
  zk_drempel_partner_nieuw zk_g1p <= zk_drempel_partner_nieuw y.
Proof.
  intros y Hy. apply zk_nieuw_monotoon_partner_2026.
  unfold zk_g1p, euro in *; lia.
Qed.

(** Onderdeel a of the amended rule is 1,65% of the threshold, which
    is below the printed flat amount: the amendment changes the
    drempel at and below the first threshold. *)
Theorem zk_nieuw_onder_a_lager_dan_flat :
  zk_drempel_nieuw zk_g1 < zk_drempel zk_g1.
Proof. vm_compute. reflexivity. Qed.
