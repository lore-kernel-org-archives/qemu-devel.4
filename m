Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294FE606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=HsDQ2HU6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYnz-0007Eo-F7; Tue, 29 Dec 2026 10:08:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYm0-0005rj-5q
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:06:03 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYly-0006ti-60
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:05:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798556756; bh=NYweAwzFl/iXh5vP95Pg/GJQhdk0Dz6w13li6oujTQ8=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=HsDQ2HU6RJ0M7UjrIIVY5u7qAOgavlXNfDGRyTy2jaE0XrTkCwjn9rNX7qUHcLdjH
 Rzk1WRgiIWZESj0hrR7zMg5PqJHVjyD0TcB3r6J2IyPa9d5dxFtEj9704cqxIK5P/2
 TYSmCtCwIAFFklVWs2KyvFtGOsjcnb1PC4ShNEQI=
Received: by be1-7.in.mailobj.net [192.168.91.17] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:05:56 +0100 (CET)
X-EA-Auth: Z71v2LTUb+UpxUs7oVbRfTS+ithgEHRCxlFMlfg4ZF3H7iBGLl0ru9zvL/N4xBWLvncy5HiRmHJTZqM6gWXlRQuByX+nzZXd
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 055/159] hw/misc/allwinner-r40-ccu: Convert to Resettable
 interface
Date: Tue, 29 Dec 2026 15:53:46 +0100
Message-ID: <20261229145532.53540-56-philmd@mailo.com>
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

Convert hw/misc/allwinner-r40-ccu.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Niek Linnenbank <nieklinnenbank@gmail.com>
Message-ID: <20261204-misc-resettable-allwinner-v1-5-1810f5380311@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/misc/allwinner-r40-ccu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/allwinner-r40-ccu.c b/hw/misc/allwinner-r40-ccu.c
index 00840e985072..3eb89f8223d6 100644
--- a/hw/misc/allwinner-r40-ccu.c
+++ b/hw/misc/allwinner-r40-ccu.c
@@ -137,9 +137,9 @@ static const MemoryRegionOps allwinner_r40_ccu_ops = {
     .impl.min_access_size = 4,
 };
 
-static void allwinner_r40_ccu_reset(DeviceState *dev)
+static void allwinner_r40_ccu_hold_reset(Object *obj, ResetType type)
 {
-    AwR40ClockCtlState *s = AW_R40_CCU(dev);
+    AwR40ClockCtlState *s = AW_R40_CCU(obj);
 
     memset(s->regs, 0, sizeof(s->regs));
 
@@ -188,8 +188,9 @@ static const VMStateDescription allwinner_r40_ccu_vmstate = {
 static void allwinner_r40_ccu_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_r40_ccu_reset);
+    rc->phases.hold = allwinner_r40_ccu_hold_reset;
     dc->vmsd = &allwinner_r40_ccu_vmstate;
 }
 
-- 
2.55.0




