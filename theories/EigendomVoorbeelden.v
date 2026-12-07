(** * Worked examples for the eigendom slice (Boek 5, art. 5:1 - 5:24).

    Concrete people and goods; every claim is checked by computation or by
    instantiating a general theorem.  Scenarios:
    1. a found wallet (5:5, 5:6, with the date edge cases);
    2. a find on a train (5:5 lid 1 b) and handing it over (5:7);
    3. a treasure in rented land (5:13);
    4. a wheel fitted to someone else's car (5:3, 5:14, 5:2);
    5. wine of two owners mixed (5:15);
    6. a sculpture from someone else's marble (5:16);
    7. a tree planted on the neighbour's land, and a cable (5:3, 5:20);
    8. an abandoned bike, a stolen bike, an escaped parrot, a deer (5:4,
       5:18, 5:19, 5:2);
    9. an ownerless plot of land (5:24);
    10. 3:119 and 5:2 in an incoherent dossier. *)
From Stdlib Require Import List Bool ZArith.
From NLLaw Require Import Termijnen Bezit Vermoedens Eigendom Natrekking RoerendeZaken
  Vinding Onroerend EigendomSamenhang.
Import ListNotations.
Open Scope Z_scope.

Inductive P := Anna | Bert | Cor | Dirk | Ellen | Frank | Gijs | Hanna | Ivo
             | Staat | Netbeheerder.
Inductive G := Fiets | Papegaai | Hert | Wiel | Auto | Marmer | Boom | Kabel
             | Akker | Kavel.

Definition pdec : forall x y : P, {x = y} + {x <> y}.
Proof. decide equality. Defined.
Definition gdec : forall x y : G, {x = y} + {x <> y}.
Proof. decide equality. Defined.

Definition soortE (_ : G) : Soort := Zaak.
Definition roerendE (g : G) : bool :=
  match g with Akker | Kavel => false | _ => true end.

(** ** 1. A found wallet *)

(** Found in the street on 4 March 2026; reported to the municipality
    with due speed the same day; the finder keeps it. *)
Definition portemonnee : Vondst :=
  mkVondst (Aangifte (mkDatum 2026 3 4) true) false false false None false false true None.

Example portemonnee_nog_niet : vinder_eigenaar_op portemonnee (mkDatum 2027 3 4) = false.
Proof. reflexivity. Qed.

Example portemonnee_eigenaar : vinder_eigenaar_op portemonnee (mkDatum 2027 3 5) = true.
Proof. reflexivity. Qed.

(** By the general theorems, not only by computation: *)
Example portemonnee_algemeen : forall t,
  datum_leb (mkDatum 2027 3 5) t = true -> vinder_eigenaar_op portemonnee t = true.
Proof. intros t H. exact (vinder_blijft_eigenaar_5_6 portemonnee _ t portemonnee_eigenaar H). Qed.

(** The owner reports to the municipality on the anniversary itself: in
    time (5:6 lid 4); the finder never acquires. *)
Definition portemonnee_terug : Vondst :=
  mkVondst (Aangifte (mkDatum 2026 3 4) true) false false false None false false true
           (Some (mkDatum 2027 3 4)).

Example portemonnee_terug_nooit : forall t, vinder_eigenaar_op portemonnee_terug t = false.
Proof. intros t. apply (rechthebbende_tijdig_5_6_lid4 _ (mkDatum 2026 3 4) (mkDatum 2027 3 4)); reflexivity. Qed.

(** One day too late: the finder is owner from 5 March 2027. *)
Definition portemonnee_te_laat : Vondst :=
  mkVondst (Aangifte (mkDatum 2026 3 4) true) false false false None false false true
           (Some (mkDatum 2027 3 5)).

Example portemonnee_te_laat_eigenaar : vinder_eigenaar_op portemonnee_te_laat (mkDatum 2027 3 5) = true.
Proof. reflexivity. Qed.

(** Reported on 29 February 2028: the year ends with 28 February 2029
    (the nonexistent 29 February collapses to the end of the month), so
    the finder is owner from 1 March 2029. *)
Definition portemonnee_schrikkel : Vondst :=
  mkVondst (Aangifte (mkDatum 2028 2 29) true) false false false None false false true None.

Example portemonnee_schrikkel_grens :
  vinder_eigenaar_op portemonnee_schrikkel (mkDatum 2029 2 28) = false
  /\ vinder_eigenaar_op portemonnee_schrikkel (mkDatum 2029 3 1) = true.
Proof. split; reflexivity. Qed.

(** Reported too late ("met bekwame spoed" not met: an input): never. *)
Example portemonnee_traag : forall t,
  vinder_eigenaar_op (mkVondst (Aangifte (mkDatum 2026 4 30) false) false false false None
                               false false true None) t = false.
Proof. intros t. apply (trage_aangifte_geen_eigendom_5_6 _ (mkDatum 2026 4 30)). reflexivity. Qed.

(** A finder who gives it in custody to the municipality, which keeps it
    a year: after one month more the mayor may dispose of it (5:11),
    unless the finder comes for it in time. *)
Example portemonnee_5_11 :
  burgemeester_bevoegd_5_11 (mkDatum 2026 3 4) None (mkDatum 2027 4 4) = false
  /\ burgemeester_bevoegd_5_11 (mkDatum 2026 3 4) None (mkDatum 2027 4 5) = true
  /\ burgemeester_bevoegd_5_11 (mkDatum 2026 3 4) (Some (mkDatum 2027 4 1)) (mkDatum 2027 6 1) = false.
Proof. repeat split; reflexivity. Qed.

(** A cheap umbrella given into custody on the finder's own initiative:
    5:6 lid 2; the mayor may dispose of it three months later; the finder
    never acquires. *)
Definition paraplu : Vondst :=
  mkVondst (Aangifte (mkDatum 2026 10 31) true) false false false (Some (mkDatum 2026 10 31))
           false true true None.

Example paraplu_lid2 :
  burgemeester_bevoegd_op paraplu false (mkDatum 2027 1 31) = false
  /\ burgemeester_bevoegd_op paraplu false (mkDatum 2027 2 1) = true
  /\ (forall t, vinder_eigenaar_op paraplu t = false).
Proof. split; [reflexivity|split; [reflexivity|]]. intros t. apply lid2_sluit_lid1_uit_5_6. reflexivity. Qed.

(** ** 2. Found on a train *)

(** Reported to the municipality, but the operator was not told (5:5
    lid 1 b): the duties are not met; no ownership, no reward. *)
Definition trein : Vondst :=
  mkVondst (Aangifte (mkDatum 2026 6 1) true) true false false None false false true None.

Example trein_geen_eigendom : forall t, vinder_eigenaar_op trein t = false.
Proof. intros t. unfold vinder_eigenaar_op. reflexivity. Qed.

Example trein_geen_beloning : beloningsrecht_5_10_lid2 trein false = false.
Proof. reflexivity. Qed.

(** Telling the operator as well satisfies b; but if the finder hands it
    to the conductor at once (5:7), he loses the reward. *)
Definition trein_gemeld : Vondst :=
  mkVondst (Aangifte (mkDatum 2026 6 1) true) true true false None false false true None.

Example trein_gemeld_beloning :
  beloningsrecht_5_10_lid2 trein_gemeld false = true
  /\ beloningsrecht_5_10_lid2 trein_gemeld true = false.
Proof. split; reflexivity. Qed.

(** ** 3. A treasure in rented land *)

(** Hanna owns the land, Gijs rents it.  Gijs digs up a treasure: half
    each.  If Hanna finds it herself, it is hers alone.  If Ivo, a worker,
    finds it, Ivo and Hanna share and the tenant Gijs gets nothing. *)
Example schat_huurder : schat_5_13 pdec Gijs Hanna = Mede [(Gijs, 1); (Hanna, 1)].
Proof. reflexivity. Qed.

Example schat_eigenaar : schat_5_13 pdec Hanna Hanna = Alleen Hanna.
Proof. reflexivity. Qed.

Example schat_arbeider_huurder_niets : ~ is_gerechtigd (schat_5_13 pdec Ivo Hanna) Gijs.
Proof. intros H. destruct (schat_geen_derde_5_13 pdec Ivo Hanna Gijs H); discriminate. Qed.

(** ** 4. A wheel fitted to someone else's car *)

(** Anna's wheel (value 200) is fitted to Bert's car (value 8000).
    [aanmerkelijk a b := a >= 2 b] is an illustrative input. *)
Definition aanm (a b : Z) : bool := a >=? 2 * b.

Example wiel_hoofdzaak : hoofdzaak_5_14_lid3 aanm None 200 8000 = TweedeHoofd.
Proof. reflexivity. Qed.

Example wiel_5_14 :
  natrekking_5_14 pdec Anna Bert 200 8000 (hoofdzaak_5_14_lid3 aanm None 200 8000) = Some (Alleen Bert).
Proof. apply hoofdzaak_eigenaar_5_14_lid1. reflexivity. Qed.

(** The same through 5:3: the wheel becomes a bestanddeel of the car. *)
Definition eig0 (g : G) : Eigenaarschap P :=
  match g with
  | Wiel => Alleen Anna | Auto => Alleen Bert | Marmer => Alleen Dirk
  | Boom => Alleen Ellen | Akker => Alleen Frank | Kabel => Alleen Netbeheerder
  | Fiets => Alleen Anna | Papegaai => Alleen Anna | Hert => Alleen Cor
  | Kavel => Niemand
  end.
Definition deel0 (_ : G) : option G := None.
Definition geen_wet (_ : G) : bool := false.

Example wiel_5_3 :
  eig_5_3 (maak_deel gdec deel0 Wiel Auto) geen_wet eig0 2 Wiel = Alleen Bert
  /\ eig_5_3 (maak_deel gdec deel0 Wiel Auto) geen_wet eig0 1 Auto = Alleen Bert.
Proof.
  destruct (natrekking_via_5_3 gdec deel0 geen_wet eig0 Wiel Auto 1) as [H1 H2];
    [reflexivity|split; [discriminate|exact I]|exact I|].
  split; [rewrite H1|rewrite H2]; reflexivity.
Qed.

(** Anna can no longer claim the wheel from Bert under 5:2. *)
Example wiel_geen_revindicatie : forall R s,
  ~ bevoegd_op_te_eisen_5_2 (eig_5_3 (maak_deel gdec deel0 Wiel Auto) geen_wet eig0 2)
                            R s Anna Bert Wiel.
Proof.
  intros R s. apply alleen_eigenaar_eist_op_5_2. rewrite (proj1 wiel_5_3). discriminate.
Qed.

(** ** 5. Wine of two owners mixed *)

(** Cor's wine (value 3000) and Dirk's (2000) are mixed in one vat.
    Neither value "aanmerkelijk" exceeds the other: co-ownership 3:2. *)
Example wijn_5_15 :
  vermenging_5_15 pdec Cor Dirk 3000 2000 (hoofdzaak_5_14_lid3 aanm None 3000 2000)
  = Some (Mede [(Cor, 3000); (Dirk, 2000)]).
Proof. reflexivity. Qed.

(** With 5000 against 2000, Cor's wine is the hoofdzaak: Cor owns all. *)
Example wijn_hoofdzaak :
  vermenging_5_15 pdec Cor Dirk 5000 2000 (hoofdzaak_5_14_lid3 aanm None 5000 2000)
  = Some (Alleen Cor).
Proof. reflexivity. Qed.

(** If custom says Dirk's (rare) wine is the hoofdzaak while Cor's value
    is considerably higher, 5:14 lid 3 gives no answer. *)
Example wijn_strijdig :
  vermenging_5_15 pdec Cor Dirk 5000 2000 (hoofdzaak_5_14_lid3 aanm (Some false) 5000 2000) = None.
Proof. reflexivity. Qed.

(** ** 6. A sculpture from someone else's marble *)

(** Cor carves a statue for himself from Dirk's marble (value 500); his
    work justifies the acquisition: Cor owns it (5:16 lid 2). *)
Definition beeld := mkVorming Cor [(Dirk, 500)] true None.
Example beeld_cor : vorming_5_16 pdec beeld = Alleen Cor.
Proof. reflexivity. Qed.

(** Only a few scratches (costs too slight): Dirk keeps it (lid 1). *)
Example beeld_gering : vorming_5_16 pdec (mkVorming Cor [(Dirk, 500)] false None) = Alleen Dirk.
Proof. reflexivity. Qed.

(** Commissioned by Dirk ("doet vormen") from his own marble: Dirk. *)
Example beeld_opdracht : vorming_5_16 pdec (mkVorming Dirk [(Dirk, 500)] true None) = Alleen Dirk.
Proof. reflexivity. Qed.

(** BeeldDief: Cor stole the marble.  5:16 has no good-faith condition,
    so the answer is the same; the theft matters for liability (Boek 6),
    not for 5:16. *)
Definition beeld_dief := mkVorming Cor [(Dirk, 500)] true None.
Example beeld_dief_eigenaar : vorming_5_16 pdec beeld_dief = Alleen Cor.
Proof. reflexivity. Qed.

(** Partly his own marble: still lid 2. *)
Example beeld_deels_eigen : vorming_5_16 pdec (mkVorming Cor [(Cor, 100); (Dirk, 500)] true None) = Alleen Cor.
Proof. reflexivity. Qed.

(** ** 7. A tree on the neighbour's land; a cable *)

(** Ellen plants her tree on Frank's field; it roots there.  The tree is
    a bestanddeel of the field (input), so it is Frank's by 5:3, and by
    5:20 lid 1 f.  The cable of the network operator in Frank's field is
    a bestanddeel too, but 5:20 lid 2 provides otherwise. *)
Definition deel_akker (g : G) : option G :=
  match g with Boom | Kabel => Some Akker | _ => None end.
Definition wet_akker (g : G) : bool := match g with Kabel => true | _ => false end.

Example boom_frank : eig_5_3 deel_akker wet_akker eig0 2 Boom = Alleen Frank.
Proof.
  rewrite (bestanddeel_volgt_5_3 deel_akker wet_akker eig0 1 Boom Akker); [|reflexivity|reflexivity|exact I].
  reflexivity.
Qed.

Example boom_5_20 : eigenaar_5_20 Frank (Beplanting true) = Some Frank.
Proof. reflexivity. Qed.

Example kabel_netbeheerder : forall n, eig_5_3 deel_akker wet_akker eig0 n Kabel = Alleen Netbeheerder.
Proof. intros n. rewrite wet_anders_5_3; reflexivity. Qed.

Example kabel_5_20 : eigenaar_5_20 Frank (Net Netbeheerder) = Some Netbeheerder.
Proof. reflexivity. Qed.

(** ** 8. Bikes and animals *)

Definition st0 : @Stand P G :=
  mkStand (mkToestand (fun g => match g with
                                | Fiets | Papegaai => [Anna] | Hert => [Cor] | _ => [] end)
                      (fun _ => true))
          eig0.

Definition inbezitE := inbezitneming_5_4 pdec gdec soortE roerendE.
Definition prijsgevenE := prijsgeven_5_18 pdec gdec soortE roerendE.

(** Anna puts her old bike out with the rubbish, meaning to be rid of it
    (5:18); Bert takes it (5:4): Bert is owner. *)
Example fiets_weggegooid : eigendom (inbezitE (prijsgevenE st0 Anna Fiets true) Bert Fiets false) Fiets = Alleen Bert.
Proof. apply prijsgeven_dan_occupatie; reflexivity. Qed.

(** Anna merely loses it (no oogmerk): it stays hers; Bert who finds and
    keeps it becomes possessor, not owner, and Anna may claim it from him
    (5:2). *)
Definition st_verloren := inbezitE (prijsgevenE st0 Anna Fiets false) Bert Fiets false.

Example fiets_verloren_eigendom : eigendom st_verloren Fiets = Alleen Anna.
Proof. reflexivity. Qed.

Example fiets_verloren_revindicatie :
  bevoegd_op_te_eisen_5_2 (eigendom st_verloren) (fun _ _ => False) (bezitstand st_verloren) Anna Bert Fiets.
Proof.
  unfold bevoegd_op_te_eisen_5_2, houdt.
  split; [reflexivity|split; [vm_compute; auto|split; [discriminate|intros []]]].
Qed.

(** Bert steals it straight from Anna: no change of ownership (5:4 needs
    a thing that belongs to nobody). *)
Example fiets_diefstal : eigendom (inbezitE st0 Bert Fiets false) = eig0.
Proof. apply geen_eigendom_door_inbezitneming_van_andermans_zaak. discriminate. Qed.

(** Anna's parrot (tame) flies off and has not become feral: still hers;
    Bert who catches it gets possession, not ownership. *)
Definition ontsnapt := mkDierFeiten true true false true false false.

Example papegaai_anna :
  eigendom (inbezitE (dier_5_19 gdec st0 Papegaai ontsnapt) Bert Papegaai true) Papegaai = Alleen Anna.
Proof. reflexivity. Qed.

(** Cor's deer (a wild animal) escapes and Cor does not try to recapture
    it at once: ownership lost (5:19 lid 2); Bert who catches it owns it. *)
Definition hert_vrij := mkDierFeiten false false false true false false.

Example hert_bert :
  eigendom (inbezitE (dier_5_19 gdec st0 Hert hert_vrij) Bert Hert true) Hert = Alleen Bert.
Proof. apply dier_verloren_dan_occupatie; [reflexivity|reflexivity|simpl; intuition discriminate]. Qed.

(** ** 9. An ownerless plot *)

Example kavel_staat : eigendom_5_24 roerendE Staat eig0 Kavel = Alleen Staat.
Proof. reflexivity. Qed.

Example kavel_geen_occupatie :
  eigendom_5_24 roerendE Staat (eigendom (inbezitE st0 Bert Kavel true)) Kavel = Alleen Staat.
Proof. apply geen_occupatie_onroerend_5_4_5_24; reflexivity. Qed.

(** ** 10. 3:119 against 5:2 in an incoherent dossier *)

(** Anna's ownership of the bike is established, Bert's holding too, but
    the dossier records no counter-evidence against Bert's right: then
    both the 5:2 claim and Bert's 3:119 presumption are established.  The
    coherence premise of [opeising_weerlegt_3_119_5_2] is needed. *)
Definition dossier_los : @Dossier P G :=
  mkDossier (fun p g => p = Bert /\ g = Fiets) (fun _ _ => False) (fun _ _ => False)
            (fun _ => False) (fun _ _ => False) (fun _ _ => False).
Definition ve_anna (p : P) (g : G) : Prop := p = Anna /\ g = Fiets.

Example dossier_los_beide :
  opeising_vastgesteld ve_anna (fun _ _ => False) dossier_los Anna Bert Fiets
  /\ vermoed_rechthebbende (fun _ => False) dossier_los Bert Fiets
  /\ ~ samenhangend ve_anna dossier_los.
Proof.
  split; [repeat split; [discriminate|intros []]|].
  split; [split; [split; [split; reflexivity|intros []]|intros [[]|[[] _]]]|].
  intros H. exact (H Anna Bert Fiets (conj eq_refl eq_refl) ltac:(discriminate)).
Qed.
