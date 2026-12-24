Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38733606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 03:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gr1+tiI3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgZG5-0004vI-0G; Wed, 23 Dec 2026 22:12:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruslichenko.r@gmail.com>)
 id 1xgZFQ-0004Ha-VE
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 22:12:15 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ruslichenko.r@gmail.com>)
 id 1xgZFN-0001i4-Nk
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 22:12:07 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4ecce8cff9aso1707273f8f.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 19:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798081924; x=1798686724; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ul8vST4b95VqNP2htnjbVdgIA/frx0/Bq50nz5lt6oU=;
 b=Gr1+tiI3Y+gIaqG2ZCgl7IiuKNaQEc9Kbgf7lKxWUlH01S2fEU4csxhZtnk2NSfBT4
 TFBlhS2lr0mGgTAkxTCZXFkYmx35+zXuXzUdOC4lGCop9T87fCB0y0XvznezvH52+cV6
 7smU1gZvnmy+uI1aTThfuyvr/0lHzpu2dcDstjAkEbeF/k0IQ8nKnUZ8aE8O8zp/j/0F
 WiSGlx0LjxMTQ74NScNH6LZj7gLPSWeQT0yjCG/CafXxbJmvGGrtTwztARG/QTIpH8co
 tR/vqpiqQKpCFKXksxdbYtWJLhYVSmI2fZoY3TQloBKMduNY9/v7sCKFzgUUhC81kKq2
 mtZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798081924; x=1798686724;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ul8vST4b95VqNP2htnjbVdgIA/frx0/Bq50nz5lt6oU=;
 b=pQCBUJmRdjObYB47ShSYXZiAGXGAEN2CmreX2ERn3hAMHaZhWcgmkmdYDPj2eerp6l
 G9BpVYZxaqkM7lRz5wVPqemwJpil5Rar82AA3BVmG8U/obmQyhbECH5av7N+sMJx7dB0
 M307JXWN9fofNXtMQwGV0CMStygPpPWj8E5E7Q991njeJOipaURMa1tas6dwfMCZbS0B
 ty3YRpkuOxSX8KPxA+GYooVwnLJt2curRbn/g9XhCk3RAjb4tvvG6Tby1RUx52opFOUn
 ccdnCThULtNo7FV43ESzWU7PdP4H/dhvCXIbZ/+Bz5DfwuYaO661/2qa7VpJIsu5Zri4
 NgJQ==
X-Gm-Message-State: AB4q+uGnvtJYHDTxIFSXjNy8hO7VNudajIhgASg3ZV/DPLMsqIu2Tfu/
 gnbaiGJ1svbbAHcBpnB8KNmMIwFXVDIY9sfhlj92BDJfmittQM+75NrV6Euy19dminwxyg==
X-Gm-Gg: AZFdTZdzvZUkF5dcxXeqQGfWepQ1799ik4OYIHgI2e5M/m7cQlvrdVBFa2cBGqXX8O7
 YJ3rTWBfx55UmNDvrMxs9Jb79arTyO7rV3FRrlEmhWCzr3DOpaaO24yeSeKeTtYk7XKEa/0bqnQ
 Lv7Gzirda+tyRe0gFClzaTCqpFoiFaB8ERbCvvjRgVahs8TuzFVq+JOx74jcKmXbtZgdysfWXOS
 oZZkkRQvi0s0HPZpmGrFxFbflYxfISmqtTqAxuVGugy7rEX2JEjefOii5Eba5URAVgLZUTp5lF1
 ftkikvEic82Zb99c80DbasKqUcX81TZqHMGL2YjjudrRKcCQQKFRHxdUHnFIm6X6DHx9xMMjatY
 XWI3se/PyMC5poGsDSaEM5Z3s9F/GQk/SlWxq+hkbTHQX7XohX3e/c/P/CiHbOcPU7VngAnmiOB
 oy8xZ+f8iGXIvXlvvIB+s1BteLJNzMvRYJWrewT3eoXPAZThT6GsOXkI8pe1T34D7RiqhmQ1GqH
 8p80/Bw6q4FJTHRhjm+fvY9RJ+mm7ov3+dKvA7Nw32lhmpsLEJIFE1pkh1UqxxShAp/ooGk6t+x
 fa9oFoU0radJCjRbItj6fTglOZMnp4ICPlsbrYsd/xkOjE2B9u6bzdxj6l2SzyExPEe/DbiA5rx
 L23vNECRx9TswLOa/OYkP
X-Received: by 2002:a5d:5849:0:b0:4ef:b72e:e1f8 with SMTP id
 ffacd0b85a97d-4f00dbfbc34mr13782764f8f.9.1798081924025; 
 Wed, 23 Dec 2026 19:12:04 -0800 (PST)
Received: from thinkpad-t470s.. (93-138-233-189.adsl.net.t-com.hr.
 [93.138.233.189]) by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm34503511f8f.23.2026.12.23.19.12.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 19:12:02 -0800 (PST)
From: Ruslan Ruslichenko <ruslichenko.r@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, artem_mygaiev@epam.com, volodymyr_babchuk@epam.com,
 alex.bennee@linaro.org, peter.maydell@linaro.org,
 francisco.iglesias@amd.com, edgar.iglesias@gmail.com, berrange@redhat.com,
 eugene@nuvacore.ai, Ruslan_Ruslichenko@epam.com,
 takahiro.nakata.wr@renesas.com, itai.handler@gmail.com,
 philmd@oss.qualcomm.com, mburton@qti.qualcomm.com,
 clement.mathieu--drif@bull.com, pbonzini@redhat.com,
 "Edgar E . Iglesias" <edgar.iglesias@amd.com>
Subject: [PATCH v3 10/15] hw/core: Add Remote Port Memory Master object
 skeleton
Date: Thu, 24 Dec 2026 04:11:15 +0100
Message-ID: <20261224031120.1124583-11-ruslichenko.r@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224031120.1124583-1-ruslichenko.r@gmail.com>
References: <20261224031120.1124583-1-ruslichenko.r@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=ruslichenko.r@gmail.com; helo=mail-wr1-x434.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruslan Ruslichenko <Ruslan_Ruslichenko@epam.com>

Introduce 'remote-port-memory-master' device skeleton.

This device exposes a MemoryRegion within QEMU that represents
resources located in the external simulator. When implemented
fully, read/write accesses to the region will be encapsulated
into Remote Port packets and transmitted to the peer.

This enables QEMU to map remote peripherals or memory into
its own address space.

Signed-off-by: Edgar E. Iglesias <edgar.iglesias@amd.com>
Signed-off-by: Takahiro Nakata <takahiro.nakata.wr@renesas.com>
Signed-off-by: Ruslan Ruslichenko <Ruslan_Ruslichenko@epam.com>
---
 hw/core/remote-port-memory-master.c         | 157 ++++++++++++++++++++
 hw/core/remote-port.c                       |  28 ++++
 include/hw/core/remote-port-memory-master.h |  73 +++++++++
 include/hw/core/remote-port.h               |   4 +
 4 files changed, 262 insertions(+)
 create mode 100644 hw/core/remote-port-memory-master.c
 create mode 100644 include/hw/core/remote-port-memory-master.h

diff --git a/hw/core/remote-port-memory-master.c b/hw/core/remote-port-memory-master.c
new file mode 100644
index 0000000000..eda5988d07
--- /dev/null
+++ b/hw/core/remote-port-memory-master.c
@@ -0,0 +1,157 @@
+/*
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * QEMU remote port memory master.
+ *
+ * Copyright (c) 2014 Xilinx Inc
+ * Written by Edgar E. Iglesias <edgar.iglesias@xilinx.com>
+ *
+ * This code is licensed under the GNU GPL.
+ */
+
+#include "qemu/osdep.h"
+#include "system/system.h"
+#include "qemu/log.h"
+#include "qapi/qmp/qerror.h"
+#include "qapi/error.h"
+#include "hw/core/sysbus.h"
+#include "migration/vmstate.h"
+#include "hw/core/qdev-properties.h"
+#include "trace.h"
+
+#include "hw/core/remote-port-proto.h"
+#include "hw/core/remote-port.h"
+#include "hw/core/remote-port-memory-master.h"
+
+#define REMOTE_PORT_MEMORY_MASTER_PARENT_CLASS \
+    object_class_get_parent( \
+            object_class_by_name(TYPE_REMOTE_PORT_MEMORY_MASTER))
+
+#define RP_MAX_ACCESS_SIZE 8
+
+static MemTxResult rp_mm_read(void *opaque, hwaddr addr, uint64_t *data,
+                                 unsigned size, MemTxAttrs attrs)
+{
+    /* TBD */
+    return MEMTX_OK;
+}
+
+static MemTxResult rp_mm_write(void *opaque, hwaddr addr, uint64_t data,
+                                  unsigned size, MemTxAttrs attrs)
+{
+    /* TBD */
+    return MEMTX_OK;
+}
+
+static const MemoryRegionOps rp_ops_template = {
+    .read_with_attrs = rp_mm_read,
+    .write_with_attrs = rp_mm_write,
+    .valid.max_access_size = RP_MAX_ACCESS_SIZE,
+    .valid.unaligned = true,
+    .impl.max_access_size = RP_MAX_ACCESS_SIZE,
+    .impl.unaligned = false,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+};
+
+static void rp_memory_master_realize(DeviceState *dev, Error **errp)
+{
+    RemotePortMemoryMaster *s = REMOTE_PORT_MEMORY_MASTER(dev);
+    RemotePortDevice *rpd = REMOTE_PORT_DEVICE(dev);
+    int i;
+
+    /* Sanity check max access size.  */
+    if (s->max_access_size > RP_MAX_ACCESS_SIZE) {
+        error_setg(errp, "%s: max-access-size %d too large! MAX is %d",
+                   TYPE_REMOTE_PORT_MEMORY_MASTER, s->max_access_size,
+                   RP_MAX_ACCESS_SIZE);
+        return;
+    }
+
+    if (s->max_access_size < 4) {
+        error_setg(errp, "%s: max-access-size %d too small! MIN is 4",
+                   TYPE_REMOTE_PORT_MEMORY_MASTER, s->max_access_size);
+        return;
+    }
+
+    if (!s->rp) {
+        error_setg(errp, "'rp-adaptor0' property not set");
+        return;
+    }
+
+    if (!rp_register_dev(s->rp, rpd, s->rp_dev, errp)) {
+        return;
+    }
+
+    s->peer = rp_get_peer(s->rp);
+
+    /* Create a single static region if configuration says so.  */
+    if (s->map_num) {
+        /* Initialize rp_ops from template.  */
+        s->rp_ops = g_malloc(sizeof *s->rp_ops);
+        memcpy(s->rp_ops, &rp_ops_template, sizeof *s->rp_ops);
+        s->rp_ops->valid.max_access_size = s->max_access_size;
+        s->rp_ops->impl.max_access_size = s->max_access_size;
+
+        s->mmaps = g_new0(typeof(*s->mmaps), s->map_num);
+        for (i = 0; i < s->map_num; ++i) {
+            char *name = g_strdup_printf("rp-%d", i);
+
+            s->mmaps[i].offset = s->map_offset;
+            memory_region_init_io(&s->mmaps[i].iomem, OBJECT(dev), s->rp_ops,
+                                  &s->mmaps[i], name, s->map_size);
+            sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->mmaps[i].iomem);
+            s->mmaps[i].parent = s;
+            g_free(name);
+        }
+    }
+}
+
+static void rp_prop_allow_set_link(const Object *obj, const char *name,
+                                   Object *val, Error **errp)
+{
+}
+
+static void rp_memory_master_init(Object *obj)
+{
+    RemotePortMemoryMaster *rpms = REMOTE_PORT_MEMORY_MASTER(obj);
+    object_property_add_link(obj, "rp-adaptor0", "remote-port",
+                             (Object **)&rpms->rp,
+                             rp_prop_allow_set_link,
+                             OBJ_PROP_LINK_STRONG);
+}
+
+static Property rp_properties[] = {
+    DEFINE_PROP_UINT32("map-num", RemotePortMemoryMaster, map_num, 0),
+    DEFINE_PROP_UINT64("map-offset", RemotePortMemoryMaster, map_offset, 0),
+    DEFINE_PROP_UINT64("map-size", RemotePortMemoryMaster, map_size, 0),
+    DEFINE_PROP_UINT32("rp-chan0", RemotePortMemoryMaster, rp_dev, 0),
+    DEFINE_PROP_BOOL("relative", RemotePortMemoryMaster, relative, false),
+    DEFINE_PROP_UINT32("max-access-size", RemotePortMemoryMaster,
+                       max_access_size, RP_MAX_ACCESS_SIZE),
+};
+
+static void rp_memory_master_class_init(ObjectClass *oc, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(oc);
+    device_class_set_props_n(dc, rp_properties, ARRAY_SIZE(rp_properties));
+    dc->realize = rp_memory_master_realize;
+}
+
+static const TypeInfo rp_info = {
+    .name          = TYPE_REMOTE_PORT_MEMORY_MASTER,
+    .parent        = TYPE_DYNAMIC_SYS_BUS_DEVICE,
+    .instance_size = sizeof(RemotePortMemoryMaster),
+    .instance_init = rp_memory_master_init,
+    .class_init    = rp_memory_master_class_init,
+    .interfaces    = (InterfaceInfo[]) {
+        { TYPE_REMOTE_PORT_DEVICE },
+        { },
+    },
+};
+
+static void rp_register_types(void)
+{
+    type_register_static(&rp_info);
+}
+
+type_init(rp_register_types)
diff --git a/hw/core/remote-port.c b/hw/core/remote-port.c
index bc75cec540..c4e0e7f0a1 100644
--- a/hw/core/remote-port.c
+++ b/hw/core/remote-port.c
@@ -81,6 +81,29 @@ void rp_restart_sync_timer(RemotePort *s)
     ptimer_transaction_commit(s->sync.ptimer);
 }
 
+bool rp_register_dev(RemotePort *s, RemotePortDevice *dev, uint32_t chan,
+                     Error **errp)
+{
+    if (chan >= REMOTE_PORT_MAX_DEVS) {
+        error_setg(errp, "channel number %" PRIu32 " is out of range",
+                   chan);
+        return false;
+    }
+
+    /* Skip if device registered via 'remote-port-dev%d' property */
+    if (s->devs[chan] == dev) {
+        return true;
+    }
+
+    if (s->devs[chan]) {
+        error_setg(errp, "channel %" PRIu32 " is already in use", chan);
+        return false;
+    }
+
+    s->devs[chan] = dev;
+    return true;
+}
+
 static void rp_fatal_error(RemotePort *s, const char *reason)
 {
     int64_t clk = rp_normalized_vmclk(s);
@@ -723,6 +746,11 @@ static void rp_init(Object *obj)
     }
 }
 
+struct rp_peer_state *rp_get_peer(RemotePort *s)
+{
+    return &s->peer;
+}
+
 static void rp_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
diff --git a/include/hw/core/remote-port-memory-master.h b/include/hw/core/remote-port-memory-master.h
new file mode 100644
index 0000000000..8ada43c14e
--- /dev/null
+++ b/include/hw/core/remote-port-memory-master.h
@@ -0,0 +1,73 @@
+/*
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * QEMU remote port memory master. Read and write transactions
+ * recieved from QEMU are transmitted over remote-port.
+ *
+ * Copyright (c) 2020 Xilinx Inc
+ * Written by Edgar E. Iglesias <edgar.iglesias@xilinx.com>
+ *
+ * This code is licensed under the GNU GPL.
+ */
+#ifndef REMOTE_PORT_MEMORY_MASTER_H
+#define REMOTE_PORT_MEMORY_MASTER_H
+
+#include "hw/core/remote-port.h"
+
+#define TYPE_REMOTE_PORT_MEMORY_MASTER "remote-port-memory-master"
+#define REMOTE_PORT_MEMORY_MASTER(obj) \
+        OBJECT_CHECK(RemotePortMemoryMaster, (obj), \
+                     TYPE_REMOTE_PORT_MEMORY_MASTER)
+
+typedef struct RemotePortMemoryMaster RemotePortMemoryMaster;
+
+typedef struct RemotePortMap {
+    void *parent;
+    MemoryRegion iomem;
+    uint32_t rp_dev;
+    uint64_t offset;
+} RemotePortMap;
+
+struct RemotePortMemoryMaster {
+    /* private */
+    SysBusDevice parent;
+
+    MemoryRegionOps *rp_ops;
+    RemotePortMap *mmaps;
+
+    /* public */
+    uint32_t map_num;
+    uint64_t map_offset;
+    uint64_t map_size;
+    uint32_t rp_dev;
+    bool relative;
+    uint32_t max_access_size;
+    struct RemotePort *rp;
+    struct rp_peer_state *peer;
+};
+
+typedef struct RPMemoryTransaction {
+    union {
+        uint64_t u64;
+        uint32_t u32;
+        uint16_t u16;
+        uint8_t  u8;
+    } data;
+    bool rw;
+    hwaddr addr;
+    unsigned int size;
+    MemTxAttrs attr;
+    void *opaque;
+} RPMemoryTransaction;
+
+MemTxResult rp_mm_access(RemotePort *rp, uint32_t rp_dev,
+                         struct rp_peer_state *peer,
+                         RPMemoryTransaction *tr,
+                         bool relative, uint64_t offset);
+
+MemTxResult rp_mm_access_with_def_attr(RemotePort *rp, uint32_t rp_dev,
+                                       struct rp_peer_state *peer,
+                                       RPMemoryTransaction *tr,
+                                       bool relative, uint64_t offset,
+                                       uint32_t def_attr);
+#endif
diff --git a/include/hw/core/remote-port.h b/include/hw/core/remote-port.h
index e16661af03..29c5c412ac 100644
--- a/include/hw/core/remote-port.h
+++ b/include/hw/core/remote-port.h
@@ -129,6 +129,8 @@ struct RemotePort {
     RemotePortDevice *devs[REMOTE_PORT_MAX_DEVS];
 };
 
+bool rp_register_dev(RemotePort *s, RemotePortDevice *dev, uint32_t chan,
+                     Error **errp);
 
 void rp_rsp_mutex_lock(RemotePort *s);
 void rp_rsp_mutex_unlock(RemotePort *s);
@@ -146,4 +148,6 @@ void rp_process(RemotePort *s);
 
 ssize_t rp_write(RemotePort *s, const void *buf, size_t count);
 
+struct rp_peer_state *rp_get_peer(RemotePort *s);
+
 #endif
-- 
2.43.0


