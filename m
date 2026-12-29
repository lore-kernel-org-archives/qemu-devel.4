Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6B9606A686
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=Cv2ApLO5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=cvk0I1d8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=Hs+Bb9ZO7Yrg464HVwLCH/jSN/gCuAuIXqkdNdzh50U=; b=Cv2ApLO5K+cSzDCGXBLHQJ
	FcI9ytnkN1S7V7ogNyMEV/jx1zUSXkmFhP2YqVSDdPw0alW8esqy4C8h4bALG3FXrfBpNHSSLw9F8
	mnvEEaFWsIyMsFtwFaxCQo51lRVeoYrTe3a4I09mgxVWDLzWZVAvvCGLMQqkibEGPnOyxTwdI7W+s
	W1MC3dXkpvY/ib+UvjYNjYhmQqDzmLhe8Pk6sL0CLNwpgNx0M3biWTlyFVhz+tokoW9PBdSbsXA73
	f/d+RltxtfRFImFN1Rl2ePdzyHq8PLCj1XXwDOLvorsXvDRxDJPYPlDAAY1pQ2WK38KtlWy58uf7t
	GXn3pDgaoOmA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibxn-0002E8-Ly; Tue, 29 Dec 2026 13:30:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvw-0005FB-IC
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:31 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvu-0005T7-62
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=Hs+Bb9ZO7Yrg464HVwLCH/jSN/gCuAuIXqkdNdzh50U=; b=cvk0I1d8v5sFvgM
 f1C93clRA/Fv8RxoQbt70g9Dc8HEQxA1nmxFO3T1S71NPeiEiuEOODlJPfXm96R1UtAPlz/4vs1te
 O7mWMau3h0V2AYVnwhA0i+qat1WOzO64Qqmv9wxughHcL3hCKd6JHzo7se2VFbKkbD2//jpBllkuU
 bo=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 52/56] target/hexagon: Pass slotval as immediate to emitted
 code
Date: Tue, 29 Dec 2026 19:33:07 +0100
Message-ID: <20261229183312.27880-53-anjo@rev.ng>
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

For helper functions and helper-to-tcg output which hooks
gen_helper_*(), we need tcg_constant_tl(gen_slotval()),
but for manually called emit_*() code, we can pass the
immediate directly.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 target/hexagon/hex_common.py | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/target/hexagon/hex_common.py b/target/hexagon/hex_common.py
index bb2d3b94c0..2e6bd52748 100755
--- a/target/hexagon/hex_common.py
+++ b/target/hexagon/hex_common.py
@@ -2258,10 +2258,9 @@ def helper_args(tag, regs, imms):
         ))
     if need_slot(tag):
         imm_indices.append(len(args))
-        args.append(HelperArg(
+        args.append(const_arg(
             "i32",
-            "tcg_constant_i32((ctx->pkt.pkt_has_scalar_store_s1 & 1) | "
-            "(ctx->insn->slot << 1))",
+            "(ctx->pkt.pkt_has_scalar_store_s1 & 1) | (ctx->insn->slot << 1)",
             "uint32_t slotval"
         ))
     if need_part1(tag):
-- 
2.52.0


