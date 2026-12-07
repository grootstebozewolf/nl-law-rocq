(** * Termijnen: calendar dates and the one-year term of Boek 3.

    "binnen het jaar na het verlies" appears in art. 3:103, 3:105 lid 2 and
    3:125 lid 1.  The date type and the term were defined in
    [BezitGevolgen] for 3:125; they live here so the prescription slice can
    use them without importing the possession consequences.
    [BezitGevolgen] re-exports this module, so nothing changes for its
    users.  Moved verbatim; [datum_ltb] moved from [Verjaring105]. *)

From Stdlib Require Import Bool ZArith Lia.
Open Scope Z_scope.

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

(** Strictly before: "vóór dat tijdstip" (3:105 lid 2). *)
Definition datum_ltb (d1 d2 : Datum) : bool := negb (datum_leb d2 d1).

(** ** Terms of Boek 5 (added for the eigendom slice)

    Boek 5 counts terms of one year (5:6 lid 1 and 3), three months
    (5:6 lid 2), one month (5:10 lid 1, 5:11) and two weeks (5:8 lid 3).

    INTERPRETIVE CHOICE, the same as for [binnen_het_jaar]: a term of a
    year or of months that starts on date d ends at the end of the
    corresponding calendar date ([jaar_na], [maanden_na]); something
    happens "within" the term if it happens on or before that date, and
    the term "has expired" from the next day on ([verstreken]).  When the
    corresponding date does not exist (29 February, 31 April), the
    lexicographic order makes the term end on the last day of that month.
    Weeks are counted in days, with [dagnummer]. *)

Definition jaar_na (d : Datum) : Datum := mkDatum (jaar d + 1) (maand d) (dag d).

(** k months after d: same day, k months later (month arithmetic mod 12). *)
Definition maanden_na (k : Z) (d : Datum) : Datum :=
  let t := maand d - 1 + k in
  mkDatum (jaar d + t / 12) (t mod 12 + 1) (dag d).

(** The term ending on [einde] has expired on [t]: t is strictly later. *)
Definition verstreken (einde t : Datum) : bool := datum_ltb einde t.

(** [binnen_het_jaar] is "on or after the start and not yet expired". *)
Lemma binnen_het_jaar_verstreken : forall d t,
  binnen_het_jaar d t = datum_leb d t && negb (verstreken (jaar_na d) t).
Proof. intros d t. unfold binnen_het_jaar, verstreken, datum_ltb. rewrite negb_involutive. reflexivity. Qed.

(** Day number of a (valid) Gregorian date, 1970-01-01 = 0
    (H. Hinnant's days_from_civil).  For invalid dates it is meaningless. *)
Definition dagnummer (d : Datum) : Z :=
  let y := if maand d <=? 2 then jaar d - 1 else jaar d in
  let era := y / 400 in
  let yoe := y - era * 400 in
  let mp := (maand d + 9) mod 12 in
  let doy := (153 * mp + 2) / 5 + dag d - 1 in
  let doe := yoe * 365 + yoe / 4 - yoe / 100 + doy in
  era * 146097 + doe - 719468.

(** At least [n] days after [d]. *)
Definition dagen_verlopen (n : Z) (d t : Datum) : bool := dagnummer d + n <=? dagnummer t.

(** ** Order lemmas *)

Lemma datum_leb_spec : forall a b, datum_leb a b = true <->
  (jaar a < jaar b \/ (jaar a = jaar b /\ (maand a < maand b \/ (maand a = maand b /\ dag a <= dag b)))).
Proof.
  intros [y1 m1 d1] [y2 m2 d2]. unfold datum_leb. simpl.
  rewrite orb_true_iff, andb_true_iff, orb_true_iff, andb_true_iff,
    Z.ltb_lt, Z.eqb_eq, Z.ltb_lt, Z.eqb_eq, Z.leb_le. tauto.
Qed.

Lemma datum_leb_refl : forall d, datum_leb d d = true.
Proof. intros d. apply datum_leb_spec. lia. Qed.

Lemma datum_leb_trans : forall a b c,
  datum_leb a b = true -> datum_leb b c = true -> datum_leb a c = true.
Proof. intros a b c H1 H2. apply datum_leb_spec in H1, H2. apply datum_leb_spec. lia. Qed.

Lemma datum_leb_totaal : forall a b, datum_leb a b = false -> datum_leb b a = true.
Proof.
  intros a b H. apply datum_leb_spec.
  destruct (Z.lt_trichotomy (jaar a) (jaar b)) as [Hy|[Hy|Hy]];
  [|destruct (Z.lt_trichotomy (maand a) (maand b)) as [Hm|[Hm|Hm]]|]; try lia;
  [| |destruct (Z.le_gt_cases (dag b) (dag a)); [lia|]];
  exfalso; rewrite <- (Bool.not_true_iff_false) in H; apply H, datum_leb_spec; lia.
Qed.

(** Once a term has expired, it stays expired. *)
Lemma verstreken_monotoon : forall e t t',
  verstreken e t = true -> datum_leb t t' = true -> verstreken e t' = true.
Proof.
  unfold verstreken, datum_ltb. intros e t t' H Htt'.
  apply negb_true_iff in H. apply negb_true_iff.
  destruct (datum_leb t' e) eqn:E; [|reflexivity].
  rewrite (datum_leb_trans t t' e Htt' E) in H. discriminate.
Qed.

(** A date is either within (on or before the end) or after expiry, never both. *)
Lemma verstreken_iff : forall e t, verstreken e t = negb (datum_leb t e).
Proof. reflexivity. Qed.

Example jaar_na_29_februari :
  verstreken (jaar_na (mkDatum 2028 2 29)) (mkDatum 2029 2 28) = false
  /\ verstreken (jaar_na (mkDatum 2028 2 29)) (mkDatum 2029 3 1) = true.
Proof. split; reflexivity. Qed.

Example maanden_na_31_januari :
  maanden_na 1 (mkDatum 2026 1 31) = mkDatum 2026 2 31
  /\ verstreken (maanden_na 1 (mkDatum 2026 1 31)) (mkDatum 2026 2 28) = false
  /\ verstreken (maanden_na 1 (mkDatum 2026 1 31)) (mkDatum 2026 3 1) = true
  /\ maanden_na 3 (mkDatum 2026 11 15) = mkDatum 2027 2 15.
Proof. repeat split; reflexivity. Qed.

Example dagnummer_ijkpunten :
  dagnummer (mkDatum 1970 1 1) = 0
  /\ dagnummer (mkDatum 2000 3 1) - dagnummer (mkDatum 2000 2 28) = 2
  /\ dagnummer (mkDatum 2100 3 1) - dagnummer (mkDatum 2100 2 28) = 1
  /\ dagnummer (mkDatum 2027 1 1) - dagnummer (mkDatum 2026 12 18) = 14.
Proof. repeat split; reflexivity. Qed.
