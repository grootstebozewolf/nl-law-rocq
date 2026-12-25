(** * Cycle 20 (2026-12-25), RED: art. 3.41 lid 2 Wet IB 2001, the
      kleinschaligheidsinvesteringsaftrek drops from € 0,956 to € 0 when the
      investeringsbedrag passes € 398.236.

    Statute (official consolidated XML in sources/, BWBR0011353 2026-01-01_1;
    same table in 2026-02-21_0; version history in
    sources/IB2001_art3.41_kia_afbouw_2010-2026.txt):

      art. 3.41 lid 1: "Indien in een kalenderjaar wordt geïnvesteerd in
        bedrijfsmiddelen, en de belastingplichtige daarvoor bij de aangifte
        kiest, wordt een per onderneming op de voet van het tweede lid
        berekende kleinschaligheidsinvesteringsaftrek ten laste gebracht van
        de winst over dat jaar."
      art. 3.41 lid 2: "Bij een investeringsbedrag in een kalenderjaar van:
        meer dan maar niet meer dan bedraagt de
        kleinschaligheidsinvesteringsaftrek
          –          € 2.900     € 0
          € 2.900    € 71.683    28% van het investeringsbedrag
          € 71.683   € 132.746   € 20.072
          € 132.746  € 398.236   € 20.072 verminderd met 7,56% van het
                                 gedeelte van het investeringsbedrag dat de
                                 € 132.746 te boven gaat
          € 398.236  –           € 0"

    The phase-out row does not reach nihil at its own end.  At € 398.236 it
    gives € 20.072 − 7,56% × (€ 398.236 − € 132.746) = € 20.072 −
    € 20.071,044 = € 0,956.  One euro more falls in the last row, which gives
    € 0.  So a larger investeringsbedrag gives a smaller deduction, and it
    stays smaller until the formula of the phase-out row would reach nihil,
    about € 12,65 above € 398.236.

    The table is encoded by the existing [kia_2026] of
    InvesteringsaftrekCaribisch.v (investeringsbedrag in cents, result in
    units of 1/10 000 cent, [S_kia] units = 1 cent).  [kaf_tabel] below is
    that function, restated so that the Red file names the current text; the
    equality is proved.

    Scope: one onderneming, not part of a samenwerkingsverband (lid 3), the
    taxpayer chooses the KIA (lid 1), and the investeringsbedrag is the one
    of lid 2.  Nothing open-textured is decided here: the investeringsbedrag
    is an input. *)

From Stdlib Require Import ZArith Lia.
From NLLaw Require Import InvesteringsaftrekCaribisch.

Local Open Scope Z_scope.

(** The rows up to € 132.746, shared by the current and the proposed
    table: € 0, 28%, and the flat € 20.072. *)
Definition kaf_onder (i : Z) : Z :=
  if i <=? 290000 then 0
  else if i <=? 7168300 then i * 2800
  else 2007200 * S_kia.

(** The formula of the phase-out row, read on past € 398.236.  It is not a
    rule of the current text above that amount; it is used only to say
    where the phase-out would reach nihil. *)
Definition kaf_formule (i : Z) : Z :=
  2007200 * S_kia - (i - 13274600) * 756.

(** The table of art. 3.41 lid 2 (2026), as written. *)
Definition kaf_tabel (i : Z) : Z :=
  if i <=? 13274600 then kaf_onder i
  else if i <=? 39823600 then kaf_formule i
  else 0.

Theorem kaf_tabel_is_kia_2026 : forall i, kaf_tabel i = kia_2026 i.
Proof.
  intros i. unfold kaf_tabel, kaf_onder, kaf_formule, kia_2026.
  destruct (i <=? 290000) eqn:E1.
  { apply Z.leb_le in E1.
    assert (E2 : (i <=? 7168300) = true) by (apply Z.leb_le; lia).
    assert (E3 : (i <=? 13274600) = true) by (apply Z.leb_le; lia).
    rewrite E3. reflexivity. }
  destruct (i <=? 7168300) eqn:E2.
  { apply Z.leb_le in E2.
    assert (E3 : (i <=? 13274600) = true) by (apply Z.leb_le; lia).
    rewrite E3. reflexivity. }
  reflexivity.
Qed.

(** QEX.  Hanna is an entrepreneur, chooses the KIA, and her onderneming is
    not part of a samenwerkingsverband.  In 2026 she invests € 398.236.
    The phase-out row applies and gives € 0,956. *)
Definition kaf_hanna_laag : Z := 39823600.
Definition kaf_hanna_hoog : Z := 39823700.

Theorem kaf_qex_laag : kaf_tabel kaf_hanna_laag = 956000.
Proof. vm_compute. reflexivity. Qed.

(** The same entrepreneur invests € 1 more, € 398.237.  The last row
    applies and gives € 0. *)
Theorem kaf_qex_hoog : kaf_tabel kaf_hanna_hoog = 0.
Proof. vm_compute. reflexivity. Qed.

(** Defect: the higher investeringsbedrag gives the lower deduction. *)
Theorem kaf_qex_hoger_bedrag_lagere_aftrek :
  kaf_hanna_laag < kaf_hanna_hoog /\
  kaf_tabel kaf_hanna_hoog < kaf_tabel kaf_hanna_laag.
Proof. vm_compute. split; reflexivity. Qed.

(** The drop is not limited to one euro.  Above € 398.236 the table gives
    € 0 while the phase-out formula is still positive, up to the point
    where that formula reaches nihil (between € 398.248,64 and
    € 398.248,65). *)
Theorem kaf_venster_nihil_tot_nul :
  forall i, 39823600 < i -> i <= 39824864 ->
    kaf_tabel i = 0 /\ 0 < kaf_formule i.
Proof.
  intros i H1 H2. unfold kaf_tabel, kaf_formule.
  assert (E3 : (i <=? 13274600) = false) by (apply Z.leb_gt; lia).
  assert (E4 : (i <=? 39823600) = false) by (apply Z.leb_gt; lia).
  rewrite E3. rewrite E4.
  unfold S_kia. constructor; [reflexivity | lia].
Qed.

Theorem kaf_formule_nihil_erboven : kaf_formule 39824865 < 0.
Proof. unfold kaf_formule, S_kia. lia. Qed.

(** At the end of the phase-out row the formula is still positive, so the
    last row does not continue it. *)
Theorem kaf_formule_einde_afbouw : kaf_formule 39823600 = 956000.
Proof. vm_compute. reflexivity. Qed.
