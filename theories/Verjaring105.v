(** * Cycle 2026-12-07, RED: BW 3:105 lid 2 and 3:125 lid 2 decide each other.

    Statute (BWBR0005291, version 2025-07-01_0, see sources/):

    Art. 3:105 lid 1: "Hij die een goed bezit op het tijdstip waarop de
      verjaring van de rechtsvordering strekkende tot beëindiging van het
      bezit wordt voltooid, verkrijgt dat goed, ook al was zijn bezit niet
      te goeder trouw."
    Art. 3:105 lid 2: "Heeft iemand vóór dat tijdstip het bezit onvrijwillig
      verloren, maar het na dat tijdstip, mits binnen het jaar na het
      bezitsverlies of uit hoofde van een binnen dat jaar ingestelde
      rechtsvordering, terugverkregen, dan wordt hij als de bezitter op het
      in het vorige lid aangegeven tijdstip aangemerkt."
    Art. 3:125 lid 2: "De vordering wordt afgewezen, indien de verweerder
      een beter recht dan de eiser heeft tot het houden van het goed [...],
      tenzij de verweerder met geweld of op heimelijke wijze aan de eiser het
      bezit heeft ontnomen [...]."

    The casus.  The eiser (E) possessed the good; the completion date of the
    rightholder's claim (3:306 with 3:314 lid 2) is [voltooiing].  Before that
    date E lost possession involuntarily to the verweerder (V), who still
    possesses at [voltooiing].  E may sue V under 3:125 within the year.

    The circle.  Who acquires under 3:105 depends (lid 2) on whether E
    "terugverkrijgt uit hoofde van een binnen dat jaar ingestelde
    rechtsvordering", i.e. on whether the 3:125 claim is granted.  Whether
    it is granted depends (3:125 lid 2) on whether V has "een beter recht tot
    het houden", i.e. on whether V acquired the good under 3:105 lid 1.  The
    text gives no order between the two, so we encode the law as a
    CONSISTENCY CONDITION on a candidate outcome (who acquires, is the
    claim granted) and ask how many outcomes satisfy it.

    Abstractions (stated, not hidden):
    - "beter recht tot het houden" between E and V is: V acquired the good
      under 3:105, or V has some other better right ([ander_beter_recht],
      an input).  E has nothing beyond his possession; the original
      rightholder is not a party.
    - "geweld of heimelijk" is an input ([geweld_of_heimelijk]).
    - Recovery outside a lawsuit (V hands the good back) is not modelled;
      the casus is that V keeps it until judgment.
    - The completion date is an input; 3:306/3:314/3:316 are not computed.
    - Only the 3:125 claim of E against V is considered.
    Everything here is a definition or a theorem; no new assumptions. *)

From Stdlib Require Import Bool ZArith.
From NLLaw Require Import BezitGevolgen.

Section Verjaring105.

Context {Persoon : Type}.
Context (persoon_eq_dec : forall x y : Persoon, {x = y} + {x <> y}).

Definition persoon_eqb (x y : Persoon) : bool :=
  if persoon_eq_dec x y then true else false.

(** Strictly before: "vóór dat tijdstip". *)
Definition datum_ltb (d1 d2 : Datum) : bool := negb (datum_leb d2 d1).

Record Casus := mkCasus {
  eiser : Persoon;                 (** E: lost possession involuntarily *)
  verweerder : Persoon;            (** V: possesses at completion *)
  verlies : Datum;                 (** day of the involuntary loss *)
  voltooiing : Datum;              (** completion of the prescription, 3:105 lid 1 *)
  instelling : option Datum;       (** 3:125 claim of E against V, if brought *)
  ander_beter_recht : bool;        (** V has a better right not from 3:105 *)
  geweld_of_heimelijk : bool       (** V took possession by force or secretly *)
}.

(** The casus is meant: two different persons, loss strictly before completion. *)
Definition casus_wf (c : Casus) : Prop :=
  eiser c <> verweerder c /\ datum_ltb (verlies c) (voltooiing c) = true.

(** A candidate outcome: who acquires under 3:105, and the verdict on the
    3:125 claim ([false] also when no claim was brought). *)
Record Uitkomst := mkUitkomst { verkrijger : Persoon; toegewezen : bool }.

(** Claim brought "binnen het jaar na het bezitsverlies" (same reading of the
    term as 3:125 lid 1, [binnen_het_jaar]). *)
Definition tijdig_ingesteld (c : Casus) : bool :=
  match instelling c with
  | Some i => binnen_het_jaar (verlies c) i
  | None => false
  end.

(** 3:105 lid 2, given the verdict: loss before completion and recovery
    "uit hoofde van een binnen dat jaar ingestelde rechtsvordering". *)
Definition lid2_105 (c : Casus) (toegewezen_ : bool) : bool :=
  datum_ltb (verlies c) (voltooiing c) && tijdig_ingesteld c && toegewezen_.

(** 3:105 lid 1 with the fiction of lid 2. *)
Definition verkrijger_105 (c : Casus) (toegewezen_ : bool) : Persoon :=
  if lid2_105 c toegewezen_ then eiser c else verweerder c.

(** 3:125 lid 1 and 2, given who acquired: brought within the year, and not
    dismissed for a better right of V unless force or secrecy. *)
Definition verdict_125 (c : Casus) (verkrijger_ : Persoon) : bool :=
  tijdig_ingesteld c
  && (negb (ander_beter_recht c || persoon_eqb verkrijger_ (verweerder c))
      || geweld_of_heimelijk c).

(** The current text: an outcome is lawful iff it satisfies both articles. *)
Definition consistent_huidig (c : Casus) (u : Uitkomst) : Prop :=
  verkrijger u = verkrijger_105 c (toegewezen u)
  /\ toegewezen u = verdict_125 c (verkrijger u).

End Verjaring105.

Arguments mkCasus {Persoon}.
Arguments mkUitkomst {Persoon}.

(** ** QEX: the found clock *)

(** Tom has possessed Olga's clock, not in good faith, since 10 May 2006.
    Olga's claim to end that possession is completed on 11 May 2026
    (an input: 20 years under 3:306, start under 3:314 lid 2, no stuiting).
    On 1 March 2026 Tom loses the clock; Vera finds it and openly keeps it
    as her own (no force, no secrecy).  On 15 September 2026 Tom sues Vera
    under 3:125.  Vera has no right other than what 3:105 might give her. *)
Inductive Q := Olga | Tom | Vera.

Definition Q_eq_dec : forall x y : Q, {x = y} + {x <> y}.
Proof. decide equality. Defined.

Definition klok : Casus (Persoon := Q) :=
  mkCasus Tom Vera (mkDatum 2026 3 1) (mkDatum 2026 5 11)
          (Some (mkDatum 2026 9 15)) false false.

Example klok_wf : casus_wf klok.
Proof. split; [discriminate | reflexivity]. Qed.

(** Two different outcomes both satisfy every condition of 3:105 and 3:125:
    (Tom acquires, claim granted) and (Vera acquires, claim dismissed). *)
Theorem qex_3_105_lid2_twee_uitkomsten :
  consistent_huidig Q_eq_dec klok (mkUitkomst Tom true)
  /\ consistent_huidig Q_eq_dec klok (mkUitkomst Vera false)
  /\ mkUitkomst Tom true <> mkUitkomst Vera false.
Proof.
  split; [split; reflexivity|]. split; [split; reflexivity|]. discriminate.
Qed.

(** And no third outcome: the text leaves exactly these two open. *)
Theorem qex_3_105_lid2_precies_twee : forall u,
  consistent_huidig Q_eq_dec klok u ->
  u = mkUitkomst Tom true \/ u = mkUitkomst Vera false.
Proof.
  intros [v t] [Hv Ht]; simpl in *.
  destruct t; simpl in *; subst; [left | right]; reflexivity.
Qed.

(** So the current text does not determine a single outcome per casus. *)
Theorem huidig_niet_eenduidig :
  ~ (forall c u1 u2, consistent_huidig Q_eq_dec c u1 ->
                     consistent_huidig Q_eq_dec c u2 -> u1 = u2).
Proof.
  intros H. destruct qex_3_105_lid2_twee_uitkomsten as [H1 [H2 Hne]].
  apply Hne. exact (H klok _ _ H1 H2).
Qed.
