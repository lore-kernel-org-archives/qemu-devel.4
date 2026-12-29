Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AE0606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=YM12ZljS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYpy-00032T-RN; Tue, 29 Dec 2026 10:10:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYpd-0002QR-9j
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:09:47 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYpb-0006ZN-F4
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:09:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798556982; bh=LJ+qfofMpAYWvJH1yZz0bvhGOSHdLgSP32vf3qvUJ7E=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=YM12ZljSr+FB29PIrql9dAgyjVEITz2ZX0xp0KkuVsb0ljr5UIsuYdi3f1JMmBHy7
 5VLTg1h2IAwQnm2kqhBoqMsEIG69i1Bdsfrk/CWsNK7aaIi2wQ3eCw/03RrLW+kvLb
 hQhqvVcN4yGR81eV8aAwQPmP9V57Chq+5aMIhjeg=
Received: by be1-3.in.mailobj.net [192.168.91.13] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:09:41 +0100 (CET)
X-EA-Auth: 9vhd+OekprJW+EkEnCIvV4Erxudh/tvnJUQAwvTPCdpvaBYMxD7yurqVE6Pl0dAkiQU9GCL3Bfd/9tPPBGgoEbZWOOHntytF
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 075/159] hw/s390x/event-facility: Convert to Resettable
 interface
Date: Tue, 29 Dec 2026 15:54:06 +0100
Message-ID: <20261229145532.53540-76-philmd@mailo.com>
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

From: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

Replace the deprecated device_class_set_legacy_reset() with the
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Jared Rossi <jrossi@linux.ibm.com>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <20261130-s390x-resettable-v1-4-84ae89a7bc53@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/s390x/event-facility.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/s390x/event-facility.c b/hw/s390x/event-facility.c
index 184c469bd394..acccba030ffe 100644
--- a/hw/s390x/event-facility.c
+++ b/hw/s390x/event-facility.c
@@ -19,6 +19,7 @@
 #include "qemu/osdep.h"
 #include "qapi/error.h"
 #include "qemu/module.h"
+#include "hw/core/resettable.h"
 
 #include "hw/s390x/sclp.h"
 #include "migration/vmstate.h"
@@ -426,9 +427,9 @@ static void realize_event_facility(DeviceState *dev, Error **errp)
     }
 }
 
-static void reset_event_facility(DeviceState *dev)
+static void reset_event_facility_hold(Object *obj, ResetType type)
 {
-    SCLPEventFacility *sdev = EVENT_FACILITY(dev);
+    SCLPEventFacility *sdev = EVENT_FACILITY(obj);
 
     sdev->receive_mask = 0;
 }
@@ -438,9 +439,10 @@ static void init_event_facility_class(ObjectClass *klass, const void *data)
     SysBusDeviceClass *sbdc = SYS_BUS_DEVICE_CLASS(klass);
     DeviceClass *dc = DEVICE_CLASS(sbdc);
     SCLPEventFacilityClass *k = EVENT_FACILITY_CLASS(dc);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = realize_event_facility;
-    device_class_set_legacy_reset(dc, reset_event_facility);
+    rc->phases.hold = reset_event_facility_hold;
     dc->vmsd = &vmstate_event_facility;
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
     k->command_handler = command_handler;
-- 
2.55.0




