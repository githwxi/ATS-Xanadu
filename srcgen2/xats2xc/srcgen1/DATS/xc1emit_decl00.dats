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
Sun Aug 16 10:36:26 AM EDT 2026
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
//
#include
"./../../..\
/HATS/xatsopt_sats.hats"
#include
"./../../..\
/HATS/xatsopt_dpre.hats"
//
(* ****** ****** *)
#include
"./../HATS/mytmplib00.hats"
(* ****** ****** *)
(* ****** ****** *)
//
#staload // BAS =
"./../../../SATS/xbasics.sats"
//
#staload // STM =
"./../../../SATS/xstamp0.sats"
#staload // SYM =
"./../../../SATS/xsymbol.sats"
#staload // LOC =
"./../../../SATS/locinfo.sats"
#staload // LEX =
"./../../../SATS/lexing0.sats"
//
#staload // S1E =
"./../../../SATS/staexp1.sats"
#staload // D2E =
"./../../../SATS/dynexp2.sats"
//
(* ****** ****** *)
(* ****** ****** *)
//
#staload "./../SATS/intrep0.sats"
#staload "./../SATS/intrep1.sats"
#staload "./../SATS/xats2xc.sats"
//
#staload "./../SATS/xc0emit.sats"
#staload "./../SATS/xc1emit.sats"
//
(* ****** ****** *)
(* ****** ****** *)
//
#symload filr with envxcc1_filr$get
#symload nind with envxcc1_nind$get
//
(* ****** ****** *)
#symload
fjags_xc1emit with fjarglst_xc1emit
(* ****** ****** *)
(* ****** ****** *)
//
fun
endlnfpr
(filr: FILR): void =
(
strn_fprint("\n", filr))//endfun
fun
smclnfpr
(filr: FILR): void =
(
strn_fprint(";\n", filr))//endfun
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
dimplfpr
(filr: FILR
,dimp: dimpl): void =
(
dimpl_fprint(dimp,filr))//endfun
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i0tmpfpr
(
filr: FILR,
i0f0: i0exp): void =
let
val loc0 = i0f0.lctn()
in//let
fprint_lctn1_as_stamp(filr,loc0)
end//let
//
fun
t3mpsfpr
(
filr: FILR,
tmps: d3explst): void =
(
fprint_t3mps_as_stamp(filr,tmps))
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i1dcl_xc1e0mt
(dcl0, env0) =
let
// (*
//
val () =
prerrsln
("i1dcl_xc1e0mt: dcl0 = ", dcl0)
//
// *)
in//let
//
case+
dcl0.node() of
//
(* ****** ****** *)
(* ****** ****** *)
//
|I1Dvaldclst
( lvl0
, tknd, i1vs) =>
(
i1valdclist_xc1e0mt(i1vs, env0))
//
|I1Dvardclst
( lvl0
, tknd, i1vs) =>
(
i1vardclist_xc1e0mt(i1vs, env0))
//
(* ****** ****** *)
(* ****** ****** *)
//
|
_(*otherwise*) => f0_otherwise(dcl0, env0)
//
(* ****** ****** *)
(* ****** ****** *)
//
end where
{
//
fun
f0_otherwise
( dcl0: i1dcl
, env0: !envxcc1): void = (  (*skipped*)  )
//
}(*where*)//end-of-[i1dcl_xc1e0mt(dcl0,env0)]
//
(* ****** ****** *)
//
#implfun
i1dcl_xc1e1mt
(dcl0, env0) =
let
// (*
//
val () =
prerrsln
("i1dcl_xc1e1mt: dcl0 = ", dcl0)
//
// *)
in//let
//
case+
dcl0.node() of
//
(* ****** ****** *)
(* ****** ****** *)
//
|I1Dvaldclst
( lvl0
, tknd, i1vs) =>
(
i1valdclist_xc1e1mt(i1vs, env0))
//
|I1Dvardclst
( lvl0
, tknd, i1vs) =>
(
i1vardclist_xc1e1mt(i1vs, env0))
//
(* ****** ****** *)
(* ****** ****** *)
//
|
_(*otherwise*) => f0_otherwise(dcl0, env0)
//
(* ****** ****** *)
(* ****** ****** *)
//
end where
{
//
fun
f0_otherwise
( dcl0: i1dcl
, env0: !envxcc1): void = (  (*skipped*)  )
//
}(*where*)//end-of-[i1dcl_xc1e1mt(dcl0,env0)]
//
(* ****** ****** *)
//
#implfun
i1dcl_xc1emit
(dcl0, env0) =
let
// (*
//
val () =
prerrsln
("i1dcl_xc1emit: dcl0 = ", dcl0)
//
// *)
in//let
//
case+
dcl0.node() of
//
(* ****** ****** *)
(* ****** ****** *)
//
|I1Dextern _ =>
(
  f0_extern(dcl0, env0))
|I1Dstatic _ =>
(
  f0_static(dcl0, env0))
//
(* ****** ****** *)
(* ****** ****** *)
//
|I1Ddclenv _ =>
(
if
envxcc1_topq(env0)
then
(
  f0_dclenv(dcl0, env0))
else
let
val
icfn = XCIFNdclenv(dcl0)
in//let
envxcc1_xcifn$add(env0, icfn)
end//let//end-of-[else]
)
//
(* ****** ****** *)
(* ****** ****** *)
//
|I1Dinclude _ =>
(
  f0_include(dcl0, env0))
//
(* ****** ****** *)
(* ****** ****** *)
//
|I1Dvaldclst
( lvl0
, tknd, i1vs) =>
(
if // if
(lvl0 >= 1)
then(
f0_valdclst(dcl0, env0))
)
(*
|I1Dvardclst
( lvl0
, tknd, i1vs) =>
(
if // if
(lvl0 >= 1)
then(
f0_vardclst(dcl0, env0))
)
*)
//
(* ****** ****** *)
//
|I1Dfundclst _ =>
(
if
envxcc1_topq(env0)
then
(
  f0_fundclst(dcl0, env0))
else
let
val icfn =
(
  XCIFNfundclst(dcl0))
in//let
envxcc1_xcifn$add(env0, icfn)
end//let//end-of-[else]
)
//
(* ****** ****** *)
(* ****** ****** *)
//
|I1Dimplmnt0 _ =>
(
if
envxcc1_topq(env0)
then
(
  f0_implmnt0(dcl0, env0))
else
let
val icfn =
(
  XCIFNimplmnt0(dcl0))
in//let
envxcc1_xcifn$add(env0, icfn)
end//let//end-of-[else]
)
//
(* ****** ****** *)
(* ****** ****** *)
|_(*otherwise*) => f0_otherwise(dcl0, env0)
(* ****** ****** *)
(* ****** ****** *)
//
end where
{
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
f0_extern
(
dcl0: i1dcl,
env0: !envxcc1): void =
let
//
val filr = env0.filr()
val nind = env0.nind()
//
val loc0 = dcl0.lctn()
//
val-
I1Dextern
(tknd, dcl1) = dcl0.node()
//
val
(  ) =
let
//
#impltmp
g_print$out<>() = filr
//
in//let
//
nindfpr(filr, nind);
prints
("// I1Dextern(",loc0,")\n")
end//let
//
val (  ) =
(
  i1dcl_xcaemit( dcl1, env0 ))
//
end(*let*)//end-of-[f0_extern(dcl0,env0)]
//
(* ****** ****** *)
//
fun
f0_static
(
dcl0: i1dcl,
env0: !envxcc1): void =
let
//
val filr = env0.filr()
val nind = env0.nind()
//
val loc0 = dcl0.lctn()
//
val-
I1Dstatic
(tknd, dcl1) = dcl0.node()
//
val (  ) =
let
//
#impltmp
g_print$out<>() = filr
//
in//let
nindfpr(filr, nind);
prints
("// I1Dstatic(",loc0,")\n")
end//let
//
val (  ) =
(
  i1dcl_xcaemit( dcl1, env0 ))
//
end(*let*)//end-of-[f0_static(dcl0,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
f0_include
( 
dcl0: i1dcl,
env0: !envxcc1): void =
let
//
val filr = env0.filr()
val nind = env0.nind()
//
val loc0 = dcl0.lctn()
//
val-
I1Dinclude
( knd0
, tknd, gsrc
, fopt, dopt) = dcl0.node()
//
val (  ) =
let
//
#impltmp
g_print$out<>() = filr
//
in//let
(
nindfpr(filr, nind);
prints
("// I1Dinclude(",loc0,")\n"))
end//let
//
in//let
(
case+ dopt of
|optn_nil() => ( (*void*) )
|optn_cons(dcls) =>
(
  i1dclist_xc1emit(dcls, env0)))
end(*let*)//end-of-[f0_include(dcl0,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
f0_dclenv
(
dcl0: i1dcl,
env0: !envxcc1): void =
let
//
val filr = env0.filr()
val nind = env0.nind()
//
val loc0 = dcl0.lctn()
//
val-
I1Ddclenv
(dcl1, i0ws) = dcl0.node()
//
val (  ) =
let
//
#impltmp
g_print$out<>() = filr
//
in//let
//
nindfpr(filr, nind);
prints
("// I1Ddclenv(",loc0,")\n")
; //
nindfpr(filr, nind);
prints
("// I1Ddclenv(",i0ws,")\n")
//
end//let
//
val (  ) =
(
case+ i0ws of
|list_nil() =>
i1dcl_xc1emit(dcl1, env0)
|list_cons _ =>
i1dclenv_xc1emit(dcl1, i0ws, env0))
//
end(*let*)//end-of-[f0_dclenv(dcl0,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
f0_valdclst
(
dcl0: i1dcl,
env0: !envxcc1): void =
let
//
val filr =
  env0.filr((*void*))
val nind =
  env0.nind((*void*))
val loc0 =
  dcl0.lctn((*void*))
//
val-
I1Dvaldclst
(lvl0
,tknd, i1vs) = dcl0.node()
//
val
prvq =
(
  valtok_prvq( tknd ))
//
val (  ) =
let
//
#impltmp
g_print$out<>() = filr
//
in//let
//
if
prvq
then
(
nindfpr(filr, nind);
prints("\
// I1Dprvdclist(",loc0,")\n"))
else
(
nindfpr(filr, nind);
prints("\
// I1Dvaldclist(",loc0,")\n");
nindfpr(filr, nind);
prints("\
// I1Dvaldclist(",lvl0,")\n"))
//
end//let
//
val (  ) =
if
prvq
then
(
  i1valdclist_xcaemit(i1vs, env0))
else
(
  i1valdclist_xc1emit(i1vs, env0))
//
end(*let*)//end-of-[f0_valdclst(dcl0,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
f0_fundclst
(
dcl0: i1dcl,
env0: !envxcc1): void =
let
//
val filr =
  env0.filr((*void*))
val nind =
  env0.nind((*void*))
val loc0 =
  dcl0.lctn((*void*))
//
val-
I1Dfundclst
(lvl0
,tknd, tqas
,d2cs, i1fs) = dcl0.node()
//
val prfq =
(
  funtok_prfq( tknd ))
//
val (  ) =
let
//
#impltmp
g_print$out<>() = filr
//
in//let
//
if
prfq
then//then
(
nindfpr(filr, nind);
prints("\
// I1Dprfdclist(",loc0,")\n"))
else//else
(
case+ tqas of
|
list_nil() =>
(
nindfpr(filr, nind);
prints("\
// I1Dfundclist(",loc0,")\n");
nindfpr(filr, nind);
prints("\
// I1Dfundclist(",lvl0,")\n"))
|
list_cons _ =>
(
nindfpr(filr, nind);
prints("\
// I1Dtfndclist(",loc0,")\n");
nindfpr(filr, nind);
prints("\
// I1Dtfndclist(",lvl0,")\n")))
//
end//let
//
val (  ) =
if
prfq
then//then
(
  i1fundclist_xcaemit(i1fs, env0))
else//else
(
case+ tqas of
|
list_nil() => // HX: functions
(
  i1fundclist_xc1emit(i1fs, env0))
|
list_cons _ => // HX: templates
(
  i1tfndclist_xc1emit(i1fs, env0)))
//
end(*let*)//end-of-[f0_fundclst(dcl0,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
f0_implmnt0
(
dcl0: i1dcl,
env0: !envxcc1): void =
let
//
val loc0 =
dcl0.lctn((*void*))
//
val filr =
envxcc1_filr$get(env0)
val nind =
envxcc1_nind$get(env0)
//
val-
I1Dimplmnt0
(lvl0
,tknd, stmp
,dimp, fjas
,icmp, i0vs) = dcl0.node()
//
val ityp = icmp.ityp((*0*))
//
fun
f1_i1cmpret
(
icmp: i1cmp,
env0: !envxcc1): void =
let
//
val filr =
envxcc1_filr$get(env0)
val nind =
envxcc1_nind$get(env0)
//
val ival = icmp.ival()
val (  ) =
i1cmp_xc1emit(icmp, env0)
//
in//let
//
nindstrnfpr
(filr, nind, "// return ");
i1valcc1(filr, ival);endlnfpr(filr)
//
end(*let*)//end-of-[f1_i1cmpret(...)]
//
in//let
//
(
nindfpr(filr, nind);
strnfpr(
filr, "// I1Dimplmnt0(");
lctnfpr(
filr,loc0);strnfpr(filr,")\n"));
//
if // if
dimpl_tempq(dimp)
then // template
(
nindfpr(filr, nind);
strnfpr(filr, "// I1Dimplmnt0(");
dimplfpr
(filr,dimp);strnfpr(filr,"):timp\n"))
else // nontmplt
(
//
(
nindfpr(filr, nind);
strnfpr(filr, "// implement\n");
nindfpr(filr, nind);
i0typcc0(filr, ityp);endlnfpr(filr));
//
(
nindfpr(filr, nind);
dicstcc1(filr, dimp);endlnfpr(filr);
fjas1cc1(filr, nind, fjas);endlnfpr(filr));
//
(
nindfpr(filr, nind);
strnfpr(filr, "{ // impl\n");
(
envxcc1_incnind(env0,2(*++*))
;fjarglst_xc1emit(fjas, env0);f1_i1cmpret(icmp, env0)
;envxcc1_decnind(env0,2(*--*)));
//
nindstrnfpr(filr, nind, "} // endfun(impl)");endlnfpr(filr))
//
) (* end-of-( if(dimpl_tempq(dimp)) ) *)
//
end(*let*)//end-of-[f0_implmnt0(dcl0,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
f0_otherwise
(
dcl0: i1dcl,
env0: !envxcc1): void =
let
//
val loc0 =
dcl0.lctn((*void*))
//
val filr =
envxcc1_filr$get(env0)
val nind =
envxcc1_nind$get(env0)
//
in//let
//
nindfpr(filr, nind);
strnfpr(filr, "// ");lctnfpr(filr, loc0);endlnfpr(filr);
nindfpr(filr, nind);
strnfpr(filr, "// ");i1dcl_fprint(dcl0, filr);endlnfpr(filr)
//
end(*let*)//end-of-[f0_otherwise(dcl0,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
}(*where*)//end-of-[i1dcl_xc1emit(dcl0,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
xcifn_xc1emit
(ifn0, env0) =
let
//
val (  ) =
(
case+ ifn0 of
|XCIFNtimp
(   iins   ) =>
(
  t1imp_xc1emit(iins, env0))
|XCIFNdclenv
(   dcl1   ) =>
(
  i1dcl_xc1emit(dcl1, env0))
|XCIFNfundclst
(   dcl1   ) =>
(
  i1dcl_xc1emit(dcl1, env0))
|XCIFNimplmnt0
(   dcl1   ) =>
(
  i1dcl_xc1emit(dcl1, env0)))//case+
//
val ifns = envxcc1_xcifn$pop(env0)
val (  ) = xcifnlst_xc1emit(ifns, env0)
//
end where
{
//
val () =
prerrsln("xcifn_xc1emit: ifn0 = ", ifn0)
//
}(*where*)//end-of-[xcifn_xc1emit(ifn0,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
t1imp_xc1emit
(iins, env0) =
let
//
val-
I1INStimp
(i0f0
,timp, tmps) = iins
//
in//let
//
case+
timp.node() of
|T1IMPall1
(dcst
,tjas, dopt) =>
let
//
val loc0 =
i0exp_lctn$get(i0f0)
//
val filr =
envxcc1_filr$get(env0)
val nind =
envxcc1_nind$get(env0)
#impltmp
g_print$out<>() = filr
//
in//let
//
nindfpr(filr, nind);
prints("// TIMPall1(", loc0, ")\n");
nindfpr(filr, nind);
prints("\
// T1IMPall1(",dcst,"<",tjas,">",")");endlnfpr(filr)
//
end(*let*)//end-of-[T1IMPall1(dcst,...)]
//
|T1IMPallx
(dcst
,tjas, dopt) =>
let
//
(*
val loc0 =
i0exp_lctn$get(i0f0)
val filr =
envxcc1_filr$get(env0)
val nind =
envxcc1_nind$get(env0)
#impltmp
g_print$out<>() = filr
val (  ) =
(
nindfpr(filr, nind);
prints("// TIMPallx(", loc0, ")\n");
nindfpr(filr, nind);
prints("\
// T1IMPallx(",dcst,"<",tjas,">",")");endlnfpr(filr))
*)
//
in//let
//
case+ dopt of
|optn_nil
( (*void*) ) => ((*void*))
|optn_cons
(   dcl1   ) =>
i1dcl_timp$xc1emit(dcl1, iins, env0)
//
end(*let*)//end-of-[T1IMPallx(dcst,...)]
//
end(*let*)//end-of-[t1imp_xc1emit(iins,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i1valdcl_xc1e0mt
  (idcl, env0) = let
//
(* ****** ****** *)
//
val dpat =
(
i1valdcl_dpat$get(idcl))
val tdxp =
(
i1valdcl_tdxp$get(idcl))
//
(* ****** ****** *)
//
val ipat =
(
case+ dpat of
|I1BNDcons(_,ipat,_) => ipat)
val itnm =
(
case+ dpat of
|I1BNDcons(itnm,_,_) => itnm)
//
(* ****** ****** *)
//
val ityp = i1tnm_ityp$get(itnm)
//
(* ****** ****** *)
//
val filr = envxcc1_filr$get(env0)
val nind = envxcc1_nind$get(env0)
//
(* ****** ****** *)
//
in//let
//
(
nindfpr(filr, nind);
i0typcc0(filr, ityp);endlnfpr(filr);
nindfpr(filr, nind);
i1tnmcc1(filr, itnm);smclnfpr(filr))
//
end(*let*)//end-of-[i1valdcl_xc1e0mt(dcl0,env0)]
//
(* ****** ****** *)
//
#implfun
i1valdcl_xc1e1mt
  (idcl, env0) = let
//
(* ****** ****** *)
//
val dpat =
i1valdcl_dpat$get(idcl)
val tdxp =
i1valdcl_tdxp$get(idcl)
//
(* ****** ****** *)
//
val ipat =
(
case+ dpat of
|I1BNDcons(_,ipat,_) => ipat)
val itnm =
(
case+ dpat of
|I1BNDcons(itnm,_,_) => itnm)
//
(* ****** ****** *)
//
val (  ) =
(
case+ tdxp of
//
|
TEQI1CMPnone
( (*void*) ) => ( (*void*) )
|
TEQI1CMPsome
(teq1, icmp) =>
let
//
val ityp =
i1tnm_ityp$get(itnm)
val ival =
i1cmp_ival$get(icmp)
//
val filr =
(
  envxcc1_filr$get(env0))
val nind =
(
  envxcc1_nind$get(env0))
//
val (  ) =
(
  f0_i1tnmcmp(itnm, icmp, env0))
//
(*
val (  ) =
(
nindstrnfpr
(filr
,nind, "XATS000_patck(");
i0pckcc1(filr, ival, ipat);
strnfpr(filr, ")");endlnfpr(filr))
*)
//
endlet(*TEQI1CMPsome*))(*case+(tdxp)*)
//
(* ****** ****** *)
//
end where//end-of-(i1valdcl_xc1e1mt(...)]
{
//
(* ****** ****** *)
//
val (  ) =
let
val filr =
(
  envxcc1_filr$get(env0))
val nind =
(
  envxcc1_nind$get(env0))
in//let
(
  nindstrnfpr(filr, nind, "// I1VALDCL\n"))
end//let//end-of-[val()]
//
fun
f0_i1tnmcmp
(
itnm: i1tnm,
icmp: i1cmp,
env0: !envxcc1): void =
let
//
val filr =
envxcc1_filr$get(env0)
val nind =
envxcc1_nind$get(env0)
//
val
ival =
(
  i1cmp_ival$get(icmp))
val
ilts =
(
  i1cmp_ilts$get(icmp))
//
val () =
i1letlst_xc1emit(ilts, env0)
//
val () =
let
nindfpr(filr, nind);i1tnmcc1(filr, itnm);
strnfpr(filr, " = ");i1valcc1(filr, ival);smclnfpr(filr)
end//let
//
end//let//end-of-[f0_i1tnmcmp(...)]
//
(* ****** ****** *)
//
}(*where*)//end-of-[i1valdcl_xc1e1mt(dcl0,env0)]
//
(* ****** ****** *)
//
#implfun
i1valdcl_xc1emit
  (idcl, env0) = let
//
(* ****** ****** *)
//
val dpat =
i1valdcl_dpat$get(idcl)
val tdxp =
i1valdcl_tdxp$get(idcl)
//
(* ****** ****** *)
//
val ipat =
(
case+ dpat of
|I1BNDcons(_,ipat,_) => ipat)
val itnm =
(
case+ dpat of
|I1BNDcons(itnm,_,_) => itnm)
//
(* ****** ****** *)
//
val (  ) =
(
case+ tdxp of
//
|
TEQI1CMPnone
( (*void*) ) => ( (*void*) )
|
TEQI1CMPsome
(teq1, icmp) =>
let
//
val ityp =
i1tnm_ityp$get(itnm)
val ival =
i1cmp_ival$get(icmp)
//
val filr =
(
  envxcc1_filr$get(env0))
val nind =
(
  envxcc1_nind$get(env0))
//
val (  ) =
(
nindfpr(filr, nind);
i0typcc0(filr, ityp);endlnfpr(filr);
nindfpr(filr, nind);
i1tnmcc1(filr, itnm);smclnfpr(filr))
//
// HX: for computing ival
val (  ) =
(
  f0_i1tnmcmp(itnm, icmp, env0))
//
(*
val () =
(
nindstrnfpr
(filr
,nind, "XATS000_patck(");
i0pckcc1(filr, ival, ipat);
strnfpr(filr, ")");endlnfpr(filr))
*)
//
endlet(*TEQI1CMPsome*))(*case+(tdxp)*)
//
(* ****** ****** *)
//
end where//end-of-(i1valdcl_xc1emit(...)]
{
//
(* ****** ****** *)
//
val (  ) =
let
val filr =
(
  envxcc1_filr$get(env0))
val nind =
(
  envxcc1_nind$get(env0))
in//let
(
  nindstrnfpr(filr, nind, "// I1VALDCL\n"))
end//let//end-of-[val()]
//
fun
f0_i1tnmcmp
(
itnm: i1tnm,
icmp: i1cmp,
env0: !envxcc1): void =
let
//
val filr =
envxcc1_filr$get(env0)
val nind =
envxcc1_nind$get(env0)
//
val
ival =
(
  i1cmp_ival$get(icmp))
val
ilts =
(
  i1cmp_ilts$get(icmp))
//
val () =
i1letlst_xc1emit(ilts, env0)
//
val () =
let
nindfpr(filr, nind);i1tnmcc1(filr, itnm);
strnfpr(filr, " = ");i1valcc1(filr, ival);smclnfpr(filr)
end//let
//
end//let//end-of-[f0_i1tnmcmp(...)]
//
(* ****** ****** *)
//
}(*where*)//end-of-[i1valdcl_xc1emit(dcl0,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
(*
#implfun
i1fundcl_xc1emit
  (ifun, env0) =
(
i1fundcl_xcaemit(ifun, env0))
*)
//
#implfun
i1tfndcl_xc1emit
  (ifun, env0) =
(
i1tfndcl_xcaemit(ifun, env0))
//
(* ****** ****** *)
//
#implfun
i1fundcl_xc1emit
  (ifun, env0) = let
//
(* ****** ****** *)
//
val dvar =
i1fundcl_dpid$get(ifun)
val fjas =
i1fundcl_farg$get(ifun)
val tdxp =
i1fundcl_tdxp$get(ifun)
//
(* ****** ****** *)
//
val (  ) =
let
val filr = env0.filr()
val nind = env0.nind()
in//let
//
case+ tdxp of
|
TEQI1CMPnone
( (*void*) ) =>
(
nindfpr(filr, nind);
strnfpr(filr, "// function\n"))
|
TEQI1CMPsome
(teq1, icmp) =>
let
val
ityp = icmp.ityp()
in//let
(
nindfpr(filr, nind);
strnfpr(filr, "// function\n");
nindfpr(filr, nind);
i0typcc0(filr, ityp);endlnfpr(filr))
end//let
//
end//let
//
(* ****** ****** *)
//
val (  ) =
let
val filr = env0.filr()
val nind = env0.nind()
in//let
(
nindfpr(filr, nind);
d2varfpr(filr, dvar);endlnfpr(filr);
fjas1cc1(filr, nind, fjas);endlnfpr(filr))
end//let
//
(* ****** ****** *)
//
val (  ) =
let
//
val filr = env0.filr()
val nind = env0.nind()
val (  ) =
(
nindfpr(filr, nind);
strnfpr(filr, "{ // fun\n");
nindfpr(filr, nind);
strnfpr(filr,
  "while(XATSBTF1) { // fun\n"))
//
end//let//end(val())
//
(* ****** ****** *)
//
val (  ) = // lam-enter
(
  envxcc1_pshlam0(env0) )
//
val (  ) =
(
case+ tdxp of
|
TEQI1CMPnone
( (*void*) ) => ((*void*))
|
TEQI1CMPsome
(teq1, icmp) =>
let
//
val ityp = icmp.ityp()
val ival = icmp.ival()
//
val (  ) =
(
  fjags_xc1emit(fjas, env0))
val (  ) =
(
  i1cmp_xc1emit(icmp, env0))
//
(* ****** ****** *)
//
val (  ) =
let
val filr = env0.filr()
val nind = env0.nind()
in//let
(
nindfpr(filr, nind);
strnfpr(filr, "// return ");
i1valcc1(filr, ival);endlnfpr(filr))
end//let
//
(* ****** ****** *)
end//let
(* ****** ****** *)
) (*case+*) // end-of-(teqi1exp)
//
val ifns =
(
  envxcc1_xcifn$pop(env0))
//
val (  ) = envxcc1_poplam0(env0)//leave
//
(* ****** ****** *)
//
val (  ) =
let
//
val filr = env0.filr()
val nind = env0.nind()
//
in//let
//
nindstrnfpr
(filr, nind, "} // endfun(while)\n");
nindstrnfpr(filr, nind, "} // endfun(");
d2varfpr(filr, dvar);strnfpr(filr, ")\n")
//
end//let
//
(* ****** ****** *)
(* ****** ****** *)
//
val (  ) =
let
val (  ) =
xcifnlst_beg$xc1emit(env0)
in//let
(
xcifnlst_end$xc1emit(env0))
end where
{
val (  ) =
xcifnlst_xc1emit(ifns, env0)//HX:innerfuns
}(*where*)//end(xcifnlst_xc1emit(ifns, env0))
//
(* ****** ****** *)
(* ****** ****** *)
//
end where
{
//
val (  ) =
let
//
val filr =
(
  envxcc1_filr$get(env0))
val nind =
(
  envxcc1_nind$get(env0))
//
in//let
(
 nindstrnfpr(filr, nind, "// I1FUNDCL\n"))
end//let//end-of-[val()]
//
}(*where*)//end-of-[i1fundcl_xc1emit(ifun,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i1dclenv_xc1emit
(
dcl0, i0ws, env0) =
let
(*
//
val () =
prerrsln("\
i1dcl_xc1emit: dcl0 = ", dcl0))
//
*)
in//let
//
case+
dcl0.node() of
//
(* ****** ****** *)
//
|I1Dfundclst _ =>
(
  f0_fundclst(dcl0, i0ws, env0))
//
(* ****** ****** *)
//
|I1Dimplmnt0 _ =>
(
  f0_implmnt0(dcl0, i0ws, env0))
//
(* ****** ****** *)
|
_(*otherwise*) => i1dcl_xc1emit(dcl0, env0)
//
end where
{
//
(* ****** ****** *)
//
fun
f0_fundclst
(
dcl0: i1dcl,
i0ws: i0varlst,
env0: !envxcc1): void =
let
//
val filr =
  env0.filr((*void*))
val nind =
  env0.nind((*void*))
val loc0 =
  dcl0.lctn((*void*))
//
val-
I1Dfundclst
(lvl0
,tknd, tqas
,d2cs, i1fs) = dcl0.node()
//
val prfq =
(
  funtok_prfq( tknd ))
//
val (  ) =
let
//
#impltmp
g_print$out<>() = filr
//
in//let
//
if
prfq
then//then
(
nindfpr(filr, nind);
prints("\
// I1Dprfdclist(",loc0,")\n"))
else//else
(
case+ tqas of
|
list_nil() =>
(
nindfpr(filr, nind);
prints("\
// I1Dfundclist(",loc0,")\n");
nindfpr(filr, nind);
prints("\
// I1Dfundclist(",lvl0,")\n"))
|
list_cons _ =>
(
nindfpr(filr, nind);
prints("\
// I1Dtfndclist(",loc0,")\n");
nindfpr(filr, nind);
prints("\
// I1Dtfndclist(",lvl0,")\n")))
//
end//let
//
val (  ) =
if
prfq
then//then
(
  i1fundclist_xcaemit(i1fs, env0))
else//else
(
i1fundclist_i0ws$xc1emit(i1fs, i0ws, env0))
//
end(*let*)//end-of-[f0_fundclst(dcl0,i0ws,env0)]
//
(* ****** ****** *)
//
fun
f0_implmnt0
(
dcl0: i1dcl,
i0ws: i0varlst,
env0: !envxcc0): void =
let
//
val filr =
envxcc1_filr$get(env0)
val nind =
envxcc1_nind$get(env0)
//
val-
I1Dimplmnt0
(lvl0
,tknd, stmp
,dimp, fjas
,icmp, i0vs) = dcl0.node()
//
val ityp = icmp.ityp((*0*))
//
fun
f1_i1cmpret
(
icmp: i1cmp,
env0: !envxcc1): void =
let
//
val filr =
envxcc1_filr$get(env0)
val nind =
envxcc1_nind$get(env0)
//
val ival = icmp.ival()
val (  ) =
i1cmp_xc1emit(icmp, env0)
//
in//let
//
nindstrnfpr
(filr, nind, "// return ");
i1valcc1(filr, ival);endlnfpr(filr)
//
end(*let*)//end-of-[f1_i1cmpret(...)]
//
in//let
//
(
nindfpr(filr, nind);
strnfpr(filr, "// implement\n");
nindfpr(filr, nind);
i0typcc0(filr, ityp);endlnfpr(filr));
//
(
nindfpr(filr, nind);
dicstcc1(filr, dimp);endlnfpr(filr);
fjas2cc1(filr, nind, fjas, i0ws);endlnfpr(filr));
//
(
nindfpr(filr, nind);
strnfpr(filr, "{ // impl\n");
(
envxcc1_incnind(env0,2(*++*))
;fjarglst_xc1emit(fjas, env0);f1_i1cmpret(icmp, env0)
;envxcc1_decnind(env0,2(*--*)));
//
nindstrnfpr(filr, nind, "} // endfun(impl)");endlnfpr(filr))
//
end(*let*)//end-of-[f0_implmnt0(dcl0,env0)]
//
(* ****** ****** *)
//
}(*where*)//end-of-[i1dclenv_xc1emit(dcl0,i0ws,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i1dcl_timp$xc1emit
(
dcl0, itmp, env0) =
let
//
(* ****** ****** *)
//
fun
f0_dclenv
(
dcl0: i1dcl,
env0: !envxcc0): void =
let
//
val-
I1Ddclenv
(dcl1, i0ws) = dcl0.node()
//
in//let
//
(
case+ i0ws of
|list_nil() =>
i1dcl_timp$xc1emit
(
dcl1, itmp(*I1INStimp*), env0)
|list_cons _ =>
i1dclenv_timp$xc1emit
(
dcl1, itmp(*I1INStimp*), i0ws, env0))
//
end(*let*)//end-of-[f0_dclenv(dcl0,env0)]
//
(* ****** ****** *)
//
fun
f0_tmpsub
(
dcl0: i1dcl,
env0: !envxcc0): void =
let
//
val-
I1Dtmpsub
(svts, dcl1) = dcl0.node()
//
in//let
//
(
i1dcl_timp$xc1emit(dcl1, itmp, env0))
//
end(*let*)//end-of-[f0_tmpsub(dcl0,env0)]
//
(* ****** ****** *)
//
fun
f0_implmnt0
(
dcl0: i1dcl,
env0: !envxcc0): void =
let
//
val filr =
envxcc1_filr$get(env0)
val nind =
envxcc1_nind$get(env0)
//
val-
I1Dimplmnt0
(lvl0
,tknd, stmp
,dimp, fjas
,icmp, i0vs) = dcl0.node()
//
val ityp = icmp.ityp((*0*))
//
fun
f1_i1cmpret
(
icmp: i1cmp,
env0: !envxcc1): void =
let
//
val filr =
envxcc1_filr$get(env0)
val nind =
envxcc1_nind$get(env0)
//
val ival = icmp.ival()
val (  ) =
i1cmp_xc1emit(icmp, env0)
//
in//let
//
nindstrnfpr
(filr, nind, "// return ");
i1valcc1(filr, ival);endlnfpr(filr)
//
end(*let*)//end-of-[f1_i1cmpret(...)]
//
in//let
//
(
nindfpr(filr, nind);
strnfpr(filr, "// implement\n");
nindfpr(filr, nind);
i0typcc0(filr, ityp);endlnfpr(filr));
//
(
nindfpr(filr, nind);
dicstcc1(filr, dimp);strnfpr(filr, "_");
i0tmpfpr(filr, i0f0);
t3mpsfpr(filr, tmps);strnfpr(filr, "\n");
fjas1cc1(filr, nind, fjas);endlnfpr(filr));
//
(
nindfpr(filr, nind);
strnfpr(filr, "{ // impl\n");
(
envxcc1_incnind(env0,2(*++*))
;fjarglst_xc1emit(fjas, env0);f1_i1cmpret(icmp, env0)
;envxcc1_decnind(env0,2(*--*)));
//
nindstrnfpr(filr, nind, "} // endfun(impl)");endlnfpr(filr))
//
end(*let*)//end-of-[f0_implmnt0(dcl0,env0)]
//
(* ****** ****** *)
//
in//let
//
case+
dcl0.node() of
//
(* ****** ****** *)
//
|I1Ddclenv _ => f0_dclenv(dcl0, env0)
//
|I1Dtmpsub _ => f0_tmpsub(dcl0, env0)
//
(* ****** ****** *)
//
|I1Dimplmnt0 _ => f0_implmnt0(dcl0, env0)
//
(* ****** ****** *)
//
|
_(*otherwise*) => i1dcl_xc1emit(dcl0, env0)
//
end where
{
//
(* ****** ****** *)
//
val-
I1INStimp
(i0f0, timp, tmps) = itmp
//
(* ****** ****** *)
//
val () =
prerrsln("i1dcl_timp$xc1emit: dcl0 = ", dcl0)
//
(* ****** ****** *)
//
}(*where*)//end(i1dcl_timp$xc1emit(dcl0,timp,env0))
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i1fundcl_i0ws$xc1emit
( ifun
, i0ws, env0) = let
//
(* ****** ****** *)
//
val dvar =
i1fundcl_dpid$get(ifun)
val fjas =
i1fundcl_farg$get(ifun)
val tdxp =
i1fundcl_tdxp$get(ifun)
//
(* ****** ****** *)
//
val (  ) =
let
val filr = env0.filr()
val nind = env0.nind()
in//let
//
case+ tdxp of
|
TEQI1CMPnone
( (*void*) ) =>
(
nindfpr(filr, nind);
strnfpr(filr, "// function\n"))
|
TEQI1CMPsome
(teq1, icmp) =>
let
val
ityp = icmp.ityp()
in//let
(
nindfpr(filr, nind);
strnfpr(filr, "// function\n");
nindfpr(filr, nind);
i0typcc0(filr, ityp);endlnfpr(filr))
end//let
//
end//let
//
(* ****** ****** *)
//
val (  ) =
let
val filr = env0.filr()
val nind = env0.nind()
in//let
//
(
nindfpr(filr, nind);
d2varfpr(filr, dvar);endlnfpr(filr);
fjas2cc1(
filr, nind, fjas, i0ws);endlnfpr(filr))
//
end//let
//
(* ****** ****** *)
//
val (  ) =
let
//
val filr = env0.filr()
val nind = env0.nind()
//
in//let
//
(
nindfpr(filr, nind);
strnfpr(filr, "{ // fun\n");
nindfpr(filr, nind);
strnfpr(filr, "while(XATSBTF1) { // fun\n"))
//
end//let//end(val())
//
(* ****** ****** *)
//
val (  ) = // lam-enter
(
  envxcc1_pshlam0(env0) )
//
val (  ) =
(
case+ tdxp of
|
TEQI1CMPnone
( (*void*) ) => ((*void*))
|
TEQI1CMPsome
(teq1, icmp) =>
let
//
val ityp = icmp.ityp()
val ival = icmp.ival()
//
val (  ) =
(
  fjags_xc1emit(fjas, env0))
val (  ) =
(
  i1cmp_xc1emit(icmp, env0))
//
(* ****** ****** *)
//
val (  ) =
let
val filr = env0.filr()
val nind = env0.nind()
in//let
(
nindfpr(filr, nind);
strnfpr(filr, "// return ");
i1valcc1(filr, ival);endlnfpr(filr))
end//let
//
(* ****** ****** *)
end//let
(* ****** ****** *)
) (*case+*) // end-of-(teqi1exp)
//
val ifns =
(
  envxcc1_xcifn$pop(env0))
//
val (  ) = envxcc1_poplam0(env0)//leave
//
(* ****** ****** *)
//
val (  ) =
let
val filr = env0.filr()
val nind = env0.nind()
in//let
//
nindstrnfpr
(filr, nind, "} // endfun(while)\n");
nindstrnfpr(filr, nind, "} // endfun(");
d2varfpr(filr, dvar);strnfpr(filr, ")\n")
//
end//let
//
(* ****** ****** *)
//
val (  ) =
let
val (  ) =
xcifnlst_beg$xc1emit(env0)
in//let
(
xcifnlst_end$xc1emit(env0))
end where
{
val (  ) =
xcifnlst_xc1emit(ifns, env0)//HX:innerfuns
}(*where*)//end(xcifnlst_xc1emit(ifns, env0))
//
(* ****** ****** *)
//
end where
{
//
val (  ) =
let
val filr =
(
  envxcc1_filr$get(env0))
val nind =
(
  envxcc1_nind$get(env0))
in//let
(
 nindstrnfpr(filr, nind, "// I1FUNDCL\n"))
end//let//end-of-[val()]
//
}(*where*)//end-of-[i1fundcl_i0ws$xc1emit(ifun,i0ws,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
(***********************************************************************)
(***********************************************************************)
(* end of [ATS3-XANADU/srcgen2/xats2xc/srcgen1/DATS/xc1emit_decl00.dats] *)
(***********************************************************************)
(***********************************************************************)
