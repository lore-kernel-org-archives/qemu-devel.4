Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59EE3606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=fH1jWvf9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=fvmCCmeq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=DiA54sDBm3tZ4HSB9eXSGik+vlVCT9tDxVOFzm7XYO8=; b=fH1jWvf99f0JdiWDfAOMfr
	TR7/oLvBVD5R6qmcerANlqE//iHil6BM36tU2b9ITKoNGJy3+XvazjX4HqmeYFg8MktQdXzgKGb8x
	H6Pc+fYY5Xjjz5ZlbM7VXXottf7fJ3v+51yZK2tZvxoyqubYjpTnohvA94lBg0zeY1O6/biuTbWvF
	rXaMae70Oit/ZEcL8GZGe+dD9vC7Yd0vpoZNh1v09gl3GlNl5DYIcoG4JFl+kfE+tyVBb2CAuHNUy
	rcl5rNKVR2l9yEm474sWBeo2zmFEv5VrNa+B4DPzQe2ZJ8CXEBdieajVT7SRDQet4rMlDJx6Ek493
	/XEM4U0SCrLw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibxH-0007V1-Dc; Tue, 29 Dec 2026 13:29:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvy-0005Kc-Oq
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:31 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvw-0005aP-Rv
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=DiA54sDBm3tZ4HSB9eXSGik+vlVCT9tDxVOFzm7XYO8=; b=fvmCCmeqOFvcS5h
 3fP05Qb3UjE0syhPoiaa15rqvL7OKk/8xfiaMIGHwMd3eGecYsQPum4J3bnqrP8j6oFB3gDqU6lmC
 G1z/zuYXq91B9GXMc3xok5d7S3Nhx5NgsDAdM1q8F9akTkzYfFG5HT3+cAF2nUPhx0sJVB5vzvEG7
 Gs=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 53/56] target/hexagon: Handle CHECK_NOSHUF
Date: Tue, 29 Dec 2026 19:33:08 +0100
Message-ID: <20261229183312.27880-54-anjo@rev.ng>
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

For loads which call CHECK_NOSHUF helpers call

  static void check_noshuf(...)
  {
      if (slot == 0 && pkt_has_scalar_store_s1 &&
          ((env->slot_cancelled & (1 << 1)) == 0)) {
          probe_read(env, vaddr, size, MMU_USER_IDX, ra);
          commit_store(env, 1, ra);
      }
  }

when translated by helper-to-tcg this turns into a tcg_gen_brcond()
around a call to gen_helper_commit_store() since `env->slot_cancelled`
needs to be loaded from env.  We also need to get `ra` or feed 0 and
break recovery from faulting loads.

Instead introduce our own gen_check_noshuf() and use helper-to-tcg's
ability to forward calls to declarations into calls in the emitted
code.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 target/hexagon/op_helper.c | 20 +++++++++++++++++++-
 target/hexagon/translate.c | 28 ++++++++++++++++++++++++++++
 target/hexagon/translate.h |  5 +++++
 3 files changed, 52 insertions(+), 1 deletion(-)

diff --git a/target/hexagon/op_helper.c b/target/hexagon/op_helper.c
index c0883ca9e0..7e03632a6a 100644
--- a/target/hexagon/op_helper.c
+++ b/target/hexagon/op_helper.c
@@ -536,7 +536,6 @@ void HELPER(probe_pkt_scalar_hvx_stores)(CPUHexagonState *env, int mask)
     }
 }
 
-#ifndef CONFIG_HEXAGON_IDEF_PARSER
 /*
  * mem_noshuf
  * Section 5.5 of the Hexagon V67 Programmer's Reference Manual
@@ -544,6 +543,25 @@ void HELPER(probe_pkt_scalar_hvx_stores)(CPUHexagonState *env, int mask)
  * If the load is in slot 0 and there is a store in slot1 (that
  * wasn't cancelled), we have to do the store first.
  */
+#if defined(HELPER_TO_TCG_IR_GEN)
+/*
+ * During IR generation for helper-to-tcg, route check_noshuf() through the
+ * declaration of gen_check_noshuf() below.  This tells helper-to-tcg to
+ * keep the call intact and expect a function (see translate.h)
+ *
+ *   void gen_check_noshuf(DisasContext *ctx, uint32_t pkt_has_scalar_store_s1,
+ *                         uint32_t slot, TCGv vaddr, int size);
+ *
+ * to be present and callable by the emitted TCG code.
+ */
+QEMU_ANNOTATE("helper-to-tcg")
+QEMU_ANNOTATE("immediate: 0, 1, 3")
+QEMU_ANNOTATE("forward-context")
+void gen_check_noshuf(uint32_t pkt_has_scalar_store_s1,
+                      uint32_t slot, target_ulong vaddr, int size);
+#define check_noshuf(env, has_st1, slot, vaddr, size, ra) \
+    gen_check_noshuf(has_st1, slot, vaddr, size)
+#else
 static void check_noshuf(CPUHexagonState *env, bool pkt_has_scalar_store_s1,
                          uint32_t slot, target_ulong vaddr, int size,
                          uintptr_t ra)
diff --git a/target/hexagon/translate.c b/target/hexagon/translate.c
index cb9db480bd..bddeecfc87 100644
--- a/target/hexagon/translate.c
+++ b/target/hexagon/translate.c
@@ -160,6 +160,34 @@ intptr_t ctx_tmp_vreg_off(DisasContext *ctx, int regnum,
     return offset;
 }
 
+#if defined(TARGET_HELPER_TO_TCG) && !defined(HELPER_TO_TCG_IR_GEN)
+/*
+ * Runtime definition of gen_check_noshuf() used by helper-to-tcg.  Calls to
+ * this function are produced by CHECK_NOSHUF in macros.h.
+ */
+void gen_check_noshuf(DisasContext *ctx, uint32_t pkt_has_scalar_store_s1,
+                      uint32_t slot, TCGv vaddr, int size)
+{
+    if (slot == 0 && pkt_has_scalar_store_s1) {
+        bool processed = ctx->s1_store_processed;
+        probe_noshuf_load(vaddr, size, ctx->mem_idx);
+        process_store(ctx, 1);
+        /*
+         * For a predicated load in slot 0, helper-to-tcg will branch around
+         * this point when the predicate is false, meaning the store will not
+         * execute.  Reset s1_store_processed to force the store to execute at
+         * packet commit.  NOTE: this results in the value being stored twice,
+         * which is harmless and matches the behaviour of existing helper
+         * implementation.
+         */
+        g_assert(ctx->insn->slot == 0);
+        if (GET_ATTRIB(ctx->insn->opcode, A_CONDEXEC)) {
+            ctx->s1_store_processed = processed;
+        }
+    }
+}
+#endif
+
 void gen_precise_exception(int cause, uint32_t PC)
 {
     tcg_gen_movi_i32(hex_cause_code, cause);
diff --git a/target/hexagon/translate.h b/target/hexagon/translate.h
index 8167715720..6ba00cb970 100644
--- a/target/hexagon/translate.h
+++ b/target/hexagon/translate.h
@@ -460,4 +460,9 @@ FIELD(PROBE_PKT_SCALAR_HVX_STORES, MMU_IDX,        5, 2)
 
 void gen_framecheck(DisasContext *ctx, TCGv_i32 addr, TCGv_i32 ea);
 
+#if defined(TARGET_HELPER_TO_TCG) && !defined(HELPER_TO_TCG_IR_GEN)
+void gen_check_noshuf(DisasContext *ctx, uint32_t pkt_has_scalar_store_s1,
+                      uint32_t slot, TCGv vaddr, int size);
+#endif
+
 #endif
-- 
2.52.0


