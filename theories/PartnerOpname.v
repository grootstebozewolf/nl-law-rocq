(** * Cycle 7 (2026-12-12), RED: art. 1.2 lid 5 Wet IB 2001 refers to "de in
      dat onderdeel bedoelde inschrijving", but there is no onderdeel of lid 1
      that mentions the inschrijving of the partners; the extension for
      partners admitted to a care home can never apply as written.

    Statute (official consolidated XML in sources/, BWBR0011353, version
    2026-01-01_1, same text in 2026-02-21_0), art. 1.2:
      lid 1: "In aanvulling op artikel 5a van de Algemene wet inzake
       rijksbelastingen wordt voor de toepassing van deze wet en de daarop
       berustende bepalingen onder partner mede verstaan degene die op
       hetzelfde woonadres als de belastingplichtige staat ingeschreven in de
       basisregistratie personen en: a. uit wiens relatie met de
       belastingplichtige een kind is geboren; b. die een kind [...] heeft
       erkend [...]; c. die voor de toepassing van een pensioenregeling als
       partner [...] is aangemeld; d. die samen met de belastingplichtige een
       woning heeft, [...]; e. die evenals de belastingplichtige meerderjarig
       is, waarbij op dat woonadres tevens een minderjarig kind van ten
       minste een van beiden staat ingeschreven, behoudens [...]; of f. die in
       het aan het kalenderjaar voorafgaande kalenderjaar reeds partner van de
       belastingplichtige was."
      lid 5: "Personen die partners waren op grond van het eerste lid, blijven
       als partners aangemerkt nadat de in dat onderdeel bedoelde inschrijving
       op hetzelfde woonadres niet langer mogelijk is als gevolg van opname in
       een verpleeghuis of verzorgingshuis vanwege medische redenen of
       ouderdom van een van hen, zolang na het einde van die inschrijving op
       hetzelfde woonadres ten aanzien van geen van beiden een derde persoon
       als partner wordt aangemerkt. De eerste volzin vindt geen toepassing
       meer indien één van beiden door middel van een schriftelijke
       kennisgeving aan de inspecteur laat weten dat zij niet langer als
       partners willen worden aangemerkt. [...]"

    The defect.  The inschrijving at the same woonadres that lid 1 asks of the
    partner stands in the AANHEF of lid 1, not in an onderdeel.  Lid 5 points
    at "dat onderdeel".  No onderdeel of lid 1 mentions the inschrijving of
    the partners: onderdelen a to d (2011 to 2026) and f mention none, and
    onderdeel e (2012 to 2026) mentions the inschrijving of a CHILD, which a
    partner's admission to a care home cannot end.  So the phrase "de in dat
    onderdeel bedoelde inschrijving" has no referent, and read as written
    the first sentence of lid 5 is never satisfied.

    Faithful encoding.  What lid 5 refers to is encoded as DATA about the
    text of lid 1: for the aanhef and each onderdeel, whether it mentions an
    inschrijving and of whom (partner or child).  That table is a reading of
    the official text, not something Rocq checks against the XML (the lint
    in scripts/ checks the quotes).  The reference "in dat onderdeel
    bedoelde inschrijving" is the inschrijving mentioned in an ONDERDEEL.
    Lid 5, first sentence, is encoded with its conditions as inputs:
    admission to a care home for medical reasons or age ("vanwege medische
    redenen of ouderdom" is open-textured, one input), the inschrijving
    ended because of it, no third person is partner, no notification
    (second sentence).  The partnership of art. 5a AWR (marriage and so on)
    is an input too: it is outside art. 1.2 and untouched.  Not modelled:
    the six-month and calendar-year mechanics of lid 2, lid 3 and lid 4. *)

From Stdlib Require Import List Bool.
Import ListNotations.

(** Whose inschrijving a piece of lid 1 mentions. *)
Inductive Ingeschrevene : Type := DePartner | HetKind.

(** The parts of lid 1: the aanhef, or onderdeel n (1 = a, ..., 6 = f). *)
Inductive Deel : Type := Aanhef | Onderdeel (n : nat).

(** Lid 1 as data: each part and the inschrijving it mentions, if any. *)
Definition Lid1 : Type := list (Deel * option Ingeschrevene).

(** Lid 1 as published 2011-01-01 to 2011-12-31: the aanhef asks that the
    person "op hetzelfde woonadres [...] staat ingeschreven"; onderdelen a to
    d mention no inschrijving (Stb. 2009, 611, art. III A). *)
Definition lid1_2011 : Lid1 :=
  [ (Aanhef, Some DePartner)
  ; (Onderdeel 1, None); (Onderdeel 2, None)
  ; (Onderdeel 3, None); (Onderdeel 4, None) ].

(** Lid 1 as in the consolidation 2026-01-01_1 (2012 onwards the same shape):
    onderdeel e: "waarbij op dat woonadres tevens een minderjarig kind [...]
    staat ingeschreven" (a child's inschrijving); f: partner the year
    before. *)
Definition lid1_2026 : Lid1 :=
  [ (Aanhef, Some DePartner)
  ; (Onderdeel 1, None); (Onderdeel 2, None)
  ; (Onderdeel 3, None); (Onderdeel 4, None)
  ; (Onderdeel 5, Some HetKind); (Onderdeel 6, None) ].

Definition is_onderdeel (d : Deel) : bool :=
  match d with Aanhef => false | Onderdeel _ => true end.

(** The referents of "de in dat onderdeel bedoelde inschrijving": the
    ONDERDELEN of lid 1 that mention an inschrijving of someone satisfying
    [wie].  *)
Definition referenten (wie : Ingeschrevene -> bool) (l : Lid1) : list Deel :=
  map fst (filter (fun p => is_onderdeel (fst p)
                            && match snd p with Some i => wie i | None => false end) l).

Definition is_partner (i : Ingeschrevene) : bool :=
  match i with DePartner => true | HetKind => false end.
Definition is_wie_dan_ook (_ : Ingeschrevene) : bool := true.

(** The facts of a case, as inputs.  Open-textured: [medisch_of_ouderdom]
    ("vanwege medische redenen of ouderdom"), [verpleeg_of_verzorgingshuis]. *)
Record Geval : Type := {
  awr_5a : bool;  (* partner by art. 5a AWR: untouched by art. 1.2 lid 5 *)
  opname_in_huis : bool;  (* "opname in een verpleeghuis of verzorgingshuis" *)
  medisch_of_ouderdom : bool;  (* "vanwege medische redenen of ouderdom van een van hen" *)
  inschrijving_beeindigd_door_opname : bool;  (* "niet langer mogelijk is als gevolg van" *)
  derde_partner : bool;  (* "een derde persoon als partner wordt aangemerkt" *)
  kennisgeving : bool;  (* second sentence: one of them notified the inspecteur *)
}.

(** The conditions of lid 5, first and second sentence, once the referent of
    the inschrijving is known: the list [refs] of parts of lid 1 that the
    reference "de in ... bedoelde inschrijving" points at must be non-empty,
    and the facts of the case fit.  The current text and the amended text
    differ only in how [refs] is found ([lid5_letterlijk] here,
    [PartnerOpnameWijziging.lid5_nieuw]). *)
Definition lid5_met (refs : list Deel) (g : Geval) : bool :=
  negb (match refs with [] => true | _ => false end)
  && opname_in_huis g && medisch_of_ouderdom g
  && inschrijving_beeindigd_door_opname g
  && negb (derde_partner g) && negb (kennisgeving g).

(** Lid 5 as written: the referents are the ONDERDELEN of lid 1 that mention
    an inschrijving ([wie] says which inschrijvingen count as "bedoeld"). *)
Definition lid5_letterlijk (wie : Ingeschrevene -> bool) (l : Lid1) (g : Geval) : bool :=
  lid5_met (referenten wie l) g.

(** Partner after the inschrijving at the same woonadres has ended: by art.
    5a AWR, or by lid 5. *)
Definition partner_na_einde_inschrijving
    (wie : Ingeschrevene -> bool) (l : Lid1) (g : Geval) : bool :=
  awr_5a g || lid5_letterlijk wie l g.

(** QEX: two unmarried people, partners by art. 1.2 lid 1 (not by art. 5a
    AWR, hence [awr_5a := false]).  One is admitted to a verpleeghuis for
    medical reasons; their inschrijving at the same address ends because of
    it; no third person is a partner; neither notifies the inspecteur. Every
    condition lid 5 names is met. *)
Definition verpleeghuis_geval : Geval := {|
  awr_5a := false;
  opname_in_huis := true;
  medisch_of_ouderdom := true;
  inschrijving_beeindigd_door_opname := true;
  derde_partner := false;
  kennisgeving := false |}.

(** The aanhef is not an onderdeel, and the only onderdeel that mentions an
    inschrijving at all (2026: e) is about a child: no referent for the
    partners' inschrijving, in 2011 or in 2026. *)
Theorem geen_referent_2011 : referenten is_partner lid1_2011 = [].
Proof. reflexivity. Qed.

Theorem geen_referent_2026 : referenten is_partner lid1_2026 = [].
Proof. reflexivity. Qed.

(** Even if "bedoelde inschrijving" is read widely (anyone's inschrijving,
    so a child's): 2011 has no referent at all, 2026 only onderdeel e. *)
Theorem referent_wijd_2011 : referenten is_wie_dan_ook lid1_2011 = [].
Proof. reflexivity. Qed.

Theorem referent_wijd_2026 : referenten is_wie_dan_ook lid1_2026 = [Onderdeel 5].
Proof. reflexivity. Qed.

(** Vacuity, for every fact pattern: lid 5 as written never lets anyone
    remain a partner, in the 2011 text or the 2026 text. *)
Theorem lid5_nooit_2011 : forall g, lid5_letterlijk is_partner lid1_2011 g = false.
Proof. intro g. reflexivity. Qed.

Theorem lid5_nooit_2026 : forall g, lid5_letterlijk is_partner lid1_2026 g = false.
Proof. intro g. reflexivity. Qed.

(** The QEX: all of lid 5's conditions are met and yet the partnership ends
    with the inschrijving, in 2011 and in 2026. *)
Theorem qex_partnerschap_eindigt_2026 :
  partner_na_einde_inschrijving is_partner lid1_2026 verpleeghuis_geval = false.
Proof. reflexivity. Qed.

Theorem qex_partnerschap_eindigt_2011 :
  partner_na_einde_inschrijving is_partner lid1_2011 verpleeghuis_geval = false.
Proof. reflexivity. Qed.

(** Where lid 5 as written changes nothing: whatever the facts, the answer
    is that of art. 5a AWR alone. *)
Theorem lid5_laat_5a_awr_ongemoeid_2026 : forall g,
  partner_na_einde_inschrijving is_partner lid1_2026 g = awr_5a g.
Proof. intro g. unfold partner_na_einde_inschrijving. rewrite lid5_nooit_2026. apply orb_false_r. Qed.

(** Under the wide reading (any inschrijving counts, so onderdeel e's child
    may be "bedoeld") the verdict depends on the year: in 2011 the QEX
    stands, in 2026 lid 5 would find onderdeel e as referent and let the
    partnership continue.  That reading is not what lid 5 says ("van een van
    hen", "ten aanzien van geen van beiden"): the inschrijving that ends by
    a partner's admission is the partner's; e speaks of a child.  Both
    results are stated so that the dependence on the reading is explicit. *)
Theorem qex_wijd_2011 :
  partner_na_einde_inschrijving is_wie_dan_ook lid1_2011 verpleeghuis_geval = false.
Proof. reflexivity. Qed.

Theorem wijd_2026_zou_helpen :
  partner_na_einde_inschrijving is_wie_dan_ook lid1_2026 verpleeghuis_geval = true.
Proof. reflexivity. Qed.
