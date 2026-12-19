(** * Cycle 14 (2026-12-19), RED: art. 10.1 lid 1 Wet IB 2001 cites
      "6.17, vierde lid" for the annual inflation indexation, but lid 4 of
      art. 6.17 contains no euro amount.  The three income thresholds of
      the extra-gezinshulp table stand in lid 3.

    Statute (official consolidated XML in sources/, BWBR0011353, versions
    2026-01-01_1 and 2026-02-21_0, same text; extracts, year table and the
    amending acts in
    sources/IB2001_art10.1_6.17_inflatiecorrectie_2009-2026.txt):

      art. 10.1 lid 1: "Bij het begin van het kalenderjaar worden de in de
        artikelen 2.10, 2.10a, 2.12, 3.15, eerste lid, 3.41, 3.42, 3.47,
        3.77, 3.87, 3.125, 3.126a, 3.127, tweede lid, 3.129, 3.133, 4.17a,
        5.3, 5.5, 5.10,5.13, 6.17, vierde lid, 6.20, 8.11, tweede lid,
        eerste volzin, onderdeel a, 8.14a, 8.16a, 8.17, 8.18, 9.4, 9.4a en
        10.7 vermelde bedragen, het in artikel 8.10, tweede lid,
        eerstvermelde bedrag, het in artikel 8.11, tweede lid, eerste
        volzin, onderdeel b, als tweede vermelde bedrag en het in artikel
        8.11, tweede lid, eerste volzin, onderdeel c, als tweede vermelde
        bedrag bij ministeriële regeling vervangen door andere.  Deze
        bedragen worden berekend door de te vervangen bedragen te
        vermenigvuldigen met de tabelcorrectiefactor en vervolgens de
        nodig geachte afronding aan te brengen."
      art. 6.17 lid 3: gezinshulp is extra for so far as the expenses
        exceed the amount that follows from the table.  2026 thresholds
        € 39.701 / € 59.549 / € 79.387, percentages 0% / 1% / 2% / 3% of
        the verzamelinkomen before persoonsgebonden aftrek.
      lid 4: if the taxpayer has a partner for the whole year, the
        gezinshulp expenses are added together and lid 3 uses the joint
        verzamelinkomen.  No euro amount.
      lid 5: extra gezinshulp only in so far as dated invoices show it.
      lid 6: € 0,23 per kilometre by car, not a taxi.
      lid 7: € 925 per year for the travel of lid 1 onderdeel c.

    The defect.  Art. 10.1 lid 1 replaces the amounts mentioned in, among
    others, "6.17, vierde lid".  Lid 4 mentions none, so that mandate
    changes nothing, whatever the tabelcorrectiefactor.  The three
    thresholds that the table of lid 3 uses are not in the list.  From
    2009 through 2024 the same sentence cited "6.17, derde lid".
    Stb. 2024, 434 art. I onderdeel S replaced that citation with
    "vierde lid" on 1 January 2025, while onderdeel M of the same Act
    did not renumber lid 3: it inserted a new lid 7 and renumbered
    lids 7 to 9 as 8 to 10.

    The published 2026 table is nevertheless the indexed one: Stcrt. 2025,
    40487 art. I onderdeel X replaced it, and the toelichting records
    that art. 10.1 lid 1 "evident per abuis" cites lid 4.  The QEX is
    the gap between the 2025 table, which a replacement of the amounts
    of lid 4 would leave standing, and the 2026 table.

    Abstractions, stated.  The ten leden of art. 6.17 are a table of the
    euro amounts each lid mentions; that table is a reading of the
    official text (Rocq does not check it against the XML).  Distances
    in lid 1 (100 meter, 10 kilometer) are not euro amounts.  The
    tabelcorrectiefactor and the rounding of lid 1 are any function on
    the amounts of the cited lid: vacuity does not depend on the factor.
    The percentage of lid 3 is applied to the verzamelinkomen in cents
    and divided by 100; the statute states no separate rounding, and
    for the QEX the division is exact.  "Gedurende het gehele jaar een
    partner" and the invoices of lid 5 are inputs.  Lid 4's second
    sentence (art. 2.17 lid 7) is folded into that partner input.  The
    other articles of art. 10.1 lid 1 are a list of citations, left
    unchanged by a correction of the 6.17 lid number.  Not modelled:
    the rest of afdeling 6.5, and the set-off of the persoonsgebonden
    aftrek against the income. *)

From Stdlib Require Import ZArith List Bool Lia PeanoNat String.
Import ListNotations.
From NLLaw Require Import Params2026.
Local Open Scope Z_scope.

(** One lid of art. 6.17: its number, and the euro amounts it mentions,
    in cents. *)
Record IgLid : Type := mkIgLid {
  ig_lidnr : nat;
  ig_bedragen : list Z
}.

(** Art. 6.17 as in force in 2026: ten leden.  Lid 3 has the three
    thresholds of the table (each printed twice).  Lid 4 has none.
    Lid 6 has € 0,23.  Lid 7 has € 925. *)
Definition ig_617_2026 : list IgLid :=
  [ mkIgLid 1%nat []
  ; mkIgLid 2%nat []
  ; mkIgLid 3%nat [euro 39701; euro 59549; euro 79387]
  ; mkIgLid 4%nat []
  ; mkIgLid 5%nat []
  ; mkIgLid 6%nat [23]
  ; mkIgLid 7%nat [euro 925]
  ; mkIgLid 8%nat []
  ; mkIgLid 9%nat []
  ; mkIgLid 10%nat []
  ].

Fixpoint ig_zoek (n : nat) (leden : list IgLid) : list Z :=
  match leden with
  | [] => []
  | l :: rest =>
      if Nat.eqb (ig_lidnr l) n then ig_bedragen l else ig_zoek n rest
  end.

Definition ig_bedragen_van (leden : list IgLid) (n : nat) : list Z :=
  ig_zoek n leden.

(** Art. 10.1 lid 1 as written: the citation of art. 6.17 is lid 4. *)
Definition ig_101_lid_van_617 : nat := 4%nat.

(** The other citations of art. 10.1 lid 1, as printed.  The 6.17 entry
    is kept apart, because that is the citation the defect sits in. *)
Definition ig_101_overige : list string :=
  [ "2.10"%string; "2.10a"%string; "2.12"%string; "3.15, eerste lid"%string
  ; "3.41"%string; "3.42"%string; "3.47"%string; "3.77"%string; "3.87"%string
  ; "3.125"%string; "3.126a"%string; "3.127, tweede lid"%string; "3.129"%string
  ; "3.133"%string; "4.17a"%string; "5.3"%string; "5.5"%string; "5.10"%string
  ; "5.13"%string; "6.20"%string
  ; "8.11, tweede lid, eerste volzin, onderdeel a"%string
  ; "8.14a"%string; "8.16a"%string; "8.17"%string; "8.18"%string
  ; "9.4"%string; "9.4a"%string; "10.7"%string
  ; "8.10, tweede lid, eerstvermelde bedrag"%string
  ; "8.11, tweede lid, eerste volzin, onderdeel b, als tweede vermelde bedrag"%string
  ; "8.11, tweede lid, eerste volzin, onderdeel c, als tweede vermelde bedrag"%string
  ].

(** Replace every amount by [f] of that amount: the multiplication by the
    tabelcorrectiefactor and the rounding, as any function on cents. *)
Definition ig_indexeer (f : Z -> Z) (bs : list Z) : list Z := map f bs.

(** The amounts art. 10.1 lid 1 replaces in art. 6.17, once the cited lid
    is known.  The printed rule is lid 4; the amended rule of
    [InflatiecorrectieGezinshulpWijziging] is lid 3. *)
Definition ig_101_bedragen_met (lid : nat) (leden : list IgLid) : list Z :=
  ig_bedragen_van leden lid.

(** The amounts art. 10.1 lid 1 as written replaces in art. 6.17. *)
Definition ig_101_bedragen (leden : list IgLid) : list Z :=
  ig_101_bedragen_met ig_101_lid_van_617 leden.

(** ** The table of art. 6.17 lid 3. *)

Record IgTabel : Type := mkIgTabel {
  ig_d1 : Z;  (* "niet meer dan" the first threshold: 0% *)
  ig_d2 : Z;  (* then 1% up to the second *)
  ig_d3 : Z   (* then 2% up to the third; above it 3% *)
}.

(** 2025 table, BWBR0011353 2025-01-01_0 and Stcrt. 2024, 38492.
    The third threshold is € 78.189, not € 78.198. *)
Definition ig_tabel_2025 : IgTabel :=
  mkIgTabel (euro 39102) (euro 58650) (euro 78189).

(** 2026 table, as printed after Stcrt. 2025, 40487. *)
Definition ig_tabel_2026 : IgTabel :=
  mkIgTabel (euro 39701) (euro 59549) (euro 79387).

Definition ig_pct (t : IgTabel) (vi : Z) : Z :=
  if vi <=? ig_d1 t then 0
  else if vi <=? ig_d2 t then 1
  else if vi <=? ig_d3 t then 2
  else 3.

(** "het in deze kolom vermelde percentage van het verzamelinkomen". *)
Definition ig_drempel (t : IgTabel) (vi : Z) : Z :=
  vi * ig_pct t vi / 100.

(** At or below the first threshold the percentage is 0, so the drempel
    is 0.  Above it and at or below the second, the percentage is 1. *)
Lemma ig_pct_tot_d1 : forall t vi,
  vi <= ig_d1 t -> ig_pct t vi = 0.
Proof.
  intros t vi H. unfold ig_pct.
  assert ((vi <=? ig_d1 t) = true) as -> by (apply Z.leb_le; exact H).
  reflexivity.
Qed.

Lemma ig_pct_tot_d2 : forall t vi,
  ig_d1 t < vi -> vi <= ig_d2 t -> ig_pct t vi = 1.
Proof.
  intros t vi H1 H2. unfold ig_pct.
  assert ((vi <=? ig_d1 t) = false) as ->.
  { apply Z.leb_gt. exact H1. }
  assert ((vi <=? ig_d2 t) = true) as -> by (apply Z.leb_le; exact H2).
  reflexivity.
Qed.

Lemma ig_drempel_tot_d1 : forall t vi,
  vi <= ig_d1 t -> ig_drempel t vi = 0.
Proof.
  intros t vi H. unfold ig_drempel. rewrite (ig_pct_tot_d1 t vi H).
  rewrite Z.mul_0_r. reflexivity.
Qed.

(** Extra gezinshulp: expenses above the drempel, not below nihil. *)
Definition ig_extra (t : IgTabel) (vi uitgaven : Z) : Z :=
  Z.max 0 (uitgaven - ig_drempel t vi).

(** The facts of a case.  [ig_partner_heel] is lid 4 (and its second
    sentence).  [ig_facturen] is lid 5. *)
Record IgGeval : Type := mkIgGeval {
  ig_vi : Z;
  ig_uitgaven : Z;
  ig_partner_heel : bool;
  ig_partner_vi : Z;
  ig_partner_uitgaven : Z;
  ig_facturen : bool
}.

Definition ig_maatstaf_vi (g : IgGeval) : Z :=
  if ig_partner_heel g then ig_vi g + ig_partner_vi g else ig_vi g.

Definition ig_maatstaf_uitgaven (g : IgGeval) : Z :=
  if ig_partner_heel g
  then ig_uitgaven g + ig_partner_uitgaven g
  else ig_uitgaven g.

(** Deductible extra gezinshulp under a given lid 3 table. *)
Definition ig_aftrek (t : IgTabel) (g : IgGeval) : Z :=
  if ig_facturen g
  then ig_extra t (ig_maatstaf_vi g) (ig_maatstaf_uitgaven g)
  else 0.

(** ** The table of leden: ten leden, the amounts as printed. *)

Theorem ig_tien_leden : List.length ig_617_2026 = 10%nat.
Proof. reflexivity. Qed.

Theorem ig_lid3_drie_drempels :
  ig_bedragen_van ig_617_2026 3%nat = [euro 39701; euro 59549; euro 79387].
Proof. reflexivity. Qed.

Theorem ig_lid4_geen_bedragen : ig_bedragen_van ig_617_2026 4%nat = [].
Proof. reflexivity. Qed.

Theorem ig_lid6_023 : ig_bedragen_van ig_617_2026 6%nat = [23].
Proof. reflexivity. Qed.

Theorem ig_lid7_925 : ig_bedragen_van ig_617_2026 7%nat = [euro 925].
Proof. reflexivity. Qed.

Theorem ig_lid1_geen_euro : ig_bedragen_van ig_617_2026 1%nat = [].
Proof. reflexivity. Qed.

(** ** Vacuity.  Indexing the amounts of lid 4 changes nothing, for every
    function on cents: there is no amount to replace. *)

(** A lid with no euro amount is left unchanged by every function on
    cents: there is nothing to replace. *)
Lemma ig_vacuous_van_leeg : forall f leden n,
  ig_bedragen_van leden n = [] ->
  ig_indexeer f (ig_bedragen_van leden n) = ig_bedragen_van leden n.
Proof. intros f leden n H. rewrite H. reflexivity. Qed.

Lemma ig_101_bedragen_is_met : forall leden,
  ig_101_bedragen leden = ig_101_bedragen_met ig_101_lid_van_617 leden.
Proof. intros leden. reflexivity. Qed.

Theorem ig_lid4_vacuous : forall f,
  ig_indexeer f (ig_bedragen_van ig_617_2026 4%nat)
  = ig_bedragen_van ig_617_2026 4%nat.
Proof. intros f. apply ig_vacuous_van_leeg. reflexivity. Qed.

Theorem ig_101_indexeert_niets : forall f,
  ig_indexeer f (ig_101_bedragen ig_617_2026) = [].
Proof. intros f. rewrite ig_101_bedragen_is_met. reflexivity. Qed.

(** Art. 10.1 lid 1 as written cites lid 4, not lid 3, so it does not
    replace the three thresholds of the extra-gezinshulp table. *)

Theorem ig_101_verwijst_lid4 : ig_101_lid_van_617 = 4%nat.
Proof. reflexivity. Qed.

Theorem ig_101_niet_lid3 : ig_101_lid_van_617 <> 3%nat.
Proof. discriminate. Qed.

Theorem ig_101_laat_lid3_staan :
  ig_101_bedragen ig_617_2026 <> ig_bedragen_van ig_617_2026 3%nat.
Proof. discriminate. Qed.

(** Indexing lid 3 would replace three amounts; indexing the cited lid
    replaces none. *)
Theorem ig_lid3_wel_bedragen :
  List.length (ig_bedragen_van ig_617_2026 3%nat) = 3%nat.
Proof. reflexivity. Qed.

(** ** The QEX.  A single taxpayer in 2026, no partner, verzamelinkomen
    before persoonsgebonden aftrek € 39.500, documented gezinshulp
    expenses € 1.000.  Under the 2025 table € 39.500 is above € 39.102
    and not above € 58.650, so the drempel is 1% = € 395 and € 605 is
    extra.  Under the 2026 table € 39.500 is not above € 39.701, so the
    drempel is 0% and € 1.000 is extra. *)

Definition ig_qex : IgGeval :=
  mkIgGeval (euro 39500) (euro 1000) false 0 0 true.

Theorem ig_qex_pct_2025 : ig_pct ig_tabel_2025 (euro 39500) = 1.
Proof. vm_compute. reflexivity. Qed.

Theorem ig_qex_pct_2026 : ig_pct ig_tabel_2026 (euro 39500) = 0.
Proof. vm_compute. reflexivity. Qed.

Theorem ig_qex_drempel_2025 : ig_drempel ig_tabel_2025 (euro 39500) = euro 395.
Proof. vm_compute. reflexivity. Qed.

Theorem ig_qex_drempel_2026 : ig_drempel ig_tabel_2026 (euro 39500) = 0.
Proof. vm_compute. reflexivity. Qed.

Theorem ig_qex_2025 : ig_aftrek ig_tabel_2025 ig_qex = euro 605.
Proof. vm_compute. reflexivity. Qed.

Theorem ig_qex_2026 : ig_aftrek ig_tabel_2026 ig_qex = euro 1000.
Proof. vm_compute. reflexivity. Qed.

Theorem ig_qex_kloof :
  ig_aftrek ig_tabel_2026 ig_qex - ig_aftrek ig_tabel_2025 ig_qex = euro 395.
Proof. vm_compute. reflexivity. Qed.

(** Without the invoices of lid 5 nothing is taken into account. *)
Theorem ig_qex_zonder_facturen :
  ig_aftrek ig_tabel_2026
    (mkIgGeval (euro 39500) (euro 1000) false 0 0 false) = 0.
Proof. vm_compute. reflexivity. Qed.
