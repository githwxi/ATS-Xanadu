(***********************************************************************)
(*                                                                     *)
(*                         Applied Type System                         *)
(*                                                                     *)
(***********************************************************************)

(*
** ATS/Xanadu - Unleashing the Potential of Types!
** Copyright (C) 2026 Hongwei Xi, ATS Trustful Software, Inc.
** All rights reserved
**
** ATS is free software;  you can  redistribute it and/or modify it under
** the terms of  the GNU GENERAL PUBLIC LICENSE (GPL) as published by the
** Free Software Foundation; either version 3, or (at  your  option)  any
** later version.
** 
** ATS is distributed in the hope that it will be useful, but WITHOUT ANY
** WARRANTY; without  even  the  implied  warranty  of MERCHANTABILITY or
** FITNESS FOR A PARTICULAR PURPOSE.  See the  GNU General Public License
** for more details.
** 
** You  should  have  received  a  copy of the GNU General Public License
** along  with  ATS;  see the  file COPYING.  If not, please write to the
** Free Software Foundation,  51 Franklin Street, Fifth Floor, Boston, MA
** 02110-1301, USA.
*)

(* ****** ****** *)
(* ****** ****** *)
//
(*
Author: Hongwei Xi
//
Fri Sep 25 12:45:24 PM EDT 2026
//
Authoremail: gmhwxiATgmailDOTcom
*)
//
(* ****** ****** *)
(* ****** ****** *)
(*
#define
XATSOPT "./../../.."
*)
(* ****** ****** *)
(* ****** ****** *)
#include
"./../../..\
/HATS/xatsopt_sats.hats"
#include
"./../../..\
/HATS/xatsopt_dpre.hats"
(* ****** ****** *)
#include
"./../HATS/mytmplib00.hats"
(* ****** ****** *)
(* ****** ****** *)
//
#staload // BAS =
"./../../../SATS/xbasics.sats"
//
#staload // SYM =
"./../../../SATS/xsymbol.sats"
#staload // LOC =
"./../../../SATS/locinfo.sats"
#staload // LEX =
"./../../../SATS/lexing0.sats"
//
(* ****** ****** *)
(* ****** ****** *)
//
#staload "./../SATS/intrep0.sats"
//
(* ****** ****** *)
//
#staload "./../SATS/xats2xc.sats"
#staload "./../SATS/xc0emit.sats"
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
endlnfpr
(filr: FILR): void =
(
strn_fprint("\n", filr))//endfun
//
(* ****** ****** *)
//
fun
lctnfpr
(filr: FILR
,loc0: loc_t): void =
(
loctn_fprint(loc0,filr))//endfun
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i0pat$typcc0
( filr: FILR
, ipat: i0pat): void =
let
//
val lctn = ipat.lctn()
val ityp = ipat.ityp()
//
in//let
(
strnfpr(filr, "#define ");
strnfpr(filr, "_i0pat$typ_");
fprint_lctn2_as_stamp(filr, lctn);
strnfpr(filr, " ");
i0typcc0(filr, ityp);endlnfpr(filr))
end(*let*)//end-of-[i0pat$typcc0(...)]
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i0exp$typcc0
( filr: FILR
, iexp: i0exp): void =
let
//
val lctn = iexp.lctn()
val ityp = iexp.ityp()
//
in//let
(
strnfpr(filr, "#define ");
strnfpr(filr, "_i0exp$typ_");
fprint_lctn2_as_stamp(filr, lctn);
strnfpr(filr, " ");
i0typcc0(filr, ityp);endlnfpr(filr))
end(*let*)//end-of-[i0exp$typcc0(...)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0pat_xc0emit
(ipat, env0) =
let
//
// (*
//
val () =
prerrsln("\
i0pat_xc0emit: lctn = ", lctn)
val () =
prerrsln("\
i0pat_xc0emit: ipat = ", ipat)
//
// *)
//
in//let
//
case+
ipat.node() of
//
(* ****** ****** *)
//
|I0Pint _ =>
(
i0pat$typcc0(filr, ipat))
|I0Pbtf _ =>
(
i0pat$typcc0(filr, ipat))
|I0Pchr _ =>
(
i0pat$typcc0(filr, ipat))
|I0Pflt _ =>
(
i0pat$typcc0(filr, ipat))
|I0Pstr _ =>
(
i0pat$typcc0(filr, ipat))
//
(* ****** ****** *)
//
|I0Pvar _ =>
(
i0pat$typcc0(filr, ipat))
//
(* ****** ****** *)
| _
(*otherwise*) => f0_otherwise(ipat, env0)
//
(* ****** ****** *)
//
end where//endof(i0pat_xc0emit(ipat,env0))
{
//
(* ****** ****** *)
(* ****** ****** *)
//
//
val lctn =
i0pat_lctn$get(ipat)
val filr =
envxcc0_filr$get(env0)
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
f0_otherwise
(
ipat: i0pat,
env0: !envxcc0): void =
(
strnfpr(
filr, "// I0PAT(");
lctnfpr(filr, lctn);
strnfpr(filr, "): ");
i0typcc0
(filr, ityp); endlnfpr(filr)
) where
{
//
val lctn = i0pat_lctn$get(ipat)
val ityp = i0pat_ityp$get(ipat)
//
}(*where*)//end-of-[f0_otherwise(ipat,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
}(*where*)//end-of-[i0pat_xc0emit(ipat,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0exp_xc0emit
(iexp, env0) =
let
//
// (*
//
val () =
prerrsln("\
i0exp_xc0emit: lctn = ", lctn)
val () =
prerrsln("\
i0exp_xc0emit: iexp = ", iexp)
//
// *)
//
in//let
//
case+
iexp.node() of
//
(* ****** ****** *)
//
|I0Eint _ =>
(
i0exp$typcc0(filr, iexp))
|I0Ebtf _ =>
(
i0exp$typcc0(filr, iexp))
|I0Echr _ =>
(
i0exp$typcc0(filr, iexp))
|I0Eflt _ =>
(
i0exp$typcc0(filr, iexp))
|I0Estr _ =>
(
i0exp$typcc0(filr, iexp))
//
(* ****** ****** *)
//
|I0Evar _ =>
(
i0exp$typcc0(filr, iexp))
//
(* ****** ****** *)
//
|I0Etimp _ => f0_timp(iexp, env0)
//
(* ****** ****** *)
//
|I0Etapq _ => f0_tapq(iexp, env0)
//
(* ****** ****** *)
//
|I0Edapp _ => f0_dapp(iexp, env0)
//
(* ****** ****** *)
//
|I0Elet0 _ => f0_let0(iexp, env0)
//
(* ****** ****** *)
//
|I0Eift0 _ => f0_ift0(iexp, env0)
(*
|I0Ecas0 _ => f0_cas0(iexp, env0)
*)
//
(* ****** ****** *)
//
|I0Eseqn _ => f0_seqn(iexp, env0)
//
(* ****** ****** *)
//
|I0Ewhere _ => f0_where(iexp, env0)
//
(* ****** ****** *)
//
|I0Elabck _ => f0_labck(iexp, env0)
|I0Et2pck _ => f0_t2pck(iexp, env0)
//
|I0Eannot _ => f0_annot(iexp, env0)
|I0Et2ped _ => f0_t2ped(iexp, env0)
//
(* ****** ****** *)
//
|I0Erturn _ => f0_rturn(iexp, env0)
//
(* ****** ****** *)
(* ****** ****** *)
//
| _
(*otherwise*) => f0_otherwise(iexp, env0)
//
(* ****** ****** *)
(* ****** ****** *)
//
end where//endof(i0exp_xc0emit(iexp,env0))
{
//
(* ****** ****** *)
(* ****** ****** *)
//
val lctn =
i0exp_lctn$get(iexp)
val filr =
envxcc0_filr$get(env0)
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
f0_timp
(
iexp: i0exp,
env0: !envxcc0): void =
let
//
val-
I0Etimp
(i0f0
,timp, tmps) = iexp.node()
//
in//let
//
case+
timp.node() of
//
|T0IMPall1
(dcst
,tjas, dopt) => ((*void*))
|T0IMPallx
(dcst
,tjas, dopt) =>
(
case+ dopt of
|optn_nil
( (*void*) ) => ((*void*))
|optn_cons
(   dcl0   ) =>
(
i0dcl_timp$xc0emit
  (dcl0, iexp(*I0Etimp*), env0))
)(*case+*)//end-of-[T0IMPallx(...)]
//
end where
{
//
val loc0 = i0exp_lctn$get(iexp)
val filr = envxcc0_filr$get(env0)
val nind = envxcc0_nind$get(env0)
//
val (  ) =
(
nindfpr(filr, nind);
strnfpr(filr, "// I0Etimp(");
lctnfpr(filr, loc0);endlnfpr(filr))
//
}(*where*)//end-of-[f0_timp(iexp,env0)]
//
(* ****** ****** *)
//
fun
f0_tapq
(
iexp: i0exp,
env0: !envxcc0): void =
let
//
val () =
i0exp$typcc0(filr, iexp)
//
val-
I0Etapq
(i0f0, ijas) = iexp.node()
//
(*
val () =
(
  i0exp_xc0emit(i0f0, env0))
*)
//
end(*let*)//end-of-[f0_tapq(iexp,env0)]
//
(* ****** ****** *)
//
fun
f0_dapp
(
iexp: i0exp,
env0: !envxcc0): void =
let
//
val () =
i0exp$typcc0(filr, iexp)
//
val-
I0Edapp
(i0f0
,npf1, i0es) = iexp.node()
//
val () =
(
  i0exp_xc0emit(i0f0, env0))
val () =
f1_npf1_i0es(npf1, i0es, env0)
//
end where
{
//
fun
f1_npf1_i0es
( npf1: sint
, i0es: i0explst
, env0: !envxcc0): void =
(
case+ i0es of
|
list_nil() => ()
|
list_cons(i0e1, i0es) =>
if // if
(npf1 >= 1)
then
(
let
val npf1 = npf1-1
in//let
f1_npf1_i0es(npf1, i0es, env0)
end//let//then
)
else
(
let
val (  ) =
(
  i0exp_xc0emit(i0e1, env0))
in//let
f1_npf1_i0es(npf1, i0es, env0)
end//let//else
)
)(*case+*)//end-of-[f1_npf1_i0es(...)]
//
}(*where*)//end-of-[f0_dapp(iexp,env0)]
//
(* ****** ****** *)
//
fun
f0_let0
(
iexp: i0exp,
env0: !envxcc0): void =
let
//
val () =
i0exp$typcc0(filr, iexp)
//
val-
I0Elet0
(dcls, i0e1) = iexp.node()
//
val () =
(
  i0exp_xc0emit(i0e1, env0))
where{
val () =
(
  i0dclist_xc0emit(dcls, env0))
}(*where*)//end-of-[val( ... )]
//
end(*let*)//end-of-[f0_let0(iexp,env0)]
//
(* ****** ****** *)
//
fun
f0_ift0
(
iexp: i0exp,
env0: !envxcc0): void =
let
//
val-
I0Eift0
(
i0e1,
ithn, iels) = iexp.node()
//
val () =
i0exp_xc0emit(i0e1, env0)
//
val () =
i0expopt_xc0emit(ithn, env0)
val () =
i0expopt_xc0emit(iels, env0)
//
end where
{
//
(*
val () =
(
prerr("i0exp_xc0emit:");
prerrsln("f0_ift0: iexp = ", iexp))
*)
//
}(*where*)//end-of-[f0_ift0(iexp,env0)]
//
(* ****** ****** *)
//
fun
f0_seqn
(
iexp: i0exp,
env0: !envxcc0): void =
let
//
val-
I0Eseqn
(i0es, i0e1) = iexp.node()
//
val () =
(
  f1_i0es(i0es, env0))
where{
//
fun
f1_i0es
( i0es: i0explst
, env0: !envxcc0): void =
(
case+ i0es of
|
list_nil
( (*void*) ) => ((*0*))
|
list_cons
(i0e1, i0es) =>
(
  f1_i0es(i0es, env0))
where{
  val _(*i1v1*) =
  i0exp_xc0emit(i0e1, env0) }
)
//
}(*where*)//end-[val(f1_i0es)]
//
in//let
(
  i0exp_xc0emit( i0e1, env0 ))
end where
{
//
(*
val () =
(
prerr("i0exp_xc0emit:");
prerrsln("f0_seqn: iexp = ", iexp))
*)
//
}(*where*)//end-of-[f0_seqn(iexp,env0)]
//
(* ****** ****** *)
//
fun
f0_where
(
iexp: i0exp,
env0: !envxcc0): void =
let
//
val () =
i0exp$typcc0(filr, iexp)
//
val-
I0Ewhere
(i0e1, dcls) = iexp.node()
//
val () =
(
  i0exp_xc0emit(i0e1, env0))
where{
val () =
(
  i0dclist_xc0emit(dcls, env0))
}(*where*)//end-of-[val( ... )]
//
end(*let*)//end-of-[f0_where(iexp,env0)]
//
(* ****** ****** *)
//
fun
f0_annot
(
iexp: i0exp,
env0: !envxcc0): void =
let
//
(*
val () =
i0exp$typcc0(filr, iexp)
*)
//
val-
I0Eannot
(i0e1
,s1e2, s2e2) = iexp.node()
//
val () = i0exp_xc0emit(i0e1, env0)
//
end(*let*)//end-of-[f0_annot(iexp,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
f0_labck
(
iexp: i0exp,
env0: !envxcc0): void =
let
//
(*
val () =
i0exp$typcc0(filr, iexp)
*)
//
val-
I0Elabck
(i0e1, lab2) = iexp.node()
//
val () = i0exp_xc0emit(i0e1, env0)
//
end(*let*)//end-of-[f0_labck(iexp,env0)]
//
(* ****** ****** *)
//
fun
f0_t2pck
(
iexp: i0exp,
env0: !envxcc0): void =
let
//
(*
val () =
i0exp$typcc0(filr, iexp)
*)
//
val-
I0Et2pck
(i0e1, t2p2) = iexp.node()
//
val () = i0exp_xc0emit(i0e1, env0)
//
end(*let*)//end-of-[f0_t2pck(iexp,env0)]
//
(* ****** ****** *)
//
fun
f0_t2ped
(
iexp: i0exp,
env0: !envxcc0): void =
let
//
(*
val () =
i0exp$typcc0(filr, iexp)
*)
//
val-
I0Et2ped
(i0e1, t2p2) = iexp.node()
//
val () = i0exp_xc0emit(i0e1, env0)
//
end(*let*)//end-of-[f0_t2ped(iexp,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
f0_rturn
(
iexp: i0exp,
env0: !envxcc0): void =
let
//
(*
val () =
i0exp$typcc0(filr, iexp)
*)
//
val-
I0Erturn
(ical, i0e1) = iexp.node()
//
val () = i0exp_xc0emit(i0e1, env0)
//
end(*let*)//end-of-[f0_rturn(iexp,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
f0_otherwise
(
iexp: i0exp,
env0: !envxcc0): void =
let
val lctn = i0exp_lctn$get(iexp)
val ityp = i0exp_ityp$get(iexp)
in//let
(
strnfpr(
filr, "// I0EXP(");
lctnfpr(filr, lctn);
strnfpr(filr, "): ");
i0typcc0(filr, ityp); endlnfpr(filr))
end(*let*)//end-of-[f0_otherwise(iexp,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
}(*where*)//end-of-[i0exp_xc0emit(iexp,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
fiarg_xc0emit
(farg, env0) =
(
case+
farg.node() of
|FIARGsapp _ => ()
|FIARGmets _ => ()
|FIARGdapp
(npf1, i0ps) =>
let
val () = f0_npf1_i0ps(npf1, i0ps)
end
) where
{
//
val filr =
envxcc0_filr$get(env0)
//
fun
f0_npf1_i0ps
(npf1: sint
,i0ps: i0patlst): void =
(
case+ i0ps of
|list_nil() => ()
|list_cons(i0p1, i0ps) =>
if
(npf1 >= 1)
then
let
val npf1 = npf1 - 1
in//let
f0_npf1_i0ps(npf1, i0ps)
end//let//then
else
(
f0_npf1_i0ps(npf1, i0ps)
) where
{
//
val () = i0pat_xc0emit(i0p1, env0)
//
}(*where*)
)(*case+*)//end-of-[f0_npf1_i0ps(...)]
}(*where*)//end-of-[fiarg_xc0emit(farg,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
(***********************************************************************)
(***********************************************************************)
(* end of [ATS3/XANADU_srcgen2_xats2xc_srcgen1_DATS_xc0emit_dynexp.dats] *)
(***********************************************************************)
(***********************************************************************)
