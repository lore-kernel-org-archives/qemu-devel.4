Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7B5606A335
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=JXWiBun6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=CZxhrL6M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=/NQ+IRLHSPp8tGyVm6OvKhLTkbcTg2P25YYVepuu048=; b=JXWiBun6WE8QBwCLgk0teA
	m3k7b59fi0BYf9ZOm2QMQoQdcYwTab/ZBXB5psBI6o7fzILu40dgvF5GtKn6JCWNFZH9YwAgukT+G
	giaT7byd4b11hcPkqKFzAKqGv4Kb6HCRSz/VZBy9HcpUPV1PLLcs6zJznm3Ma462zDdGVOmjH47GI
	Yf4eFORlsSpzL19OFHI9MYnwSFHD24sM7feTmCb4BkmOLr+ENpBjPT0GxdbuFKnloKN8pmEMgTirD
	Z3CNmLZrublq1OGQ6zxXE8Di0xdDojs2ytGZsG+XgJ/i0ZV+XBjS5eRm+HaV+AJiLzXLDzioXRep8
	+ER6X3hKTSPQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xic0S-0005jp-6k; Tue, 29 Dec 2026 13:33:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvw-0005CB-4Z
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:31 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvr-0005IV-Tz
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=/NQ+IRLHSPp8tGyVm6OvKhLTkbcTg2P25YYVepuu048=; b=CZxhrL6MiFwpQCf
 8wePwlb5nyXxNFQDvxVpGP1lLTGDOddeu4HT7vUszGwy/YzXEC+rG7qkO8TeQdnEtuGw1XHo3n7ru
 GHpAf5cBkbKF8IqSeDHDzZcAAAa9QmSDdXDqy6wCXRYeCrwR+16ms8nu/51nBjgAhD+jNV3cwA2N+
 z8=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 51/56] target/hexagon: Manually call some emitted code
Date: Tue, 29 Dec 2026 19:33:06 +0100
Message-ID: <20261229183312.27880-52-anjo@rev.ng>
In-Reply-To: <20261229183312.27880-1-anjo@rev.ng>
References: <20261229183312.27880-1-anjo@rev.ng>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=94.130.142.21; envelope-from=anjo@rev.ng;
 helo=rev.ng
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Reply-to:  Anton Johansson <anjo@rev.ng>
From:  Anton Johansson via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A subset of emitted code depends on DisasContext, either for forwarding
to declarations, or for getting the mmu index.  These need to be called
manually instead of relying on the gen_helper_*() override like most
instructions.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 target/hexagon/gen_tcg_funcs.py | 15 +++++++-
 target/hexagon/hex_common.py    | 67 ++++++++++++++++++++++-----------
 2 files changed, 60 insertions(+), 22 deletions(-)

diff --git a/target/hexagon/gen_tcg_funcs.py b/target/hexagon/gen_tcg_funcs.py
index a9f862fa6c..5ade0b99aa 100755
--- a/target/hexagon/gen_tcg_funcs.py
+++ b/target/hexagon/gen_tcg_funcs.py
@@ -120,7 +120,20 @@ def gen_tcg_func(f, tag, regs, imms):
 
     elif hex_common.is_hlx_inline_tag(tag):
         hex_common.gen_hlx_inline(f, tag, regs)
-
+    elif hex_common.is_helper_to_tcg_manual(tag):
+        ## For vector functions translated by helper-to-tcg we need to
+        ## manually call the emitted code.  All other instructions translated
+        ## are automatically called by the helper-functions dispatcher in
+        ## tcg_gen_callN.
+        declared = []
+        ## Handle registers
+        ret_type = hex_common.helper_ret_type(tag, regs).emit_arg
+        if ret_type != "void":
+            declared.append(ret_type)
+        for arg in hex_common.helper_args(tag, regs, imms)[0]:
+            declared.append(arg.emit_arg)
+        arguments = ", ".join(["ctx"] + declared)
+        f.write(f"    emit_{tag}({arguments});\n")
     elif hex_common.skip_qemu_helper(tag):
         if "A_FPOP" in hex_common.attribdict[tag]:
             f.write("    TCGv pkt_need_commit = ")
diff --git a/target/hexagon/hex_common.py b/target/hexagon/hex_common.py
index 72c09d639e..bb2d3b94c0 100755
--- a/target/hexagon/hex_common.py
+++ b/target/hexagon/hex_common.py
@@ -32,6 +32,8 @@
 tags = []  # list of all tags
 overrides = {}  # tags with helper overrides
 idef_parser_enabled = {}  # tags enabled for idef-parser
+helper_to_tcg_manual = {}  # tags enabled for helper-to-tcg,
+                           # which need to be called manually
 
 
 def is_sysemu_tag(tag):
@@ -683,6 +685,10 @@ def is_idef_parser_enabled(tag):
     return tag in idef_parser_enabled
 
 
+def is_helper_to_tcg_manual(tag):
+    return tag in helper_to_tcg_manual
+
+
 def is_hvx_insn(tag):
     return "A_CVI" in attribdict[tag]
 
@@ -725,6 +731,13 @@ def read_idef_parser_enabled_file(name):
         idef_parser_enabled = set(lines)
 
 
+def read_helper_to_tcg_manual_file(name):
+    global helper_to_tcg_manual
+    with open(name, "r") as helper_to_tcg_manual_file:
+        lines = helper_to_tcg_manual_file.read().strip().split("\n")
+        helper_to_tcg_manual = set(lines)
+
+
 def is_predicated(tag):
     return "A_CONDEXEC" in attribdict[tag]
 
@@ -748,10 +761,12 @@ def vreg_offset_func(tag):
         return "ctx_future_vreg_off"
 
 class HelperArg:
-    def __init__(self, proto_arg, call_arg, func_arg):
+    def __init__(self, proto_arg, call_arg, func_arg, emit_arg=None):
         self.proto_arg = proto_arg
         self.call_arg = call_arg
         self.func_arg = func_arg
+        # Arguments passed to helper-to-tcg emit_*() functions
+        self.emit_arg = call_arg if emit_arg is None else emit_arg
 
 class Register:
     def __init__(self, regtype, regid):
@@ -770,7 +785,8 @@ def helper_arg(self):
         return HelperArg(
             self.helper_proto_type(),
             self.reg_tcg(),
-            f"{self.helper_arg_type()} {self.helper_arg_name()}"
+            f"{self.helper_arg_type()} {self.helper_arg_name()}",
+            self.hvx_off() if self.is_hvx_reg() else None,
         )
 
 
@@ -1239,7 +1255,7 @@ def decl_tcg(self, f, tag, regno):
                 {vreg_offset_func(tag)}(ctx, {self.reg_num}, 1,
                                         true, &{self.hvx_base()});
         """))
-        if not skip_qemu_helper(tag):
+        if not skip_qemu_helper(tag) and not is_helper_to_tcg_manual(tag):
             self.decl_tcg_ptr(f)
         self.gen_clear_ext(f, tag)
     def gen_zero(self, f, tag):
@@ -1270,7 +1286,7 @@ def decl_tcg(self, f, tag, regno):
             const intptr_t {self.hvx_off()} =
                 vreg_src_off(ctx, {self.reg_num}, &{self.hvx_base()});
         """))
-        if not skip_qemu_helper(tag):
+        if not skip_qemu_helper(tag) and not is_helper_to_tcg_manual(tag):
             self.decl_tcg_ptr(f)
     def helper_hvx_desc(self, f):
         f.write(code_fmt(f"""\
@@ -1316,7 +1332,7 @@ def decl_tcg(self, f, tag, regno):
                                  {self.reg_tcg()}_srcoff,
                                  sizeof(MMVector), sizeof(MMVector));
         """))
-        if not skip_qemu_helper(tag):
+        if not skip_qemu_helper(tag) and not is_helper_to_tcg_manual(tag):
             self.decl_tcg_ptr(f)
         self.gen_clear_ext(f, tag)
     def gen_zero(self, f, tag):
@@ -1350,7 +1366,7 @@ def decl_tcg(self, f, tag, regno):
             TCGv_ptr {self.hvx_base()} = tcg_env;
             const intptr_t {self.hvx_off()} = offsetof(CPUHexagonState, vtmp);
         """))
-        if not skip_qemu_helper(tag):
+        if not skip_qemu_helper(tag) and not is_helper_to_tcg_manual(tag):
             self.decl_tcg_ptr(f)
             f.write(code_fmt(f"""\
                 TCGv_ptr {self.reg_tcg()}_srcbase;
@@ -1400,7 +1416,7 @@ def decl_tcg(self, f, tag, regno):
                 {vreg_offset_func(tag)}(ctx, {self.reg_num}, 2,
                                         true, &{self.hvx_base()});
         """))
-        if not skip_qemu_helper(tag):
+        if not skip_qemu_helper(tag) and not is_helper_to_tcg_manual(tag):
             self.decl_tcg_ptr(f)
         self.gen_clear_ext_pair(f, tag)
     def gen_zero(self, f, tag):
@@ -1446,7 +1462,7 @@ def decl_tcg(self, f, tag, regno):
                                  {self.reg_tcg()}_srcoff,
                                  sizeof(MMVector), sizeof(MMVector));
         """))
-        if not skip_qemu_helper(tag):
+        if not skip_qemu_helper(tag) and not is_helper_to_tcg_manual(tag):
             self.decl_tcg_ptr(f)
     def helper_hvx_desc(self, f):
         f.write(code_fmt(f"""\
@@ -1480,7 +1496,7 @@ def decl_tcg(self, f, tag, regno):
                                  {self.reg_tcg()}_srcoff,
                                  sizeof(MMVector), sizeof(MMVector));
         """))
-        if not skip_qemu_helper(tag):
+        if not skip_qemu_helper(tag) and not is_helper_to_tcg_manual(tag):
             self.decl_tcg_ptr(f)
         self.gen_clear_ext_pair(f, tag)
     def gen_zero(self, f, tag):
@@ -2140,6 +2156,10 @@ def helper_ret_type(tag, regs):
     return return_type
 
 
+def const_arg(proto, value, func_arg):
+    return HelperArg(proto, f"tcg_constant_tl({value})", func_arg, value)
+
+
 def helper_args(tag, regs, imms):
     args = []
     # Used to ensure immediates are passed translated as immediates by
@@ -2183,39 +2203,39 @@ def helper_args(tag, regs, imms):
     ## Pass the immediates
     for immlett, bits, immshift in imms:
         imm_indices.append(len(args))
-        args.append(HelperArg(
+        args.append(const_arg(
             "s32",
-            f"tcg_constant_tl({imm_name(immlett)})",
+            imm_name(immlett),
             f"int32_t {imm_name(immlett)}"
         ))
 
     ## Other stuff the helper might need
     if need_pkt_has_multi_cof(tag):
         imm_indices.append(len(args))
-        args.append(HelperArg(
+        args.append(const_arg(
             "i32",
-            "tcg_constant_tl(ctx->pkt.pkt_has_multi_cof)",
+            "ctx->pkt.pkt_has_multi_cof",
             "uint32_t pkt_has_multi_cof"
         ))
     if need_pkt_need_commit(tag):
         imm_indices.append(len(args))
-        args.append(HelperArg(
+        args.append(const_arg(
             "i32",
-            "tcg_constant_tl(ctx->need_commit)",
+            "ctx->need_commit",
             "uint32_t pkt_need_commit"
         ))
     if need_PC(tag):
         imm_indices.append(len(args))
-        args.append(HelperArg(
+        args.append(const_arg(
             "i32",
-            "tcg_constant_tl(ctx->pkt.pc)",
+            "ctx->pkt.pc",
             "target_ulong PC"
         ))
     if need_next_PC(tag):
         imm_indices.append(len(args))
-        args.append(HelperArg(
+        args.append(const_arg(
             "i32",
-            "tcg_constant_tl(ctx->next_PC)",
+            "ctx->next_PC",
             "target_ulong next_PC"
         ))
     if need_p0(tag):
@@ -2246,9 +2266,9 @@ def helper_args(tag, regs, imms):
         ))
     if need_part1(tag):
         imm_indices.append(len(args))
-        args.append(HelperArg(
+        args.append(const_arg(
             "i32",
-            "tcg_constant_tl(insn->part1)"
+            "insn->part1",
             "uint32_t part1"
         ))
     return args, imm_indices, vec_indices
@@ -2264,6 +2284,9 @@ def parse_common_args(desc):
     parser.add_argument("out", help="output file")
     parser.add_argument("--idef-parser",
                         help="file of instructions translated by idef-parser")
+    parser.add_argument("--helper-to-tcg-manual",
+                        help="file of instructions translated by helper-to-tcg"
+                             ", which need to be called manually")
     args = parser.parse_args()
     read_semantics_file(args.semantics)
     read_overrides_file(args.overrides)
@@ -2272,6 +2295,8 @@ def parse_common_args(desc):
     read_overrides_file(args.overrides_hmx)
     if args.idef_parser:
         read_idef_parser_enabled_file(args.idef_parser)
+    if args.helper_to_tcg_manual:
+        read_helper_to_tcg_manual_file(args.helper_to_tcg_manual)
     calculate_attribs()
     init_registers()
     return args
-- 
2.52.0


