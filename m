Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F3C606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=TtUleglZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYsI-0005No-DM; Tue, 29 Dec 2026 10:12:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYrn-0004Ur-2W
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:11:59 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYrl-0008HK-6k
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:11:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798557115; bh=P4uNdbkeVBvdBByxTBv4glJjnV2Xssd+JrmzhAtFtzk=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=TtUleglZuZ2N9mfWaYwhr8HYNKhBPsKmw4STzWB7tqM2PQKUN13rYNp45SFnuBlat
 Fui8cXdDsOijMoXjzLQQG4K4rMeyinjEov4S9staaYFRkMuMBSW8+A1bK8ghDn3mW/
 Zng2bP+BjbM1lWO9Xt3czwjcLJL75lZ7v/szv/HI=
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:11:55 +0100 (CET)
X-EA-Auth: /C5CbXN8EKww5EFygDezfqrSFeaHJP6PmXyT2az5ZYkV0Lk4soVOHYqcCfrVwBchajcJC+HKjGHbn22y3Sqb4WpqlW+mkJFM
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 087/159] hw/sd/cadence_sdhci: Convert to Resettable interface
Date: Tue, 29 Dec 2026 15:54:18 +0100
Message-ID: <20261229145532.53540-88-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261229145532.53540-1-philmd@mailo.com>
References: <20261229145532.53540-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.8; envelope-from=philmd@mailo.com;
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
Resettable interface by implementing the hold phase in
cadence_sdhci_reset_hold().

Extract the reset logic into cadence_sdhci_do_reset() so the MMIO
software reset path does not invoke the Resettable phase handler
directly.

Reviewed-by: Bin Meng <bin.meng@processmission.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Message-ID: <20261130-sd-resettable-v2-3-865a72f1ec6f@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/sd/cadence_sdhci.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/hw/sd/cadence_sdhci.c b/hw/sd/cadence_sdhci.c
index 8476baf67fbc..e89ea101199f 100644
--- a/hw/sd/cadence_sdhci.c
+++ b/hw/sd/cadence_sdhci.c
@@ -56,16 +56,19 @@ static void cadence_sdhci_instance_init(Object *obj)
                             &s->sdhci, TYPE_SYSBUS_SDHCI);
 }
 
-static void cadence_sdhci_reset(DeviceState *dev)
+static void cadence_sdhci_do_reset(CadenceSDHCIState *s)
 {
-    CadenceSDHCIState *s = CADENCE_SDHCI(dev);
-
     memset(s->regs, 0, CADENCE_SDHCI_REG_SIZE);
     s->regs[TO_REG(CADENCE_SDHCI_HRS00)] = CADENCE_SDHCI_HRS00_POR_VAL;
 
     device_cold_reset(DEVICE(&s->sdhci));
 }
 
+static void cadence_sdhci_reset_hold(Object *obj, ResetType type)
+{
+    cadence_sdhci_do_reset(CADENCE_SDHCI(obj));
+}
+
 static uint64_t cadence_sdhci_read(void *opaque, hwaddr addr, unsigned int size)
 {
     CadenceSDHCIState *s = opaque;
@@ -89,7 +92,7 @@ static void cadence_sdhci_write(void *opaque, hwaddr addr, uint64_t val,
          * clears to zero, so essentially this register remains unchanged.
          */
         if (val32 & CADENCE_SDHCI_HRS00_SWR) {
-            cadence_sdhci_reset(DEVICE(s));
+            cadence_sdhci_do_reset(s);
         }
 
         break;
@@ -168,10 +171,11 @@ static const VMStateDescription vmstate_cadence_sdhci = {
 static void cadence_sdhci_class_init(ObjectClass *classp, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(classp);
+    ResettableClass *rc = RESETTABLE_CLASS(classp);
 
     dc->desc = "Cadence SD/SDIO/eMMC Host Controller (SD4HC)";
     dc->realize = cadence_sdhci_realize;
-    device_class_set_legacy_reset(dc, cadence_sdhci_reset);
+    rc->phases.hold = cadence_sdhci_reset_hold;
     dc->vmsd = &vmstate_cadence_sdhci;
 }
 
-- 
2.55.0




