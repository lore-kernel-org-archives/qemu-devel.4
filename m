Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D453606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=XO1uRHiX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifrI-0004ID-DU; Tue, 29 Dec 2026 17:39:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifrG-0004HH-SK
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:39:54 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifrD-0003bZ-1i
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:39:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798583986; bh=t4plkxg8o6YfIo03U/QPzk0jS/v+t03/vO72YI7asGs=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=XO1uRHiXjc27OdslPgEhTAfpJMcGhtPbZ9f4eTrz8SKuhtgJnZwrVHV6nCxPPE6OR
 WjNvqwqHdmiugR7qn64dYwCv8Gk2QOTRAW/r1pQGz5mT+NtDTbiZM03GlGCuhxB0rA
 cTY6cGjXvG9r6zOziNKMG0i9AQEVQZZI4HHNk5FM=
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:39:46 +0100 (CET)
X-EA-Auth: l5ITqIW59z+Yh6ysHzD3ikLWQ78iVzgFcoC3rV8+Zkt+vBtO4QHK2GUBR7zPz1PrihcbmyvzpO0b5s5V0paYtZ8sojGXSBO2
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 140/159] hw/dma/sifive_pdma: use own AddressSpace for DMA
Date: Tue, 29 Dec 2026 23:39:33 +0100
Message-ID: <20261229223945.22596-1-philmd@mailo.com>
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

From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

Replace global address_space_memory with a private address space,
created from system memory.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Message-ID: <20261216231232.85017-11-pierrick.bouvier@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/dma/sifive_pdma.h |  1 +
 hw/dma/sifive_pdma.c         | 25 ++++++++++++++++++++-----
 2 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/include/hw/dma/sifive_pdma.h b/include/hw/dma/sifive_pdma.h
index 34494ec6014d..763f6bfcbccc 100644
--- a/include/hw/dma/sifive_pdma.h
+++ b/include/hw/dma/sifive_pdma.h
@@ -46,6 +46,7 @@ struct sifive_pdma_chan {
 typedef struct SiFivePDMAState {
     SysBusDevice parent;
     MemoryRegion iomem;
+    AddressSpace dma_as;
     qemu_irq irq[SIFIVE_PDMA_IRQS];
 
     struct sifive_pdma_chan chan[SIFIVE_PDMA_CHANS];
diff --git a/hw/dma/sifive_pdma.c b/hw/dma/sifive_pdma.c
index c4d2c77beac8..41476e44d245 100644
--- a/hw/dma/sifive_pdma.c
+++ b/hw/dma/sifive_pdma.c
@@ -30,7 +30,7 @@
 #include "exec/cpu-common.h"
 #include "migration/vmstate.h"
 #include "system/dma.h"
-#include "system/physmem.h"
+#include "system/address-spaces.h"
 #include "hw/dma/sifive_pdma.h"
 
 #define DMA_CONTROL         0x000
@@ -76,6 +76,7 @@ static void sifive_pdma_run(SiFivePDMAState *s, int ch)
     uint64_t dst = s->chan[ch].next_dst;
     uint64_t src = s->chan[ch].next_src;
     uint32_t config = s->chan[ch].next_config;
+    const MemTxAttrs attrs = MEMTXATTRS_UNSPECIFIED;
     int wsize, rsize, size, remainder;
     uint8_t buf[64];
     int n;
@@ -122,16 +123,20 @@ static void sifive_pdma_run(SiFivePDMAState *s, int ch)
     s->chan[ch].exec_src = src;
 
     for (n = 0; n < bytes / size; n++) {
-        physical_memory_read(s->chan[ch].exec_src, buf, size);
-        physical_memory_write(s->chan[ch].exec_dst, buf, size);
+        address_space_read(&s->dma_as, s->chan[ch].exec_src, attrs,
+                           buf, size);
+        address_space_write(&s->dma_as, s->chan[ch].exec_dst, attrs,
+                            buf, size);
         s->chan[ch].exec_src += size;
         s->chan[ch].exec_dst += size;
         s->chan[ch].exec_bytes -= size;
     }
 
     if (remainder) {
-        physical_memory_read(s->chan[ch].exec_src, buf, remainder);
-        physical_memory_write(s->chan[ch].exec_dst, buf, remainder);
+        address_space_read(&s->dma_as, s->chan[ch].exec_src, attrs,
+                           buf, remainder);
+        address_space_write(&s->dma_as, s->chan[ch].exec_dst, attrs,
+                            buf, remainder);
         s->chan[ch].exec_src += remainder;
         s->chan[ch].exec_dst += remainder;
         s->chan[ch].exec_bytes -= remainder;
@@ -465,6 +470,15 @@ static void sifive_pdma_realize(DeviceState *dev, Error **errp)
     for (i = 0; i < SIFIVE_PDMA_IRQS; i++) {
         sysbus_init_irq(SYS_BUS_DEVICE(dev), &s->irq[i]);
     }
+
+    address_space_init(&s->dma_as, get_system_memory(), "sifive-pdma");
+}
+
+static void sifive_pdma_unrealize(DeviceState *dev)
+{
+    SiFivePDMAState *s = SIFIVE_PDMA(dev);
+
+    address_space_destroy(&s->dma_as);
 }
 
 static void sifive_pdma_class_init(ObjectClass *klass, const void *data)
@@ -473,6 +487,7 @@ static void sifive_pdma_class_init(ObjectClass *klass, const void *data)
 
     dc->desc = "SiFive Platform DMA controller";
     dc->realize = sifive_pdma_realize;
+    dc->unrealize = sifive_pdma_unrealize;
 }
 
 static const TypeInfo sifive_pdma_info = {
-- 
2.55.0




