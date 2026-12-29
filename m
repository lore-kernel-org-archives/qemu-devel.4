Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74EB606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=D5tvmbvP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYrm-0004LU-3o; Tue, 29 Dec 2026 10:11:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYqY-0003eR-Je
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:10:46 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYqW-0006q5-Ei
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:10:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798557038; bh=AUNkD6bo94aTqJ5wZdmHG2hO0+g1zM2FAx+C0q09Jhk=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=D5tvmbvPyznDlbO3ArU1qvrmNKcF7s6101MA9dnNLeP/LSW7Kc7JonQkqNtvp4lF/
 pLqyYeIbY+RjlFxqxpT5iHAr3Rtqi/v9yBv7Y/WiXq58NkHDNG4JzIERtzsC2yr9xW
 9tSynf4jQcw+SBACzTg16srXRxaNZo8BJVR9OJUc=
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:10:38 +0100 (CET)
X-EA-Auth: d4FusQR43tqTrUjyrRUNepE4SAaJB7Ot8vfrT3/R7cg1mSR267akArWvKmBJvduoyBVavD/5xkBRrvf7CPt0BTJqQfoyNbUm
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 080/159] hw/scsi/megasas: Convert to Resettable interface
Date: Tue, 29 Dec 2026 15:54:11 +0100
Message-ID: <20261229145532.53540-81-philmd@mailo.com>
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
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_PCI_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <20261130-scsi-resettable-v1-5-5ad16e5754e5@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/scsi/megasas.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/scsi/megasas.c b/hw/scsi/megasas.c
index 9e712721f80c..7108224ef240 100644
--- a/hw/scsi/megasas.c
+++ b/hw/scsi/megasas.c
@@ -21,6 +21,7 @@
 #include "qemu/osdep.h"
 #include "hw/pci/pci.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "system/dma.h"
 #include "system/block-backend.h"
 #include "system/rtc.h"
@@ -2274,9 +2275,9 @@ static void megasas_soft_reset(MegasasState *s)
     s->boot_event = s->event_count;
 }
 
-static void megasas_scsi_reset(DeviceState *dev)
+static void megasas_scsi_reset_hold(Object *obj, ResetType type)
 {
-    MegasasState *s = MEGASAS(dev);
+    MegasasState *s = MEGASAS(obj);
 
     megasas_soft_reset(s);
 }
@@ -2535,6 +2536,7 @@ static void megasas_class_init(ObjectClass *oc, const void *data)
     DeviceClass *dc = DEVICE_CLASS(oc);
     PCIDeviceClass *pc = PCI_DEVICE_CLASS(oc);
     MegasasBaseClass *e = MEGASAS_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
     const MegasasInfo *info = data;
 
     pc->realize = megasas_scsi_realize;
@@ -2550,7 +2552,7 @@ static void megasas_class_init(ObjectClass *oc, const void *data)
     e->product_name = info->product_name;
     e->product_version = info->product_version;
     device_class_set_props_n(dc, info->props, info->props_count);
-    device_class_set_legacy_reset(dc, megasas_scsi_reset);
+    rc->phases.hold = megasas_scsi_reset_hold;
     dc->vmsd = info->vmsd;
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
     dc->desc = info->desc;
-- 
2.55.0




