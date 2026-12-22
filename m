Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36D3606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=PxjTGjD6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg7Lm-00056J-6k; Tue, 22 Dec 2026 16:24:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xg7L1-0004RS-9b
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:24:03 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xg7Kz-0007I9-RN
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:24:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797974640; bh=tPLPZbYU7GHI/4gKSH4zd3+iP9ldZakp6mtroNS0rgM=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=PxjTGjD6P+H7teVjIkFHEnc9uH7u+M2k6Bhd0eKcaXF6CGRmS+xImce0+OxE2yWtP
 1aiyv7m+l3r4DJc6IUI4Z7KLlRb5yeQAjuHiwrCAnv+wAAgFqGF/guGLqmFzDWBCwL
 B9U07Yy9f7o0WXwHmDCD1cSAPGRvPMDCDYY7/MUY=
Received: by be1-8.in.mailobj.net [192.168.91.18] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 22 Dec 2026 22:24:00 +0100 (CET)
X-EA-Auth: 1Mcny3zVr+1SVAJcOYExM+WQ7nz9l3pCXw3EW7cSV06PVAm7EEvjimn7/OhbS6SInG0HVG3xy3IHtobcgjSCpf6XSBKQ3QCW
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Markus Armbruster <armbru@pond.sub.org>,
 =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?= <aleszlucero@gmail.com>
Subject: [RFC PATCH v2 10/13] hw/riscv: Do not assign an ID to the platform bus
Date: Tue, 22 Dec 2026 22:23:15 +0100
Message-ID: <20261222212318.14753-11-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222212318.14753-1-philmd@mailo.com>
References: <20261222212318.14753-1-philmd@mailo.com>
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

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

DeviceState::id belongs to the user, so a device with
id=platform-bus-device duplicates it. Name the platform
bus with a QOM child property of the machine instead.

Its QOM path changes from /machine/unattached/device[N]
to /machine/platform-bus-device.

Cc: qemu-stable@nongnu.org
Fixes: 1832b7cb3f64 ("hw/riscv: virt: Create a platform bus")
Reported-by: Markus Armbruster <armbru@pond.sub.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/riscv/device-common.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/hw/riscv/device-common.c b/hw/riscv/device-common.c
index d1a6814f87fa..e12fd6e843e3 100644
--- a/hw/riscv/device-common.c
+++ b/hw/riscv/device-common.c
@@ -33,7 +33,8 @@ DeviceState *riscv_create_platform_bus(DeviceState *irqchip,
     SysBusDevice *sysbus;
 
     dev = qdev_new(TYPE_PLATFORM_BUS_DEVICE);
-    dev->id = g_strdup(TYPE_PLATFORM_BUS_DEVICE);
+    object_property_add_child(qdev_get_machine(), TYPE_PLATFORM_BUS_DEVICE,
+                              OBJECT(dev));
     qdev_prop_set_uint32(dev, "num_irqs", platform_bus_num_irqs);
     qdev_prop_set_uint32(dev, "mmio_size", platform_bus_mem->size);
     sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), &error_fatal);
-- 
2.55.0




