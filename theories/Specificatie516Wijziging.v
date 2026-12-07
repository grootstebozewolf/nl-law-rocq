(** * Cycle 2 (2026-12-07), GREEN: no 5:16 lid 2 acquisition for a maker
      who knows the material was stolen.

    Proposed wording of art. 5:16 lid 2 (addition in capitals):
      "Indien iemand voor zichzelf een zaak vormt of doet vormen uit of mede
       uit een of meer hem niet toebehorende roerende zaken, wordt hij
       eigenaar van de nieuwe zaak, tenzij de kosten van de vorming dit
       wegens hun geringe omvang niet rechtvaardigen OF HIJ TEN TIJDE VAN DE
       VORMING WIST OF BEHOORDE TE WETEN DAT EEN OF MEER VAN DIE ZAKEN DOOR
       DIEFSTAL UIT HET BEZIT VAN DE EIGENAAR ZIJN GERAAKT."
    When the new exception applies, lid 1 decides, as it already does for
    slight costs: the owner(s) of the material own the new thing (with
    5:14/5:15 for several owners).  Lid 3 refers to "de vorige leden" and
    so covers the exception too.

    In the model: one extra boolean input, the maker's bad faith as to
    theft (3:11 "wist of behoorde te weten"), and [vorming_lid1] when it
    is true.  Scope deliberately as narrow as 3:86 lid 3 ("door diefstal"):
    processing under retention of title, embezzlement and other non-theft
    cases are unchanged. *)

From Stdlib Require Import List Bool ZArith.
From NLLaw Require Import Beslis Eigendom Natrekking EigendomVoorbeelden Specificatie516.
Import ListNotations.

Section Wijziging.

Context {Persoon : Type}.
Context (persoon_eq_dec : forall x y : Persoon, {x = y} + {x <> y}).

(** 5:16 with the proposed exception; [kwade_trouw_diefstal] is the input. *)
Definition vorming_5_16_gewijzigd (v : Vorming (Persoon := Persoon)) (kwade_trouw_diefstal : bool)
  : Eigenaarschap Persoon :=
  if kwade_trouw_diefstal then vorming_lid1 persoon_eq_dec v else vorming_5_16 persoon_eq_dec v.

(** Agreement, by construction: without bad faith as to theft the amended
    article is the current one, for every formation (own materials,
    someone else's, mixed, commissioned, slight costs or not). *)
Theorem gewijzigd_gelijk_zonder_kwade_trouw : forall v,
  vorming_5_16_gewijzigd v false = vorming_5_16 persoon_eq_dec v.
Proof. reflexivity. Qed.

(** With bad faith as to theft the maker's labour no longer matters: the
    outcome is the same for slight and for substantial costs. *)
Theorem gewijzigd_arbeid_irrelevant : forall p ms k1 k2 h,
  vorming_5_16_gewijzigd (mkVorming p ms k1 h) true
  = vorming_5_16_gewijzigd (mkVorming p ms k2 h) true.
Proof. reflexivity. Qed.

(** And it is the outcome the current text gives for slight costs (lid 1). *)
Theorem gewijzigd_kwade_trouw_als_geringe_kosten : forall p ms k h,
  vorming_5_16_gewijzigd (mkVorming p ms k h) true
  = vorming_5_16 persoon_eq_dec (mkVorming p ms false h).
Proof. intros. unfold vorming_5_16_gewijzigd. rewrite geringe_kosten_5_16_lid2 by reflexivity. reflexivity. Qed.

(** The casus of [Specificatie516] under the amendment. *)
Definition eigenaar_voor_verkoop_gewijzigd (c : Casus (Persoon := Persoon)) : Eigenaarschap Persoon :=
  match vorming c with
  | None => Alleen (bestolene c)
  | Some k => vorming_5_16_gewijzigd (vorming_van c k) (vormer_kwade_trouw c)
  end.

Definition opeisbaar_gewijzigd (c : Casus) : bool :=
  opeisbaar_na persoon_eq_dec c (eigenaar_voor_verkoop_gewijzigd c).

Definition met_vorming (c : Casus (Persoon := Persoon)) (o : option bool) : Casus :=
  mkCasus (bestolene c) (vormer c) (waarde c) o (vormer_kwade_trouw c) (om_niet c)
          (koper_goede_trouw c) (binnen_drie_jaar c) (uitzondering_lid3 c).

(** Agreement on the casus: a maker in good faith, or no formation at all:
    the amended outcome is the current one. *)
Theorem gewijzigd_gelijk_goede_trouw_vormer : forall c,
  vormer_kwade_trouw c = false -> opeisbaar_gewijzigd c = opeisbaar_huidig persoon_eq_dec c.
Proof.
  intros c H. unfold opeisbaar_gewijzigd, opeisbaar_huidig, eigenaar_voor_verkoop_gewijzigd,
    eigenaar_voor_verkoop. rewrite H. reflexivity.
Qed.

Theorem gewijzigd_gelijk_zonder_vorming : forall c,
  vorming c = None -> opeisbaar_gewijzigd c = opeisbaar_huidig persoon_eq_dec c.
Proof.
  intros c H. unfold opeisbaar_gewijzigd, opeisbaar_huidig, eigenaar_voor_verkoop_gewijzigd,
    eigenaar_voor_verkoop. rewrite H. reflexivity.
Qed.

(** The defect resolved: a maker in bad faith cannot change the victim's
    position by working on the stolen material.  Whatever he does, the
    answer is the one 3:86 gives for the raw material sold as it is. *)
Theorem gewijzigd_vorming_neutraal : forall c o,
  casus_wf c -> vormer_kwade_trouw c = true ->
  opeisbaar_gewijzigd (met_vorming c o) = opeisbaar_huidig persoon_eq_dec (met_vorming c None).
Proof.
  intros c o Hwf Hkt. destruct o as [k|]; [|reflexivity].
  unfold opeisbaar_gewijzigd, opeisbaar_huidig, eigenaar_voor_verkoop_gewijzigd,
    eigenaar_voor_verkoop, vorming_5_16_gewijzigd, vorming_van; simpl. rewrite Hkt.
  unfold vorming_lid1, alle_van; simpl.
  destruct (persoon_eq_dec (bestolene c) (bestolene c)) as [_|]; [|contradiction].
  reflexivity.
Qed.

(** Hence the good-faith test of 3:86 lid 1 is reached again: a knowing
    buyer from a bad-faith maker never keeps the thing. *)
Theorem gewijzigd_kwade_koper_niet_beschermd : forall c,
  casus_wf c -> vormer_kwade_trouw c = true -> koper_goede_trouw c = false ->
  opeisbaar_gewijzigd c = true.
Proof.
  intros c Hwf Hkt Hkg.
  assert (E : c = met_vorming c (vorming c)) by (destruct c; reflexivity).
  rewrite E, (gewijzigd_vorming_neutraal c (vorming c) Hwf Hkt).
  unfold opeisbaar_huidig, opeisbaar_na, eigenaar_voor_verkoop, alleen_eigenaar,
    beschermd_3_86_lid1; simpl.
  rewrite (eqb_van_neq persoon_eq_dec (bestolene c) (vormer c)) by (intros Heq; apply Hwf; symmetry; exact Heq).
  rewrite Hkg, andb_false_r. reflexivity.
Qed.

End Wijziging.

(** ** The QEX under the amendment *)

(** Dirk claims the statue from the knowing buyer, just as the marble. *)
Theorem gewijzigd_qex_witwassen :
  opeisbaar_gewijzigd pdec beeld = true /\ opeisbaar_gewijzigd pdec marmer = true.
Proof. split; reflexivity. Qed.

(** Scratches or carving: same answer. *)
Theorem gewijzigd_qex_arbeid :
  opeisbaar_gewijzigd pdec kras = opeisbaar_gewijzigd pdec beeld.
Proof. reflexivity. Qed.

(** The statue belongs to Dirk (lid 1), not to Cor. *)
Example gewijzigd_beeld_dirk :
  vorming_5_16_gewijzigd pdec beeld_dief true = Alleen Dirk.
Proof. reflexivity. Qed.

(** Non-defective neighbours keep their current answer. *)

(** Cor carves marble he bought in good faith from the thief (he neither
    knew nor ought to know): he owns the statue, before and after. *)
Example gewijzigd_goede_trouw_vormer_eigenaar :
  vorming_5_16_gewijzigd pdec beeld_dief false = Alleen Cor
  /\ vorming_5_16 pdec beeld_dief = Alleen Cor.
Proof. split; reflexivity. Qed.

(** Cor carves his own marble: unchanged (lid 1). *)
Example gewijzigd_eigen_marmer :
  vorming_5_16_gewijzigd pdec (mkVorming Cor [(Cor, 500)] true None) false = Alleen Cor.
Proof. reflexivity. Qed.

(** An innocent private buyer from a good-faith carver: unchanged (safe). *)
Example gewijzigd_onschuldige_keten :
  opeisbaar_gewijzigd pdec (mkCasus Dirk Cor 500 (Some true) false false true true false)
  = opeisbaar_huidig pdec (mkCasus Dirk Cor 500 (Some true) false false true true false).
Proof. reflexivity. Qed.
