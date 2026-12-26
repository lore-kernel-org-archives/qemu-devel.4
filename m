Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA961606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=aRW81zv3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTz1-0005Mq-4o; Sat, 26 Dec 2026 10:46:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTxu-0002o0-Ie; Sat, 26 Dec 2026 10:45:55 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTxq-0005MS-JT; Sat, 26 Dec 2026 10:45:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=rMUcHY+N64bYzi1gvZVxzQnm6SiO4j0+c/I506jahv0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=aRW81zv3Dif6nfI97OQ2rAglxZIh7YJJVnDYwdDr7VXdA2y+XPl+au1PfB3ozMyXi
 n8heoWDqLm4owMRXt5KVyg8coo+ainoo1qAN0uuAzAeVrwuLs1TXRintgT1+gLH9fd
 BctVyOg9OUK4f0TU8efrM9c74hQNA2BqkEUllvoqUzLkvzFtp6exnOFJrDXXwxNOyq
 LOmeTfeUY8Z1HQfKYcJpB0FFwzzQo8u1zDljF0O/ZngcBUH7tfcpxg4WuTPXOB0Nmq
 8ubAPigeNDvf9khUNP/s4rDZEdsxyePmDZFfjJE8WMY5YijOOyj1hZtvz0GHXILxJZ
 Dcxa1MEac0seQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id D23351F6411;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id CFDE14802EC;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 41E3E107B3D; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Xudong Zhang <boxzxd@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 71/92] hw/intc/arm_gicv3: Don't let NS Group 1 NMI
 override higher-priority Secure interrupts
Date: Sat, 26 Dec 2026 18:37:57 +0300
Message-ID: <20261226153825.1140725-19-mjt@tls.msk.ru>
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

When Two Security States are enabled (GICD_CTLR.DS == 0), a Non-secure
Group 1 NMI has an effective priority of 0x80, which is lower priority
than Secure Group 0 and Secure Group 1 interrupts with priority in
0x00..0x7f.

Previously, icc_highest_active_prio() and icc_highest_active_group()
returned early as soon as ICC_AP1R_EL1_NMI was set in GICV3_G1NS. If a
Secure interrupt in 0x00..0x7f preempted an active Non-secure Group 1
NMI, icc_highest_active_prio() wrongly reported 0x80 (breaking
ICC_RPR_EL1 and preemption checks) and icc_highest_active_group()
wrongly returned GICV3_G1NS (causing Secure EOI writes to be ignored
or to drop the wrong active interrupt).

In both functions, when GICD_CTLR.DS == 0 and a Non-secure Group 1 NMI
is active, continue scanning the APR registers so any active Secure
interrupt with priority < 0x80 takes precedence over the 0x80 NMI,
while keeping the NMI higher priority than non-NMI interrupts at
priority >= 0x80 (including ties at 0x80).

Cc: qemu-stable@nongnu.org
Fixes: 28cca59c469b ("hw/intc/arm_gicv3: Add NMI handling CPU interface registers")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5102
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
Message-id: 20261217163247.393488-1-boxzxd@gmail.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
(cherry picked from commit 8bd04290e0fd58dc8b59b51589fa8264172b9c82)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/hw/intc/arm_gicv3_cpuif.c b/hw/intc/arm_gicv3_cpuif.c
index 56419a13ff5..fca0cdf02ae 100644
--- a/hw/intc/arm_gicv3_cpuif.c
+++ b/hw/intc/arm_gicv3_cpuif.c
@@ -914,21 +914,28 @@ static int icc_highest_active_prio(GICv3CPUState *cs)
      * in the Active Priority Registers.
      */
     int i;
+    int prio = 0xff;
 
     if (cs->nmi_support) {
         /*
-         * If an NMI is active this takes precedence over anything else
-         * for priority purposes; the NMI bit is only in the AP1R0 bit.
-         * We return here the effective priority of the NMI, which is
-         * either 0x0 or 0x80. Callers will need to check NMI again for
-         * purposes of either setting the RPR register bits or for
-         * prioritization of NMI vs non-NMI.
+         * If an NMI is active its effective priority is 0x0 for Secure
+         * Group 1 (or Non-secure Group 1 when GICD_CTLR.DS == 1) and
+         * 0x80 for Non-secure Group 1 when GICD_CTLR.DS == 0; the NMI
+         * bit is only in the AP1R0 register. In the DS == 0 Non-secure
+         * Group 1 case, a Secure interrupt with priority < 0x80 can
+         * preempt the NMI, so we must still check the APRs. Callers
+         * will need to check NMI again for purposes of either setting
+         * the RPR register bits or for prioritization of NMI vs
+         * non-NMI.
          */
         if (cs->icc_apr[GICV3_G1][0] & ICC_AP1R_EL1_NMI) {
             return 0;
         }
         if (cs->icc_apr[GICV3_G1NS][0] & ICC_AP1R_EL1_NMI) {
-            return (cs->gic->gicd_ctlr & GICD_CTLR_DS) ? 0 : 0x80;
+            if (cs->gic->gicd_ctlr & GICD_CTLR_DS) {
+                return 0;
+            }
+            prio = 0x80;
         }
     }
 
@@ -939,10 +946,10 @@ static int icc_highest_active_prio(GICv3CPUState *cs)
         if (!apr) {
             continue;
         }
-        return (i * 32 + ctz32(apr)) << (icc_min_bpr(cs) + 1);
+        return MIN(prio, (i * 32 + ctz32(apr)) << (icc_min_bpr(cs) + 1));
     }
-    /* No current active interrupts: return idle priority */
-    return 0xff;
+    /* No current active non-NMI interrupts: return NMI or idle priority */
+    return prio;
 }
 
 static uint32_t icc_gprio_mask(GICv3CPUState *cs, int group)
@@ -1403,13 +1410,17 @@ static int icc_highest_active_group(GICv3CPUState *cs)
      * we're in UNPREDICTABLE territory.)
      */
     int i;
+    bool ns_nmi_active = false;
 
     if (cs->nmi_support) {
         if (cs->icc_apr[GICV3_G1][0] & ICC_AP1R_EL1_NMI) {
             return GICV3_G1;
         }
         if (cs->icc_apr[GICV3_G1NS][0] & ICC_AP1R_EL1_NMI) {
-            return GICV3_G1NS;
+            if (cs->gic->gicd_ctlr & GICD_CTLR_DS) {
+                return GICV3_G1NS;
+            }
+            ns_nmi_active = true;
         }
     }
 
@@ -1417,6 +1428,16 @@ static int icc_highest_active_group(GICv3CPUState *cs)
         int g0ctz = ctz32(cs->icc_apr[GICV3_G0][i]);
         int g1ctz = ctz32(cs->icc_apr[GICV3_G1][i]);
         int g1nsctz = ctz32(cs->icc_apr[GICV3_G1NS][i]);
+        int minctz = MIN(g0ctz, MIN(g1ctz, g1nsctz));
+
+        if (minctz == 32) {
+            continue;
+        }
+
+        if (ns_nmi_active &&
+            ((i * 32 + minctz) << (icc_min_bpr(cs) + 1)) >= 0x80) {
+            return GICV3_G1NS;
+        }
 
         if (g1nsctz < g0ctz && g1nsctz < g1ctz) {
             return GICV3_G1NS;
@@ -1424,10 +1445,13 @@ static int icc_highest_active_group(GICv3CPUState *cs)
         if (g1ctz < g0ctz) {
             return GICV3_G1;
         }
-        if (g0ctz < 32) {
-            return GICV3_G0;
-        }
+        return GICV3_G0;
+    }
+
+    if (ns_nmi_active) {
+        return GICV3_G1NS;
     }
+
     /* No set active bits? UNPREDICTABLE; return -1 so the caller
      * ignores the spurious EOI attempt.
      */
-- 
2.47.3


