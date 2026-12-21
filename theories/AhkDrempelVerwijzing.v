(** * Cycle 16 (2026-12-21), RED: art. 10.6b lid 3 Wet IB 2001.
      The sentence that sets the income threshold of the algemene
      heffingskorting cites "artikel 8,10, tweede lid".  Lid 1 and lid 2
      of the same article cite "artikel 8.10, tweede lid".  No article of
      the Wet IB 2001 is numbered 8,10.

    Statute (official consolidated XML in sources/, BWBR0011353, versions
    2026-01-01_1 and 2026-02-21_0, same text for these articles; extracts,
    the 2024 text, Stb. 2024, 434 and the minimum-wage amount in
    sources/IB2001_art10.6b_8.10_ahk_drempel_2024-2026.txt):

      art. 8.10 lid 2: the algemene heffingskorting is € 3.115, reduced,
        not below nihil, by 6,398% of the verzamelinkomen above € 29.736.
        € 29.736 is the laatstvermelde bedrag of that lid.
      art. 10.6b lid 1: at the start of the year the percentage and the
        laatstvermelde bedrag of "artikel 8.10, tweede lid" are replaced.
      lid 2: the percentage is the eerstvermelde bedrag of "artikel 8.10,
        tweede lid", divided by the difference between the last amount in
        column II of the table of art. 2.10 lid 1 and the laatstvermelde
        bedrag of "artikel 8.10, tweede lid", rounded to three decimals.
      lid 3: "Het in artikel 8,10, tweede lid, laatstvermelde bedrag wordt
        gesteld op 108% van het twaalfvoud van het in artikel 8, eerste
        lid, onderdeel b, van de Wet minimumloon en minimumvakantiebijslag
        bedoelde bedrag."

    The defect.  Lid 3 is the only sentence that states what the
    replacement of the threshold must be.  Its citation is "8,10".  The
    article that holds the threshold is numbered "8.10".  Those tokens
    differ.  "8,10" is not an article number of this Act (514 numbers in
    the 2026-02-21_0 consolidation, none with a comma, and there is no
    article 8).  So lid 3 does not set the laatstvermelde bedrag of
    art. 8.10 lid 2.  Lid 1 does name that bedrag, and says only that it
    is replaced by some other amount.  The 108% rule and the amount the
    heffingskorting uses do not meet.

    The number lid 3 states, for the 1 January 2026 minimum monthly wage
    of art. 8 lid 1 onderdeel b Wet minimumloon (€ 2.294,40), is
    108% x 12 x € 2.294,40 = € 29.735,424.  The printed threshold is
    € 29.736.  Lid 3 states no rounding.  The amounts below are kept in
    hundredths of a cent, so 108/100 is exact: both the formula and the
    printed threshold are multiplied by 100.

    History, stated as a reading of the texts in the extract.  Until
    2024 art. 10.6b computed only the percentage and cited "artikel 8.10"
    with a point; art. 10.1 indexed both amounts of art. 8.10.
    Stb. 2024, 434 (Belastingplan 2025, signed 18 December 2024,
    published 23 December 2024, in werking 1 January 2025) art. I
    onderdeel S dropped "8.10," from the list of art. 10.1 and left only
    the eerstvermelde bedrag, and onderdeel U replaced art. 10.6b.  In
    that replacement lid 1 and lid 2 use a point and lid 3 uses a comma.
    The comma is in the Staatsblad.

    Abstractions, stated.  A citation is an article token and a lid
    number.  It denotes art. 8.10 lid 2 only when the token is "8.10"
    and the lid is 2.  The list of article numbers is a reading of the
    2026-02-21_0 XML.  The minimum wage is the amount printed for
    1 January 2026 in art. 8 lid 1 onderdeel b Wet minimumloon
    (BWBR0002638, 2026-01-01_0); the July revision is not the amount at
    the start of the year.  Where lid 3 does not denote art. 8.10, the
    threshold that art. 8.10 uses is the printed amount (lid 1 allows a
    replacement, and the 2026 text prints € 29.736).  The AHK itself is
    [ahk] from Kortingen.v.  Not modelled: the ministerial regulation
    that printed € 29.736 (Stcrt. 2025, 40487), and any rounding that
    regulation applied. *)

From Stdlib Require Import ZArith List String Ascii Bool PeanoNat Lia.
Import ListNotations.
From NLLaw Require Import Params2026 Kortingen.
Local Open Scope Z_scope.
Local Open Scope string_scope.

(** Article numbers of the Wet IB 2001, BWBR0011353 version 2026-02-21_0,
    in document order.  514 numbers.  None contains a comma.  "8.10" is
    among them; "8,10" is not.  A reading of the official XML: Rocq does
    not parse the XML. *)
Definition ad_artikelen : list string :=
  [ "1.1"%string
  ; "1.2"%string
  ; "1.3"%string
  ; "1.4"%string
  ; "1.5"%string
  ; "1.6"%string
  ; "1.6a"%string
  ; "1.7"%string
  ; "1.7a"%string
  ; "1.7b"%string
  ; "1.8"%string
  ; "1.9"%string
  ; "1.10"%string
  ; "1.11"%string
  ; "2.1"%string
  ; "2.2"%string
  ; "2.3"%string
  ; "2.4"%string
  ; "2.5"%string
  ; "2.6"%string
  ; "2.7"%string
  ; "2.8"%string
  ; "2.9"%string
  ; "2.10"%string
  ; "2.10a"%string
  ; "2.11"%string
  ; "2.11a"%string
  ; "2.12"%string
  ; "2.13"%string
  ; "2.14"%string
  ; "2.14bis"%string
  ; "2.14a"%string
  ; "2.15"%string
  ; "2.16"%string
  ; "2.17"%string
  ; "2.18"%string
  ; "3.1"%string
  ; "3.2"%string
  ; "3.3"%string
  ; "3.4"%string
  ; "3.5"%string
  ; "3.6"%string
  ; "3.7"%string
  ; "3.8"%string
  ; "3.9"%string
  ; "3.10"%string
  ; "3.11"%string
  ; "3.12"%string
  ; "3.12a"%string
  ; "3.13"%string
  ; "3.14"%string
  ; "3.15"%string
  ; "3.16"%string
  ; "3.17"%string
  ; "3.18"%string
  ; "3.19"%string
  ; "3.20"%string
  ; "3.20a"%string
  ; "3.21"%string
  ; "3.22"%string
  ; "3.23"%string
  ; "3.24"%string
  ; "3.25"%string
  ; "3.26"%string
  ; "3.27"%string
  ; "3.28"%string
  ; "3.29"%string
  ; "3.29a"%string
  ; "3.29b"%string
  ; "3.29c"%string
  ; "3.29d"%string
  ; "3.30"%string
  ; "3.30a"%string
  ; "3.31"%string
  ; "3.32"%string
  ; "3.33"%string
  ; "3.34"%string
  ; "3.34a"%string
  ; "3.35"%string
  ; "3.36"%string
  ; "3.37"%string
  ; "3.38"%string
  ; "3.39"%string
  ; "3.40"%string
  ; "3.41"%string
  ; "3.42"%string
  ; "3.42a"%string
  ; "3.42b"%string
  ; "3.43"%string
  ; "3.44"%string
  ; "3.45"%string
  ; "3.46"%string
  ; "3.47"%string
  ; "3.47a"%string
  ; "3.48"%string
  ; "3.49"%string
  ; "3.50"%string
  ; "3.51"%string
  ; "3.52"%string
  ; "3.52a"%string
  ; "3.53"%string
  ; "3.54"%string
  ; "3.54aa"%string
  ; "3.54a"%string
  ; "3.55"%string
  ; "3.56"%string
  ; "3.57"%string
  ; "3.58"%string
  ; "3.59"%string
  ; "3.60"%string
  ; "3.61"%string
  ; "3.62"%string
  ; "3.63"%string
  ; "3.64"%string
  ; "3.65"%string
  ; "3.66"%string
  ; "3.67"%string
  ; "3.68"%string
  ; "3.69"%string
  ; "3.70"%string
  ; "3.71"%string
  ; "3.72"%string
  ; "3.73"%string
  ; "3.74"%string
  ; "3.75"%string
  ; "3.76"%string
  ; "3.77"%string
  ; "3.78"%string
  ; "3.78a"%string
  ; "3.79"%string
  ; "3.79a"%string
  ; "3.80"%string
  ; "3.81"%string
  ; "3.82"%string
  ; "3.83"%string
  ; "3.84"%string
  ; "3.85"%string
  ; "3.86"%string
  ; "3.87"%string
  ; "3.88"%string
  ; "3.89"%string
  ; "3.90"%string
  ; "3.91"%string
  ; "3.92"%string
  ; "3.92a"%string
  ; "3.92b"%string
  ; "3.93"%string
  ; "3.94"%string
  ; "3.95"%string
  ; "3.95a"%string
  ; "3.95b"%string
  ; "3.96"%string
  ; "3.97"%string
  ; "3.98"%string
  ; "3.98a"%string
  ; "3.98b"%string
  ; "3.98c"%string
  ; "3.98d"%string
  ; "3.99"%string
  ; "3.99a"%string
  ; "3.99b"%string
  ; "3.100"%string
  ; "3.101"%string
  ; "3.102"%string
  ; "3.103"%string
  ; "3.104"%string
  ; "3.105"%string
  ; "3.106"%string
  ; "3.107"%string
  ; "3.107a"%string
  ; "3.108"%string
  ; "3.109"%string
  ; "3.109a"%string
  ; "3.110"%string
  ; "3.111"%string
  ; "3.112"%string
  ; "3.113"%string
  ; "3.114"%string
  ; "3.115"%string
  ; "3.116"%string
  ; "3.116a"%string
  ; "3.117"%string
  ; "3.118"%string
  ; "3.118a"%string
  ; "3.119"%string
  ; "3.119a"%string
  ; "3.119aa"%string
  ; "3.119b"%string
  ; "3.119c"%string
  ; "3.119d"%string
  ; "3.119e"%string
  ; "3.119f"%string
  ; "3.119g"%string
  ; "3.120"%string
  ; "3.120a"%string
  ; "3.121"%string
  ; "3.122"%string
  ; "3.123"%string
  ; "3.123a"%string
  ; "3.124"%string
  ; "3.125"%string
  ; "3.126"%string
  ; "3.126a"%string
  ; "3.127"%string
  ; "3.128"%string
  ; "3.129"%string
  ; "3.130"%string
  ; "3.131"%string
  ; "3.131a"%string
  ; "3.131b"%string
  ; "3.132"%string
  ; "3.133"%string
  ; "3.134"%string
  ; "3.135"%string
  ; "3.136"%string
  ; "3.137"%string
  ; "3.138"%string
  ; "3.139"%string
  ; "3.140"%string
  ; "3.141"%string
  ; "3.142"%string
  ; "3.143"%string
  ; "3.144"%string
  ; "3.145"%string
  ; "3.146"%string
  ; "3.147"%string
  ; "3.148"%string
  ; "3.149"%string
  ; "3.150"%string
  ; "3.151"%string
  ; "3.152"%string
  ; "3.153"%string
  ; "3.154"%string
  ; "3.155"%string
  ; "3.156"%string
  ; "3.157"%string
  ; "4.1"%string
  ; "4.2"%string
  ; "4.3"%string
  ; "4.4"%string
  ; "4.5"%string
  ; "4.5a"%string
  ; "4.5b"%string
  ; "4.6"%string
  ; "4.7"%string
  ; "4.8"%string
  ; "4.9"%string
  ; "4.10"%string
  ; "4.11"%string
  ; "4.12"%string
  ; "4.12a"%string
  ; "4.13"%string
  ; "4.14"%string
  ; "4.14a"%string
  ; "4.14b"%string
  ; "4.14c"%string
  ; "4.14d"%string
  ; "4.15"%string
  ; "4.16"%string
  ; "4.17"%string
  ; "4.17a"%string
  ; "4.17b"%string
  ; "4.17c"%string
  ; "4.18"%string
  ; "4.19"%string
  ; "4.20"%string
  ; "4.21"%string
  ; "4.22"%string
  ; "4.23"%string
  ; "4.24"%string
  ; "4.24bis"%string
  ; "4.24a"%string
  ; "4.25"%string
  ; "4.26"%string
  ; "4.27"%string
  ; "4.28"%string
  ; "4.29"%string
  ; "4.30"%string
  ; "4.31"%string
  ; "4.32"%string
  ; "4.33"%string
  ; "4.33a"%string
  ; "4.34"%string
  ; "4.35"%string
  ; "4.36"%string
  ; "4.37"%string
  ; "4.38"%string
  ; "4.39"%string
  ; "4.39a"%string
  ; "4.39b"%string
  ; "4.39c"%string
  ; "4.40"%string
  ; "4.41"%string
  ; "4.42"%string
  ; "4.42a"%string
  ; "4.43"%string
  ; "4.44"%string
  ; "4.45"%string
  ; "4.46"%string
  ; "4.47"%string
  ; "4.48"%string
  ; "4.49"%string
  ; "4.50"%string
  ; "4.51"%string
  ; "4.52"%string
  ; "4.53"%string
  ; "5.1"%string
  ; "5.2"%string
  ; "5.3"%string
  ; "5.4"%string
  ; "5.4a"%string
  ; "5.5"%string
  ; "5.6"%string
  ; "5.7"%string
  ; "5.8"%string
  ; "5.9"%string
  ; "5.10"%string
  ; "5.11"%string
  ; "5.12"%string
  ; "5.13"%string
  ; "5.14"%string
  ; "5.15"%string
  ; "5.16"%string
  ; "5.16a"%string
  ; "5.16b"%string
  ; "5.16c"%string
  ; "5.17"%string
  ; "5.17a"%string
  ; "5.17b"%string
  ; "5.17c"%string
  ; "5.17d"%string
  ; "5.17e"%string
  ; "5.17f"%string
  ; "5.18"%string
  ; "5.19"%string
  ; "5.20"%string
  ; "5.21"%string
  ; "5.22"%string
  ; "5.23"%string
  ; "5.24"%string
  ; "5.25"%string
  ; "5.26"%string
  ; "5.27"%string
  ; "5.27a"%string
  ; "5.28"%string
  ; "5.29"%string
  ; "5.30"%string
  ; "5.31"%string
  ; "5.31a"%string
  ; "5.31b"%string
  ; "5.32"%string
  ; "5.32a"%string
  ; "5.33"%string
  ; "5.34"%string
  ; "5.35"%string
  ; "5.36"%string
  ; "6.1"%string
  ; "6.2"%string
  ; "6.2a"%string
  ; "6.2b"%string
  ; "6.3"%string
  ; "6.4"%string
  ; "6.5"%string
  ; "6.6"%string
  ; "6.7"%string
  ; "6.8"%string
  ; "6.9"%string
  ; "6.10"%string
  ; "6.11"%string
  ; "6.12"%string
  ; "6.13"%string
  ; "6.14"%string
  ; "6.15"%string
  ; "6.16"%string
  ; "6.17"%string
  ; "6.18"%string
  ; "6.19"%string
  ; "6.20"%string
  ; "6.21"%string
  ; "6.22"%string
  ; "6.23"%string
  ; "6.24"%string
  ; "6.25"%string
  ; "6.26"%string
  ; "6.27"%string
  ; "6.28"%string
  ; "6.29"%string
  ; "6.30"%string
  ; "6.31"%string
  ; "6.32"%string
  ; "6.33"%string
  ; "6.34"%string
  ; "6.35"%string
  ; "6.36"%string
  ; "6.37"%string
  ; "6.38"%string
  ; "6.39"%string
  ; "6.39a"%string
  ; "6.40"%string
  ; "7.1"%string
  ; "7.2"%string
  ; "7.3"%string
  ; "7.4"%string
  ; "7.5"%string
  ; "7.5a"%string
  ; "7.6"%string
  ; "7.7"%string
  ; "7.8"%string
  ; "8.1"%string
  ; "8.2"%string
  ; "8.3"%string
  ; "8.4"%string
  ; "8.5"%string
  ; "8.6"%string
  ; "8.7"%string
  ; "8.8"%string
  ; "8.9"%string
  ; "8.9a"%string
  ; "8.10"%string
  ; "8.11"%string
  ; "8.12"%string
  ; "8.13"%string
  ; "8.14"%string
  ; "8.14a"%string
  ; "8.14b"%string
  ; "8.15"%string
  ; "8.16"%string
  ; "8.16a"%string
  ; "8.17"%string
  ; "8.18"%string
  ; "8.18a"%string
  ; "8.19"%string
  ; "8.20"%string
  ; "8.21"%string
  ; "8.22"%string
  ; "9.1"%string
  ; "9.2"%string
  ; "9.3"%string
  ; "9.4"%string
  ; "9.4a"%string
  ; "9.5"%string
  ; "9.5a"%string
  ; "9.6"%string
  ; "9.7"%string
  ; "10.1"%string
  ; "10.2"%string
  ; "10.2a"%string
  ; "10.2b"%string
  ; "10.3"%string
  ; "10.3a"%string
  ; "10.4"%string
  ; "10.5"%string
  ; "10.6"%string
  ; "10.6bis"%string
  ; "10.6ter"%string
  ; "10.6a"%string
  ; "10.6b"%string
  ; "10.7"%string
  ; "10.7a"%string
  ; "10.8"%string
  ; "10.9"%string
  ; "10.10"%string
  ; "10.11"%string
  ; "10bis.1"%string
  ; "10bis.2"%string
  ; "10bis.2a"%string
  ; "10bis.2b"%string
  ; "10bis.3"%string
  ; "10bis.4"%string
  ; "10bis.5"%string
  ; "10bis.6"%string
  ; "10bis.7"%string
  ; "10bis.8"%string
  ; "10bis.9"%string
  ; "10bis.10"%string
  ; "10bis.11"%string
  ; "10bis.11a"%string
  ; "10bis.12"%string
  ; "10a.1"%string
  ; "10a.2"%string
  ; "10a.3"%string
  ; "10a.4"%string
  ; "10a.5"%string
  ; "10a.6"%string
  ; "10a.7"%string
  ; "10a.8"%string
  ; "10a.9"%string
  ; "10a.9a"%string
  ; "10a.10"%string
  ; "10a.11"%string
  ; "10a.12"%string
  ; "10a.13"%string
  ; "10a.14"%string
  ; "10a.15"%string
  ; "10a.16"%string
  ; "10a.17"%string
  ; "10a.18"%string
  ; "10a.19"%string
  ; "10a.20"%string
  ; "10a.21"%string
  ; "10a.22"%string
  ; "10a.23"%string
  ; "10a.24"%string
  ; "10a.25"%string
  ; "10a.26"%string
  ; "10a.27"%string
  ; "10a.28"%string
  ; "10a.29"%string
  ; "10a.30"%string
  ; "10b.1"%string
  ; "11.1"%string
  ; "11.2"%string
  ; "11.3"%string
  ; "11.4"%string
  ].

Fixpoint ad_in (s : string) (xs : list string) : bool :=
  match xs with
  | [] => false
  | y :: ys => if String.eqb s y then true else ad_in s ys
  end.

Fixpoint ad_heeft_komma (s : string) : bool :=
  match s with
  | EmptyString => false
  | String a s' => if Ascii.eqb a ","%char then true else ad_heeft_komma s'
  end.

Definition ad_allemaal_zonder_komma : bool :=
  forallb (fun s => negb (ad_heeft_komma s)) ad_artikelen.

(** A citation: the article token as printed, and the lid number. *)
Record AdCitaat : Type := mkAdCitaat {
  ad_art : string;
  ad_lid : nat
}.

(** Lid 1 and lid 2 print "artikel 8.10, tweede lid".  Lid 3 prints
    "artikel 8,10, tweede lid". *)
Definition ad_lid1 : AdCitaat := mkAdCitaat "8.10"%string 2%nat.
Definition ad_lid2 : AdCitaat := mkAdCitaat "8.10"%string 2%nat.
Definition ad_lid3 : AdCitaat := mkAdCitaat "8,10"%string 2%nat.

(** A citation denotes article token [token], lid [n]. *)
Definition ad_duidt (token : string) (n : nat) (c : AdCitaat) : bool :=
  (String.eqb (ad_art c) token && Nat.eqb (ad_lid c) n)%bool.

(** The citation denotes art. 8.10 lid 2 only for the token "8.10"
    and lid 2.  An instance of [ad_duidt]. *)
Definition ad_duidt_810 (c : AdCitaat) : bool :=
  ad_duidt "8.10" 2%nat c.

Lemma ad_duidt_810_is : forall c,
  ad_duidt_810 c = ad_duidt "8.10" 2%nat c.
Proof. intros c. reflexivity. Qed.

(** 108% of twelve times the monthly amount, times 100, so the result
    is integral.  [wml] is in cents. *)
Definition ad_bedrag_108 (wml : Z) : Z := 108 * 12 * wml.

(** The threshold, times 100, for a citation checked against [token].
    If the citation denotes [token] lid 2, the 108% rule sets it.
    If not, the printed amount stands. *)
Definition ad_drempel_schema (token : string) (c : AdCitaat) (wml gedrukt : Z) : Z :=
  if ad_duidt token 2%nat c then ad_bedrag_108 wml else 100 * gedrukt.

(** The current rule: the token is "8.10". *)
Definition ad_drempel_van (c : AdCitaat) (wml gedrukt : Z) : Z :=
  ad_drempel_schema "8.10" c wml gedrukt.

Lemma ad_drempel_van_schema : forall c wml gedrukt,
  ad_drempel_van c wml gedrukt = ad_drempel_schema "8.10" c wml gedrukt.
Proof. intros. reflexivity. Qed.

Lemma ad_schema_stelt : forall token c wml gedrukt,
  ad_duidt token 2%nat c = true ->
  ad_drempel_schema token c wml gedrukt = ad_bedrag_108 wml.
Proof.
  intros token c wml gedrukt H. unfold ad_drempel_schema. rewrite H. reflexivity.
Qed.

Lemma ad_schema_laat : forall token c wml gedrukt,
  ad_duidt token 2%nat c = false ->
  ad_drempel_schema token c wml gedrukt = 100 * gedrukt.
Proof.
  intros token c wml gedrukt H. unfold ad_drempel_schema. rewrite H. reflexivity.
Qed.

(** A token that contains a comma is not in a list whose every element
    is free of commas. *)
Lemma ad_in_zonder_komma : forall xs s,
  forallb (fun t => negb (ad_heeft_komma t)) xs = true ->
  ad_heeft_komma s = true ->
  ad_in s xs = false.
Proof.
  induction xs as [|a xs IH]; intros s Hall Hs.
  - reflexivity.
  - simpl in Hall. apply andb_prop in Hall. destruct Hall as [Ha Hxs].
    unfold ad_in. destruct (String.eqb s a) eqn:E.
    + apply String.eqb_eq in E. subst s.
      rewrite Hs in Ha. discriminate.
    + fold ad_in. apply IH; assumption.
Qed.

(** Art. 8 lid 1 onderdeel b Wet minimumloon, amount per 1 January 2026:
    € 2.294,40, in cents. *)
Definition ad_wml_2026 : Z := 229440.

(** ** The article numbers. *)

Theorem ad_810_in : ad_in "8.10"%string ad_artikelen = true.
Proof. vm_compute. reflexivity. Qed.

Theorem ad_komma_niet_in : ad_in "8,10"%string ad_artikelen = false.
Proof.
  apply ad_in_zonder_komma.
  - vm_compute. reflexivity.
  - reflexivity.
Qed.

Theorem ad_geen_artikel_8 : ad_in "8"%string ad_artikelen = false.
Proof. vm_compute. reflexivity. Qed.

Theorem ad_komma_in_token : ad_heeft_komma "8,10"%string = true.
Proof. reflexivity. Qed.

Theorem ad_artikelen_zonder_komma : ad_allemaal_zonder_komma = true.
Proof. vm_compute. reflexivity. Qed.

(** ** The three citations of art. 10.6b. *)

Theorem ad_lid1_punt : ad_art ad_lid1 = "8.10"%string.
Proof. reflexivity. Qed.

Theorem ad_lid2_punt : ad_art ad_lid2 = "8.10"%string.
Proof. reflexivity. Qed.

Theorem ad_lid3_komma : ad_art ad_lid3 = "8,10"%string.
Proof. reflexivity. Qed.

Theorem ad_lid3_niet_lid1 : ad_art ad_lid3 <> ad_art ad_lid1.
Proof. discriminate. Qed.

Theorem ad_lid1_duidt : ad_duidt_810 ad_lid1 = true.
Proof. reflexivity. Qed.

Theorem ad_lid2_duidt : ad_duidt_810 ad_lid2 = true.
Proof. reflexivity. Qed.

(** ** QEX: lid 3 does not denote art. 8.10 lid 2, so it does not set
    that lid's laatstvermelde bedrag.  The printed € 29.736 stands.
    The 108% figure is not that amount. *)

Theorem ad_qex_lid3_duidt_niet : ad_duidt_810 ad_lid3 = false.
Proof. rewrite ad_duidt_810_is. reflexivity. Qed.

Theorem ad_qex_drempel_gedrukt :
  ad_drempel_van ad_lid3 ad_wml_2026 ahk_thr = 100 * ahk_thr.
Proof.
  rewrite ad_drempel_van_schema. apply ad_schema_laat.
  rewrite <- ad_duidt_810_is. apply ad_qex_lid3_duidt_niet.
Qed.

Theorem ad_formule_waarde : ad_bedrag_108 ad_wml_2026 = 297354240.
Proof. vm_compute. reflexivity. Qed.

Theorem ad_gedrukt_maal_100 : 100 * ahk_thr = 297360000.
Proof. vm_compute. reflexivity. Qed.

(** € 29.736,00 minus € 29.735,424, in hundredths of a cent: 5760,
    which is € 0,576. *)
Theorem ad_qex_kloof :
  100 * ahk_thr - ad_bedrag_108 ad_wml_2026 = 5760.
Proof. vm_compute. reflexivity. Qed.

Theorem ad_qex_formule_niet_drempel :
  ad_bedrag_108 ad_wml_2026 <> ad_drempel_van ad_lid3 ad_wml_2026 ahk_thr.
Proof. vm_compute. discriminate. Qed.

(** At the printed threshold the heffingskorting is the full € 3.115.
    That threshold is the amount lid 3 does not set. *)
Theorem ad_qex_ahk_vol : ahk ahk_thr = sc ahk_max.
Proof. apply ahk_full. lia. Qed.
