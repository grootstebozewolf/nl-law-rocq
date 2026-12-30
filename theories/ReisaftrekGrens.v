(** * Cycle 25 (2026-12-30), RED: art. 3.87 lid 5 Wet IB 2001, the reisaftrek
      jumps when the reisafstand passes 90 kilometer.

    Statute (official consolidated XML, sources/BWBR0011353_2026-02-21_0.xml;
    history in sources/IB2001_art3.87_reisaftrek_2000-2026.txt):

      art. 3.87 lid 4: "Indien de belastingplichtige op ten minste vier dagen
        per week naar dezelfde plaats van werkzaamheden pleegt te reizen,
        bedraagt de reisaftrek: ..." with the last two relevant rows
        "70 km - 80 km € 2.614" and "80 km – € 2.649" on a yearly basis.
      art. 3.87 lid 5: "Indien de belastingplichtige op drie dagen, twee
        dagen of één dag per week naar dezelfde plaats van werkzaamheden
        pleegt te reizen, bedraagt de reisaftrek:
        a. indien de reisafstand niet meer beloopt dan 90 kilometer:
           driekwart, de helft respectievelijk een kwart van het in de tabel
           aangegeven bedrag;
        b. indien de reisafstand meer beloopt dan 90 kilometer: € 0,29 per
           kilometer van die reisafstand vermenigvuldigd met het aantal
           dagen waarop wordt gereisd, maar niet meer dan € 2.649 per jaar."

    Amounts are in euro cents; distances are whole kilometers, each one-way.
    Scope: one workplace, the taxpayer meets lid 1 and lid 9, no
    reiskostenvergoeding (lid 3), the travel is by public transport for the
    whole distance.  [dagen] is the number of travel days in the calendar
    year, the reading of the Belastingdienst; the statute itself only says
    "het aantal dagen waarop wordt gereisd".  The amounts of lid 4 are those
    of 2026.  No proportional reduction for part of a year is written in
    art. 3.87; the second case below is therefore stated for the literal
    text only. *)

From Stdlib Require Import ZArith Lia.
Local Open Scope Z_scope.

(** Customary days per week of art. 3.87 leden 4 and 5. *)
Inductive rg_week : Type :=
| RG_een | RG_twee | RG_drie | RG_vier_of_meer.

(** The table of art. 3.87 lid 4 (2026). *)
Definition rg_tabel (km : Z) : Z :=
  if km <=? 10 then 0
  else if km <=? 15 then 57400
  else if km <=? 20 then 76200
  else if km <=? 30 then 126800
  else if km <=? 40 then 157200
  else if km <=? 50 then 204700
  else if km <=? 60 then 227900
  else if km <=? 70 then 252700
  else if km <=? 80 then 261400
  else 264900.

(** Lid 4: the full table amount; lid 5 onderdeel a: three quarters, one
    half or one quarter.  Every amount of the 2026 table is divisible by 4,
    so the division is exact. *)
Definition rg_aandeel (w : rg_week) (bedrag : Z) : Z :=
  match w with
  | RG_een => bedrag / 4
  | RG_twee => bedrag / 2
  | RG_drie => 3 * bedrag / 4
  | RG_vier_of_meer => bedrag
  end.

(** Dispatch between the full amount of lid 4, the fractional amounts of
    lid 5 onderdeel a, and a rule [boven] for more than 90 kilometer. *)
Definition rg_reisaftrek_met (boven : rg_week -> Z -> Z -> Z)
    (w : rg_week) (km dagen : Z) : Z :=
  match w with
  | RG_vier_of_meer => rg_tabel km
  | _ =>
      if km <=? 90 then rg_aandeel w (rg_tabel km)
      else boven w km dagen
  end.

(** The maximum of art. 3.87 lid 5 onderdeel b (2026), equal to the last
    amount of the table of lid 4. *)
Definition rg_maximum : Z := rg_tabel 90.

(** Art. 3.87 leden 4 and 5 as written for 2026. *)
Definition rg_reisaftrek : rg_week -> Z -> Z -> Z :=
  rg_reisaftrek_met (fun _ km dagen => Z.min (29 * km * dagen) rg_maximum).

(** QEX 1.  Eva works three days a week and travels by public transport to
    one workplace throughout 2026: 46 weeks, 138 days. *)
Definition rg_eva_dagen : Z := 138.

Theorem rg_qex_90 : rg_reisaftrek RG_drie 90 rg_eva_dagen = 198675.
Proof. vm_compute. reflexivity. Qed.

Theorem rg_qex_91 : rg_reisaftrek RG_drie 91 rg_eva_dagen = 264900.
Proof. vm_compute. reflexivity. Qed.

(** One kilometer more adds € 662,25. *)
Theorem rg_qex_sprong :
  rg_reisaftrek RG_drie 91 rg_eva_dagen -
  rg_reisaftrek RG_drie 90 rg_eva_dagen = 66225.
Proof. vm_compute. reflexivity. Qed.

(** At 91 km Eva, travelling three days a week, gets the same deduction as a
    colleague travelling at least four days a week the same distance. *)
Theorem rg_qex_gelijk_aan_vier_dagen :
  rg_reisaftrek RG_drie 91 rg_eva_dagen =
  rg_reisaftrek RG_vier_of_meer 91 230.
Proof. vm_compute. reflexivity. Qed.

(** QEX 2.  Noor travels regularly one day a week during the last five
    months of 2026, 20 days in all.  If lid 5 onderdeel a is applied
    without a proportional reduction, one kilometer more lowers her
    deduction. *)
Theorem rg_qex_daling :
  rg_reisaftrek RG_een 90 20 = 66225 /\
  rg_reisaftrek RG_een 91 20 = 52780 /\
  rg_reisaftrek RG_een 91 20 < rg_reisaftrek RG_een 90 20.
Proof. vm_compute. repeat split; reflexivity. Qed.

(** The jump occurs for every frequency of lid 5 for a taxpayer who travels
    46 weeks. *)
Theorem rg_qex_alle_deelweek :
  rg_reisaftrek RG_een 91 46 - rg_reisaftrek RG_een 90 46 = 55169 /\
  rg_reisaftrek RG_twee 91 92 - rg_reisaftrek RG_twee 90 92 = 110338.
Proof. vm_compute. split; reflexivity. Qed.
