Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B284606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=Jnx3Vm9i
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xig7L-0005wU-Mw; Tue, 29 Dec 2026 17:56:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xig72-0005se-KW
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:56:17 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xig71-0004ZG-3e
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:56:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798584968; bh=53+fW9gmkD2twBNBPPDj0cJ1bWAiZ1SypzTYU+CmPt4=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=Jnx3Vm9iprmrXPRQfnxbLq8CQ0k+OAu7PXA1pHorc9VVEiCrAWvNN6LKUKxGonjex
 GP1LP53zqiNcG0UWBIqpKgz0PYnx4LSDV9DIyreQU9gPPRK6t3RkF8mogJr375DQue
 S7iQNGgHpXKCWRJRrdEg2Fb4AT0orJ7tbkKrSods=
Received: by be1-2.in.mailobj.net [192.168.91.12] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:56:08 +0100 (CET)
X-EA-Auth: Ud3PibxS8Qko4NS5ihTDFQMsY1iHVtji8cqH8vflU8G5HVxlPwOLx+ee2gHIpKx4YiRC1UTll7bTn6jypsh3Qbcu/LShsdRm
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 151/159] hw/xen: Remove dead xen_set_dynamic_sysbus()
Date: Tue, 29 Dec 2026 23:55:45 +0100
Message-ID: <20261229225555.29645-2-philmd@mailo.com>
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

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Since commit b1b68e1094af ("xen: Add only xen-sysdev to
dynamic sysbus device list") xen_set_dynamic_sysbus()
allows only TYPE_XENSYSDEV, and then with commit
74c505c6fde4 ("xen-sysdev: Remove user_creatable flag")
that type can only be used internally by xen_be_init(),
so the allow list entry is dead. No machine allowed
TYPE_XENBACKEND either. Remove the function.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Acked-by: Stefano Stabellini <sstabellini@kernel.org>
Message-ID: <20261215213322.71121-1-philmd@oss.qualcomm.com>
---
 hw/xen/xen-legacy-backend.c | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/hw/xen/xen-legacy-backend.c b/hw/xen/xen-legacy-backend.c
index 54af62467258..e227e528f8df 100644
--- a/hw/xen/xen-legacy-backend.c
+++ b/hw/xen/xen-legacy-backend.c
@@ -25,7 +25,6 @@
 #include "qemu/osdep.h"
 
 #include "hw/core/sysbus.h"
-#include "hw/core/boards.h"
 #include "hw/core/qdev-properties.h"
 #include "qemu/main-loop.h"
 #include "qapi/error.h"
@@ -576,15 +575,6 @@ static int xenstore_scan(const char *type, int dom, const struct XenDevOps *ops)
 
 /* -------------------------------------------------------------------- */
 
-static void xen_set_dynamic_sysbus(void)
-{
-    Object *machine = qdev_get_machine();
-    ObjectClass *oc = object_get_class(machine);
-    MachineClass *mc = MACHINE_CLASS(oc);
-
-    machine_class_allow_dynamic_sysbus_dev(mc, TYPE_XENSYSDEV);
-}
-
 void xen_be_init(void)
 {
     xenstore = qemu_xen_xs_open();
@@ -602,8 +592,6 @@ void xen_be_init(void)
     sysbus_realize_and_unref(SYS_BUS_DEVICE(xen_sysdev), &error_fatal);
     xen_sysbus = qbus_new(TYPE_XENSYSBUS, xen_sysdev, "xen-sysbus");
     qbus_set_bus_hotplug_handler(xen_sysbus);
-
-    xen_set_dynamic_sysbus();
 }
 
 int xen_be_register(const char *type, const struct XenDevOps *ops)
-- 
2.55.0




