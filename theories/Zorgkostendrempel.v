(** * Cycle 15 (2026-12-20), RED: art. 6.20 lid 1 onderdelen a and b and
      lid 2 Wet IB 2001.  The flat drempel of onderdeel a and the 1,65%
      drempel of onderdeel b are printed as independent amounts, so the
      drempel drops when verzamelinkomen crosses the first threshold.

    Statute (official consolidated XML in sources/, BWBR0011353, versions
    2026-01-01_1 and 2026-02-21_0, same text; extracts, year table and the
    amending acts in
    sources/IB2001_art6.20_zorgkostendrempel_2009-2026.txt):

      art. 6.20 lid 1: "Uitgaven voor specifieke zorgkosten worden in
        aanmerking genomen voor zover zij samen, na toepassing van de
        verhoging ingevolge artikel 6.19, meer bedragen dan:
        a. indien het verzamelinkomen vóór toepassing van de
           persoonsgebonden aftrek € 9.680 niet te boven gaat: € 166;
        b. indien het verzamelinkomen vóór toepassing van de
           persoonsgebonden aftrek € 9.680 te boven gaat, maar € 51.411
           niet te boven gaat: 1,65% van het verzamelinkomen vóór
           toepassing van de persoonsgebonden aftrek;
        c. indien het verzamelinkomen vóór toepassing van de
           persoonsgebonden aftrek € 51.411 te boven gaat: de som van
           1,65% van € 51.411 en 5,75% van het gedeelte van het
           verzamelinkomen vóór toepassing van de persoonsgebonden
           aftrek dat € 51.411 te boven gaat."
      lid 2: full-year partners: joint expenses and joint verzamelinkomen;
        € 9.680 becomes € 19.360 in onderdelen a and b; € 166 becomes
        € 332 in onderdeel a.
      art. 10.1 lid 1: the amounts mentioned in art. 6.20 are replaced
        each year by ministerial regulation.

    The defect.  1,65% x € 9.680 = € 159,72, which is below the printed
    € 166.  At € 9.680 the drempel is € 166; at € 9.681 it is
    1,65% x € 9.681 = € 159,7365.  One euro more verzamelinkomen lowers
    the drempel by € 6,2635.  For partners, 1,65% x € 19.360 = € 319,44
    < € 332, and the drop at € 19.361 is € 12,5435.  Onderdeel c writes
    "1,65% van € 51.411" rather than a separate euro amount, so the
    b/c boundary stays continuous.

    In 2009, 1,65% x € 7.152 = € 118,008 >= € 118, so there was no drop.
    Stcrt. 2009, 20620 art. I onderdeel U replaced € 7.152 by € 7.288
    and € 118 by € 121 (1,65% x € 7.288 = € 120,252 < € 121).  Every
    later year through 2026 keeps a strict drop.  2013 and 2014 kept
    the 2012 figures because art. 10.1 did not apply.

    Abstractions, stated.  Amounts are integer cents; 1,65% and 5,75%
    are integers per 100 000, so a percentage of a cent amount is exact
    in scaled units (1/100 000 cent).  The statute states no separate
    rounding of those percentages.  The QEX uses € 500 of uitgaven of
    art. 6.17 lid 1 onderdeel a, so the verhoging of art. 6.19 (which
    applies to onderdelen b to h) does not apply.  The taxpayer is
    single or, for the partner QEX, has a partner for the whole year;
    art. 2.17 lid 7 is folded into that partner input.  Belastbaar
    inkomen is verzamelinkomen minus the art. 6.20 deduction, with no
    other persoonsgebonden aftrek, no other box, and no loss set-off.
    Box-1 tax is the first-bracket rate of art. 2.10 lid 1 (8,10%),
    which applies because both QEX taxable incomes lie below € 38.883.
    Premie, heffingskortingen and the partner allocation of the
    deduction are not modelled.  Historical figures are the first
    1 January consolidation of each year; the 2022 correction of
    € 8.039 to € 8.093 (Stcrt. 2022, 8534, terugwerkende kracht
    1 January 2022) is a separate check. *)

From Stdlib Require Import ZArith List Bool Lia PeanoNat.
Import ListNotations.
From NLLaw Require Import Params2026 Box1.
Local Open Scope Z_scope.

(** 1,65% and 5,75%, per 100 000. *)
Definition zk_r165 : Z := 1650.
Definition zk_r575 : Z := 5750.

(** Art. 6.20 lid 1 as a schema.  [pct_a] is false for the current rule
    (onderdeel a is the flat amount) and true for the amended rule
    (onderdeel a is 1,65% of [g1]).  Onderdelen b and c do not depend
    on [pct_a] or on [flat].  Result in scaled units. *)
Definition zk_drempel_schema (pct_a : bool) (g1 flat g2 y : Z) : Z :=
  if y <=? g1 then (if pct_a then zk_r165 * g1 else sc flat)
  else if y <=? g2 then zk_r165 * y
  else zk_r165 * g2 + zk_r575 * (y - g2).

(** Art. 6.20 lid 1, given the three printed euro amounts of that lid
    after any lid 2 substitution.  The current rule: onderdeel a is flat. *)
Definition zk_drempel_met (g1 flat g2 y : Z) : Z :=
  zk_drempel_schema false g1 flat g2 y.

Lemma zk_drempel_met_schema : forall g1 flat g2 y,
  zk_drempel_met g1 flat g2 y = zk_drempel_schema false g1 flat g2 y.
Proof. intros. reflexivity. Qed.

(** 2026 figures, single taxpayer. *)
Definition zk_g1 : Z := euro 9680.
Definition zk_flat : Z := euro 166.
Definition zk_g2 : Z := euro 51411.
Definition zk_g1p : Z := euro 19360.
Definition zk_flatp : Z := euro 332.

Definition zk_drempel (y : Z) : Z := zk_drempel_met zk_g1 zk_flat zk_g2 y.
Definition zk_drempel_partner (y : Z) : Z :=
  zk_drempel_met zk_g1p zk_flatp zk_g2 y.

(** Deductible uitgaven: the excess over the drempel, not below nihil.
    [uit] is already in scaled units. *)
Definition zk_aftrek_met (d uit : Z) : Z := Z.max 0 (uit - d).

Definition zk_aftrek (y uit : Z) : Z := zk_aftrek_met (zk_drempel y) uit.
Definition zk_aftrek_partner (y uit : Z) : Z :=
  zk_aftrek_met (zk_drempel_partner y) uit.

(** Belastbaar inkomen, wages only, the art. 6.20 deduction the only
    persoonsgebonden aftrek.  Result in scaled units. *)
Definition zk_belastbaar (vi uit : Z) : Z := sc vi - zk_aftrek vi uit.

(** First-bracket box-1 tax on a scaled taxable income.  [r_ib1 * b]
    is exact in units of 1/100 000 of a scaled unit; only the order
    of two such amounts is used. *)
Definition zk_tax_schaal (b_sc : Z) : Z := r_ib1 * b_sc.

Lemma zk_schema_a_flat : forall g1 flat g2 y,
  y <= g1 -> zk_drempel_schema false g1 flat g2 y = sc flat.
Proof.
  intros g1 flat g2 y H. unfold zk_drempel_schema.
  assert ((y <=? g1) = true) as -> by (apply Z.leb_le; exact H).
  reflexivity.
Qed.

Lemma zk_schema_a_pct : forall g1 flat g2 y,
  y <= g1 -> zk_drempel_schema true g1 flat g2 y = zk_r165 * g1.
Proof.
  intros g1 flat g2 y H. unfold zk_drempel_schema.
  assert ((y <=? g1) = true) as -> by (apply Z.leb_le; exact H).
  reflexivity.
Qed.

Lemma zk_schema_b : forall pct_a g1 flat g2 y,
  g1 < y -> y <= g2 -> zk_drempel_schema pct_a g1 flat g2 y = zk_r165 * y.
Proof.
  intros pct_a g1 flat g2 y H1 H2. unfold zk_drempel_schema.
  assert ((y <=? g1) = false) as -> by (apply Z.leb_gt; exact H1).
  assert ((y <=? g2) = true) as -> by (apply Z.leb_le; exact H2).
  reflexivity.
Qed.

Lemma zk_schema_c : forall pct_a g1 flat g2 y,
  g2 < y -> g1 <= g2 -> zk_drempel_schema pct_a g1 flat g2 y
  = zk_r165 * g2 + zk_r575 * (y - g2).
Proof.
  intros pct_a g1 flat g2 y Hgt Hle. unfold zk_drempel_schema.
  assert (g1 < y) as Hg1 by lia.
  assert ((y <=? g1) = false) as -> by (apply Z.leb_gt; exact Hg1).
  assert ((y <=? g2) = false) as -> by (apply Z.leb_gt; exact Hgt).
  reflexivity.
Qed.

Lemma zk_drempel_a : forall g1 flat g2 y,
  y <= g1 -> zk_drempel_met g1 flat g2 y = sc flat.
Proof.
  intros g1 flat g2 y H. rewrite zk_drempel_met_schema.
  apply zk_schema_a_flat. exact H.
Qed.

Lemma zk_drempel_b : forall g1 flat g2 y,
  g1 < y -> y <= g2 -> zk_drempel_met g1 flat g2 y = zk_r165 * y.
Proof.
  intros g1 flat g2 y H1 H2. rewrite zk_drempel_met_schema.
  apply zk_schema_b; assumption.
Qed.

Lemma zk_drempel_c : forall g1 flat g2 y,
  g2 < y -> g1 <= g2 -> zk_drempel_met g1 flat g2 y
  = zk_r165 * g2 + zk_r575 * (y - g2).
Proof.
  intros g1 flat g2 y Hgt Hle. rewrite zk_drempel_met_schema.
  apply zk_schema_c; assumption.
Qed.

(** Above the first threshold the schema does not look at [pct_a] or
    [flat]: onderdelen b and c are the same for the current and the
    amended rule. *)
Lemma zk_schema_gelijk_boven_g1 : forall pct pct' g1 flat flat' g2 y,
  g1 < y ->
  zk_drempel_schema pct g1 flat g2 y = zk_drempel_schema pct' g1 flat' g2 y.
Proof.
  intros pct pct' g1 flat flat' g2 y Hy.
  unfold zk_drempel_schema.
  assert ((y <=? g1) = false) as -> by (apply Z.leb_gt; exact Hy).
  reflexivity.
Qed.

(** A drop of one euro above the first threshold is exactly the case
    in which 1,65% of that next euro still lies below the flat amount. *)
Lemma zk_daling_iff : forall g1 flat g2,
  g1 + euro 1 <= g2 ->
  (zk_drempel_met g1 flat g2 (g1 + euro 1) < zk_drempel_met g1 flat g2 g1
   <-> zk_r165 * (g1 + euro 1) < sc flat).
Proof.
  intros g1 flat g2 H.
  assert (g1 < g1 + euro 1) as Hlt by (unfold euro; lia).
  rewrite (zk_drempel_a g1 flat g2 g1) by lia.
  rewrite (zk_drempel_b g1 flat g2 (g1 + euro 1) Hlt H).
  reflexivity.
Qed.

(** ** Root cause, 2026. *)

Theorem zk_165_van_9680_onder_166 :
  zk_r165 * zk_g1 < sc zk_flat.
Proof. vm_compute. reflexivity. Qed.

Theorem zk_165_van_19360_onder_332 :
  zk_r165 * zk_g1p < sc zk_flatp.
Proof. vm_compute. reflexivity. Qed.

(** ** QEX, single, 2026.  Anna: verzamelinkomen € 9.680.  Bram: € 9.681.
    Both have € 500 of specifieke zorgkosten of art. 6.17 lid 1
    onderdeel a. *)

Definition zk_qex_uit : Z := sc (euro 500).
Definition zk_anna_vi : Z := euro 9680.
Definition zk_bram_vi : Z := euro 9681.

Theorem zk_qex_drempel_anna : zk_drempel zk_anna_vi = sc (euro 166).
Proof. vm_compute. reflexivity. Qed.

Theorem zk_qex_drempel_bram : zk_drempel zk_bram_vi = zk_r165 * zk_bram_vi.
Proof. vm_compute. reflexivity. Qed.

Theorem zk_qex_drempel_bram_waarde :
  zk_drempel zk_bram_vi = 1597365000.
Proof. vm_compute. reflexivity. Qed.

(** The drempel drops by € 6,2635. *)
Theorem zk_qex_drempel_daling :
  zk_drempel zk_anna_vi - zk_drempel zk_bram_vi = 62635000.
Proof. vm_compute. reflexivity. Qed.

Theorem zk_qex_drempel_lager :
  zk_drempel zk_bram_vi < zk_drempel zk_anna_vi.
Proof. vm_compute. reflexivity. Qed.

Theorem zk_qex_aftrek_anna : zk_aftrek zk_anna_vi zk_qex_uit = sc (euro 334).
Proof. vm_compute. reflexivity. Qed.

Theorem zk_qex_aftrek_bram :
  zk_aftrek zk_bram_vi zk_qex_uit = 3402635000.
Proof. vm_compute. reflexivity. Qed.

Theorem zk_qex_aftrek_stijgt :
  zk_aftrek zk_anna_vi zk_qex_uit < zk_aftrek zk_bram_vi zk_qex_uit.
Proof. vm_compute. reflexivity. Qed.

Theorem zk_qex_belastbaar_anna :
  zk_belastbaar zk_anna_vi zk_qex_uit = sc (euro 9346).
Proof. vm_compute. reflexivity. Qed.

Theorem zk_qex_belastbaar_bram :
  zk_belastbaar zk_bram_vi zk_qex_uit = 93407365000.
Proof. vm_compute. reflexivity. Qed.

(** Belastbaar inkomen falls by € 5,2635. *)
Theorem zk_qex_belastbaar_daling :
  zk_belastbaar zk_anna_vi zk_qex_uit - zk_belastbaar zk_bram_vi zk_qex_uit
  = 52635000.
Proof. vm_compute. reflexivity. Qed.

Theorem zk_qex_belastbaar_lager :
  zk_belastbaar zk_bram_vi zk_qex_uit < zk_belastbaar zk_anna_vi zk_qex_uit.
Proof. vm_compute. reflexivity. Qed.

(** Both taxable incomes lie in the first bracket of art. 2.10. *)
Theorem zk_qex_in_eerste_schijf :
  0 < zk_belastbaar zk_bram_vi zk_qex_uit /\
  zk_belastbaar zk_anna_vi zk_qex_uit <= sc b1.
Proof. vm_compute. split; reflexivity || discriminate. Qed.

Theorem zk_qex_belasting_lager :
  zk_tax_schaal (zk_belastbaar zk_bram_vi zk_qex_uit)
  < zk_tax_schaal (zk_belastbaar zk_anna_vi zk_qex_uit).
Proof. vm_compute. reflexivity. Qed.

(** ** QEX, partners, 2026.  Joint verzamelinkomen € 19.360 against
    € 19.361. *)

Definition zk_partner_laag : Z := euro 19360.
Definition zk_partner_hoog : Z := euro 19361.

Theorem zk_qex_partner_drempel_laag :
  zk_drempel_partner zk_partner_laag = sc (euro 332).
Proof. vm_compute. reflexivity. Qed.

Theorem zk_qex_partner_drempel_hoog :
  zk_drempel_partner zk_partner_hoog = zk_r165 * zk_partner_hoog.
Proof. vm_compute. reflexivity. Qed.

Theorem zk_qex_partner_drempel_daling :
  zk_drempel_partner zk_partner_laag - zk_drempel_partner zk_partner_hoog
  = 125435000.
Proof. vm_compute. reflexivity. Qed.

Theorem zk_qex_partner_drempel_lager :
  zk_drempel_partner zk_partner_hoog < zk_drempel_partner zk_partner_laag.
Proof. vm_compute. reflexivity. Qed.

(** ** The 2026 windows.  Onderdeel b stays strictly below the flat
    amount of onderdeel a from one euro above the first threshold
    through € 10.060 (single) and € 20.121 (partners). *)

Theorem zk_venster_eind_onder :
  zk_drempel (euro 10060) < sc zk_flat.
Proof. vm_compute. reflexivity. Qed.

Theorem zk_venster_na_niet_onder :
  sc zk_flat <= zk_drempel (euro 10061).
Proof. vm_compute. discriminate. Qed.

Theorem zk_venster_380 : forall y,
  euro 9681 <= y <= euro 10060 ->
  zk_drempel y < sc zk_flat.
Proof.
  intros y Hy.
  unfold zk_drempel.
  assert (zk_g1 < y) as Hg1 by (unfold zk_g1, euro in *; lia).
  assert (y <= zk_g2) as Hg2 by (unfold zk_g2, euro in *; lia).
  rewrite (zk_drempel_b zk_g1 zk_flat zk_g2 y Hg1 Hg2).
  unfold zk_flat, zk_r165, sc, S, euro in *.
  lia.
Qed.

Theorem zk_venster_lengte_single :
  euro 10060 - euro 9681 + euro 1 = euro 380.
Proof. vm_compute. reflexivity. Qed.

Theorem zk_partner_venster_eind_onder :
  zk_drempel_partner (euro 20121) < sc zk_flatp.
Proof. vm_compute. reflexivity. Qed.

Theorem zk_partner_venster_na_niet_onder :
  sc zk_flatp <= zk_drempel_partner (euro 20122).
Proof. vm_compute. discriminate. Qed.

Theorem zk_partner_venster_761 : forall y,
  euro 19361 <= y <= euro 20121 ->
  zk_drempel_partner y < sc zk_flatp.
Proof.
  intros y Hy.
  unfold zk_drempel_partner.
  assert (zk_g1p < y) as Hg1 by (unfold zk_g1p, euro in *; lia).
  assert (y <= zk_g2) as Hg2 by (unfold zk_g2, euro in *; lia).
  rewrite (zk_drempel_b zk_g1p zk_flatp zk_g2 y Hg1 Hg2).
  unfold zk_r165, zk_flatp, sc, S, euro in *.
  lia.
Qed.

Theorem zk_venster_lengte_partner :
  euro 20121 - euro 19361 + euro 1 = euro 761.
Proof. vm_compute. reflexivity. Qed.

(** ** Contrast: the b/c boundary is continuous for any upper threshold
    that lies above the first threshold.  At [g2] onderdeel b gives
    1,65% of [g2]; above [g2] onderdeel c starts from that same amount. *)

Theorem zk_bc_grens_b : forall g1 flat g2,
  g1 < g2 ->
  zk_drempel_met g1 flat g2 g2 = zk_r165 * g2.
Proof.
  intros g1 flat g2 H. apply zk_drempel_b; [exact H | apply Z.le_refl].
Qed.

Theorem zk_bc_grens_c : forall g1 flat g2 y,
  g1 < g2 -> g2 < y ->
  zk_drempel_met g1 flat g2 y = zk_r165 * g2 + zk_r575 * (y - g2).
Proof.
  intros g1 flat g2 y Hg Hg2. apply zk_drempel_c; [exact Hg2 | lia].
Qed.

Theorem zk_bc_continu_2026 :
  zk_drempel zk_g2 = zk_r165 * zk_g2 /\
  zk_drempel (zk_g2 + 1) = zk_r165 * zk_g2 + zk_r575 * 1 /\
  zk_drempel zk_g2 < zk_drempel (zk_g2 + 1).
Proof. vm_compute. repeat split; reflexivity || discriminate. Qed.

Theorem zk_bc_geen_daling_2026 :
  zk_drempel zk_g2 <= zk_drempel (zk_g2 + euro 1).
Proof. vm_compute. discriminate. Qed.

(** ** History, first 1 January consolidation of each year. *)

Record ZkJaar : Type := mkZkJaar {
  zk_jaar : Z;
  zk_jg1 : Z;
  zk_jflat : Z;
  zk_jg2 : Z;
  zk_jg1p : Z;
  zk_jflatp : Z
}.

Definition zk_jaren : list ZkJaar :=
  [ mkZkJaar 2009 (euro 7152) (euro 118) (euro 38000) (euro 14304) (euro 236)
  ; mkZkJaar 2010 (euro 7288) (euro 121) (euro 38722) (euro 14576) (euro 242)
  ; mkZkJaar 2011 (euro 7332) (euro 122) (euro 38955) (euro 14664) (euro 244)
  ; mkZkJaar 2012 (euro 7457) (euro 125) (euro 39618) (euro 14914) (euro 250)
  ; mkZkJaar 2013 (euro 7457) (euro 125) (euro 39618) (euro 14914) (euro 250)
  ; mkZkJaar 2014 (euro 7457) (euro 125) (euro 39618) (euro 14914) (euro 250)
  ; mkZkJaar 2015 (euro 7525) (euro 127) (euro 39975) (euro 15050) (euro 254)
  ; mkZkJaar 2016 (euro 7563) (euro 128) (euro 40175) (euro 15126) (euro 256)
  ; mkZkJaar 2017 (euro 7586) (euro 129) (euro 40296) (euro 15172) (euro 258)
  ; mkZkJaar 2018 (euro 7647) (euro 131) (euro 40619) (euro 15294) (euro 262)
  ; mkZkJaar 2019 (euro 7739) (euro 133) (euro 41107) (euro 15478) (euro 266)
  ; mkZkJaar 2020 (euro 7863) (euro 136) (euro 41765) (euro 15726) (euro 272)
  ; mkZkJaar 2021 (euro 7989) (euro 139) (euro 42434) (euro 15978) (euro 278)
  ; mkZkJaar 2022 (euro 8039) (euro 141) (euro 42986) (euro 16186) (euro 282)
  ; mkZkJaar 2023 (euro 8603) (euro 149) (euro 45695) (euro 17206) (euro 298)
  ; mkZkJaar 2024 (euro 9420) (euro 163) (euro 50034) (euro 18840) (euro 326)
  ; mkZkJaar 2025 (euro 9534) (euro 164) (euro 50635) (euro 19068) (euro 328)
  ; mkZkJaar 2026 (euro 9680) (euro 166) (euro 51411) (euro 19360) (euro 332)
  ].

Definition zk_jaar_daling (j : ZkJaar) : bool :=
  (zk_drempel_met (zk_jg1 j) (zk_jflat j) (zk_jg2 j) (zk_jg1 j + euro 1)
     <? zk_drempel_met (zk_jg1 j) (zk_jflat j) (zk_jg2 j) (zk_jg1 j))
  && (zk_drempel_met (zk_jg1p j) (zk_jflatp j) (zk_jg2 j) (zk_jg1p j + euro 1)
     <? zk_drempel_met (zk_jg1p j) (zk_jflatp j) (zk_jg2 j) (zk_jg1p j)).

Definition zk_jaar_geen_daling (j : ZkJaar) : bool :=
  (zk_drempel_met (zk_jg1 j) (zk_jflat j) (zk_jg2 j) (zk_jg1 j)
     <=? zk_drempel_met (zk_jg1 j) (zk_jflat j) (zk_jg2 j) (zk_jg1 j + euro 1))
  && (zk_drempel_met (zk_jg1p j) (zk_jflatp j) (zk_jg2 j) (zk_jg1p j)
     <=? zk_drempel_met (zk_jg1p j) (zk_jflatp j) (zk_jg2 j) (zk_jg1p j + euro 1)).

Theorem zk_jaren_achttien : List.length zk_jaren = 18%nat.
Proof. reflexivity. Qed.

Theorem zk_2009_geen_daling :
  zk_jaar_geen_daling (mkZkJaar 2009 (euro 7152) (euro 118) (euro 38000)
                         (euro 14304) (euro 236)) = true.
Proof. vm_compute. reflexivity. Qed.

Theorem zk_2009_165_boven_118 :
  sc (euro 118) <= zk_r165 * euro 7152.
Proof. vm_compute. discriminate. Qed.

Theorem zk_2010_tot_2026_daling :
  forallb zk_jaar_daling (tl zk_jaren) = true.
Proof. vm_compute. reflexivity. Qed.

Theorem zk_zeventien_jaren : List.length (tl zk_jaren) = 17%nat.
Proof. reflexivity. Qed.

(** The 2022 correction of Stcrt. 2022, 8534: € 8.039 becomes € 8.093,
    with terugwerkende kracht to 1 January 2022.  The cliff stays open. *)
Theorem zk_2022_correctie_daling :
  zk_jaar_daling (mkZkJaar 2022 (euro 8093) (euro 141) (euro 42986)
                    (euro 16186) (euro 282)) = true.
Proof. vm_compute. reflexivity. Qed.
