Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFD7606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=YGDgf7Na
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifTq-0000YY-Tw; Tue, 29 Dec 2026 17:15:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifTb-0000KX-UN
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:15:27 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifTT-00018O-GR
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:15:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798582517; bh=dTkv4yp3Hh/ccME6wwODRD8V4VoBpTPnwiNBCbhAhVY=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=YGDgf7Na+MpagCCswd/rRjzRcS+JXcr8QVcGeyK/QHbV3LANsQejBk95uZQe9e9Xt
 50CNj2od7diYyTnu5C1NrIxxcsyaOHFDyW4lFrX9ctlISG6Qk99KsnI/A5YTMrhMiv
 XFv3odoed3xdfi61CnsVCjuLvoVRTfAvdRY6r+eg=
Received: by be1-2.in.mailobj.net [192.168.91.12] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:15:17 +0100 (CET)
X-EA-Auth: xmmDIPow4YYRv0XfP7g2Z05muhUwTESLP+mbQZ319V/p5lsjkHv1p2Pm81kdB23ZORVyE2QsD6HR2SSidg4qrvt0zJFIZQ47
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 131/159] hw/dma/xlnx_dpdma: use own AddressSpace for DMA
Date: Tue, 29 Dec 2026 23:14:55 +0100
Message-ID: <20261229221505.12870-2-philmd@mailo.com>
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
Message-ID: <20261216231232.85017-5-pierrick.bouvier@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/dma/xlnx_dpdma.h |  1 +
 hw/dma/xlnx_dpdma.c         | 29 +++++++++++++++++++++++------
 2 files changed, 24 insertions(+), 6 deletions(-)

diff --git a/include/hw/dma/xlnx_dpdma.h b/include/hw/dma/xlnx_dpdma.h
index 0fc24e23ad3a..0d506db7be2f 100644
--- a/include/hw/dma/xlnx_dpdma.h
+++ b/include/hw/dma/xlnx_dpdma.h
@@ -36,6 +36,7 @@ struct XlnxDPDMAState {
     SysBusDevice parent_obj;
     /*< public >*/
     MemoryRegion iomem;
+    AddressSpace dma_axi_as;
     uint32_t registers[XLNX_DPDMA_REG_ARRAY_SIZE];
     uint8_t *data[6];
     uint64_t datalen[6];
diff --git a/hw/dma/xlnx_dpdma.c b/hw/dma/xlnx_dpdma.c
index 9d8e7593698f..943f905f47ec 100644
--- a/hw/dma/xlnx_dpdma.c
+++ b/hw/dma/xlnx_dpdma.c
@@ -576,6 +576,20 @@ static void xlnx_dpdma_init(Object *obj)
     sysbus_init_irq(sbd, &s->irq);
 }
 
+static void xlnx_dpdma_realize(DeviceState *dev, Error **errp)
+{
+    XlnxDPDMAState *s = XLNX_DPDMA(dev);
+
+    address_space_init(&s->dma_axi_as, get_system_memory(), "xlnx-dpdma-axi");
+}
+
+static void xlnx_dpdma_unrealize(DeviceState *dev)
+{
+    XlnxDPDMAState *s = XLNX_DPDMA(dev);
+
+    address_space_destroy(&s->dma_axi_as);
+}
+
 static void xlnx_dpdma_reset(DeviceState *dev)
 {
     XlnxDPDMAState *s = XLNX_DPDMA(dev);
@@ -598,6 +612,8 @@ static void xlnx_dpdma_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
 
+    dc->realize = xlnx_dpdma_realize;
+    dc->unrealize = xlnx_dpdma_unrealize;
     dc->vmsd = &vmstate_xlnx_dpdma;
     device_class_set_legacy_reset(dc, xlnx_dpdma_reset);
 }
@@ -619,7 +635,7 @@ static MemTxResult xlnx_dpdma_read_descriptor(XlnxDPDMAState *s,
                                               uint64_t desc_addr,
                                               DPDMADescriptor *desc)
 {
-    MemTxResult res = dma_memory_read(&address_space_memory, desc_addr,
+    MemTxResult res = dma_memory_read(&s->dma_axi_as, desc_addr,
                                       desc, sizeof(DPDMADescriptor),
                                       MEMTXATTRS_UNSPECIFIED);
     if (res) {
@@ -647,7 +663,8 @@ static MemTxResult xlnx_dpdma_read_descriptor(XlnxDPDMAState *s,
     return res;
 }
 
-static MemTxResult xlnx_dpdma_write_descriptor(uint64_t desc_addr,
+static MemTxResult xlnx_dpdma_write_descriptor(XlnxDPDMAState *s,
+                                               uint64_t desc_addr,
                                                DPDMADescriptor *desc)
 {
     DPDMADescriptor tmp_desc = *desc;
@@ -670,7 +687,7 @@ static MemTxResult xlnx_dpdma_write_descriptor(uint64_t desc_addr,
     tmp_desc.source_address5 = cpu_to_le32(tmp_desc.source_address5);
     tmp_desc.crc = cpu_to_le32(tmp_desc.crc);
 
-    return dma_memory_write(&address_space_memory, desc_addr, &tmp_desc,
+    return dma_memory_write(&s->dma_axi_as, desc_addr, &tmp_desc,
                             sizeof(DPDMADescriptor), MEMTXATTRS_UNSPECIFIED);
 }
 
@@ -772,7 +789,7 @@ size_t xlnx_dpdma_start_operation(XlnxDPDMAState *s, uint8_t channel,
             if (xlnx_dpdma_desc_is_contiguous(&desc)) {
                 source_addr[0] = xlnx_dpdma_desc_get_source_address(&desc, 0);
                 while (transfer_len != 0) {
-                    if (dma_memory_read(&address_space_memory,
+                    if (dma_memory_read(&s->dma_axi_as,
                                         source_addr[0],
                                         &s->data[channel][ptr],
                                         line_size,
@@ -801,7 +818,7 @@ size_t xlnx_dpdma_start_operation(XlnxDPDMAState *s, uint8_t channel,
                     size_t fragment_len = DPDMA_FRAG_MAX_SZ
                                     - (source_addr[frag] % DPDMA_FRAG_MAX_SZ);
 
-                    if (dma_memory_read(&address_space_memory,
+                    if (dma_memory_read(&s->dma_axi_as,
                                         source_addr[frag],
                                         &(s->data[channel][ptr]),
                                         fragment_len,
@@ -823,7 +840,7 @@ size_t xlnx_dpdma_start_operation(XlnxDPDMAState *s, uint8_t channel,
             /* The descriptor need to be updated when it's completed. */
             DPRINTF("update the descriptor with the done flag set.\n");
             xlnx_dpdma_desc_set_done(&desc);
-            if (xlnx_dpdma_write_descriptor(desc_addr, &desc)) {
+            if (xlnx_dpdma_write_descriptor(s, desc_addr, &desc)) {
                 DPRINTF("Can't write the descriptor.\n");
                 /* TODO: check hardware behaviour for memory write failure */
             }
-- 
2.55.0




