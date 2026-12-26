(** * Cycle 21 (2026-12-26), RED: art. 3.127 lid 6 Wet IB 2001.
      The delegation to set rules for "de in het vierde lid, bedoelde
      waardeaangroei van pensioenaanspraken" points at a waardeaangroei
      that the current fourth lid does not contain.

    Statute (official consolidated XML in sources/, BWBR0011353, versions
    2026-01-01_1 and 2026-02-21_0, same text for these leden; history in
    sources/IB2001_art3.127_lid6_waardeaangroei_2022-2026.txt):

      art. 3.127 lid 1: the lijfrentepremie that may be taken into account
        is at most 30% of the premiegrondslag, "waarbij op de uitkomst van
        deze berekening nog in aftrek komt de volgens het vierde lid
        bepaalde vermindering in verband met de opbouw van
        pensioenaanspraken".
      lid 4: "Voor de toepassing van het eerste lid wordt de vermindering
        in verband met de opbouw van pensioenaanspraken gesteld op: het
        gezamenlijke bedrag van de in het voorafgaande kalenderjaar in
        pensioenregelingen van de belastingplichtige ingelegde premies
        voor ouderdomspensioen en partnerpensioen bij overlijden op of na
        pensioendatum [...], vermeerderd met het gezamenlijke bedrag van
        de door de belastingplichtige in het voorafgaande kalenderjaar
        voor een nettopensioen als bedoeld in artikel 5.17 betaalde of
        verrekende premies, gedeeld door de nettofactor, bedoeld in
        artikel 5.16, vierde lid."
      lid 6: "Bij algemene maatregel van bestuur worden regels gesteld met
        betrekking tot de bepaling van de in het vierde lid, bedoelde
        waardeaangroei van pensioenaanspraken en de verstrekking van
        informatie daaromtrent."

    The defect.  Lid 6 delegates rules for determining a quantity that it
    describes as "bedoeld" in lid 4: the waardeaangroei of pension
    entitlements.  Lid 4 no longer determines the vermindering from an
    aangroei.  Since 1 January 2024 it sets the vermindering at the
    premiums paid in the preceding year.  The word "aangroei" does not
    occur in the current lid 4, and "waardeaangroei" occurs in the whole
    Act only in lid 6.  So the object of the delegation is not in the lid
    it cites.  The vermindering itself is still determined by lid 4; what
    fails is the step of lid 6, which has nothing in lid 4 to regulate.

    Until 31 December 2023 lid 4 set the vermindering at "6,27 keer de
    [...] aangroei van het bedrag van de jaarlijkse uitkeringen", and the
    delegation (then lid 8, from 1 July 2023 lid 6) named "de in het
    vierde lid, onderdeel a, bedoelde waardeaangroei".

    History, a reading of the texts in the extract.  Wet toekomst
    pensioenen, Stb. 2023, 216 (3 June 2023), art. II onderdeel E.4 let
    the sixth and seventh lids vervallen and renumbered the eighth lid to
    the sixth, in werking 1 July 2023 with terugwerkende kracht to
    1 January 2023 (Stb. 2023, 218, art. 1 onderdeel c).  Its art. II
    onderdeel F replaced the aangroei formula of lid 4 by the premiums,
    in werking 1 January 2024 (Stb. 2023, 218, art. 1 onderdeel d).
    Eindejaarsregeling 2023, Stcrt. 2023, 34571 (15 December 2023),
    art. I onderdeel A, in werking 1 January 2024 and terugwerkend to
    1 January 2023, deleted "onderdeel a," from lid 6, and its
    art. XXVIII deleted "onderdeel a," from art. II onderdeel F of the
    Wet toekomst pensioenen.  Neither touched "waardeaangroei".
    Fiscale verzamelwet 2026, Stb. 2025, 431 (4 December 2025), art. I
    onderdeel I, changed the wording of lid 4 and left lid 6 as it was.
    Art. 10a.25 lid 1 keeps art. 3.127 lid 6 "zoals deze luidden op
    31 december 2023" for taxpayers who still accrue pension under the
    old norms; for them lid 4 is the old aangroei rule.

    Abstractions, stated.  A lid is represented by the list of the
    quantities it names, as phrases of its text.  "Bedoeld in" a lid
    holds when the named quantity is in that list.  The lists are a
    reading of the XML.  The vermindering of lid 4 is the sum of the
    premiums it counts; the nettopensioen premiums are an input already
    divided by the nettofactor, so the factor is not modelled.  Amounts
    in cents.  Not modelled: the AMvB itself, and whether a reader could
    take "waardeaangroei" to mean the premiums. *)

From Stdlib Require Import ZArith List String Bool.
Import ListNotations.
Open Scope string_scope.

(** Whether a phrase is in a list of phrases. *)
Fixpoint lw_bevat (xs : list string) (s : string) : bool :=
  match xs with
  | [] => false
  | x :: r => if String.eqb x s then true else lw_bevat r s
  end.

(** The quantities named by the current art. 3.127 lid 4. *)
Definition lw_lid4 : list string :=
  [ "vermindering in verband met de opbouw van pensioenaanspraken";
    "ingelegde premies" ].

(** The quantities named by art. 3.127 lid 4 as it read on
    31 December 2023 (the aangroei rule). *)
Definition lw_lid4_2023 : list string :=
  [ "vermindering in verband met de opbouw van pensioenaanspraken";
    "aangroei" ].

(** The quantity that the current lid 6 calls "in het vierde lid,
    bedoeld". *)
Definition lw_lid6_object : string := "waardeaangroei".

(** Whether [lid4] names the quantity [obj]. *)
Definition lw_noemt (lid4 : list string) (obj : string) : bool :=
  lw_bevat lid4 obj.

(** Whether [lid4] names the object [obj] of a delegation, or the
    aangroei that the older text of lid 4 used for it. *)
Definition lw_noemt_of_aangroei (lid4 : list string) (obj : string) : bool :=
  lw_noemt lid4 obj || lw_noemt lid4 "aangroei".

(** Lid 6 has an object in the lid it cites when that lid names the
    waardeaangroei, or the aangroei that the older text of lid 4 used. *)
Definition lw_object_in (lid4 : list string) : bool :=
  lw_noemt_of_aangroei lid4 lw_lid6_object.

(** The vermindering of the current lid 4: the premiums counted by it. *)
Definition lw_vermindering (premies netto_gedeeld : Z) : Z :=
  (premies + netto_gedeeld)%Z.

(** QEX.  Sanne builds up pension and wants to know the jaarruimte for
    lijfrentepremies.  In the preceding year € 4.000 of premiums counted
    by lid 4 were paid into her pension scheme, and no nettopensioen
    premiums.  Lid 4 sets the vermindering at € 4.000. *)
Definition lw_sanne_premies : Z := 400000%Z.
Definition lw_sanne_netto : Z := 0%Z.

Theorem lw_qex_sanne_vermindering :
  lw_vermindering lw_sanne_premies lw_sanne_netto = 400000%Z.
Proof. reflexivity. Qed.

(** The quantity lid 6 delegates rules for is not named by lid 4. *)
Theorem lw_qex_lid6_zonder_object : lw_object_in lw_lid4 = false.
Proof. reflexivity. Qed.

Theorem lw_qex_waardeaangroei_niet_in_lid4 :
  lw_bevat lw_lid4 "waardeaangroei" = false /\
  lw_bevat lw_lid4 "aangroei" = false.
Proof. split; reflexivity. Qed.

(** Contrast: under lid 4 as it read on 31 December 2023, the delegation
    did have an object, the aangroei. *)
Theorem lw_lid6_object_in_lid4_2023 : lw_object_in lw_lid4_2023 = true.
Proof. reflexivity. Qed.
