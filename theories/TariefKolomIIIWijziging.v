(** * Cycle 3 (2026-12-08), GREEN: the tariff never drops below the tax at
      the top of the previous row.

    Proposed wording.  The operative sentence of art. 2.10 lid 1 is the
    header of the table (the cell over columns III and IV ends with "dat het
    in kolom I vermelde bedrag te boven gaat"); the addition goes there, in
    capitals:
      "Bij een belastbaar inkomen uit werk en woning van meer dan | maar
       niet meer dan | bedraagt de belasting het in kolom III vermelde
       bedrag, vermeerderd met het bedrag dat wordt berekend door het in
       kolom IV vermelde percentage te nemen van het gedeelte van het
       belastbare inkomen uit werk en woning dat het in kolom I vermelde
       bedrag te boven gaat, DOCH TEN MINSTE HET BEDRAG DAT DE VOORGAANDE
       REGEL VAN DE TABEL OPLEVERT BIJ EEN BELASTBAAR INKOMEN UIT WERK EN
       WONING GELIJK AAN HET IN KOLOM I VERMELDE BEDRAG"
    The same addition in the table of art. 2.10a lid 1, in the table of
    art. 2.12 (which has no leden) with "uit aanmerkelijk belang" for "uit
    werk en woning", and in art. 20a lid 1 and 20b lid 1 Wet LB 1964 with
    "belastbaar loon" (the LB tables carry the same figures; not modelled).
    Lint against the BWB XML: see docs/cycles/2026-12-08-*.md.

    The tables, the figures and the indexation of art. 10.1 stay as they
    are; column III may stay rounded down.  Only incomes in the short window
    above a boundary where the rounded table drops below the previous row's
    top are affected, and they pay at most the rounding difference (52,3
    cent at most in 2.10) more, never more than the unrounded slice tariff.

    In the model: [Z.max] with the previous row's formula at column I.
    "Voorgaande regel" is read as that row's own formula (column III plus
    column IV); for the 2026 figures the other reading (the previous row
    including its own new minimum) gives the same amount, proved below. *)

From Stdlib Require Import ZArith Lia.
From NLLaw Require Import Params2026 Box1 Kortingen Combined TariefKolomIII.
Open Scope Z_scope.

Definition tabel3_gewijzigd (g1 g2 k2 k3 p1 p2 p3 : Z) (y0 : Z) : Z :=
  let y := clamp0 y0 in
  if y <=? g1 then p1 * y
  else if y <=? g2 then Z.max (sc k2 + p2 * (y - g1)) (p1 * g1)
  else Z.max (sc k3 + p3 * (y - g2)) (sc k2 + p2 * (g2 - g1)).

Definition tabel2_gewijzigd (g1 k2 p1 p2 : Z) (y0 : Z) : Z :=
  let y := clamp0 y0 in
  if y <=? g1 then p1 * y else Z.max (sc k2 + p2 * (y - g1)) (p1 * g1).

Definition art_2_10_gewijzigd : Z -> Z :=
  tabel3_gewijzigd b1 b2 colIII_2 colIII_3 r_ib1 r_ib2 r_ib3.
Definition art_2_10a_gewijzigd : Z -> Z :=
  tabel3_gewijzigd b1_pre46 b2 colIII_2_pre46 colIII_3_pre46 r_ib1 r_ib2 r_ib3.
Definition art_2_12_gewijzigd : Z -> Z :=
  tabel2_gewijzigd b1_box2 colIII_box2 r_box2_1 r_box2_2.

(** The unrounded slice tariffs (each rate on the slice in its row). *)
Definition cont3 (g1 g2 p1 p2 p3 : Z) (y0 : Z) : Z :=
  let y := clamp0 y0 in
  p1 * Z.min y g1 + p2 * Z.max 0 (Z.min y g2 - g1) + p3 * Z.max 0 (y - g2).
Definition cont2 (g1 p1 p2 : Z) (y0 : Z) : Z :=
  let y := clamp0 y0 in p1 * Z.min y g1 + p2 * Z.max 0 (y - g1).

Ltac unfold_tarief :=
  unfold art_2_10_gewijzigd, art_2_10a_gewijzigd, art_2_12_gewijzigd,
    art_2_10, art_2_10a, art_2_12, tabel3_gewijzigd, tabel2_gewijzigd,
    tabel3, tabel2, cont3, cont2, b1_pre46, colIII_2_pre46, colIII_3_pre46,
    b1_box2, colIII_box2, r_box2_1, r_box2_2 in *;
  unfold_box1; cbv zeta in *; split_ifs.

(** ** Never below the current rule, for any figures (by construction). *)
Theorem tarief_gewijzigd_ge_huidig_3 : forall g1 g2 k2 k3 p1 p2 p3 y,
  tabel3 g1 g2 k2 k3 p1 p2 p3 y <= tabel3_gewijzigd g1 g2 k2 k3 p1 p2 p3 y.
Proof.
  intros; unfold tabel3, tabel3_gewijzigd; cbv zeta.
  destruct (_ <=? g1); [lia|]. destruct (_ <=? g2); apply Z.le_max_l.
Qed.

Theorem tarief_gewijzigd_ge_huidig_2 : forall g1 k2 p1 p2 y,
  tabel2 g1 k2 p1 p2 y <= tabel2_gewijzigd g1 k2 p1 p2 y.
Proof.
  intros; unfold tabel2, tabel2_gewijzigd; cbv zeta.
  destruct (_ <=? g1); [lia|apply Z.le_max_l].
Qed.

(** ** The QEX is resolved: Bram no longer owes less than Anna, before or
    after the premium and the credits. *)
Theorem tarief_gewijzigd_qex_2_10 :
  art_2_10_gewijzigd inkomen_anna <= art_2_10_gewijzigd inkomen_bram.
Proof. vm_compute. discriminate. Qed.

(** Bram pays exactly what Anna pays: the minimum, € 3.149,523. *)
Example tarief_gewijzigd_qex_2_10_gelijk :
  art_2_10_gewijzigd inkomen_bram = art_2_10_gewijzigd inkomen_anna /\
  art_2_10_gewijzigd inkomen_anna = art_2_10 inkomen_anna.
Proof. vm_compute. split; reflexivity. Qed.

Definition levy_gewijzigd (y : Z) : Z := art_2_10_gewijzigd y + premie y.
Definition net_gewijzigd (y : Z) : Z := levy_gewijzigd y - Z.min (kort y) (levy_gewijzigd y).

Theorem tarief_gewijzigd_qex_2_10_netto :
  net_gewijzigd inkomen_anna <= net_gewijzigd inkomen_bram.
Proof. vm_compute. discriminate. Qed.

Theorem tarief_gewijzigd_qex_2_10a :
  art_2_10a_gewijzigd (euro 41123) <= art_2_10a_gewijzigd (euro 41124) /\
  art_2_10a_gewijzigd (euro 41123) <= art_2_10a_gewijzigd (euro 41125).
Proof. vm_compute. split; discriminate. Qed.

Theorem tarief_gewijzigd_qex_2_12 :
  art_2_12_gewijzigd (euro 68843) <= art_2_12_gewijzigd (euro 68844).
Proof. vm_compute. discriminate. Qed.

(** ** In general, for the 2026 figures: more income never means less tax. *)
Theorem tarief_gewijzigd_2_10_monotoon_2026 : forall y1 y2, y1 <= y2 ->
  art_2_10_gewijzigd y1 <= art_2_10_gewijzigd y2.
Proof. intros; unfold_tarief; lia. Qed.

Theorem tarief_gewijzigd_2_10a_monotoon_2026 : forall y1 y2, y1 <= y2 ->
  art_2_10a_gewijzigd y1 <= art_2_10a_gewijzigd y2.
Proof. intros; unfold_tarief; lia. Qed.

Theorem tarief_gewijzigd_2_12_monotoon_2026 : forall y1 y2, y1 <= y2 ->
  art_2_12_gewijzigd y1 <= art_2_12_gewijzigd y2.
Proof. intros; unfold_tarief; lia. Qed.

(** ** Existing behaviour kept: outside the windows just above each
    boundary (2.10: 139 and 70 cent; 2.10a: 256 and 1 cent; 2.12: 172
    cent) the amended tax is exactly the current tax. *)
Theorem tarief_gewijzigd_2_10_gelijk_buiten_vensters : forall y,
  ~ (b1 < y < b1 + 140) -> ~ (b2 < y < b2 + 71) ->
  art_2_10_gewijzigd y = art_2_10 y.
Proof. intros; unfold_tarief; lia. Qed.

Theorem tarief_gewijzigd_2_10a_gelijk_buiten_vensters : forall y,
  ~ (b1_pre46 < y < b1_pre46 + 257) -> ~ (b2 < y < b2 + 2) ->
  art_2_10a_gewijzigd y = art_2_10a y.
Proof. intros; unfold_tarief; lia. Qed.

Theorem tarief_gewijzigd_2_12_gelijk_buiten_venster : forall y,
  ~ (b1_box2 < y < b1_box2 + 173) ->
  art_2_12_gewijzigd y = art_2_12 y.
Proof. intros; unfold_tarief; lia. Qed.

(** The windows are tight: inside them the amended rule does change the
    outcome (it is the fix, not a no-op). *)
Example tarief_gewijzigd_2_10_wijkt_af_in_venster :
  art_2_10 (b1 + 139) < art_2_10_gewijzigd (b1 + 139) /\
  art_2_10 (b2 + 70) < art_2_10_gewijzigd (b2 + 70).
Proof. vm_compute. split; reflexivity. Qed.

(** ** The extra tax is at most the rounding difference of column III. *)
Theorem tarief_gewijzigd_2_10_meer_begrensd : forall y,
  0 <= art_2_10_gewijzigd y - art_2_10 y < r_ib1 * b1 - sc colIII_2.
Proof. intros; unfold_tarief; lia. Qed.

Theorem tarief_gewijzigd_2_10a_meer_begrensd : forall y,
  0 <= art_2_10a_gewijzigd y - art_2_10a y < r_ib1 * b1_pre46 - sc colIII_2_pre46.
Proof. intros; unfold_tarief; lia. Qed.

Theorem tarief_gewijzigd_2_12_meer_begrensd : forall y,
  0 <= art_2_12_gewijzigd y - art_2_12 y < r_box2_1 * b1_box2 - sc colIII_box2.
Proof. intros; unfold_tarief; lia. Qed.

(** ** Never above the unrounded slice tariff (which is what column III is
    meant to reproduce), so the fix cannot overcharge. *)
Lemma ib_cont_is_cont3 : forall y, ib_cont y = cont3 b1 b2 r_ib1 r_ib2 r_ib3 y.
Proof. reflexivity. Qed.

Theorem tarief_gewijzigd_2_10_niet_boven_ongerond : forall y,
  art_2_10_gewijzigd y <= ib_cont y.
Proof. intros; unfold ib_cont; unfold_tarief; lia. Qed.

Theorem tarief_gewijzigd_2_10a_niet_boven_ongerond : forall y,
  art_2_10a_gewijzigd y <= cont3 b1_pre46 b2 r_ib1 r_ib2 r_ib3 y.
Proof. intros; unfold_tarief; lia. Qed.

Theorem tarief_gewijzigd_2_12_niet_boven_ongerond : forall y,
  art_2_12_gewijzigd y <= cont2 b1_box2 r_box2_1 r_box2_2 y.
Proof. intros; unfold_tarief; lia. Qed.

(** ** The two readings of "de voorgaande regel" agree for 2026: the
    minimum for row 3 is the same whether row 2 is taken with or without
    its own new minimum. *)
Theorem tarief_gewijzigd_lezingen_gelijk_2026 :
  Z.max (sc colIII_2 + r_ib2 * (b2 - b1)) (r_ib1 * b1)
    = sc colIII_2 + r_ib2 * (b2 - b1) /\
  Z.max (sc colIII_2_pre46 + r_ib2 * (b2 - b1_pre46)) (r_ib1 * b1_pre46)
    = sc colIII_2_pre46 + r_ib2 * (b2 - b1_pre46).
Proof. vm_compute. split; reflexivity. Qed.
