Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35339606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=GyRTkFy8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYvj-0006aS-Bo; Tue, 29 Dec 2026 10:16:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYva-0006Lc-5M
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:15:55 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYvY-0004mK-Kr
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:15:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798557350; bh=FoSpaLPq8uhnVUYF70iigd5zsv4froG3bvz/cIaIdKg=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=GyRTkFy8tVkHUVvIRQBRMasSGuy7A/odTKhxjApKSRhnyBsoi4ZlUZB+AEdIHUD0B
 2B8Ekwl/x8mwInAJ0f247v1xcJdULuFwTZ8FAxwwz/bHwOFlGeyqk40OKYTU6R1Hig
 GXj+NZy0Rzk0VflJyo0DNs8Ld4PFATWDgT2eq61g=
Received: by be1-2.in.mailobj.net [192.168.91.12] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:15:50 +0100 (CET)
X-EA-Auth: Z7XhDKWXPG3ziqaZh7HJSNmjZ6+DwbqGCLoV5QMwuUJAGZduCQwM4MteFAcbtjnSUNMKhPDwk6kVu+iR+ci16rF2m1VUP/4i
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 108/159] hw/usb/pc87560-ohci: Convert to Resettable interface
Date: Tue, 29 Dec 2026 15:54:39 +0100
Message-ID: <20261229145532.53540-109-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261229145532.53540-1-philmd@mailo.com>
References: <20261229145532.53540-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.12; envelope-from=philmd@mailo.com;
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

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
usb_ohci_reset_pci_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Tommaso Califano <tcalifano@redhat.com>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <20261130-b4-usb-resettable-v1-11-2ee503f50c8a@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/usb/pc87560-ohci.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/usb/pc87560-ohci.c b/hw/usb/pc87560-ohci.c
index cc00f6e93676..5c182060c3ba 100644
--- a/hw/usb/pc87560-ohci.c
+++ b/hw/usb/pc87560-ohci.c
@@ -280,10 +280,9 @@ static void usb_ohci_exit(PCIDevice *dev)
     timer_free(s->eof_timer);
 }
 
-static void usb_ohci_reset_pci(DeviceState *d)
+static void usb_ohci_reset_pci_hold(Object *obj, ResetType type)
 {
-    PCIDevice *dev = PCI_DEVICE(d);
-    OHCIPCIState *ohci = NSC_PCI_OHCI(dev);
+    OHCIPCIState *ohci = NSC_PCI_OHCI(obj);
     OHCIState *s = &ohci->state;
 
     ohci_hard_reset(s);
@@ -315,6 +314,7 @@ static void ohci_pci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize       = usb_ohci_realize_pci;
     k->exit          = usb_ohci_exit;
@@ -333,7 +333,7 @@ static void ohci_pci_class_init(ObjectClass *klass, const void *data)
     dc->hotpluggable = false;
     dc->user_creatable = false;
     dc->vmsd         = &vmstate_ohci;
-    device_class_set_legacy_reset(dc, usb_ohci_reset_pci);
+    rc->phases.hold = usb_ohci_reset_pci_hold;
 }
 
 static const TypeInfo ohci_pci_info = {
-- 
2.55.0




