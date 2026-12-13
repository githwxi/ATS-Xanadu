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
//
#staload // S2E =
"./../../../SATS/staexp2.sats"
#staload // D2E =
"./../../../SATS/dynexp2.sats"
//
(* ****** ****** *)
(* ****** ****** *)
//
#staload "./../SATS/intrep0.sats"
#staload "./../SATS/xats2xc.sats"
//
(* ****** ****** *)
//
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
fun
tlamsfpr
(filr: FILR
,npos: nint
,ityp: i0typ): nint =
(
case+
ityp.node() of
|I0Tlam1
(s2vs, i0t1) =>
(
tlamsfpr
(filr, npos, i0t1))
where{
val npos =
sargscc0(filr, npos, s2vs) }
//
| _(*otherwise*) => (  npos  ))
//
(* ****** ****** *)
//
fun
tlamsbd0
(
ityp: i0typ): i0typ =
(
case+
ityp.node() of
|
I0Tlam1
(s2vs, i0t1) =>
tlamsbd0(i0t1) | _(*else*) => ityp)
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0dcl_xc0emit
(dcl0, env0) =
let
//
(*
//
val () =
prerrsln
("i0dcl_xc0emit: dcl0 = ", dcl0)
//
*)
//
in//let
//
case+
dcl0.node() of
//
(* ****** ****** *)
//
|I0Dextern
(tknd, dcl1) =>
(
  i0dcl_xc0emit(dcl1, env0))
//
|I0Dstatic
(tknd, dcl1) =>
(
  i0dcl_xc0emit(dcl1, env0))
//
(* ****** ****** *)
//
|I0Ddclst0
(   dcls   ) =>
let
val () =
  i0dclist_xc0emit(dcls, env0)
end(*let*)//end-of-[I0Ddclst0(...)]
//
|I0Dlocal0
(head, body) =>
let
val () =
  i0dclist_xc0emit(head, env0)
val () =
  i0dclist_xc0emit(body, env0)
end(*let*)//end-of-[I0Dlocal0(...)]
//
(* ****** ****** *)
//
|I0Ddclenv _ => f0_dclenv(dcl0, env0)
//
|I0Dtmpsub _ => f0_tmpsub(dcl0, env0)
//
(* ****** ****** *)
//
|I0Dsexpdef _ => f0_sexpdef(dcl0, env0)
|I0Dabstype _ => f0_abstype(dcl0, env0)
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Dvaldclst _ => f0_valdclst(dcl0, env0)
|I0Dvardclst _ => f0_vardclst(dcl0, env0)
//
|I0Dfundclst _ => f0_fundclst(dcl0, env0)
//
(* ****** ****** *)
//
|I0Dimplmnt0 _ => f0_implmnt0(dcl0, env0)
//
(* ****** ****** *)
//
(*
|I0Ddyncons _ => f0_dynconst(dcl0, env0)
*)
//
(* ****** ****** *)
//
|
_(*otherwise*) => f0_otherwise(dcl0, env0)
//
(* ****** ****** *)
(* ****** ****** *)
//
end where//endof(i0dcl_xc0emit(dcl0,env0))
{
//
(* ****** ****** *)
//
fun
f0_dclenv
(
dcl0: i0dcl,
env0: !envxcc0): void =
let
//
val-
I0Ddclenv
(dcl1, i0ws) = dcl0.node()
//
in//let
//
(
case+ i0ws of
|list_nil() =>
i0dcl_xc0emit(dcl1, env0)
|list_cons _ =>
i0dclenv_xc0emit(dcl1, i0ws, env0))
//
end(*let*)//end-of-[f0_dclenv(dcl0,env0)]
//
(* ****** ****** *)
//
fun
f0_tmpsub
(
dcl0: i0dcl,
env0: !envxcc0): void =
let
val-
I0Dtmpsub
(svts, dcl1) = dcl0.node()
in
//
(
  i0dcl_xc0emit(dcl1, env0))
(*
(
i0dclsub_xc0emit(dcl1, svts, env0))
*)
//
end(*let*)//end-of-[f0_tmpsub(dcl0,env0)]
//
(* ****** ****** *)
//
fun
f0_sexpdef
(
dcl0: i0dcl,
env0: !envxcc0): void =
let
//
val filr =
envxcc0_filr$get(env0)
val nind =
envxcc0_nind$get(env0)
//
val-
I0Dsexpdef
(scst, ityp) = dcl0.node()
//
in//let
//
nindfpr(filr, nind);
strnfpr(filr, "// I0Dsexpdef\n");
(*
nindstrnfpr(filr, nind, "// ");
i0dcl_fprint(dcl0, filr); fprintln(filr)
*)
nindfpr(filr, nind);
strnfpr(
filr, "#define ");s2cstfpr(filr, scst);
//
(
case+
ityp.node() of
|
I0Tlam1 _ =>
( (*void*) ) where
{
val (  ) =
strnfpr(filr, "(")
val npos =
(
  tlamsfpr(filr,0(*n*),ityp))
val (  ) = strnfpr(filr, ")") }
| _
(*otherwise*) => (    (*void*)    ) );
//
let
val ityp =
tlamsbd0(ityp) in
strnfpr(filr, " ");
i0typcc0(filr, ityp);endlnfpr(filr) end
//
end(*let*)//end-of-[f0_sexpdef(dcl0,env0)]
//
(* ****** ****** *)
//
fun
f0_abstype
(
dcl0: i0dcl,
env0: !envxcc0): void =
let
//
val filr =
envxcc0_filr$get(env0)
val nind =
envxcc0_nind$get(env0)
//
in//let
//
nindfpr(filr, nind);
strnfpr(filr, "// I0Dabstype\n");
nindstrnfpr(filr, nind, "// ");
i0dcl_fprint(dcl0, filr);endlnfpr(filr)
//
end(*let*)//end-of-[f0_abstype(dcl0,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
f0_valdclst
( 
dcl0: i0dcl,
env0: !envxcc0): void =
let
//
val loc0 = dcl0.lctn()
val-
I0Dvaldclst
(lvl0
,tknd, i0vs) = dcl0.node()
//
in//let
i0valdclist_xc0emit(i0vs, env0)
end where
{
//
(*
val loc0 = dcl0.lctn()
val (  ) =
prerrsln
("f0_valdclst(xcc0): dcl0 = ", dcl0)
*)
//
}(*where*)//end-of-[f0_valdclst(dcl0,env0)]
//
(* ****** ****** *)
//
fun
f0_vardclst
( 
dcl0: i0dcl,
env0: !envxcc0): void =
let
//
val loc0 = dcl0.lctn()
val-
I0Dvardclst
(lvl0
,tknd, i0vs) = dcl0.node()
//
in//let
i0vardclist_xc0emit(i0vs, env0)
end where
{
//
(*
val loc0 = dcl0.lctn()
val (  ) =
prerrsln
("f0_vardclst(xcc0): dcl0 = ", dcl0)
*)
//
}(*where*)//end-of-[f0_vardclst(dcl0,env0)]
//
(* ****** ****** *)
//
fun
f0_fundclst
( 
dcl0: i0dcl,
env0: !envxcc0): void =
let
//
val loc0 = dcl0.lctn()
val-
I0Dfundclst
(tknd
,lvl0, tqas
,d2cs, i0fs) = dcl0.node()
//
in//let
i0fundclist_xc0emit(i0fs, env0)
end where
{
//
(*
val loc0 = dcl0.lctn()
val (  ) =
prerrsln
("f0_fundclst(xcc0): dcl0 = ", dcl0)
*)
//
}(*where*)//end-of-[f0_fundclst(dcl0,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
f0_implmnt0
(
dcl0: i0dcl,
env0: !envxcc0): void =
(
i0exp_xc0emit(iexp, env0))
where
{
//
val loc0 =
  dcl0.lctn((*void*))
//
val filr =
envxcc0_filr$get(env0)
val nind =
envxcc0_nind$get(env0)
//
val-
I0Dimplmnt0
( lvl0
, tknd, stmp
, dimp, fias
, iexp, i0vs) = dcl0.node()
//
(*
val (  ) =
prerrsln
("f0_implmnt0(xcc0): dcl0 = ", dcl0)
val (  ) =
prerrsln
("f0_implmnt0(xcc0): i0vs = ", i0vs)
*)
//
fun
tresfpr
(filr: FILR
,iexp: i0exp): void =
let
val
tres =
i0exp_ityp$get(iexp)
in//let
nindfpr(filr, nind);
i0typcc0(filr, tres);endlnfpr(filr)
end(*let*)//end-of-[tresfpr(filr,iexp)]
//
val (  ) =
(
nindfpr(filr, nind);
strnfpr(filr, "// I0DCLIMP\n");
nindfpr(filr, nind);
strnfpr(filr, "// ");
loctn_fprint(loc0, filr);endlnfpr(filr))
//
val (  ) =
(
tresfpr(filr, iexp);
nindfpr(filr, nind);
dicstcc0(filr, dimp);endlnfpr(filr);
fias1cc0(filr, nind, fias);smclnfpr(filr))
//
}(*where*)//end-of-[f0_implmnt0(dcl0,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
f0_otherwise
(
dcl0: i0dcl,
env0: !envxcc0): void =
let
//
val loc0 =
dcl0.lctn((*void*))
//
val filr =
envxcc0_filr$get(env0)
val nind =
envxcc0_nind$get(env0)
//
in//let
//
(
nindfpr(filr, nind);
strnfpr(filr, "// ");
loctn_fprint(loc0, filr);endlnfpr(filr);
nindfpr(filr, nind);
strnfpr(filr, "// ");
i0dcl_fprint(dcl0, filr);endlnfpr(filr))
//
end(*let*)//end-of-[f0_otherwise(dcl0,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
}(*where*)//end-of-[i0dcl_xc0emit(dcl0,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
dicstdcl_xc0emit
  (dcst, env0) =
let
//
val filr =
envxcc0_filr$get(env0)
val nind =
envxcc0_nind$get(env0)
//
in//let
//
//
end where
{
//
val ityp = dcst.sres((*0*))
//
val () =
prerrsln("dicstdcl_xc0emit: dcst = ", dcst)
val () =
prerrsln("dicstdcl_xc0emit: ityp = ", ityp)
//
}(*where*)//end-of-(dicstdcl_xc0emit(dcst,...))
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
teqi0exp_xc0emit
  (tdxp, env0) =
(
case+ tdxp of
|TEQI0EXPnone
( (*void*) ) => ()
|TEQI0EXPsome
(teq1, i0e2) => () where
{ val
  i0e2 = i0exp_xc0emit(i0e2, env0) }
)(*case+*)//end-of-(teqi0exp_xc0emit(tdxp...))
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0valdcl_xc0emit
  (ival, env0) = let
//
(*
val loc0 =
i0valdcl_lctn$get(ival)
val ipat =
i0valdcl_ipat$get(ival)
*)
val tdxp =
i0valdcl_tdxp$get(ival)
//
val (  ) =
(
  teqi0exp_xc0emit(tdxp, env0))
end(*let*)//end(i0valdcl_xc0emit(ival,env0))
//
(* ****** ****** *)
//
#implfun
i0vardcl_xc0emit
  (ivar, env0) = let
//
(*
val loc0 =
i0vardcl_lctn$get(ivar)
val dpid =
i0vardcl_dpid$get(ivar)
*)
val dini =
i0vardcl_dini$get(ivar)
//
val (  ) =
(
  teqi0exp_xc0emit(dini, env0))
//
end(*let*)//end(i0vardcl_xc0emit(ivar,env0))
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0fundcl_xc0emit
  (ifun, env0) = let
//
val (  ) =
(
  fiarglst_xc0emit(fias, env0))
//
val (  ) =
(
  teqi0exp_xc0emit(tdxp, env0))
//
end where
{
//
val filr =
(
  envxcc0_filr$get(env0))//filr
val nind =
(
  envxcc0_nind$get(env0))//nind
//
val loc0 = i0fundcl_lctn$get(ifun)
val dpid = i0fundcl_dpid$get(ifun)
val ityp = i0fundcl_ityp$get(ifun)
val fias = i0fundcl_farg$get(ifun)
val tdxp = i0fundcl_tdxp$get(ifun)
//
fun
tresfpr
(filr: FILR
,tdxp: teqi0exp): void =
(
case+ tdxp of
|
TEQI0EXPnone
( (*void*) ) => ()
|
TEQI0EXPsome
(tkeq, iexp) =>
let
val
tres =
i0exp_ityp$get(iexp)
in//let
nindfpr(filr, nind);
i0typcc0(filr, tres);endlnfpr(filr)
end//let
)(*case+*)//end-of-[tresfpr(filr,tdxp)]
//
val (  ) =
(
//
nindstrnfpr
(filr, nind, "// ");
lctnfpr(filr, loc0);endlnfpr(filr);
nindstrnfpr
(filr, nind, "// I0FUNDCL\n");
nindstrnfpr(filr, nind, "static\n");
//
(*
nindfpr(filr, nind);
d2varcc0(
filr, dpid);strnfpr(filr, ": ");
i0typcc0(filr, ityp);endlnfpr(filr);
*)
//
tresfpr(filr, tdxp);
nindfpr(filr, nind);
d2varcc0(filr, dpid);endlnfpr(filr);
fias1cc0(filr, nind, fias);smclnfpr(filr))
//
}(*where*)//end(i0fundcl_xc0emit(ifun,env0))
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0dclenv_xc0emit
(
dcl0, i0ws, env0) =
let
(*
//
val () =
prerrsln("\
i0dcl_xc0emit: dcl0 = ", dcl0))
//
*)
in//let
//
case+
dcl0.node() of
//
(* ****** ****** *)
//
|I0Dfundclst _ =>
(
  f0_fundclst(dcl0, i0ws, env0))
//
|I0Dimplmnt0 _ =>
(
  f0_implmnt0(dcl0, i0ws, env0))
//
(* ****** ****** *)
|
_(*otherwise*) => i0dcl_xc0emit(dcl0, env0)
//
end where
{
//
(* ****** ****** *)
//
fun
f0_fundclst
(
dcl0: i0dcl,
i0ws: i0varlst,
env0: !envxcc0): void =
let
//
val loc0 =
  dcl0.lctn((*void*))
//
val filr =
envxcc0_filr$get(env0)
val nind =
envxcc0_nind$get(env0)
//
val-
I0Dfundclst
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
(
  nindfpr(filr, nind));
//
if
prfq
then//then
prints
("// I0Dprfdclist(",loc0,")\n")
else//else
(
case+ tqas of
|
list_nil() =>
prints
("// I0Dfundclist(",loc0,")\n")
|
list_cons _ =>
prints
("// I0Dtfndclist(",loc0,")\n"))
//
end//let
//
val (  ) =
if
prfq
then//then
(
(*
i0fundclist_xcaemit(i1fs, env0)*)
)
else//else
(
case+ tqas of
|list_nil() => // HX: functions
(
i0fundclist_i0ws$xc0emit(i1fs, i0ws, env0))
|list_cons _ => // HX: templates
(
i0tfndclist_i0ws$xc0emit(i1fs, i0ws, env0)))
//
end(*let*)//end-of-[f0_fundclst(dcl0,i0ws,env0)]
//
(* ****** ****** *)
//
fun
f0_implmnt0
(
dcl0: i0dcl,
i0ws: i0varlst,
env0: !envxcc0): void =
(
i0exp_xc0emit(iexp, env0))
where
{
//
val loc0 =
  dcl0.lctn((*void*))
//
val filr =
envxcc0_filr$get(env0)
val nind =
envxcc0_nind$get(env0)
//
val-
I0Dimplmnt0
( lvl0
, tknd, stmp
, dimp, fias
, iexp, i0vs) = dcl0.node()
//
fun
tresfpr
(filr: FILR
,iexp: i0exp): void =
let
val
tres =
i0exp_ityp$get(iexp)
in//let
nindfpr(filr, nind);
i0typcc0(filr, tres);endlnfpr(filr)
end(*let*)//end-of-[tresfpr(filr,iexp)]
//
val () =
(
tresfpr(filr, iexp);
nindfpr(filr, nind);
dicstcc0(filr, dimp);endlnfpr(filr);
fias2cc0(
  filr, nind, fias, i0ws);smclnfpr(filr))
//
}(*where*)//end-of-[f0_implmnt0(dcl0,i0ws,env0)]
//
(* ****** ****** *)
//
}(*where*)//end-of-[i0dclenv_xc0emit(dcl0,i0ws,env0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0dcl_timp$xc0emit
(
dcl0, itmp, env0) =
let
//
(* ****** ****** *)
//
fun
f0_dclenv
(
dcl0: i0dcl,
env0: !envxcc0): void =
let
//
val-
I0Ddclenv
(dcl1, i0ws) = dcl0.node()
//
in//let
//
(
case+ i0ws of
|list_nil() =>
i0dcl_timp$xc0emit
(
  dcl1, itmp(*I0Etimp*), env0)
|list_cons _ =>
i0dclenv_timp$xc0emit
(
  dcl1, itmp(*I0Etimp*), i0ws, env0))
//
end(*let*)//end-of-[f0_dclenv(dcl0,env0)]
//
(* ****** ****** *)
//
fun
f0_tmpsub
(
dcl0: i0dcl,
env0: !envxcc0): void =
let
//
val-
I0Dtmpsub
(svts, dcl1) = dcl0.node()
//
in//let
//
(
i0dcl_timp$xc0emit(dcl1, itmp, env0))
//
end(*let*)//end-of-[f0_tmpsub(dcl0,env0)]
//
(* ****** ****** *)
//
fun
f0_implmnt0
(
dcl0: i0dcl,
env0: !envxcc0): void =
(
i0exp_xc0emit(iexp, env0))
where
{
//
val loc0 =
  dcl0.lctn((*void*))
//
val filr =
(
  envxcc0_filr$get(env0))
val nind =
(
  envxcc0_nind$get(env0))
//
val-
I0Dimplmnt0
( lvl0
, tknd, stmp
, dimp, fias
, iexp, i0vs) = dcl0.node()
//
(*
val (  ) =
prerrsln("\
f0_implmnt0(xcc0): dcl0 = ", dcl0)
val (  ) =
prerrsln("\
f0_implmnt0(xcc0): i0vs = ", i0vs)
*)
//
fun
tresfpr
(filr: FILR
,iexp: i0exp): void =
let
val
tres =
i0exp_ityp$get(iexp)
in//let
nindfpr(filr, nind);
i0typcc0(filr, tres);endlnfpr(filr)
end(*let*)//end-of-[tresfpr(filr,iexp)]
//
val (  ) =
(
nindfpr(filr, nind);
strnfpr(filr, "// I0DCLIMP\n");
nindfpr(filr, nind);
strnfpr(filr, "// ");
loctn_fprint(loc0, filr);endlnfpr(filr))
//
val (  ) =
(
tresfpr(filr, iexp);
nindfpr(filr, nind);
dicstcc0(filr, dimp);strnfpr(filr, "_");
i0tmpfpr(filr, i0f0);t3mpsfpr(filr, tmps);endlnfpr(filr);
fias1cc0(filr, nind, fias);smclnfpr(filr))
//
}(*where*)//end-of-[f0_implmnt0(dcl0,env0)]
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
|I0Ddclenv _ => f0_dclenv(dcl0, env0)
//
|I0Dtmpsub _ => f0_tmpsub(dcl0, env0)
//
(* ****** ****** *)
//
|I0Dimplmnt0 _ => f0_implmnt0(dcl0, env0)
//
(* ****** ****** *)
//
|
_(*otherwise*) => i0dcl_xc0emit(dcl0, env0)
//
end where
{
//
(* ****** ****** *)
//
val-
I0Etimp
(i0f0
,timp, tmps) = itmp.node((*0*))
//
(* ****** ****** *)
//
val () =
prerrsln("i0dcl_timp$xc0emit: dcl0 = ", dcl0)
//
(* ****** ****** *)
//
}(*where*)//end(i0dcl_timp$xc0emit(dcl0,timp,env0))
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0fundcl_i0ws$xc0emit
(
ifun, i0ws, env0) = let
//
val (  ) =
(
  fiarglst_xc0emit(fias, env0))
//
val (  ) =
(
  teqi0exp_xc0emit(tdxp, env0))
//
end where
{
//
val filr =
(
  envxcc0_filr$get(env0))//filr
val nind =
(
  envxcc0_nind$get(env0))//nind
//
val loc0 = i0fundcl_lctn$get(ifun)
val dpid = i0fundcl_dpid$get(ifun)
val ityp = i0fundcl_ityp$get(ifun)
val fias = i0fundcl_farg$get(ifun)
val tdxp = i0fundcl_tdxp$get(ifun)
//
fun
tresfpr
(filr: FILR
,tdxp: teqi0exp): void =
(
case+ tdxp of
|
TEQI0EXPnone
( (*void*) ) => ()
|
TEQI0EXPsome
(tkeq, iexp) =>
let
val
tres =
i0exp_ityp$get(iexp)
in//let
nindfpr(filr, nind);
i0typcc0(filr, tres);endlnfpr(filr)
end//let
)(*case+*)//end-of-[tresfpr(filr,tdxp)]
//
val (  ) =
(
//
nindstrnfpr
(filr, nind, "// ");
lctnfpr(filr, loc0);endlnfpr(filr);
nindstrnfpr
(filr, nind, "// I0FUNDCL\n");
nindstrnfpr(filr, nind, "static\n");
//
(*
nindfpr(filr, nind);
d2varcc0(
filr, dpid);strnfpr(filr, ": ");
i0typcc0(filr, ityp);endlnfpr(filr);
*)
//
(
tresfpr(filr, tdxp);
nindfpr(filr, nind);
d2varcc0(filr, dpid);endlnfpr(filr);
fias2cc0(
  filr, nind, fias, i0ws);smclnfpr(filr)))
//
}(*where*)//end(i0fundcl_i0ws$xc0emit(dcl0,i0ws,env0))
//
(* ****** ****** *)
(* ****** ****** *)
//
(***********************************************************************)
(***********************************************************************)
(* end of [ATS3/XANADU_srcgen2_xats2xc_srcgen1_DATS_xc0emit_decl00.dats] *)
(***********************************************************************)
(***********************************************************************)
