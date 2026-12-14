(** * Literal schema of a Wet IB 2001 tariff table ("bedraagt de belasting
      het in kolom III vermelde bedrag, vermeerderd met [...] het in kolom IV
      vermelde percentage [...] van het gedeelte [...] dat het in kolom I
      vermelde bedrag te boven gaat"), the cycle-3 amendment of it, and the
      unrounded slice tariff.  Used by art. 2.10, 2.10a and 2.12 in
      [TariefKolomIII] (Red) and [TariefKolomIIIWijziging] (Green).

    [g1], [g2]: column II of rows 1 and 2 (= column I of rows 2 and 3);
    [k2], [k3]: column III (cents); [p1..p3]: column IV (per 100 000).
    Results in scaled units (1/100 000 cent), as in [Box1]. *)

From Stdlib Require Import ZArith Lia.
From NLLaw Require Import Params2026 Box1.
Open Scope Z_scope.

(** ** The current text, three rows and two rows. *)
Definition tabel3 (g1 g2 k2 k3 p1 p2 p3 : Z) (y0 : Z) : Z :=
  let y := clamp0 y0 in
  if y <=? g1 then p1 * y
  else if y <=? g2 then sc k2 + p2 * (y - g1)
  else sc k3 + p3 * (y - g2).

Definition tabel2 (g1 k2 p1 p2 : Z) (y0 : Z) : Z :=
  let y := clamp0 y0 in
  if y <=? g1 then p1 * y else sc k2 + p2 * (y - g1).

(** ** Cycle 3 amendment: "doch ten minste het bedrag dat de voorgaande
    regel van de tabel oplevert bij een [...] inkomen [...] gelijk aan het in
    kolom I vermelde bedrag". *)
Definition tabel3_gewijzigd (g1 g2 k2 k3 p1 p2 p3 : Z) (y0 : Z) : Z :=
  let y := clamp0 y0 in
  if y <=? g1 then p1 * y
  else if y <=? g2 then Z.max (sc k2 + p2 * (y - g1)) (p1 * g1)
  else Z.max (sc k3 + p3 * (y - g2)) (sc k2 + p2 * (g2 - g1)).

Definition tabel2_gewijzigd (g1 k2 p1 p2 : Z) (y0 : Z) : Z :=
  let y := clamp0 y0 in
  if y <=? g1 then p1 * y else Z.max (sc k2 + p2 * (y - g1)) (p1 * g1).

(** The unrounded slice tariffs (each rate on the slice in its row). *)
Definition cont3 (g1 g2 p1 p2 p3 : Z) (y0 : Z) : Z :=
  let y := clamp0 y0 in
  p1 * Z.min y g1 + p2 * Z.max 0 (Z.min y g2 - g1) + p3 * Z.max 0 (y - g2).
Definition cont2 (g1 p1 p2 : Z) (y0 : Z) : Z :=
  let y := clamp0 y0 in p1 * Z.min y g1 + p2 * Z.max 0 (y - g1).

(** ** Generic monotonicity of the amended schema.  It needs only
    non-negative rates and ordered limits, plus, for three rows, that the
    top of row 2 is not below the top of row 1 (true of any sensible table;
    checked for the 2026 figures by computation).  Column III may be
    anything, rounded or not. *)
Lemma mul_mono_nonneg : forall p a b, 0 <= p -> a <= b -> p * a <= p * b.
Proof. intros; apply Z.mul_le_mono_nonneg_l; lia. Qed.

Theorem tabel3_gewijzigd_monotoon : forall g1 g2 k2 k3 p1 p2 p3,
  0 <= g1 <= g2 -> 0 <= p1 -> 0 <= p2 -> 0 <= p3 ->
  p1 * g1 <= sc k2 + p2 * (g2 - g1) ->
  forall y1 y2, y1 <= y2 ->
  tabel3_gewijzigd g1 g2 k2 k3 p1 p2 p3 y1 <= tabel3_gewijzigd g1 g2 k2 k3 p1 p2 p3 y2.
Proof.
  intros g1 g2 k2 k3 p1 p2 p3 Hg H1 H2 H3 Hk y1 y2 Hy.
  unfold tabel3_gewijzigd, clamp0; cbv zeta.
  set (a := Z.max 0 y1); set (b := Z.max 0 y2).
  assert (Hab : a <= b) by lia. assert (Ha : 0 <= a) by lia.
  pose proof (mul_mono_nonneg p1 a b H1 Hab).
  pose proof (mul_mono_nonneg p2 (a - g1) (b - g1) H2 ltac:(lia)).
  pose proof (mul_mono_nonneg p3 (a - g2) (b - g2) H3 ltac:(lia)).
  destruct (Z.leb_spec a g1), (Z.leb_spec b g1), (Z.leb_spec a g2), (Z.leb_spec b g2); try lia.
  all: try (pose proof (mul_mono_nonneg p1 b g1 H1 ltac:(lia))).
  all: try (pose proof (mul_mono_nonneg p1 a g1 H1 ltac:(lia))).
  all: try (pose proof (mul_mono_nonneg p2 (a - g1) (g2 - g1) H2 ltac:(lia))).
  all: lia.
Qed.

Theorem tabel2_gewijzigd_monotoon : forall g1 k2 p1 p2,
  0 <= g1 -> 0 <= p1 -> 0 <= p2 ->
  forall y1 y2, y1 <= y2 ->
  tabel2_gewijzigd g1 k2 p1 p2 y1 <= tabel2_gewijzigd g1 k2 p1 p2 y2.
Proof.
  intros g1 k2 p1 p2 Hg H1 H2 y1 y2 Hy.
  unfold tabel2_gewijzigd, clamp0; cbv zeta.
  set (a := Z.max 0 y1); set (b := Z.max 0 y2).
  assert (Hab : a <= b) by lia. assert (Ha : 0 <= a) by lia.
  pose proof (mul_mono_nonneg p1 a b H1 Hab).
  pose proof (mul_mono_nonneg p2 (a - g1) (b - g1) H2 ltac:(lia)).
  destruct (Z.leb_spec a g1), (Z.leb_spec b g1); try lia.
  all: try (pose proof (mul_mono_nonneg p1 a g1 H1 ltac:(lia))).
  all: lia.
Qed.
