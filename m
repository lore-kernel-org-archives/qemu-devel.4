Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5043D606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=SG4v6Vef
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYpO-0001KV-Hu; Tue, 29 Dec 2026 10:09:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYnd-000737-JD
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:07:44 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYnb-0001VY-SF
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:07:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798556858; bh=LoLt2i4wwYd7lNRbiuWSKFmAskH1Gx3e7mwxZuhiXgM=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=SG4v6Vef1FvEoha+WjjLEu9X1gAf9SUYDcSqtonopjwVFzobwkKRG8WiD1zAU5ivx
 nE7qYAT6bz9UwXoPJu9rYzecZr0hdEbYxGPbxMvg1DC69Qr7l8mS8GXbBGCHFjYcJ2
 JSf0WbRwVUXb2n4BDAUKamzIDLU2WaI2oSaEU9uk=
Received: by be1-4.in.mailobj.net [192.168.91.14] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:07:38 +0100 (CET)
X-EA-Auth: LCatDVV3OV6iAFx7hONnhDVobv3SCe+5/eYK1u8M0NI2SPShoVGkiE8q0Eu5C3g9oiZlQuf1D2141cDjrldAZucgymV1988N
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 064/159] hw/ppc/pnv_psi: Convert to Resettable interface
Date: Tue, 29 Dec 2026 15:53:55 +0100
Message-ID: <20261229145532.53540-65-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261229145532.53540-1-philmd@mailo.com>
References: <20261229145532.53540-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.15; envelope-from=philmd@mailo.com;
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
three-phase ResettableClass interface. Set phases.hold directly on
TYPE_PNV_PSI, and chain the parent hold phase via
resettable_class_set_parent_phases() in TYPE_PNV9_PSI.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <20261130-ppc-resettable-v1-1-dc9f7fe881e4@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/ppc/pnv_psi.c | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/hw/ppc/pnv_psi.c b/hw/ppc/pnv_psi.c
index 39ec448f3cae..fbe8eb1ef622 100644
--- a/hw/ppc/pnv_psi.c
+++ b/hw/ppc/pnv_psi.c
@@ -32,6 +32,7 @@
 #include "hw/ppc/pnv.h"
 #include "hw/ppc/pnv_xscom.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "hw/ppc/pnv_psi.h"
 
 #include <libfdt.h>
@@ -446,9 +447,9 @@ static const MemoryRegionOps pnv_psi_xscom_ops = {
     }
 };
 
-static void pnv_psi_reset(DeviceState *dev)
+static void pnv_psi_reset_hold(Object *obj, ResetType type)
 {
-    PnvPsi *psi = PNV_PSI(dev);
+    PnvPsi *psi = PNV_PSI(obj);
 
     memset(psi->regs, 0x0, sizeof(psi->regs));
 
@@ -839,11 +840,15 @@ static void pnv_psi_power9_set_irq(void *opaque, int irq, int state)
     qemu_set_irq(psi->qirqs[irq], state);
 }
 
-static void pnv_psi_power9_reset(DeviceState *dev)
-{
-    Pnv9Psi *psi = PNV9_PSI(dev);
+static ResettablePhases pnv_psi_power9_parent_phases;
 
-    pnv_psi_reset(dev);
+static void pnv_psi_power9_reset_hold(Object *obj, ResetType type)
+{
+    Pnv9Psi *psi = PNV9_PSI(obj);
+
+    if (pnv_psi_power9_parent_phases.hold) {
+        pnv_psi_power9_parent_phases.hold(obj, type);
+    }
 
     if (memory_region_is_mapped(&psi->source.esb_mmio)) {
         memory_region_del_subregion(get_system_memory(), &psi->source.esb_mmio);
@@ -899,9 +904,12 @@ static void pnv_psi_power9_class_init(ObjectClass *klass, const void *data)
     XiveNotifierClass *xfc = XIVE_NOTIFIER_CLASS(klass);
     static const char compat[] = "ibm,power9-psihb-x\0ibm,psihb-x";
 
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
     dc->desc    = "PowerNV PSI Controller POWER9";
     dc->realize = pnv_psi_power9_realize;
-    device_class_set_legacy_reset(dc, pnv_psi_power9_reset);
+    resettable_class_set_parent_phases(rc, NULL, pnv_psi_power9_reset_hold,
+                                       NULL, &pnv_psi_power9_parent_phases);
 
     ppc->xscom_pcba = PNV9_XSCOM_PSIHB_BASE;
     ppc->xscom_size = PNV9_XSCOM_PSIHB_SIZE;
@@ -983,9 +991,11 @@ static void pnv_psi_class_init(ObjectClass *klass, const void *data)
 
     xdc->dt_xscom = pnv_psi_dt_xscom;
 
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
     dc->desc = "PowerNV PSI Controller";
     device_class_set_props(dc, pnv_psi_properties);
-    device_class_set_legacy_reset(dc, pnv_psi_reset);
+    rc->phases.hold = pnv_psi_reset_hold;
     dc->user_creatable = false;
 }
 
-- 
2.55.0




