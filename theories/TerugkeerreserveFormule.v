(** * Cycle 28 (2027-01-02), RED: art. 3.54a lid 3 Wet IB 2001 writes the
      factor of the terugkeerreserve as (100-L/100), which for L = 19 is
      99,81 instead of the share after corporate tax, 0,81.

    Statute (official consolidated XML, sources/BWBR0011353_2027-01-01_0.xml;
    history in sources/IB2001_art3.54a_lid3_terugkeerreserve_2002-2027.txt):

      art. 3.54a lid 2:
        "De terugkeerreserve wordt gesteld op de helft van het
         vervreemdingsvoordeel dat op grond van artikel 4.24a of artikel
         4.42a voor de heffing buiten aanmerking blijft, na het
         vervreemdingsvoordeel eerst te hebben verminderd met het bedrag
         bedoeld in het derde lid. [...]"
      art. 3.54a lid 3:
        "Het bedrag waarmee het vervreemdingsvoordeel wordt verminderd wordt
         gesteld op (100-L/100) deel van de winst [...] Daarbij staat L voor
         het percentage van het laagste tarief, bedoeld in artikel 22 van de
         Wet op de vennootschapsbelasting 1969 [...]"

    The formula is read with the ordinary precedence: division before
    subtraction.  Kamerstukken II 2018/19, 35 028, nr. 3 explains the former
    80% as 100% minus the lowest corporate tax rate; that description is
    encoded separately as a comparison, not as the written current text.
    Amounts are exact rationals in euros.  The factual notions (whether lid 1
    applies, the transfer gain, the attributable profit and the part with a
    reduction for double taxation) are explicit inputs. *)

From Stdlib Require Import QArith Qminmax ZArith Lia Lqa.
Local Open Scope Q_scope.

Record tk_geval := TK_geval {
  (** Lid 1: the taxpayer continues the enterprise on dissolution of the
      company with application of art. 14c Wet Vpb 1969. *)
  tk_terugkeer : bool;
  (** Lid 2: the vervreemdingsvoordeel, without art. 4.24a (lid 2, fourth
      sentence), left out of taxation under art. 4.24a or 4.42a. *)
  tk_voordeel : Q;
  (** Lid 3, first sentence: profit left out of corporate tax under art. 14c
      leden 1 and 2 Wet Vpb 1969, attributable to the taxpayer's share. *)
  tk_winst : Q;
  (** Lid 3, third sentence: part of that profit for which a reduction to
      avoid international double taxation would apply without art. 14c. *)
  tk_buitenland : Q;
  (** Lid 3, second sentence: L, the percentage of the lowest rate of
      art. 22 Wet Vpb 1969 at the time of continuation. *)
  tk_L : Q
}.

(** Art. 22 Wet Vpb 1969, consolidation 2027-01-01_0: 19%. *)
Definition tk_L_2027 : Q := 19.

(** The profit remaining after the third sentence of lid 3. *)
Definition tk_grondslag (g : tk_geval) : Q := tk_winst g - tk_buitenland g.

(** Art. 3.54a lid 3 as written: (100-L/100). *)
Definition tk_factor_letterlijk (L : Q) : Q := 100 - L / 100.

(** The fraction described by Kamerstukken 35 028, nr. 3: 100% minus the
    lowest corporate tax rate, expressed as a fraction.  Not the written
    current text. *)
Definition tk_factor_toelichting (L : Q) : Q := (100 - L) / 100.

(** Art. 3.54a lid 3 of consolidation 2018-01-01_0: 80%. *)
Definition tk_factor_2018 (L : Q) : Q := 80 / 100.

(** Art. 3.54a lid 3 with the factor as an argument. *)
Definition tk_lid3_met (factor : Q -> Q) (g : tk_geval) : Q :=
  factor (tk_L g) * tk_grondslag g.

(** Art. 3.54a leden 1 and 2 with the factor of lid 3 as an argument.
    None outside lid 1.  A positive value is a positive reserve; a negative
    value is a negative reserve of the opposite magnitude, which reduces
    profit on cessation. *)
Definition tk_reserve_met (factor : Q -> Q) (g : tk_geval) : option Q :=
  if tk_terugkeer g
  then Some ((tk_voordeel g - tk_lid3_met factor g) / 2)
  else None.

Definition tk_lid3 := tk_lid3_met tk_factor_letterlijk.
Definition tk_reserve := tk_reserve_met tk_factor_letterlijk.
Definition tk_reserve_toelichting := tk_reserve_met tk_factor_toelichting.
Definition tk_reserve_2018 := tk_reserve_met tk_factor_2018.

(** QEX.  In 2027 Marieke is the sole shareholder of a Dutch BV.  The BV is
    dissolved and she continues its enterprise under art. 14c Wet Vpb 1969;
    on her request her transfer gain is left out under art. 4.42a lid 1.
    Her transfer gain is € 120.000, the profit disregarded under art. 14c is
    € 100.000, and no part of it qualifies for a reduction for double
    taxation. *)
Definition tk_marieke : tk_geval :=
  TK_geval true 120000 100000 0 tk_L_2027.

(** Equality of optional reserves up to equality of rational values. *)
Definition tk_zelfde (x y : option Q) : Prop :=
  match x, y with
  | None, None => True
  | Some a, Some b => a == b
  | _, _ => False
  end.

(** If two factors give the same reduction, they give the same reserve. *)
Lemma tk_reserve_met_zelfde : forall f1 f2 g,
  tk_lid3_met f1 g == tk_lid3_met f2 g ->
  tk_zelfde (tk_reserve_met f1 g) (tk_reserve_met f2 g).
Proof.
  intros f1 f2 g H. unfold tk_reserve_met.
  destruct (tk_terugkeer g); simpl; [|exact I].
  rewrite H. reflexivity.
Qed.

(** A zero profit base gives a zero reduction for every factor. *)
Lemma tk_lid3_met_nul : forall f g,
  tk_grondslag g == 0 -> tk_lid3_met f g == 0.
Proof.
  intros f g H. unfold tk_lid3_met. rewrite H. ring.
Qed.

Theorem tk_qex :
  tk_factor_letterlijk tk_L_2027 == 9981 / 100 /\
  tk_lid3 tk_marieke == 9981000 /\
  tk_zelfde (tk_reserve tk_marieke) (Some (-4930500)) /\
  tk_zelfde (tk_reserve_toelichting tk_marieke) (Some 19500) /\
  tk_zelfde (tk_reserve_2018 tk_marieke) (Some 20000).
Proof. vm_compute. repeat split; reflexivity. Qed.

(** The written factor and the fraction described in the explanatory
    memorandum differ for every L. *)
Theorem tk_factoren_verschil : forall L,
  tk_factor_letterlijk L - tk_factor_toelichting L == 99.
Proof.
  intros L. unfold tk_factor_letterlijk, tk_factor_toelichting. field.
Qed.

Lemma tk_honderdste : forall x : Q, x / 100 == x * (1 / 100).
Proof. intros x. field. Qed.

(** For every non-negative profit base and every L up to 100, the written
    factor of lid 3 is at least 99.  Hence a positive profit base gives a
    reduction far larger than that profit. *)
Theorem tk_letterlijk_minstens_99 : forall L,
  L <= 100 -> 99 <= tk_factor_letterlijk L.
Proof.
  intros L H. unfold tk_factor_letterlijk.
  rewrite tk_honderdste.
  assert (M : L * (1 / 100) <= 100 * (1 / 100)).
  { apply Qmult_le_compat_r; [exact H | vm_compute; discriminate]. }
  assert (E : 100 * (1 / 100) == 1) by (vm_compute; reflexivity).
  unfold Qminus. lra.
Qed.
