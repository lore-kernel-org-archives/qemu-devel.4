Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548C7606A33C
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=Y8E+yThJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg7Kv-0004KJ-Gf; Tue, 22 Dec 2026 16:23:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xg7Kh-0004F2-I0
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:23:44 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xg7Kf-0007GD-TQ
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:23:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797974620; bh=wezVgEEO1OqG+RVjvpy55vfdjgJiYdU7W+v1Eu6JrTA=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=Y8E+yThJMYvFntHZpRoijWv14ebZ9JBaUJPQaj6voq50UD47DB2xdCFmTWe1eujru
 AX0tbP/Pbs/Od+efFWDg7GEkzNIKsju2+WtpuOlNF/JcPRy6lr5bnbcTFKNcgFd12G
 9uyWYHY1qh1YztxeKUlJSZ2yEuGR8NQHt50MdrQE=
Received: by be1-6.in.mailobj.net [192.168.91.16] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 22 Dec 2026 22:23:40 +0100 (CET)
X-EA-Auth: Vx6tQireAaEuBavbiyKWFNRbaxpZyv8zA09RjgF81A2Xy5/ymmFf87I9r70K7+xlXzgvPcGh/4qdJKp7hj0+pvS8BnhBHVOG
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Markus Armbruster <armbru@pond.sub.org>,
 =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?= <aleszlucero@gmail.com>
Subject: [RFC PATCH v2 05/13] hw/sh4/sh7750: Do not assign DeviceState::id to
 SCI and SCIF
Date: Tue, 22 Dec 2026 22:23:10 +0100
Message-ID: <20261222212318.14753-6-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222212318.14753-1-philmd@mailo.com>
References: <20261222212318.14753-1-philmd@mailo.com>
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
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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

DeviceState::id belongs to the user, so "-device ...,id=sci"
creates a duplicate. Name the devices with QOM child properties
of the machine instead, and use that name in sh_serial for the
memory region and the trace events. The QOM paths change from
/machine/unattached/device[N] to /machine/sci and /machine/scif.

Cc: qemu-stable@nongnu.org
Fixes: beeb520925d5 ("hw/char/sh_serial: QOM-ify")
Reported-by: Markus Armbruster <armbru@pond.sub.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/char/sh_serial.c | 13 +++++++------
 hw/sh4/sh7750.c     |  6 ++++--
 2 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/hw/char/sh_serial.c b/hw/char/sh_serial.c
index 8933af24be10..f829658ed46a 100644
--- a/hw/char/sh_serial.c
+++ b/hw/char/sh_serial.c
@@ -33,6 +33,7 @@
 #include "hw/core/qdev-properties-system.h"
 #include "hw/sh4/sh.h"
 #include "chardev/char-fe.h"
+#include "qom/object.h"
 #include "qapi/error.h"
 #include "qemu/timer.h"
 #include "qemu/log.h"
@@ -90,10 +91,10 @@ static void sh_serial_write(void *opaque, hwaddr offs,
                             uint64_t val, unsigned size)
 {
     SHSerialState *s = opaque;
-    DeviceState *d = DEVICE(s);
+    const char *name = object_get_canonical_path_component(OBJECT(s));
     unsigned char ch;
 
-    trace_sh_serial_write(d->id, size, offs, val);
+    trace_sh_serial_write(name, size, offs, val);
     switch (offs) {
     case 0x00: /* SMR */
         s->smr = val & ((s->feat & SH_SERIAL_FEAT_SCIF) ? 0x7b : 0xff);
@@ -209,7 +210,7 @@ static uint64_t sh_serial_read(void *opaque, hwaddr offs,
                                unsigned size)
 {
     SHSerialState *s = opaque;
-    DeviceState *d = DEVICE(s);
+    const char *name = object_get_canonical_path_component(OBJECT(s));
     uint32_t ret = UINT32_MAX;
 
 #if 0
@@ -302,7 +303,7 @@ static uint64_t sh_serial_read(void *opaque, hwaddr offs,
             break;
         }
     }
-    trace_sh_serial_read(d->id, size, offs, ret);
+    trace_sh_serial_read(name, size, offs, ret);
 
     if (ret > UINT16_MAX) {
         qemu_log_mask(LOG_GUEST_ERROR,
@@ -410,8 +411,8 @@ static void sh_serial_realize(DeviceState *d, Error **errp)
     SHSerialState *s = SH_SERIAL(d);
     MemoryRegion *iomem = g_malloc(sizeof(*iomem));
 
-    assert(d->id);
-    memory_region_init_io(iomem, OBJECT(d), &sh_serial_ops, s, d->id, 0x28);
+    memory_region_init_io(iomem, OBJECT(d), &sh_serial_ops, s,
+                          object_get_canonical_path_component(OBJECT(d)), 0x28);
     sysbus_init_mmio(SYS_BUS_DEVICE(d), iomem);
     qdev_init_gpio_out_named(d, &s->eri, "eri", 1);
     qdev_init_gpio_out_named(d, &s->rxi, "rxi", 1);
diff --git a/hw/sh4/sh7750.c b/hw/sh4/sh7750.c
index 6aa7f6377341..d6b9f3862fae 100644
--- a/hw/sh4/sh7750.c
+++ b/hw/sh4/sh7750.c
@@ -28,6 +28,8 @@
 #include "hw/core/sysbus.h"
 #include "hw/core/irq.h"
 #include "hw/sh4/sh.h"
+#include "hw/core/qdev.h"
+#include "qom/object.h"
 #include "system/system.h"
 #include "target/sh4/cpu.h"
 #include "hw/core/qdev-properties.h"
@@ -763,7 +765,7 @@ SH7750State *sh7750_init(SuperHCPU *cpu, MemoryRegion *sysmem)
 
     /* SCI */
     dev = qdev_new(TYPE_SH_SERIAL);
-    dev->id = g_strdup("sci");
+    object_property_add_child(qdev_get_machine(), "sci", OBJECT(dev));
     qdev_prop_set_chr(dev, "chardev", serial_hd(0));
     sb = SYS_BUS_DEVICE(dev);
     sysbus_realize_and_unref(sb, &error_fatal);
@@ -780,7 +782,7 @@ SH7750State *sh7750_init(SuperHCPU *cpu, MemoryRegion *sysmem)
 
     /* SCIF */
     dev = qdev_new(TYPE_SH_SERIAL);
-    dev->id = g_strdup("scif");
+    object_property_add_child(qdev_get_machine(), "scif", OBJECT(dev));
     qdev_prop_set_chr(dev, "chardev", serial_hd(1));
     qdev_prop_set_uint8(dev, "features", SH_SERIAL_FEAT_SCIF);
     sb = SYS_BUS_DEVICE(dev);
-- 
2.55.0




