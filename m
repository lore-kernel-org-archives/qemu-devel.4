Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A1A606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=LkcYHWpT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhU1n-0002Iz-09; Sat, 26 Dec 2026 10:49:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTzZ-0006kA-3n; Sat, 26 Dec 2026 10:47:37 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTzW-0004U5-FD; Sat, 26 Dec 2026 10:47:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=hSU6h4aoXRNjQ9yNrNh7/oLWOAXNN6+7NyYN7YuFR8U=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=LkcYHWpTj1b10rCN4smB+j3BEwT6UIvEZC9hAxcfjsw12MGBSPhfYy58v1j5K2RnN
 he6GHo/aaBeC7+9GC40uEFJiI3giK20eKS9Ty0Xx+yugdNoUvFjM9ZVd5O+FuQZgqO
 22s0brmU8T1GDXEpjmnoeQsY05llFxvbZn7Z5O9dFcFpsS0MLhcRlsVoT97RQAVEke
 vWUF+sGB2AWuauKGWQ2VznP+tIP1lJ88XsJn9oKU6+VGcGGPhqmEf0zMT8GzNybd3H
 696qu3rDdztzKEcBjypiX+oFZnh6CqWOUvXNumRetLFD/Zpra5HBCVRWjGmS3FZaV2
 EMth0tKbJk6ZA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id C935F1F640D;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id C6C5A4802EA;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 3BF99107B39; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Xudong Zhang <boxzxd@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 69/92] hw/intc/arm_gic: Filter GICD_SGIR target CPUs
 by security group
Date: Sat, 26 Dec 2026 18:37:55 +0300
Message-ID: <20261226153825.1140725-17-mjt@tls.msk.ru>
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

When the GIC implements the Security Extensions, writes to GICD_SGIR
must only forward the SGI to target CPUs whose configured group for
that SGI matches the write:

- A Non-secure write ignores NSATT and only forwards to target CPUs
  where the SGI is configured as Group 1.
- A Secure write forwards only to target CPUs where the SGI is
  configured as Group 0 when NSATT (bit 15) is 0, or Group 1 when
  NSATT is 1.

Mask the target CPU bitmask directly against s->irq_state[irq].group
(inverted when targeting Group 0) before setting pending state.

Cc: qemu-stable@nongnu.org
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5100
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
Message-id: 20261217163238.393451-1-boxzxd@gmail.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
(cherry picked from commit cf69195146d9a1aa8f020c4929acd65ad9eb8988)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
index bf872cfc81d..b3b544e3483 100644
--- a/hw/intc/arm_gic.c
+++ b/hw/intc/arm_gic.c
@@ -1522,6 +1522,22 @@ static void gic_dist_writel(void *opaque, hwaddr offset,
             mask = ALL_CPU_MASK;
             break;
         }
+        if (s->security_extn) {
+            /*
+             * With the Security Extensions implemented, a Non-secure write
+             * only forwards the SGI to target CPUs where it is configured as
+             * Group 1, and a Secure write forwards it only to target CPUs
+             * whose group matches GICD_SGIR.NSATT (bit 15).
+             */
+            bool nsatt = extract32(value, 15, 1);
+            bool want_group0 = attrs.secure && !nsatt;
+            int groupmask = s->irq_state[irq].group;
+
+            if (want_group0) {
+                groupmask = ~groupmask;
+            }
+            mask &= groupmask;
+        }
         GIC_DIST_SET_PENDING(irq, mask);
         target_cpu = ctz32(mask);
         while (target_cpu < GIC_NCPU) {
-- 
2.47.3


