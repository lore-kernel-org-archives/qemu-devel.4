Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA67606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=HtyTktqA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYi5-0005yH-0J; Tue, 29 Dec 2026 10:01:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYhu-0005ZR-2c
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:01:47 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYhs-000372-0N
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:01:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798556501; bh=IZyQ7acm8gKqeB6z1qD/CyOpyNSWAMezdXEw1POkAGs=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=HtyTktqAwhxgo55zrNBvB8uKY4A5y64XnSbAccn+/oPArp+krYbx4fbh1FCL1M+mQ
 NbIQn+eudIKEbClt0vzvVFfW1MncS8xXYZbeHMblOFoCuhzWxD0X7hvtQGEBFHPR11
 yLvAN7868GlSm3sIKEGMnvwrzyV0E48dN6DcoIgA=
Received: by be1-3.in.mailobj.net [192.168.91.13] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:01:40 +0100 (CET)
X-EA-Auth: BEuPcZCC6iaXYIHYpdn/nlmVwLqPr1YOElwS0b4Y62PdkeSbxOZ/7DufRAeyPx9dXikZvAtm4pQSmJuwg9pA4NutorrDrkdA
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 033/159] hw/i2c/ppc4xx_i2c: Convert to Resettable interface
Date: Tue, 29 Dec 2026 15:53:24 +0100
Message-ID: <20261229145532.53540-34-philmd@mailo.com>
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

From: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
ppc4xx_i2c_reset_hold().

Move the reset logic into ppc4xx_i2c_do_reset() so the soft-reset bit
handler does not invoke the Resettable phase handler directly.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <20261130-i2c-resettable-v1-7-20fd09c9c35f@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/i2c/ppc4xx_i2c.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/hw/i2c/ppc4xx_i2c.c b/hw/i2c/ppc4xx_i2c.c
index d38efd72883d..02c7e50b9bf0 100644
--- a/hw/i2c/ppc4xx_i2c.c
+++ b/hw/i2c/ppc4xx_i2c.c
@@ -86,10 +86,8 @@ enum {
 #define IIC_DIRECTCNTL_MSDA (1 << 1)
 #define IIC_DIRECTCNTL_MSCL (1 << 0)
 
-static void ppc4xx_i2c_reset(DeviceState *s)
+static void ppc4xx_i2c_do_reset(PPC4xxI2CState *i2c)
 {
-    PPC4xxI2CState *i2c = PPC4xx_I2C(s);
-
     i2c->mdidx = -1;
     memset(i2c->mdata, 0, ARRAY_SIZE(i2c->mdata));
     /* [hl][ms]addr are not affected by reset */
@@ -104,6 +102,11 @@ static void ppc4xx_i2c_reset(DeviceState *s)
     i2c->directcntl = 0xf; /* all non-reserved bits set */
 }
 
+static void ppc4xx_i2c_reset_hold(Object *obj, ResetType type)
+{
+    ppc4xx_i2c_do_reset(PPC4xx_I2C(obj));
+}
+
 static uint64_t ppc4xx_i2c_readb(void *opaque, hwaddr addr, unsigned int size)
 {
     PPC4xxI2CState *i2c = PPC4xx_I2C(opaque);
@@ -308,7 +311,7 @@ static void ppc4xx_i2c_writeb(void *opaque, hwaddr addr, uint64_t value,
         i2c->xtcntlss &= ~(value & 0xf0);
         if (value & IIC_XTCNTLSS_SRST) {
             /* Is it actually a full reset? U-Boot sets some regs before */
-            ppc4xx_i2c_reset(DEVICE(i2c));
+            ppc4xx_i2c_do_reset(i2c);
             break;
         }
         break;
@@ -356,9 +359,9 @@ static void ppc4xx_i2c_init(Object *o)
 
 static void ppc4xx_i2c_class_init(ObjectClass *klass, const void *data)
 {
-    DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, ppc4xx_i2c_reset);
+    rc->phases.hold = ppc4xx_i2c_reset_hold;
 }
 
 static const TypeInfo ppc4xx_i2c_type_info = {
-- 
2.55.0




