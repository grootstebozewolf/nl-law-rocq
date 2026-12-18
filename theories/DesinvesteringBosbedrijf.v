(** * Cycle 11 (2026-12-16), RED: art. 3.47 lid 3 Wet IB 2001 claws back the
      investeringsaftrek when an asset comes to fall under the
      double-taxation exclusion of art. 3.45 lid 1 onderdeel a onder 2°, but
      not when it comes to fall under the bosbedrijf exclusion onder 1° of
      the same onderdeel.

    Statute (official consolidated XML, BWBR0011353, versions 2026-01-01_1
    and 2026-02-21_0, same text; extracts in
    sources/IB2001_art3.47_lid3_3.45_3.11_2001-2026.txt):

      art. 3.47 lid 1: "Indien in een kalenderjaar tegen overdrachtsprijzen
       voor een bedrag van meer dan € 2.900 aan goederen wordt vervreemd,
       wordt van de overdrachtsprijzen een gelijk percentage als ter zake van
       de investering in die goederen als investeringsaftrek in aanmerking
       is genomen, ten bate van de winst over dat jaar gebracht
       (desinvesteringsbijtelling)."
      art. 3.47 lid 2: "Desinvesteringsbijtelling heeft alleen plaats
       voorzover de vervreemding plaatsvindt binnen vijf jaar na het begin
       van het kalenderjaar waarin de investering heeft plaatsgevonden en
       wordt over geen hoger bedrag berekend dan het investeringsbedrag
       voorzover daarover investeringsaftrek in aanmerking is genomen."
      art. 3.47 lid 3: "Met vervreemding wordt gelijkgesteld: a. het
       onttrekken van een goed aan de onderneming; b. het wijzigen van de
       bestemming van een goed zodanig dat dit gaat voldoen aan de
       omschrijving van artikel 3.45, tweede lid, onderdeel a, en vierde
       lid, onderdeel a, en c. het wijzigen van de bestemming van een goed
       zodanig dat dit gaat voldoen aan de omschrijving van artikel 3.45,
       eerste lid, onderdeel a, onder 2°."
      art. 3.47 lid 4: "Voor de toepassing van het derde lid geldt de waarde
       in het economische verkeer van het goed als overdrachtsprijs."
      art. 3.45 lid 1: "Voor de investeringsaftrek behoren niet tot de
       bedrijfsmiddelen: a. bedrijfsmiddelen die zijn bestemd om – direct of
       indirect – hoofdzakelijk te worden gebruikt: 1°. voor de uitoefening
       van het bosbedrijf als bedoeld in artikel 3.11, eerste lid, tenzij de
       voordelen daaruit volgens artikel 3.11, tweede lid, tot de winst
       behoren; 2°. voor het drijven van een onderneming, of een gedeelte van
       een onderneming, op de winst waarvan een regeling ter voorkoming van
       dubbele belasting van toepassing is; [...]"
      art. 3.11 lid 1: "Tot de winst behoren niet voordelen uit bosbedrijf."
       Lid 2: on request the inspecteur switches lid 1 off, "tot
       wederopzegging door de belastingplichtige maar ten minste voor tien
       jaar"; lid 3 speaks of the moment "waarop het eerste lid weer van
       toepassing is".

    The defect.  Onder 1° and onder 2° exclude an asset for the same reason:
    its yield is not taxed in the Netherlands (exempt bosbedrijf voordelen;
    profit relieved under a double-taxation rule).  Art. 3.47 lid 3 c claws
    the aftrek back when, within five years, the destination of an asset
    changes so that it falls under onder 2°; nothing in lid 3 does so for
    onder 1°.  A tractor bought for akkerbouw (KIA € 14.000) and moved a
    year later to the exempt bosbedrijf of the same enterprise keeps the
    whole aftrek, while the same tractor moved to a German vaste inrichting
    gives a desinvesteringsbijtelling, and the same tractor bought for the
    bosbedrijf would have had no aftrek at all.  The same holds when the
    asset stays in the bosbedrijf and only the verzoek of art. 3.11 lid 2
    ends, so that the voordelen become exempt again.  Wording since the
    original text (Stb. 2000, 215, in werking 2001-01-01, then "onderdeel b,
    onder 2°"), relettered by Stb. 2013, 565, art. I, onderdeel E
    (Belastingplan 2014; in werking 2014-01-01).

    Faithful encoding.  The facts about the asset before and after the
    event are inputs, so are the open-textured "onttrekken [...] aan de
    onderneming" and "wijzigen van de bestemming".  "Gaat voldoen aan de
    omschrijving" is read as: did not satisfy it before, does after.  Lid 3
    b is read disjunctively (lid 2 a or lid 4 a), the reading under which it
    has any effect; none of the scenarios below involves lid 3 b, so the QEX
    holds under either reading.  Abstractions: one goed, one event; the
    € 2.900 threshold of lid 1 is applied to that one goed; lid 5 and 6
    (ongedaan maken), lid 7 (ministerial exemption) and art. 3.51 are not
    modelled; the percentage of lid 1 is aftrek / investeringsbedrag,
    computed with integer division (exact in all scenarios below). *)

From Stdlib Require Import ZArith List Bool Lia.
Import ListNotations.
From NLLaw Require Import InvesteringsaftrekCaribisch.

(** The facts about a goed at one moment, as inputs. *)
Record GoedStand : Type := mkGoedStand {
  st_bos : bool;          (* "hoofdzakelijk [...] gebruikt voor de uitoefening van het bosbedrijf" *)
  st_bos_in_winst : bool; (* a verzoek under art. 3.11 lid 2 is in force: bosbedrijf voordelen are winst *)
  st_dta : bool;          (* 3.45 lid 1 a 2°: used for an onderneming with double-taxation relief *)
  st_derden : bool;       (* 3.45 lid 2 a: ter beschikking aan derden *)
  st_lid4a : bool         (* 3.45 lid 4 a: ter beschikking aan non-residents or relieved enterprises *)
}.

(** The descriptions ("omschrijvingen") of art. 3.45 that art. 3.47 lid 3
    refers to, and the one it does not. *)
Definition omschrijving_1a1 (s : GoedStand) : bool := st_bos s && negb (st_bos_in_winst s).
Definition omschrijving_1a2 (s : GoedStand) : bool := st_dta s.
Definition omschrijving_2a (s : GoedStand) : bool := st_derden s.
Definition omschrijving_4a (s : GoedStand) : bool := st_lid4a s.

(** "gaat voldoen aan de omschrijving": not before, but after. *)
Definition gaat_voldoen (om : GoedStand -> bool) (v n : GoedStand) : bool := negb (om v) && om n.

(** One event within the life of the goed. *)
Record Overgang : Type := mkOv {
  voor : GoedStand;
  na : GoedStand;
  onttrokken : bool;            (* "het onttrekken van een goed aan de onderneming" *)
  bestemming_gewijzigd : bool   (* "het wijzigen van de bestemming van een goed" *)
}.

(** "het wijzigen van de bestemming van een goed zodanig dat dit gaat
    voldoen aan de omschrijving van [om]": the pattern of lid 3 b and c. *)
Definition door_bestemming (om : GoedStand -> bool) (o : Overgang) : bool :=
  bestemming_gewijzigd o && gaat_voldoen om (voor o) (na o).

(** Art. 3.47 lid 3 as DATA: a list of onderdelen, each with its letter
    (1 = a, 2 = b, ...) and the events it treats as a vervreemding.  An
    event is a deemed vervreemding if some onderdeel catches it.  The current
    and the amended lid 3 (Green) are two such lists. *)
Record Gelijkstelling : Type := mkG { g_letter : nat; g_treft : Overgang -> bool }.

Definition gelijkgesteld_met (lid3 : list Gelijkstelling) (o : Overgang) : bool :=
  existsb (fun g => g_treft g o) lid3.

Lemma gelijkgesteld_met_app : forall l1 l2 o,
  gelijkgesteld_met (l1 ++ l2) o = gelijkgesteld_met l1 o || gelijkgesteld_met l2 o.
Proof. intros. unfold gelijkgesteld_met. apply existsb_app. Qed.

(** Art. 3.47 lid 3 as in force (2014 to 2026 lettering). *)
Definition lid3_a (o : Overgang) : bool := onttrokken o.
Definition lid3_b (o : Overgang) : bool :=
  door_bestemming omschrijving_2a o || door_bestemming omschrijving_4a o.
Definition lid3_c (o : Overgang) : bool := door_bestemming omschrijving_1a2 o.

Definition lid3_2026 : list Gelijkstelling :=
  [ mkG 1 lid3_a; mkG 2 lid3_b; mkG 3 lid3_c ].

Definition gelijkgesteld_2026 (o : Overgang) : bool := gelijkgesteld_met lid3_2026 o.

(** The list says what the text says, written out. *)
Lemma gelijkgesteld_2026_formule : forall o,
  gelijkgesteld_2026 o =
  onttrokken o
  || (bestemming_gewijzigd o
      && (gaat_voldoen omschrijving_2a (voor o) (na o) || gaat_voldoen omschrijving_4a (voor o) (na o)))
  || (bestemming_gewijzigd o && gaat_voldoen omschrijving_1a2 (voor o) (na o)).
Proof.
  intros o. unfold gelijkgesteld_2026, gelijkgesteld_met, lid3_2026, lid3_a, lid3_b,
    lid3_c, door_bestemming; cbn.
  destruct (onttrokken o), (bestemming_gewijzigd o), (gaat_voldoen omschrijving_2a (voor o) (na o)),
    (gaat_voldoen omschrijving_4a (voor o) (na o)), (gaat_voldoen omschrijving_1a2 (voor o) (na o));
    reflexivity.
Qed.

Local Open Scope Z_scope.

(** Art. 3.47 lid 1, 2 and 4 for one goed, amounts in cents: [aftrek] the
    investeringsaftrek taken, [invest] the investeringsbedrag, [wev] the
    waarde in het economische verkeer (overdrachtsprijs, lid 4),
    [binnen_termijn] whether the event falls within five years after the
    beginning of the year of investment.  [gelijk] is the rule of lid 3. *)
Definition bijtelling (gelijk : Overgang -> bool) (o : Overgang)
    (aftrek invest wev : Z) (binnen_termijn : bool) : Z :=
  if gelijk o && binnen_termijn && (290000 <? wev) && (0 <? invest)
  then aftrek * Z.min wev invest / invest
  else 0.

(** Lid 1 knows one percentage: for a given event, the bijtelling is either
    nothing or the whole [aftrek] share (the value with every rule that
    catches the event). *)
Lemma bijtelling_alles_of_niets : forall gelijk o aftrek invest wev t,
  bijtelling gelijk o aftrek invest wev t = 0
  \/ bijtelling gelijk o aftrek invest wev t = bijtelling (fun _ => true) o aftrek invest wev t.
Proof.
  intros. unfold bijtelling. destruct (gelijk o); cbn; [right|left]; reflexivity.
Qed.

(** The bijtelling depends on the rule only through its verdict on the event. *)
Lemma bijtelling_regel_ext : forall g1 g2 o aftrek invest wev t,
  g1 o = g2 o ->
  bijtelling g1 o aftrek invest wev t = bijtelling g2 o aftrek invest wev t.
Proof. intros g1 g2 o aftrek invest wev t H. unfold bijtelling. now rewrite H. Qed.

(** More aftrek, no less bijtelling. *)
Lemma bijtelling_mono_aftrek : forall gelijk o x y invest wev t,
  x <= y -> bijtelling gelijk o x invest wev t <= bijtelling gelijk o y invest wev t.
Proof.
  intros gelijk o x y invest wev t Hxy. unfold bijtelling.
  destruct (gelijk o), t; cbn; try lia.
  destruct (290000 <? wev) eqn:Hw; cbn; try lia.
  destruct (0 <? invest) eqn:Hi; cbn; try lia.
  apply Z.ltb_lt in Hw. apply Z.ltb_lt in Hi.
  apply Z.div_le_mono; [lia|]. apply Z.mul_le_mono_nonneg_r; lia.
Qed.

(** The KIA of art. 3.41 lid 2 (2026) in cents, for one investment, through
    the table of [InvesteringsaftrekCaribisch] (no Caribbean deviation). *)
Definition kia_centen (b : Bedrijfsmiddel) (i : Z) : Z := kia_bm [] b i / S_kia.

(** QEX 1.  Bert runs a mixed enterprise in the Netherlands: akkerbouw and a
    bosbedrijf, no verzoek under art. 3.11 lid 2.  In 2026 he buys a
    tractor for € 50.000, bestemd hoofdzakelijk for the akkerbouw. *)
Definition tractor_akkerbouw : Bedrijfsmiddel := {|
  bos := false; bos_in_winst := false; dta := false; overig_lid1 := false;
  kia_lid2 := false; tbs_buitenland := false; tbs_dta := false;
  onder_2500 := false; caribisch := false |}.

Theorem dv_kia_2026 : kia_centen tractor_akkerbouw 5000000 = 1400000.
Proof. reflexivity. Qed.

(** Bought for the bosbedrijf, the tractor would have had no KIA. *)
Theorem dv_kia_bos_bij_aanvang : kia_centen tractor_binnenland 5000000 = 0.
Proof. reflexivity. Qed.

Definition akkerbouw : GoedStand := mkGoedStand false false false false false.
Definition bosbedrijf_vrijgesteld : GoedStand := mkGoedStand true false false false false.
Definition vaste_inrichting_buitenland : GoedStand := mkGoedStand false false true false false.

(** In 2027 Bert stops the akkerbouw; the tractor is now used mainly in the
    bosbedrijf.  It stays in his enterprise (nothing onttrokken); its
    waarde in het economische verkeer is € 40.000. *)
Definition bert_2027 : Overgang := mkOv akkerbouw bosbedrijf_vrijgesteld false true.

Theorem dv_qex_geen_bijtelling :
  bijtelling gelijkgesteld_2026 bert_2027 1400000 5000000 4000000 true = 0.
Proof. reflexivity. Qed.

(** Carla does the same with the same tractor, but moves it to a vaste
    inrichting in Germany (onder 2°): € 11.200 bijtelling (28% of € 40.000). *)
Definition carla_2027 : Overgang := mkOv akkerbouw vaste_inrichting_buitenland false true.

Theorem dv_buitenland_wel_bijtelling :
  bijtelling gelijkgesteld_2026 carla_2027 1400000 5000000 4000000 true = 1120000.
Proof. reflexivity. Qed.

(** QEX 2.  Dirk's bosbedrijf has been under a verzoek of art. 3.11 lid 2
    since 2018 (voordelen in the winst).  In 2026 he buys a forestry machine
    for € 50.000: KIA € 14.000 (3.45 lid 1 a 1° does not apply, "tenzij").
    He ends the verzoek with effect from 2028-01-01 (after ten years); the
    voordelen are exempt again, the machine stays where it was. *)
Definition bosmachine_in_winst : Bedrijfsmiddel := {|
  bos := true; bos_in_winst := true; dta := false; overig_lid1 := false;
  kia_lid2 := false; tbs_buitenland := false; tbs_dta := false;
  onder_2500 := false; caribisch := false |}.

Theorem dv_kia_dirk : kia_centen bosmachine_in_winst 5000000 = 1400000.
Proof. reflexivity. Qed.

Definition bosbedrijf_in_winst : GoedStand := mkGoedStand true true false false false.
Definition dirk_2028 : Overgang := mkOv bosbedrijf_in_winst bosbedrijf_vrijgesteld false false.

Theorem dv_qex_verzoek_eindigt :
  omschrijving_1a1 (voor dirk_2028) = false /\ omschrijving_1a1 (na dirk_2028) = true
  /\ bijtelling gelijkgesteld_2026 dirk_2028 1400000 5000000 4500000 true = 0.
Proof. repeat split; reflexivity. Qed.

(** The general shape: lid 3 never looks at the bosbedrijf facts.  Erasing
    them changes nothing, for every event. *)
Definition zonder_bos_stand (s : GoedStand) : GoedStand :=
  mkGoedStand false false (st_dta s) (st_derden s) (st_lid4a s).
Definition zonder_bos (o : Overgang) : Overgang :=
  mkOv (zonder_bos_stand (voor o)) (zonder_bos_stand (na o)) (onttrokken o) (bestemming_gewijzigd o).

Theorem dv_lid3_blind_voor_bosbedrijf : forall o,
  gelijkgesteld_2026 o = gelijkgesteld_2026 (zonder_bos o).
Proof. intros [[] [] ? ?]; reflexivity. Qed.

(** Hence: an event that changes only the bosbedrijf facts (whatever it does
    to onder 1°) and withdraws nothing is never a deemed vervreemding. *)
Theorem dv_alleen_bos_nooit_gelijkgesteld : forall o,
  onttrokken o = false ->
  st_dta (voor o) = st_dta (na o) ->
  st_derden (voor o) = st_derden (na o) ->
  st_lid4a (voor o) = st_lid4a (na o) ->
  gelijkgesteld_2026 o = false.
Proof.
  intros [[b1 w1 d1 t1 l1] [b2 w2 d2 t2 l2] ot bg] H0 Hd Ht Hl; cbn in *.
  subst. destruct d2, t2, l2, bg; reflexivity.
Qed.

(** The asymmetry in one statement: the same change of destination, into
    onder 2° a deemed vervreemding, into onder 1° not. *)
Theorem dv_asymmetrie :
  gaat_voldoen omschrijving_1a1 akkerbouw bosbedrijf_vrijgesteld = true
  /\ gelijkgesteld_2026 bert_2027 = false
  /\ gaat_voldoen omschrijving_1a2 akkerbouw vaste_inrichting_buitenland = true
  /\ gelijkgesteld_2026 carla_2027 = true.
Proof. repeat split; reflexivity. Qed.
