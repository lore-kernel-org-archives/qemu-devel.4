Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5DE606A68D
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=T5Joi0Ud
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xig7H-0005un-VV; Tue, 29 Dec 2026 17:56:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xig6s-0005rs-9v
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:56:06 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xig6q-0002j8-09
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:56:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798584957; bh=fN4t5t5cAg8wALJDF5iu7GO9dHSTw77d9eBPFcy9RA8=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=T5Joi0Udo7AQVkGKpJGeexM/DJhAegvuERUXxm6Kgkoxm0+thZHZBGzxP5OtxjVlN
 KCJRLKrAPzSDErFRXM5QdCVHaHAXD8xzoI3lkZYdx46oYdPXDb7IbdtUu3FqIBftLD
 CXmSE9H/A23yf8REfOIU/+pUQvg9NCLuSsoaEtRc=
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:55:57 +0100 (CET)
X-EA-Auth: Hfz8FaQomJrEPpFN0WQakFozz9p6NgHJHDc+9MWBumKxhCh0pnvr2G5656RnjgI+8XanaNJyLTf6HFqEoEBC96X/djZORido
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 150/159] hw/qdev: Fix stack overflow in qdev_get_fw_dev_path()
Date: Tue, 29 Dec 2026 23:55:44 +0100
Message-ID: <20261229225555.29645-1-philmd@mailo.com>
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

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

qdev_get_fw_dev_path() formats into a char[128] and sums snprintf()
return values. Once truncated, the sum exceeds the buffer size, the
remaining size wraps and the next snprintf() writes past the end.
Use a GString instead. Paths which fit are unchanged.

Reproducer, with 9 nested PCI bridges:

  $ qemu-system-x86_64 -M pc \
    -nodefaults -display none -S -monitor none \
    -device pci-bridge,id=br1,chassis_nr=1,addr=3 \
    -device pci-bridge,id=br2,chassis_nr=2,bus=br1,addr=3 \
    -device pci-bridge,id=br3,chassis_nr=3,bus=br2,addr=3 \
    -device pci-bridge,id=br4,chassis_nr=4,bus=br3,addr=3 \
    -device pci-bridge,id=br5,chassis_nr=5,bus=br4,addr=3 \
    -device pci-bridge,id=br6,chassis_nr=6,bus=br5,addr=3 \
    -device pci-bridge,id=br7,chassis_nr=7,bus=br6,addr=3 \
    -device pci-bridge,id=br8,chassis_nr=8,bus=br7,addr=3 \
    -device pci-bridge,id=br9,chassis_nr=9,bus=br8,addr=3 \
    -device e1000,bus=br9,addr=3,bootindex=1

  ==36994==ERROR: AddressSanitizer: stack-buffer-overflow on address 0x16fdfc2aa
  WRITE of size 1 at 0x16fdfc2aa thread T0
      #0 0x108fa9c9c in memcpy+0x29c (libclang_rt.asan_osx_dynamic.dylib:arm64e+0x85c9c)
      #1 0x198cd0ac8 in __sfvwrite+0x14c (libsystem_c.dylib:arm64e+0x4ac8)
      #2 0x198cd06ec in __vfprintf+0x2c84 (libsystem_c.dylib:arm64e+0x46ec)
      #3 0x198cf8c1c in _vsnprintf+0xd0 (libsystem_c.dylib:arm64e+0x2cc1c)
      #4 0x108f3fc00 in vsnprintf+0x7c (libclang_rt.asan_osx_dynamic.dylib:arm64e+0x1bc00)
      #5 0x108f40768 in snprintf+0x44 (libclang_rt.asan_osx_dynamic.dylib:arm64e+0x1c768)
      #6 0x100936630 in qdev_get_fw_dev_path_helper qdev-fw.c:81
      #7 0x100935fb4 in qdev_get_fw_dev_path qdev-fw.c:91
      #8 0x101674738 in get_boot_device_path bootdevice.c:215
      #9 0x101673f8c in get_boot_devices_list bootdevice.c:261
      #10 0x101045ac0 in fw_cfg_machine_reset fw_cfg.c:975

Cc: qemu-stable@nongnu.org
Fixes: 1ca4d09ae0bc ("Add bootindex parameter to net/block/fd device")
Acked-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>
Message-Id: <20261214113757.21260-1-philmd@oss.qualcomm.com>
---
 hw/core/qdev-fw.c | 41 +++++++++++++++++------------------------
 1 file changed, 17 insertions(+), 24 deletions(-)

diff --git a/hw/core/qdev-fw.c b/hw/core/qdev-fw.c
index f1489c02dfc8..6e3deb4b4663 100644
--- a/hw/core/qdev-fw.c
+++ b/hw/core/qdev-fw.c
@@ -60,37 +60,30 @@ char *qdev_get_own_fw_dev_path_from_handler(BusState *bus, DeviceState *dev)
     return fw_path_provider_try_get_dev_path(obj, bus, dev);
 }
 
-static int qdev_get_fw_dev_path_helper(DeviceState *dev, char *p, int size)
+static void qdev_get_fw_dev_path_helper(DeviceState *dev, GString *p)
 {
-    int l = 0;
+    g_autofree char *d = NULL;
 
-    if (dev && dev->parent_bus) {
-        char *d;
-        l = qdev_get_fw_dev_path_helper(dev->parent_bus->parent, p, size);
-        d = qdev_get_fw_dev_path_from_handler(dev->parent_bus, dev);
-        if (!d) {
-            d = bus_get_fw_dev_path(dev->parent_bus, dev);
-        }
-        if (d) {
-            l += snprintf(p + l, size - l, "%s", d);
-            g_free(d);
-        } else {
-            return l;
-        }
+    if (!dev || !dev->parent_bus) {
+        return;
     }
-    l += snprintf(p + l , size - l, "/");
-
-    return l;
+    qdev_get_fw_dev_path_helper(dev->parent_bus->parent, p);
+    d = qdev_get_fw_dev_path_from_handler(dev->parent_bus, dev);
+    if (!d) {
+        d = bus_get_fw_dev_path(dev->parent_bus, dev);
+    }
+    if (!d) {
+        return;
+    }
+    g_string_append_c(p, '/');
+    g_string_append(p, d);
 }
 
 char *qdev_get_fw_dev_path(DeviceState *dev)
 {
-    char path[128];
-    int l;
+    GString *p = g_string_new(NULL);
 
-    l = qdev_get_fw_dev_path_helper(dev, path, 128);
+    qdev_get_fw_dev_path_helper(dev, p);
 
-    path[l - 1] = '\0';
-
-    return g_strdup(path);
+    return g_string_free(p, FALSE);
 }
-- 
2.55.0




