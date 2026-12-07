(** * Worked examples for the possession slice (art. 3:107 - 3:125 BW).

    Concrete people and goods; every claim is checked by computation
    ([vm_compute]) or by instantiating a general theorem.  The scenarios:
    1. a found bicycle (inbezitneming, loss, presumptions, possessory action);
    2. a rented car (houderschap, 3:111, tegenspraak, teruggave, 3:115 b/c);
    3. a sale with constitutum possessorium (3:115 a);
    4. an heir (3:116, including the inheritance of bad faith);
    5. a right (vordering), to which 3:115 does not apply;
    6. fruits and costs of a rented-out house (3:120 - 3:121). *)
From Stdlib Require Import List ZArith.
From NLLaw Require Import Bezit Vermoedens BezitGevolgen.
Import ListNotations.

Inductive P := Anna | Bram | Cor | Dirk | Erik | Hanna | Verhuurder | Willem.
Inductive G := Fiets | Auto | Schilderij | Woning | Vordering.

Definition pdec : forall x y : P, {x = y} + {x <> y}.
Proof. decide equality. Defined.
Definition gdec : forall x y : G, {x = y} + {x <> y}.
Proof. decide equality. Defined.

Definition soortV (g : G) : Soort :=
  match g with Vordering => Vermogensrecht | _ => Zaak end.

(** Woning is a registergoed (art. 3:10). *)
Definition registergoedV (g : G) : Prop := g = Woning.

Definition stapV := stap pdec gdec soortV.
Definition verloopV := verloop pdec gdec soortV.

(** Starting position: everybody possesses their own good directly, all in
    good faith. *)
Definition s0 : @Toestand P G :=
  mkToestand
    (fun g => match g with
              | Fiets => [Anna] | Auto => [Verhuurder] | Schilderij => [Cor]
              | Woning => [Dirk] | Vordering => [Cor] end)
    (fun _ => true).

Lemma s0_wf : wf s0.
Proof. intros []; repeat constructor; simpl; intuition discriminate. Qed.

(** ** 1. A found bicycle *)

(** Anna loses her bike.  Losing it is not itself an event: whether Anna
    still possesses a bike she misplaced is a question for the
    verkeersopvatting (3:108); while nobody else takes possession and she
    does not manifestly abandon it, her possession continues (3:117 lid 2).

    Riding it once around the block is an isolated exercise of power
    (3:113 lid 2) and changes nothing: *)
Example fiets_losse_rit : stapV s0 (LosseMachtsuitoefening Bram Fiets) = s0.
Proof. reflexivity. Qed.

(** Bram finds it and takes it home (3:113 lid 1).  He knows it is not his,
    so the 3:118 lid 1 assessment, an input, is "not in good faith". *)
Definition s1 := stapV s0 (Inbezitneming Bram Fiets false).

Example fiets_gevonden : keten s1 Fiets = [Bram] /\ goede_trouw s1 Fiets = false.
Proof. vm_compute. split; reflexivity. Qed.

Example fiets_bram_onmiddellijk_bezitter : onmiddellijk_bezit s1 Bram Fiets.
Proof. apply onmiddellijk_bezit_enkel. vm_compute. reflexivity. Qed.

(** 3:117 lid 1: Anna lost possession because someone else acquired it. *)
Example fiets_anna_verliest : ~ bezit s1 Anna Fiets /\ (exists r, r <> Anna /\ bezit s1 r Fiets).
Proof.
  split.
  - unfold bezit. vm_compute. discriminate.
  - exists Bram. split; [discriminate|]. unfold bezit. vm_compute. reflexivity.
Qed.

(** Who really owns the bike (Boek 5) is outside this slice; for the
    example, Anna does. *)
Definition eigenaar (p : P) (g : G) : Prop := p = Anna /\ g = Fiets.

(** The court has only established that Bram holds the bike. *)
Definition dossier_fiets : @Dossier P G :=
  mkDossier (fun p g => p = Bram /\ g = Fiets)
            (fun _ _ => False) (fun _ _ => False)
            (fun _ => False) (fun _ _ => False) (fun _ _ => False).

(** The presumptions of 3:109, 3:118 lid 3 and 3:119 all favour Bram, yet
    Bram is not the owner: a presumption is not a truth. *)
Theorem fiets_vermoeden_is_geen_waarheid :
  vermoed_bezitter dossier_fiets Bram Fiets
  /\ vermoed_goede_trouw dossier_fiets Bram Fiets
  /\ vermoed_rechthebbende registergoedV dossier_fiets Bram Fiets
  /\ ~ eigenaar Bram Fiets.
Proof.
  assert (Hv : vermoed_bezitter dossier_fiets Bram Fiets)
    by (apply vermoeden_bezit_3_109; simpl; [split; reflexivity|tauto]).
  split; [exact Hv|split; [|split]].
  - apply vermoeden_goede_trouw_3_118_lid3; [exact Hv|simpl; tauto].
  - apply vermoeden_recht_3_119; [exact Hv|].
    unfold weerlegging_3_119; simpl. tauto.
  - intros [H _]. discriminate.
Qed.

(** Anna produces her receipt with the frame number: counter-evidence. *)
Definition dossier_fiets_bon : @Dossier P G :=
  mkDossier (fun p g => p = Bram /\ g = Fiets)
            (fun _ _ => False) (fun p g => p = Bram /\ g = Fiets)
            (fun _ => False) (fun _ _ => False) (fun p g => p = Bram /\ g = Fiets).

Example fiets_vermoedens_weerlegd :
  ~ vermoed_rechthebbende registergoedV dossier_fiets_bon Bram Fiets
  /\ ~ vermoed_goede_trouw dossier_fiets_bon Bram Fiets.
Proof.
  split.
  - apply vermoeden_recht_wijkt_3_119. left. split; reflexivity.
  - apply bewijs_kwade_trouw_3_118_lid3. split; reflexivity.
Qed.

(** 3:125: Anna had acquired possession (on 1 June 2024, say); she lost it
    on 3 March 2026 and sues on 1 November 2026; Bram has no better right.
    The conditions of 3:125 are met (whether the claim is otherwise well
    founded is not modelled). *)
Example fiets_bezitsvordering :
  voorwaarden_3_125 (bezit s0 Anna Fiets)
    (mkDatum 2024 6 1) (mkDatum 2026 3 3) (mkDatum 2026 11 1) False False.
Proof.
  apply voorwaarden_3_125_vervuld; [reflexivity|reflexivity|reflexivity|tauto].
Qed.

(** On 3 March 2027 she is still in time; on 4 March 2027 the possessory
    action is barred (her owner's claim under Boek 5 is a separate matter). *)
Example fiets_termijn :
  binnen_het_jaar (mkDatum 2026 3 3) (mkDatum 2027 3 3) = true
  /\ binnen_het_jaar (mkDatum 2026 3 3) (mkDatum 2027 3 4) = false.
Proof. split; reflexivity. Qed.

(** INTERPRETIVE (see [binnen_het_jaar]): a loss on 29 February 2028 can be
    sued on until 28 February 2029, not on 1 March 2029; a loss on
    28 February 2027 not on 29 February 2028. *)
Example termijn_29_februari :
  binnen_het_jaar (mkDatum 2028 2 29) (mkDatum 2029 2 28) = true
  /\ binnen_het_jaar (mkDatum 2028 2 29) (mkDatum 2029 3 1) = false
  /\ binnen_het_jaar (mkDatum 2027 2 28) (mkDatum 2028 2 28) = true
  /\ binnen_het_jaar (mkDatum 2027 2 28) (mkDatum 2028 2 29) = false.
Proof. repeat split. Qed.

(** Variant: Anna puts her old bike out with the bulky waste: she
    manifestly abandons it (3:117 lid 1), then Bram takes it. *)
Example fiets_prijsgegeven :
  keten (stapV s0 (Prijsgeven Anna Fiets)) Fiets = []
  /\ keten (verloopV s0 [Prijsgeven Anna Fiets; Inbezitneming Bram Fiets true]) Fiets = [Bram]
  /\ goede_trouw (verloopV s0 [Prijsgeven Anna Fiets; Inbezitneming Bram Fiets true]) Fiets = true.
Proof. vm_compute. repeat split. Qed.

(** ** 2. A rented car *)

(** Hanna rents the car: she acquires it under a legal relationship whose
    purport is that she holds it for the Verhuurder (3:110). *)
Definition a1 := stapV s0 (VerkrijgingVoor Hanna Verhuurder Auto true).

Example auto_gehuurd : keten a1 Auto = [Hanna; Verhuurder].
Proof. vm_compute. reflexivity. Qed.

Example auto_posities :
  onmiddellijk_houder a1 Hanna Auto /\ middellijk_bezit a1 Verhuurder Auto
  /\ houdt_voor a1 Hanna Verhuurder Auto.
Proof.
  apply verkrijging_krachtens_rechtsverhouding_3_110; [discriminate|].
  right. reflexivity.
Qed.

(** Hanna decides the car is hers now, grabs the keys and drives off for a
    weekend: under 3:111 she keeps holding for the Verhuurder. *)
Definition eigen_wil := [Wilsverandering Hanna Auto; Inbezitneming Hanna Auto false;
                         LosseMachtsuitoefening Hanna Auto].

Example auto_eigen_wil : verloopV a1 eigen_wil = a1 /\ ~ bezit (verloopV a1 eigen_wil) Hanna Auto.
Proof.
  assert (E : verloopV a1 eigen_wil = a1).
  { apply (houder_eigen_handelingen_geen_effect pdec gdec soortV eigen_wil a1 Hanna Auto).
    - split; vm_compute; [left; reflexivity|discriminate].
    - repeat constructor. }
  split; [exact E|]. rewrite E. unfold bezit. vm_compute. discriminate.
Qed.

(** Only a kenbare tegenspraak of the Verhuurder's right (e.g. telling him
    she refuses to return the car because it is hers) changes her position
    (3:111).  She relies on no title, so she is recorded not te goeder
    trouw. *)
Example auto_tegenspraak :
  keten (stapV a1 (Tegenspraak Hanna Verhuurder Auto true false)) Auto = [Hanna]
  /\ goede_trouw (stapV a1 (Tegenspraak Hanna Verhuurder Auto true false)) Auto = false.
Proof. vm_compute. split; reflexivity. Qed.

Example auto_tegenspraak_kwade_trouw :
  goede_trouw (stapV a1 (Tegenspraak Hanna Verhuurder Auto true false)) Auto = false.
Proof.
  apply (tegenspraak_zonder_titel_kwade_trouw pdec gdec soortV).
  - split; vm_compute; [left; reflexivity|discriminate].
  - unfold bezit. vm_compute. reflexivity.
Qed.

(** A tegenspraak she keeps to herself, or one aimed at someone she does
    not hold for (Willem), changes nothing. *)
Example auto_tegenspraak_onvoldoende :
  stapV a1 (Tegenspraak Hanna Verhuurder Auto false false) = a1
  /\ stapV a1 (Tegenspraak Hanna Willem Auto true false) = a1.
Proof.
  split; [reflexivity|].
  apply (tegenspraak_niet_gericht_3_111 pdec gdec soortV). vm_compute. intuition discriminate.
Qed.

(** The Verhuurder takes the car back himself (e.g. after the lease ends):
    he becomes onmiddellijk bezitter again, still te goeder trouw
    (3:107 lid 2, 3:113). *)
Example auto_terugneming :
  keten (stapV a1 (Inbezitneming Verhuurder Auto false)) Auto = [Verhuurder]
  /\ onmiddellijk_bezit (stapV a1 (Inbezitneming Verhuurder Auto false)) Verhuurder Auto
  /\ goede_trouw (stapV a1 (Inbezitneming Verhuurder Auto false)) Auto = true.
Proof.
  pose proof (terugneming_door_bezitter pdec gdec soortV a1 Verhuurder Auto false) as H.
  destruct H as [E [Ho [T _]]]; [unfold bezit; vm_compute; reflexivity|].
  split; [exact E|split; [exact Ho|]]. unfold stapV. rewrite T. vm_compute. reflexivity.
Qed.

(** Returning the car at the end of the lease. *)
Example auto_teruggave :
  keten (stapV a1 (Teruggave Hanna Verhuurder Auto)) Auto = [Verhuurder]
  /\ goede_trouw (stapV a1 (Teruggave Hanna Verhuurder Auto)) Auto = true.
Proof. vm_compute. split; reflexivity. Qed.

(** The Verhuurder sells the leased car to Willem (3:115 onder c): until
    Hanna acknowledges or is notified, possession does not pass. *)
Example auto_longa_manu :
  keten (stapV a1 (LongaManu Verhuurder Willem Auto false true)) Auto = [Hanna; Verhuurder]
  /\ keten (stapV a1 (LongaManu Verhuurder Willem Auto true true)) Auto = [Hanna; Willem].
Proof. vm_compute. split; reflexivity. Qed.

(** The Verhuurder sells the car to Hanna herself (3:115 onder b). *)
Example auto_brevi_manu :
  onmiddellijk_bezit (stapV a1 (BreviManu Verhuurder Hanna Auto true)) Hanna Auto
  /\ ~ houdt (stapV a1 (BreviManu Verhuurder Hanna Auto true)) Verhuurder Auto.
Proof.
  split.
  - apply onmiddellijk_bezit_enkel. vm_compute. reflexivity.
  - unfold houdt. vm_compute. intros [H|[]]. discriminate.
Qed.

(** ** 3. A sale with constitutum possessorium *)

(** Cor sells the painting to Dirk and agrees to keep it on his wall for
    Dirk for another month (3:115 onder a). *)
Definition c1 := stapV s0 (Constitutum Cor Dirk Schilderij true).

Example schilderij_constitutum :
  middellijk_bezit c1 Dirk Schilderij /\ houder c1 Cor Schilderij
  /\ houdt_voor c1 Cor Dirk Schilderij.
Proof.
  destruct (constitutum_possessorium_3_115_a pdec gdec soortV s0 Cor Dirk Schilderij true)
    as [H1 [H2 [H3 _]]]; [reflexivity|reflexivity|simpl; intuition discriminate|].
  exact (conj H1 (conj H2 H3)).
Qed.

(** Nothing about the painting moved physically. *)
Example schilderij_zelfde_muur : hd_error (keten c1 Schilderij) = Some Cor.
Proof. vm_compute. reflexivity. Qed.

(** Cor changes his mind and wants to keep it: by his own will alone he
    stays houder (3:111). *)
Example schilderij_cor_blijft_houder :
  stapV c1 (Inbezitneming Cor Schilderij true) = c1.
Proof.
  apply (eigen_handeling_houder_geen_effect pdec gdec soortV c1 _ Cor Schilderij).
  - split; vm_compute; [left; reflexivity|discriminate].
  - split; reflexivity.
Qed.

(** ** 4. An heir *)

(** Bram, who possesses the found bike in bad faith, dies; Erik is his heir
    (3:116): Erik possesses the bike with the same defect. *)
Example erfgenaam_kwade_trouw :
  keten (stapV s1 (Opvolging Bram Erik)) Fiets = [Erik]
  /\ goede_trouw (stapV s1 (Opvolging Bram Erik)) Fiets = false.
Proof. vm_compute. split; reflexivity. Qed.

Example erfgenaam_kwade_trouw_algemeen :
  bezit (stapV s1 (Opvolging Bram Erik)) Erik Fiets
  /\ goede_trouw (stapV s1 (Opvolging Bram Erik)) Fiets = goede_trouw s1 Fiets.
Proof.
  apply (opvolging_bezit_3_116 pdec gdec soortV). unfold bezit. vm_compute. reflexivity.
Qed.

(** Dirk, in good faith, dies: Erik inherits the house in good faith. *)
Example erfgenaam_goede_trouw :
  keten (stapV s0 (Opvolging Dirk Erik)) Woning = [Erik]
  /\ goede_trouw (stapV s0 (Opvolging Dirk Erik)) Woning = true.
Proof. vm_compute. split; reflexivity. Qed.

(** Hanna dies during the lease: Erik continues as houder. *)
Example erfgenaam_huurder : houder (stapV a1 (Opvolging Hanna Erik)) Erik Auto.
Proof.
  apply (opvolging_houderschap_3_116 pdec gdec soortV).
  - split; vm_compute; [left; reflexivity|discriminate].
  - vm_compute. intuition discriminate.
Qed.

(** Anna lent her bike to Cor; Cor dies and Anna is his heir: houderschap
    and bezit merge in Anna. *)
Definition l1 := stapV s0 (VerkrijgingVoor Cor Anna Fiets true).

Example erfgenaam_vermenging :
  keten (stapV l1 (Opvolging Cor Anna)) Fiets = [Anna].
Proof. vm_compute. reflexivity. Qed.

(** The other direction: the houder inherits from the bezitter.  The
    Verhuurder dies and Hanna, who rents his car, is his heir: she becomes
    bezitter and her houderschap ends (3:116). *)
Example erfgenaam_houder_van_bezitter :
  keten (stapV a1 (Opvolging Verhuurder Hanna)) Auto = [Hanna]
  /\ bezit (stapV a1 (Opvolging Verhuurder Hanna)) Hanna Auto
  /\ ~ houder (stapV a1 (Opvolging Verhuurder Hanna)) Hanna Auto.
Proof.
  destruct (opvolging_houder_erft_van_bezitter_3_116 pdec gdec soortV a1 Verhuurder Hanna Auto)
    as [H1 [H2 _]].
  - split; vm_compute; [left; reflexivity|discriminate].
  - unfold bezit. vm_compute. reflexivity.
  - discriminate.
  - split; [vm_compute; reflexivity|split; assumption].
Qed.

(** A three-link chain: Cor lent the painting to Bram, who lent it on to
    Anna; so Anna holds it for Bram, who holds it for Cor. *)
Definition k3 : @Toestand P G :=
  mkToestand (fun g => match g with Schilderij => [Anna; Bram; Cor] | _ => keten s0 g end)
             (fun _ => true).

Lemma k3_wf : wf k3.
Proof. intros []; repeat constructor; simpl; intuition discriminate. Qed.

(** Cor dies and Anna is his heir: the loop Anna -> Bram -> Anna
    collapses and Anna, who has the painting, is bezitter. *)
Example erfgenaam_in_keten :
  keten (stapV k3 (Opvolging Cor Anna)) Schilderij = [Anna].
Proof.
  apply (opvolging_erfgenaam_in_keten_3_116 pdec gdec soortV k3 Cor Anna Schilderij [] [Bram] []).
  - exact k3_wf.
  - discriminate.
  - left. reflexivity.
Qed.

(** Bram dies and Anna is his heir: she now holds directly for Cor. *)
Example erfgenaam_tussenhouder :
  keten (stapV k3 (Opvolging Bram Anna)) Schilderij = [Anna; Cor].
Proof.
  apply (opvolging_erfgenaam_in_keten_3_116 pdec gdec soortV k3 Bram Anna Schilderij [] [] [Cor]).
  - exact k3_wf.
  - discriminate.
  - left. reflexivity.
Qed.

(** 3:110 when the principal already possesses: Anna, whose bike Cor has
    borrowed, asks Dirk to fetch "her" bike for her.  As long as Cor has
    not handed it over, nothing changes: Cor still holds it. *)
Example verkrijging_voor_bezitter_niemand_vervalt :
  keten (stapV l1 (VerkrijgingVoor Dirk Anna Fiets true)) Fiets = [Cor; Anna]
  /\ houdt (stapV l1 (VerkrijgingVoor Dirk Anna Fiets true)) Cor Fiets.
Proof.
  split; [vm_compute; reflexivity|].
  apply (verkrijging_voor_bezitter_behoudt_houders_3_110 pdec gdec soortV).
  - unfold bezit. vm_compute. reflexivity.
  - unfold houdt. vm_compute. left. reflexivity.
Qed.

(** ** 5. A right *)

(** Cor "possesses" a claim (vordering).  The 3:115 forms are for zaken
    only and have no effect on it. *)
Example vordering_geen_constitutum :
  stapV s0 (Constitutum Cor Anna Vordering true) = s0.
Proof. apply (geen_3_115_voor_rechten pdec gdec soortV s0 Cor Anna Vordering true false). reflexivity. Qed.

(** ** 5b. Art. 3:108: the same facts, qualified differently

    Riding the bike around the block: one judge's verkeersopvatting may
    see it as an isolated exercise of power, another's as inbezitneming.
    The model takes the qualification as an argument and does not choose. *)
Inductive Feit := RitjeMetFiets (p : P).

Definition vo_los (f : Feit) : Gebeurtenis :=
  match f with RitjeMetFiets p => LosseMachtsuitoefening p Fiets end.
Definition vo_inbezitneming (f : Feit) : Gebeurtenis :=
  match f with RitjeMetFiets p => Inbezitneming p Fiets false end.

Example verkeersopvatting_beslist :
  keten (naar_verkeersopvatting pdec gdec soortV vo_los s0 [RitjeMetFiets Bram]) Fiets = [Anna]
  /\ keten (naar_verkeersopvatting pdec gdec soortV vo_inbezitneming s0 [RitjeMetFiets Bram]) Fiets = [Bram].
Proof. vm_compute. split; reflexivity. Qed.

(** ** 6. Fruits and costs (3:120 - 3:121)

    The bezitter of the house rented it out at EUR 1.000 a month: 12 months
    before the owner invoked his right, 2 months after.  He spent
    EUR 3.000 on the roof.  A court finds that an enrichment claim would be
    worth EUR 2.500.  Amounts in eurocents. *)
Open Scope Z_scope.
Definition huur : Afrekening := mkAfrekening 1200000 200000 0 300000 0 0 0 0 250000 0.

(** In good faith: he keeps the EUR 12.000 of rent, hands over the
    EUR 2.000 collected after the owner invoked his right, and gets no
    compensation for the roof, because the rent he kept already covers it. *)
Example huur_goede_trouw :
  af_te_geven_vruchten true huur = 200000 /\ vergoeding true huur 0 = 0.
Proof. split; reflexivity. Qed.

(** Not in good faith: he hands over all EUR 14.000 of rent and gets only
    EUR 2.500 for the roof (the enrichment claim), not the full EUR 3.000. *)
Example huur_kwade_trouw :
  af_te_geven_vruchten false huur = 1400000 /\ vergoeding false huur 0 = 250000.
Proof. split; reflexivity. Qed.

(** Variant: the roof (EUR 3.000) is repaired AFTER the owner invoked his
    right, enrichment for it EUR 2.500.  Even in good faith he then gets
    only EUR 2.500 (3:121 lid 3 with lid 2). *)
Definition huur_dak_na : Afrekening := mkAfrekening 1200000 200000 0 0 300000 0 0 250000 250000 0.

Example huur_dak_na_inroepen : vergoeding true huur_dak_na 0 = 250000.
Proof. reflexivity. Qed.

(** 3:120 lid 2, second sentence: costs EUR 20.000 before invocation, rent
    kept EUR 12.000, so the full compensation is EUR 8.000.  The court
    finds that EUR 1.000 of it would be unfair: asked to cut EUR 5.000, it
    can cut only EUR 1.000. *)
Definition huur_groot : Afrekening := mkAfrekening 1200000 0 0 2000000 0 0 0 0 0 100000.

Example beperking_maximaal_onbillijk_deel :
  volle_vergoeding_3_120 huur_groot = 800000 /\ vergoeding true huur_groot 500000 = 700000.
Proof. split; reflexivity. Qed.

(** 3:120 lid 4: not te goeder trouw in the sense of 3:118 (he knows the
    deed of delivery was never signed), but he believed and could believe
    he acquired possession lawfully: treated as in good faith for 3:120. *)
Example lid4_huur :
  vergoeding (goede_trouw_voor_3_120 false true) huur 0 = vergoeding true huur 0
  /\ af_te_geven_vruchten (goede_trouw_voor_3_120 false true) huur = 200000.
Proof. split; reflexivity. Qed.

(** 3:119 lid 2 for the house, a registergoed: it is established that the
    owner's predecessor was once the rightholder, and it is established
    that Dirk cannot rely on a later registered acquisition: the
    presumption gives way. *)
Definition dossier_woning : @Dossier P G :=
  mkDossier (fun p g => p = Dirk /\ g = Woning)
            (fun _ _ => False) (fun _ _ => False)
            (fun g => g = Woning) (fun p g => p = Dirk /\ g = Woning) (fun _ _ => False).

Example woning_vermoeden_wijkt :
  vermoed_bezitter dossier_woning Dirk Woning
  /\ ~ vermoed_rechthebbende registergoedV dossier_woning Dirk Woning.
Proof.
  split.
  - apply vermoeden_bezit_3_109; simpl; [split; reflexivity|tauto].
  - apply vermoeden_recht_wijkt_registergoed_3_119_lid2; simpl; [reflexivity|reflexivity|tauto].
Qed.

(** Only the predecessor's right is established, nothing about Dirk's
    registration: lid 2 does not apply and the presumption stands. *)
Definition dossier_woning_onvolledig : @Dossier P G :=
  mkDossier (fun p g => p = Dirk /\ g = Woning)
            (fun _ _ => False) (fun _ _ => False)
            (fun g => g = Woning) (fun _ _ => False) (fun _ _ => False).

Example woning_vermoeden_blijft :
  vermoed_rechthebbende registergoedV dossier_woning_onvolledig Dirk Woning.
Proof.
  apply registergoed_lid2_niet_vastgesteld_3_119; simpl; [tauto|tauto|].
  apply vermoeden_bezit_3_109; simpl; [split; reflexivity|tauto].
Qed.
