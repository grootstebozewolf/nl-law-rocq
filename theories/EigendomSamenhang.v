(** * How the eigendom slice fits the possession and prescription slices.

    1. Art. 3:119 (the possessor is presumed rightholder) and art. 5:2
       (the owner may claim from whoever holds without right) cannot both
       succeed against the same defendant in a coherent dossier; and when
       the dossier's findings are true, an established claim is a claim the
       owner has under 5:2 in the state model.
    2. Art. 3:105 lid 1 ("verkrijgt dat goed") gives, for a possessed zaak,
       the eigendom of 5:1.  INTERPRETIVE: possessing a zaak "voor zichzelf"
       (3:107) is possessing it as owner, so the right acquired is
       eigendom.  The open question of [Verjaring105] (who acquires when
       3:105 lid 2 and 3:125 lid 2 decide each other) therefore leaves the
       owner under 5:1 undetermined, and the proposed 3:105 lid 3 of
       [Verjaring105Wijziging] determines him. *)
From Stdlib Require Import Bool.
From NLLaw Require Import Bezit Vermoedens Eigendom Termijnen Verjaring105 Verjaring105Wijziging.

(** ** 1. Art. 3:119 and art. 5:2 *)
Section Revindicatie.
Context {Persoon Goed : Type}.
Context (registergoed : Goed -> Prop).

(** The claimant's case as established in the dossier: his ownership, the
    defendant's holding, and the absence of a right to hold. *)
Definition opeising_vastgesteld
  (vastgesteld_eigenaar vastgesteld_recht_tot_houden : Persoon -> Goed -> Prop)
  (d : @Dossier Persoon Goed) (o q : Persoon) (g : Goed) : Prop :=
  vastgesteld_eigenaar o g /\ vastgesteld_houdt d q g /\ q <> o
  /\ ~ vastgesteld_recht_tot_houden q g.

(** Coherent dossier: once someone else's ownership is established, that
    counts as counter-evidence against the defendant's right (3:119 lid 1). *)
Definition samenhangend (vastgesteld_eigenaar : Persoon -> Goed -> Prop) (d : @Dossier Persoon Goed) : Prop :=
  forall o q g, vastgesteld_eigenaar o g -> q <> o -> tegenbewijs_recht d q g.

Theorem opeising_weerlegt_3_119_5_2 : forall VE VR d o q g,
  samenhangend VE d -> opeising_vastgesteld VE VR d o q g ->
  ~ vermoed_rechthebbende registergoed d q g.
Proof.
  intros VE VR d o q g Hs [He [_ [Hne _]]]. apply vermoeden_recht_wijkt_3_119. left.
  exact (Hs o q g He Hne).
Qed.

(** Conversely: as long as the defendant's 3:119 presumption stands, no
    claimant's ownership is established, so no 5:2 claim is. *)
Theorem vermoeden_blokkeert_opeising_3_119_5_2 : forall VE VR d o q g,
  samenhangend VE d -> vermoed_rechthebbende registergoed d q g ->
  ~ opeising_vastgesteld VE VR d o q g.
Proof.
  intros VE VR d o q g Hs Hv Ho. exact (opeising_weerlegt_3_119_5_2 VE VR d o q g Hs Ho Hv).
Qed.

(** Soundness: if the findings are true in the state model ([eig], [s]) and
    every actual right to hold would have been found, an established claim
    is a 5:2 claim the owner really has. *)
Theorem opeising_juist_5_2 : forall VE VR (R : Persoon -> Goed -> Prop) eig s d o q g,
  (VE o g -> eig g = Alleen o) ->
  (vastgesteld_houdt d q g -> houdt s q g) ->
  (R q g -> VR q g) ->
  opeising_vastgesteld VE VR d o q g -> bevoegd_op_te_eisen_5_2 eig R s o q g.
Proof.
  intros VE VR R eig s d o q g H1 H2 H3 [He [Hh [Hne Hr]]].
  repeat split; auto.
Qed.

End Revindicatie.

(** ** 2. Art. 3:105 and art. 5:1 *)
Section Verjaring.
Context {Persoon Goed : Type}.

(** The owner after 3:105, for a casus outcome. *)
Definition eigenaar_na_3_105 (u : Uitkomst (Persoon := Persoon)) : Eigenaarschap Persoon :=
  Alleen (verkrijger u).

(** The acquirer under 3:105 has the 5:1 lid 2 freedom of use (within the
    limits), and nobody else has it. *)
Theorem verkrijger_3_105_heeft_5_1 :
  forall {Gebruik : Type} (S B : Goed -> Gebruik -> Prop) eig u g w,
  eig g = eigenaar_na_3_105 u -> ~ S g w -> ~ B g w ->
  vrij_gebruik_5_1 S B eig (verkrijger u) g w
  /\ (forall p w', vrij_gebruik_5_1 S B eig p g w' -> p = verkrijger u).
Proof.
  intros Gebruik S B eig u g w He HS HB. split; [repeat split; assumption|].
  intros p w' [Hp _]. unfold eigenaar_na_3_105 in He. congruence.
Qed.

End Verjaring.

(** In the found-clock casus the current text admits two lawful outcomes
    with different owners under 5:1 (Tom or Vera). *)
Theorem eigenaar_klok_onbepaald_huidig :
  exists u1 u2, consistent_huidig Q_eq_dec klok u1 /\ consistent_huidig Q_eq_dec klok u2
  /\ eigenaar_na_3_105 u1 <> eigenaar_na_3_105 u2.
Proof.
  destruct qex_3_105_lid2_twee_uitkomsten as [H1 [H2 _]].
  exists (mkUitkomst Tom true), (mkUitkomst Vera false). split; [exact H1|]. split; [exact H2|].
  unfold eigenaar_na_3_105. simpl. discriminate.
Qed.

(** Under the proposed 3:105 lid 3 the owner is determined for every casus. *)
Theorem eigenaar_bepaald_gewijzigd : forall {Persoon : Type} (c : Casus (Persoon := Persoon)) u,
  consistent_gewijzigd c u -> eigenaar_na_3_105 u = eigenaar_na_3_105 (uitkomst_gewijzigd c).
Proof. intros P c u H. apply gewijzigd_eenduidig in H. subst u. reflexivity. Qed.

(** In the outcome where Vera acquires, Tom is not owner and has no 5:2
    claim against her, whatever the possession state. *)
Theorem klok_tom_geen_revindicatie : forall {Goed : Type} (eig : Goed -> Eigenaarschap Q) R s q g,
  eig g = eigenaar_na_3_105 (mkUitkomst Vera false) -> ~ bevoegd_op_te_eisen_5_2 eig R s Tom q g.
Proof.
  intros G eig R s q g He. apply alleen_eigenaar_eist_op_5_2. rewrite He. unfold eigenaar_na_3_105. simpl. discriminate.
Qed.
