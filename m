Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D13F606A699
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=fUAv+9rf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiJWo-0004Ff-Lm; Mon, 28 Dec 2026 17:49:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiJWm-0004FS-W8
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 17:49:17 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiJWk-0000kI-MW
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 17:49:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798498152; bh=CODkAvsHZahXL/k5xOVe/Sleli4/3jHitU5V3DpAJ58=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=fUAv+9rffn5Mf9gOy9aBHY9KgCW7LMrztaAjfE9HEiLKYbQPxnJxFQrwkDn7MNElD
 heOxNKOlZHEXEY5iFMb4Yw/4MahlpVhcDCdEHFjOphvzAD9ZvKzvyXnzvXNdttAA7a
 SeLOJf6MW0S7FMcu+yrpnuIQj9xH7xLen6i2F88I=
Received: by be1-6.in.mailobj.net [192.168.91.16] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 28 Dec 2026 23:49:12 +0100 (CET)
X-EA-Auth: e9aT0LmNLcDLoTrMs7U2oTw7Ff469OnmjthTFNZNmhO3PZ/UQGNMvF+jouRe36JdRoFa63SFtEYRcIw2//r+rGL7U7PxUfUk
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: "Edgar E . Iglesias" <edgar.iglesias@amd.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Luc Michel <luc.michel@amd.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v3 3/6] target/microblaze: Pass reversed accesses as MO_BSWAP
Date: Mon, 28 Dec 2026 23:48:54 +0100
Message-ID: <20261228224857.9572-4-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261228224857.9572-1-philmd@mailo.com>
References: <20261228224857.9572-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.11; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

do_load() and do_store() took a @rev boolean only to toggle
MO_BSWAP. Let callers set MO_BSWAP in the MemOp instead, and
XOR it with the target endianness. TCG ignores MO_BSWAP on
byte accesses. No functional change intended.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 target/microblaze/translate.c | 90 ++++++++++++++---------------------
 1 file changed, 36 insertions(+), 54 deletions(-)

diff --git a/target/microblaze/translate.c b/target/microblaze/translate.c
index 5f396349b24a..0ce0e7186178 100644
--- a/target/microblaze/translate.c
+++ b/target/microblaze/translate.c
@@ -704,30 +704,21 @@ static inline MemOp mo_endian(DisasContext *dc)
 }
 
 static bool do_load(DisasContext *dc, int rd, TCGv_i32 addr, MemOp mop,
-                    int mem_index, bool rev)
+                    int mem_index)
 {
     MemOp size = mop & MO_SIZE;
 
-    mop |= mo_endian(dc);
+    /* Reverse instructions also reverse the address within the word. */
+    if ((mop & MO_BSWAP) && size < MO_32) {
+        TCGv_i32 new_addr = tcg_temp_new_i32();
 
-    /*
-     * When doing reverse accesses we need to do two things.
-     *
-     * 1. Reverse the address wrt endianness.
-     * 2. Byteswap the data lanes on the way back into the CPU core.
-     */
-    if (rev) {
-        if (size > MO_8) {
-            mop ^= MO_BSWAP;
-        }
-        if (size < MO_32) {
-            TCGv_i32 new_addr = tcg_temp_new_i32();
-
-            tcg_gen_xori_i32(new_addr, addr, 3 - size);
-            addr = new_addr;
-        }
+        tcg_gen_xori_i32(new_addr, addr, 3 - size);
+        addr = new_addr;
     }
 
+    /* Convert instruction-relative reversal to host-relative byte order. */
+    mop ^= mo_endian(dc);
+
     /*
      * For system mode, enforce alignment if the cpu configuration
      * requires it.  For user-mode, the Linux kernel will have fixed up
@@ -749,13 +740,13 @@ static bool do_load(DisasContext *dc, int rd, TCGv_i32 addr, MemOp mop,
 static bool trans_lbu(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_load(dc, arg->rd, addr, MO_UB, dc->mem_index, false);
+    return do_load(dc, arg->rd, addr, MO_UB, dc->mem_index);
 }
 
 static bool trans_lbur(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_load(dc, arg->rd, addr, MO_UB, dc->mem_index, true);
+    return do_load(dc, arg->rd, addr, MO_UB | MO_BSWAP, dc->mem_index);
 }
 
 static bool trans_lbuea(DisasContext *dc, arg_typea *arg)
@@ -775,19 +766,19 @@ static bool trans_lbuea(DisasContext *dc, arg_typea *arg)
 static bool trans_lbui(DisasContext *dc, arg_typeb *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typeb(dc, arg->ra, arg->imm);
-    return do_load(dc, arg->rd, addr, MO_UB, dc->mem_index, false);
+    return do_load(dc, arg->rd, addr, MO_UB, dc->mem_index);
 }
 
 static bool trans_lhu(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_load(dc, arg->rd, addr, MO_UW, dc->mem_index, false);
+    return do_load(dc, arg->rd, addr, MO_UW, dc->mem_index);
 }
 
 static bool trans_lhur(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_load(dc, arg->rd, addr, MO_UW, dc->mem_index, true);
+    return do_load(dc, arg->rd, addr, MO_UW | MO_BSWAP, dc->mem_index);
 }
 
 static bool trans_lhuea(DisasContext *dc, arg_typea *arg)
@@ -809,19 +800,19 @@ static bool trans_lhuea(DisasContext *dc, arg_typea *arg)
 static bool trans_lhui(DisasContext *dc, arg_typeb *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typeb(dc, arg->ra, arg->imm);
-    return do_load(dc, arg->rd, addr, MO_UW, dc->mem_index, false);
+    return do_load(dc, arg->rd, addr, MO_UW, dc->mem_index);
 }
 
 static bool trans_lw(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_load(dc, arg->rd, addr, MO_UL, dc->mem_index, false);
+    return do_load(dc, arg->rd, addr, MO_UL, dc->mem_index);
 }
 
 static bool trans_lwr(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_load(dc, arg->rd, addr, MO_UL, dc->mem_index, true);
+    return do_load(dc, arg->rd, addr, MO_UL | MO_BSWAP, dc->mem_index);
 }
 
 static bool trans_lwea(DisasContext *dc, arg_typea *arg)
@@ -843,7 +834,7 @@ static bool trans_lwea(DisasContext *dc, arg_typea *arg)
 static bool trans_lwi(DisasContext *dc, arg_typeb *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typeb(dc, arg->ra, arg->imm);
-    return do_load(dc, arg->rd, addr, MO_UL, dc->mem_index, false);
+    return do_load(dc, arg->rd, addr, MO_UL, dc->mem_index);
 }
 
 static bool trans_lwx(DisasContext *dc, arg_typea *arg)
@@ -867,30 +858,21 @@ static bool trans_lwx(DisasContext *dc, arg_typea *arg)
 }
 
 static bool do_store(DisasContext *dc, int rd, TCGv_i32 addr, MemOp mop,
-                     int mem_index, bool rev)
+                     int mem_index)
 {
     MemOp size = mop & MO_SIZE;
 
-    mop |= mo_endian(dc);
+    /* Reverse instructions also reverse the address within the word. */
+    if ((mop & MO_BSWAP) && size < MO_32) {
+        TCGv_i32 new_addr = tcg_temp_new_i32();
 
-    /*
-     * When doing reverse accesses we need to do two things.
-     *
-     * 1. Reverse the address wrt endianness.
-     * 2. Byteswap the data lanes on the way back into the CPU core.
-     */
-    if (rev) {
-        if (size > MO_8) {
-            mop ^= MO_BSWAP;
-        }
-        if (size < MO_32) {
-            TCGv_i32 new_addr = tcg_temp_new_i32();
-
-            tcg_gen_xori_i32(new_addr, addr, 3 - size);
-            addr = new_addr;
-        }
+        tcg_gen_xori_i32(new_addr, addr, 3 - size);
+        addr = new_addr;
     }
 
+    /* Convert instruction-relative reversal to host-relative byte order. */
+    mop ^= mo_endian(dc);
+
     /*
      * For system mode, enforce alignment if the cpu configuration
      * requires it.  For user-mode, the Linux kernel will have fixed up
@@ -912,13 +894,13 @@ static bool do_store(DisasContext *dc, int rd, TCGv_i32 addr, MemOp mop,
 static bool trans_sb(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_store(dc, arg->rd, addr, MO_UB, dc->mem_index, false);
+    return do_store(dc, arg->rd, addr, MO_UB, dc->mem_index);
 }
 
 static bool trans_sbr(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_store(dc, arg->rd, addr, MO_UB, dc->mem_index, true);
+    return do_store(dc, arg->rd, addr, MO_UB | MO_BSWAP, dc->mem_index);
 }
 
 static bool trans_sbea(DisasContext *dc, arg_typea *arg)
@@ -938,19 +920,19 @@ static bool trans_sbea(DisasContext *dc, arg_typea *arg)
 static bool trans_sbi(DisasContext *dc, arg_typeb *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typeb(dc, arg->ra, arg->imm);
-    return do_store(dc, arg->rd, addr, MO_UB, dc->mem_index, false);
+    return do_store(dc, arg->rd, addr, MO_UB, dc->mem_index);
 }
 
 static bool trans_sh(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_store(dc, arg->rd, addr, MO_UW, dc->mem_index, false);
+    return do_store(dc, arg->rd, addr, MO_UW, dc->mem_index);
 }
 
 static bool trans_shr(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_store(dc, arg->rd, addr, MO_UW, dc->mem_index, true);
+    return do_store(dc, arg->rd, addr, MO_UW | MO_BSWAP, dc->mem_index);
 }
 
 static bool trans_shea(DisasContext *dc, arg_typea *arg)
@@ -972,19 +954,19 @@ static bool trans_shea(DisasContext *dc, arg_typea *arg)
 static bool trans_shi(DisasContext *dc, arg_typeb *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typeb(dc, arg->ra, arg->imm);
-    return do_store(dc, arg->rd, addr, MO_UW, dc->mem_index, false);
+    return do_store(dc, arg->rd, addr, MO_UW, dc->mem_index);
 }
 
 static bool trans_sw(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_store(dc, arg->rd, addr, MO_UL, dc->mem_index, false);
+    return do_store(dc, arg->rd, addr, MO_UL, dc->mem_index);
 }
 
 static bool trans_swr(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_store(dc, arg->rd, addr, MO_UL, dc->mem_index, true);
+    return do_store(dc, arg->rd, addr, MO_UL | MO_BSWAP, dc->mem_index);
 }
 
 static bool trans_swea(DisasContext *dc, arg_typea *arg)
@@ -1006,7 +988,7 @@ static bool trans_swea(DisasContext *dc, arg_typea *arg)
 static bool trans_swi(DisasContext *dc, arg_typeb *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typeb(dc, arg->ra, arg->imm);
-    return do_store(dc, arg->rd, addr, MO_UL, dc->mem_index, false);
+    return do_store(dc, arg->rd, addr, MO_UL, dc->mem_index);
 }
 
 static bool trans_swx(DisasContext *dc, arg_typea *arg)
-- 
2.55.0




