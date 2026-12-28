Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216D2606A696
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=oP7aoURJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiJWr-0004GR-0z; Mon, 28 Dec 2026 17:49:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiJWp-0004Fz-II
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 17:49:19 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiJWn-00017K-Qw
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 17:49:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798498156; bh=7WPNiYdP9t295/8q8ub3o8vtRVRBnYV66ZNh1DQ0wuk=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=oP7aoURJHHFnFszHFbZcjiKojccWzlRDFR5BJTIbbeftNy5rDfpk5j9++SfhWh70o
 LppzJLKlVqvkf5fLv7B+BdNEZVaj738D4UJ9x8R4/JUmEMh1q5oGjjQng5taf7px2n
 oFgis3xTGWLFNJQb4rgKTto06uaplDwNadciVVtU=
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 28 Dec 2026 23:49:16 +0100 (CET)
X-EA-Auth: jDXi/1xXDeKEKYwz28Qjqc/x+YP9Z0RyumVo/P2FLqrs6L2SnM1eNznhsN+YoYpYl7TaQFApnvUeAnO3VFWXY9Q5PL9CJMAQ
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: "Edgar E . Iglesias" <edgar.iglesias@amd.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Luc Michel <luc.michel@amd.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v3 4/6] target/microblaze: Use TRANS() macro for typeB
 load/store opcodes
Date: Mon, 28 Dec 2026 23:48:55 +0100
Message-ID: <20261228224857.9572-5-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261228224857.9572-1-philmd@mailo.com>
References: <20261228224857.9572-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.12; envelope-from=philmd@mailo.com;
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

Introduce the TRANS() macro and the trans_ld_typeb() /
trans_st_typeb() helpers to remove duplicated code.
No functional change intended.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 target/microblaze/translate.c | 64 +++++++++++++++--------------------
 1 file changed, 28 insertions(+), 36 deletions(-)

diff --git a/target/microblaze/translate.c b/target/microblaze/translate.c
index 0ce0e7186178..c54713040760 100644
--- a/target/microblaze/translate.c
+++ b/target/microblaze/translate.c
@@ -253,6 +253,14 @@ static bool do_typeb_val(DisasContext *dc, arg_typeb *arg, bool side_effects,
     return true;
 }
 
+/*
+ * Helpers for implementing sets of trans_* functions.
+ * Defer the implementation of NAME to FUNC, with optional extra arguments.
+ */
+#define TRANS(NAME, FUNC, ...) \
+    static bool trans_##NAME(DisasContext *ctx, arg_##NAME *a) \
+    { return FUNC(ctx, a, __VA_ARGS__); }
+
 #define DO_TYPEA(NAME, SE, FN) \
     static bool trans_##NAME(DisasContext *dc, arg_typea *a) \
     { return do_typea(dc, a, SE, FN); }
@@ -737,6 +745,16 @@ static bool do_load(DisasContext *dc, int rd, TCGv_i32 addr, MemOp mop,
     return true;
 }
 
+static bool trans_ld_typeb(DisasContext *dc, arg_typeb *arg, const MemOp mop)
+{
+    TCGv_i32 addr = compute_ldst_addr_typeb(dc, arg->ra, arg->imm);
+    return do_load(dc, arg->rd, addr, mop, dc->mem_index);
+}
+
+TRANS(lbui, trans_ld_typeb, MO_UB)
+TRANS(lhui, trans_ld_typeb, MO_UW)
+TRANS(lwi,  trans_ld_typeb, MO_UL)
+
 static bool trans_lbu(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
@@ -763,12 +781,6 @@ static bool trans_lbuea(DisasContext *dc, arg_typea *arg)
 #endif
 }
 
-static bool trans_lbui(DisasContext *dc, arg_typeb *arg)
-{
-    TCGv_i32 addr = compute_ldst_addr_typeb(dc, arg->ra, arg->imm);
-    return do_load(dc, arg->rd, addr, MO_UB, dc->mem_index);
-}
-
 static bool trans_lhu(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
@@ -797,12 +809,6 @@ static bool trans_lhuea(DisasContext *dc, arg_typea *arg)
 #endif
 }
 
-static bool trans_lhui(DisasContext *dc, arg_typeb *arg)
-{
-    TCGv_i32 addr = compute_ldst_addr_typeb(dc, arg->ra, arg->imm);
-    return do_load(dc, arg->rd, addr, MO_UW, dc->mem_index);
-}
-
 static bool trans_lw(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
@@ -831,12 +837,6 @@ static bool trans_lwea(DisasContext *dc, arg_typea *arg)
 #endif
 }
 
-static bool trans_lwi(DisasContext *dc, arg_typeb *arg)
-{
-    TCGv_i32 addr = compute_ldst_addr_typeb(dc, arg->ra, arg->imm);
-    return do_load(dc, arg->rd, addr, MO_UL, dc->mem_index);
-}
-
 static bool trans_lwx(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
@@ -891,6 +891,16 @@ static bool do_store(DisasContext *dc, int rd, TCGv_i32 addr, MemOp mop,
     return true;
 }
 
+static bool trans_st_typeb(DisasContext *dc, arg_typeb *arg, const MemOp mop)
+{
+    TCGv_i32 addr = compute_ldst_addr_typeb(dc, arg->ra, arg->imm);
+    return do_store(dc, arg->rd, addr, mop, dc->mem_index);
+}
+
+TRANS(sbi,  trans_st_typeb, MO_UB)
+TRANS(shi,  trans_st_typeb, MO_UW)
+TRANS(swi,  trans_st_typeb, MO_UL)
+
 static bool trans_sb(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
@@ -917,12 +927,6 @@ static bool trans_sbea(DisasContext *dc, arg_typea *arg)
 #endif
 }
 
-static bool trans_sbi(DisasContext *dc, arg_typeb *arg)
-{
-    TCGv_i32 addr = compute_ldst_addr_typeb(dc, arg->ra, arg->imm);
-    return do_store(dc, arg->rd, addr, MO_UB, dc->mem_index);
-}
-
 static bool trans_sh(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
@@ -951,12 +955,6 @@ static bool trans_shea(DisasContext *dc, arg_typea *arg)
 #endif
 }
 
-static bool trans_shi(DisasContext *dc, arg_typeb *arg)
-{
-    TCGv_i32 addr = compute_ldst_addr_typeb(dc, arg->ra, arg->imm);
-    return do_store(dc, arg->rd, addr, MO_UW, dc->mem_index);
-}
-
 static bool trans_sw(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
@@ -985,12 +983,6 @@ static bool trans_swea(DisasContext *dc, arg_typea *arg)
 #endif
 }
 
-static bool trans_swi(DisasContext *dc, arg_typeb *arg)
-{
-    TCGv_i32 addr = compute_ldst_addr_typeb(dc, arg->ra, arg->imm);
-    return do_store(dc, arg->rd, addr, MO_UL, dc->mem_index);
-}
-
 static bool trans_swx(DisasContext *dc, arg_typea *arg)
 {
     TCGv_i32 addr = compute_ldst_addr_typea(dc, arg->ra, arg->rb);
-- 
2.55.0




