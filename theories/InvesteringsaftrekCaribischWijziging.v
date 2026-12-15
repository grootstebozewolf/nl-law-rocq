(** * Cycle 10 (2026-12-15), GREEN: art. 10.10 lid 1 Wet IB 2001 deviates
      from the double-taxation exclusions of art. 3.45 only (lid 1 onderdeel
      a onder 2° and lid 4 onderdeel a onder 2°), and cites art. 3.51 as a
      whole.

    Proposed amendment (suggested wetswijziging, see
    docs/cycles/2026-12-15-investeringsaftrek-10-10-verwijzing.md):

      Artikel 10.10, eerste lid, van de Wet inkomstenbelasting 2001 wordt
      als volgt gewijzigd:
      1. «artikel 3.51, eerste lid,» wordt vervangen door: artikel 3.51,.
      2. «artikel 3.45, eerste lid, onderdeel a, en vierde lid, onderdeel a,
         onder 2°» wordt vervangen door: artikel 3.45, eerste lid, onderdeel
         a, onder 2°, en vierde lid, onderdeel a, onder 2°.

    This file proves, on the table of art. 3.45 of [InvesteringsaftrekCaribisch]:
    the QEX is resolved (Anna's forestry tractor gets no investeringsaftrek,
    as in the Netherlands); the amended deviation is exactly the 2002-2011
    deviation in today's lettering; a Caribbean asset is treated exactly as a
    domestic asset with the double-taxation facts erased (so nothing but the
    double-taxation exclusions is switched off); and wherever the asset is
    not a Caribbean bosbedrijf asset with voordelen outside the winst, the
    amended rule gives the same answer as the text in force, for every
    aftrek.  Nothing is claimed about how the Belastingdienst applies 10.10
    today.  "Hoofdzakelijk [...] gebruikt voor de uitoefening van het
    bosbedrijf" and "regeling ter voorkoming van dubbele belasting van
    toepassing" stay inputs. *)

From Stdlib Require Import ZArith List Bool.
Import ListNotations.
From NLLaw Require Import InvesteringsaftrekCaribisch.

(** The amended deviation: "artikel 3.45, eerste lid, onderdeel a, onder 2°,
    en vierde lid, onderdeel a, onder 2°". *)
Definition afwijking_nieuw : list Plaats :=
  [ mkPlaats 1 1 (Some 2); mkPlaats 4 1 (Some 2) ].

(** It is the 2002-2011 deviation (named 2003_2011 in the Red file), in
    today's lettering. *)
Theorem vi_nieuw_is_2003_2011 : afwijking_nieuw = afwijking_2003_2011_hernummerd.
Proof. reflexivity. Qed.

(** The QEX is resolved: no KIA for Anna's forestry tractor, for no aftrek. *)
Theorem vi_nieuw_qex : kia_bm afwijking_nieuw anna_tractor 5000000 = 0%Z.
Proof. reflexivity. Qed.

Theorem vi_nieuw_qex_alle_aftrek : forall a, uitgesloten afwijking_nieuw a anna_tractor = true.
Proof. intros []; reflexivity. Qed.

(** What 10.10 is for still works: the same tractor used outside a bosbedrijf
    in the Bonaire vaste inrichting (only the double-taxation fact) gets the
    € 14.000 KIA, under the text in force and the amended text alike. *)
Definition tractor_zonder_bos : Bedrijfsmiddel := {|
  bos := false; bos_in_winst := false; dta := true; overig_lid1 := false;
  kia_lid2 := false; tbs_buitenland := false; tbs_dta := false;
  onder_2500 := false; caribisch := true |}.

Theorem vi_nieuw_dta_blijft_weg :
  kia_bm afwijking_nieuw tractor_zonder_bos 5000000 = (1400000 * S_kia)%Z
  /\ kia_bm afwijking_2026 tractor_zonder_bos 5000000 = (1400000 * S_kia)%Z.
Proof. split; reflexivity. Qed.

(** Exactly the double-taxation exclusions are switched off: a Caribbean
    asset is treated as a domestic asset without the double-taxation facts,
    for every aftrek and every fact pattern. *)
Theorem vi_nieuw_als_binnenland_zonder_dta : forall a b,
  caribisch b = true ->
  uitgesloten afwijking_nieuw a b = uitgesloten [] a (zonder_dta b).
Proof.
  intros a b H.
  beslis_alle K a b (fun a' b' =>
    implb (caribisch b')
          (Bool.eqb (uitgesloten afwijking_nieuw a' b') (uitgesloten [] a' (zonder_dta b')))).
  rewrite H in K. apply Bool.eqb_prop. exact K.
Qed.

(** The bosbedrijf exclusion holds again everywhere, Caribbean or not. *)
Theorem vi_nieuw_bosbedrijf_uitgesloten : forall a b,
  bos b = true -> bos_in_winst b = false ->
  uitgesloten afwijking_nieuw a b = true.
Proof.
  intros a b H1 H2.
  beslis_alle K a b (fun a' b' =>
    implb (bos b' && negb (bos_in_winst b')) (uitgesloten afwijking_nieuw a' b')).
  rewrite H1, H2 in K. exact K.
Qed.

(** Behaviour kept: outside the defective case (a Caribbean asset used
    mainly in a bosbedrijf whose voordelen are outside the winst) the amended
    rule says what the text in force says, for every aftrek ... *)
Theorem vi_nieuw_behoud : forall a b,
  (caribisch b = false \/ bos b = false \/ bos_in_winst b = true) ->
  uitgesloten afwijking_nieuw a b = uitgesloten afwijking_2026 a b.
Proof.
  intros a b H.
  beslis_alle K a b (fun a' b' =>
    implb (negb (caribisch b') || negb (bos b') || bos_in_winst b')
          (Bool.eqb (uitgesloten afwijking_nieuw a' b') (uitgesloten afwijking_2026 a' b'))).
  apply Bool.eqb_prop.
  destruct H as [H|[H|H]]; rewrite H in K; cbn [negb orb] in K;
    rewrite ?orb_true_r in K; exact K.
Qed.

(** ... and so the same KIA, for every investeringsbedrag. *)
Theorem vi_nieuw_behoud_kia : forall b i,
  (caribisch b = false \/ bos b = false \/ bos_in_winst b = true) ->
  kia_bm afwijking_nieuw b i = kia_bm afwijking_2026 b i.
Proof. intros b i H. unfold kia_bm. rewrite (vi_nieuw_behoud KIA b H). reflexivity. Qed.

(** The citation of art. 3.51: a reference to the whole article, or to one
    numbered lid. *)
Inductive Verwijzing351 : Type := HeelArtikel | Lid (n : nat).

Definition verwijzing_bestaat (leden : list nat) (v : Verwijzing351) : bool :=
  match v with HeelArtikel => true | Lid n => lid_bestaat leden n end.

(** "artikel 3.51" finds its target in the 2003 text and in the text since
    2004; "artikel 3.51, eerste lid" only in the 2003 text. *)
Theorem vi_nieuw_3_51 :
  verwijzing_bestaat leden_3_51_2003 HeelArtikel = true
  /\ verwijzing_bestaat leden_3_51_sinds_2004 HeelArtikel = true
  /\ verwijzing_bestaat leden_3_51_sinds_2004 (Lid 1) = false.
Proof. repeat split. Qed.
