Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C50606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=jiRZF4A9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhU1R-00085r-Pt; Sat, 26 Dec 2026 10:49:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTzb-0006lk-2h; Sat, 26 Dec 2026 10:47:37 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTzZ-0006By-2q; Sat, 26 Dec 2026 10:47:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=Sb5US7vHqihMEyc94CQGPLtZwJjdLv/Nu2McMLgv0Tc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=jiRZF4A96w/PPj/9UtKg4dnfAxRRe+ogwVoLuBrX2x6VnQbVuzprwFKVRez4bxluQ
 FrkNFHDlF8weEMtclxjMWWJBBq+3cR1eEYFwaTakBlGTEv5puv/e0pZmjGNsc1Ap1z
 HjWv66VoA6vC5LcH5ZA0utjt0dyMb1B8fjldWAkCzezDRqiACn02QztKiDMJn3HayM
 RmuH3+j0t9C18/6kaui9czPuBCFBcVJQM7Bp6jIGQW1ksgI24EQRLqT1FCWwUQ2CBO
 Ksb2a+OtS30VuHHUXVPh5ou6pK9+IVc8TNmBQsklrfzJvsXg00w+CiclBiBZ3eUpMV
 hzeK+ChjXWdqw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id CDA2A1F640F;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id CB7024802EB;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 3EE87107B3B; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Wei Zhang <q1969730106@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 70/92] hw/intc/arm_gicv3_redist: Fix LPI bounds check
 in gicv3_redist_mov_lpi()
Date: Sat, 26 Dec 2026 18:37:56 +0300
Message-ID: <20261226153825.1140725-18-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-10.0.17-20261226183657@cover.tls.msk.ru>
References: <qemu-stable-10.0.17-20261226183657@cover.tls.msk.ru>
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Zhang <q1969730106@gmail.com>

In gicv3_redist_mov_lpi(), pendt_size is computed as 1ULL << (idbits + 1),
which is the number of INTIDs (bits in the pending table), not bytes.
Checking (irq / 8) >= pendt_size therefore allows INTIDs up to 8x past the
end of the LPI pending table, and there is no lower-bound check against
GICV3_LPI_INTID_START (which also catches negative irq values).

Reject INTIDs below GICV3_LPI_INTID_START or >= pendt_size, matching
gicv3_redist_process_lpi().

Cc: qemu-stable@nongnu.org
Fixes: 961b4912c133 ("hw/intc/arm_gicv3_its: Implement MOVI")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5121
Signed-off-by: Wei Zhang <q1969730106@gmail.com>
Message-id: 20261217163316.393513-1-q1969730106@gmail.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
(cherry picked from commit c2d03ec6cbd43631dcfe36cb658a457003883d49)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/hw/intc/arm_gicv3_redist.c b/hw/intc/arm_gicv3_redist.c
index 9a572636af5..96cac307627 100644
--- a/hw/intc/arm_gicv3_redist.c
+++ b/hw/intc/arm_gicv3_redist.c
@@ -953,7 +953,7 @@ void gicv3_redist_mov_lpi(GICv3CPUState *src, GICv3CPUState *dest, int irq)
                  idbits);
 
     pendt_size = 1ULL << (idbits + 1);
-    if ((irq / 8) >= pendt_size) {
+    if (irq < GICV3_LPI_INTID_START || (uint32_t)irq >= pendt_size) {
         return;
     }
 
-- 
2.47.3


