Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C95606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=BP/yu+Wy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xig7z-0006js-Cd; Tue, 29 Dec 2026 17:57:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xig7x-0006es-2n
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:57:09 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xig7u-000471-VJ
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:57:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798585025; bh=fdyD09hJY3KcN/sw8BzGFH08WsYc2P6plPJGiCRdCaw=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=BP/yu+Wy2fH2KvpUqcqHTe0eRrfSHucq7tZwsRNTv6gXtOwHp0zk42wgsSL9uQ46x
 nHhMNvACrw4HvHtQcr7b/lH1QE37mG4EyBtRuMIwFjdPXRzGu+16kbJCR5LfliYY1r
 JOZHHLzJCJet/QIWO0TZXZZb8hvvtZuAJQSE/CJI=
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:57:05 +0100 (CET)
X-EA-Auth: Ej3weENIvm6veAtI8c3Xboe3H53QJ6xYkWa8ulbswY5ICY9gh4hBSQVOYNx8GjLk/5MJqNWUHSzu2H0eoUsnGmQ9ri3uiWSS
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 156/159] hw/scsi/lsi53c895a: Implement the general-purpose timer
Date: Tue, 29 Dec 2026 23:55:50 +0100
Message-ID: <20261229225555.29645-7-philmd@mailo.com>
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

From: Craig Lalley <mr_lalley@yahoo.com>

Writing a non-zero GEN value to STIME1 raised SIST1.GEN at once
(noted as enough for the FreeBSD driver) and dropped the value.

Arm a one-shot virtual timer instead, using the 80 MHz periods
of the manual (v2.2, pp. 4-86..4-87), and make STIME1 readable.
Migrate both in a subsection, sent while STIME1 is non-zero.

Reported-by: Jens von Bulow <jens@tnt.co.za>
Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Message-ID: <20261216214817.24679-3-deller@kernel.org>
[PMD: Split patch, reworded description]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-ID: <20261221140639.16586-6-philmd@mailo.com>
---
 hw/scsi/lsi53c895a.c | 75 ++++++++++++++++++++++++++++++++++++++++----
 hw/scsi/trace-events |  2 ++
 2 files changed, 71 insertions(+), 6 deletions(-)

diff --git a/hw/scsi/lsi53c895a.c b/hw/scsi/lsi53c895a.c
index 8553886e8ffa..59aed0438932 100644
--- a/hw/scsi/lsi53c895a.c
+++ b/hw/scsi/lsi53c895a.c
@@ -151,6 +151,7 @@ struct LSIState {
     MemoryRegion io_io;
     AddressSpace pci_io_as;
     QEMUTimer *scripts_timer;
+    QEMUTimer *gp_timer;
 
     int carry; /* ??? Should this be in a visible register somewhere?  */
     int status;
@@ -210,6 +211,7 @@ struct LSIState {
     uint8_t stest3;
     uint8_t sidl;
     uint8_t stime0;
+    uint8_t stime1;
     uint8_t respid0;
     uint8_t respid1;
     uint32_t mmrs;
@@ -328,6 +330,7 @@ static void lsi_reset_operating_registers(LSIState *s)
     s->stest3 = 0;
     s->sidl = 0;
     s->stime0 = 0;
+    s->stime1 = 0;
     s->respid0 = 0x80;
     s->respid1 = 0;
     s->mmrs = 0;
@@ -346,6 +349,7 @@ static void lsi_reset_operating_registers(LSIState *s)
     s->csbc = 0;
     s->sbr = 0;
     timer_del(s->scripts_timer);
+    timer_del(s->gp_timer);
 }
 
 static void lsi_soft_reset(LSIState *s)
@@ -1758,6 +1762,9 @@ static uint8_t lsi_reg_readb(LSIState *s, int offset)
     case 0x48: /* STIME0 */
         ret = s->stime0;
         break;
+    case 0x49: /* STIME1 */
+        ret = s->stime1;
+        break;
     case 0x4a: /* RESPID0 */
         ret = s->respid0;
         break;
@@ -1900,6 +1907,27 @@ static void lsi_istat_srst(LSIState *s, uint8_t val, uint8_t prev_istat0)
     lsi_update_irq(s);
 }
 
+/*
+ * General-purpose timer period from STIME1 (0x49): bits 3:0 select
+ * 100 us << (GEN - 1) per the 80 MHz clock table in the LSI53C895A
+ * Technical Manual v2.2 (Chapter 4, STIME0/STIME1, pp. 4-86..4-87),
+ * scaled by 16 when GENSF (bit 5, 0x20) is set.
+ */
+#define LSI_STIME1_GEN_MASK     0x0f
+#define LSI_STIME1_GENSF        0x20
+#define LSI_GP_TIMER_BASE_US    100
+
+static int64_t lsi_gp_timer_period_us(uint8_t stime1)
+{
+    int64_t period = (int64_t)LSI_GP_TIMER_BASE_US
+                     << ((stime1 & LSI_STIME1_GEN_MASK) - 1);
+
+    if (stime1 & LSI_STIME1_GENSF) {
+        period *= 16;
+    }
+    return period;
+}
+
 static void lsi_reg_writeb(LSIState *s, int offset, uint8_t val)
 {
 #define CASE_SET_REG24(name, addr) \
@@ -2087,12 +2115,14 @@ static void lsi_reg_writeb(LSIState *s, int offset, uint8_t val)
         s->stime0 = val;
         break;
     case 0x49: /* STIME1 */
-        if (val & 0xf) {
-            qemu_log_mask(LOG_UNIMP,
-                          "lsi_scsi: General purpose timer not implemented\n");
-            /* ??? Raising the interrupt immediately seems to be sufficient
-               to keep the FreeBSD driver happy.  */
-            lsi_script_scsi_interrupt(s, 0, LSI_SIST1_GEN);
+        s->stime1 = val;
+        timer_del(s->gp_timer);
+        if (val & LSI_STIME1_GEN_MASK) {
+            int64_t period_us = lsi_gp_timer_period_us(val);
+
+            trace_lsi_gp_timer(val, period_us);
+            timer_mod(s->gp_timer,
+                      qemu_clock_get_us(QEMU_CLOCK_VIRTUAL) + period_us);
         }
         break;
     case 0x4a: /* RESPID0 */
@@ -2259,6 +2289,25 @@ static int lsi_post_load(void *opaque, int version_id)
     return 0;
 }
 
+static bool lsi_gp_timer_needed(void *opaque)
+{
+    LSIState *s = opaque;
+
+    return s->stime1 != 0;
+}
+
+static const VMStateDescription vmstate_lsi_gp_timer = {
+    .name = "lsiscsi/gp_timer",
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .needed = lsi_gp_timer_needed,
+    .fields = (const VMStateField[]) {
+        VMSTATE_UINT8(stime1, LSIState),
+        VMSTATE_TIMER_PTR(gp_timer, LSIState),
+        VMSTATE_END_OF_LIST()
+    }
+};
+
 static const VMStateDescription vmstate_lsi_scsi = {
     .name = "lsiscsi",
     .version_id = 1,
@@ -2340,6 +2389,10 @@ static const VMStateDescription vmstate_lsi_scsi = {
 
         VMSTATE_BUFFER_UNSAFE(script_ram, LSIState, 0, 8192),
         VMSTATE_END_OF_LIST()
+    },
+    .subsections = (const VMStateDescription * const []) {
+        &vmstate_lsi_gp_timer,
+        NULL
     }
 };
 
@@ -2363,6 +2416,14 @@ static void scripts_timer_cb(void *opaque)
     lsi_execute_script(s);
 }
 
+static void lsi_gp_timer_cb(void *opaque)
+{
+    LSIState *s = opaque;
+
+    trace_lsi_gp_timer_expired();
+    lsi_script_scsi_interrupt(s, 0, LSI_SIST1_GEN);
+}
+
 static void lsi_scsi_realize(PCIDevice *dev, Error **errp)
 {
     LSIState *s = LSI53C895A(dev);
@@ -2383,6 +2444,7 @@ static void lsi_scsi_realize(PCIDevice *dev, Error **errp)
     memory_region_init_io(&s->io_io, OBJECT(s), &lsi_io_ops, s,
                           "lsi-io", 256);
     s->scripts_timer = timer_new_us(QEMU_CLOCK_VIRTUAL, scripts_timer_cb, s);
+    s->gp_timer = timer_new_us(QEMU_CLOCK_VIRTUAL, lsi_gp_timer_cb, s);
 
     /*
      * Since we use the address-space API to interact with ram_io, disable the
@@ -2408,6 +2470,7 @@ static void lsi_scsi_exit(PCIDevice *dev)
 
     address_space_destroy(&s->pci_io_as);
     timer_free(s->scripts_timer);
+    timer_free(s->gp_timer);
 }
 
 static void lsi_class_init(ObjectClass *klass, const void *data)
diff --git a/hw/scsi/trace-events b/hw/scsi/trace-events
index 47b22b5fb03a..1eb233a8d844 100644
--- a/hw/scsi/trace-events
+++ b/hw/scsi/trace-events
@@ -281,6 +281,8 @@ lsi_wait_reselect(void) "Wait Reselect"
 lsi_execute_script(uint32_t dsp, uint32_t insn, uint32_t addr) "SCRIPTS dsp=0x%"PRIx32" opcode 0x%"PRIx32" arg 0x%"PRIx32
 lsi_execute_script_blockmove_delayed(void) "Delayed select timeout"
 lsi_execute_script_blockmove_badphase(const char *phase, const char *expected) "Wrong phase got %s expected %s"
+lsi_gp_timer(uint8_t stime1, int64_t period_us) "General purpose timer armed: STIME1 0x%02x period %"PRId64" us"
+lsi_gp_timer_expired(void) "General purpose timer expired, raising SIST1.GEN"
 lsi_execute_script_io_alreadyreselected(void) "Already reselected, jumping to alternative address"
 lsi_execute_script_io_selected(uint8_t id, const char *atn) "Selected target %d%s"
 lsi_execute_script_io_disconnect(void) "Wait Disconnect"
-- 
2.55.0




