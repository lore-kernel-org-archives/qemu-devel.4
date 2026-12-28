Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2065F606A696
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:49:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=Jt2D0mUt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiJWw-0004Gx-Fm; Mon, 28 Dec 2026 17:49:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiJWv-0004Gf-2U
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 17:49:25 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiJWt-0001c7-BP
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 17:49:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798498162; bh=KYUgCuo+tHPDMfJ862e6eIwi91r7TNC+4MY0PkdxFkI=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=Jt2D0mUtAKRfrSmxSdnV1tM1zAD/0mAeo3GOhPzbm0vmOvyb3n1w2YmS6woN9k2XV
 b/L0xBu8Au4Dm12/pRrT+qMnd1N1nAYI9aa2+BgoytBTFppDqEuOcGlGiMWpxkU2dz
 4UGgcDWg01hJFfiX1wk5ZpQ2w77k1fJyuZHaSJt0=
Received: by be1-4.in.mailobj.net [192.168.91.14] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 28 Dec 2026 23:49:22 +0100 (CET)
X-EA-Auth: HTa0CzNQjfr4NAhzhw/9t9+IjkVHnRhNntC+m2sMGjkrgAiHg2P/57MVdFFZRuI9IkAUJjRJzPkecFkiOVjcjXH5bIZeeXIZ
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: "Edgar E . Iglesias" <edgar.iglesias@amd.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Luc Michel <luc.michel@amd.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v3 5/6] target/microblaze: Use TRANS() macro for typeA
 load/store opcodes
Date: Mon, 28 Dec 2026 23:48:56 +0100
Message-ID: <20261228224857.9572-6-philmd@mailo.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Add the trans_ld_typea() / trans_st_typea() helpers and use
TRANS() to remove duplicated code. No functional change intended.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 target/microblaze/translate.c | 96 +++++++++--------------------------
 1 file changed, 24 insertions(+), 72 deletions(-)

diff --git a/target/microblaze/translate.c b/target/microblaze/translate.c
index c54713040760..d14c6c118b64 100644
--- a/target/microblaze/translate.c
+++ b/target/microblaze/translate.c
@@ -745,28 +745,28 @@ static bool do_load(DisasContext *dc, int rd, TCGv_i32 addr, MemOp mop,
     return true;
 }
 
+static bool trans_ld_typea(DisasContext *dc, arg_typea *arg, const MemOp mop)
+{
+    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
+    return do_load(dc, arg->rd, addr, mop, dc->mem_index);
+}
+
 static bool trans_ld_typeb(DisasContext *dc, arg_typeb *arg, const MemOp mop)
 {
     TCGv_i32 addr = compute_ldst_addr_typeb(dc, arg->ra, arg->imm);
     return do_load(dc, arg->rd, addr, mop, dc->mem_index);
 }
 
+TRANS(lbu,  trans_ld_typea, MO_UB)
+TRANS(lbur, trans_ld_typea, MO_UB | MO_BSWAP)
 TRANS(lbui, trans_ld_typeb, MO_UB)
+TRANS(lhu,  trans_ld_typea, MO_UW)
+TRANS(lhur, trans_ld_typea, MO_UW | MO_BSWAP)
 TRANS(lhui, trans_ld_typeb, MO_UW)
+TRANS(lw,   trans_ld_typea, MO_UL)
+TRANS(lwr,  trans_ld_typea, MO_UL | MO_BSWAP)
 TRANS(lwi,  trans_ld_typeb, MO_UL)
 
-static bool trans_lbu(DisasContext *dc, arg_typea *arg)
-{
-    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_load(dc, arg->rd, addr, MO_UB, dc->mem_index);
-}
-
-static bool trans_lbur(DisasContext *dc, arg_typea *arg)
-{
-    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_load(dc, arg->rd, addr, MO_UB | MO_BSWAP, dc->mem_index);
-}
-
 static bool trans_lbuea(DisasContext *dc, arg_typea *arg)
 {
     if (trap_userspace(dc, true)) {
@@ -781,18 +781,6 @@ static bool trans_lbuea(DisasContext *dc, arg_typea *arg)
 #endif
 }
 
-static bool trans_lhu(DisasContext *dc, arg_typea *arg)
-{
-    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_load(dc, arg->rd, addr, MO_UW, dc->mem_index);
-}
-
-static bool trans_lhur(DisasContext *dc, arg_typea *arg)
-{
-    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_load(dc, arg->rd, addr, MO_UW | MO_BSWAP, dc->mem_index);
-}
-
 static bool trans_lhuea(DisasContext *dc, arg_typea *arg)
 {
     if (trap_userspace(dc, true)) {
@@ -809,18 +797,6 @@ static bool trans_lhuea(DisasContext *dc, arg_typea *arg)
 #endif
 }
 
-static bool trans_lw(DisasContext *dc, arg_typea *arg)
-{
-    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_load(dc, arg->rd, addr, MO_UL, dc->mem_index);
-}
-
-static bool trans_lwr(DisasContext *dc, arg_typea *arg)
-{
-    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_load(dc, arg->rd, addr, MO_UL | MO_BSWAP, dc->mem_index);
-}
-
 static bool trans_lwea(DisasContext *dc, arg_typea *arg)
 {
     if (trap_userspace(dc, true)) {
@@ -891,28 +867,28 @@ static bool do_store(DisasContext *dc, int rd, TCGv_i32 addr, MemOp mop,
     return true;
 }
 
+static bool trans_st_typea(DisasContext *dc, arg_typea *arg, const MemOp mop)
+{
+    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
+    return do_store(dc, arg->rd, addr, mop, dc->mem_index);
+}
+
 static bool trans_st_typeb(DisasContext *dc, arg_typeb *arg, const MemOp mop)
 {
     TCGv_i32 addr = compute_ldst_addr_typeb(dc, arg->ra, arg->imm);
     return do_store(dc, arg->rd, addr, mop, dc->mem_index);
 }
 
+TRANS(sb,   trans_st_typea, MO_UB)
+TRANS(sbr,  trans_st_typea, MO_UB | MO_BSWAP)
 TRANS(sbi,  trans_st_typeb, MO_UB)
+TRANS(sh,   trans_st_typea, MO_UW)
+TRANS(shr,  trans_st_typea, MO_UW | MO_BSWAP)
 TRANS(shi,  trans_st_typeb, MO_UW)
+TRANS(sw,   trans_st_typea, MO_UL)
+TRANS(swr,  trans_st_typea, MO_UL | MO_BSWAP)
 TRANS(swi,  trans_st_typeb, MO_UL)
 
-static bool trans_sb(DisasContext *dc, arg_typea *arg)
-{
-    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_store(dc, arg->rd, addr, MO_UB, dc->mem_index);
-}
-
-static bool trans_sbr(DisasContext *dc, arg_typea *arg)
-{
-    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_store(dc, arg->rd, addr, MO_UB | MO_BSWAP, dc->mem_index);
-}
-
 static bool trans_sbea(DisasContext *dc, arg_typea *arg)
 {
     if (trap_userspace(dc, true)) {
@@ -927,18 +903,6 @@ static bool trans_sbea(DisasContext *dc, arg_typea *arg)
 #endif
 }
 
-static bool trans_sh(DisasContext *dc, arg_typea *arg)
-{
-    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_store(dc, arg->rd, addr, MO_UW, dc->mem_index);
-}
-
-static bool trans_shr(DisasContext *dc, arg_typea *arg)
-{
-    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_store(dc, arg->rd, addr, MO_UW | MO_BSWAP, dc->mem_index);
-}
-
 static bool trans_shea(DisasContext *dc, arg_typea *arg)
 {
     if (trap_userspace(dc, true)) {
@@ -955,18 +919,6 @@ static bool trans_shea(DisasContext *dc, arg_typea *arg)
 #endif
 }
 
-static bool trans_sw(DisasContext *dc, arg_typea *arg)
-{
-    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_store(dc, arg->rd, addr, MO_UL, dc->mem_index);
-}
-
-static bool trans_swr(DisasContext *dc, arg_typea *arg)
-{
-    TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-    return do_store(dc, arg->rd, addr, MO_UL | MO_BSWAP, dc->mem_index);
-}
-
 static bool trans_swea(DisasContext *dc, arg_typea *arg)
 {
     if (trap_userspace(dc, true)) {
-- 
2.55.0




