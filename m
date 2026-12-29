Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E1E606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=c12esbXT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYov-0008HA-1d; Tue, 29 Dec 2026 10:09:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYnp-0007BR-HS
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:07:54 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYnn-0002Tw-Kc
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:07:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798556869; bh=Vih3/JxsdmkNgKB+VvwbV2UfxRSQlwWUgnBcLkapwhM=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=c12esbXTalkWHKU0H4BrsHw745yyWTZkp2bwsRz7KMJlN00kmaXecui/o/g0tGQOb
 RmNjYbybdMPwoxPK4UnZ1TeHCBY2nDXT7AZqhLHd9BBknV/Q0zzLa0O3Afli2QROSg
 +uKJAgqaZyRFuF+VerBNKevKWM8GUuUyZSg8ZOzM=
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:07:49 +0100 (CET)
X-EA-Auth: ftJUorBI25UUeLIEABlRWRu82H1hfSAAtEO9Dbb0LOgx7pu6/Lp5hzzusAT6aVs9VPkzUUYaOfyLhDc0UlPKXmr8OXlSydN7
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 065/159] hw/ppc/ppc4xx_devs: Convert to Resettable interface
Date: Tue, 29 Dec 2026 15:53:56 +0100
Message-ID: <20261229145532.53540-66-philmd@mailo.com>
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
the PPC4xx MAL, PLB, and EBC DCR device models.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <20261130-ppc-resettable-v1-2-dc9f7fe881e4@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/ppc/ppc4xx_devs.c | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/hw/ppc/ppc4xx_devs.c b/hw/ppc/ppc4xx_devs.c
index ae1ac4f46727..4543dfd31d75 100644
--- a/hw/ppc/ppc4xx_devs.c
+++ b/hw/ppc/ppc4xx_devs.c
@@ -26,6 +26,7 @@
 #include "target/ppc/cpu.h"
 #include "hw/ppc/ppc4xx.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "qapi/error.h"
 
 /*****************************************************************************/
@@ -49,9 +50,9 @@ enum {
     MAL0_RCBS1    = 0x1E1,
 };
 
-static void ppc4xx_mal_reset(DeviceState *dev)
+static void ppc4xx_mal_reset_hold(Object *obj, ResetType type)
 {
-    Ppc4xxMalState *mal = PPC4xx_MAL(dev);
+    Ppc4xxMalState *mal = PPC4xx_MAL(obj);
 
     mal->cfg = 0x0007C000;
     mal->esr = 0x00000000;
@@ -127,7 +128,7 @@ static void dcr_write_mal(void *opaque, int dcrn, uint32_t val)
     switch (dcrn) {
     case MAL0_CFG:
         if (val & 0x80000000) {
-            ppc4xx_mal_reset(DEVICE(mal));
+            ppc4xx_mal_reset_hold(OBJECT(mal), RESET_TYPE_COLD);
         }
         mal->cfg = val & 0x00FFC087;
         break;
@@ -240,8 +241,10 @@ static void ppc4xx_mal_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
 
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+
     dc->realize = ppc4xx_mal_realize;
-    device_class_set_legacy_reset(dc, ppc4xx_mal_reset);
+    rc->phases.hold = ppc4xx_mal_reset_hold;
     /* Reason: only works as function of a ppc4xx SoC */
     dc->user_creatable = false;
     device_class_set_props(dc, ppc4xx_mal_properties);
@@ -304,9 +307,9 @@ static void dcr_write_plb(void *opaque, int dcrn, uint32_t val)
     }
 }
 
-static void ppc405_plb_reset(DeviceState *dev)
+static void ppc405_plb_reset_hold(Object *obj, ResetType type)
 {
-    Ppc4xxPlbState *plb = PPC4xx_PLB(dev);
+    Ppc4xxPlbState *plb = PPC4xx_PLB(obj);
 
     plb->acr = 0x00000000;
     plb->bear = 0x00000000;
@@ -330,8 +333,10 @@ static void ppc405_plb_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
 
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+
     dc->realize = ppc405_plb_realize;
-    device_class_set_legacy_reset(dc, ppc405_plb_reset);
+    rc->phases.hold = ppc405_plb_reset_hold;
     /* Reason: only works as function of a ppc4xx SoC */
     dc->user_creatable = false;
 }
@@ -486,9 +491,9 @@ static void dcr_write_ebc(void *opaque, int dcrn, uint32_t val)
     }
 }
 
-static void ppc405_ebc_reset(DeviceState *dev)
+static void ppc405_ebc_reset_hold(Object *obj, ResetType type)
 {
-    Ppc4xxEbcState *ebc = PPC4xx_EBC(dev);
+    Ppc4xxEbcState *ebc = PPC4xx_EBC(obj);
     int i;
 
     ebc->addr = 0x00000000;
@@ -516,8 +521,10 @@ static void ppc405_ebc_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
 
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+
     dc->realize = ppc405_ebc_realize;
-    device_class_set_legacy_reset(dc, ppc405_ebc_reset);
+    rc->phases.hold = ppc405_ebc_reset_hold;
     /* Reason: only works as function of a ppc4xx SoC */
     dc->user_creatable = false;
 }
-- 
2.55.0




