Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68BF606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=EWKktx/R
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg7Mp-0006XX-R2; Tue, 22 Dec 2026 16:25:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xg7LD-0004g7-Jo
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:24:16 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xg7LB-0007JF-Uv
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:24:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797974652; bh=XPAUQFf0HqupmRoh0a//klymh/Yr8UVHl2ONlD7yJr8=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=EWKktx/RLkNVlRsL06pypqzPLhRO8RJGPydnZfI0TSjH85TDF/EFKgxJUNJxoaHtR
 jAl+7DLGyJdidU4g3VsNAoNX6JyoWUY1ZVD2trc75iS9/2zh9UguqMNirKL6SHGdLW
 l5wfEBceZxamcIK6W8j218mF40iBT/Tf8zciUzVU=
Received: by be1-3.in.mailobj.net [192.168.91.13] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 22 Dec 2026 22:24:12 +0100 (CET)
X-EA-Auth: hG8jebJIjRDWrpgrUEtBmhrUZwjJAX9J+v7AfpxmvMeyUjW0lslAhKk4/K2RYxOr9JNniDw7x2A4UTPbKpdkU2YhFPz3f7ZZ
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Markus Armbruster <armbru@pond.sub.org>,
 =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?= <aleszlucero@gmail.com>
Subject: [RFC PATCH v2 13/13] hw/s390x/s390-pci-bus: Do not assign an ID to
 PCI devices
Date: Tue, 22 Dec 2026 22:23:18 +0100
Message-ID: <20261222212318.14753-14-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222212318.14753-1-philmd@mailo.com>
References: <20261222212318.14753-1-philmd@mailo.com>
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

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

For a PCI device without ID, s390_pcihost_plug() makes one up to
link it to its zPCI device. Such "auto_*" IDs cannot clash with
user ones, but only the user should set the ID: keep the string
in the zPCI "target" property only.

query-pci and events no longer report "auto_*" IDs.

Reported-by: Markus Armbruster <armbru@pond.sub.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/s390x/s390-pci-bus.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/hw/s390x/s390-pci-bus.c b/hw/s390x/s390-pci-bus.c
index 742c95aea148..1c112b4b4200 100644
--- a/hw/s390x/s390-pci-bus.c
+++ b/hw/s390x/s390-pci-bus.c
@@ -1215,6 +1215,9 @@ static void s390_pcihost_plug(const HotplugHandler *hotplug_dev, DeviceState *de
             s390_pci_update_subordinate(pdev, s->bus_no);
         }
     } else if (object_dynamic_cast(OBJECT(dev), TYPE_PCI_DEVICE)) {
+        const char *target = dev->id;
+        g_autofree char *auto_target = NULL;
+
         pdev = PCI_DEVICE(dev);
 
         /*
@@ -1229,16 +1232,17 @@ static void s390_pcihost_plug(const HotplugHandler *hotplug_dev, DeviceState *de
             return;
         }
 
-        if (!dev->id) {
+        if (!target) {
             /* In the case the PCI device does not define an id */
-            /* we generate one based on the PCI address         */
-            dev->id = g_strdup_printf("auto_%02x:%02x.%01x",
-                                      pci_dev_bus_num(pdev),
-                                      PCI_SLOT(pdev->devfn),
-                                      PCI_FUNC(pdev->devfn));
+            /* we generate a target based on the PCI address    */
+            auto_target = g_strdup_printf("auto_%02x:%02x.%01x",
+                                          pci_dev_bus_num(pdev),
+                                          PCI_SLOT(pdev->devfn),
+                                          PCI_FUNC(pdev->devfn));
+            target = auto_target;
         }
 
-        pbdev = s390_pci_find_dev_by_target(s, dev->id);
+        pbdev = s390_pci_find_dev_by_target(s, target);
         if (!pbdev) {
             /*
              * VFs are automatically created by PF, and creating zpci for them
@@ -1250,7 +1254,7 @@ static void s390_pcihost_plug(const HotplugHandler *hotplug_dev, DeviceState *de
                 return;
             }
 
-            pbdev = s390_pci_device_new(s, dev->id, errp);
+            pbdev = s390_pci_device_new(s, target, errp);
             if (!pbdev) {
                 return;
             }
-- 
2.55.0




