Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB981606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=kW8vw3yI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYwF-00081D-6T; Tue, 29 Dec 2026 10:16:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYw7-0007oy-6F
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:16:29 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYw5-0000DK-Hn
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:16:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798557383; bh=bfLiHqMimTDzTfjfm4RaTfecWM1O4QFptj4HOvFHbrY=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=kW8vw3yIbHjWKHe/DW9GS0w8N6vjQgC5R/pCZnWLzbAiL6exzqMX+YWGQY8cc4wZo
 j8uTOom5o0zGQ6rI8KSpS3fIl0hHCMVbQj+DzJIAylkc1J3JpPnVlvnotoYtpsTAX9
 O7m9s12QiyjpdfIQL69PA1h2MTFMbz1szK6Pre78=
Received: by be1-8.in.mailobj.net [192.168.91.18] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:16:23 +0100 (CET)
X-EA-Auth: mbAes3z5NW4xOCYcj5i8dI3qiiVaEZCNHJvAPpw8rL/CbFLrJSYhqlYS5L2DUnuF9IiAPRj16DEwTcdNex35O6igNptpyXlg
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 111/159] hw/watchdog/cmsdk-apb-watchdog: Convert to Resettable
 interface
Date: Tue, 29 Dec 2026 15:54:42 +0100
Message-ID: <20261229145532.53540-112-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261229145532.53540-1-philmd@mailo.com>
References: <20261229145532.53540-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.15; envelope-from=philmd@mailo.com;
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
cmsdk_apb_watchdog_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <20261130-watchdog-resettable-v1-1-e6616b35ad64@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/watchdog/cmsdk-apb-watchdog.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/watchdog/cmsdk-apb-watchdog.c b/hw/watchdog/cmsdk-apb-watchdog.c
index c474166cfcc6..f7195043b95c 100644
--- a/hw/watchdog/cmsdk-apb-watchdog.c
+++ b/hw/watchdog/cmsdk-apb-watchdog.c
@@ -306,9 +306,9 @@ static void cmsdk_apb_watchdog_tick(void *opaque)
     cmsdk_apb_watchdog_update(s);
 }
 
-static void cmsdk_apb_watchdog_reset(DeviceState *dev)
+static void cmsdk_apb_watchdog_reset_hold(Object *obj, ResetType type)
 {
-    CMSDKAPBWatchdog *s = CMSDK_APB_WATCHDOG(dev);
+    CMSDKAPBWatchdog *s = CMSDK_APB_WATCHDOG(obj);
 
     trace_cmsdk_apb_watchdog_reset();
     s->control = 0;
@@ -397,10 +397,11 @@ static const VMStateDescription cmsdk_apb_watchdog_vmstate = {
 static void cmsdk_apb_watchdog_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = cmsdk_apb_watchdog_realize;
     dc->vmsd = &cmsdk_apb_watchdog_vmstate;
-    device_class_set_legacy_reset(dc, cmsdk_apb_watchdog_reset);
+    rc->phases.hold = cmsdk_apb_watchdog_reset_hold;
 }
 
 static const TypeInfo cmsdk_apb_watchdog_info = {
-- 
2.55.0




