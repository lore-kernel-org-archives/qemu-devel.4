Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B03606A682
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=a+q6A1QL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYpR-0001bI-AC; Tue, 29 Dec 2026 10:09:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYo1-0007MM-53
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:08:07 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYny-0003LO-L0
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:08:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798556881; bh=bKFixu3Mr3Idpe8FIYqOYIGVgri4jsf7JAUj57hnGis=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=a+q6A1QLwvbVnOPj+iBl+WlVmvlEa0mUTwfK2xi2A14B11QI/0DNZub/wV2Rk2gv8
 I1n6JAsS4q1YVtEYexBm1bBu533ywDcWZfqajPhUYy4gN4lvOVx1XFPpkgKJGxIyNP
 a2QLXPf4Hsni3pxYwDJUAg3bxrrVzd8UBdPLff9o=
Received: by be1-6.in.mailobj.net [192.168.91.16] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:08:00 +0100 (CET)
X-EA-Auth: JAPeGplTUvNZ5T9t8vaCCAY+sdGOOzjMSwXsXB73LL+o0hIs8X/k46JlPzkY2Sbsfp92fkfb3LhGgBFL79Ym6mbDMXZ8bMK0
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 066/159] hw/ppc/ppc4xx_sdram: Convert to Resettable interface
Date: Tue, 29 Dec 2026 15:53:57 +0100
Message-ID: <20261229145532.53540-67-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261229145532.53540-1-philmd@mailo.com>
References: <20261229145532.53540-1-philmd@mailo.com>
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

From: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

Replace the deprecated device_class_set_legacy_reset() with the
three-phase ResettableClass interface by setting phases.hold directly on
the PPC4xx DDR and DDR2 SDRAM controller models.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <20261130-ppc-resettable-v1-3-dc9f7fe881e4@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/ppc/ppc4xx_sdram.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/hw/ppc/ppc4xx_sdram.c b/hw/ppc/ppc4xx_sdram.c
index b2c8f96d5f81..59015eeb6642 100644
--- a/hw/ppc/ppc4xx_sdram.c
+++ b/hw/ppc/ppc4xx_sdram.c
@@ -37,6 +37,7 @@
 #include "system/address-spaces.h" /* get_system_memory() */
 #include "hw/core/irq.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "hw/ppc/ppc4xx.h"
 #include "trace.h"
 
@@ -364,9 +365,9 @@ static void sdram_ddr_dcr_write(void *opaque, int dcrn, uint32_t val)
     }
 }
 
-static void ppc4xx_sdram_ddr_reset(DeviceState *dev)
+static void ppc4xx_sdram_ddr_reset_hold(Object *obj, ResetType type)
 {
-    Ppc4xxSdramDdrState *s = PPC4xx_SDRAM_DDR(dev);
+    Ppc4xxSdramDdrState *s = PPC4xx_SDRAM_DDR(obj);
 
     s->addr = 0;
     s->bear = 0;
@@ -435,8 +436,10 @@ static void ppc4xx_sdram_ddr_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
 
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+
     dc->realize = ppc4xx_sdram_ddr_realize;
-    device_class_set_legacy_reset(dc, ppc4xx_sdram_ddr_reset);
+    rc->phases.hold = ppc4xx_sdram_ddr_reset_hold;
     /* Reason: only works as function of a ppc4xx SoC */
     dc->user_creatable = false;
     device_class_set_props(dc, ppc4xx_sdram_ddr_props);
@@ -636,9 +639,9 @@ static void sdram_ddr2_dcr_write(void *opaque, int dcrn, uint32_t val)
     }
 }
 
-static void ppc4xx_sdram_ddr2_reset(DeviceState *dev)
+static void ppc4xx_sdram_ddr2_reset_hold(Object *obj, ResetType type)
 {
-    Ppc4xxSdramDdr2State *s = PPC4xx_SDRAM_DDR2(dev);
+    Ppc4xxSdramDdr2State *s = PPC4xx_SDRAM_DDR2(obj);
 
     s->addr = 0;
     s->mcopt2 = 0;
@@ -719,8 +722,10 @@ static void ppc4xx_sdram_ddr2_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
 
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+
     dc->realize = ppc4xx_sdram_ddr2_realize;
-    device_class_set_legacy_reset(dc, ppc4xx_sdram_ddr2_reset);
+    rc->phases.hold = ppc4xx_sdram_ddr2_reset_hold;
     /* Reason: only works as function of a ppc4xx SoC */
     dc->user_creatable = false;
     device_class_set_props(dc, ppc4xx_sdram_ddr2_props);
-- 
2.55.0




