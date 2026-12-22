Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29FE0606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=DAKkzqvx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg7MX-000608-Fc; Tue, 22 Dec 2026 16:25:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xg7LB-0004bS-Pf
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:24:16 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xg7L7-0007Iy-TD
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:24:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797974648; bh=L7V2MOcFhEs4jwFr6QYEL39Zr9hZTk9osq5xd7ZClRM=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=DAKkzqvx5wJ8cu9BS/aq51WJo6hFTEauhYPff/9xeAwuwX4F4g8JtEccoZpQZz6Zj
 2RgRN+d0lrbm43I/GeSFH6XxerLhk6VoBB0J9waU3R5P6yIzwnsB6PcKNwJ6hKd5sy
 EghzVfE3Zko8MNP9XWV3RskLW3qahJwIg0wp5KMk=
Received: by be1-8.in.mailobj.net [192.168.91.18] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 22 Dec 2026 22:24:08 +0100 (CET)
X-EA-Auth: E59l8aMbBHmdUPdjE5pGJPuR6Do9ns5zeyM66deH8VFwfFmZLoWzsg1lcJDE44fli0gaKcUn7a5OchKtELNdqAsLSDiVqHEz
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Markus Armbruster <armbru@pond.sub.org>,
 =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?= <aleszlucero@gmail.com>
Subject: [RFC PATCH v2 12/13] hw/pci-host/astro: Do not assign DeviceState::id
 to Elroy
Date: Tue, 22 Dec 2026 22:23:17 +0100
Message-ID: <20261222212318.14753-13-philmd@mailo.com>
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

DeviceState::id belongs to the user, so "-device ...,id=elroy0"
creates a duplicate. Name the Elroys with QOM child properties
of the Astro chip, and use that name for the memory regions,
whose names do not change. The PCI bus is explicitly named
"pci".

A bus= path such as bus=/elroy0/pci still resolves, by the QOM
child name.

Cc: qemu-stable@nongnu.org
Fixes: e029bb00a79b ("hw/pci-host: Add Astro system bus adapter")
Reported-by: Markus Armbruster <armbru@pond.sub.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/pci-host/astro.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/hw/pci-host/astro.c b/hw/pci-host/astro.c
index c688418dedab..b6340ed82600 100644
--- a/hw/pci-host/astro.c
+++ b/hw/pci-host/astro.c
@@ -459,11 +459,12 @@ static void elroy_pcihost_realize(DeviceState *dev, Error **errp)
     PCIHostState *phb = PCI_HOST_BRIDGE(dev);
     SysBusDevice *sbd = SYS_BUS_DEVICE(dev);
     Object *obj = OBJECT(s);
+    const char *name = object_get_canonical_path_component(obj);
     g_autofree char *elroy_mmio_name = NULL;
 
     /* Elroy config access from CPU.  */
     memory_region_init_io(&s->this_mem, obj, &elroy_chip_ops,
-                          s, dev->id, 0x2000);
+                          s, name, 0x2000);
 
     /* Elroy PCI config. */
     memory_region_init_io(&phb->conf_mem, obj,
@@ -478,7 +479,7 @@ static void elroy_pcihost_realize(DeviceState *dev, Error **errp)
                                 &phb->data_mem);
 
     /* Elroy PCI bus memory.  */
-    elroy_mmio_name = g_strdup_printf("%s-pci-mmio", dev->id);
+    elroy_mmio_name = g_strdup_printf("%s-pci-mmio", name);
     memory_region_init(&s->pci_mmio, obj, elroy_mmio_name, UINT64_MAX);
     memory_region_init_io(&s->pci_io, obj, &unassigned_io_ops, obj,
                             "pci-isa-mmio",
@@ -539,12 +540,13 @@ static void elroy_register_types(void)
 type_init(elroy_register_types)
 
 
-static ElroyState *elroy_init(int num)
+static ElroyState *elroy_init(AstroState *s, int num)
 {
+    g_autofree char *name = g_strdup_printf("elroy%d", num);
     DeviceState *dev;
 
     dev = qdev_new(TYPE_ELROY_PCI_HOST_BRIDGE);
-    dev->id = g_strdup_printf("elroy%d", num);
+    object_property_add_child(OBJECT(s), name, OBJECT(dev));
     sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), &error_fatal);
 
     return ELROY_PCI_HOST_BRIDGE(dev);
@@ -1037,7 +1039,7 @@ static void astro_realize(DeviceState *obj, Error **errp)
         addr_offset = astro_elroy_hpa_offset(s, i);
         rope = astro_elroy_rope_nr(s, i);
 
-        elroy = elroy_init(i);
+        elroy = elroy_init(s, i);
         s->elroy[i] = elroy;
         elroy->hpa = ASTRO_HPA + addr_offset;
         elroy->pci_bus_num = i;
-- 
2.55.0




