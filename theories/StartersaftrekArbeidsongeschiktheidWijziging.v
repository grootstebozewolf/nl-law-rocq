(** * Cycle 13 (2026-12-18), GREEN: art. 3.78a lid 1 Wet IB 2001, the
      startersaftrek bij arbeidsongeschiktheid only where it was applied at
      most twice in the five preceding calendar years.

    Proposed rule (suggested wetswijziging in
    docs/cycles/2026-12-18-startersaftrek-arbeidsongeschiktheid.md):
      in the first sentence of lid 1, the age clause is followed by
      "en bij wie in de vijf voorafgaande kalenderjaren niet meer dan
      tweemaal deze aftrek is toegepast."
    Lid 4 is not touched.  "Niet meer dan tweemaal" is a count of at most
    two, which is exactly the three onderdelen of lid 4 (0, 1 and 2).
    Where that holds, or where lid 1 already failed, the amount is the
    amount the current text gives.  Where lid 1 holds and the deduction
    was applied three times or more, the current text gives no amount and
    the amended rule gives zero.

    The open-textured inputs stay the fields of [Starter].  NOT claimed:
    that practice already refuses the fourth year, or how the credits are
    set off against the tax. *)

From Stdlib Require Import ZArith PeanoNat Bool Lia.
From NLLaw Require Import Params2026 StartersaftrekArbeidsongeschiktheid.
Local Open Scope Z_scope.

(** At most two prior years: the cap art. 3.76 lid 3 already uses. *)
Definition sa_cap_twee (k : nat) : bool := Nat.leb k 2%nat.

Lemma sa_cap_twee_le : forall k, sa_cap_twee k = true <-> (k <= 2)%nat.
Proof. intros k. unfold sa_cap_twee. apply Nat.leb_le. Qed.

(** Lid 1, amended: the current conditions, and at most two prior years.
    An instance of [sa_lid1_met]. *)
Definition sa_lid1_nieuw (s : Starter) : bool :=
  sa_lid1_met sa_cap_twee s.

Lemma sa_lid1_nieuw_met : forall s, sa_lid1_nieuw s = sa_lid1_met sa_cap_twee s.
Proof. intros s. reflexivity. Qed.

(** The deduction under the amended lid 1.  Lid 4 is unchanged.  Where the
    amended lid 1 does not hold, the deduction is zero, a definite amount.
    An instance of [sa_aftrek_met]. *)
Definition sa_aftrek_nieuw (s : Starter) : option Z :=
  sa_aftrek_met sa_cap_twee s.

Lemma sa_aftrek_nieuw_met : forall s, sa_aftrek_nieuw s = sa_aftrek_met sa_cap_twee s.
Proof. intros s. reflexivity. Qed.

(** Any cap that fires only for 0, 1 or 2 prior years makes the deduction
    total: lid 4 then has an amount whenever the capped lid 1 holds. *)
Lemma sa_aftrek_met_totaal : forall cap s,
  (forall k, cap k = true -> (k <= 2)%nat) ->
  exists n, sa_aftrek_met cap s = Some n.
Proof.
  intros cap s Hcap. unfold sa_aftrek_met, sa_lid1_met.
  destruct (sa_lid1 s); simpl.
  - destruct (cap (sa_toegepast s)) eqn:Hc.
    + simpl. apply sa_lid4_bepaald_tot_twee. apply Hcap. exact Hc.
    + exists 0. reflexivity.
  - exists 0. reflexivity.
Qed.

(** Where the count is already one lid 4 prices, or lid 1 already fails,
    a cap that accepts every such count agrees with the current deduction. *)
Lemma sa_aftrek_met_gelijk : forall cap s,
  (forall k, (k <= 2)%nat -> cap k = true) ->
  ((sa_toegepast s <= 2)%nat \/ sa_lid1 s = false) ->
  sa_aftrek_met cap s = sa_aftrek s.
Proof.
  intros cap s Hcap [Hle | H1].
  - unfold sa_aftrek_met, sa_aftrek, sa_lid1_met.
    rewrite (Hcap _ Hle). rewrite andb_true_r. reflexivity.
  - unfold sa_aftrek_met, sa_aftrek, sa_lid1_met.
    rewrite H1. rewrite andb_false_l. reflexivity.
Qed.

(** ** The QEX is resolved: lid 1 no longer holds, the deduction is € 0,
    and the ondernemersaftrek and the MKB-winstvrijstelling are defined.
    With no other ondernemersaftrek, the MKB-winstvrijstelling on € 20.000
    is 12,7%, € 2.540 (127/1000 of the cent amount; the division is exact). *)

Theorem sa_nieuw_qex_lid1 : sa_lid1_nieuw sanne = false.
Proof. vm_compute. reflexivity. Qed.

Theorem sa_nieuw_qex_nul : sa_aftrek_nieuw sanne = Some 0.
Proof. vm_compute. reflexivity. Qed.

Theorem sa_nieuw_qex_oa : sa_oa 0 (sa_aftrek_nieuw sanne) = Some 0.
Proof. vm_compute. reflexivity. Qed.

Theorem sa_nieuw_qex_mkb :
  sa_mkb (sa_winst sanne) (sa_oa 0 (sa_aftrek_nieuw sanne)) = Some (euro 2540).
Proof. vm_compute. reflexivity. Qed.

(** ** Totality.  Whenever the amended lid 1 holds, lid 4 has an amount.
    The amended deduction itself always has an amount, and therefore so do
    the ondernemersaftrek and the MKB-winstvrijstelling. *)

Theorem sa_nieuw_lid4_bepaald : forall s,
  sa_lid1_nieuw s = true ->
  exists n, sa_bedrag (sa_toegepast s) (sa_winst s) = Some n.
Proof.
  intros s H. unfold sa_lid1_nieuw, sa_lid1_met in H.
  destruct (sa_lid1 s); simpl in H; try discriminate.
  apply (proj2 (sa_bedrag_some_iff _ _)).
  apply (proj1 (sa_cap_twee_le _)). exact H.
Qed.

Theorem sa_nieuw_totaal : forall s, exists n, sa_aftrek_nieuw s = Some n.
Proof.
  intros s. rewrite sa_aftrek_nieuw_met. apply sa_aftrek_met_totaal.
  intros k Hk. apply (proj1 (sa_cap_twee_le k)). exact Hk.
Qed.

Theorem sa_nieuw_oa_totaal : forall s overig,
  exists n, sa_oa overig (sa_aftrek_nieuw s) = Some n.
Proof.
  intros s overig. destruct (sa_nieuw_totaal s) as [a Ha].
  exists (overig + a). unfold sa_oa. rewrite Ha. reflexivity.
Qed.

Theorem sa_nieuw_mkb_totaal : forall s overig,
  exists n, sa_mkb (sa_winst s) (sa_oa overig (sa_aftrek_nieuw s)) = Some n.
Proof.
  intros s overig. destruct (sa_nieuw_oa_totaal s overig) as [a Ha].
  exists (127 * (sa_winst s - a) / 1000). unfold sa_mkb. rewrite Ha. reflexivity.
Qed.

(** ** Agreement.  At most two prior years, or lid 1 already failing: the
    amended deduction is the current one.  They differ only in the gap. *)

Theorem sa_nieuw_gelijk_tot_twee : forall s,
  (sa_toegepast s <= 2)%nat -> sa_aftrek_nieuw s = sa_aftrek s.
Proof.
  intros s H. rewrite sa_aftrek_nieuw_met. apply sa_aftrek_met_gelijk.
  - intros k Hk. apply (proj2 (sa_cap_twee_le k)). exact Hk.
  - left. exact H.
Qed.

Theorem sa_nieuw_gelijk_zonder_lid1 : forall s,
  sa_lid1 s = false -> sa_aftrek_nieuw s = sa_aftrek s.
Proof.
  intros s H. rewrite sa_aftrek_nieuw_met. apply sa_aftrek_met_gelijk.
  - intros k Hk. apply (proj2 (sa_cap_twee_le k)). exact Hk.
  - right. exact H.
Qed.

Theorem sa_nieuw_verschil_alleen_gat : forall s,
  sa_aftrek_nieuw s <> sa_aftrek s ->
  sa_lid1 s = true /\ (3 <= sa_toegepast s)%nat.
Proof.
  intros s H. destruct (sa_lid1 s) eqn:H1.
  - destruct (sa_toegepast s) as [| [| [| k]]] eqn:Ek.
    + exfalso. apply H. apply sa_nieuw_gelijk_tot_twee. lia.
    + exfalso. apply H. apply sa_nieuw_gelijk_tot_twee. lia.
    + exfalso. apply H. apply sa_nieuw_gelijk_tot_twee. lia.
    + split; [reflexivity |]. lia.
  - exfalso. apply H. apply sa_nieuw_gelijk_zonder_lid1. exact H1.
Qed.
