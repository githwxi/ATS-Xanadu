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
Mon Mar  9 02:57:23 PM EDT 2026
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
#include
"./../../..\
/HATS/xatsopt_sats.hats"
#include
"./../../..\
/HATS/xatsopt_dpre.hats"
(* ****** ****** *)
(* ****** ****** *)
#include
"./../HATS/mytmplib00.hats"
(* ****** ****** *)
//
#staload
"./../../../SATS/staexp1.sats"
#staload
"./../../../SATS/dynexp1.sats"
//
#staload
"./../../../SATS/staexp2.sats"
#staload
"./../../../SATS/statyp2.sats"
#staload
"./../../../SATS/dynexp2.sats"
#staload
"./../../../SATS/dynexp3.sats"
//
(* ****** ****** *)
//
#staload "./../SATS/intrep0.sats"
//
(* ****** ****** *)
(* ****** ****** *)
//
#symload node with i0typ_node$get
#symload node with i0pat_node$get
#symload node with i0exp_node$get
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0typ_fprint
(ityp, out0) =
let
//
#impltmp
g_print$out
<(*0*)>((*0*)) = out0
//
in//let
//
case+
ityp.node() of
(* ****** ****** *)
//
|I0Tcst(s2c) =>
prints("I0Tcst(", s2c, ")")
|I0Tvar(s2v) =>
prints("I0Tvar(", s2v, ")")
//
(* ****** ****** *)
//
|I0Tlft
(   i0t1   ) =>
(
prints("I0Tlft(", i0t1, ")"))
//
(* ****** ****** *)
//
|I0Ttop0
(   i0t1   ) =>
prints("I0Ttop0(", i0t1, ")")
|I0Ttop1
(   i0t1   ) =>
prints("I0Ttop1(", i0t1, ")")
//
(* ****** ****** *)
//
|I0Tapps
(i0f0, i0ts) =>
prints
("I0Tapps(", i0f0, ";", i0ts, ")")
|I0Tlam1
(s2vs, i0t1) =>
prints
("I0Tlam1(", s2vs, ";", i0t1, ")")
//
(* ****** ****** *)
//
|I0Tf2cl
(   f2cl   ) =>
(
prints
("I0Tf2cl(", f2cl, ")"))
//
|I0Tfun1
(f2cl, npf1
,i0ts, tres) =>
let
(*
val s2t0 = i0t0.sort()
*)
in//let
//
prints
("I0Tfun1(", f2cl, ";");
prints(
  npf1, ";", i0ts, ";", tres, ")")
//
end//let//endof[I0Pfun1(f2cl,npf1,...)]
//
(* ****** ****** *)
//
|I0Texi0
(s2vs, i0t1) =>
prints
("I0Texi0(", s2vs, ";", i0t1, ")")
|I0Tuni0
(s2vs, i0t1) =>
prints
("I0Tuni0(", s2vs, ";", i0t1, ")")
//
(* ****** ****** *)
//
|I0Ttcon
(d2c1, i0ts) =>
prints
("I0Ttcon(", d2c1, ";", i0ts, ")")
|I0Ttrcd
(tknd
,npf1, lits) =>
(
prints("I0Ttrcd(",
  tknd, ";", npf1, ";", lits, ")"))
//
(* ****** ****** *)
//
|I0Ttext
(name, i0ts) =>
(
prints
("I0Ttext(", name, ";", i0ts, ")"))
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Tnone0() =>
(
  prints("I0Tnone0(", ")"))
|I0Tnone1
(   t2p1   ) =>
(
  prints( "I0Tnone1(", t2p1, ")" ))
//
|I0Ts2exp
(   s2e1   ) =>
(
  prints( "I0Ts2exp(", s2e1, ")" ))
//
(* ****** ****** *)
(* ****** ****** *)
//
end(*let*)//end-of-[i0typ_fprint(ityp,out0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0jag_fprint
(ijag, out0) =
let
#impltmp
g_print$out<>() = out0
in//in-of-let
  prints("I0JAG(", ijag.i0ts(), ")")
end (*let*) // end of [ i0jag_fprint(ijag,out0) ]
//
(* ****** ****** *)
//
#implfun
i0pat_fprint
(ipat, out0) =
let
//
#impltmp
g_print$out
<(*0*)>((*0*)) = out0
//
in//let
//
case+
ipat.node() of
(* ****** ****** *)
//
|I0Pany() =>
prints("I0Pany(",")")
|I0Pvar(d2v) =>
prints("I0Pvar(",d2v,")")
//
(* ****** ****** *)
//
|I0Pint(tok) =>
prints("I0Pint(",tok,")")
|I0Pbtf(sym) =>
prints("I0Pbtf(",sym,")")
|I0Pchr(tok) =>
prints("I0Pchr(",tok,")")
|I0Pstr(tok) =>
prints("I0Pstr(",tok,")")
//
(* ****** ****** *)
|I0Pcon(d2c) =>
prints("I0Pcon(",d2c,")")
(* ****** ****** *)
//
|I0Pbang
(   i0p1   ) =>
prints("I0Pbang(", i0p1, ")")
|I0Pflat
(   i0p1   ) =>
prints("I0Pflat(", i0p1, ")")
|I0Pfree
(   i0p1   ) =>
prints("I0Pfree(", i0p1, ")")
//
(* ****** ****** *)
//
|I0Ptapq
(i0p1, ijas) =>
(
prints("\
I0Ptapq(", i0p1, ";", ijas, ")"))
//
(* ****** ****** *)
//
|I0Pdap1
(   i0f0   ) =>
prints("I0Pdap1(", i0f0, ")")
|I0Pdapp
(i0f0
,npf1, i0ps) =>
(
print("I0Pdapp(");
prints(i0f0,";",npf1,";",i0ps,")"))
//
(* ****** ****** *)
//
|I0Pdprf
(   dpat   ) =>
(
prints("I0Pdprf(", dpat, ")"))
//
|I0Ptup0
(npf1, i0ps) =>
prints
("I0Ptup0(", npf1,";", i0ps,")")
//
|I0Ptup1
(tknd
,npf1, i0ps) =>
(
print("I0Ptup1(");
prints(tknd,";",npf1,";",i0ps,")"))
//
|I0Prcd2
(tknd
,npf1,lips) =>
(
print("I0Prcd2(");
prints(tknd,";",npf1,";",lips,")"))
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Pnone0() =>
(
  prints( "I0Pnone0(",")" ))
//
|I0Pnone1(d3p1) =>
let
val loc0 = d3p1.lctn() in//let
(
prints
("I0Pnone1(", loc0, ";", d3p1, ")")) end
//
(* ****** ****** *)
(* ****** ****** *)
//
end(*let*)//end-of-[i0pat_fprint(ipat,out0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0cal_fprint
(ical, out0) =
let
//
#impltmp
g_print$out
<(*0*)>((*0*)) = out0
//
in//let
//
case+ ical of
//
|I0CALnil() =>
(
prints("I0CALnil(", ")"))
//
|I0CALlam() =>
(
prints("I0CALlam(", ")"))
|I0CALfix(d2v1) =>
(
prints
("I0CALfix(", d2v1, ")"))
//
|I0CALimp(dimp) =>
(
prints
("I0CALimp(", dimp, ")"))
//
|I0CALfun(d2v1, d2vs) =>
(
prints
("I0CALfun(", d2v1, ";", d2vs, ")"))
//
end(*let*)//end-of-[i0cal_fprint(ical,out0)]
//
(* ****** ****** *)
//
#implfun
i0var_fprint
(ivar, out0) =
let
//
#impltmp
g_print$out
<(*0*)>((*0*)) = out0
//
val dvar = ivar.dvar()
val lvl0 = ivar.lvl0()
val bvk0 = ivar.bvk0()
val ityp = ivar.ityp()
//
in//let
(
print("I0VAR(");
prints(
dvar,";",lvl0,";",bvk0,";","...",")"))
end(*let*)//end-of-[i0var_fprint(ivar,out0)]
//
(* ****** ****** *)
//
#implfun
i0exp_fprint
(iexp, out0) =
let
//
#impltmp
g_print$out
<(*0*)>((*0*)) = out0
//
(*
val () =
prints("\
i0exp_fprint: \
loc0 = ", iexp.lctn())
*)
//
in//let
//
case+
iexp.node() of
//
(* ****** ****** *)
//
|I0Eint(int) =>
(
prints("I0Eint(", int, ")"))
|I0Ebtf(btf) =>
(
prints("I0Ebtf(", btf, ")"))
|I0Echr(chr) =>
(
prints("I0Echr(", chr, ")"))
|I0Eflt(flt) =>
(
prints("I0Eflt(", flt, ")"))
|I0Estr(str) =>
(
prints("I0Estr(", str, ")"))
//
(* ****** ****** *)
//
|I0Ei00(i00) =>
(
prints("I0Ei00(", i00, ")"))
|I0Eb00(b00) =>
(
prints("I0Eb00(", b00, ")"))
|I0Ec00(c00) =>
(
prints("I0Ec00(", c00, ")"))
|I0Ef00(f00) =>
(
prints("I0Ef00(", f00, ")"))
|I0Es00(s00) =>
(
prints("I0Es00(", s00, ")"))
//
(* ****** ****** *)
//
|I0Etop
(   sym   ) =>
(
prints("I0Etop(", sym, ")"))
//
(* ****** ****** *)
//
|I0Evar
(   i0v1   ) =>
(
prints("I0Evar(", i0v1, ")"))
//
(* ****** ****** *)
//
|I0Econ
(   d2c1   ) =>
(
prints("I0Econ(", d2c1, ")"))
//
|I0Ecst
(   d2c1   ) =>
(
prints("I0Ecst(", d2c1, ")"))
//
(* ****** ****** *)
//
|I0Etimp
(i0e1
,timp, tmps) =>
(
prints("\
I0Etimp(", i0e1, ";", timp, ")"))
//
(* ****** ****** *)
//
|I0Esapp
(i0f0, s2es) =>
(
prints("\
I0Esapp(", i0f0, ";", s2es, ")"))
//
|I0Esapq
(i0f0, i0ts) =>
(
prints("\
I0Esapq(", i0f0, ";", i0ts, ")"))
//
(* ****** ****** *)
//
|I0Etapp
(i0f0, s2es) =>
(
prints(
"I0Etapp(", i0f0, ";", s2es, ")"))
//
|I0Etapq
(i0f0, ijgs) =>
(
prints(
"I0Etapq(", i0f0, ";", ijgs, ")"))
//
(* ****** ****** *)
//
|I0Edap0
(   i0f0   ) =>
prints("I0Edap0(", ")")
//
|I0Edapp
(i0f0
,npf1, i0es) =>
(
print("I0Edapp(");
prints
(i0f0, ";", npf1, ";", i0es, ")"))
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Epcon
(tknd
,lab0, i0e1) =>
(
print("I0Epcon(");
prints
(tknd, ";", lab0, ";", i0e1, ")"))
//
|I0Epflt
(tknd
,lab0, i0e1) =>
(
print("I0Epflt(");
prints
(tknd, ";", lab0, ";", i0e1, ")"))
//
|I0Eproj
(tknd
,lab0, i0e1) =>
(
print("I0Eproj(");
prints
(tknd, ";", lab0, ";", i0e1, ")"))
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Elet0
(dcls, i0e1) =>
(
prints
("I0Elet0(", dcls, ";", i0e1, ")"))
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Eift0
(test
,ithn, iels) =>
(
print("I0Eift0(");
prints(
  test, ";", ithn, ";", iels, ")"))
//
|I0Ecas0
(tknd
,i0e1, icls) =>
(
print("I0Ecas0(");
prints(
  tknd, ";", i0e1, ";", icls, ")"))
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Eseqn
(i0es, i0e1) =>
(
prints
("I0Eseqn(", i0es, ";", i0e1, ")"))
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Edprf
(   dexp   ) =>
(
  prints("I0Edprf(", dexp, ")"))
//
|I0Etup0
(npf1, i0es) =>
(
prints
("I0Etup0(", npf1, ";", i0es, ")"))
//
|I0Etup1
(tknd
,npf1, i0es) =>
(
print("I0Etup1(");
prints(
  tknd, ";", npf1, ";", i0es, ")"))
//
|I0Ercd2
(tknd
,npf1, lies) =>
(
print("I0Ercd2(");
prints(
  tknd, ";", npf1, ";", lies, ")"))
//
(* ****** ****** *)
(* ****** ****** *)
//
(*
HX-2026-04-19:
FV(i0e1) = i0vs!
Sun Apr 19 02:45:21 AM EDT 2026
*)
|I0Ecenv
(i0e1, i0ws) =>
(
prints
("I0Ecenv(", i0e1,";", i0ws,")"))
//
|I0Elam0
(lvl0
,tknd
,fias
,body, denv) =>
(
print("I0Elam0(");
prints(lvl0,";", tknd,";");
prints(fias,";", body,";", denv,")"))
//
|I0Efix0
(lvl0
,tknd
,fid0, fias
,body, denv) =>
(
print("I0Efix0(");
prints(
lvl0,";", tknd,";");
prints(
fid0,";", fias,";", body,";", denv,")"))
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Eaddr
( i0e1 ) =>
(
prints("I0Eaddr(", i0e1, ")") )//I0Eaddr
//
|I0Eflat
( i0e1 ) =>
(
prints("I0Eflat(", i0e1, ")") )//I0Eflat
//
|I0Eeval
( i0e1 ) =>
(
prints("I0Eeval(", i0e1, ")") )//I0Eeval
//
|I0Efold
( i0e1 ) =>
(
prints("I0Efold(", i0e1, ")") )//I0Efold
//
|I0Efree
( i0e1 ) =>
(
prints("I0Efree(", i0e1, ")") )//I0Efree
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Edp2tr
(   i0e1    ) =>
(
prints("I0Edp2tr(", i0e1, ")"))//de-p2tr
//
|I0Edl0az
(   i0e1    ) =>
(
prints("I0Edl0az(", i0e1, ")"))//de-l0az
|I0Edl1az
(   i0e1    ) =>
(
prints("I0Edl1az(", i0e1, ")"))//de-l1az
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Ewhere
(i0e1, dcls) =>
(
prints("I0Ewhere(", i0e1,";", dcls,")"))
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Eassgn
(i0el, i0er) =>
(
prints("I0Eassgn(", i0el,";", i0er,")"))
//
|I0Eraise
(tknd, iexn) =>
(
prints("I0Eraise(", tknd,";", iexn,")"))
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Eannot
(i0e1
,s1e2, s2e2) =>
(
  print("I0Eannot(")
; prints( i0e1, ";",s1e2, ";",s2e2,")"))
//
(* ****** ****** *)
//
|I0Elabck
(i0e1, lab2) =>
let
val
i0t1 = i0e1.ityp() in
(
print("I0Elabck(");
prints(i0e1, "(",i0t1,");", lab2,")"))
end(*let*)//end-of-[I0Elabck(i0e1, lab2)]
//
|I0Et2pck
(i0e1, t2p2) =>
let
val
i0t1 = i0e1.ityp() in
(
print("I0Et2pck(");
prints(i0e1, "(",i0t1,");", t2p2,")"))
end(*let*)//end-of-[I0Et2pck(i0e1, t2p2)]
|I0Et2ped
(i0e1, t2p2) =>
let
val
i0t1 = i0e1.ityp() in
(
print("I0Et2ped(");
prints(i0e1, "(",i0t1,");", t2p2,")"))
end(*let*)//end-of-[I0Et2ped(i0e1, t2p2)]
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Erturn
(ical, i0e1) =>
(
prints("I0Erturn(",ical,";",i0e1,")"))
//
(* ****** ****** *)
(* ****** ****** *)
//
|
I0Enone0() =>
(
let
val
loc0 = iexp.lctn() in//let
(
prints( "I0Enone0(", loc0, ")" )) end)
//
|I0Enone1
(   d3e1   ) =>
(
let
val
loc0 = iexp.lctn() in//let
(
prints
("I0Enone1(", loc0, ";", d3e1, ")")) end)
//
|I0Enone2
(   i0e1   ) =>
(
let
val
loc0 = iexp.lctn() in//let
(
prints
("I0Enone2(", loc0, ";", i0e1, ")")) end)
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Eextnam
(tknd, gnam) =>
(
prints("I0Eextnam(", tknd, ";", gnam, ")"))
//
(* ****** ****** *)
//
|I0Esynext
(tknd, gexp) =>
(
prints("I0Esynext(", tknd, ";", gexp, ")"))
//
(* ****** ****** *)
(* ****** ****** *)
//
end(*let*)//end-of-[i0exp_fprint(iexp,out0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
fiarg_fprint
(farg, out0) =
let
#impltmp
g_print$out<>() = out0
in//let
//
case+
farg.node() of
|FIARGsapp
(s2vs, s2ps) =>
(
prints("\
FIARGsapp(",s2vs,";",s2ps,")"))
|FIARGmets
(   s2es   ) =>
(
prints("FIARGmets(", s2es, ")"))
//
|FIARGdapp
(npf1, i0ps) =>
(
prints("\
FIARGdapp(", npf1, ";", i0ps, ")"))
//
end(*let*)//end-of-[fiarg_fprint(farg,out0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0gua_fprint
(dgua, out0) =
let
#impltmp
g_print$out<>() = out0
in//let
//
case+
dgua.node() of
|
I0GUAexp(i0e1) =>
(
  prints("I0GUAexp(",i0e1,")"))
|
I0GUAmat(i0e1,i0p2) =>
(
  prints("I0GUAmat(",i0e1,";",i0p2,")"))
//
end(*let*)//end-of-[i0gua_fprint(dgua,out0)]
//
(* ****** ****** *)
//
#implfun
i0gpt_fprint
(igpt, out0) =
let
#impltmp
g_print$out<>() = out0
in//let
//
case+
igpt.node() of
|
I0GPTpat(i0p1) =>
(
  prints("I0GPTpat(",i0p1,")"))
|
I0GPTgua(i0p1,i0gs) =>
(
  prints("I0GPTgua(",i0p1,";",i0gs,")"))
//
end(*let*)//end-of-[i0gpt_fprint(igpt,out0)]
//
#implfun
i0cls_fprint
(icls, out0) =
let
#impltmp
g_print$out<>() = out0
in//let
//
case+
icls.node() of
|
I0CLSgpt(igpt) =>
(
  prints("I0CLSgpt(",igpt,")"))
|
I0CLScls(i0g1,i0e2) =>
(
  prints("I0CLScls(",i0g1,";",i0e2,")"))
//
end(*let*)//end-of-[i0cls_fprint(igua,out0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
t0imp_fprint
(timp, out0) =
let
#implfun
g_print$out<>() = out0
in//let
case+
timp.node() of
//
(*
|T0IMPone1
(  dcl1  ) =>
prints("T0IMPone1(", dcl1 ,")")
*)
//
|T0IMPall1
(d2c1
,t2js, i0ds) =>
prints
("T0IMPall1(",d2c1,";",t2js,";",i0ds,")")
//
|T0IMPallx
(d2c1
,t2js, i0ds) =>
prints
("T0IMPallx(",d2c1,";",t2js,";",i0ds,")")
//
end(*let*)//end-of-[t0imp_fprint(timp,out0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0dcl_fprint
(idcl, out0) =
let
//
#impltmp
g_print$out
<(*0*)>((*0*)) = out0
//
in//let
//
case+
idcl.node() of
(* ****** ****** *)
(* ****** ****** *)
//
|I0Dd2ecl(d2cl) =>
(
 prints("I0Dd2ecl(", d2cl, ")"))
//
|I0Dd3ecl(d3cl) =>
(
 prints("I0Dd3ecl(", d3cl, ")"))
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Dstatic
(tknd, dcl1) =>
prints("\
I0Dstatic(", tknd, ";", dcl1, ")")
//
|I0Dextern
(tknd, dcl1) =>
prints("\
I0Dextern(", tknd, ";", dcl1, ")")
//
(* ****** ****** *)
//
|I0Ddclenv
(idcl, i0ws) =>
prints("\
I0Ddclenv(", idcl, ";", i0ws, ")")
//
(* ****** ****** *)
//
|I0Dtmpsub
(svts, idcl) =>
prints("\
I0Dtmpsub(", svts, ";", idcl, ")")
//
(* ****** ****** *)
//
|I0Ddclst0
(   dcls   ) =>
(
  prints("I0Ddclst0(", dcls, ")"))
//
|I0Dlocal0
(head, body) =>
prints
("I0Dlocal0(", head, ";", body, ")")
//
(* ****** ****** *)
//
|I0Dinclude
(knd0
,tknd, gsrc
,fopt, dopt) =>
(
print("I0Dinclude(");
prints
(
knd0,";",
tknd,";",gsrc,";",fopt,";","...",")"))
//
(*
|I0Dstaload _ => (*HX: I0Dd3ecl(...)*)
*)
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Dsexpdef
(s2c1, sexp) =>
(
prints
("I0Dsexpdef(", s2c1, ";", sexp, ")"))
//
|I0Dabstype
(s2c1, atdf) =>
(
prints
("I0Dabstype(", s2c1, ";", atdf, ")"))
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Dvaldclst
(lvl0
,tknd, dcls) =>
(
print("I0Dvaldclst(");
prints(lvl0, ";", tknd, ";", dcls, ")"))
//
|I0Dvardclst
(lvl0
,tknd, dcls) =>
(
print("I0Dvardclst(");
prints(lvl0, ";", tknd, ";", dcls, ")"))
//
(* ****** ****** *)
//
|I0Dfundclst
(lvl0
,tknd, tqas
,d2cs, i0fs) =>
(
print("I0Dfundclst(");
prints(lvl0, ";", tknd, ";");
prints(tqas, ";", d2cs, ";", i0fs, ")"))
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Dimplmnt0
(lvl0
,tknd, stmp
,dimp, fias
,iexp, i0vs) =>
(
prints("I0Dimplmnt0(", lvl0, ";");
prints(tknd, ";", stmp, ";", dimp, ";");
prints(fias, ";", iexp, ";", i0vs, ")"))
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Ddynconst
(tknd
,tqas, dics) =>
(
prints("I0Ddynconst(");
prints(tknd, ";", tqas, ";", dics, ")"))
//
(* ****** ****** *)
(* ****** ****** *)
//
|I0Dnone0() =>
let
val
loc0 = idcl.lctn() in//let
prints("I0Dnone0(", loc0, ")") end//let
//
|I0Dnone1(d3cl) =>
(
let
val
loc0 = idcl.lctn() in//let
(
prints(
  "I0Dnone1(", loc0, ";", d3cl, ")")) end)
//
|I0Dnone2(dcl1) =>
(
let
val
loc0 = idcl.lctn() in//let
(
prints(
  "I0Dnone2(", loc0, ";", dcl1, ")")) end)
//
(* ****** ****** *)
(* ****** ****** *)
//
end(*let*)//end-of-[i0dcl_fprint(idcl,out0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
diarg_fprint
(darg, out0) =
let
//
#impltmp
g_print$out
<(*0*)>((*0*)) = out0
//
in//let
//
case+
darg.node() of
//
|DIARGdyn1
(   i0t1   ) =>
prints("DIARGdyn1(", i0t1, ")")
//
|DIARGdyn2
(npf1, i0ts) =>
prints("\
DIARGdyn2(", npf1, ";", i0ts, ")")
//
|DIARGsta0
(s2vs, s2ps) =>
prints("\
DIARGsta0(", s2vs, ";", s2ps, ")")
//
end(*let*)//end-of-[diarg_fprint(darg,out0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
dicstdcl_fprint
 (dcst, out0) = let
//
val dpid =
dicstdcl_dpid$get(dcst)
val darg =
dicstdcl_darg$get(dcst)
val sres =
dicstdcl_sres$get(dcst)
val dres =
dicstdcl_dres$get(dcst)
//
#impltmp
g_print$out<>() = (  out0  )
//
in//let
(
print("DICSTDCL(");
prints(
dpid,";", darg,";", sres,";", dres,")"))
end (*let*) // end-of-[dicstdcl_fprint(dcst,out0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0valdcl_fprint
  (ival, out0) = let
//
val ipat =
i0valdcl_ipat$get(ival)
val tdxp =
i0valdcl_tdxp$get(ival)
//
#impltmp g_print$out<>() = out0
//
in//let
(
prints("I0VALDCL(", ipat, ";", tdxp, ")"))
end(*let*)//end-of-[i0valdcl_fprint(ival,out0)]
//
(* ****** ****** *)
//
#implfun
i0vardcl_fprint
  (ivar, out0) = let
//
val dpid =
i0vardcl_dpid$get(ivar)
val dini =
i0vardcl_dini$get(ivar)
//
#impltmp g_print$out<>() = out0
//
in//let
(
prints("I0VARDCL(", dpid, ";", dini, ")"))
end(*let*)//end-of-[i0vardcl_fprint(ivar,out0)]
//
(* ****** ****** *)
//
#implfun
i0fundcl_fprint
  (ifun, out0) = let
//
val dpid =
i0fundcl_dpid$get(ifun)
val farg =
i0fundcl_farg$get(ifun)
val tdxp =
i0fundcl_tdxp$get(ifun)
val i0vs =
i0fundcl_i0vs$get(ifun)
//
#impltmp g_print$out<>() = out0
//
in//let
(
print("I0FUNDCL(");
prints(dpid,";",farg,";",tdxp,";",i0vs,")"))
end(*let*)//end-of-[i0fundcl_fprint(ifun,out0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0varfst_fprint
(ivst, out0) =
(
strm_vt_print0(i0vs))
where
{
//
#impltmp
g_print$out<>() = out0
//
(*
HX-2026-04-03:
This works for srcgen1;
it does not work for srcgen2!
*)
#impltmp
strm_vt_print$len<>() = -1
#impltmp
strm_vt_print$beg<>
  ( (*0*) ) = strn_print("IVST(")
//
val i0vs =
(
  i0varfst_strmize(       ivst       ))
//
}(*where*)//end-of-(i0varfst_fprint(ivst,out0))
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0parsed_fprint
  (ipar, out0) = let
//
val
stadyn =
i0parsed_stadyn$get(ipar)
val
nerror =
i0parsed_nerror$get(ipar)
val
source =
i0parsed_source$get(ipar)
val
parsed =
i0parsed_parsed$get(ipar)
//
#impltmp g_print$out<>() = out0
//
in//let
(
print("I0PARSED(");
prints(
stadyn,";",nerror,";",source,";",parsed,")"))
end(*let*)//end-of-[i0parsed_fprint(ipar,out0)]
//
(* ****** ****** *)
(* ****** ****** *)
//
(***********************************************************************)
(***********************************************************************)
(* end of [ATS3/XANADU_srcgen2_xats2xc_srcgen1_DATS_intrep0_print0.dats] *)
(***********************************************************************)
(***********************************************************************)
