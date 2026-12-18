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

(** Lid 1, amended: the current conditions, and at most two prior years. *)
Definition sa_lid1_nieuw (s : Starter) : bool :=
  sa_lid1 s && Nat.leb (sa_toegepast s) 2%nat.

(** The deduction under the amended lid 1.  Lid 4 is unchanged.  Where the
    amended lid 1 does not hold, the deduction is zero, a definite amount. *)
Definition sa_aftrek_nieuw (s : Starter) : option Z :=
  if sa_lid1_nieuw s then sa_bedrag (sa_toegepast s) (sa_winst s) else Some 0.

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
  intros s H. unfold sa_lid1_nieuw in H.
  destruct (sa_lid1 s); simpl in H; try discriminate.
  apply Nat.leb_le in H. apply sa_lid4_bepaald_tot_twee. exact H.
Qed.

Theorem sa_nieuw_totaal : forall s, exists n, sa_aftrek_nieuw s = Some n.
Proof.
  intros s. unfold sa_aftrek_nieuw, sa_lid1_nieuw.
  destruct (sa_lid1 s) eqn:H1; simpl.
  - destruct (Nat.leb (sa_toegepast s) 2%nat) eqn:Hb.
    + apply Nat.leb_le in Hb.
      destruct (sa_lid4_bepaald_tot_twee (sa_toegepast s) (sa_winst s) Hb) as [n Hn].
      exists n. rewrite Hn. reflexivity.
    + exists 0. reflexivity.
  - exists 0. reflexivity.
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
  intros s H. unfold sa_aftrek_nieuw, sa_aftrek, sa_lid1_nieuw.
  assert (Hb : Nat.leb (sa_toegepast s) 2%nat = true) by (apply Nat.leb_le; exact H).
  rewrite Hb. rewrite andb_true_r. reflexivity.
Qed.

Theorem sa_nieuw_gelijk_zonder_lid1 : forall s,
  sa_lid1 s = false -> sa_aftrek_nieuw s = sa_aftrek s.
Proof.
  intros s H. unfold sa_aftrek_nieuw, sa_aftrek, sa_lid1_nieuw.
  rewrite H. rewrite andb_false_l. reflexivity.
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
