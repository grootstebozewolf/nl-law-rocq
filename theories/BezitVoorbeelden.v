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

(** 3:125: Anna had acquired possession; she lost it on 3 March 2026 and
    sues on 1 November 2026; Bram has no better right. *)
Example fiets_bezitsvordering :
  bezitsvordering_toewijsbaar_3_125 (bezit s0 Anna Fiets)
    (mkDatum 2026 3 3) (mkDatum 2026 11 1) False False.
Proof.
  apply bezitsvordering_3_125; [reflexivity|reflexivity|tauto].
Qed.

(** On 3 March 2027 she is still in time; on 4 March 2027 the possessory
    action is barred (her owner's claim under Boek 5 is a separate matter). *)
Example fiets_termijn :
  binnen_het_jaar (mkDatum 2026 3 3) (mkDatum 2027 3 3) = true
  /\ binnen_het_jaar (mkDatum 2026 3 3) (mkDatum 2027 3 4) = false.
Proof. split; reflexivity. Qed.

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
  { apply (houder_eigen_wil_3_111 pdec gdec soortV eigen_wil a1 Hanna Auto).
    - split; vm_compute; [left; reflexivity|discriminate].
    - repeat constructor. }
  split; [exact E|]. rewrite E. unfold bezit. vm_compute. discriminate.
Qed.

(** Only a tegenspraak of the Verhuurder's right (e.g. refusing to return
    the car and claiming to be owner) changes her title (3:111). *)
Example auto_tegenspraak :
  keten (stapV a1 (Tegenspraak Hanna Auto false)) Auto = [Hanna]
  /\ goede_trouw (stapV a1 (Tegenspraak Hanna Auto false)) Auto = false.
Proof. vm_compute. split; reflexivity. Qed.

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
  destruct (constitutum_possessorium_3_115a pdec gdec soortV s0 Cor Dirk Schilderij true)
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
  apply (eigen_handeling_verandert_niets pdec gdec soortV c1 _ Cor Schilderij).
  - unfold houdt. vm_compute. left. reflexivity.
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

(** ** 5. A right *)

(** Cor "possesses" a claim (vordering).  The 3:115 forms are for zaken
    only and have no effect on it. *)
Example vordering_geen_constitutum :
  stapV s0 (Constitutum Cor Anna Vordering true) = s0.
Proof. apply (geen_3_115_voor_rechten pdec gdec soortV s0 Cor Anna Vordering true false). reflexivity. Qed.

(** ** 6. Fruits and costs (3:120 - 3:121)

    The bezitter of the house rented it out at EUR 1.000 a month: 12 months
    before the owner invoked his right, 2 months after.  He spent
    EUR 3.000 on the roof.  A court finds that an enrichment claim would be
    worth EUR 2.500.  Amounts in eurocents. *)
Open Scope Z_scope.
Definition huur : Afrekening := mkAfrekening 1200000 200000 0 300000 0 250000.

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

(** 3:119 lid 2 for the house, a registergoed: the owner shows that his
    predecessor was once the rightholder, and the bezitter has no later
    registered acquisition: the presumption gives way. *)
Definition dossier_woning : @Dossier P G :=
  mkDossier (fun p g => p = Dirk /\ g = Woning)
            (fun _ _ => False) (fun _ _ => False)
            (fun g => g = Woning) (fun _ _ => False) (fun _ _ => False).

Example woning_vermoeden_wijkt :
  vermoed_bezitter dossier_woning Dirk Woning
  /\ ~ vermoed_rechthebbende registergoedV dossier_woning Dirk Woning.
Proof.
  split.
  - apply vermoeden_bezit_3_109; simpl; [split; reflexivity|tauto].
  - apply vermoeden_recht_wijkt_registergoed_3_119_lid2; simpl; [reflexivity|reflexivity|tauto].
Qed.
