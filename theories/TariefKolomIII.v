(** * Cycle 3 (2026-12-08), RED: art. 2.10 lid 1, 2.10a lid 1 and 2.12 Wet IB
      2001: one euro more income, less tax.

    Statute (official consolidated XML in sources/, BWBR0011353,
    version 2026-01-01_1; same text in 2026-02-21_0), art. 2.10 lid 1:
      "Bij een belastbaar inkomen uit werk en woning van meer dan [kolom I]
       maar niet meer dan [kolom II] bedraagt de belasting het in kolom III
       vermelde bedrag, vermeerderd met het bedrag dat wordt berekend door het
       in kolom IV vermelde percentage te nemen van het gedeelte van het
       belastbare inkomen uit werk en woning dat het in kolom I vermelde
       bedrag te boven gaat"
         I        | II       | III      | IV
         -        | € 38.883 | –        | 8,10%
         € 38.883 | € 78.426 | € 3.149  | 37,56%
         € 78.426 | –        | € 18.001 | 49,50%
    Art. 2.10a lid 1 (born before 1946): same sentence, rows
      (- , 41.123, -, 8,10%), (41.123, 78.426, 3.330, 37,56%),
      (78.426, -, 17.341, 49,50%).
    Art. 2.12 (box 2): same sentence with "aanmerkelijk belang", rows
      (–, 68.843, –, 24,5%), (68.843, –, 16.866, 31%).

    The defect.  Column III should be the tax at the top of the previous
    row (Belastingplan 2026, art. XLVI, Stb. 2025, 444: the column III
    amounts are to be "de bedragen die [...] voortvloeien uit de [...] in de
    kolommen I en II van die tabellen vermelde bedragen en de in kolom IV
    van die tabel vermelde percentages").  The printed amounts are that
    value ROUNDED DOWN to whole euros (8,10% x 38.883 = 3.149,523, printed
    3.149).  So at each row boundary the literal tariff drops, and a
    taxpayer with one euro more taxable income owes less tax.

    Faithful encoding: [tabel3] / [tabel2] are the literal sentence with
    the row selected by "meer dan [I] maar niet meer dan [II]", in scaled
    units (1/100 000 cent), exactly as [Box1.ib_box1]; [art_2_10] IS
    [ib_box1] (proved below).  Incomes in the QEX are whole euros, so any
    rounding of the income to whole euros changes nothing.  Lid 2 of 2.10
    and 2.10a (grondslagverminderende posten) is not modelled; it adds to
    "het op basis van het eerste lid bepaalde bedrag" and so inherits the
    dip. *)

From Stdlib Require Import ZArith Lia.
From NLLaw Require Import Params2026 Box1 Kortingen Combined.
Open Scope Z_scope.

(** ** The literal schema of the tables, three rows and two rows.
    [g1], [g2]: column II of rows 1 and 2 (= column I of rows 2 and 3);
    [k2], [k3]: column III (cents); [p1..p3]: column IV (per 100 000). *)
Definition tabel3 (g1 g2 k2 k3 p1 p2 p3 : Z) (y0 : Z) : Z :=
  let y := clamp0 y0 in
  if y <=? g1 then p1 * y
  else if y <=? g2 then sc k2 + p2 * (y - g1)
  else sc k3 + p3 * (y - g2).

Definition tabel2 (g1 k2 p1 p2 : Z) (y0 : Z) : Z :=
  let y := clamp0 y0 in
  if y <=? g1 then p1 * y else sc k2 + p2 * (y - g1).

(** Box 2 figures, art. 2.12, 2026. *)
Definition b1_box2     : Z := euro 68843.
Definition colIII_box2 : Z := euro 16866.
Definition r_box2_1    : Z := 24500.   (* 24,5% *)
Definition r_box2_2    : Z := 31000.   (* 31%   *)

Definition art_2_10  : Z -> Z := tabel3 b1 b2 colIII_2 colIII_3 r_ib1 r_ib2 r_ib3.
Definition art_2_10a : Z -> Z :=
  tabel3 b1_pre46 b2 colIII_2_pre46 colIII_3_pre46 r_ib1 r_ib2 r_ib3.
Definition art_2_12  : Z -> Z := tabel2 b1_box2 colIII_box2 r_box2_1 r_box2_2.

(** The schema is the repository's existing model of art. 2.10. *)
Lemma art_2_10_is_ib_box1 : forall y, art_2_10 y = ib_box1 y.
Proof. reflexivity. Qed.

(** ** Root cause: every column III amount is below the tax at the top of
    the previous row (by 52,3 / 35,08 / 96,3 / 0,68 / 53,5 cent). *)
Theorem kolomIII_onder_vorige_regel_2026 :
  sc colIII_2 < r_ib1 * b1 /\
  sc colIII_3 < sc colIII_2 + r_ib2 * (b2 - b1) /\
  sc colIII_2_pre46 < r_ib1 * b1_pre46 /\
  sc colIII_3_pre46 < sc colIII_2_pre46 + r_ib2 * (b2 - b1_pre46) /\
  sc colIII_box2 < r_box2_1 * b1_box2.
Proof. vm_compute. repeat split; reflexivity. Qed.

(** ** QEX.  Anna and Bram, both born after 1945, below AOW age, wages
    only, no deductions.  Anna's taxable box-1 income is € 38.883, Bram's
    € 38.884.  Bram owes 14,74 cent LESS box-1 tax. *)
Definition inkomen_anna : Z := euro 38883.
Definition inkomen_bram : Z := euro 38884.

Theorem qex_2_10_bram_betaalt_minder :
  art_2_10 inkomen_bram < art_2_10 inkomen_anna.
Proof. vm_compute. reflexivity. Qed.

Example qex_2_10_verschil :
  art_2_10 inkomen_anna - art_2_10 inkomen_bram = 1474000.  (* 14,74 cent *)
Proof. vm_compute. reflexivity. Qed.

(** It survives the premium (capped at b1) and both credits: Bram's net
    box-1 amount after AHK and arbeidskorting (Combined.net) is also lower. *)
Theorem qex_2_10_netto_ook_lager :
  net inkomen_bram < net inkomen_anna.
Proof. vm_compute. reflexivity. Qed.

(** Not just one cent: on the whole interval of 1 to 139 cent above
    € 38.883 the tax is below the tax at € 38.883, and likewise 1 to 70
    cent above € 78.426. *)
Theorem huidig_2_10_daling_na_b1 : forall d, 0 < d < 140 ->
  art_2_10 (b1 + d) < art_2_10 b1.
Proof.
  intros d Hd. unfold art_2_10, tabel3; unfold_box1; cbv zeta; split_ifs; lia.
Qed.

Theorem huidig_2_10_daling_na_b2 : forall d, 0 < d < 71 ->
  art_2_10 (b2 + d) < art_2_10 b2.
Proof.
  intros d Hd. unfold art_2_10, tabel3; unfold_box1; cbv zeta; split_ifs; lia.
Qed.

(** Art. 2.10a: a pensioner born before 1946 with € 41.124 or € 41.125
    owes less than one with € 41.123 (58,74 and 21,18 cent less). *)
Theorem qex_2_10a_meer_inkomen_minder_belasting :
  art_2_10a (euro 41124) < art_2_10a (euro 41123) /\
  art_2_10a (euro 41125) < art_2_10a (euro 41123).
Proof. vm_compute. split; reflexivity. Qed.

Example qex_2_10a_verschil :
  art_2_10a (euro 41123) - art_2_10a (euro 41124) = 5874000.  (* 58,74 cent *)
Proof. vm_compute. reflexivity. Qed.

(** Art. 2.12: box 2 income € 68.844 owes 22,5 cent less than € 68.843. *)
Theorem qex_2_12_meer_inkomen_minder_belasting :
  art_2_12 (euro 68844) < art_2_12 (euro 68843).
Proof. vm_compute. reflexivity. Qed.

Example qex_2_12_verschil :
  art_2_12 (euro 68843) - art_2_12 (euro 68844) = 2250000.  (* 22,5 cent *)
Proof. vm_compute. reflexivity. Qed.
