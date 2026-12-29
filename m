Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97DA606A682
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:28:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=Cj+v9MUz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=GD5ekORL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=cJSN11njsbSb6qDs7PalKgliC8mZYwZO2pxnUglSgK8=; b=Cj+v9MUz4zjGIKngzPy6GH
	kkYbhuQFVYx1aMAhOa7x/0exaEcx5Kg7iycbLENwhLnkmtkty3na75fsM/9AoAWT54vGjojrKQffJ
	rZnKg1UN86gPqKlU7WS87Hu0Sq387GQyPN7mcm0VWXnVbP/c9ykAqVvZeBCOX4OBSy7L3wcIgnPCB
	1y/LfxlPTgMtmZlbFz2fq8S8AuxpoOB8tXLELZjSGJINq5jVPPK1PcDnMti//fhD9ivlKi5ts2mN5
	PnI3JgTUNJY9l/fcFgkUU5UPwmCWN4oUjMPg6u2vhLFOoev1p9riyNbmNV2aCzbhLCHX7IBBEfCeD
	lkmggFzjXfdg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibug-0004Pa-Ut; Tue, 29 Dec 2026 13:27:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibue-0004O6-Lu
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:08 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibuZ-0005es-L5
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=cJSN11njsbSb6qDs7PalKgliC8mZYwZO2pxnUglSgK8=; b=GD5ekORL1KxTKLi
 Ols5i+NPwdO5eS8C9+szvcYD+YiZ4M95+fIN+R8R8XvZlUzmlLOO445j37jTCC6Jg32qAI9zLjtSO
 p8aD06onDGSvPJzEfPFVDA2i/CjSk9gv7h1UzAA0LkRO7wYMbqdafbXwOfu5yoOhns9DfJsXCiVir
 4I=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 04/56] tcg: Add more tcg_gen_gvec_*_var() variants
Date: Tue, 29 Dec 2026 19:32:19 +0100
Message-ID: <20261229183312.27880-5-anjo@rev.ng>
In-Reply-To: <20261229183312.27880-1-anjo@rev.ng>
References: <20261229183312.27880-1-anjo@rev.ng>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=94.130.142.21; envelope-from=anjo@rev.ng;
 helo=rev.ng
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, OBFU_UNSUB_UL=1,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

These are necessary for the vector output of helper-to-tcg which needs
to support non-env vectors in system mode.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 include/tcg/tcg-op-gvec-common.h |  47 +++++
 tcg/tcg-op-gvec.c                | 289 ++++++++++++++++++++++---------
 2 files changed, 255 insertions(+), 81 deletions(-)

diff --git a/include/tcg/tcg-op-gvec-common.h b/include/tcg/tcg-op-gvec-common.h
index 6d3c2bae57..e60a6889c0 100644
--- a/include/tcg/tcg-op-gvec-common.h
+++ b/include/tcg/tcg-op-gvec-common.h
@@ -277,6 +277,16 @@ void tcg_gen_gvec_3i(uint32_t dofs, uint32_t aofs, uint32_t bofs,
 
 /*
  * Depending on op->write_aofs, expand
+ *     (dbase+dofs) = op(abase+aofs, bbase+bofs, cbase+cofs)
+ * or
+ *     (dbase+dofs), (abase+aofs) = op(abase+aofs, bbase+bofs, cbase+cofs)
+ */
+void tcg_gen_gvec_4_var(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase,
+                        uint32_t aofs, TCGv_ptr bbase, uint32_t bofs,
+                        TCGv_ptr cbase, uint32_t cofs, uint32_t oprsz,
+                        uint32_t maxsz, const GVecGen4 *g);
+/*
+ * Similarly, expand
  *     (env+dofs) = op(env+aofs, env+bofs, env+cofs)
  * or
  *     (env+dofs), (env+aofs) = op(env+aofs, env+bofs, env+cofs)
@@ -324,6 +334,19 @@ void tcg_gen_gvec_mul_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
                           TCGv_ptr bbase, uint32_t bofs,
                           uint32_t oprsz, uint32_t maxsz);
 
+void tcg_gen_gvec_adds_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, TCGv_i64 c,
+                           uint32_t oprsz, uint32_t maxsz);
+void tcg_gen_gvec_subs_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, TCGv_i64 c,
+                           uint32_t oprsz, uint32_t maxsz);
+void tcg_gen_gvec_muls_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, TCGv_i64 c,
+                           uint32_t oprsz, uint32_t maxsz);
+void tcg_gen_gvec_addi_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, int64_t c,
+                           uint32_t oprsz, uint32_t maxsz);
+
 void tcg_gen_gvec_add(unsigned vece, uint32_t dofs, uint32_t aofs,
                       uint32_t bofs, uint32_t oprsz, uint32_t maxsz);
 void tcg_gen_gvec_sub(unsigned vece, uint32_t dofs, uint32_t aofs,
@@ -417,6 +440,12 @@ void tcg_gen_gvec_orc_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
                           TCGv_ptr abase, uint32_t aofs,
                           TCGv_ptr bbase, uint32_t bofs,
                           uint32_t oprsz, uint32_t maxsz);
+void tcg_gen_gvec_andi_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, int64_t c,
+                           uint32_t oprsz, uint32_t maxsz);
+void tcg_gen_gvec_xori_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, int64_t c,
+                           uint32_t oprsz, uint32_t maxsz);
 
 void tcg_gen_gvec_and(unsigned vece, uint32_t dofs, uint32_t aofs,
                       uint32_t bofs, uint32_t oprsz, uint32_t maxsz);
@@ -464,9 +493,14 @@ void tcg_gen_gvec_dup_imm_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
                               uint32_t oprsz, uint32_t maxsz, uint64_t imm);
 void tcg_gen_gvec_dup_i32_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
                               uint32_t oprsz, uint32_t maxsz, TCGv_i32 in);
+void tcg_gen_gvec_dup_i64_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                              uint32_t oprsz, uint32_t maxsz, TCGv_i64 in);
 
 void tcg_gen_gvec_shli(unsigned vece, uint32_t dofs, uint32_t aofs,
                        int64_t shift, uint32_t oprsz, uint32_t maxsz);
+void tcg_gen_gvec_shli_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, int64_t shift,
+                           uint32_t oprsz, uint32_t maxsz);
 void tcg_gen_gvec_shri_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
                            TCGv_ptr abase, uint32_t aofs,
                            int64_t shift, uint32_t oprsz, uint32_t maxsz);
@@ -517,6 +551,15 @@ void tcg_gen_gvec_rotlv(unsigned vece, uint32_t dofs, uint32_t aofs,
                         uint32_t bofs, uint32_t oprsz, uint32_t maxsz);
 void tcg_gen_gvec_rotrv(unsigned vece, uint32_t dofs, uint32_t aofs,
                         uint32_t bofs, uint32_t oprsz, uint32_t maxsz);
+void tcg_gen_gvec_shlv_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, TCGv_ptr bbase,
+                           uint32_t bofs, uint32_t oprsz, uint32_t maxsz);
+void tcg_gen_gvec_shrv_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, TCGv_ptr bbase,
+                           uint32_t bofs, uint32_t oprsz, uint32_t maxsz);
+void tcg_gen_gvec_sarv_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, TCGv_ptr bbase,
+                           uint32_t bofs, uint32_t oprsz, uint32_t maxsz);
 
 void tcg_gen_gvec_cmp_var(TCGCond cond, unsigned vece,
                           TCGv_ptr dbase, uint32_t dofs,
@@ -539,6 +582,10 @@ void tcg_gen_gvec_cmps(TCGCond cond, unsigned vece, uint32_t dofs,
 void tcg_gen_gvec_bitsel(unsigned vece, uint32_t dofs, uint32_t aofs,
                          uint32_t bofs, uint32_t cofs,
                          uint32_t oprsz, uint32_t maxsz);
+void tcg_gen_gvec_bitsel_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                             TCGv_ptr abase, uint32_t aofs, TCGv_ptr bbase,
+                             uint32_t bofs, TCGv_ptr cbase, uint32_t cofs,
+                             uint32_t oprsz, uint32_t maxsz);
 
 /*
  * 64-bit vector operations.  Use these when the register has been allocated
diff --git a/tcg/tcg-op-gvec.c b/tcg/tcg-op-gvec.c
index 72abb0a08e..ac09c394a3 100644
--- a/tcg/tcg-op-gvec.c
+++ b/tcg/tcg-op-gvec.c
@@ -223,9 +223,12 @@ void tcg_gen_gvec_3_ool(uint32_t dofs, uint32_t aofs, uint32_t bofs,
 }
 
 /* Generate a call to a gvec-style helper with four vector operands.  */
-void tcg_gen_gvec_4_ool(uint32_t dofs, uint32_t aofs, uint32_t bofs,
-                        uint32_t cofs, uint32_t oprsz, uint32_t maxsz,
-                        int32_t data, gen_helper_gvec_4 *fn)
+static void expand_4_ool(TCGv_ptr dbase, uint32_t dofs,
+                         TCGv_ptr abase, uint32_t aofs,
+                         TCGv_ptr bbase, uint32_t bofs,
+                         TCGv_ptr cbase, uint32_t cofs,
+                         uint32_t oprsz, uint32_t maxsz,
+                         int32_t data, gen_helper_gvec_4 *fn)
 {
     TCGv_ptr a0, a1, a2, a3;
     TCGv_i32 desc = tcg_constant_i32(simd_desc(oprsz, maxsz, data));
@@ -235,10 +238,10 @@ void tcg_gen_gvec_4_ool(uint32_t dofs, uint32_t aofs, uint32_t bofs,
     a2 = tcg_temp_ebb_new_ptr();
     a3 = tcg_temp_ebb_new_ptr();
 
-    tcg_gen_addi_ptr(a0, tcg_env, dofs);
-    tcg_gen_addi_ptr(a1, tcg_env, aofs);
-    tcg_gen_addi_ptr(a2, tcg_env, bofs);
-    tcg_gen_addi_ptr(a3, tcg_env, cofs);
+    tcg_gen_addi_ptr(a0, dbase, dofs);
+    tcg_gen_addi_ptr(a1, abase, aofs);
+    tcg_gen_addi_ptr(a2, bbase, bofs);
+    tcg_gen_addi_ptr(a3, cbase, cofs);
 
     fn(a0, a1, a2, a3, desc);
 
@@ -248,6 +251,14 @@ void tcg_gen_gvec_4_ool(uint32_t dofs, uint32_t aofs, uint32_t bofs,
     tcg_temp_free_ptr(a3);
 }
 
+void tcg_gen_gvec_4_ool(uint32_t dofs, uint32_t aofs, uint32_t bofs,
+                        uint32_t cofs, uint32_t oprsz, uint32_t maxsz,
+                        int32_t data, gen_helper_gvec_4 *fn)
+{
+    expand_4_ool(tcg_env, dofs, tcg_env, aofs, tcg_env, bofs, tcg_env, cofs,
+                 oprsz, maxsz, data, fn);
+}
+
 /* Generate a call to a gvec-style helper with five vector operands.  */
 void tcg_gen_gvec_5_ool(uint32_t dofs, uint32_t aofs, uint32_t bofs,
                         uint32_t cofs, uint32_t xofs, uint32_t oprsz,
@@ -827,8 +838,11 @@ static void expand_3i_i32(uint32_t dofs, uint32_t aofs, uint32_t bofs,
 }
 
 /* Expand OPSZ bytes worth of three-operand operations using i32 elements.  */
-static void expand_4_i32(uint32_t dofs, uint32_t aofs, uint32_t bofs,
-                         uint32_t cofs, uint32_t oprsz, bool write_aofs,
+static void expand_4_i32(TCGv_ptr dbase, uint32_t dofs,
+                         TCGv_ptr abase, uint32_t aofs,
+                         TCGv_ptr bbase, uint32_t bofs,
+                         TCGv_ptr cbase, uint32_t cofs,
+                         uint32_t oprsz, bool write_aofs,
                          void (*fni)(TCGv_i32, TCGv_i32, TCGv_i32, TCGv_i32))
 {
     TCGv_i32 t0 = tcg_temp_new_i32();
@@ -838,13 +852,13 @@ static void expand_4_i32(uint32_t dofs, uint32_t aofs, uint32_t bofs,
     uint32_t i;
 
     for (i = 0; i < oprsz; i += 4) {
-        tcg_gen_ld_i32(t1, tcg_env, aofs + i);
-        tcg_gen_ld_i32(t2, tcg_env, bofs + i);
-        tcg_gen_ld_i32(t3, tcg_env, cofs + i);
+        tcg_gen_ld_i32(t1, abase, aofs + i);
+        tcg_gen_ld_i32(t2, bbase, bofs + i);
+        tcg_gen_ld_i32(t3, cbase, cofs + i);
         fni(t0, t1, t2, t3);
-        tcg_gen_st_i32(t0, tcg_env, dofs + i);
+        tcg_gen_st_i32(t0, dbase, dofs + i);
         if (write_aofs) {
-            tcg_gen_st_i32(t1, tcg_env, aofs + i);
+            tcg_gen_st_i32(t1, abase, aofs + i);
         }
     }
     tcg_temp_free_i32(t3);
@@ -995,8 +1009,11 @@ static void expand_3i_i64(uint32_t dofs, uint32_t aofs, uint32_t bofs,
 }
 
 /* Expand OPSZ bytes worth of three-operand operations using i64 elements.  */
-static void expand_4_i64(uint32_t dofs, uint32_t aofs, uint32_t bofs,
-                         uint32_t cofs, uint32_t oprsz, bool write_aofs,
+static void expand_4_i64(TCGv_ptr dbase, uint32_t dofs,
+                         TCGv_ptr abase, uint32_t aofs,
+                         TCGv_ptr bbase, uint32_t bofs,
+                         TCGv_ptr cbase, uint32_t cofs,
+                         uint32_t oprsz, bool write_aofs,
                          void (*fni)(TCGv_i64, TCGv_i64, TCGv_i64, TCGv_i64))
 {
     TCGv_i64 t0 = tcg_temp_new_i64();
@@ -1006,13 +1023,13 @@ static void expand_4_i64(uint32_t dofs, uint32_t aofs, uint32_t bofs,
     uint32_t i;
 
     for (i = 0; i < oprsz; i += 8) {
-        tcg_gen_ld_i64(t1, tcg_env, aofs + i);
-        tcg_gen_ld_i64(t2, tcg_env, bofs + i);
-        tcg_gen_ld_i64(t3, tcg_env, cofs + i);
+        tcg_gen_ld_i64(t1, abase, aofs + i);
+        tcg_gen_ld_i64(t2, bbase, bofs + i);
+        tcg_gen_ld_i64(t3, cbase, cofs + i);
         fni(t0, t1, t2, t3);
-        tcg_gen_st_i64(t0, tcg_env, dofs + i);
+        tcg_gen_st_i64(t0, dbase, dofs + i);
         if (write_aofs) {
-            tcg_gen_st_i64(t1, tcg_env, aofs + i);
+            tcg_gen_st_i64(t1, abase, aofs + i);
         }
     }
     tcg_temp_free_i64(t3);
@@ -1158,9 +1175,13 @@ static void expand_3i_vec(unsigned vece, uint32_t dofs, uint32_t aofs,
 }
 
 /* Expand OPSZ bytes worth of four-operand operations using host vectors.  */
-static void expand_4_vec(unsigned vece, uint32_t dofs, uint32_t aofs,
-                         uint32_t bofs, uint32_t cofs, uint32_t oprsz,
-                         uint32_t tysz, TCGType type, bool write_aofs,
+static void expand_4_vec(unsigned vece,
+                         TCGv_ptr dbase, uint32_t dofs,
+                         TCGv_ptr abase, uint32_t aofs,
+                         TCGv_ptr bbase, uint32_t bofs,
+                         TCGv_ptr cbase, uint32_t cofs,
+                         uint32_t oprsz, uint32_t tysz,
+                         TCGType type, bool write_aofs,
                          void (*fni)(unsigned, TCGv_vec, TCGv_vec,
                                      TCGv_vec, TCGv_vec))
 {
@@ -1170,13 +1191,13 @@ static void expand_4_vec(unsigned vece, uint32_t dofs, uint32_t aofs,
         TCGv_vec t2 = tcg_temp_new_vec(type);
         TCGv_vec t3 = tcg_temp_new_vec(type);
 
-        tcg_gen_ld_vec(t1, tcg_env, aofs + i);
-        tcg_gen_ld_vec(t2, tcg_env, bofs + i);
-        tcg_gen_ld_vec(t3, tcg_env, cofs + i);
+        tcg_gen_ld_vec(t1, abase, aofs + i);
+        tcg_gen_ld_vec(t2, bbase, bofs + i);
+        tcg_gen_ld_vec(t3, cbase, cofs + i);
         fni(vece, t0, t1, t2, t3);
-        tcg_gen_st_vec(t0, tcg_env, dofs + i);
+        tcg_gen_st_vec(t0, dbase, dofs + i);
         if (write_aofs) {
-            tcg_gen_st_vec(t1, tcg_env, aofs + i);
+            tcg_gen_st_vec(t1, abase, aofs + i);
         }
     }
 }
@@ -1597,8 +1618,10 @@ void tcg_gen_gvec_3i(uint32_t dofs, uint32_t aofs, uint32_t bofs,
 }
 
 /* Expand a vector four-operand operation.  */
-void tcg_gen_gvec_4(uint32_t dofs, uint32_t aofs, uint32_t bofs, uint32_t cofs,
-                    uint32_t oprsz, uint32_t maxsz, const GVecGen4 *g)
+void tcg_gen_gvec_4_var(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase,
+                        uint32_t aofs, TCGv_ptr bbase, uint32_t bofs,
+                        TCGv_ptr cbase, uint32_t cofs, uint32_t oprsz,
+                        uint32_t maxsz, const GVecGen4 *g)
 {
     const TCGOpcode *this_list = g->opt_opc ? : vecop_list_empty;
     const TCGOpcode *hold_list = tcg_swap_vecop_list(this_list);
@@ -1606,8 +1629,8 @@ void tcg_gen_gvec_4(uint32_t dofs, uint32_t aofs, uint32_t bofs, uint32_t cofs,
     uint32_t some;
 
     check_size_align(oprsz, maxsz, dofs | aofs | bofs | cofs);
-    check_overlap_4(tcg_env, dofs, tcg_env, aofs,
-                    tcg_env, bofs, tcg_env, cofs, maxsz);
+    check_overlap_4(dbase, dofs, abase, aofs,
+                    bbase, bofs, cbase, cofs, maxsz);
 
     type = 0;
     if (g->fniv) {
@@ -1620,8 +1643,9 @@ void tcg_gen_gvec_4(uint32_t dofs, uint32_t aofs, uint32_t bofs, uint32_t cofs,
          * that e.g. size == 80 would be expanded with 2x32 + 1x16.
          */
         some = QEMU_ALIGN_DOWN(oprsz, 32);
-        expand_4_vec(g->vece, dofs, aofs, bofs, cofs, some,
-                     32, TCG_TYPE_V256, g->write_aofs, g->fniv);
+        expand_4_vec(g->vece, dbase, dofs, abase, aofs, bbase, bofs,
+                     cbase, cofs, some, 32, TCG_TYPE_V256, g->write_aofs,
+                     g->fniv);
         if (some == oprsz) {
             break;
         }
@@ -1633,25 +1657,27 @@ void tcg_gen_gvec_4(uint32_t dofs, uint32_t aofs, uint32_t bofs, uint32_t cofs,
         maxsz -= some;
         /* fallthru */
     case TCG_TYPE_V128:
-        expand_4_vec(g->vece, dofs, aofs, bofs, cofs, oprsz,
-                     16, TCG_TYPE_V128, g->write_aofs, g->fniv);
+        expand_4_vec(g->vece, dbase, dofs, abase, aofs, bbase, bofs,
+                     cbase, cofs, oprsz, 16, TCG_TYPE_V128, g->write_aofs,
+                     g->fniv);
         break;
     case TCG_TYPE_V64:
-        expand_4_vec(g->vece, dofs, aofs, bofs, cofs, oprsz,
-                     8, TCG_TYPE_V64, g->write_aofs, g->fniv);
+        expand_4_vec(g->vece, dbase, dofs, abase, aofs, bbase, bofs,
+                     cbase, cofs, oprsz, 8, TCG_TYPE_V64, g->write_aofs,
+                     g->fniv);
         break;
 
     case 0:
         if (g->fni8 && check_size_impl(oprsz, 8)) {
-            expand_4_i64(dofs, aofs, bofs, cofs, oprsz,
-                         g->write_aofs, g->fni8);
+            expand_4_i64(dbase, dofs, abase, aofs, bbase, bofs,
+                         cbase, cofs, oprsz, g->write_aofs, g->fni8);
         } else if (g->fni4 && check_size_impl(oprsz, 4)) {
-            expand_4_i32(dofs, aofs, bofs, cofs, oprsz,
-                         g->write_aofs, g->fni4);
+            expand_4_i32(dbase, dofs, abase, aofs, bbase, bofs,
+                         cbase, cofs, oprsz, g->write_aofs, g->fni4);
         } else {
             assert(g->fno != NULL);
-            tcg_gen_gvec_4_ool(dofs, aofs, bofs, cofs,
-                               oprsz, maxsz, g->data, g->fno);
+            expand_4_ool(dbase, dofs, abase, aofs, bbase, bofs, cbase, cofs,
+                         oprsz, maxsz, g->data, g->fno);
             oprsz = maxsz;
         }
         break;
@@ -1662,10 +1688,17 @@ void tcg_gen_gvec_4(uint32_t dofs, uint32_t aofs, uint32_t bofs, uint32_t cofs,
     tcg_swap_vecop_list(hold_list);
 
     if (oprsz < maxsz) {
-        expand_clr(tcg_env, dofs + oprsz, maxsz - oprsz);
+        expand_clr(dbase, dofs + oprsz, maxsz - oprsz);
     }
 }
 
+void tcg_gen_gvec_4(uint32_t dofs, uint32_t aofs, uint32_t bofs, uint32_t cofs,
+                    uint32_t oprsz, uint32_t maxsz, const GVecGen4 *g)
+{
+    tcg_gen_gvec_4_var(tcg_env, dofs, tcg_env, aofs, tcg_env, bofs, tcg_env,
+                       cofs, oprsz, maxsz, g);
+}
+
 /* Expand a vector four-operand operation.  */
 void tcg_gen_gvec_4i(uint32_t dofs, uint32_t aofs, uint32_t bofs, uint32_t cofs,
                      uint32_t oprsz, uint32_t maxsz, int64_t c,
@@ -1787,12 +1820,18 @@ void tcg_gen_gvec_dup_i32(unsigned vece, uint32_t dofs, uint32_t oprsz,
     tcg_gen_gvec_dup_i32_var(vece, tcg_env, dofs, oprsz, maxsz, in);
 }
 
-void tcg_gen_gvec_dup_i64(unsigned vece, uint32_t dofs, uint32_t oprsz,
-                          uint32_t maxsz, TCGv_i64 in)
+void tcg_gen_gvec_dup_i64_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                              uint32_t oprsz, uint32_t maxsz, TCGv_i64 in)
 {
     check_size_align(oprsz, maxsz, dofs);
     tcg_debug_assert(vece <= MO_64);
-    do_dup(vece, tcg_env, dofs, oprsz, maxsz, NULL, in, 0);
+    do_dup(vece, dbase, dofs, oprsz, maxsz, NULL, in, 0);
+}
+
+void tcg_gen_gvec_dup_i64(unsigned vece, uint32_t dofs, uint32_t oprsz,
+                          uint32_t maxsz, TCGv_i64 in)
+{
+    tcg_gen_gvec_dup_i64_var(vece, tcg_env, dofs, oprsz, maxsz, in);
 }
 
 void tcg_gen_gvec_dup_mem(unsigned vece, uint32_t dofs, uint32_t aofs,
@@ -2058,8 +2097,9 @@ void tcg_gen_gvec_add(unsigned vece, uint32_t dofs, uint32_t aofs,
                          oprsz, maxsz);
 }
 
-void tcg_gen_gvec_adds(unsigned vece, uint32_t dofs, uint32_t aofs,
-                       TCGv_i64 c, uint32_t oprsz, uint32_t maxsz)
+void tcg_gen_gvec_adds_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, TCGv_i64 c,
+                           uint32_t oprsz, uint32_t maxsz)
 {
     static const GVecGen2s g[4] = {
         { .fni8 = tcg_gen_vec_add8_i64,
@@ -2086,20 +2126,34 @@ void tcg_gen_gvec_adds(unsigned vece, uint32_t dofs, uint32_t aofs,
     };
 
     tcg_debug_assert(vece <= MO_64);
-    tcg_gen_gvec_2s(dofs, aofs, oprsz, maxsz, c, &g[vece]);
+    tcg_gen_gvec_2s_var(dbase, dofs, abase, aofs, oprsz, maxsz, c, &g[vece]);
+}
+
+void tcg_gen_gvec_adds(unsigned vece, uint32_t dofs, uint32_t aofs,
+                       TCGv_i64 c, uint32_t oprsz, uint32_t maxsz)
+{
+    tcg_gen_gvec_adds_var(vece, tcg_env, dofs, tcg_env, aofs, c, oprsz, maxsz);
+}
+
+void tcg_gen_gvec_addi_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, int64_t c,
+                           uint32_t oprsz, uint32_t maxsz)
+{
+    TCGv_i64 tmp = tcg_constant_i64(c);
+    tcg_gen_gvec_adds_var(vece, dbase, dofs, abase, aofs, tmp, oprsz, maxsz);
 }
 
 void tcg_gen_gvec_addi(unsigned vece, uint32_t dofs, uint32_t aofs,
                        int64_t c, uint32_t oprsz, uint32_t maxsz)
 {
-    TCGv_i64 tmp = tcg_constant_i64(c);
-    tcg_gen_gvec_adds(vece, dofs, aofs, tmp, oprsz, maxsz);
+    tcg_gen_gvec_addi_var(vece, tcg_env, dofs, tcg_env, aofs, c, oprsz, maxsz);
 }
 
 static const TCGOpcode vecop_list_sub[] = { INDEX_op_sub_vec, 0 };
 
-void tcg_gen_gvec_subs(unsigned vece, uint32_t dofs, uint32_t aofs,
-                       TCGv_i64 c, uint32_t oprsz, uint32_t maxsz)
+void tcg_gen_gvec_subs_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, TCGv_i64 c,
+                           uint32_t oprsz, uint32_t maxsz)
 {
     static const GVecGen2s g[4] = {
         { .fni8 = tcg_gen_vec_sub8_i64,
@@ -2126,7 +2180,13 @@ void tcg_gen_gvec_subs(unsigned vece, uint32_t dofs, uint32_t aofs,
     };
 
     tcg_debug_assert(vece <= MO_64);
-    tcg_gen_gvec_2s(dofs, aofs, oprsz, maxsz, c, &g[vece]);
+    tcg_gen_gvec_2s_var(dbase, dofs, abase, aofs, oprsz, maxsz, c, &g[vece]);
+}
+
+void tcg_gen_gvec_subs(unsigned vece, uint32_t dofs, uint32_t aofs,
+                       TCGv_i64 c, uint32_t oprsz, uint32_t maxsz)
+{
+    tcg_gen_gvec_subs_var(vece, tcg_env, dofs, tcg_env, aofs, c, oprsz, maxsz);
 }
 
 /* Perform a vector subtraction using normal subtraction and a mask.
@@ -2290,8 +2350,9 @@ void tcg_gen_gvec_mul(unsigned vece, uint32_t dofs, uint32_t aofs,
                          oprsz, maxsz);
 }
 
-void tcg_gen_gvec_muls(unsigned vece, uint32_t dofs, uint32_t aofs,
-                       TCGv_i64 c, uint32_t oprsz, uint32_t maxsz)
+void tcg_gen_gvec_muls_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, TCGv_i64 c,
+                           uint32_t oprsz, uint32_t maxsz)
 {
     static const GVecGen2s g[4] = {
         { .fniv = tcg_gen_mul_vec,
@@ -2316,7 +2377,13 @@ void tcg_gen_gvec_muls(unsigned vece, uint32_t dofs, uint32_t aofs,
     };
 
     tcg_debug_assert(vece <= MO_64);
-    tcg_gen_gvec_2s(dofs, aofs, oprsz, maxsz, c, &g[vece]);
+    tcg_gen_gvec_2s_var(dbase, dofs, abase, aofs, oprsz, maxsz, c, &g[vece]);
+}
+
+void tcg_gen_gvec_muls(unsigned vece, uint32_t dofs, uint32_t aofs,
+                       TCGv_i64 c, uint32_t oprsz, uint32_t maxsz)
+{
+    tcg_gen_gvec_muls_var(vece, tcg_env, dofs, tcg_env, aofs, c, oprsz, maxsz);
 }
 
 void tcg_gen_gvec_muli(unsigned vece, uint32_t dofs, uint32_t aofs,
@@ -2988,11 +3055,18 @@ void tcg_gen_gvec_ands(unsigned vece, uint32_t dofs, uint32_t aofs,
     tcg_temp_free_i64(tmp);
 }
 
+void tcg_gen_gvec_andi_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, int64_t c,
+                           uint32_t oprsz, uint32_t maxsz)
+{
+    TCGv_i64 tmp = tcg_constant_i64(dup_const(vece, c));
+    tcg_gen_gvec_2s_var(dbase, dofs, abase, aofs, oprsz, maxsz, tmp, &gop_ands);
+}
+
 void tcg_gen_gvec_andi(unsigned vece, uint32_t dofs, uint32_t aofs,
                        int64_t c, uint32_t oprsz, uint32_t maxsz)
 {
-    TCGv_i64 tmp = tcg_constant_i64(dup_const(vece, c));
-    tcg_gen_gvec_2s(dofs, aofs, oprsz, maxsz, tmp, &gop_ands);
+    tcg_gen_gvec_andi_var(vece, tcg_env, dofs, tcg_env, aofs, c, oprsz, maxsz);
 }
 
 void tcg_gen_gvec_andcs(unsigned vece, uint32_t dofs, uint32_t aofs,
@@ -3029,11 +3103,18 @@ void tcg_gen_gvec_xors(unsigned vece, uint32_t dofs, uint32_t aofs,
     tcg_temp_free_i64(tmp);
 }
 
+void tcg_gen_gvec_xori_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, int64_t c,
+                           uint32_t oprsz, uint32_t maxsz)
+{
+    TCGv_i64 tmp = tcg_constant_i64(dup_const(vece, c));
+    tcg_gen_gvec_2s_var(dbase, dofs, abase, aofs, oprsz, maxsz, tmp, &gop_xors);
+}
+
 void tcg_gen_gvec_xori(unsigned vece, uint32_t dofs, uint32_t aofs,
                        int64_t c, uint32_t oprsz, uint32_t maxsz)
 {
-    TCGv_i64 tmp = tcg_constant_i64(dup_const(vece, c));
-    tcg_gen_gvec_2s(dofs, aofs, oprsz, maxsz, tmp, &gop_xors);
+    tcg_gen_gvec_xori_var(vece, tcg_env, dofs, tcg_env, aofs, c, oprsz, maxsz);
 }
 
 static const GVecGen2s gop_ors = {
@@ -3088,8 +3169,9 @@ void tcg_gen_vec_shl16i_i32(TCGv_i32 d, TCGv_i32 a, int32_t c)
     tcg_gen_andi_i32(d, d, mask);
 }
 
-void tcg_gen_gvec_shli(unsigned vece, uint32_t dofs, uint32_t aofs,
-                       int64_t shift, uint32_t oprsz, uint32_t maxsz)
+void tcg_gen_gvec_shli_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, int64_t shift,
+                           uint32_t oprsz, uint32_t maxsz)
 {
     static const TCGOpcode vecop_list[] = { INDEX_op_shli_vec, 0 };
     static const GVecGen2i g[4] = {
@@ -3119,12 +3201,20 @@ void tcg_gen_gvec_shli(unsigned vece, uint32_t dofs, uint32_t aofs,
     tcg_debug_assert(vece <= MO_64);
     tcg_debug_assert(shift >= 0 && shift < (8 << vece));
     if (shift == 0) {
-        tcg_gen_gvec_mov(vece, dofs, aofs, oprsz, maxsz);
+        tcg_gen_gvec_mov_var(vece, dbase, dofs, abase, aofs, oprsz, maxsz);
     } else {
-        tcg_gen_gvec_2i(dofs, aofs, oprsz, maxsz, shift, &g[vece]);
+        tcg_gen_gvec_2i_var(dbase, dofs, abase, aofs, oprsz, maxsz,
+                            shift, &g[vece]);
     }
 }
 
+void tcg_gen_gvec_shli(unsigned vece, uint32_t dofs, uint32_t aofs,
+                       int64_t shift, uint32_t oprsz, uint32_t maxsz)
+{
+    tcg_gen_gvec_shli_var(vece, tcg_env, dofs, tcg_env, aofs,
+                          shift, oprsz, maxsz);
+}
+
 void tcg_gen_vec_shr8i_i64(TCGv_i64 d, TCGv_i64 a, int64_t c)
 {
     uint64_t mask = dup_const(MO_8, 0xff >> c);
@@ -3686,8 +3776,9 @@ static void tcg_gen_shl_mod_i64(TCGv_i64 d, TCGv_i64 a, TCGv_i64 b)
     tcg_temp_free_i64(t);
 }
 
-void tcg_gen_gvec_shlv(unsigned vece, uint32_t dofs, uint32_t aofs,
-                       uint32_t bofs, uint32_t oprsz, uint32_t maxsz)
+void tcg_gen_gvec_shlv_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, TCGv_ptr bbase,
+                           uint32_t bofs, uint32_t oprsz, uint32_t maxsz)
 {
     static const TCGOpcode vecop_list[] = { INDEX_op_shlv_vec, 0 };
     static const GVecGen3 g[4] = {
@@ -3713,7 +3804,15 @@ void tcg_gen_gvec_shlv(unsigned vece, uint32_t dofs, uint32_t aofs,
     };
 
     tcg_debug_assert(vece <= MO_64);
-    tcg_gen_gvec_3(dofs, aofs, bofs, oprsz, maxsz, &g[vece]);
+    tcg_gen_gvec_3_var(dbase, dofs, abase, aofs, bbase, bofs, oprsz, maxsz,
+                       &g[vece]);
+}
+
+void tcg_gen_gvec_shlv(unsigned vece, uint32_t dofs, uint32_t aofs,
+                       uint32_t bofs, uint32_t oprsz, uint32_t maxsz)
+{
+    tcg_gen_gvec_shlv_var(vece, tcg_env, dofs, tcg_env, aofs, tcg_env, bofs,
+                          oprsz, maxsz);
 }
 
 /*
@@ -3749,8 +3848,9 @@ static void tcg_gen_shr_mod_i64(TCGv_i64 d, TCGv_i64 a, TCGv_i64 b)
     tcg_temp_free_i64(t);
 }
 
-void tcg_gen_gvec_shrv(unsigned vece, uint32_t dofs, uint32_t aofs,
-                       uint32_t bofs, uint32_t oprsz, uint32_t maxsz)
+void tcg_gen_gvec_shrv_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, TCGv_ptr bbase,
+                           uint32_t bofs, uint32_t oprsz, uint32_t maxsz)
 {
     static const TCGOpcode vecop_list[] = { INDEX_op_shrv_vec, 0 };
     static const GVecGen3 g[4] = {
@@ -3776,7 +3876,15 @@ void tcg_gen_gvec_shrv(unsigned vece, uint32_t dofs, uint32_t aofs,
     };
 
     tcg_debug_assert(vece <= MO_64);
-    tcg_gen_gvec_3(dofs, aofs, bofs, oprsz, maxsz, &g[vece]);
+    tcg_gen_gvec_3_var(dbase, dofs, abase, aofs, bbase, bofs, oprsz, maxsz,
+                       &g[vece]);
+}
+
+void tcg_gen_gvec_shrv(unsigned vece, uint32_t dofs, uint32_t aofs,
+                       uint32_t bofs, uint32_t oprsz, uint32_t maxsz)
+{
+    tcg_gen_gvec_shrv_var(vece, tcg_env, dofs, tcg_env, aofs, tcg_env, bofs,
+                          oprsz, maxsz);
 }
 
 /*
@@ -3812,8 +3920,9 @@ static void tcg_gen_sar_mod_i64(TCGv_i64 d, TCGv_i64 a, TCGv_i64 b)
     tcg_temp_free_i64(t);
 }
 
-void tcg_gen_gvec_sarv(unsigned vece, uint32_t dofs, uint32_t aofs,
-                       uint32_t bofs, uint32_t oprsz, uint32_t maxsz)
+void tcg_gen_gvec_sarv_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                           TCGv_ptr abase, uint32_t aofs, TCGv_ptr bbase,
+                           uint32_t bofs, uint32_t oprsz, uint32_t maxsz)
 {
     static const TCGOpcode vecop_list[] = { INDEX_op_sarv_vec, 0 };
     static const GVecGen3 g[4] = {
@@ -3839,7 +3948,15 @@ void tcg_gen_gvec_sarv(unsigned vece, uint32_t dofs, uint32_t aofs,
     };
 
     tcg_debug_assert(vece <= MO_64);
-    tcg_gen_gvec_3(dofs, aofs, bofs, oprsz, maxsz, &g[vece]);
+    tcg_gen_gvec_3_var(dbase, dofs, abase, aofs, bbase, bofs, oprsz, maxsz,
+                       &g[vece]);
+}
+
+void tcg_gen_gvec_sarv(unsigned vece, uint32_t dofs, uint32_t aofs,
+                       uint32_t bofs, uint32_t oprsz, uint32_t maxsz)
+{
+    tcg_gen_gvec_sarv_var(vece, tcg_env, dofs, tcg_env, aofs, tcg_env, bofs,
+                          oprsz, maxsz);
 }
 
 /*
@@ -4306,9 +4423,10 @@ static void tcg_gen_bitsel_i64(TCGv_i64 d, TCGv_i64 a, TCGv_i64 b, TCGv_i64 c)
     tcg_temp_free_i64(t);
 }
 
-void tcg_gen_gvec_bitsel(unsigned vece, uint32_t dofs, uint32_t aofs,
-                         uint32_t bofs, uint32_t cofs,
-                         uint32_t oprsz, uint32_t maxsz)
+void tcg_gen_gvec_bitsel_var(unsigned vece, TCGv_ptr dbase, uint32_t dofs,
+                             TCGv_ptr abase, uint32_t aofs, TCGv_ptr bbase,
+                             uint32_t bofs, TCGv_ptr cbase, uint32_t cofs,
+                             uint32_t oprsz, uint32_t maxsz)
 {
     static const GVecGen4 g = {
         .fni8 = tcg_gen_bitsel_i64,
@@ -4316,5 +4434,14 @@ void tcg_gen_gvec_bitsel(unsigned vece, uint32_t dofs, uint32_t aofs,
         .fno = gen_helper_gvec_bitsel,
     };
 
-    tcg_gen_gvec_4(dofs, aofs, bofs, cofs, oprsz, maxsz, &g);
+    tcg_gen_gvec_4_var(dbase, dofs, abase, aofs, bbase, bofs, cbase, cofs,
+                       oprsz, maxsz, &g);
+}
+
+void tcg_gen_gvec_bitsel(unsigned vece, uint32_t dofs, uint32_t aofs,
+                         uint32_t bofs, uint32_t cofs,
+                         uint32_t oprsz, uint32_t maxsz)
+{
+    tcg_gen_gvec_bitsel_var(vece, tcg_env, dofs, tcg_env, aofs, tcg_env, bofs,
+                            tcg_env, cofs, oprsz, maxsz);
 }
-- 
2.52.0


