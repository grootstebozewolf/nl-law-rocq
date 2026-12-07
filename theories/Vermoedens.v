(** * Presumptions on possession: art. 3:108, 3:109, 3:118 and 3:119 BW.

    Source: BWBR0005291, version 2025-07-01_0 (see [Bezit.v] and sources/).

    A presumption (vermoeden) is not a truth: it is a rule about what a
    court takes as established when no counter-evidence (tegenbewijs) is
    produced.  So the presumptions are stated over a [Dossier]: the facts
    established in proceedings and the counter-evidence produced.  The
    dossier's fields are inputs, not decided here:

    - [vastgesteld_houdt] is the outcome of art. 3:108 (holding judged by
      the verkeersopvatting on outward facts);
    - the other fields record what counter-evidence or proof was produced.

    Each lemma says only "if this is established and that is not rebutted,
    the presumed conclusion is taken as established".  The soundness lemmas
    say when a presumption also matches the actual legal state: only under
    an explicit completeness assumption on the dossier, and for the right
    (art. 3:119) only up to double negation unless rightholdership is
    decidable.  [BezitVoorbeelden.v] shows a concrete case where the
    presumption of art. 3:119 holds and the presumed person is NOT the
    rightholder. *)
From Stdlib Require Import List.
From NLLaw Require Import Bezit.
Import ListNotations.

Section Vermoedens.

Context {Persoon Goed : Type}.
Context (persoon_eq_dec : forall x y : Persoon, {x = y} + {x <> y}).

(** Art. 3:119 lid 2 applies to registergoederen (art. 3:10). Input. *)
Context (registergoed : Goed -> Prop).

Record Dossier := mkDossier {
  (** art. 3:108: it is established that p holds g *)
  vastgesteld_houdt : Persoon -> Goed -> Prop;
  (** counter-evidence to art. 3:109: it appears that p holds for another *)
  blijkt_houder_voor_ander : Persoon -> Goed -> Prop;
  (** counter-evidence to art. 3:119 lid 1: p is not the rightholder *)
  tegenbewijs_recht : Persoon -> Goed -> Prop;
  (** art. 3:119 lid 2: it is established ("komt vast te staan") that the
      wederpartij or his rechtsvoorganger was at some time the rightholder
      of g.  A dossier is one dispute, so there is one wederpartij. *)
  vastgesteld_wederpartij_ooit_rechthebbende : Goed -> Prop;
  (** art. 3:119 lid 2: it is established that bezitter p can NOT rely on
      a later acquisition under a special title for which registration is
      required.  A positive finding: an empty dossier does not satisfy it. *)
  vastgesteld_geen_beroep_op_inschrijving : Persoon -> Goed -> Prop;
  (** art. 3:118 lid 3: absence of good faith has been proved *)
  bewezen_geen_goede_trouw : Persoon -> Goed -> Prop
}.

(** ** Art. 3:109: wie een goed houdt, wordt vermoed dit voor zichzelf te
    houden. *)
Definition vermoed_bezitter (d : Dossier) (p : Persoon) (g : Goed) : Prop :=
  vastgesteld_houdt d p g /\ ~ blijkt_houder_voor_ander d p g.

Theorem vermoeden_bezit_3_109 : forall d p g,
  vastgesteld_houdt d p g -> ~ blijkt_houder_voor_ander d p g ->
  vermoed_bezitter d p g.
Proof. intros. split; assumption. Qed.

Theorem vermoeden_bezit_wijkt_3_109 : forall d p g,
  blijkt_houder_voor_ander d p g -> ~ vermoed_bezitter d p g.
Proof. intros d p g H [_ Hn]. contradiction. Qed.

(** Soundness relative to the state model: if everything established is
    true ([eerlijk]) and every actual houderschap would have come to light
    ([volledig]), the 3:109 presumption picks out the actual bezitter. *)
Theorem vermoeden_bezit_juist_bij_volledig_dossier :
  forall (s : @Toestand Persoon Goed) d p g,
  (vastgesteld_houdt d p g -> houdt s p g) ->
  (houder s p g -> blijkt_houder_voor_ander d p g) ->
  vermoed_bezitter d p g -> bezit s p g.
Proof.
  intros s d p g Heer Hvol [Hv Hn].
  destruct (bezit_dec persoon_eq_dec s p g) as [Hb|Hb]; [exact Hb|].
  exfalso. apply Hn, Hvol. split; [exact (Heer Hv)|exact Hb].
Qed.

(** ** Art. 3:119: de bezitter van een goed wordt vermoed rechthebbende te
    zijn.

    Rebuttal: general counter-evidence (lid 1), or for a registergoed the
    specific ground of lid 2: the wederpartij or his predecessor was once
    rightholder and the bezitter cannot rely on a later registered
    acquisition under a special title; both must be established.  (Lid 2
    is read as an additional ground, not as excluding ordinary
    counter-evidence; that is an interpretive choice.) *)
Definition weerlegging_3_119 (d : Dossier) (p : Persoon) (g : Goed) : Prop :=
  tegenbewijs_recht d p g
  \/ (registergoed g /\ vastgesteld_wederpartij_ooit_rechthebbende d g
      /\ vastgesteld_geen_beroep_op_inschrijving d p g).

Definition vermoed_rechthebbende (d : Dossier) (p : Persoon) (g : Goed) : Prop :=
  vermoed_bezitter d p g /\ ~ weerlegging_3_119 d p g.

Theorem vermoeden_recht_3_119 : forall d p g,
  vermoed_bezitter d p g -> ~ weerlegging_3_119 d p g ->
  vermoed_rechthebbende d p g.
Proof. intros. split; assumption. Qed.

Theorem vermoeden_recht_wijkt_3_119 : forall d p g,
  weerlegging_3_119 d p g -> ~ vermoed_rechthebbende d p g.
Proof. intros d p g H [_ Hn]. contradiction. Qed.

Theorem vermoeden_recht_wijkt_registergoed_3_119_lid2 : forall d p g,
  registergoed g -> vastgesteld_wederpartij_ooit_rechthebbende d g ->
  vastgesteld_geen_beroep_op_inschrijving d p g ->
  ~ vermoed_rechthebbende d p g.
Proof.
  intros d p g Hr Ho Hb. apply vermoeden_recht_wijkt_3_119. right. auto.
Qed.

(** As long as it has not been established that the bezitter cannot rely
    on a later registered acquisition, lid 2 does not displace the
    presumption (only ordinary counter-evidence can). *)
Theorem registergoed_lid2_niet_vastgesteld_3_119 : forall d p g,
  ~ vastgesteld_geen_beroep_op_inschrijving d p g -> ~ tegenbewijs_recht d p g ->
  vermoed_bezitter d p g -> vermoed_rechthebbende d p g.
Proof.
  intros d p g Hb Ht Hv. split; [exact Hv|].
  intros [H|[_ [_ H]]]; contradiction.
Qed.

Theorem niet_registergoed_3_119 : forall d p g,
  ~ registergoed g -> (weerlegging_3_119 d p g <-> tegenbewijs_recht d p g).
Proof.
  intros d p g Hn. split; [intros [H|[H _]]; [exact H|contradiction]|intros H; left; exact H].
Qed.

(** Soundness of the 3:119 presumption relative to an (unknown) predicate
    [rechthebbende]: only if every non-rightholder would have been
    rebutted, and then only [~ ~ rechthebbende p g] constructively. *)
Theorem vermoeden_recht_juist_bij_volledig_dossier :
  forall (rechthebbende : Persoon -> Goed -> Prop) d p g,
  (~ rechthebbende p g -> tegenbewijs_recht d p g) ->
  vermoed_rechthebbende d p g -> ~ ~ rechthebbende p g.
Proof. intros R d p g Hvol [_ Hn] HnR. apply Hn. left. exact (Hvol HnR). Qed.

Theorem vermoeden_recht_juist_beslisbaar :
  forall (rechthebbende : Persoon -> Goed -> Prop) d p g,
  (rechthebbende p g \/ ~ rechthebbende p g) ->
  (~ rechthebbende p g -> tegenbewijs_recht d p g) ->
  vermoed_rechthebbende d p g -> rechthebbende p g.
Proof.
  intros R d p g [H|H] Hvol Hv; [exact H|].
  exfalso. exact (vermoeden_recht_juist_bij_volledig_dossier R d p g Hvol Hv H).
Qed.

(** ** Art. 3:118 *)

(** Lid 1: a bezitter is te goeder trouw when he considers himself the
    rightholder AND reasonably could.  Both limbs are inputs. *)
Definition goede_trouw_3_118 (beschouwt_zich_rechthebbende
                               mocht_zich_redelijkerwijs_beschouwen : Prop) : Prop :=
  beschouwt_zich_rechthebbende /\ mocht_zich_redelijkerwijs_beschouwen.

Theorem goede_trouw_vereist_redelijkheid_3_118_lid1 : forall b m : Prop,
  ~ m -> ~ goede_trouw_3_118 b m.
Proof. intros b m Hm [_ H]. contradiction. Qed.

(** Lid 3: good faith is presumed; its absence must be proved. *)
Definition vermoed_goede_trouw (d : Dossier) (p : Persoon) (g : Goed) : Prop :=
  vermoed_bezitter d p g /\ ~ bewezen_geen_goede_trouw d p g.

Theorem vermoeden_goede_trouw_3_118_lid3 : forall d p g,
  vermoed_bezitter d p g -> ~ bewezen_geen_goede_trouw d p g ->
  vermoed_goede_trouw d p g.
Proof. intros. split; assumption. Qed.

Theorem bewijs_kwade_trouw_3_118_lid3 : forall d p g,
  bewezen_geen_goede_trouw d p g -> ~ vermoed_goede_trouw d p g.
Proof. intros d p g H [_ Hn]. contradiction. Qed.

(** The presumption of good faith needs no evidence of good faith at all:
    only that nobody proved its absence. *)
Theorem goede_trouw_bewijslast_3_118_lid3 : forall d p g,
  vermoed_bezitter d p g ->
  (vermoed_goede_trouw d p g <-> ~ bewezen_geen_goede_trouw d p g).
Proof. intros d p g Hv. split; [intros [_ H]; exact H|intros H; split; assumption]. Qed.

End Vermoedens.
