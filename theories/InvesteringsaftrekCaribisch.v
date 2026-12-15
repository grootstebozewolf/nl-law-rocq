(** * Cycle 10 (2026-12-15), RED: art. 10.10 lid 1 Wet IB 2001 switches off
      the whole of art. 3.45 lid 1 onderdeel a for a vaste inrichting in the
      Caribbean, so also the bosbedrijf exclusion (onder 1°), not only the
      double-taxation exclusion (onder 2°) it was written for; and it cites
      "artikel 3.51, eerste lid", a lid that has not existed since 2004.

    Statute (official consolidated XML, BWBR0011353, versions 2026-01-01_1
    and 2026-02-21_0, same text; extracts in
    sources/IB2001_art10.10_lid1_3.45_3.51_2002-2026.txt):

      art. 10.10 lid 1: "De artikelen 3.40 tot en met 3.47, artikel 3.51,
       eerste lid, en artikel 3.52, eerste lid, onderdeel b, zijn in afwijking
       van artikel 3.45, eerste lid, onderdeel a, en vierde lid, onderdeel a,
       onder 2°, van overeenkomstige toepassing op investeringen in
       bedrijfsmiddelen die worden toegerekend aan het vermogen van een vaste
       inrichting die gelegen is in Aruba, Curaçao, Sint Maarten of de BES
       eilanden, met dien verstande dat de tabel die is opgenomen in artikel
       3.41, tweede lid, afzonderlijk wordt toegepast op deze investeringen."
      art. 3.45 lid 1: "Voor de investeringsaftrek behoren niet tot de
       bedrijfsmiddelen: a. bedrijfsmiddelen die zijn bestemd om – direct of
       indirect – hoofdzakelijk te worden gebruikt: 1°. voor de uitoefening
       van het bosbedrijf als bedoeld in artikel 3.11, eerste lid, tenzij de
       voordelen daaruit volgens artikel 3.11, tweede lid, tot de winst
       behoren; 2°. voor het drijven van een onderneming, of een gedeelte van
       een onderneming, op de winst waarvan een regeling ter voorkoming van
       dubbele belasting van toepassing is; b. gronden [...]; g. dieren."
      art. 3.45 lid 2: KIA also excludes assets "hoofdzakelijk ter beschikking
       [...] aan derden" (a) and "minder [...] dan € 450" (b).
      art. 3.45 lid 4: EIA and MIA also exclude assets "a. [...] ter
       beschikking [...] aan: 1°. niet in Nederland wonende [...], of 2°.
       [...] een onderneming [...] op de winst waarvan een regeling ter
       voorkoming van dubbele belasting van toepassing is, of b. waarvan het
       investeringsbedrag minder bedraagt dan € 2.500."
      art. 3.11 lid 1: "Tot de winst behoren niet voordelen uit bosbedrijf."
      art. 3.51 (one paragraph, no numbered leden since Stb. 2003, 526): "De
       investeringsaftrek en de desinvesteringsbijtelling vinden plaats
       volgens de regels voor het tijdvak waarin de investering heeft
       plaatsgevonden."

    The defect.  From 2002 (oldest BWB version) to 2011 art. 10.10 lid 1
    deviated from "artikel 3.45, eerste lid, onderdeel b, onder 2°, en derde
    lid, onderdeel b": the two double-taxation exclusions only, which would otherwise always bar
    the investeringsaftrek for a Caribbean vaste inrichting.  Stb. 2011, 562
    (art. I, onderdeel CC, onder 1) was meant only to renumber "derde lid"
    into "vierde lid" (Kamerstukken II 2010/11, 32 810, nr. 3), but its
    anchor «artikel 3.45, eerste lid, onderdeel b, en derde lid» was not in
    the text (which had "onder 2°" in between); the consolidation dropped
    "onder 2°" (BWB remark: "Abusievelijk is voor het eerste lid een
    wijzigingsopdracht geformuleerd die niet geheel juist is"), and Stb.
    2013, 565 (art. I, onderdeel Ka) amended that consolidated wording into
    the present one.  The present text deviates from the whole of onderdeel
    a of lid 1, so also from onder 1°: an asset used mainly in a bosbedrijf
    whose voordelen are outside the winst (art. 3.11 lid 1) gets the
    investeringsaftrek if it sits in a Caribbean vaste inrichting, and never
    in the Netherlands.  Nothing about double taxation explains that.

    Faithful encoding.  The exclusions of art. 3.45 are DATA: each has a
    place in the text (lid, onderdeel, "onder" number), the deductions it
    applies to (KIA, EIA, MIA) and the fact about the asset that triggers
    it.  A reference such as "eerste lid, onderdeel a" hits every exclusion
    in that onderdeel; "vierde lid, onderdeel a, onder 2°" hits one.  The
    facts about the asset are inputs; the open-textured ones ("hoofdzakelijk
    [...] gebruikt voor de uitoefening van het bosbedrijf", "regeling ter
    voorkoming van dubbele belasting van toepassing") stay inputs.
    Abstractions: lid 1 b to g are one input ([overig_lid1]); lid 2 a and b
    one input ([kia_lid2]); lid 3 (MIA ignores lid 1 c and d) is not
    modelled (10.10 does not refer to it); only the KIA amount (art. 3.41
    lid 2, 2026 table) is computed, for one investment; EIA and MIA
    percentages, art. 3.47 (desinvesteringsbijtelling) and the relief of
    10.10 lid 4 are not modelled.  The table of the leden of art. 3.51 is a
    reading of the official text. *)

From Stdlib Require Import ZArith List Bool.
Import ListNotations.

(** A place in the text of art. 3.45: lid, onderdeel (1 = a, 2 = b, ...),
    and, where the onderdeel is split, the number "onder n°". *)
Record Plaats : Type := mkPlaats { pl_lid : nat; pl_onderdeel : nat; pl_onder : option nat }.

(** The three investeringsaftrekken of art. 3.40. *)
Inductive Aftrek : Type := KIA | EIA | MIA.

(** The facts about one bedrijfsmiddel, as inputs. *)
Record Bedrijfsmiddel : Type := mkBm {
  bos : bool;               (* "hoofdzakelijk [...] gebruikt voor de uitoefening van het bosbedrijf" *)
  bos_in_winst : bool;      (* voordelen "volgens artikel 3.11, tweede lid, tot de winst" (verzoek) *)
  dta : bool;               (* lid 1 a 2°: onderneming with a regeling ter voorkoming van dubbele belasting *)
  overig_lid1 : bool;       (* lid 1 b to g: gronden, woonhuizen, personenauto's, ... *)
  kia_lid2 : bool;          (* lid 2: ter beschikking aan derden, or below € 450 *)
  tbs_buitenland : bool;    (* lid 4 a 1°: ter beschikking aan niet in Nederland wonenden *)
  tbs_dta : bool;           (* lid 4 a 2°: ter beschikking aan an enterprise with DTA relief *)
  onder_2500 : bool;        (* lid 4 b: investeringsbedrag below € 2.500 *)
  caribisch : bool          (* toegerekend aan een vaste inrichting in Aruba, Curaçao, Sint Maarten of de BES *)
}.

(** One exclusion of art. 3.45: where it stands, for which aftrek, and when it
    applies. *)
Record Uitsluiting : Type := mkU {
  u_plaats : Plaats;
  u_geldt : Aftrek -> bool;
  u_treft : Bedrijfsmiddel -> bool
}.

Definition alle (_ : Aftrek) : bool := true.
Definition alleen_kia (a : Aftrek) : bool := match a with KIA => true | _ => false end.
Definition eia_mia (a : Aftrek) : bool := match a with KIA => false | _ => true end.

(** Art. 3.45 (2014 to 2026 lettering) as data. *)
Definition art_3_45 : list Uitsluiting :=
  [ mkU (mkPlaats 1 1 (Some 1)) alle (fun b => bos b && negb (bos_in_winst b))
  ; mkU (mkPlaats 1 1 (Some 2)) alle dta
  ; mkU (mkPlaats 1 2 None) alle overig_lid1
  ; mkU (mkPlaats 2 0 None) alleen_kia kia_lid2
  ; mkU (mkPlaats 4 1 (Some 1)) eia_mia tbs_buitenland
  ; mkU (mkPlaats 4 1 (Some 2)) eia_mia tbs_dta
  ; mkU (mkPlaats 4 2 None) eia_mia onder_2500 ].

(** Does a reference [v] hit the exclusion at place [p]?  Same lid and
    onderdeel; a reference without "onder" hits the whole onderdeel. *)
Definition geraakt (v p : Plaats) : bool :=
  Nat.eqb (pl_lid v) (pl_lid p) && Nat.eqb (pl_onderdeel v) (pl_onderdeel p)
  && match pl_onder v with
     | None => true
     | Some n => match pl_onder p with Some m => Nat.eqb n m | None => false end
     end.

(** A deviation ("in afwijking van ...") is a list of references.  It only
    applies to assets of a Caribbean vaste inrichting (art. 10.10 lid 1). *)
Definition uitgesloten (afw : list Plaats) (a : Aftrek) (b : Bedrijfsmiddel) : bool :=
  let afw' := if caribisch b then afw else [] in
  existsb (fun u => u_geldt u a && u_treft u b
                    && negb (existsb (fun v => geraakt v (u_plaats u)) afw'))
          art_3_45.

(** Art. 10.10 lid 1 as in force since 2014-01-01 (Stb. 2013, 565): "in
    afwijking van artikel 3.45, eerste lid, onderdeel a, en vierde lid,
    onderdeel a, onder 2°". *)
Definition afwijking_2026 : list Plaats := [ mkPlaats 1 1 None; mkPlaats 4 1 (Some 2) ].

(** Art. 10.10 lid 1 as in force 2002 (oldest BWB version, then lid 2) to
    2011: "in afwijking van artikel 3.45, eerste lid, onderdeel b, onder 2°,
    en derde lid, onderdeel b", written in the lettering of today (Stb. 2013, 565 turned lid 1 b into a; the then
    lid 3 b became lid 4 b in 2010 and lid 4 a 2° in 2014).  The mapping is a
    reading of the version history, see the write-up. *)
Definition afwijking_2003_2011_hernummerd : list Plaats :=
  [ mkPlaats 1 1 (Some 2); mkPlaats 4 1 (Some 2) ].

(** Deciding a statement for every fact pattern.  [voor_alle_bm P] runs the
    boolean test [P] on all 2^9 assets and [voor_alle_aftrek] on the three
    aftrekken; the two lemmas prove these runs sound, so one [vm_compute]
    replaces a case split into 512 or 1536 goals. *)
Definition voor_alle_bools (f : bool -> bool) : bool := f true && f false.

Lemma voor_alle_bools_juist : forall f, voor_alle_bools f = true -> forall x, f x = true.
Proof. intros f H x. apply andb_true_iff in H. destruct x; apply H. Qed.

Definition voor_alle_bm (P : Bedrijfsmiddel -> bool) : bool :=
  voor_alle_bools (fun b1 => voor_alle_bools (fun b2 => voor_alle_bools (fun b3 =>
  voor_alle_bools (fun b4 => voor_alle_bools (fun b5 => voor_alle_bools (fun b6 =>
  voor_alle_bools (fun b7 => voor_alle_bools (fun b8 => voor_alle_bools (fun b9 =>
    P (mkBm b1 b2 b3 b4 b5 b6 b7 b8 b9)))))))))).

Lemma voor_alle_bm_juist : forall P, voor_alle_bm P = true -> forall b, P b = true.
Proof.
  intros P H [b1 b2 b3 b4 b5 b6 b7 b8 b9]. unfold voor_alle_bm in H.
  apply voor_alle_bools_juist with (x := b1) in H; cbv beta in H.
  apply voor_alle_bools_juist with (x := b2) in H; cbv beta in H.
  apply voor_alle_bools_juist with (x := b3) in H; cbv beta in H.
  apply voor_alle_bools_juist with (x := b4) in H; cbv beta in H.
  apply voor_alle_bools_juist with (x := b5) in H; cbv beta in H.
  apply voor_alle_bools_juist with (x := b6) in H; cbv beta in H.
  apply voor_alle_bools_juist with (x := b7) in H; cbv beta in H.
  apply voor_alle_bools_juist with (x := b8) in H; cbv beta in H.
  apply voor_alle_bools_juist with (x := b9) in H; cbv beta in H.
  exact H.
Qed.

Definition voor_alle_aftrek (P : Aftrek -> bool) : bool := P KIA && P EIA && P MIA.

Lemma voor_alle_aftrek_juist : forall P, voor_alle_aftrek P = true -> forall a, P a = true.
Proof.
  intros P H a. unfold voor_alle_aftrek in H.
  apply andb_true_iff in H as [H H3]. apply andb_true_iff in H as [H1 H2].
  destruct a; assumption.
Qed.

(** [beslis_alle K a b T] checks the boolean test [T] (a function of the
    aftrek and the asset) for every aftrek and asset by [vm_compute], and
    leaves its instance for [a] and [b] as hypothesis [K]. *)
Ltac beslis_alle K a b T :=
  let H := fresh "H" in
  assert (H : voor_alle_aftrek (fun a' => voor_alle_bm (fun b' => T a' b')) = true)
    by (vm_compute; reflexivity);
  pose proof (voor_alle_bm_juist _ (voor_alle_aftrek_juist _ H a) b) as K;
  cbv beta in K; clear H.

(** Art. 3.41 lid 2 (2026), kleinschaligheidsinvesteringsaftrek, for an
    investeringsbedrag [i] in cents; the result is in units of 1/10 000 cent
    so that every percentage is exact ([S_kia] units = 1 cent). *)
Local Open Scope Z_scope.

Definition S_kia : Z := 10000.
Definition kia_2026 (i : Z) : Z :=
  if i <=? 290000 then 0
  else if i <=? 7168300 then i * 2800
  else if i <=? 13274600 then 2007200 * S_kia
  else if i <=? 39823600 then 2007200 * S_kia - (i - 13274600) * 756
  else 0.

(** The KIA for one investment (the table applied separately to the
    Caribbean investments, 10.10 lid 1, last words). *)
Definition kia_bm (afw : list Plaats) (b : Bedrijfsmiddel) (i : Z) : Z :=
  if uitgesloten afw KIA b then 0 else kia_2026 i.

(** QEX.  Anna, ondernemer, resident in the Netherlands, runs a bosbedrijf in
    a vaste inrichting on Bonaire (BES).  She made no verzoek under art. 3.11
    lid 2, so the voordelen of the bosbedrijf are not part of her winst
    (3.11 lid 1).  The profit of the vaste inrichting is relieved under a
    regeling ter voorkoming van dubbele belasting.  In 2026 she invests
    € 50.000 in a forestry tractor used mainly in that bosbedrijf. *)
Definition anna_tractor : Bedrijfsmiddel := {|
  bos := true; bos_in_winst := false; dta := true; overig_lid1 := false;
  kia_lid2 := false; tbs_buitenland := false; tbs_dta := false;
  onder_2500 := false; caribisch := true |}.

(** The same tractor in a bosbedrijf in the Netherlands. *)
Definition tractor_binnenland : Bedrijfsmiddel := {|
  bos := true; bos_in_winst := false; dta := false; overig_lid1 := false;
  kia_lid2 := false; tbs_buitenland := false; tbs_dta := false;
  onder_2500 := false; caribisch := false |}.

(** Under the text in force: € 14.000 KIA (28% of € 50.000). *)
Theorem vi_qex_tekst_2026 : kia_bm afwijking_2026 anna_tractor 5000000 = 1400000 * S_kia.
Proof. reflexivity. Qed.

(** Under the 2002-2011 text (onder 2° only): nothing, as in the Netherlands. *)
Theorem vi_qex_2003_2011 : kia_bm afwijking_2003_2011_hernummerd anna_tractor 5000000 = 0.
Proof. reflexivity. Qed.

Theorem vi_qex_binnenland : kia_bm afwijking_2026 tractor_binnenland 5000000 = 0.
Proof. reflexivity. Qed.

(** The bosbedrijf exclusion is switched off for every aftrek, not only for
    the KIA. *)
Theorem vi_bos_uitsluiting_vervalt : forall a,
  uitgesloten afwijking_2026 a anna_tractor = false
  /\ uitgesloten afwijking_2003_2011_hernummerd a anna_tractor = true.
Proof. intros []; split; reflexivity. Qed.

(** Where the two texts differ: only for a Caribbean asset used mainly in a
    bosbedrijf whose voordelen are outside the winst.  Proved for every
    aftrek and every fact pattern. *)
Theorem vi_verschil_alleen_bosbedrijf : forall a b,
  uitgesloten afwijking_2026 a b <> uitgesloten afwijking_2003_2011_hernummerd a b ->
  caribisch b = true /\ bos b = true /\ bos_in_winst b = false.
Proof.
  intros a b H.
  beslis_alle K a b (fun a' b' =>
    implb (negb (Bool.eqb (uitgesloten afwijking_2026 a' b')
                          (uitgesloten afwijking_2003_2011_hernummerd a' b')))
          (caribisch b' && bos b' && negb (bos_in_winst b'))).
  revert H K.
  destruct (uitgesloten afwijking_2026 a b), (uitgesloten afwijking_2003_2011_hernummerd a b);
    intros H K; try (exfalso; apply H; reflexivity).
  all: destruct (caribisch b), (bos b), (bos_in_winst b); try discriminate K; auto.
Qed.

(** The text in force never excludes more than the 2002-2011 text. *)
Theorem vi_tekst_2026_ruimer : forall a b,
  uitgesloten afwijking_2026 a b = true ->
  uitgesloten afwijking_2003_2011_hernummerd a b = true.
Proof.
  intros a b H.
  beslis_alle K a b (fun a' b' =>
    implb (uitgesloten afwijking_2026 a' b') (uitgesloten afwijking_2003_2011_hernummerd a' b')).
  rewrite H in K. exact K.
Qed.

(** What the text in force does to a Caribbean asset: it is treated like a
    domestic asset with the double-taxation facts AND the bosbedrijf fact
    erased. *)
Definition zonder_dta (b : Bedrijfsmiddel) : Bedrijfsmiddel :=
  {| bos := bos b; bos_in_winst := bos_in_winst b; dta := false;
     overig_lid1 := overig_lid1 b; kia_lid2 := kia_lid2 b;
     tbs_buitenland := tbs_buitenland b; tbs_dta := false;
     onder_2500 := onder_2500 b; caribisch := false |}.

Definition zonder_dta_en_bos (b : Bedrijfsmiddel) : Bedrijfsmiddel :=
  {| bos := false; bos_in_winst := bos_in_winst b; dta := false;
     overig_lid1 := overig_lid1 b; kia_lid2 := kia_lid2 b;
     tbs_buitenland := tbs_buitenland b; tbs_dta := false;
     onder_2500 := onder_2500 b; caribisch := false |}.

Theorem vi_tekst_2026_negeert_bosbedrijf : forall a b,
  caribisch b = true ->
  uitgesloten afwijking_2026 a b = uitgesloten [] a (zonder_dta_en_bos b).
Proof.
  intros a b H.
  beslis_alle K a b (fun a' b' =>
    implb (caribisch b')
          (Bool.eqb (uitgesloten afwijking_2026 a' b') (uitgesloten [] a' (zonder_dta_en_bos b')))).
  rewrite H in K. apply Bool.eqb_prop. exact K.
Qed.

(** The second reference defect: "artikel 3.51, eerste lid".  The numbered
    leden of art. 3.51 as data (a reading of the official text): two from
    2002 to 2003 (lid 2: scholingsaftrek), none since 2004-01-01 (Stb. 2003,
    526, art. I, onderdeel J, replaced the article by one paragraph). *)
Definition leden_3_51_2003 : list nat := [1%nat; 2%nat].
Definition leden_3_51_sinds_2004 : list nat := [].
Definition lid_bestaat (leden : list nat) (n : nat) : bool := existsb (Nat.eqb n) leden.

Theorem vi_3_51_eerste_lid_2003 : lid_bestaat leden_3_51_2003 1 = true.
Proof. reflexivity. Qed.

Theorem vi_3_51_eerste_lid_leeg : lid_bestaat leden_3_51_sinds_2004 1 = false.
Proof. reflexivity. Qed.
