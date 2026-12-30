(** * Cycle 25 (2026-12-30), GREEN: proposed art. 3.87 lid 5 onderdeel b
      Wet IB 2001 starts from the amount at 90 kilometer.

    Proposed wetswijziging (linted against the official BWB XML, see the
    cycle write-up):

      In artikel 3.87, vijfde lid, onderdeel b, van de Wet inkomstenbelasting
      2001 wordt
      "€ 0,29 per kilometer van die reisafstand vermenigvuldigd met het aantal
      dagen waarop wordt gereisd, maar niet meer dan € 2.649 per jaar."
      vervangen door
      "het bedrag dat ingevolge onderdeel a geldt bij een reisafstand van
      90 kilometer, opgeteld bij het product van € 0,29, het aantal kilometers
      waarmee de reisafstand 90 kilometer overschrijdt en het aantal dagen in
      het kalenderjaar waarop wordt gereisd, maar in totaal niet meer dan
      € 2.649 per jaar." *)

From Stdlib Require Import ZArith Lia.
From NLLaw Require Import ReisaftrekGrens.
Local Open Scope Z_scope.

Definition rg_reisaftrek_nieuw (w : rg_week) (km dagen : Z) : Z :=
  match w with
  | RG_vier_of_meer => rg_tabel km
  | _ =>
      if km <=? 90 then rg_aandeel w (rg_tabel km)
      else Z.min (rg_aandeel w (rg_tabel 90) + 29 * (km - 90) * dagen) 264900
  end.

(** ** QEX cases. *)
Theorem rg_nieuw_qex_eva :
  rg_reisaftrek_nieuw RG_drie 90 rg_eva_dagen = 198675 /\
  rg_reisaftrek_nieuw RG_drie 91 rg_eva_dagen = 202677 /\
  rg_reisaftrek_nieuw RG_drie 91 rg_eva_dagen -
  rg_reisaftrek_nieuw RG_drie 90 rg_eva_dagen = 4002 /\
  rg_reisaftrek_nieuw RG_drie 91 rg_eva_dagen <
  rg_reisaftrek_nieuw RG_vier_of_meer 91 230.
Proof. vm_compute. repeat split; try reflexivity; lia. Qed.

Theorem rg_nieuw_qex_noor :
  rg_reisaftrek_nieuw RG_een 90 20 = 66225 /\
  rg_reisaftrek_nieuw RG_een 91 20 = 66805.
Proof. vm_compute. split; reflexivity. Qed.

(** ** Existing behaviour is kept. *)
Theorem rg_nieuw_gelijk_tot_90 : forall w km dagen,
  km <= 90 -> rg_reisaftrek_nieuw w km dagen = rg_reisaftrek w km dagen.
Proof.
  intros w km dagen H. destruct w; try reflexivity;
  unfold rg_reisaftrek_nieuw, rg_reisaftrek;
  apply Z.leb_le in H; rewrite H; reflexivity.
Qed.

Theorem rg_nieuw_gelijk_vier_dagen : forall km dagen,
  rg_reisaftrek_nieuw RG_vier_of_meer km dagen =
  rg_reisaftrek RG_vier_of_meer km dagen.
Proof. reflexivity. Qed.

(** ** For one to three days a week the proposed rule is a single capped
       formula from 90 kilometer onwards. *)
Lemma rg_nieuw_formule : forall w km dagen,
  w <> RG_vier_of_meer -> 90 <= km ->
  rg_reisaftrek_nieuw w km dagen =
  Z.min (rg_aandeel w (rg_tabel 90) + 29 * (km - 90) * dagen) 264900.
Proof.
  intros w km dagen Hw Hk.
  destruct w; try contradiction;
  unfold rg_reisaftrek_nieuw;
  destruct (km <=? 90) eqn:E.
  all: try apply Z.leb_le in E.
  all: try reflexivity.
  all: replace km with 90 by lia; vm_compute; reflexivity.
Qed.

(** ** From 90 kilometer onwards the deduction does not fall when the
       distance grows. *)
Theorem rg_nieuw_daalt_niet_vanaf_90 : forall w i j dagen,
  w <> RG_vier_of_meer -> 90 <= i -> i <= j -> 0 <= dagen ->
  rg_reisaftrek_nieuw w i dagen <= rg_reisaftrek_nieuw w j dagen.
Proof.
  intros w i j dagen Hw Hi Hij Hd.
  rewrite !rg_nieuw_formule by (assumption || lia).
  assert (P : 29 * (i - 90) * dagen <= 29 * (j - 90) * dagen).
  { apply Z.mul_le_mono_nonneg_r; lia. }
  lia.
Qed.

(** The step from 90 to 91 kilometer is at most € 0,29 per travel day. *)
Theorem rg_nieuw_stap_90 : forall w dagen,
  w <> RG_vier_of_meer -> 0 <= dagen ->
  0 <= rg_reisaftrek_nieuw w 91 dagen - rg_reisaftrek_nieuw w 90 dagen
  <= 29 * dagen.
Proof.
  intros w dagen Hw Hd.
  rewrite !rg_nieuw_formule by (assumption || lia).
  destruct w; try contradiction;
  change (rg_aandeel RG_een (rg_tabel 90)) with 66225;
  change (rg_aandeel RG_twee (rg_tabel 90)) with 132450;
  change (rg_aandeel RG_drie (rg_tabel 90)) with 198675;
  lia.
Qed.

Theorem rg_nieuw_binnen_maximum : forall w km dagen,
  w <> RG_vier_of_meer -> 90 < km -> 0 <= dagen ->
  rg_reisaftrek w 90 dagen <= rg_reisaftrek_nieuw w km dagen <= 264900.
Proof.
  intros w km dagen Hw Hk Hd.
  assert (Hs := rg_nieuw_daalt_niet_vanaf_90 w 90 km dagen Hw ltac:(lia) ltac:(lia) Hd).
  rewrite (rg_nieuw_gelijk_tot_90 w 90 dagen ltac:(lia)) in Hs.
  split; [exact Hs|].
  rewrite rg_nieuw_formule by (assumption || lia).
  lia.
Qed.
