(** * Cycle 24 (2026-12-29), RED: art. 6.39a lid 3 Wet IB 2001.
      The increase of the gift deduction maximum for partners refers to
      art. 6.39 lid 2, which since 1 January 2024 is the evidence rule for
      gifts in kind.

    Art. 6.39a lid 3 (consolidation 2026-02-21_0):
      "Het in artikel 6.39, eerste en tweede lid, bedoelde maximum wordt
      verhoogd met het bedrag waarmee het bedrag van giften als bedoeld in
      artikel 6.35 ingevolge het eerste lid, onderscheidenlijk tweede lid,
      wordt verhoogd."

    Until 31 December 2023 art. 6.39 lid 2 was the partner rule.  Stb. 2023,
    498 art. I onderdeel F renumbered that lid to lid 4 and inserted a new
    lid 2 on the evidence for gifts in kind.  It did not change art. 6.39a.

    QEX: Anna and Bram are partners during the whole year 2026.  Their joint
    verzamelinkomen before persoonsgebonden aftrek is EUR 60.000.  They give
    EUR 6.000 in money to a cultural institution, with written evidence.
    Art. 6.39a lid 2 increases the gift by EUR 1.250 (25% is EUR 1.500) to
    EUR 7.250.  The threshold is EUR 600 and 10% of the income is EUR 6.000.

    Two readings:
    * paired: "onderscheidenlijk" pairs the first lid of art. 6.39 with the
      increase of art. 6.39a lid 1, and the second lid of art. 6.39 with the
      partners' increase of art. 6.39a lid 2.  The current lid 2 states no
      deduction maximum, so the partners' maximum is not increased;
    * shared: partners apply art. 6.39 lid 1 with joint income (lid 4
      onderdeel a), so the increase of the maximum of lid 1 also reaches
      partners.

    The paired reading is not claimed to be the only reading.

    Abstractions: all gifts in a case are "andere giften" to cultural
    institutions, in money, with written evidence; "partner" means a partner
    during the whole year or deemed so under art. 6.39 lid 5 and art. 6.39a
    lid 2.  What makes an institution cultural is not modelled.  The
    deduction is the amount above the threshold, limited by the maximum.
    Periodic gifts and other gifts mixed with cultural ones are not modelled. *)

From Stdlib Require Import QArith Qminmax ZArith Lia Bool.
Open Scope Q_scope.

Record cg_geval : Type := {
  cg_partner : bool;     (** partners for the whole year, or deemed so *)
  cg_inkomen1 : Q;       (** verzamelinkomen before persoonsgebonden aftrek *)
  cg_inkomen2 : Q;       (** that of the partner; ignored without a partner *)
  cg_gift : Q            (** money gifts to cultural institutions *)
}.

(** The leden of art. 6.39. *)
Inductive cg_lid : Type := cg_L1 | cg_L2 | cg_L3 | cg_L4 | cg_L5.

(** What a lid of art. 6.39 does for the deduction maximum. *)
Inductive cg_rol : Type :=
| cg_maximum          (** states the 10% maximum *)
| cg_partnermaximum   (** applies that maximum to partners with joint income *)
| cg_bewijs           (** evidence rule for gifts in kind; no deduction maximum *)
| cg_geen.

(** The role of each lid of art. 6.39, given the lid that contains the
    partner rule and the lid that contains the evidence rule (if any).
    Lid 1 states the maximum in both versions. *)
Definition cg_rol_met (partnerlid : cg_lid) (bewijslid : option cg_lid)
    (l : cg_lid) : cg_rol :=
  let eqb (x y : cg_lid) :=
    match x, y with
    | cg_L1, cg_L1 | cg_L2, cg_L2 | cg_L3, cg_L3
    | cg_L4, cg_L4 | cg_L5, cg_L5 => true
    | _, _ => false
    end in
  if eqb l cg_L1 then cg_maximum
  else if eqb l partnerlid then cg_partnermaximum
  else match bewijslid with
       | Some b => if eqb l b then cg_bewijs else cg_geen
       | None => cg_geen
       end.

(** Art. 6.39 on 31 December 2023: lid 2 was the partner rule. *)
Definition cg_rol_2023 (l : cg_lid) : cg_rol :=
  cg_rol_met cg_L2 None l.

(** Art. 6.39 from 1 January 2024: lid 2 is the evidence rule, lid 4 the
    partner rule. *)
Definition cg_rol_2026 (l : cg_lid) : cg_rol :=
  cg_rol_met cg_L4 (Some cg_L2) l.

(** The two leden of art. 6.39 named by art. 6.39a lid 3: the first for
    the increase of art. 6.39a lid 1, the second for that of lid 2. *)
Definition cg_verwijzing_huidig : cg_lid * cg_lid := (cg_L1, cg_L2).

(** Art. 6.39 lid 1 and lid 4 onderdeel a: joint income for partners. *)
Definition cg_inkomen (g : cg_geval) : Q :=
  if cg_partner g then cg_inkomen1 g + cg_inkomen2 g else cg_inkomen1 g.

(** Art. 6.39a lid 1 and lid 2: 25%, at most EUR 1.250. *)
Definition cg_verhoging (g : cg_geval) : Q :=
  Qmin ((1 # 4) * cg_gift g) (1250 # 1).

(** Art. 6.39 lid 1: "zowel EUR 60 als 1%". *)
Definition cg_drempel (g : cg_geval) : Q :=
  Qmax (60 # 1) ((1 # 100) * cg_inkomen g).

(** Art. 6.39 lid 1: "ten hoogste 10%". *)
Definition cg_basismaximum (g : cg_geval) : Q :=
  (1 # 10) * cg_inkomen g.

(** Whether the lid named for this case holds the deduction maximum of
    that case. *)
Definition cg_past (rol : cg_lid -> cg_rol) (partner : bool) (l : cg_lid) : bool :=
  match rol l, partner with
  | cg_maximum, false => true
  | cg_partnermaximum, true => true
  | _, _ => false
  end.

Definition cg_gekozen (refs : cg_lid * cg_lid) (g : cg_geval) : cg_lid :=
  if cg_partner g then snd refs else fst refs.

(** Art. 6.39 lid 1: above the threshold, then up to the maximum. *)
Definition cg_aftrek (g : cg_geval) (maximum : Q) : Q :=
  Qmin (Qmax 0 (cg_gift g + cg_verhoging g - cg_drempel g)) maximum.

(** The maximum, with or without the increase of art. 6.39a lid 3. *)
Definition cg_maximum_met (verhoogd : bool) (g : cg_geval) : Q :=
  if verhoogd then cg_basismaximum g + cg_verhoging g else cg_basismaximum g.

(** The paired reading: the case's maximum is increased when the lid that
    art. 6.39a lid 3 names for that case holds that maximum. *)
Definition cg_maximum_gepaard (rol : cg_lid -> cg_rol)
    (refs : cg_lid * cg_lid) (g : cg_geval) : Q :=
  cg_maximum_met (cg_past rol (cg_partner g) (cg_gekozen refs g)) g.

Definition cg_gepaard (rol : cg_lid -> cg_rol) (refs : cg_lid * cg_lid)
    (g : cg_geval) : Q :=
  cg_aftrek g (cg_maximum_gepaard rol refs g).

(** The shared reading of the current text: the increase through lid 1
    reaches every case that applies lid 1, partners included. *)
Definition cg_maximum_gedeeld (refs : cg_lid * cg_lid) (g : cg_geval) : Q :=
  match fst refs with
  | cg_L1 => cg_maximum_met true g
  | _ => cg_maximum_gepaard cg_rol_2026 refs g
  end.

Definition cg_gedeeld (refs : cg_lid * cg_lid) (g : cg_geval) : Q :=
  cg_aftrek g (cg_maximum_gedeeld refs g).

(** Current text, both readings. *)
Definition cg_huidig_gepaard (g : cg_geval) : Q :=
  cg_gepaard cg_rol_2026 cg_verwijzing_huidig g.

Definition cg_huidig_gedeeld (g : cg_geval) : Q :=
  cg_gedeeld cg_verwijzing_huidig g.

(** QEX: Anna and Bram. *)
Definition cg_anna_bram : cg_geval :=
  {| cg_partner := true; cg_inkomen1 := 40000 # 1;
     cg_inkomen2 := 20000 # 1; cg_gift := 6000 # 1 |}.

(** The same amounts for a taxpayer without a partner. *)
Definition cg_alleen : cg_geval :=
  {| cg_partner := false; cg_inkomen1 := 60000 # 1;
     cg_inkomen2 := 0; cg_gift := 6000 # 1 |}.

Theorem cg_qex_lid2_zonder_maximum :
  cg_rol_2026 (snd cg_verwijzing_huidig) = cg_bewijs /\
  cg_rol_2023 (snd cg_verwijzing_huidig) = cg_partnermaximum.
Proof. split; reflexivity. Qed.

Theorem cg_qex_gepaard : cg_huidig_gepaard cg_anna_bram == 6000 # 1.
Proof. vm_compute. reflexivity. Qed.

Theorem cg_qex_gedeeld : cg_huidig_gedeeld cg_anna_bram == 6650 # 1.
Proof. vm_compute. reflexivity. Qed.

Theorem cg_qex_twee_lezingen :
  ~ cg_huidig_gepaard cg_anna_bram == cg_huidig_gedeeld cg_anna_bram.
Proof. vm_compute. discriminate. Qed.

(** With the numbering of 2023 the same reference gave Anna and Bram the
    increased maximum. *)
Theorem cg_qex_2023 :
  cg_gepaard cg_rol_2023 cg_verwijzing_huidig cg_anna_bram == 6650 # 1.
Proof. vm_compute. reflexivity. Qed.

(** Against the 2023 numbering, the current paired reading differs here. *)
Theorem cg_qex_verschil_met_2023 :
  ~ cg_huidig_gepaard cg_anna_bram ==
    cg_gepaard cg_rol_2023 cg_verwijzing_huidig cg_anna_bram.
Proof. vm_compute. discriminate. Qed.
