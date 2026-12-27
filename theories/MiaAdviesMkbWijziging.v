(** * Cycle 22 (2026-12-27), GREEN: proposed art. 3.42a lid 5 Wet IB 2001,
      the SME test cites annex I of a regulation that is in force.

    Proposed wetswijziging (linted against the official BWB XML, see the
    cycle write-up):

      In artikel 3.42a, vijfde lid, van de Wet inkomstenbelasting 2001
      wordt "bijlage I van Verordening EG nr. 70/2001" vervangen door
      "bijlage I van Verordening (EU) nr. 651/2014".

    Lid 5 then reads: "Het vierde lid is slechts van toepassing indien
    het advies betrekking heeft op een kleine of middelgrote onderneming
    als bedoeld in bijlage I van Verordening (EU) nr. 651/2014."

    Regulation 651/2014 is in force on the date of this cycle (EUR-Lex:
    it applies until 31 December 2026).  Its annex I uses the same
    headline SME thresholds as the last annex I of Regulation 70/2001.
    Whether a given enterprise meets that annex stays an input.

    The amendment does not change lid 1 to lid 4 or lid 6 to lid 9.
    The MIA on the investment itself is unchanged. *)

From Stdlib Require Import ZArith Bool.
From NLLaw Require Import MiaAdviesMkb.
Open Scope Z_scope.

(** A reading of EUR-Lex CELEX 32014R0651: Regulation (EU) No 651/2014
    is in force for a 2026 investment made before 31 December 2026. *)
Definition mia_6512014_in_werking : bool := true.

(** Proposed lid 5: the cited regulation must be in force, and the
    enterprise must meet its annex I.  [mkb] remains an input. *)
Definition mia_lid5_nieuw (mkb : bool) : bool :=
  mia_lid5_met true mia_6512014_in_werking mkb.

(** ** The QEX is resolved: Noor's advice costs enter the grondslag. *)

Theorem mia_nieuw_qex_lid5 :
  mia_lid5_nieuw mia_noor_mkb = true.
Proof. reflexivity. Qed.

Theorem mia_nieuw_qex_grondslag :
  mia_grondslag mia_noor_investering
    (mia_advies_erbij (mia_lid5_nieuw mia_noor_mkb)
       mia_noor_lid4 mia_noor_advies) = 5200000.
Proof. reflexivity. Qed.

(** The proposed rule agrees with the wide reading of the current text. *)
Theorem mia_nieuw_gelijk_ruim : forall mkb,
  mia_lid5_nieuw mkb = mia_lid5_ruim mkb.
Proof. intros mkb. destruct mkb; reflexivity. Qed.

Theorem mia_nieuw_grondslag_gelijk_ruim : forall mkb lid4 investering advies,
  mia_grondslag investering
    (mia_advies_erbij (mia_lid5_nieuw mkb) lid4 advies)
  =
  mia_grondslag investering
    (mia_advies_erbij (mia_lid5_ruim mkb) lid4 advies).
Proof.
  intros. unfold mia_grondslag, mia_advies_erbij.
  rewrite mia_nieuw_gelijk_ruim. reflexivity.
Qed.

(** Where the enterprise is not an SME, the proposed lid 5 still fails,
    as the wide reading of the current text does. *)
Theorem mia_nieuw_geen_mkb : forall lid4 advies,
  mia_advies_erbij (mia_lid5_nieuw false) lid4 advies = 0.
Proof. intros. reflexivity. Qed.

(** Where the entrepreneur does not meet the other conditions of lid 4,
    the advice costs stay out, as under the current text. *)
Theorem mia_nieuw_zonder_lid4 : forall mkb advies,
  mia_advies_erbij (mia_lid5_nieuw mkb) false advies = 0.
Proof. intros mkb advies. destruct mkb; reflexivity. Qed.

(** The investment amount itself is unchanged: the grondslag is the
    investment plus whatever advice costs lid 4 adds. *)
Theorem mia_nieuw_investering_blijft : forall investering advies_erbij,
  mia_grondslag investering advies_erbij = investering + advies_erbij.
Proof. intros. reflexivity. Qed.
