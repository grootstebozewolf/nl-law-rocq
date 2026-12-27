(** * Cycle 22 (2026-12-27), RED: art. 3.42a lid 5 Wet IB 2001.
      Lid 4 lets the costs of a milieu-advies count as investment costs,
      but lid 5 applies lid 4 only for an SME "als bedoeld in bijlage I
      van Verordening EG nr. 70/2001".  That regulation is not in force.

    Statute (official consolidated XML in sources/, BWBR0011353, versions
    2026-01-01_1 and 2026-02-21_0, same text for these leden; history in
    sources/IB2001_art3.42a_lid5_mkb_2002-2026.txt):

      art. 3.42a lid 4: "Onder de aanschaffings- of voortbrengingskosten
        ter zake van een milieu-investering als bedoeld in het eerste lid,
        worden, indien de ondernemer daarvoor bij de aangifte kiest,
        tevens begrepen de kosten van een advies ter zake van: a.
        vermindering van emissies [...]; b. het ontwikkelen en aanpassen
        van processen en producten [...]; mits dat advies op de
        aangewezen investering of mede op de aangewezen investering
        betrekking heeft en voldoet aan bij ministeriële regeling te
        stellen eisen."
      lid 5: "Het vierde lid is slechts van toepassing indien het advies
        betrekking heeft op een kleine of middelgrote onderneming als
        bedoeld in bijlage I van Verordening EG nr. 70/2001."

    The defect.  Lid 5 is the only gate that lets lid 4 apply.  It
    identifies the SME by annex I of Regulation (EC) No 70/2001.
    EUR-Lex records that regulation as not in force; its art. 10(1)
    says it applies until 30 June 2008.  Regulation (EC) No 800/2008
    art. 43 said that references to Regulation 70/2001 were to be
    construed as references to Regulation 800/2008, but Regulation
    800/2008 itself ceased to apply on 30 June 2014 and was repealed
    by Regulation (EU) No 651/2014.  Arts. 57 to 59 of Regulation
    651/2014 do not say that references to Regulation 70/2001 are
    references to Regulation 651/2014.  The Wet IB 2001 was not
    amended to replace the citation.

    Read strictly, a regulation that is not in force has no annex I
    that can be applied to a 2026 investment, so lid 5 fails for every
    enterprise and lid 4 never adds the advice costs.  Read widely,
    the historical annex, or the annex of the successor regulation,
    still supplies the SME test.  The text does not choose.

    History, a reading of the texts in the extract.  The citation was
    inserted by the Wet van 14 december 2001, Stb. 2001, 642, art. I
    onderdeel D (Belastingplan 2002-III Natuur, milieu en vervoer), in
    werking 25 September 2002 (Besluit van 10 september 2002, Stb.
    2002, 477).  At that date Regulation 70/2001 was in force.  No
    later Dutch amending act replaced "70/2001".  The mismatch dates
    from the expiry of that regulation, not from a later wijzigingswet.

    Abstractions, stated.  Whether an enterprise meets annex I of a
    named instrument is an input: the annex is not encoded.  Whether
    the investment is a milieu-investering, whether the entrepreneur
    chooses lid 4, and whether the advice meets the ministerial eisen
    are inputs.  Whether Regulation 70/2001 is in force on the date of
    the investment is a reading of EUR-Lex, recorded as [mia_702001_in_werking]
    = false for 2026.  Amounts in cents.  The MIA percentage of lid 3
    is not needed for the QEX: the QEX is about whether the advice
    costs enter the investment costs at all. *)

From Stdlib Require Import ZArith Bool.
Open Scope Z_scope.

(** A reading of EUR-Lex CELEX 32001R0070: Regulation (EC) No 70/2001
    is not in force.  For a 2026 investment this is the status used
    by the strict reading of lid 5. *)
Definition mia_702001_in_werking : bool := false.

(** Lid 5 as a schema.  [eis_in_werking] says whether the cited
    instrument must still be in force.  [in_werking] is the status of
    that instrument.  [mkb] is the input "kleine of middelgrote
    onderneming" under the annex that the reading uses. *)
Definition mia_lid5_met (eis_in_werking in_werking mkb : bool) : bool :=
  (negb eis_in_werking || in_werking) && mkb.

(** Strict lid 5: the advice costs count only if the cited regulation
    is in force and the enterprise meets its annex I.  [mkb] is the
    input "kleine of middelgrote onderneming" under that annex. *)
Definition mia_lid5_strikt (in_werking mkb : bool) : bool :=
  mia_lid5_met true in_werking mkb.

(** Wide lid 5: the SME test is applied to the historical annex, or to
    the annex of the successor regulation, without asking whether
    Regulation 70/2001 is still in force.  [mkb] is again an input. *)
Definition mia_lid5_ruim (mkb : bool) : bool :=
  mia_lid5_met false false mkb.

(** Lid 4 adds the advice costs when the entrepreneur chooses it, the
    other conditions of lid 4 hold, and lid 5 holds.  [lid4_voorwaarden]
    collects the choice and the ministerial eisen. *)
Definition mia_advies_erbij (lid5 lid4_voorwaarden : bool) (advies : Z) : Z :=
  if lid5 && lid4_voorwaarden then advies else 0.

(** The investment costs that lid 4 produces: the investment plus the
    advice costs that lid 4 adds. *)
Definition mia_grondslag (investering advies_erbij : Z) : Z :=
  investering + advies_erbij.

(** QEX.  Noor runs a small enterprise, invests € 50.000 in a
    qualifying milieu-investering in 2026, pays € 2.000 for a
    milieu-advies that meets lid 4, and chooses lid 4.  She meets
    annex I of the historical regulation and of the successor
    regulation. *)
Definition mia_noor_investering : Z := 5000000.
Definition mia_noor_advies : Z := 200000.
Definition mia_noor_mkb : bool := true.
Definition mia_noor_lid4 : bool := true.

(** Strict reading: Regulation 70/2001 is not in force, so lid 5 fails
    and the € 2.000 is not added.  The grondslag stays € 50.000. *)
Theorem mia_qex_strikt_lid5_faalt :
  mia_lid5_strikt mia_702001_in_werking mia_noor_mkb = false.
Proof. reflexivity. Qed.

Theorem mia_qex_strikt_advies_niet_erbij :
  mia_advies_erbij
    (mia_lid5_strikt mia_702001_in_werking mia_noor_mkb)
    mia_noor_lid4 mia_noor_advies = 0.
Proof. reflexivity. Qed.

Theorem mia_qex_strikt_grondslag :
  mia_grondslag mia_noor_investering
    (mia_advies_erbij
       (mia_lid5_strikt mia_702001_in_werking mia_noor_mkb)
       mia_noor_lid4 mia_noor_advies) = 5000000.
Proof. reflexivity. Qed.

(** Wide reading: Noor is an SME, so lid 5 holds and the grondslag is
    € 52.000. *)
Theorem mia_qex_ruim_grondslag :
  mia_grondslag mia_noor_investering
    (mia_advies_erbij (mia_lid5_ruim mia_noor_mkb)
       mia_noor_lid4 mia_noor_advies) = 5200000.
Proof. reflexivity. Qed.

(** The two readings give Noor different grondslagen. *)
Theorem mia_qex_twee_grondslagen :
  mia_grondslag mia_noor_investering
    (mia_advies_erbij
       (mia_lid5_strikt mia_702001_in_werking mia_noor_mkb)
       mia_noor_lid4 mia_noor_advies)
  <>
  mia_grondslag mia_noor_investering
    (mia_advies_erbij (mia_lid5_ruim mia_noor_mkb)
       mia_noor_lid4 mia_noor_advies).
Proof. discriminate. Qed.

(** Under the strict reading, lid 5 fails for every enterprise, SME or
    not, because the cited regulation is not in force.  Lid 4 then
    never adds advice costs. *)
Theorem mia_lid5_strikt_vacuous : forall mkb,
  mia_lid5_strikt mia_702001_in_werking mkb = false.
Proof. intros mkb. destruct mkb; reflexivity. Qed.

Theorem mia_strikt_advies_nooit_erbij : forall mkb lid4 advies,
  mia_advies_erbij
    (mia_lid5_strikt mia_702001_in_werking mkb) lid4 advies = 0.
Proof. intros mkb lid4 advies. rewrite mia_lid5_strikt_vacuous. reflexivity. Qed.
