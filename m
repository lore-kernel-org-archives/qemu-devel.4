Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14E5606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=Uf+joHxr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYth-0002pm-Ft; Tue, 29 Dec 2026 10:14:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYtS-0002fS-R5
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:13:44 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYtP-0003jt-4U
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:13:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798557217; bh=1StZc7SLFuqyfFI3a8cAaD/IQo82RYfv6NTPQiXjQwQ=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=Uf+joHxrk5Yt4KEi7VxMQIv3bnQVW1OGHLuFxIqTcfRIg+aonwlJiPBZKB+r0j49W
 1EGr2LEfP/ri5hXxjXLMu3/d0hRubM8Fmr1Rematfyz2P7xrBlmEUKJ3G1eZbry7i4
 1x0HF2Qm9W5/NfWO6b3XK87liYP38jnqc4XqqPlc=
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:13:37 +0100 (CET)
X-EA-Auth: iSER3qMbq7W4KN/2pfPd92cNyGuWRUBXgXWQg63966VQZe2qAYziOwX8qc1z8wO8dJOD4GSX9KjR1kQkaTVC6GlXuIdzwhRN
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 096/159] hw/tricore/tricore_testdevice: Drop empty legacy reset
 handler
Date: Tue, 29 Dec 2026 15:54:27 +0100
Message-ID: <20261229145532.53540-97-philmd@mailo.com>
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

tricore_testdevice_reset() is an empty no-op and TYPE_TRICORE_TESTDEVICE
inherits directly from TYPE_SYS_BUS_DEVICE which does not implement a
reset method. Remove the empty callback, its legacy reset registration,
and the now-empty class_init function.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-ID: <20261201-tricore-resettable-v1-1-784df2009941@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/tricore/tricore_testdevice.c | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/hw/tricore/tricore_testdevice.c b/hw/tricore/tricore_testdevice.c
index 2eb16731e90e..b543c43c1aea 100644
--- a/hw/tricore/tricore_testdevice.c
+++ b/hw/tricore/tricore_testdevice.c
@@ -36,10 +36,6 @@ static uint64_t tricore_testdevice_read(void *opaque, hwaddr offset,
     return 0xdeadbeef;
 }
 
-static void tricore_testdevice_reset(DeviceState *dev)
-{
-}
-
 static const MemoryRegionOps tricore_testdevice_ops = {
     .read = tricore_testdevice_read,
     .write = tricore_testdevice_write,
@@ -58,19 +54,11 @@ static void tricore_testdevice_init(Object *obj)
                           "tricore_testdevice", 0x4);
 }
 
-static void tricore_testdevice_class_init(ObjectClass *klass, const void *data)
-{
-    DeviceClass *dc = DEVICE_CLASS(klass);
-
-    device_class_set_legacy_reset(dc, tricore_testdevice_reset);
-}
-
 static const TypeInfo tricore_testdevice_info = {
     .name          = TYPE_TRICORE_TESTDEVICE,
     .parent        = TYPE_SYS_BUS_DEVICE,
     .instance_size = sizeof(TriCoreTestDeviceState),
     .instance_init = tricore_testdevice_init,
-    .class_init    = tricore_testdevice_class_init,
 };
 
 static void tricore_testdevice_register_types(void)
-- 
2.55.0




