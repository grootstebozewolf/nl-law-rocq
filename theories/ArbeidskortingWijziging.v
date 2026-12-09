(** * Cycle 4 (2026-12-09), GREEN: art. 10.7 lid 8 Wet IB 2001, the
      percentage of art. 8.11 lid 2 onderdeel a rounded UP.

    Proposed rule (suggested wetswijziging in docs/cycles/2026-12-09-*.md):
    the percentage of art. 8.11 lid 2, eerste volzin, onderdeel a, that
    art. 10.7 lid 2 computes is rounded up (naar boven) to three decimals
    instead of arithmetically; lid 3 and lid 5 percentages stay
    arithmetically rounded.  Then, whatever the figures, the maximum of
    onderdeel a is reached at or before the threshold of onderdeel b, so
    the two never run together.  Open-textured notions: none; the
    € 996 maximum and the € 11.965 threshold stay inputs.  With the 2026
    figures the percentage becomes 8,325% (996 / 11.965 = 8,32428...%).

    The amended credit [ak_nieuw] is [Kortingen.ak] with that percentage,
    otherwise clause by clause the same.  Art. 22a Wet LB 1964 follows
    through art. 22d (reading, not modelled). *)

From Stdlib Require Import ZArith Lia List.
From NLLaw Require Import Params2026 Box1 Kortingen Combined ArbeidskortingVenster.
Import ListNotations.
Open Scope Z_scope.

(** Round a quotient [n / d] up to a whole number (for [0 < d]).  [n] and [d]
    are in the units of [ArbeidskortingVenster.afgerond_rekenkundig]: the
    percentage is in 1/1000 percent. *)
Definition opgerond_naar_boven (n d : Z) : Z := (n + d - 1) / d.

(** The rounded-up percentage is the least whole number that reaches the
    maximum at the threshold: general, for any figures. *)
Theorem opgerond_naar_boven_bereikt : forall n d,
  0 < d -> n <= opgerond_naar_boven n d * d.
Proof.
  intros n d Hd. unfold opgerond_naar_boven.
  pose proof (Z.div_mod (n + d - 1) d). pose proof (Z.mod_pos_bound (n + d - 1) d Hd).
  nia.
Qed.

Theorem opgerond_naar_boven_minimaal : forall n d,
  0 < d -> (opgerond_naar_boven n d - 1) * d < n.
Proof.
  intros n d Hd. unfold opgerond_naar_boven.
  pose proof (Z.div_mod (n + d - 1) d). pose proof (Z.mod_pos_bound (n + d - 1) d Hd).
  nia.
Qed.

(** Art. 10.7 lid 2, amended: onderdeel a's percentage from its maximum and
    the threshold of onderdeel b. *)
Definition ak_a_nieuw : Z := opgerond_naar_boven (ak_a_max * S) ak_b_thr.

Theorem ak_a_nieuw_is_8325 : ak_a_nieuw = 8325.
Proof. vm_compute. reflexivity. Qed.

(** The amended credit, art. 8.11 lid 2 with that percentage in onderdeel a:
    the existing transcription [Kortingen.ak_met] at the amended percentage. *)
Definition ak_part_a_nieuw (w : Z) : Z := ak_part_a_met ak_a_nieuw w.
Definition ak_nieuw (w : Z) : Z := ak_met ak_a_nieuw w.

Definition kort_nieuw (y : Z) : Z := ahk y + ak_nieuw y.
Definition applied_nieuw (y : Z) : Z := Z.min (kort_nieuw y) (levy y).
Definition net_nieuw (y : Z) : Z := levy y - applied_nieuw y.

Ltac unfold_nieuw :=
  unfold net_nieuw, applied_nieuw, kort_nieuw, ak_nieuw, ak_part_a_nieuw in *;
  try rewrite ak_a_nieuw_is_8325 in *;
  unfold_kort.

(** ** The gap is closed: the maximum of onderdeel a is reached before the
    threshold of onderdeel b (from € 11.963,97 on), hence never together
    with onderdeel b. *)
Theorem ak_a_nieuw_maximaal_voor_drempel :
  forall w, euro 11963 + 97 <= w -> ak_part_a_nieuw w = sc ak_a_max.
Proof. intros; unfold_nieuw; lia. Qed.

Theorem ak_a_nieuw_maximaal_vanaf_drempel :
  forall w, ak_b_thr <= w -> ak_part_a_nieuw w = sc ak_a_max.
Proof. intros; apply ak_a_nieuw_maximaal_voor_drempel; unfold ak_b_thr, euro in *; lia. Qed.

(** ** The QEX is resolved: Fenna no longer owes less than Esther, for the
    whole gap. *)
Theorem qex_fenna_betaalt_niet_minder :
  net_nieuw inkomen_esther <= net_nieuw inkomen_fenna.
Proof. vm_compute. discriminate. Qed.

Theorem net_nieuw_venster_niet_dalend :
  forall d, 0 <= d <= 40 -> net_nieuw ak_b_thr <= net_nieuw (ak_b_thr + d).
Proof.
  intros d Hd.
  assert (L1 : levy ak_b_thr = r_comb * ak_b_thr)
    by (apply levy_r1; unfold ak_b_thr, b1, euro; lia).
  assert (L2 : levy (ak_b_thr + d) = r_comb * (ak_b_thr + d))
    by (apply levy_r1; unfold ak_b_thr, b1, euro; lia).
  unfold_nieuw. rewrite L1, L2.
  unfold r_comb, r_ib1, r_prem, r_aow, r_anw, r_wlz, b1; lia.
Qed.

(** ** Existing behaviour kept.  From € 11.965,41 on (where onderdeel a is at
    its maximum in both readings) the amended credit, and hence the net
    amount, equals the current one. *)
Theorem ak_nieuw_gelijk_vanaf_41_cent :
  forall w, ak_b_thr + 41 <= w -> ak_nieuw w = ak w.
Proof. intros; unfold_nieuw; lia. Qed.

Theorem net_nieuw_gelijk_vanaf_41_cent :
  forall y, ak_b_thr + 41 <= y -> net_nieuw y = net y.
Proof.
  intros y Hy. unfold net_nieuw, applied_nieuw, kort_nieuw, net, applied, kort.
  rewrite (ak_nieuw_gelijk_vanaf_41_cent y Hy). reflexivity.
Qed.

(** Below that, the amended credit is never lower than the current one, and
    higher by less than 11,97 cent (1 / 100 000 of the income: 8,325% - 8,324%). *)
Theorem ak_nieuw_hoogstens_11_97_cent_meer :
  forall w, ak w <= ak_nieuw w <= ak w + 1196541.
Proof. intros; unfold_nieuw; lia. Qed.

Theorem net_nieuw_hoogstens_11_97_cent_minder :
  forall y, net y - 1196541 <= net_nieuw y <= net y.
Proof.
  intros y. pose proof (ak_nieuw_hoogstens_11_97_cent_meer y).
  unfold net_nieuw, applied_nieuw, kort_nieuw, net, applied, kort in *. lia.
Qed.

(** ** More income never means more net tax... never LESS net tax, up to the
    first boundary of art. 2.10 (where the separate column III defect of
    cycle 3 begins).  Under the current text this is false
    ([ArbeidskortingVenster.net_niet_monotoon_in_venster]). *)
Lemma monotoon_uit_stappen : forall (f : Z -> Z) lo hi,
  (forall y, lo <= y < hi -> f y <= f (y + 1)) ->
  forall y1 y2, lo <= y1 -> y1 <= y2 -> y2 <= hi -> f y1 <= f y2.
Proof.
  intros f lo hi Hs y1 y2 H1 H2 H3.
  assert (G : forall n : nat, y1 + Z.of_nat n <= hi -> f y1 <= f (y1 + Z.of_nat n)).
  { induction n as [|n IH]; intro Hn.
    - replace (y1 + Z.of_nat 0) with y1 by lia. lia.
    - rewrite Nat2Z.inj_succ in *.
      specialize (IH ltac:(lia)). specialize (Hs (y1 + Z.of_nat n) ltac:(lia)).
      replace (y1 + Z.succ (Z.of_nat n)) with (y1 + Z.of_nat n + 1) by lia. lia. }
  specialize (G (Z.to_nat (y2 - y1))). rewrite Z2Nat.id in G by lia.
  replace (y1 + (y2 - y1)) with y2 in G by lia. apply G. lia.
Qed.

(** One extra cent of income raises the amended credit by at most 32,959
    cent-thousandths, less than the 35,75% of the levy (b + c is the steepest
    stretch, since a is at its maximum before b starts). *)
Lemma ak_nieuw_stap : forall y, 0 <= y -> ak_nieuw (y + 1) <= ak_nieuw y + 35750.
Proof. intros y Hy; unfold_nieuw; lia. Qed.

Lemma net_nieuw_stap_tot_b1 : forall y, 0 <= y < b1 -> net_nieuw y <= net_nieuw (y + 1).
Proof.
  intros y Hy.
  assert (L1 : levy y = r_comb * y)
    by (apply levy_r1; unfold b1, euro in *; lia).
  assert (L2 : levy (y + 1) = r_comb * (y + 1))
    by (apply levy_r1; unfold b1, euro in *; lia).
  pose proof (ak_nieuw_stap y ltac:(lia)).
  pose proof (ahk_antitone y (y + 1) ltac:(lia)).
  unfold net_nieuw, applied_nieuw, kort_nieuw.
  unfold r_comb, r_ib1, r_prem, r_aow, r_anw, r_wlz in *. lia.
Qed.

Theorem net_nieuw_monotoon_tot_b1 : forall y1 y2,
  0 <= y1 -> y1 <= y2 -> y2 <= b1 -> net_nieuw y1 <= net_nieuw y2.
Proof.
  intros y1 y2 H1 H2 H3.
  apply (monotoon_uit_stappen net_nieuw 0 b1 net_nieuw_stap_tot_b1); assumption.
Qed.

(** ** The same fix for every year: with the printed figures of each year
    2014-2026 ([ArbeidskortingVenster.jaren_8_11]) the rounded-up percentage
    reaches the maximum at or before the threshold, so no year has a gap. *)
Definition jaren_nieuw_met_venster : list Z :=
  map fst (filter (fun '(_, (p, (mx, thr))) => heeft_venster p mx thr)
                  (map (fun '(j, (_, mx, thr)) =>
                          (j, (opgerond_naar_boven (mx * 100 * S) (thr * 100), (mx, thr))))
                       jaren_8_11)).

Theorem geen_venster_in_enig_jaar_2014_2026 : jaren_nieuw_met_venster = [].
Proof. vm_compute. reflexivity. Qed.

(** And for any figures, not only those: *)
Theorem geen_venster_algemeen : forall mx thr,
  0 < thr -> mx * S <= opgerond_naar_boven (mx * S) thr * thr.
Proof. intros; apply opgerond_naar_boven_bereikt; assumption. Qed.
