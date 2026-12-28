Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D2F606A696
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=YhsV60KE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiJX0-0004HU-Uz; Mon, 28 Dec 2026 17:49:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiJWz-0004HL-FH
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 17:49:29 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiJWx-0001y3-HS
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 17:49:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798498166; bh=m9zqWiaspw4UC1JiFfYMy90SFB9kwqZO4DzpexckycE=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=YhsV60KEFGjlT/uVq3u0NUmJy/yq4dYRSLVyEGLY3qN4kwxQGf5tL1dQQbwQNPytJ
 Wl2tEHQZHH7HGjzxqi7eQGjCmf+b20BHx7K3Tk2sVfbou2KZfYOuC5lBlVTq2RZS+o
 me+8TRbWh7VTy8/QqWpqvIdxPAE0K0L5nwEiqnHE=
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 28 Dec 2026 23:49:25 +0100 (CET)
X-EA-Auth: a8upViXEiwybK/q6KegLhctuC4RHRSyT+0PPgBSgkBThZYoCvMp2TOrUKYckVG1gaNYvNVoGR4Bzk5U4NeEIOIZHlHErWWhK
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: "Edgar E . Iglesias" <edgar.iglesias@amd.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Luc Michel <luc.michel@amd.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v3 6/6] target/microblaze: Factor reverse_ldst_addr() helper
 out
Date: Mon, 28 Dec 2026 23:48:57 +0100
Message-ID: <20261228224857.9572-7-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261228224857.9572-1-philmd@mailo.com>
References: <20261228224857.9572-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.8; envelope-from=philmd@mailo.com;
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

Move the address reversal from do_load() and do_store() to
compute_ldst_addr_typea(), the only address helper used by
reversed accesses. Pass it a MemOp argument. No functional
change intended.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 target/microblaze/translate.c | 61 +++++++++++++++++------------------
 1 file changed, 29 insertions(+), 32 deletions(-)

diff --git a/target/microblaze/translate.c b/target/microblaze/translate.c
index d14c6c118b64..62fbe907ee36 100644
--- a/target/microblaze/translate.c
+++ b/target/microblaze/translate.c
@@ -607,7 +607,22 @@ static bool trans_wdic(DisasContext *dc, arg_wdic *a)
 DO_TYPEA(xor, false, tcg_gen_xor_i32)
 DO_TYPEBI(xori, false, tcg_gen_xori_i32)
 
-static TCGv_i32 compute_ldst_addr_typea(DisasContext *dc, int ra, int rb)
+static TCGv_i32 reverse_ldst_addr(TCGv_i32 addr, MemOp mop)
+{
+    MemOp size = mop & MO_SIZE;
+
+    /* Only reverse instructions change the address within the word. */
+    if ((mop & MO_BSWAP) && size < MO_32) {
+        TCGv_i32 new_addr = tcg_temp_new_i32();
+
+        tcg_gen_xori_i32(new_addr, addr, 3 - size);
+        return new_addr;
+    }
+    return addr;
+}
+
+static TCGv_i32 compute_ldst_addr_typea(DisasContext *dc, int ra, int rb,
+                                      MemOp mop)
 {
     TCGv_i32 ret;
 
@@ -626,7 +641,7 @@ static TCGv_i32 compute_ldst_addr_typea(DisasContext *dc, int ra, int rb)
     if ((ra == 1 || rb == 1) && dc->cfg->stackprot) {
         gen_helper_stackprot(tcg_env, ret);
     }
-    return ret;
+    return reverse_ldst_addr(ret, mop);
 }
 
 static TCGv_i32 compute_ldst_addr_typeb(DisasContext *dc, int ra, int imm)
@@ -714,25 +729,14 @@ static inline MemOp mo_endian(DisasContext *dc)
 static bool do_load(DisasContext *dc, int rd, TCGv_i32 addr, MemOp mop,
                     int mem_index)
 {
-    MemOp size = mop & MO_SIZE;
-
-    /* Reverse instructions also reverse the address within the word. */
-    if ((mop & MO_BSWAP) && size < MO_32) {
-        TCGv_i32 new_addr = tcg_temp_new_i32();
-
-        tcg_gen_xori_i32(new_addr, addr, 3 - size);
-        addr = new_addr;
-    }
-
-    /* Convert instruction-relative reversal to host-relative byte order. */
-    mop ^= mo_endian(dc);
-
     /*
      * For system mode, enforce alignment if the cpu configuration
      * requires it.  For user-mode, the Linux kernel will have fixed up
      * any unaligned access, so emulate that by *not* setting MO_ALIGN.
      */
 #ifndef CONFIG_USER_ONLY
+    MemOp size = mop & MO_SIZE;
+
     if (size > MO_8 &&
         (dc->tb_flags & MSR_EE) &&
         dc->cfg->unaligned_exceptions) {
@@ -741,13 +745,15 @@ static bool do_load(DisasContext *dc, int rd, TCGv_i32 addr, MemOp mop,
     }
 #endif
 
+    /* Convert instruction-relative reversal to host-relative byte order. */
+    mop ^= mo_endian(dc);
     tcg_gen_qemu_ld_i32(reg_for_write(dc, rd), addr, mem_index, mop);
     return true;
 }
 
 static bool trans_ld_typea(DisasContext *dc, arg_typea *arg, const MemOp mop)
 {
-    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
+    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb, mop);
     return do_load(dc, arg->rd, addr, mop, dc->mem_index);
 }
 
@@ -815,7 +821,7 @@ static bool trans_lwea(DisasContext *dc, arg_typea *arg)
 
 static bool trans_lwx(DisasContext *dc, arg_typea *arg)
 {
-    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
+    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb, MO_UL);
 
     /* lwx does not throw unaligned access errors, so force alignment */
     tcg_gen_andi_i32(addr, addr, ~3);
@@ -836,25 +842,14 @@ static bool trans_lwx(DisasContext *dc, arg_typea *arg)
 static bool do_store(DisasContext *dc, int rd, TCGv_i32 addr, MemOp mop,
                      int mem_index)
 {
-    MemOp size = mop & MO_SIZE;
-
-    /* Reverse instructions also reverse the address within the word. */
-    if ((mop & MO_BSWAP) && size < MO_32) {
-        TCGv_i32 new_addr = tcg_temp_new_i32();
-
-        tcg_gen_xori_i32(new_addr, addr, 3 - size);
-        addr = new_addr;
-    }
-
-    /* Convert instruction-relative reversal to host-relative byte order. */
-    mop ^= mo_endian(dc);
-
     /*
      * For system mode, enforce alignment if the cpu configuration
      * requires it.  For user-mode, the Linux kernel will have fixed up
      * any unaligned access, so emulate that by *not* setting MO_ALIGN.
      */
 #ifndef CONFIG_USER_ONLY
+    MemOp size = mop & MO_SIZE;
+
     if (size > MO_8 &&
         (dc->tb_flags & MSR_EE) &&
         dc->cfg->unaligned_exceptions) {
@@ -863,13 +858,15 @@ static bool do_store(DisasContext *dc, int rd, TCGv_i32 addr, MemOp mop,
     }
 #endif
 
+    /* Convert instruction-relative reversal to host-relative byte order. */
+    mop ^= mo_endian(dc);
     tcg_gen_qemu_st_i32(reg_for_read(dc, rd), addr, mem_index, mop);
     return true;
 }
 
 static bool trans_st_typea(DisasContext *dc, arg_typea *arg, const MemOp mop)
 {
-    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
+    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb, mop);
     return do_store(dc, arg->rd, addr, mop, dc->mem_index);
 }
 
@@ -937,7 +934,7 @@ static bool trans_swea(DisasContext *dc, arg_typea *arg)
 
 static bool trans_swx(DisasContext *dc, arg_typea *arg)
 {
-    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
+    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb, MO_UL);
     TCGLabel *swx_done = gen_new_label();
     TCGLabel *swx_fail = gen_new_label();
     TCGv_i32 tval;
-- 
2.55.0




