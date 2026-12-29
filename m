Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13118606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=ZM3LbMnT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=JvR2ZxiY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=yGBOw2UrL8+lN1sqa2pgwa7AbpBPQocmlx2rYWKWzl0=; b=ZM3LbMnTUiykHzpHqo3p9l
	d5XldFB3sEfvDgxFD8PmMwya+vKNqLvs26j+XNO2TxuBynpRQxQ7qFkpQMREWTrZSoMYESSLGFIw/
	0yhAh4jVCUaT+aWS/KW+RG3JW1q19tCheJucBM25xPXQtMsz509xQE5ODaNj1dE/PM1cEMHRsmPct
	qIF7sTw4XOa8jQ3ONiGKoUDlp19tYVIotHirzrm/2hX6oIf9C3cPi2tp6mD2x+3LuKmct37QsqA8r
	0rt26CzZ3GI5bBU8/XBl/4M8flKMcuEawm8Pb2KtrI4Obvh/O2KGb2st1H/1t3lSlxNZHE/sN9HER
	CrlQUMqblGXg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibxe-0001lS-2M; Tue, 29 Dec 2026 13:30:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvl-0004zr-PW
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:24 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvk-0004Xu-4C
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=yGBOw2UrL8+lN1sqa2pgwa7AbpBPQocmlx2rYWKWzl0=; b=JvR2ZxiYIG6qYp3
 DNdg+E/KWHZac68DtMniK1T6OA86ptwlEIFFnzZMCaxJ4PhS0LHvr1kx94b3TA8YvUgMZn+kje5ls
 wTUJ9fRMDb20qDIPA5WfTf0EqB9WQl9NpfJhx+PzABq2luBY8XkYXDJVfjIcbE9gOwNRjwMgjCcu8
 YQ=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 44/56] target/hexagon: Chain TBs ending with DISAS_TOO_MANY
Date: Tue, 29 Dec 2026 19:32:59 +0100
Message-ID: <20261229183312.27880-45-anjo@rev.ng>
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

Currently, DISAS_TOO_MANY ends a TB with exit_tb(), this gets
particularly costly for helper-to-tcg where HVX heavy packets can end up
exhausting TCG_MAX_TEMPS and thus aborting possible hot code paths with
a return to the translation loop.  Instead use gen_goto_tb() and chain
TBs that are cut short.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 target/hexagon/translate.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/target/hexagon/translate.c b/target/hexagon/translate.c
index e288b769e2..37ce0172e9 100644
--- a/target/hexagon/translate.c
+++ b/target/hexagon/translate.c
@@ -1821,15 +1821,13 @@ static void hexagon_tr_tb_stop(DisasContextBase *dcbase, CPUState *cpu)
     case DISAS_TOO_MANY:
 #ifndef CONFIG_USER_ONLY
         gen_pmu_flush(ctx);
-#endif
-        tcg_gen_movi_tl(hex_gpr[HEX_REG_PC], ctx->base.pc_next);
-#ifndef CONFIG_USER_ONLY
         if (ctx->ss_active) {
+            tcg_gen_movi_tl(hex_gpr[HEX_REG_PC], ctx->base.pc_next);
             gen_singlestep_exception(ctx);
             break;
         }
 #endif
-        tcg_gen_exit_tb(NULL, 0);
+        gen_goto_tb(ctx, 0, ctx->base.pc_next, true);
         break;
     case DISAS_NORETURN:
         break;
-- 
2.52.0


