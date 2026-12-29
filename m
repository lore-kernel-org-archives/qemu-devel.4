Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662B3606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=RwyEzzBQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYvo-0006t0-ED; Tue, 29 Dec 2026 10:16:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYvl-0006k1-65
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:16:05 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYvi-0006DK-Po
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:16:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798557361; bh=HX/jIokNDW7XyyIlff5nO6P84g7/mZBRzOho4XTVoFY=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=RwyEzzBQFfziP8R2lLb19n1RnjXKHaXUyb8ylHhYtCsneCoDai/Kuy5H6Cb4gWz9B
 GTMSYN7P1yZuVGEcjQFFipocrPWGijvjnYlHB/+kl07Ojqns7t4JFCTYFpUY1gMMuS
 DQxfrc3EitXWZBsR3z+kmjyBvwwI9/T4mQVxjtjc=
Received: by be1-7.in.mailobj.net [192.168.91.17] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:16:01 +0100 (CET)
X-EA-Auth: HdWNjsRdlB9jesLyqu75+lXY5LgJR0TnQqih8Xg84vBgpRablBVFquGH7AN3lg9flbRW4pZDLmukL3H2s2TP/yb8qmGKjWWI
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 109/159] hw/vfio/ap: Convert to Resettable interface
Date: Tue, 29 Dec 2026 15:54:40 +0100
Message-ID: <20261229145532.53540-110-philmd@mailo.com>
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
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_AP_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Cédric Le Goater <clg@redhat.com>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <20261130-vfio-resettable-v1-1-e98306f1a06a@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/vfio/ap.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/vfio/ap.c b/hw/vfio/ap.c
index 45d67b8ba705..dc736c0321dc 100644
--- a/hw/vfio/ap.c
+++ b/hw/vfio/ap.c
@@ -28,6 +28,7 @@
 #include "target/s390x/kvm/kvm_s390x.h"
 #include "migration/vmstate.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "hw/s390x/ap-bridge.h"
 #include "system/address-spaces.h"
 #include "qom/object.h"
@@ -287,10 +288,10 @@ static const Property vfio_ap_properties[] = {
                      TYPE_IOMMUFD_BACKEND, IOMMUFDBackend *),
 };
 
-static void vfio_ap_reset(DeviceState *dev)
+static void vfio_ap_reset_hold(Object *obj, ResetType type)
 {
     int ret;
-    VFIOAPDevice *vapdev = VFIO_AP_DEVICE(dev);
+    VFIOAPDevice *vapdev = VFIO_AP_DEVICE(obj);
 
     ret = ioctl(vapdev->vdev.fd, VFIO_DEVICE_RESET);
     if (ret) {
@@ -330,6 +331,7 @@ static void vfio_ap_set_fd(Object *obj, const char *str, Error **errp)
 static void vfio_ap_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, vfio_ap_properties);
     object_class_property_add_str(klass, "fd", NULL, vfio_ap_set_fd);
@@ -339,7 +341,7 @@ static void vfio_ap_class_init(ObjectClass *klass, const void *data)
     dc->realize = vfio_ap_realize;
     dc->unrealize = vfio_ap_unrealize;
     dc->hotpluggable = true;
-    device_class_set_legacy_reset(dc, vfio_ap_reset);
+    rc->phases.hold = vfio_ap_reset_hold;
     dc->bus_type = TYPE_AP_BUS;
 
     object_class_property_set_description(klass, /* 3.1 */
-- 
2.55.0




