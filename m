Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E30606A335
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=BCyaqjHE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYwj-0000us-D6; Tue, 29 Dec 2026 10:17:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYwS-0000cv-6I
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:16:51 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYwQ-00031L-F9
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:16:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798557405; bh=30cknt21OXx785PW5OpkaEyS+lRcqG5T7wlApgoQ1ZU=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=BCyaqjHEbChOMg2ZCnTikx5UyYAg3ErJVolbdw/2SXlC+Rqk/+suTwn5FenlQlzUY
 E5U4O0PbbAs7uMHsyQwUiCTqZlm3jVgI9z2sv0fmxTEUXvumqZY0uiELIa5suS04Ks
 u76AIWrh/GY5Psobw4mp00TfpAvy7z3S9C1eSTgc=
Received: by be1-7.in.mailobj.net [192.168.91.17] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:16:45 +0100 (CET)
X-EA-Auth: w+dKNJFPUEmRDI30BQAj8HIbPpFHvCIlf13tCasvM2jVKhmhfsondJ6L/XfaGXCLPdNMQFWXpRuI+ZUY4fW63sne+rWBg6YI
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 113/159] hw/watchdog/sbsa_gwdt: Convert to Resettable interface
Date: Tue, 29 Dec 2026 15:54:44 +0100
Message-ID: <20261229145532.53540-114-philmd@mailo.com>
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
wdt_sbsa_gwdt_reset_hold().

Extract the internal reset logic into sbsa_gwdt_do_reset() so that
sbsa_gwdt_timer_sysinterrupt() can reset the device without invoking the
Resettable phase handler directly.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <20261130-watchdog-resettable-v1-3-e6616b35ad64@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/watchdog/sbsa_gwdt.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/hw/watchdog/sbsa_gwdt.c b/hw/watchdog/sbsa_gwdt.c
index 671eb26365f1..4ccedeb73abe 100644
--- a/hw/watchdog/sbsa_gwdt.c
+++ b/hw/watchdog/sbsa_gwdt.c
@@ -214,10 +214,8 @@ static void sbsa_gwdt_write(void *opaque, hwaddr offset, uint64_t data,
     }
 }
 
-static void wdt_sbsa_gwdt_reset(DeviceState *dev)
+static void sbsa_gwdt_do_reset(SBSA_GWDTState *s)
 {
-    SBSA_GWDTState *s = SBSA_GWDT(dev);
-
     trace_sbsa_gwdt_reset();
     timer_del(s->timer);
 
@@ -229,6 +227,11 @@ static void wdt_sbsa_gwdt_reset(DeviceState *dev)
     s->id = SBSA_GWDT_ID;
 }
 
+static void wdt_sbsa_gwdt_reset_hold(Object *obj, ResetType type)
+{
+    sbsa_gwdt_do_reset(SBSA_GWDT(obj));
+}
+
 static void sbsa_gwdt_timer_sysinterrupt(void *opaque)
 {
     SBSA_GWDTState *s = SBSA_GWDT(opaque);
@@ -254,7 +257,7 @@ static void sbsa_gwdt_timer_sysinterrupt(void *opaque)
         case WATCHDOG_ACTION_PAUSE:
             break;
         default:
-            wdt_sbsa_gwdt_reset(DEVICE(s));
+            sbsa_gwdt_do_reset(s);
         }
         watchdog_perform_action();
     }
@@ -323,9 +326,10 @@ static const Property wdt_sbsa_gwdt_props[] = {
 static void wdt_sbsa_gwdt_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = wdt_sbsa_gwdt_realize;
-    device_class_set_legacy_reset(dc, wdt_sbsa_gwdt_reset);
+    rc->phases.hold = wdt_sbsa_gwdt_reset_hold;
     dc->hotpluggable = false;
     /* requires machine-specific wiring (MMIO/IRQ/FDT) at plug time */
     dc->user_creatable = true;
-- 
2.55.0




