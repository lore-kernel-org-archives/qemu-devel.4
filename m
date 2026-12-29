Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D8AD606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=kTOMU7v1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYhx-0005Xs-MA; Tue, 29 Dec 2026 10:01:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYhh-00050b-GN
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:01:33 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYhf-0002Hm-L1
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:01:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798556490; bh=KXhK7B00ocDWgk6gY+dlxYz6EFYPoLHzZdj0W/LjiyI=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=kTOMU7v1FNurRSSV9EV/B8zlixCxyhtAjBiMKXLmEvebYAQM2x5JUQi2AEYHISpRm
 FoYnpuXBilUyAlsoMby2irxJ/ij5VPvxS5pSB5ahnYiw7lka6WWSzlLTITkwy4+fc5
 TmQNOUUknc5Ev2ujlV+Jlm/rrj2anFH8QO7tPdd4=
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:01:29 +0100 (CET)
X-EA-Auth: b6F+JXbKurPiwDQC005f3kXXpXXrsZFR+G+xg2LT0qpyTSNiwsDIHpf5asr+knowRj3uqa9vEhUQVQy3nYXYxZrWMusirjex
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 032/159] hw/i2c/omap_i2c: Convert to Resettable interface
Date: Tue, 29 Dec 2026 15:53:23 +0100
Message-ID: <20261229145532.53540-33-philmd@mailo.com>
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
omap_i2c_reset_hold().

Move the reset logic into omap_i2c_do_reset() so MMIO soft-reset writes
do not call the Resettable phase handler directly.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <20261130-i2c-resettable-v1-6-20fd09c9c35f@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/i2c/omap_i2c.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/hw/i2c/omap_i2c.c b/hw/i2c/omap_i2c.c
index 22bbefadb496..71d2a237e9c5 100644
--- a/hw/i2c/omap_i2c.c
+++ b/hw/i2c/omap_i2c.c
@@ -135,10 +135,8 @@ static void omap_i2c_fifo_run(OMAPI2CState *s)
         s->control &= ~(1 << 1);                /* STP */
 }
 
-static void omap_i2c_reset(DeviceState *dev)
+static void omap_i2c_do_reset(OMAPI2CState *s)
 {
-    OMAPI2CState *s = OMAP_I2C(dev);
-
     s->mask = 0;
     s->stat = 0;
     s->dma = 0;
@@ -156,6 +154,11 @@ static void omap_i2c_reset(DeviceState *dev)
     s->test = 0;
 }
 
+static void omap_i2c_reset_hold(Object *obj, ResetType type)
+{
+    omap_i2c_do_reset(OMAP_I2C(obj));
+}
+
 static uint32_t omap_i2c_read(void *opaque, hwaddr addr)
 {
     OMAPI2CState *s = opaque;
@@ -328,7 +331,7 @@ static void omap_i2c_write(void *opaque, hwaddr addr,
         }
 
         if (value & 2) {
-            omap_i2c_reset(DEVICE(s));
+            omap_i2c_do_reset(s);
         }
         break;
 
@@ -336,7 +339,7 @@ static void omap_i2c_write(void *opaque, hwaddr addr,
         s->control = value & 0xcf87;
         if (~value & (1 << 15)) {               /* I2C_EN */
             if (s->revision < OMAP2_INTR_REV) {
-                omap_i2c_reset(DEVICE(s));
+                omap_i2c_do_reset(s);
             }
             break;
         }
@@ -521,9 +524,10 @@ static const Property omap_i2c_properties[] = {
 static void omap_i2c_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, omap_i2c_properties);
-    device_class_set_legacy_reset(dc, omap_i2c_reset);
+    rc->phases.hold = omap_i2c_reset_hold;
     /* Reason: pointer properties "iclk", "fclk" */
     dc->user_creatable = false;
     dc->realize = omap_i2c_realize;
-- 
2.55.0




