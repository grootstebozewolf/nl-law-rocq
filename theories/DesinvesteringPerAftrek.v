(** * Cycle 12 (2026-12-17), RED: art. 3.47 lid 3 onderdeel b Wet IB 2001
      treats one change of destination as a vervreemding for two exclusions
      that each hold for a different investeringsaftrek, and lid 1 then
      claws back one percentage: the whole aftrek.  No reading of the "en"
      in onderdeel b gives the answer art. 3.45 gives.

    Statute (official consolidated XML, BWBR0011353, versions 2026-01-01_1
    and 2026-02-21_0, same text; extracts in
    sources/IB2001_art3.47_lid3b_3.45_lid2_lid4_2001-2026.txt):

      art. 3.40: "[...] Investeringsaftrek kan de vorm hebben van
       kleinschaligheidsinvesteringsaftrek, van energie-investeringsaftrek
       en van milieu-investeringsaftrek."
      art. 3.47 lid 1: "Indien in een kalenderjaar tegen overdrachtsprijzen
       voor een bedrag van meer dan € 2.900 aan goederen wordt vervreemd,
       wordt van de overdrachtsprijzen een gelijk percentage als ter zake van
       de investering in die goederen als investeringsaftrek in aanmerking
       is genomen, ten bate van de winst over dat jaar gebracht
       (desinvesteringsbijtelling)."
      art. 3.47 lid 3: "Met vervreemding wordt gelijkgesteld: [...] b. het
       wijzigen van de bestemming van een goed zodanig dat dit gaat voldoen
       aan de omschrijving van artikel 3.45, tweede lid, onderdeel a, en
       vierde lid, onderdeel a, en [...]"
      art. 3.45 lid 2: "Voor de kleinschaligheidsinvesteringsaftrek behoren
       tot de bedrijfsmiddelen mede niet: a. bedrijfsmiddelen die zijn
       bestemd om – direct of indirect – hoofdzakelijk ter beschikking te
       worden gesteld aan derden en [...]"
      art. 3.45 lid 4: "Voor de energie-investeringsaftrek en de
       milieu-investeringsaftrek behoren tot de bedrijfsmiddelen mede niet
       bedrijfsmiddelen: a. die zijn bestemd om – direct of indirect –
       hoofdzakelijk ter beschikking te worden gesteld aan: 1°. niet in
       Nederland wonende natuurlijke personen of gevestigde lichamen, of 2°.
       [...] op de winst waarvan een regeling ter voorkoming van dubbele
       belasting van toepassing is, [...]"

    The defect.  Lid 2 a excludes an asset leased out to any third party
    from the KIA only; lid 4 a excludes an asset leased out to a
    non-resident (or a relieved enterprise) from the EIA and MIA only.  Lid
    3 b joins the two in one gelijkstelling, and lid 1 claws back "een
    gelijk percentage als [...] als investeringsaftrek in aanmerking is
    genomen", i.e. all three aftrekken together (art. 3.40).  So:

    * read disjunctively (lid 2 a or lid 4 a), leasing an asset to a Dutch
      company claws back its EIA too, although lid 4 a does not exclude such
      an asset from the EIA;
    * read conjunctively (lid 2 a and lid 4 a, the plain sense of "en"),
      leasing to a Dutch company claws back nothing, not even the KIA,
      although lid 2 a excludes such an asset from the KIA;
    * for an asset with KIA and EIA (a common combination) leased to a Dutch
      company, every rule that applies the one percentage of lid 1 gives
      either nothing or the whole aftrek back, never the KIA part alone.

    Wording: the structure (one onderdeel for the KIA and the EIA/MIA
    exclusions, one percentage in lid 1) is in the original text (Stb.
    2000, 215: "artikel 3.45, tweede en derde lid"); current wording by
    Stb. 2009, 609 art. I J, Stb. 2011, 562 art. I K and Stb. 2013, 565
    art. I E 1 (in werking 2014-01-01), each a technical follow-up of a
    renumbering of art. 3.45.

    Faithful encoding.  The model of [DesinvesteringBosbedrijf] (facts of
    the asset before and after the event as inputs, "gaat voldoen" = not
    before, after) is reused; [lid3_b] there is the disjunctive reading.
    The aftrek taken is split by kind (KIA; EIA or MIA) because art. 3.45
    excludes by kind; lid 1 as written only sees their sum.  "Ter
    beschikking stellen aan derden", the residence of the lessee and the
    ministerial verklaring of art. 3.42 lid 1 are inputs.  Abstractions as
    in [DesinvesteringBosbedrijf]: one goed, one event, € 2.900 applied to
    that goed, integer division (exact in all scenarios below). *)

From Stdlib Require Import ZArith List Bool.
Import ListNotations.
From NLLaw Require Import InvesteringsaftrekCaribisch DesinvesteringBosbedrijf.

(** The conjunctive reading of lid 3 b: the asset comes to satisfy the
    description of lid 2 a and that of lid 4 a. *)
Definition lid3_b_conj (o : Overgang) : bool :=
  door_bestemming (fun s => omschrijving_2a s && omschrijving_4a s) o.

Definition lid3_2026_conj : list Gelijkstelling :=
  [ mkG 1 lid3_a; mkG 2 lid3_b_conj; mkG 3 lid3_c ].

Definition gelijkgesteld_2026_conj (o : Overgang) : bool := gelijkgesteld_met lid3_2026_conj o.

(** The investeringsaftrek taken on the goed, by kind, in cents. *)
Record AftrekPerSoort : Type := mkAftrek { af_kia : Z; af_eia_mia : Z }.

Local Open Scope Z_scope.

(** Lid 1 sees one percentage: the sum of all kinds (art. 3.40). *)
Definition af_totaal (a : AftrekPerSoort) : Z := af_kia a + af_eia_mia a.

Definition bijtelling_lid1 (gelijk : Overgang -> bool) (o : Overgang)
    (a : AftrekPerSoort) (invest wev : Z) (t : bool) : Z :=
  bijtelling gelijk o (af_totaal a) invest wev t.

(** The facts of a GoedStand as a Bedrijfsmiddel of
    [InvesteringsaftrekCaribisch], to ask art. 3.45 which aftrek it
    excludes ("ter beschikking aan derden" for lid 2, "aan niet in
    Nederland wonenden" for lid 4 a 1°). *)
Definition bm_van (s : GoedStand) : Bedrijfsmiddel := {|
  bos := st_bos s; bos_in_winst := st_bos_in_winst s; dta := st_dta s;
  overig_lid1 := false; kia_lid2 := st_derden s; tbs_buitenland := st_lid4a s;
  tbs_dta := false; onder_2500 := false; caribisch := false |}.

(** Femke, ondernemer, resident.  In 2026 she invests € 50.000 in a heat
    pump installation for her own bedrijfspand, declared an
    energie-investering (art. 3.42 lid 1, input).  KIA 28% = € 14.000
    (art. 3.41 lid 2), EIA 40% = € 20.000 (art. 3.42 lid 3). *)
Definition eigen_gebruik : GoedStand := mkGoedStand false false false false false.
Definition verhuurd_binnenland : GoedStand := mkGoedStand false false false true false.
Definition verhuurd_buitenland : GoedStand := mkGoedStand false false false true true.

Definition femke_aftrek : AftrekPerSoort := mkAftrek 1400000 2000000.

Theorem pa_femke_kia : kia_centen (bm_van eigen_gebruik) 5000000 = af_kia femke_aftrek.
Proof. reflexivity. Qed.

(** In 2027 she leases the pand with the installation mainly to a Dutch BV
    (a derde, resident).  Nothing is onttrokken; value € 40.000. *)
Definition femke_2027 : Overgang := mkOv eigen_gebruik verhuurd_binnenland false true.

(** For that destination art. 3.45 excludes the KIA (lid 2 a), not the EIA
    or MIA (lid 4 a needs a non-resident lessee). *)
Theorem pa_3_45_verhuurd_binnenland :
  uitgesloten [] KIA (bm_van verhuurd_binnenland) = true
  /\ uitgesloten [] EIA (bm_van verhuurd_binnenland) = false
  /\ uitgesloten [] MIA (bm_van verhuurd_binnenland) = false.
Proof. repeat split; reflexivity. Qed.

(** QEX 1, disjunctive reading: the whole € 34.000 percentage (68%) on
    € 40.000: € 27.200, the EIA part included. *)
Theorem pa_qex_disjunctief :
  bijtelling_lid1 gelijkgesteld_2026 femke_2027 femke_aftrek 5000000 4000000 true = 2720000.
Proof. reflexivity. Qed.

(** QEX 1, conjunctive reading: nothing, not even the KIA part. *)
Theorem pa_qex_conjunctief :
  bijtelling_lid1 gelijkgesteld_2026_conj femke_2027 femke_aftrek 5000000 4000000 true = 0.
Proof. reflexivity. Qed.

(** QEX 1, every reading: whatever rule decides which events are deemed
    vervreemdingen, lid 1 gives Femke € 0 or € 27.200, never the € 11.200
    that the KIA part (28% of € 40.000) alone would give. *)
Theorem pa_qex_elke_lezing : forall gelijk : Overgang -> bool,
  let b := bijtelling_lid1 gelijk femke_2027 femke_aftrek 5000000 4000000 true in
  (b = 0 \/ b = 2720000) /\ b <> 1120000.
Proof.
  intros gelijk b. subst b. unfold bijtelling_lid1.
  destruct (bijtelling_alles_of_niets gelijk femke_2027 (af_totaal femke_aftrek) 5000000 4000000 true)
    as [-> | ->]; cbn; split; try (left; reflexivity); try (right; reflexivity); discriminate.
Qed.

(** Each reading also fails in a case with one kind of aftrek.
    Gijs: € 500.000 installation, EIA € 200.000, no KIA (above € 398.236),
    leased to a Dutch BV in 2027 at a value of € 400.000.  The EIA was not
    excluded for that destination; disjunctively € 160.000 comes back. *)
Definition gijs_aftrek : AftrekPerSoort := mkAftrek 0 20000000.

Theorem pa_gijs_kia_nul : kia_centen (bm_van eigen_gebruik) 50000000 = af_kia gijs_aftrek.
Proof. reflexivity. Qed.

Theorem pa_gijs_disjunctief :
  bijtelling_lid1 gelijkgesteld_2026 femke_2027 gijs_aftrek 50000000 40000000 true = 16000000.
Proof. reflexivity. Qed.

(** Hanna: a € 50.000 tractor, KIA € 14.000, no EIA, leased to a Dutch
    neighbour in 2027 (value € 40.000).  The KIA would have been excluded
    for that destination; conjunctively nothing comes back. *)
Definition hanna_aftrek : AftrekPerSoort := mkAftrek 1400000 0.

Theorem pa_hanna_conjunctief :
  bijtelling_lid1 gelijkgesteld_2026_conj femke_2027 hanna_aftrek 5000000 4000000 true = 0.
Proof. reflexivity. Qed.

(** Where both exclusions apply (Iris leases Femke's installation to a
    Belgian company) both readings give the whole aftrek back, as art. 3.45
    excludes both kinds. *)
Definition iris_2027 : Overgang := mkOv eigen_gebruik verhuurd_buitenland false true.

Theorem pa_iris_beide_lezingen :
  uitgesloten [] KIA (bm_van verhuurd_buitenland) = true
  /\ uitgesloten [] EIA (bm_van verhuurd_buitenland) = true
  /\ bijtelling_lid1 gelijkgesteld_2026 iris_2027 femke_aftrek 5000000 4000000 true = 2720000
  /\ bijtelling_lid1 gelijkgesteld_2026_conj iris_2027 femke_aftrek 5000000 4000000 true = 2720000.
Proof. repeat split; reflexivity. Qed.

(** The two readings part on Femke's event: a change of destination into
    lid 2 a but not into lid 4 a. *)
Theorem pa_lezingen_verschillen :
  gelijkgesteld_2026 femke_2027 = true /\ gelijkgesteld_2026_conj femke_2027 = false.
Proof. split; reflexivity. Qed.
