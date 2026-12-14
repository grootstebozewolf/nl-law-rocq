(** * Beslis: boolean equality from a decidable equality.

    Several slices turned [persoon_eq_dec] into a [bool] with
    [if persoon_eq_dec x y then true else false] and then re-proved the
    same two facts each time.  This module gives the definition and the
    facts once.  Pure tooling: no legal content. *)

Section Beslis.
Context {A : Type}.
Context (dec : forall x y : A, {x = y} + {x <> y}).

Definition eqb_van (x y : A) : bool := if dec x y then true else false.

Lemma eqb_van_refl : forall x, eqb_van x x = true.
Proof. intros x. unfold eqb_van. destruct (dec x x); congruence. Qed.

Lemma eqb_van_neq : forall x y, x <> y -> eqb_van x y = false.
Proof. intros x y H. unfold eqb_van. destruct (dec x y); congruence. Qed.

Lemma eqb_van_true : forall x y, eqb_van x y = true <-> x = y.
Proof. intros x y. unfold eqb_van. destruct (dec x y); split; congruence. Qed.

End Beslis.
