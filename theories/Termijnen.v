(** * Termijnen: calendar dates and the one-year term of Boek 3.

    "binnen het jaar na het verlies" appears in art. 3:103, 3:105 lid 2 and
    3:125 lid 1.  The date type and the term were defined in
    [BezitGevolgen] for 3:125; they live here so the prescription slice can
    use them without importing the possession consequences.
    [BezitGevolgen] re-exports this module, so nothing changes for its
    users.  Moved verbatim; [datum_ltb] moved from [Verjaring105]. *)

From Stdlib Require Import Bool ZArith.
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
