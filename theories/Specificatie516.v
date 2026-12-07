(** * Cycle 2 (2026-12-07), RED: art. 5:16 lid 2 BW launders stolen material
      past the good-faith test of art. 3:86.

    Statute (official consolidated XML in sources/):
    BW Boek 5 (BWBR0005288, 2024-01-01_0), art. 5:16 lid 2:
      "Indien iemand voor zichzelf een zaak vormt of doet vormen uit of mede
       uit een of meer hem niet toebehorende roerende zaken, wordt hij
       eigenaar van de nieuwe zaak, tenzij de kosten van de vorming dit
       wegens hun geringe omvang niet rechtvaardigen."
    BW Boek 3 (BWBR0005291, 2025-07-01_0), art. 3:86 lid 1:
      "Ondanks onbevoegdheid van de vervreemder is een overdracht [...] van
       een roerende zaak, niet-registergoed, [...] geldig, indien de
       overdracht anders dan om niet geschiedt en de verkrijger te goeder
       trouw is."
    Art. 3:86 lid 3: "Niettemin kan de eigenaar van een roerende zaak, die
       het bezit daarvan door diefstal heeft verloren, deze gedurende drie
       jaren, te rekenen van de dag van de diefstal af, als zijn eigendom
       opeisen, tenzij: a. [winkelaankoop door een consument] [...]; of
       b. het geld dan wel toonder- of orderpapier betreft."

    The casus.  The [bestolene] owned a movable (marble) and lost it by
    theft.  The [vormer] holds it.  Either he sells it as it is, or he first
    forms a new thing out of it for himself (5:16 lid 2) and sells that.
    The question: can the bestolene claim the thing the [koper] now holds?

    Faithful encoding of the current text:
    - 5:16 is the repository's [vorming_5_16] (Natrekking.v), unchanged;
      it has no good-faith input because the article has none.  The
      maker's bad faith is a field of the casus that the CURRENT rule never
      reads; it is there so that Green can use it.
    - A sale by the owner passes ownership (the validity of title and
      delivery under 3:84 is assumed, not modelled).
    - A sale by a non-owner: 3:86 lid 1 (for value and in good faith,
      both inputs) protects the buyer; lid 3 (theft, within three years,
      exceptions a/b as one input) lets the owner claim anyway.  Lid 2
      (limited rights) and 3:87 are not modelled.
    - "Opeisbaar": the bestolene can claim the thing from the koper (5:2 if
      he is still owner, or 3:86 lid 3).
    - Money claims (6:162 tort, 6:212 unjust enrichment) exist outside
      this model; the defect is about the claim to the thing.
    Everything here is a definition, a theorem or an example. *)

From Stdlib Require Import List Bool ZArith.
From NLLaw Require Import Eigendom Natrekking EigendomVoorbeelden.
Import ListNotations.

Section Specificatie.

Context {Persoon : Type}.
Context (persoon_eq_dec : forall x y : Persoon, {x = y} + {x <> y}).

Record Casus := mkCasus {
  bestolene : Persoon;            (** owner of the material, lost it by theft *)
  vormer : Persoon;               (** holds the material; forms and/or sells *)
  waarde : Z;                     (** value of the material *)
  vorming : option bool;          (** [None]: sold as it is; [Some k]: first
                                      forms a new thing for himself, [k] =
                                      the costs justify it (5:16 lid 2) *)
  vormer_kwade_trouw : bool;      (** knew or ought to know (3:11) that the
                                      material was stolen: input, unused by
                                      the current text *)
  om_niet : bool;                 (** the sale to the koper was gratuitous *)
  koper_goede_trouw : bool;       (** 3:86 lid 1, input (3:11) *)
  binnen_drie_jaar : bool;        (** 3:86 lid 3: within three years of the theft *)
  uitzondering_lid3 : bool        (** 3:86 lid 3 sub a or b applies *)
}.

(** The casus is meant: the maker is not the victim. *)
Definition casus_wf (c : Casus) : Prop := vormer c <> bestolene c.

Definition vorming_van (c : Casus) (k : bool) : Vorming (Persoon := Persoon) :=
  mkVorming (vormer c) [(bestolene c, waarde c)] k None.

(** Who owns the thing the vormer sells. *)
Definition eigenaar_voor_verkoop (c : Casus) : Eigenaarschap Persoon :=
  match vorming c with
  | None => Alleen (bestolene c)
  | Some k => vorming_5_16 persoon_eq_dec (vorming_van c k)
  end.

Definition alleen_eigenaar (p : Persoon) (e : Eigenaarschap Persoon) : bool :=
  match e with Alleen q => if persoon_eq_dec q p then true else false | _ => false end.

Definition beschermd_3_86_lid1 (c : Casus) : bool :=
  negb (om_niet c) && koper_goede_trouw c.

Definition opeisbaar_3_86_lid3 (c : Casus) : bool :=
  binnen_drie_jaar c && negb (uitzondering_lid3 c).

(** Given who owns the thing before the sale: can the bestolene claim it
    from the koper?  A sale by the owner leaves the bestolene nothing to
    claim; a sale by a non-owner goes through 3:86 lid 1 and lid 3. *)
Definition opeisbaar_na (c : Casus) (e : Eigenaarschap Persoon) : bool :=
  if alleen_eigenaar (vormer c) e then false
  else negb (beschermd_3_86_lid1 c) || opeisbaar_3_86_lid3 c.

Definition opeisbaar_huidig (c : Casus) : bool :=
  opeisbaar_na c (eigenaar_voor_verkoop c).

Lemma vorming_van_lid2 : forall c,
  casus_wf c ->
  vorming_5_16 persoon_eq_dec (vorming_van c true) = Alleen (vormer c).
Proof.
  intros c Hne. apply vorming_voor_zichzelf_5_16_lid2; [|reflexivity].
  unfold alle_van, vorming_van; simpl.
  destruct (persoon_eq_dec (bestolene c) (vormer c)); [congruence | reflexivity].
Qed.

(** Under the current text, once the maker has formed a new thing out of
    the stolen material (costs not slight), the bestolene can never claim
    it from the buyer: whatever the buyer's good or bad faith, the price,
    the three-year term, and the maker's own bad faith. *)
Theorem huidig_vorming_sluit_3_86_uit : forall c,
  casus_wf c -> vorming c = Some true -> opeisbaar_huidig c = false.
Proof.
  intros c Hwf Hv. unfold opeisbaar_huidig, eigenaar_voor_verkoop. rewrite Hv.
  rewrite (vorming_van_lid2 c Hwf). unfold opeisbaar_na, alleen_eigenaar.
  destruct (persoon_eq_dec (vormer c) (vormer c)); [reflexivity | contradiction].
Qed.

End Specificatie.

Arguments mkCasus {Persoon}.

(** ** QEX: Dirk's stolen marble *)

(** Cor steals Dirk's marble (value 500).  Bert buys from Cor, for a price,
    within three years of the theft, not in a shop, and KNOWING that the
    marble was stolen.  Three worlds differ only in what Cor did before
    the sale: nothing ([marmer]), a few scratches ([kras], costs slight),
    or carving a statue for himself ([beeld], costs justify it). *)
Definition dief (v : option bool) (koper_gt : bool) : Casus (Persoon := P) :=
  mkCasus Dirk Cor 500 v true false koper_gt true false.

Definition marmer := dief None false.
Definition kras := dief (Some false) false.
Definition beeld := dief (Some true) false.

(** The knowing buyer of the marble is not protected (3:86 lid 1): Dirk
    claims it.  The same knowing buyer of the statue carved by the thief
    is safe: Dirk has nothing to claim.  Nothing about anyone's good or
    bad faith differs; only the thief's own labour. *)
Theorem qex_5_16_witwassen :
  opeisbaar_huidig pdec marmer = true /\ opeisbaar_huidig pdec beeld = false.
Proof. split; reflexivity. Qed.

(** The deciding variable is the thief's labour (5:16 lid 2 "tenzij de
    kosten ... wegens hun geringe omvang"): a few scratches, Dirk claims;
    real carving, Dirk loses. *)
Theorem qex_5_16_arbeid_beslist :
  opeisbaar_huidig pdec kras = true /\ opeisbaar_huidig pdec beeld = false.
Proof. split; reflexivity. Qed.

(** And a buyer IN GOOD FAITH of the raw marble (not in a shop) is worse
    off than the knowing buyer of the statue: 3:86 lid 3 lets Dirk claim
    the marble from the innocent buyer for three years, but the statue
    from nobody. *)
Theorem qex_5_16_kwade_koper_beter_af :
  opeisbaar_huidig pdec (dief None true) = true
  /\ opeisbaar_huidig pdec (dief (Some true) false) = false.
Proof. split; reflexivity. Qed.
