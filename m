Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3261606A683
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=XnXbBDPW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYkS-0002MW-5z; Tue, 29 Dec 2026 10:04:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYk3-0001vA-AC
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:04:09 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYk0-0006bh-Am
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:03:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798556634; bh=ZqPWg1kW49n5L2PvT0v5ip9ItwWVpnFBUXce9CYFnLw=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=XnXbBDPWO5Fp5UL+Lyo3w5lZ+4C4Db0j+F9gNnm/ae0eSJ1SEyyn22qB80B6xxZeZ
 EJeBatPHfW/aL+hvgYtmUnaeFBGtfExz/G1ang5E6cuI0Yb3b/KxWJsbxdcaSiwsvL
 mUat9qP4m+K2r/3GHmoRt0snew6rMGks7QYBrGys=
Received: by be1-3.in.mailobj.net [192.168.91.13] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:03:53 +0100 (CET)
X-EA-Auth: QBiccWb3G/VRIIZ3eBJWt9CXEtXKsf+kFsdUO/2S9QlsqyJYymtLk604Lvx8U9m3pNS9VgHxn8BL0Qqys/C1vTrJxqi+JTzk
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 045/159] hw/input/adb-mouse: Convert to Resettable interface
Date: Tue, 29 Dec 2026 15:53:36 +0100
Message-ID: <20261229145532.53540-46-philmd@mailo.com>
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
Resettable interface by implementing the hold phase in
adb_mouse_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <20261130-input-resettable-v1-2-e5c5893abf4f@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/input/adb-mouse.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/input/adb-mouse.c b/hw/input/adb-mouse.c
index 5dcdc851fcdf..63de27f9af77 100644
--- a/hw/input/adb-mouse.c
+++ b/hw/input/adb-mouse.c
@@ -239,10 +239,10 @@ static bool adb_mouse_has_data(ADBDevice *d)
              s->dx == 0 && s->dy == 0);
 }
 
-static void adb_mouse_reset(DeviceState *dev)
+static void adb_mouse_reset_hold(Object *obj, ResetType type)
 {
-    ADBDevice *d = ADB_DEVICE(dev);
-    MouseState *s = ADB_MOUSE(dev);
+    ADBDevice *d = ADB_DEVICE(obj);
+    MouseState *s = ADB_MOUSE(obj);
 
     d->handler = 2;
     d->devaddr = ADB_DEVID_MOUSE;
@@ -295,7 +295,7 @@ static void adb_mouse_class_init(ObjectClass *oc, const void *data)
 
     adc->devreq = adb_mouse_request;
     adc->devhasdata = adb_mouse_has_data;
-    device_class_set_legacy_reset(dc, adb_mouse_reset);
+    RESETTABLE_CLASS(oc)->phases.hold = adb_mouse_reset_hold;
     dc->vmsd = &vmstate_adb_mouse;
 }
 
-- 
2.55.0




