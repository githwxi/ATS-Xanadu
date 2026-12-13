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
Sat Apr  4 08:20:20 PM EDT 2026
//
Authoremail: gmhwxiATgmailDOTcom
*)
//
(* ****** ****** *)
(* ****** ****** *)
#include
"./../../..\
/HATS/xatsopt_sats.hats"
(* ****** ****** *)
(* ****** ****** *)
#staload "./intrep0.sats"
(* ****** ****** *)
(* ****** ****** *)
//
#staload "./\
../../../SATS/xbasics.sats"
#staload "./\
../../../SATS/xstamp0.sats"
#staload "./\
../../../SATS/xsymbol.sats"
#staload "./\
../../../SATS/xlabel0.sats"
//
(* ****** ****** *)
//
#typedef stamp = stamp
#typedef sym_t = sym_t
#typedef label = label
#typedef loc_t = loc_t
#typedef loctn = loctn
#typedef fpath = fpath
//
(* ****** ****** *)
(* ****** ****** *)
//
#staload S2E = "./\
../../../SATS/staexp2.sats"
#staload T2P = "./\
../../../SATS/statyp2.sats"
#staload D2E = "./\
../../../SATS/dynexp2.sats"
//
(* ****** ****** *)
(* ****** ****** *)
//
#typedef sort2 = $S2E.sort2
#typedef s2cst = $S2E.s2cst
#typedef s2var = $S2E.s2var
//
(* ****** ****** *)
(* ****** ****** *)
//
datatype
i1lab(x0:type) =
|
I1LAB of (label,x0(*elt*))
//
(* ****** ****** *)
(* ****** ****** *)
//
(*
#abstype i1arg_tbox // p0tr
*)
#abstype i1env_tbox // p0tr
#abstype i1opr_tbox // p0tr
#abstype i1tnm_tbox // p0tr
//
(* ****** ****** *)
(* ****** ****** *)
#abstype i1val_tbox // p0tr
(* ****** ****** *)
(* ****** ****** *)
#abstype fjarg_tbox // p0tr
(* ****** ****** *)
#abstbox i1gua_tbox // p0tr
#abstbox i1gpt_tbox // p0tr
#abstbox i1cls_tbox // p0tr
(* ****** ****** *)
#abstype i1dcl_tbox // p0tr
(* ****** ****** *)
#abstbox t1imp_tbox // p0tr
(* ****** ****** *)
(* ****** ****** *)
//
#typedef i1env = i1env_tbox
#typedef i1opr = i1opr_tbox
#typedef i1tnm = i1tnm_tbox
//
#typedef i1val = i1val_tbox
#typedef fjarg = fjarg_tbox
//
#typedef i1cls = i1cls_tbox
#typedef i1gua = i1gua_tbox
#typedef i1gpt = i1gpt_tbox
//
#typedef i1dcl = i1dcl_tbox
//
#typedef t1imp = t1imp_tbox
//
(* ****** ****** *)
(* ****** ****** *)
//
#abstbox i1valdcl_tbox//p0tr
#abstbox i1vardcl_tbox//p0tr
#abstbox i1fundcl_tbox//p0tr
//
(* ****** ****** *)
(* ****** ****** *)
//
#abstbox i1parsed_tbox//p0tr
//
(* ****** ****** *)
(* ****** ****** *)
//
datatype
i1let =
|I1LETnew0 of
(   i1ins   )//no return
|I1LETnew1 of
(i1tnm, i1ins)//i1tnm:return
//
(* ****** ****** *)
//
and i1bnd =
I1BNDcons of (
  i1tnm, i0pat, d2sublst)
//
and i1cmp =
I1CMPcons of (
  i1letlst, i0typ, i1val)
//
(* ****** ****** *)
//
and i1ins =
//
(* ****** ****** *)
(*
|I1INSopr of
(i1opr(*opnm*)
,i1valist(*args*))//primopr
*)
(* ****** ****** *)
//
|I1INSdapp of
(i1val(*fun0*)
,i1valist(*args*))//funcall
//
(* ****** ****** *)
//
|I1INStimp of
(i0exp(*tapp*)
,t1imp(*tmpinst*)
,d3explst(*tmps*))//impltmp
//
(* ****** ****** *)
//
|I1INSpcon of
(label(*int/sym*)
,i1val(*conroot*))//conproj
|I1INSpflt of
(label(*int/sym*)
,i1val(*tuproot*))//tfltprj
|I1INSproj of
(label(*int/sym*)
,i1val(*tuproot*))//tptrprj
//
(* ****** ****** *)
//
|I1INSlet0 of
(i1dclist
,i1cmp(*scp-val*))//letinend
//
(* ****** ****** *)
//
|I1INSift0 of
(i1val(*test*)
,i1cmpopt(*then*)
,i1cmpopt(*else*))//ifthnels
//
(* ****** ****** *)
//
|I1INSassgn of
(i1val(*l-val*), i1val(*r-val*))
//
(* ****** ****** *)
//
|I1INSrturn of
(i0cal(*icalknd*), i1cmp(*rtnv*))
//
(* ****** ****** *)
//
(*
//end-of-[datatype(    i1ins    )]
*)
//
(* ****** ****** *)
(* ****** ****** *)
//
and
i1val_node =
//
(* ****** ****** *)
|I1V000 of ()
(* ****** ****** *)
//
|I1Vint of token
|I1Vbtf of sym_t
|I1Vchr of token
|I1Vflt of token
|I1Vstr of token
//
(* ****** ****** *)
//
|I1Vi00 of (sint)
|I1Vb00 of (bool)
|I1Vc00 of (char)
|I1Vf00 of (dflt)
|I1Vs00 of (strn)
//
(* ****** ****** *)
//
|I1Vtop of (sym_t)
//
(* ****** ****** *)
(*
|I1Varg of (i1arg)
*)
|I1Venv of (i1env)
(* ****** ****** *)
|I1Vtnm of (i1tnm)
(* ****** ****** *)
//
|I1Vcon of (d2con)
|I1Vcst of (d2cst)
(*
|I1Vvar of (d2var)
*)
//
(* ****** ****** *)
|I1Vfid of (d2var)
(* ****** ****** *)
//
|I1Vtimp of
(
i0exp(*tapp*),
t1imp(*impl*), d3explst)
//
(* ****** ****** *)
//
|I1Vaddr of (i1val(*addr*))
|I1Vaexp of (i0exp(*flat*))
//
(* ****** ****** *)
//
|I1Vfenv of (d2var, i1valist)
//
(* ****** ****** *)
//
|I1Vp0rj of (i1val, sint)
|I1Vp1cn of (i0pat, i1val, sint)
|I1Vp1rj of (token, i1val, sint)
|I1Vp2rj of (token, i1val, label)
//
(* ****** ****** *)
//
(*
HX-2024-05-15:
For flat/boxed left-values
*)
|I1Vlpft of (label, i1val)//flat
|I1Vlpbx of (label, i1val)//boxed
//
(*
HX-2024-07-18:
For data-consed left-values
*)
|I1Vlpcn of (label, i1val)//consd
//
(* ****** ****** *)
//
|I1Vextnam of
(
token(*$EXTNAM*), i1val, g1nam)
//
(* ****** ****** *)
//
|I1Vnone0(*0*)|I1Vnone1 of (i0exp)
//
(* ****** ****** *)
//
where
{
//
(* ****** ****** *)
#typedef l1i1v = i1lab(i1val)
(* ****** ****** *)
#typedef d2sub = (d2var,i1val)
(* ****** ****** *)
//
#typedef i1tnmlst = list(i1tnm)
#typedef i1valist = list(i1val)
#typedef i1valopt = optn(i1val)
#typedef l1i1vlst = list(l1i1v)
//
(* ****** ****** *)
//
#typedef d2sublst = list(d2sub)
//
#typedef i1bndlst = list(i1bnd)
//
#typedef i1cmplst = list(i1cmp)
#typedef i1cmpopt = optn(i1cmp)
//
#typedef i1letlst = list(i1let)
//
(* ****** ****** *)
#typedef i1dclopt = optn(i1dcl)
#typedef i1dclist = list(i1dcl)
(* ****** ****** *)
//
}(*where*)//end-of-(i1let/i1ins/i1val)
//
(* ****** ****** *)
(* ****** ****** *)
#typedef i1parsed = i1parsed_tbox
(* ****** ****** *)
(* ****** ****** *)
#typedef i1valdcl = i1valdcl_tbox
#typedef i1vardcl = i1vardcl_tbox
#typedef i1fundcl = i1fundcl_tbox
(* ****** ****** *)
(* ****** ****** *)
#typedef i1valdclist = list(i1valdcl)
#typedef i1vardclist = list(i1vardcl)
#typedef i1fundclist = list(i1fundcl)
(* ****** ****** *)
#typedef i1dclistopt = optn(i1dclist)
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1env_fprint
(ienv:i1env, out0:FILR): void
fun
i1opr_fprint
(iopr:i1opr, out0:FILR): void
fun
i1tnm_fprint
(itnm:i1tnm, out0:FILR): void
//
(* ****** ****** *)
//
fun
i1let_fprint
(ilet:i1let, out0:FILR): void
//
fun
i1bnd_fprint
(ibnd:i1bnd, out0:FILR): void
fun
i1cmp_fprint
(icmp:i1cmp, out0:FILR): void
//
fun
i1ins_fprint
(iins:i1ins, out0:FILR): void
//
fun
i1val_fprint
(ival:i1val, out0:FILR): void
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1env_make(num: sint): i1env
fun
i1opr_make(nam: sym_t): i1opr
fun
i1tnm_new1(ityp:i0typ): i1tnm
//
fun
i1env_enum$get:(i1env -> sint)
fun
i1opr_name$get:(i1opr -> sym_t)
fun
i1tnm_stmp$get:(i1tnm -> stamp)
//
(* ****** ****** *)
//
fun
i1tnm_ityp$get:(i1tnm -> i0typ)
fun
i1bnd_ityp$get:(i1bnd -> i0typ)
//
(* ****** ****** *)
//
fun
i1val_nil(loc0: loc_t): (i1val)
//
(* ****** ****** *)
//
fun
i1val_con(dcon: d2con): (i1val)
fun
i1val_cst(dcst: d2cst): (i1val)
//
(*
fun
i1val_var(dvar: d2var): (i1val)
*)
//
(* ****** ****** *)
//
fun
i1val_fid(dfix: d2var): (i1val)
//
(* ****** ****** *)
//
fun
i1cmp_retq(icmp: i1cmp): (bool)
//
(* ****** ****** *)
//
fun
i1val_conq(ival: i1val): (bool)
//
fun
i1val_cstq(ival: i1val): (bool)
//
fun
i1val_cfnq(ival: i1val): (bool)
//
(*
fun
i1val_varq(ival: i1val): (bool)
*)
//
fun
i1val_fidq(ival: i1val): (bool)
//
(* ****** ****** *)
//
fun
i1val_fenv
( dfix
: d2var, envs: i1valist): i1val
//
(* ****** ****** *)
//
fun
i1val_none0(loc0: loc_t): i1val
fun
i1val_none1(iexp: i0exp): i1val
//
(* ****** ****** *)
//
fun
i1val_lctn$get
  (ival: i1val): loc_t//fun
fun
i1val_node$get
  (ival: i1val): i1val_node//fun
//
#symload lctn with i1val_lctn$get
#symload node with i1val_node$get
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1cmp_lctn$get(i1cmp): ( loc_t )
//
fun
i1cmp_ityp$get(i1cmp): ( i0typ )
fun
i1cmp_ival$get(i1cmp): ( i1val )
fun
i1cmp_ilts$get(i1cmp): (i1letlst)
//
#symload lctn with i1cmp_lctn$get
#symload ityp with i1cmp_ityp$get
#symload ival with i1cmp_ival$get
#symload ilts with i1cmp_ilts$get
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
d2var_tailq
(dvar: d2var, ical: i0cal): bool
fun
i1val_tailq
(ival: i1val, ical: i0cal): bool
fun
i1cmp_tailq
(icmp: i1cmp, ical: i0cal): bool
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1val_make_node
(loc0:loc_t, node:i1val_node):i1val
//
#symload i1val with i1val_make_node
//
(* ****** ****** *)
(* ****** ****** *)
//
datatype
fjarg_node =
|
FJARGdarg of i1bndlst
//
#typedef
fjarglst = list(fjarg)
#typedef
fjarglstopt = optn(fjarglst)
//
(* ****** ****** *)
//
fun
fjarg_fprint
(farg:fjarg,out0:FILR): void
//
(* ****** ****** *)
fun
fjarg_lctn$get(fjarg): loc_t
fun
fjarg_node$get(fjarg): fjarg_node
(* ****** ****** *)
#symload lctn with fjarg_lctn$get
#symload node with fjarg_node$get
(* ****** ****** *)
fun
fjarg_make_node
(loc0:loc_t,node:fjarg_node):fjarg
#symload fjarg with fjarg_make_node
(* ****** ****** *)
(* ****** ****** *)
//
datatype
t1imp_node =
|T1IMPall1 of
(d2cst, t2jaglst, i1dclopt)
|T1IMPallx of
(d2cst, t2jaglst, i1dclopt)
//
(* ****** ****** *)
//
fun
t1imp_i1cmpq(t1imp): i1cmpopt
//
fun
t1imp_i1dclq(t1imp): i1dclopt
//
(* ****** ****** *)
//
fun
t1imp_fprint
(timp:t1imp, out0:FILR):(void)
//
(* ****** ****** *)
//
fun
t1imp_stmp$get
(timp: t1imp): (stamp)
fun
t1imp_node$get
(timp: t1imp): t1imp_node
//
fun
t1imp_dcst$get
(timp: t1imp): (d2cst)
//
#symload stmp with t1imp_stmp$get
#symload node with t1imp_node$get
#symload dcst with t1imp_dcst$get
//
(* ****** ****** *)
//
fun
t1imp_make_node
(stm:stamp,nod:t1imp_node): t1imp
//
#symload t1imp with t1imp_make_node
//
(* ****** ****** *)
(* ****** ****** *)
//
datatype
teqi1cmp =
|
TEQI1CMPnone of
(   (*void*)   )
|
TEQI1CMPsome of
(token(*EQ0*), i1cmp)
//
(* ****** ****** *)
(* ****** ****** *)
//
datatype
i1dcl_node =
//
(* ****** ****** *)
//
|I1Di0dcl of (i0dcl)
//
(* ****** ****** *)
//
|I1Dextern of
(token(*kind*), i1dcl)
|I1Dstatic of
(token(*kind*), i1dcl)
//
(* ****** ****** *)
//
|I1Ddclst0 of i1dclist
|I1Dlocal0 of
(i1dclist(*local-head*)
,i1dclist(*local-body*))
//
(* ****** ****** *)
//
|I1Ddclenv of
(i1dcl, i0varlst(*envs*))
//
|I1Dtmpsub of
(s2vts(*tmpsub*), i1dcl)
//
(* ****** ****** *)
|
I1Dinclude of
( sint(*s/d*)
, token
, g1exp // src
, fpathopt
, i1dclistopt) // inclusion
//
(* ****** ****** *)
//
|
I1Dvaldclst of
(sint(*lvl0*)
,token(*VAL(vlk)*), i1valdclist)
|
I1Dvardclst of
(sint(*lvl0*)
,token(*VAR(vlk)*), i1vardclist)
//
|
I1Dfundclst of
(sint(*lvl0*)
,token(*FUNknd*)
,t2qaglst, d2cstlst, i1fundclist)
//
(* ****** ****** *)
//
|
I1Dimplmnt0 of
(sint(*lvl0*)
,token(*IMPknd*)
,stamp(*unicity*)
,dimpl, fjarglst, i1cmp, i0varlst)
//
(* ****** ****** *)
//
|I1Dnone0 of ((*0*)) |I1Dnone1 of (i0dcl)
//
(* ****** ****** *)
//
where
{
  #typedef i1dclistopt = optn( i1dclist ) }
//(*where*) // end-of-[datatype(i1dcl_node)]
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1dcl_fprint
(
idcl: i1dcl, out0: FILR): void
//
(* ****** ****** *)
//
fun
i1dcl_lctn$get(i1dcl): ( loc_t )
fun
i1dcl_node$get(i1dcl): i1dcl_node
//
(* ****** ****** *)
#symload lctn with i1dcl_lctn$get
#symload node with i1dcl_node$get
(* ****** ****** *)
fun
i1dcl_none0(loc_t): i1dcl
fun
i1dcl_none1(idcl: i0dcl): i1dcl
(* ****** ****** *)
fun
i1dcl_make_node
(loc0:loc_t,node:i1dcl_node):i1dcl
(* ****** ****** *)
#symload i1dcl with i1dcl_make_node
(* ****** ****** *)
(* ****** ****** *)
fun
i1valdcl_fprint
(ival:i1valdcl, out0:FILR): void
fun
i1vardcl_fprint
(ivar:i1vardcl, out0:FILR): void
(* ****** ****** *)
fun
i1fundcl_fprint
(ifun:i1fundcl, out0:FILR): void
(* ****** ****** *)
(* ****** ****** *)
fun
i1valdcl_lctn$get:(i1valdcl)->loc_t
fun
i1vardcl_lctn$get:(i1vardcl)->loc_t
fun
i1fundcl_lctn$get:(i1fundcl)->loc_t
(* ****** ****** *)
(* ****** ****** *)
fun
i1valdcl_dpat$get:(i1valdcl)->i1bnd
fun
i1valdcl_tdxp$get:(i1valdcl)->teqi1cmp
(* ****** ****** *)
#symload dpat with i1valdcl_dpat$get
#symload tdxp with i1valdcl_tdxp$get(*opt*)
(* ****** ****** *)
fun
i1vardcl_dpid$get:(i1vardcl)->i1bnd
fun
i1vardcl_dini$get:(i1vardcl)->teqi1cmp
(* ****** ****** *)
#symload dpid with i1vardcl_dpid$get
#symload dini with i1vardcl_dini$get(*opt*)
(* ****** ****** *)
(* ****** ****** *)
fun
i1fundcl_dpid$get:(i1fundcl)->d2var
fun
i1fundcl_farg$get:(i1fundcl)->fjarglst
fun
i1fundcl_tdxp$get:(i1fundcl)->teqi1cmp
(* ****** ****** *)
#symload dpid with i1fundcl_dpid$get
#symload farg with i1fundcl_farg$get(*lst*)
#symload tdxp with i1fundcl_tdxp$get(*opt*)
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1valdcl_make_args
( lctn:loc_t
, dpat:i1bnd, tdxp:teqi1cmp):i1valdcl
fun
i1vardcl_make_args
( lctn:loc_t
, dpid:i1bnd, dini:teqi1cmp):i1vardcl
//
(* ****** ****** *)
//
fun
i1fundcl_make_args
( lctn:loc_t
, dpid:d2var
, farg:fjarglst, tdxp:teqi1cmp):i1fundcl
//
(* ****** ****** *)
//
#symload i1valdcl with i1valdcl_make_args
#symload i1vardcl with i1vardcl_make_args
#symload i1fundcl with i1fundcl_make_args
//
(* ****** ****** *)
(* ****** ****** *)
//
fun
i1parsed_fprint
(ipar:i1parsed, out0:FILR): void
//
(* ****** ****** *)
//
fun
i1parsed_stadyn$get:(i1parsed)->sint
fun
i1parsed_nerror$get:(i1parsed)->sint
//
fun
i1parsed_source$get:(i1parsed)->lcsrc
//
fun
i1parsed_parsed$get:(i1parsed)->i1dclistopt
//
(* ****** ****** *)
//
#symload stadyn with i1parsed_stadyn$get
#symload nerror with i1parsed_nerror$get
#symload source with i1parsed_source$get
#symload parsed with i1parsed_parsed$get
//
(* ****** ****** *)
//
fun
i1parsed_make_args
( stadyn:sint
, nerror:sint
, source:lcsrc
, parsed:i1dclistopt): i1parsed//end-fun
//
#symload i1parsed with i1parsed_make_args
//
(* ****** ****** *)
(* ****** ****** *)
//
(***********************************************************************)
(***********************************************************************)
(* end of [ATS3/XANADU_srcgen2_xats2xc_srcgen1_SATS_intrep1.sats] *)
(***********************************************************************)
(***********************************************************************)
