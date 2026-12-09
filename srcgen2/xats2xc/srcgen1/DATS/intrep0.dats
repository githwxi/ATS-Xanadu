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
Mon Mar  9 02:43:10 PM EDT 2026
//
Authoremail: gmhwxiATgmailDOTcom
*)
//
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
#staload
"./../../../SATS/staexp2.sats"
#staload
"./../../../SATS/statyp2.sats"
#staload
"./../../../SATS/dynexp2.sats"
#staload
"./../../../SATS/dynexp3.sats"
(* ****** ****** *)
//
#staload "./../SATS/intrep0.sats"
//
(* ****** ****** *)
(* ****** ****** *)
#symload lctn with d2var_get_lctn
(* ****** ****** *)
#symload lctn with d3pat_get_lctn
#symload node with d3pat_get_node
(* ****** ****** *)
#symload lctn with d3exp_get_lctn
#symload node with d3exp_get_node
(* ****** ****** *)
#symload lctn with d3ecl_get_lctn
#symload node with d3ecl_get_node
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0typ_none0
((*void*)) =
i0typ_make_node
(s2t0,I0Tnone0())
where{
val s2t0 = sort2_none0()}
//
#implfun
i0typ_none1
(  t2p0  ) =
i0typ_make_node
(t2p0.sort(),I0Tnone1(t2p0))
//
#implfun
i0typ_s2exp
(  s2e0  ) =
i0typ_make_node
(s2e0.sort(),I0Ts2exp(s2e0))
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0exp_none0
(  loc0  ) =
let
val i0t0 = i0typ_none0()
in//let
i0exp_make_ityp$node
(loc0,i0t0,I0Enone0(*0*))
end//let//endof(i0exp_none0)
//
#implfun
i0var_none1
(  d2v0  ) =
let
val lvl0 = ( -1 )
val bvk0 = ( -1 )
val i0t0 =
i0typ_none1(d2v0.styp())
in//let
(
i0var
(d2v0, lvl0, bvk0, i0t0))
end//let//endof(i0var_none1)
//
#implfun
i0exp_none1
(  d3e0  ) =
let
val loc0 = d3e0.lctn()
val i0t0 = i0typ_none0()
in//let
i0exp_make_ityp$node
(loc0,i0t0,I0Enone1(d3e0))
end//let//endof(i0exp_none1)
//
#implfun
i0exp_none2
(  i0e0  ) =
let
val loc0 = i0e0.lctn()
val i0t0 = i0typ_none0()
in//let
i0exp_make_ityp$node
(loc0,i0t0,I0Enone2(i0e0))
end//let//endof(i0exp_none1)
//
(* ****** ****** *)
//
#implfun
i0dcl_none0
(  loc0  ) =
i0dcl(loc0,I0Dnone0(*0*))
//
#implfun
i0dcl_none1
(  d3cl  ) =
i0dcl_make_node
(d3cl.lctn(),I0Dnone1(d3cl))
//
#implfun
i0dcl_none2
(  idcl  ) =
i0dcl_make_node
(idcl.lctn(),I0Dnone2(idcl))
//
(* ****** ****** *)
(* ****** ****** *)
//
local
//
datatype
i0typ =
I0TYP of
(sort2, i0typ_node)
(*
datavwtp
i0typ_vt =
I0TYP_VT of
(sort2, i0typ_node)
*)
//
#absimpl i0typ_tbox = i0typ
//
(* ****** ****** *)
in (* in-of-local *)
(* ****** ****** *)
//
#implfun
i0typ_make_node
( sort, node ) =
(
  I0TYP(sort, node))
//
(* ****** ****** *)
//
#implfun
i0typ_sort$get
(   ityp   ) =
let
val+
I0TYP
(s2t0, node) = ityp in s2t0 end
//
(* ****** ****** *)
//
#implfun
i0typ_node$get
(   ityp   ) =
let
val+
I0TYP
(s2t0, node) = ityp in node end
//
(* ****** ****** *)
//
endloc(*local*)//end-of-[local(i0typ)]
//
(* ****** ****** *)
(* ****** ****** *)
//
local
//
datatype
i0jag =
I0JAG of (loc_t, i0typlst)
//
#absimpl i0jag_tbox = i0jag
//
(*
datatype
i0jag_vt =
I0JAG_vt of (loc_t, i0typlst)
*)
//
in (* in-of-local *)
//
#implfun
i0jag_lctn$get
  (  ijag  ) =
let
val+
I0JAG
(loc0, i0ts) = ijag in loc0 end
//
#implfun
i0jag_i0ts$get
  (  ijag  ) =
let
val+
I0JAG
(loc0, i0ts) = ijag in i0ts end
//
(* ****** ****** *)
//
#implfun
i0jag_make_i0ts
( loc0 , i0ts ) = I0JAG(loc0, i0ts)
//
(* ****** ****** *)
//
endloc(*local*)//end-of-[local(i0jag)]
//
(* ****** ****** *)
(* ****** ****** *)
//
local
//
datatype
i0pat =
I0PAT of
( loctn
, i0typ, i0pat_node)
(*
datavwtp
i0pat_vt =
I0PAT_vt of
( loctn
, i0typ, i0pat_node)
*)
//
#absimpl i0pat_tbox = i0pat
//
(* ****** ****** *)
in (* in-of-local *)
(* ****** ****** *)
//
#implfun
i0pat_make_ityp$node
( loc0, ityp, node ) =
(
I0PAT(loc0, ityp, node))
//
#implfun
i0pat_lctn$get
(   ipat   ) =
let
val+
I0PAT
(loc0
,i0t0, node) = ipat in loc0 end
//
#implfun
i0pat_ityp$get(ipat) =
let
val+
I0PAT
(loc0
,i0t0, node) = ipat in i0t0 end
//
#implfun
i0pat_node$get(ipat) =
let
val+
I0PAT
(loc0
,i0t0, node) = ipat in node end
//
(* ****** ****** *)
//
endloc(*local*)//end-of-[local(i0pat)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0var_topq
(  ivar  ) =
(
ivar.bvk0() = I0BVKtop)
#implfun
i0var_lamq
(  ivar  ) =
(
ivar.bvk0() = I0BVKlam)
#implfun
i0var_letq
(  ivar  ) =
(
ivar.bvk0() = I0BVKlet)
#implfun
i0var_fixq
(  ivar  ) =
(
ivar.bvk0() = I0BVKfix)
//
(* ****** ****** *)
//
local
//
datatype
i0var =
I0VAR of
(
d2var,
sint(*lvl0*),
sint(*bvk0*), i0typ)
(*
datatype
i0var_vt =
I0VAR_vt of
(
d2var
sint(*lvl0*),
sint(*bvk0*), i0typ)
*)
//
#absimpl
  i0var_tbox = i0var
//
in//local
//
#implfun
i0var_make_dvar$info
( dvar
, lvl0, bvk0, ityp ) =
(
I0VAR
(dvar, lvl0, bvk0, ityp))
//
#implfun
i0var_lvl0$get
(   ivar   ) =
let
val+
I0VAR
(dvar
,lvl0
,bvk0, ityp) = ivar in lvl0 end
//
#implfun
i0var_bvk0$get
(   ivar   ) =
let
val+
I0VAR
(dvar
,lvl0
,bvk0, ityp) = ivar in bvk0 end
//
#implfun
i0var_dvar$get
(   ivar   ) =
let
val+
I0VAR
(dvar
,lvl0
,bvk0, ityp) = ivar in dvar end
//
#implfun
i0var_ityp$get
(   ivar   ) =
let
val+
I0VAR
(dvar
,lvl0
,bvk0, ityp) = ivar in ityp end
//
endloc(*local*)//end-of-[local(i0var)]
//
(* ****** ****** *)
(* ****** ****** *)
//
#implfun
i0exp_rturn
(ical, iexp) =
let
val loc0 = iexp.lctn()
val ityp = iexp.ityp()
in//let
i0exp_make_ityp$node
(loc0, ityp, I0Erturn(ical,iexp))
end//let//end-of-[i0exp_rturn(ical,iexp)]
//
(* ****** ****** *)
//
local
//
datatype
i0exp =
I0EXP of
( loctn
, i0typ, i0exp_node)
(*
datavwtp
i0exp_vt =
I0EXP_vt of
( loctn
, i0typ, i0exp_node)
*)
//
#absimpl i0exp_tbox = i0exp
//
(* ****** ****** *)
in (* in-of-local *)
(* ****** ****** *)
//
#implfun
i0exp_make_ityp$node
( loc0, ityp, node ) =
(
I0EXP(loc0, ityp, node))
//
#implfun
i0exp_lctn$get
(   iexp   ) =
let
val+
I0EXP
(loc0
,i0t0, node) = iexp in loc0 end
//
#implfun
i0exp_ityp$get(iexp) =
let
val+
I0EXP
(loc0
,i0t0, node) = iexp in i0t0 end
//
#implfun
i0exp_node$get(iexp) =
let
val+
I0EXP
(loc0
,i0t0, node) = iexp in node end
//
(* ****** ****** *)
//
endloc(*local*)//end-of-[local(i0exp)]
//
(* ****** ****** *)
(* ****** ****** *)
//
//
local
//
datatype
fiarg =
FIARG of
(
loctn, fiarg_node)
#absimpl
fiarg_tbox = fiarg
//
in (* in-of-local *)
//
#implfun
fiarg_make_node
( loc0, node ) = FIARG(loc0, node)
//
#implfun
fiarg_lctn$get(farg) =
let
val+FIARG(loc0,node) = farg in loc0
end
#implfun
fiarg_node$get(farg) =
let
val+FIARG(loc0,node) = farg in node
end
//
endloc (*local*) // end of [local(fiarg)]
//
(* ****** ****** *)
(* ****** ****** *)
//
local
//
datatype
i0gua =
I0GUA of
(
loctn, i0gua_node)
#absimpl
i0gua_tbox = i0gua
//
in (* in-of-local *)
//
#implfun
i0gua_make_node
( loc0, node ) = I0GUA(loc0, node)
//
#implfun
i0gua_lctn$get
  (  igua  ) =
let
val+I0GUA(loc0,node) = igua in loc0
end
#implfun
i0gua_node$get
  (  igua  ) =
let
val+I0GUA(loc0,node) = igua in node
end//let//end-of-[i0gua_node$get(igua)]
//
endloc (*local*) // end of [local(i0gua)]
//
(* ****** ****** *)
//
local
//
datatype
i0gpt =
I0GPT of
(
loctn, i0gpt_node)
#absimpl
i0gpt_tbox = i0gpt
//
in (* in-of-local *)
//
#implfun
i0gpt_make_node
( loc0, node ) = I0GPT(loc0, node)
//
#implfun
i0gpt_lctn$get
  (  igpt  ) =
let
val+I0GPT(loc0,node) = igpt in loc0
end
#implfun
i0gpt_node$get
  (  igpt  ) =
let
val+I0GPT(loc0,node) = igpt in node
end//let//end-of-[i0gpt_node$get(igpt)]
//
endloc (*local*) // end of [local(i0gpt)]
//
(* ****** ****** *)
//
local
//
datatype
i0cls =
I0CLS of
(
loctn, i0cls_node)
#absimpl
i0cls_tbox = i0cls
//
in (* in-of-local *)
//
#implfun
i0cls_make_node
( loc0, node ) = I0CLS(loc0, node)
//
#implfun
i0cls_lctn$get
 (  icls  ) =
let
val+I0CLS(loc0, node) = icls in loc0
end
#implfun
i0cls_node$get
 (  icls  ) =
let
val+I0CLS(loc0, node) = icls in node
end//let//end-of-[i0cls_node$get(icls)]
//
endloc (*local*) // end of [local(i0cls)]
//
(* ****** ****** *)
(* ****** ****** *)
//
local
//
datatype
t0imp =
T0IMP of
(
stamp, t0imp_node)
datatype
t0imp_vt =
T0IMP_vt of
(
stamp, t0imp_node)
//
#absimpl
t0imp_tbox = t0imp
//
in (* in-of-local *)
//
#implfun
t0imp_make_node
(   stm,nod   ) = T0IMP(stm,nod)
//
(* ****** ****** *)
//
#implfun
t0imp_stmp$get(tmp) =
let
  val+T0IMP(stm,nod) = tmp in stm
end
#implfun
t0imp_node$get(tmp) =
let
  val+T0IMP(stm,nod) = tmp in nod
end
//
(* ****** ****** *)
//
#implfun
t0imp_dcst$get
  (tmp) =
let
val+
T0IMP(stm,nod) = tmp
in//let
//
(
case+ nod of
|T0IMPall1
(dcst, t2js, dcls) => dcst
|T0IMPallx
(dcst, t2js, dcls) => dcst)
//
end(*let*)//end(t0imp_dcst$get(...))
//
(* ****** ****** *)
//
end (*local*) // end of [local(t0imp)]
//
(* ****** ****** *)
(* ****** ****** *)
//
local
//
datatype
i0dcl =
I0DCL of
( loctn, i0dcl_node)
//
#absimpl i0dcl_tbox = i0dcl
//
(* ****** ****** *)
in (* in-of-local *)
(* ****** ****** *)
//
#implfun
i0dcl_make_node
(  loc0, node  ) =
(
I0DCL(loc0, node) )
//
#implfun
i0dcl_lctn$get(dcl0) =
let
val+
I0DCL
(loc0,node) = dcl0 in loc0 end
//
#implfun
i0dcl_node$get(dcl0) =
let
val+
I0DCL
(loc0,node) = dcl0 in node end
//
(* ****** ****** *)
//
endloc(*local*)//end-of-[local(i0dcl)]
//
(* ****** ****** *)
(* ****** ****** *)
//
local
//
datatype
diarg =
DIARG of
(
loctn, diarg_node)
#absimpl
diarg_tbox = diarg
//
in (* in-of-local *)
//
#implfun
diarg_make_node
(loc0, node) = DIARG(loc0, node)
//
#implfun
diarg_lctn$get(darg) =
let
val+DIARG(loc0,node) = darg in loc0
end
#implfun
diarg_node$get(darg) =
let
val+DIARG(loc0,node) = darg in node
end
//
endloc (*local*) // end-of-[local(diarg)]
//
(* ****** ****** *)
(* ****** ****** *)
//
local
//
datatype
i0valdcl =
I0VALDCL of
( loc_t
, i0pat, teqi0exp)
//
#absimpl
i0valdcl_tbox = i0valdcl
//
in//local
//
#implfun
i0valdcl_lctn$get
  (  ival  ) = let
val+
I0VALDCL
( lctn
, ipat, tdxp) = ival in lctn end
//
#implfun
i0valdcl_ipat$get
  (  ival  ) = let
val+
I0VALDCL
( lctn
, ipat, tdxp) = ival in ipat end
//
#implfun
i0valdcl_tdxp$get
  (  ival  ) = let
val+
I0VALDCL
( lctn
, ipat, tdxp) = ival in tdxp end
//
(* ****** ****** *)
//
#implfun
i0valdcl_make_args
(lctn, ipat, tdxp) =
(
  I0VALDCL(lctn, ipat, tdxp(*opt*)))
//
(* ****** ****** *)
//
endloc (*local*) // end of [local(i0valdcl)]
//
(* ****** ****** *)
//
local
//
datatype
i0vardcl =
I0VARDCL of
( loc_t
, i0var, teqi0exp)
//
#absimpl
i0vardcl_tbox = i0vardcl
//
in//local
//
#implfun
i0vardcl_lctn$get
  (  ivar  ) = let
val+
I0VARDCL
( lctn
, dpid, dini) = ivar in lctn end
//
#implfun
i0vardcl_dpid$get
  (  ivar  ) = let
val+
I0VARDCL
( lctn
, dpid, dini) = ivar in dpid end
//
#implfun
i0vardcl_dini$get
  (  ivar  ) = let
val+
I0VARDCL
( lctn
, dpid, dini) = ivar in dini end
//
(* ****** ****** *)
//
(*
HX: dpid: i0var
HX: dini: i0exp
*)
#implfun
i0vardcl_make_args
( lctn, dpid, dini) =
(
  I0VARDCL(lctn, dpid, dini(*opt*)) )
//
(* ****** ****** *)
//
endloc (*local*) // end of [ local(i0vardcl) ]
//
(* ****** ****** *)
//
local
//
datatype
i0fundcl =
I0FUNDCL of
( loc_t
, sint(*lvl0*)
, d2var//dpid
, i0typ//ityp
, d2varlst//d2vs
, fiarglst
, teqi0exp, i0varlst)
//
#absimpl
i0fundcl_tbox = i0fundcl
//
in//local
//
#implfun
i0fundcl_lctn$get
  (  ifun  ) = let
val+
I0FUNDCL
( lctn
, lvl0
, dpid, ityp
, d2vs, farg
, tdxp, i0vs) = ifun in lctn end
//
#implfun
i0fundcl_lvl0$get
  (  ifun  ) = let
val+
I0FUNDCL
( lctn
, lvl0
, dpid, ityp
, d2vs, farg
, tdxp, i0vs) = ifun in lvl0 end
//
(* ****** ****** *)
//
#implfun
i0fundcl_dpid$get
  (  ifun  ) = let
val+
I0FUNDCL
( lctn
, lvl0
, dpid, ityp
, d2vs, farg
, tdxp, i0vs) = ifun in dpid end
//
#implfun
i0fundcl_ityp$get
  (  ifun  ) = let
val+
I0FUNDCL
( lctn
, lvl0
, dpid, ityp
, d2vs, farg
, tdxp, i0vs) = ifun in ityp end
//
(* ****** ****** *)
//
#implfun
i0fundcl_d2vs$get
  (  ifun  ) = let
val+
I0FUNDCL
( lctn
, lvl0
, dpid, ityp
, d2vs, farg
, tdxp, i0vs) = ifun in d2vs end
//
#implfun
i0fundcl_farg$get
  (  ifun  ) = let
val+
I0FUNDCL
( lctn
, lvl0
, dpid, ityp
, d2vs, farg
, tdxp, i0vs) = ifun in farg end
//
(* ****** ****** *)
//
#implfun
i0fundcl_tdxp$get
  (  ifun  ) = let
val+
I0FUNDCL
( lctn
, lvl0
, dpid, ityp
, d2vs, farg
, tdxp, i0vs) = ifun in tdxp end
//
(* ****** ****** *)
//
#implfun
i0fundcl_i0vs$get
  (  ifun  ) = let
val+
I0FUNDCL
( lctn
, lvl0
, dpid, ityp
, d2vs, farg
, tdxp, i0vs) = ifun in i0vs end
//
(* ****** ****** *)
//
#implfun
i0fundcl_make_args
( lctn, lvl0
, dpid, ityp
, d2vs, farg, tdxp, i0vs) =
(
I0FUNDCL(lctn, lvl0,
  dpid, ityp, d2vs, farg, tdxp, i0vs))
//
(* ****** ****** *)
//
endloc (*local*) // end of [ local(i0fundcl) ]
//
(* ****** ****** *)
(* ****** ****** *)
//
//
local
//
datatype
dicstdcl =
DICSTDCL of
( loc_t
, d2cst
, diarglst
, i0typ, d2res)
//
#absimpl
dicstdcl_tbox = dicstdcl
//
in//local
//
(* ****** ****** *)
//
#implfun
dicstdcl_lctn$get
  (  dcst  ) = let
val+
DICSTDCL
( lctn
, dpid
, darg
, sres, dres) = dcst in lctn end
//
(* ****** ****** *)
//
#implfun
dicstdcl_dpid$get
  (  dcst  ) = let
val+
DICSTDCL
( lctn
, dpid
, darg
, sres, dres) = dcst in dpid end
//
(* ****** ****** *)
//
#implfun
dicstdcl_darg$get
  (  dcst  ) = let
val+
DICSTDCL
( lctn
, dpid
, darg
, sres, dres) = dcst in darg end
//
(* ****** ****** *)
//
#implfun
dicstdcl_sres$get
  (  dcst  ) = let
val+
DICSTDCL
( lctn
, dpid
, darg
, sres, dres) = dcst in sres end
//
(* ****** ****** *)
//
#implfun
dicstdcl_dres$get
  (  dcst  ) = let
val+
DICSTDCL
( lctn
, dpid
, darg
, sres, dres) = dcst in dres end
//
(* ****** ****** *)
//
#implfun
dicstdcl_make_args
(loc0, d2c1, dias, sres, dres) =
DICSTDCL(loc0, d2c1, dias, sres, dres)
//
(* ****** ****** *)
//
endloc (*local*) // end-of-[ local(dicstdcl) ]
//
(* ****** ****** *)
(* ****** ****** *)
//
local
//
datatype
i0parsed =
I0PARSED of
(
sint  // stadyn
,
sint  // nerror
,
lcsrc // source
,
i0dclistopt)//program
//
#absimpl
i0parsed_tbox = i0parsed
//
in//local
//
(* ****** ****** *)
//
#implfun
i0parsed_stadyn$get
  (ipar) =
(
  stadyn ) where
{
val+
I0PARSED
( stadyn
, nerror, source, parsed) = ipar
} (*where*)//end-of-[i0parsed_stadyn$get]
//
#implfun
i0parsed_nerror$get
  (ipar) =
(
  nerror ) where
{
val+
I0PARSED
( stadyn
, nerror, source, parsed) = ipar
} (*where*)//end-of-[i0parsed_nerror$get]
//
#implfun
i0parsed_source$get
  (ipar) =
(
  source ) where
{
val+
I0PARSED
( stadyn
, nerror, source, parsed) = ipar
} (*where*)//end-of-[i0parsed_source$get]
//
(* ****** ****** *)
//
#implfun
i0parsed_parsed$get
  (ipar) =
(
  parsed ) where
{
val+
I0PARSED
( stadyn
, nerror, source, parsed) = ipar
} (*where*)//end-of-[i0parsed_parsed$get]
//
(* ****** ****** *)
//
#implfun
i0parsed_make_args
( stadyn
, nerror
, source, parsed) =
(
I0PARSED
( stadyn
, nerror, source, parsed)) where
{
//
(*
val () =
prerrsln
("i0parsed_make_args:nerror=",nerror)
*)
//
} (*where*) // end-of-[i0parsed_make_args]
//
(* ****** ****** *)
//
endloc (*local*) // end of [ local(i0parsed) ]
//
(* ****** ****** *)
(* ****** ****** *)
//
(***********************************************************************)
(***********************************************************************)
(* end of [ATS3/XANADU_srcgen2_xats2xc_srcgen1_DATS_intrep0.dats] *)
(***********************************************************************)
(***********************************************************************)
