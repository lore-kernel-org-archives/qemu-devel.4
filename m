Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A32606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=lW46yxme
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTzN-0006R9-QW; Sat, 26 Dec 2026 10:47:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTz7-0005lJ-Ko; Sat, 26 Dec 2026 10:47:05 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTz5-0003wI-Rt; Sat, 26 Dec 2026 10:47:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=CYpCGCHwtSTztklGMgNyI1c20GbJnPUXsgOeNtxXuds=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=lW46yxmerCmCll3Tjl6U41Q17PjgNjTC+LNeL7/Cb6FLn+DeW8logpFk1ec0l668S
 07W9uFNBdrw/8P9CU6N3WYQrnmZ4XX7FxnxBNr5ACCTJp6qDKTowRNx9LlrNiMdRzs
 phKBiN6JqrcnU1tPc+lnqP0sTEysrEfyQgsKgZpnGe4I9X28Jqil1+vJkTtwL3xQPB
 PtAwzbdLdqHxMmKTpldta8tPean5WFf8bM/RRFnGK8WFa/DxYfys/ZV0QBS5qf0/xg
 9m5yKWzhhjxWvkiozAOUNq/qDm3dpNTmV6gKKqRNTphbMB4Irbqaj+bafaEM6jKiMR
 x0munt7ORgkoQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 9EA471F6400;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 9C92C4802E1;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 20325107B27; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Xudong Zhang <boxzxd@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 60/92] hw/arm/armv7m: Register reset handler for all
 CPUs in armv7m_load_kernel
Date: Sat, 26 Dec 2026 18:37:46 +0300
Message-ID: <20261226153825.1140725-8-mjt@tls.msk.ru>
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

From: Xudong Zhang <boxzxd@gmail.com>

armv7m_load_kernel() previously registered armv7m_reset() only for the
single CPU passed in, which left secondary CPUs on dual-core SSE-200 /
Musca boards without a system reset handler when SWRESET.SWRESETREQ is
triggered.

Follow A-profile's arm_load_kernel() convention and loop over all CPUs
with CPU_FOREACH() to register armv7m_reset().

Cc: qemu-stable@nongnu.org
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5090
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
Message-id: 20261204173333.2007543-1-boxzxd@gmail.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
(cherry picked from commit ef6222ca512596b6bb99c93e8cd8711452ff5b0f)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/hw/arm/armv7m.c b/hw/arm/armv7m.c
index be157407260..6c69c1d6787 100644
--- a/hw/arm/armv7m.c
+++ b/hw/arm/armv7m.c
@@ -639,7 +639,9 @@ void armv7m_load_kernel(ARMCPU *cpu, const char *kernel_filename,
      * way A-profile does it. Note that this means that every M profile
      * board must call this function!
      */
-    qemu_register_reset(armv7m_reset, cpu);
+    CPU_FOREACH(cs) {
+        qemu_register_reset(armv7m_reset, ARM_CPU(cs));
+    }
 }
 
 static const Property bitband_properties[] = {
-- 
2.47.3


