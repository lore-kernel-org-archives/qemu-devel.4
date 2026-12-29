Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FDD606A6A1
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=kGMOv75a;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=FuAmHo22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=cCnT0JcQycl6MqCU2uKjKDyr13RMgqaZL9SW34osgsc=; b=kGMOv75a0U4rZ4M1E/VXFO
	0ghaYt7E4jzCHz9hZ4qMiu8ssDSGksk6PU1+FJOMiUE8PbG/UWjx51v88g/XWfdnTgOo2+TxBr5sZ
	bLxxJhc8900uRIsujQmyjFJoVkEj/xtkNomO311w9iMfqyL0lCNKkXaX3maj5zRC7IkbAAg+ZKt7B
	ZhAKc6MTwFtiKAjauGHRtvqhntg5e3TatGPjdcEvHUDPkFbaux4xHLuHYxnB5yXpUoK6oSpmg9R4M
	g6n4xoNuFhGukXo0wOu6T+ZngrSXfmybPOwiqT2Q1/KpoTpiPjT0Q5KoddaoivXK1eZyoWT8JR6bN
	Gy9m44gtVAhQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibx5-00079Z-TR; Tue, 29 Dec 2026 13:29:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvj-0004yC-M4
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:22 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvg-0004Nv-E6
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=cCnT0JcQycl6MqCU2uKjKDyr13RMgqaZL9SW34osgsc=; b=FuAmHo22+4BZD8x
 jouw7C98YcDHJJDsH3KOhl5ZKXlGfP3aaaA2v8IMfJLYwtIiGtrETNfiLPHb/eZpNSpD4B37TzcCA
 uL9dc/gaVVWrYh8zR48AR9FJYk1tZHgWb98ZeGoYzf/PHOLrWb6mBplmxIwHD4zfS9cblLLNtIoNP
 1I=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 43/56] target/hexagon: Prioritize overrides over idef-parser
Date: Tue, 29 Dec 2026 19:32:58 +0100
Message-ID: <20261229183312.27880-44-anjo@rev.ng>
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

idef-parser incorrectly translates instructions with overrides, due to
the overrides file never being read.  Use the hex-common.py wrapper for
adding arguments to also remove some boilerplate.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 target/hexagon/gen_idef_parser_funcs.py | 13 ++++---------
 target/hexagon/genptr.c                 |  6 ------
 target/hexagon/meson.build              | 18 ++++++++----------
 3 files changed, 12 insertions(+), 25 deletions(-)

diff --git a/target/hexagon/gen_idef_parser_funcs.py b/target/hexagon/gen_idef_parser_funcs.py
index 494353e1ef..bc83e81236 100644
--- a/target/hexagon/gen_idef_parser_funcs.py
+++ b/target/hexagon/gen_idef_parser_funcs.py
@@ -44,17 +44,9 @@
 ## them are inputs ("in" prefix), while some others are outputs.
 ##
 def main():
-    parser = argparse.ArgumentParser(
+    args = hex_common.parse_common_args(
         "Emit instruction implementations that can be fed to idef-parser"
     )
-    parser.add_argument("semantics", help="semantics file")
-    parser.add_argument("overrides_hmx", help="HMX overrides file")
-    parser.add_argument("out", help="output file")
-    args = parser.parse_args()
-    hex_common.read_semantics_file(args.semantics)
-    hex_common.read_overrides_file(args.overrides_hmx)
-    hex_common.calculate_attribs()
-    hex_common.init_registers()
     tagregs = hex_common.get_tagregs()
     tagimms = hex_common.get_tagimms()
 
@@ -67,6 +59,9 @@ def main():
             ## Skip instructions that explicitly request no idef-parser
             if "A_NO_IDEF_PARSER" in hex_common.attribdict[tag]:
                 continue
+            ## Skip instructions with overrides
+            if hex_common.skip_qemu_helper(tag):
+                continue
             ## Skip the priv instructions
             if "A_PRIV" in hex_common.attribdict[tag]:
                 continue
diff --git a/target/hexagon/genptr.c b/target/hexagon/genptr.c
index b2b924414b..0f4d4dcff7 100644
--- a/target/hexagon/genptr.c
+++ b/target/hexagon/genptr.c
@@ -885,7 +885,6 @@ static void gen_compare(TCGCond cond, TCGv res, TCGv arg1, TCGv arg2)
     tcg_gen_movcond_tl(cond, res, arg1, arg2, one, zero);
 }
 
-#ifndef CONFIG_HEXAGON_IDEF_PARSER
 static inline void gen_loop0r(DisasContext *ctx, TCGv RsV, int riV)
 {
     fIMMEXT(riV);
@@ -932,7 +931,6 @@ static inline void gen_comparei(TCGCond cond, TCGv res, TCGv arg1, int arg2)
 {
     gen_compare(cond, res, arg1, tcg_constant_tl(arg2));
 }
-#endif
 
 static void gen_cond_jumpr(DisasContext *ctx, TCGv dst_pc,
                            TCGCond cond, TCGv pred)
@@ -1111,7 +1109,6 @@ static void gen_cond_set_cfi(DisasContext *ctx, bool sense, TCGv pred,
     gen_set_label(skip);
 }
 
-#ifndef CONFIG_HEXAGON_IDEF_PARSER
 /* frame = ((LR << 32) | FP) ^ (FRAMEKEY << 32)) */
 static TCGv_i64 gen_frame_scramble(void)
 {
@@ -1121,7 +1118,6 @@ static TCGv_i64 gen_frame_scramble(void)
     tcg_gen_concat_i32_i64(frame, hex_gpr[HEX_REG_FP], tmp);
     return frame;
 }
-#endif
 
 /* frame ^= (int64_t)FRAMEKEY << 32 */
 static void gen_frame_unscramble(TCGv_i64 frame)
@@ -1152,7 +1148,6 @@ void gen_framecheck(DisasContext *ctx, TCGv_i32 addr, TCGv_i32 ea)
 #endif
 }
 
-#ifndef CONFIG_HEXAGON_IDEF_PARSER
 static void gen_allocframe(DisasContext *ctx, TCGv r29, int framesize)
 {
     TCGv r30 = get_result_gpr(ctx, HEX_REG_FP);
@@ -1175,7 +1170,6 @@ static void gen_deallocframe(DisasContext *ctx, TCGv_i64 r31_30, TCGv r30)
     tcg_gen_mov_i64(r31_30, frame);
     tcg_gen_addi_tl(r29, r30, 8);
 }
-#endif
 
 static void gen_return(DisasContext *ctx, TCGv_i64 dst, TCGv src)
 {
diff --git a/target/hexagon/meson.build b/target/hexagon/meson.build
index 23fa3f65fd..d8caaca25e 100644
--- a/target/hexagon/meson.build
+++ b/target/hexagon/meson.build
@@ -324,6 +324,9 @@ hexagon_softmmu_ss.add(files(
     'common-semi-target.c',
 ))
 
+helper_dep = [semantics_generated]
+helper_in = [semantics_generated, gen_tcg_h, gen_tcg_hvx_h, gen_tcg_sys_h, gen_tcg_hmx_h]
+
 #
 # Step 4.5
 # We use flex/bison based idef-parser to generate TCG code for a lot
@@ -338,9 +341,9 @@ if idef_parser_enabled and ('hexagon-linux-user' in target_dirs or
     idef_parser_input_generated = custom_target(
         'idef_parser_input.h.inc',
         output: 'idef_parser_input.h.inc',
-        depends: [semantics_generated],
-        depend_files: [hex_common_py, gen_tcg_hmx_h],
-        command: [python, files('gen_idef_parser_funcs.py'), semantics_generated, gen_tcg_hmx_h, '@OUTPUT@'],
+        depends: helper_dep,
+        depend_files: [hex_common_py, gen_tcg_h, gen_tcg_hvx_h, gen_tcg_sys_h, gen_tcg_hmx_h],
+        command: [python, files('gen_idef_parser_funcs.py'), helper_in, '@OUTPUT@']
     )
 
     compiler = meson.get_compiler('c').cmd_array()
@@ -409,13 +412,8 @@ if idef_parser_enabled and ('hexagon-linux-user' in target_dirs or
 
     # Setup input and dependencies for the next step, this depends on whether or
     # not idef-parser is enabled
-    helper_dep = [semantics_generated, idef_generated_tcg_c, idef_generated_tcg]
-    helper_in = [semantics_generated, gen_tcg_h, gen_tcg_hvx_h, gen_tcg_sys_h, gen_tcg_hmx_h, '--idef-parser', idef_generated_list]
-else
-    # Setup input and dependencies for the next step, this depends on whether or
-    # not idef-parser is enabled
-    helper_dep = [semantics_generated]
-    helper_in = [semantics_generated, gen_tcg_h, gen_tcg_hvx_h, gen_tcg_sys_h, gen_tcg_hmx_h]
+    helper_dep += [idef_generated_tcg_c, idef_generated_tcg]
+    helper_in += ['--idef-parser', idef_generated_list]
 endif
 
 #
-- 
2.52.0


