Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B8F606A321
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=RhITGsSt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhU2X-0006DI-0R; Sat, 26 Dec 2026 10:50:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhU0k-0007Sz-Ko; Sat, 26 Dec 2026 10:48:57 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhU0a-0006J3-T4; Sat, 26 Dec 2026 10:48:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299551; bh=I93nd4H+f1gtXQyO4SqsKa5vbU7P1Us9pqbtfkqvnrA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=RhITGsStnmhZAHez2bACGIdbl9e/oaV8AAb30upFkmOJooqBNHMmE5ljYvxHK0ewM
 v6OxVGX2mkLpBw37z4Ex1tEKic6ZwngRS9jdZFUVXR4NN9ZYEtDgxfarfBhDzqN9a4
 WKc6V4UZlqLOLTgiOkhpRKAdZMD4WmrvQmf7sQndleHj7bPQVph9CdryMWISis28Hq
 +sxMs03SixjyCEntow9H56ulo0+ZUJAj0CcfnPptpF9yH7LTAHKv+NNZjWK8YTQtri
 gRngs7ylq2X0T/vhfJXTWLJXFTxjEfioFnsn6XMXU6zd+b+cWtSKhUxeaIq9qXTftz
 q5uXtaNes0xSg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 9FCD91F63CC;
 Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 9D86E4802BD;
 Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id C5863107AEB; Sat, 26 Dec 2026 18:39:10 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Dominic P <gcc@gcc.dp11.uk>,
 Peter Maydell <peter.maydell@linaro.org>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 75/97] target/arm: Check element alignment for MVE
 VLD2/VLD4/VST2/VST4
Date: Sat, 26 Dec 2026 18:38:23 +0300
Message-ID: <20261226153849.1140905-19-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-11.1.5-20261226183742@cover.tls.msk.ru>
References: <qemu-stable-11.1.5-20261226183742@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dominic P <gcc@gcc.dp11.uk>

VLD2, VLD4,VST2,VST4 only require alignment based on size, not 32bits.
This patch fixes this and matches the documentation.

Cc: qemu-stable@nongnu.org
Fixes: a7498d625fb1 ("target/arm: Fix VLD4 helper load alignment checks")
Fixes: 26aa0e36bfdb ("target/arm: Fix VLD2 helper load alignment checks")
Fixes: 28b3745991ad ("target/arm: Fix VST4 helper store alignment checks")
Fixes: c9bc9f57ffba ("target/arm: Fix VST2 helper store alignment checks")
AI-used-for: code
Signed-off-by: Dominic P <gcc@gcc.dp11.uk>
Message-id: 20261216.qemu-mve-align-1-gcc@gcc.dp11.uk
[PMM: added comment update]
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
(cherry picked from commit 925a80318cd95cc95f61e4499bfaa657350d1b0a)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/target/arm/tcg/mve_helper.c b/target/arm/tcg/mve_helper.c
index 09ae2334167..1d48ea5c019 100644
--- a/target/arm/tcg/mve_helper.c
+++ b/target/arm/tcg/mve_helper.c
@@ -403,7 +403,8 @@ DO_VSTR64_SG(vstrd_sg_wb_ud, ADDR_ADD, true)
  *
  * The pseudocode implements these insns with multiple memory accesses
  * of the element size, but rules R_VVVG and R_FXDM permit us to make
- * one 32-bit memory access per beat.
+ * one 32-bit memory access per beat. Note that the alignment requirement
+ * remains that of the element size.
  */
 #define DO_VLD4B(OP, O1, O2, O3, O4)                                    \
     void HELPER(mve_##OP)(CPUARMState *env, uint32_t qnidx,             \
@@ -414,7 +415,7 @@ DO_VSTR64_SG(vstrd_sg_wb_ud, ADDR_ADD, true)
         static const uint8_t off[4] = { O1, O2, O3, O4 };               \
         uint32_t addr, data;                                            \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL,            \
                                      mmu_idx);                          \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
@@ -441,8 +442,8 @@ DO_VSTR64_SG(vstrd_sg_wb_ud, ADDR_ADD, true)
         int y; /* y counts 0 2 0 2 */                                   \
         uint16_t *qd;                                                   \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
-                                     mmu_idx);                          \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL |           \
+                                     MO_ALIGN_2, mmu_idx);              \
         for (beat = 0, y = 0; beat < 4; beat++, mask >>= 4, y ^= 2) {   \
             if ((mask & 1) == 0) {                                      \
                 /* ECI says skip this beat */                           \
@@ -509,7 +510,7 @@ DO_VLD4W(vld43w, 6, 7, 8, 9)
         uint32_t addr, data;                                            \
         uint8_t *qd;                                                    \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL,            \
                                      mmu_idx);                          \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
@@ -536,8 +537,8 @@ DO_VLD4W(vld43w, 6, 7, 8, 9)
         int e;                                                          \
         uint16_t *qd;                                                   \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
-                                     mmu_idx);                          \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL |           \
+                                     MO_ALIGN_2, mmu_idx);              \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
                 /* ECI says skip this beat */                           \
@@ -594,7 +595,7 @@ DO_VLD2W(vld21w, 8, 12, 16, 20)
         static const uint8_t off[4] = { O1, O2, O3, O4 };               \
         uint32_t addr, data;                                            \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL,            \
                                      mmu_idx);                          \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
@@ -622,8 +623,8 @@ DO_VLD2W(vld21w, 8, 12, 16, 20)
         int y; /* y counts 0 2 0 2 */                                   \
         uint16_t *qd;                                                   \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
-                                     mmu_idx);                          \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL |           \
+                                     MO_ALIGN_2, mmu_idx);              \
         for (beat = 0, y = 0; beat < 4; beat++, mask >>= 4, y ^= 2) {   \
             if ((mask & 1) == 0) {                                      \
                 /* ECI says skip this beat */                           \
@@ -689,7 +690,7 @@ DO_VST4W(vst43w, 6, 7, 8, 9)
         uint32_t addr, data;                                            \
         uint8_t *qd;                                                    \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL,            \
                                      mmu_idx);                          \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
@@ -717,8 +718,8 @@ DO_VST4W(vst43w, 6, 7, 8, 9)
         int e;                                                          \
         uint16_t *qd;                                                   \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
-                                     mmu_idx);                          \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL |           \
+                                     MO_ALIGN_2, mmu_idx);              \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
                 /* ECI says skip this beat */                           \
-- 
2.47.3


