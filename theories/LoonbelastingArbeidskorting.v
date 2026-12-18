(** * Cycle 9 (2026-12-14), RED: art. 22a lid 2 onderdeel c Wet op de
      loonbelasting 1964: the base of onderdeel c is "het arbeidsinkomen",
      a term the Wet LB does not define, while onderdelen a, b and d use
      "dat loon" (b and d: "bij een tijdvakloon op jaarbasis").  For the same
      loon the arbeidskorting differs by up to € 385 depending on how that
      base is read.

    Statute (official consolidated XML in sources/, BWBR0002471, version
    2026-10-08_0), art. 22a lid 2:
      "De arbeidskorting wordt berekend over het loon uit tegenwoordige
       arbeid en bedraagt:
       a. 8,324% van dat loon met een maximum van € 996, vermeerderd met:
       b. 31,009% van dat loon voorzover dit bij een tijdvakloon op jaarbasis
       meer bedraagt dan € 11.965, waarbij de som van de bedragen berekend
       op de voet van de onderdelen a en b niet meer bedraagt dan € 5.300,
       alsmede vermeerderd met:
       c. 1,950% van het arbeidsinkomen voor zover dat meer bedraagt dan
       € 25.845, waarbij de som van de bedragen berekend op de voet van de
       onderdelen a, b en c niet meer bedraagt dan € 5.685, en verminderd,
       doch niet verder dan tot nihil, met:
       d. 6,51% van dat loon voorzover dit bij een tijdvakloon op jaarbasis
       meer bedraagt dan € 45.592."
    "arbeidsinkomen" occurs nowhere else in the Wet LB 1964 (checked in the
    consolidation 2026-10-08_0).  It is defined in art. 8.1 lid 1 onderdeel
    e Wet IB 2001, "in dit hoofdstuk en de daarop berustende bepalingen":
    "het gezamenlijke bedrag van hetgeen door de belastingplichtige met
    tegenwoordige arbeid is genoten als winst uit een of meer ondernemingen,
    loon en resultaat uit een of meer werkzaamheden".

    The defect.  Onderdeel c compares a quantity called "arbeidsinkomen" with
    € 25.845.  In the Wet LB that word has no definition; it is not "dat
    loon" (as in a, b, d), and unlike b and d it does not say "bij een
    tijdvakloon op jaarbasis".  At least three bases are linguistically
    available:
      (R1) the loon on annual basis, the base of a, b and d;
      (R2) the loon of the tijdvak as paid (a month, a week), no annualising;
      (R3) the werknemer's arbeidsinkomen in the sense of the Wet IB 2001
           (loon plus winst plus resultaat uit werkzaamheden), which the
           employer does not know.
    They give different amounts for the same werknemer.

    Faithful encoding.  [lb_ak_met gc w] is the clause-by-clause
    transcription of art. 22a lid 2 for loon on annual basis [w] (cents)
    with the amount compared with € 25.845 in onderdeel c as an EXPLICIT
    input [gc] (the open-textured notion).  Clauses a, b and the cap of b are
    the existing [Kortingen.ak_part_ab] (same figures as art. 8.11, by
    art. 22d Wet LB), d is the same constant as in [Kortingen].  Not
    modelled: art. 22a lid 3 (what counts as loon uit tegenwoordige arbeid),
    the table-based withholding of art. 25 Wet LB, and the second sentence
    of art. 8.11 lid 2 Wet IB.  What the Belastingdienst does in practice,
    and what the courts or the Staatsblad toelichting say, is not checked.

    Defect class: text (undefined term, inconsistent base within one lid).
    Provenance: the divergence is proved in Rocq; that the text does not
    decide between the bases is reading. *)
From Stdlib Require Import ZArith Lia.
From NLLaw Require Import Params2026 Box1 Kortingen.
Open Scope Z_scope.

(** Art. 22a lid 2 Wet LB 1964.  [w] = loon uit tegenwoordige arbeid on
    annual basis (cents), [gc] = the amount compared with the threshold of
    onderdeel c (cents). *)
Definition lb_ak_abc_met (gc w : Z) : Z :=
  Z.min (ak_part_ab w + ak_c * Z.max 0 (gc - ak_c_thr)) (sc ak_abc_max).

Definition lb_ak_met (gc w : Z) : Z :=
  Z.max 0 (lb_ak_abc_met gc w - ak_d * Z.max 0 (w - ak_d_thr)).

(** A werknemer, as far as art. 22a lid 2 can see him. *)
Record werknemer := mkWerknemer {
  loon_jaarbasis : Z;    (* loon uit tegenwoordige arbeid, tijdvakloon op jaarbasis *)
  loon_tijdvak : Z;      (* the loon of the tijdvak as paid *)
  arbeidsinkomen_ib : Z  (* arbeidsinkomen as in art. 8.1 lid 1 e Wet IB 2001 *)
}.

(** The three readings of onderdeel c. *)
Definition lezing_jaarbasis (x : werknemer) : Z :=
  lb_ak_met (loon_jaarbasis x) (loon_jaarbasis x).
Definition lezing_tijdvak (x : werknemer) : Z :=
  lb_ak_met (loon_tijdvak x) (loon_jaarbasis x).
Definition lezing_ib (x : werknemer) : Z :=
  lb_ak_met (arbeidsinkomen_ib x) (loon_jaarbasis x).

Ltac unfold_lb :=
  unfold lb_ak_met, lb_ak_abc_met, ak_part_ab, ak_part_ab_met, ak_part_a_met,
    lezing_jaarbasis, lezing_tijdvak, lezing_ib, loon_jaarbasis, loon_tijdvak,
    arbeidsinkomen_ib, clamp0,
    ak_a, ak_a_max, ak_b, ak_b_thr, ak_ab_max, ak_c, ak_c_thr, ak_abc_max,
    ak_d, ak_d_thr, sc, S, euro in *.

(** The reading R1 is the credit of the Wet IB 2001 for a person with
    only wages: the Wet LB and the Wet IB agree if "arbeidsinkomen" is read
    as the annual loon.  [lb_ak_met_gelijk_ak] is the statement on the
    functions; [lezing_jaarbasis_is_ak] the one on a [werknemer]. *)
Lemma lb_ak_met_gelijk_ak : forall w, lb_ak_met w w = ak w.
Proof. intros w. reflexivity. Qed.

Theorem lezing_jaarbasis_is_ak :
  forall x, lezing_jaarbasis x = ak (loon_jaarbasis x).
Proof. intros x. apply lb_ak_met_gelijk_ak. Qed.

(** The credit never falls when the base of onderdeel c rises: the readings
    are ordered by their base.  Used instead of unfolding in later proofs. *)
Lemma lb_ak_mono_grondslag :
  forall gc1 gc2 w, gc1 <= gc2 -> lb_ak_met gc1 w <= lb_ak_met gc2 w.
Proof. intros; unfold_lb; lia. Qed.

(** ** The QEX.  Esther is a werknemer with a loon of € 40.000 on annual basis,
    paid monthly (€ 3.333,33 per tijdvak).  Variant 1: no other income.
    Variant 2: she also has € 20.000 profit from a side business (arbeids-
    inkomen in the sense of the Wet IB 2001: € 60.000). *)
Definition esther1 : werknemer :=
  mkWerknemer (euro 40000) 333333 (euro 40000).
Definition esther2 : werknemer :=
  mkWerknemer (euro 40000) 333333 (euro 60000).

(** Amounts are in scaled units (1/100 000 cent; 10^7 = one euro). *)
Theorem qex_jaarbasis : lezing_jaarbasis esther1 = 55760225000.  (* 5.576,0225 *)
Proof. vm_compute. reflexivity. Qed.

Theorem qex_tijdvak : lezing_tijdvak esther1 = 53000000000.      (* 5.300 *)
Proof. vm_compute. reflexivity. Qed.

Theorem qex_ib : lezing_ib esther2 = 56850000000.                (* 5.685 *)
Proof. vm_compute. reflexivity. Qed.

(** Same loon, three amounts: onderdeel c as written does not determine the
    arbeidskorting of Esther.  Variant 1: R1 against R2 differ by
    € 276,0225; variant 2: R1 against R3 differ by € 108,9775. *)
Theorem qex_lezingen_verschillen :
  lezing_jaarbasis esther1 <> lezing_tijdvak esther1 /\
  lezing_jaarbasis esther2 <> lezing_ib esther2 /\
  lezing_tijdvak esther2 <> lezing_ib esther2.
Proof. vm_compute. repeat split; discriminate. Qed.

Theorem qex_verschil_variant1 :
  lezing_jaarbasis esther1 - lezing_tijdvak esther1 = 2760225000.
Proof. vm_compute. reflexivity. Qed.

(** ** How far the open term can move the credit.  Two bases for onderdeel
    c differ by at most what onderdeel c can still add on top of a and b:
    the € 5.685 cap minus a+b.  For a loon from € 25.845 on (a+b at its
    € 5.300 cap) that is at most € 385, and it is attained (loon € 45.592:
    € 5.685 for a base above the threshold, € 5.300 for a base below it). *)
Theorem lb_ak_grondslag_spreiding :
  forall gc1 gc2 w, 0 <= gc2 ->
    lb_ak_met gc1 w - lb_ak_met gc2 w <= sc ak_abc_max - ak_part_ab w.
Proof. intros; unfold_lb; lia. Qed.

Theorem lb_ak_grondslag_spreiding_hoogstens_385 :
  forall gc1 gc2 w, 0 <= gc2 -> euro 25845 <= w ->
    lb_ak_met gc1 w - lb_ak_met gc2 w <= sc (euro 385).
Proof. intros; unfold_lb; lia. Qed.

Theorem lb_ak_grondslag_spreiding_bereikt :
  lb_ak_met (euro 45592) (euro 45592) - lb_ak_met 0 (euro 45592) = sc (euro 385).
Proof. vm_compute. reflexivity. Qed.
