(** * Cycle 14 (2026-12-19), GREEN: art. 10.1 lid 1 Wet IB 2001 cites
      "6.17, derde lid" again, so the inflation indexation reaches the
      three thresholds of the extra-gezinshulp table.

    Proposed rule (suggested wetswijziging in
    docs/cycles/2026-12-19-inflatiecorrectie-6-17-lid4.md):
      In artikel 10.1, eerste lid, van de Wet inkomstenbelasting 2001
      wordt «6.17, vierde lid» vervangen door «6.17, derde lid».

    Lid 3 is the lid that mentions the three amounts.  Lid 4, lid 6
    (€ 0,23) and lid 7 (€ 925) stay outside the citation, as they were
    when the sentence still said "derde lid" (2009 to 2024).  The other
    citations of art. 10.1 lid 1 are not touched.

    The QEX of the Red file is resolved on the 2026 table: the deduction
    is € 1.000.  NOT claimed: that the minister already replaced the
    table for 2026 (Stcrt. 2025, 40487 did, while recording the
    reference as an error), or that Stb. 2026, 376, which prints the
    same replacement and is not yet in force on 2026-12-19, has entered
    into force. *)

From Stdlib Require Import ZArith List Bool Lia PeanoNat String.
Import ListNotations.
From NLLaw Require Import Params2026 InflatiecorrectieGezinshulp.
Local Open Scope Z_scope.

(** Art. 10.1 lid 1, amended: the citation of art. 6.17 is lid 3. *)
Definition ig_101_lid_van_617_nieuw : nat := 3%nat.

(** The amounts the amended art. 10.1 lid 1 replaces in art. 6.17.
    An instance of [ig_101_bedragen_met]. *)
Definition ig_101_bedragen_nieuw (leden : list IgLid) : list Z :=
  ig_101_bedragen_met ig_101_lid_van_617_nieuw leden.

Lemma ig_101_bedragen_nieuw_met : forall leden,
  ig_101_bedragen_nieuw leden
  = ig_101_bedragen_met ig_101_lid_van_617_nieuw leden.
Proof. intros leden. reflexivity. Qed.

(** The other citations stay the printed list of the Red file. *)
Definition ig_101_overige_nieuw : list string := ig_101_overige.

(** Indexation under the amended citation: the function is applied to
    the amounts of lid 3. *)
Definition ig_indexeer_nieuw (f : Z -> Z) (leden : list IgLid) : list Z :=
  ig_indexeer f (ig_101_bedragen_nieuw leden).

(** The 2026 table is the table of lid 3 after that replacement. *)
Definition ig_aftrek_nieuw (g : IgGeval) : Z :=
  ig_aftrek ig_tabel_2026 g.

(** ** The amended citation is lid 3, and it reaches three amounts. *)

Theorem ig_nieuw_verwijst_lid3 : ig_101_lid_van_617_nieuw = 3%nat.
Proof. reflexivity. Qed.

Theorem ig_nieuw_lid3_drie :
  ig_101_bedragen_nieuw ig_617_2026 = [euro 39701; euro 59549; euro 79387].
Proof. rewrite ig_101_bedragen_nieuw_met. apply ig_lid3_drie_drempels. Qed.

Theorem ig_nieuw_niet_vacuous :
  ig_101_bedragen_nieuw ig_617_2026 <> [].
Proof. discriminate. Qed.

(** A replacement that changes an amount of lid 3 changes the list:
    the mandate is no longer vacuous.  Doubling is one such function. *)
Theorem ig_nieuw_index_wijzigt :
  ig_indexeer_nieuw (fun x => 2 * x) ig_617_2026
  <> ig_101_bedragen_nieuw ig_617_2026.
Proof. vm_compute. discriminate. Qed.

(** ** The QEX is resolved: on the 2026 table the deduction is € 1.000. *)

Theorem ig_nieuw_qex : ig_aftrek_nieuw ig_qex = euro 1000.
Proof. vm_compute. reflexivity. Qed.

Theorem ig_nieuw_qex_drempel :
  ig_drempel ig_tabel_2026 (ig_vi ig_qex) = 0.
Proof. apply ig_drempel_tot_d1. vm_compute. discriminate. Qed.

(** ** Other leden of art. 6.17 are not the cited lid, so their amounts
    are not replaced by the amended art. 10.1 lid 1. *)

Theorem ig_nieuw_lid4_onaangetast :
  ig_101_lid_van_617_nieuw <> 4%nat /\
  ig_bedragen_van ig_617_2026 4%nat = [].
Proof. split; [discriminate | reflexivity]. Qed.

Theorem ig_nieuw_lid6_onaangetast :
  ig_101_lid_van_617_nieuw <> 6%nat /\
  ig_bedragen_van ig_617_2026 6%nat = [23].
Proof. split; [discriminate | reflexivity]. Qed.

Theorem ig_nieuw_lid7_onaangetast :
  ig_101_lid_van_617_nieuw <> 7%nat /\
  ig_bedragen_van ig_617_2026 7%nat = [euro 925].
Proof. split; [discriminate | reflexivity]. Qed.

Theorem ig_nieuw_andere_leden : forall n,
  n <> 3%nat ->
  ig_101_lid_van_617_nieuw <> n.
Proof. intros n H. unfold ig_101_lid_van_617_nieuw. apply not_eq_sym. exact H. Qed.

(** Indexing the cited lid leaves the amounts of every other lid as they
    stand: the replacement is local to lid 3. *)
Theorem ig_nieuw_index_lokaal : forall f n,
  n <> 3%nat ->
  ig_bedragen_van ig_617_2026 n = ig_bedragen_van ig_617_2026 n /\
  ig_indexeer_nieuw f ig_617_2026 = ig_indexeer f (ig_bedragen_van ig_617_2026 3%nat).
Proof.
  intros f n Hn. split; [reflexivity |].
  unfold ig_indexeer_nieuw, ig_101_bedragen_nieuw, ig_101_lid_van_617_nieuw.
  reflexivity.
Qed.

(** ** Every other citation of art. 10.1 lid 1 is unchanged. *)

Theorem ig_nieuw_overige_gelijk : ig_101_overige_nieuw = ig_101_overige.
Proof. reflexivity. Qed.

Theorem ig_nieuw_overige_lengte : List.length ig_101_overige_nieuw = 31%nat.
Proof. reflexivity. Qed.
