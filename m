Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5484606A336
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=WjrYBJQf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg7KX-00048f-G8; Tue, 22 Dec 2026 16:23:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xg7KV-00048A-Ds
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:23:31 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xg7KT-0007Eg-Ru
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:23:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797974608; bh=qDBmhRS5P7/Dzh+FEXGeXiA6wV+1+7lVKN2QiBmG+8s=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=WjrYBJQfORsX3CU8OyQMRbpGcsShOrY61Jv34U6tx9gKFzmjGDgWMNHVNB1OJ1jSv
 6NrKvmKZNRrffpqtWrf2o9R2dloCWXPC61xvKvnBjn1c9cP4xK+0W5u32WAyh8q6rd
 iMsJyH9sYtOMYs7hwqWcrq0kBHWgYrl9hLOUb/Js=
Received: by be1-8.in.mailobj.net [192.168.91.18] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 22 Dec 2026 22:23:28 +0100 (CET)
X-EA-Auth: mtKKXWV4nxNtRSmHAvjSLWNHYppHGZP2Yc01C9nvm9GQw0p9Ufof8R3ziGsjnmhkzBlJbA1RFtnX/hNDUvGqegi78Bt7IfER
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Markus Armbruster <armbru@pond.sub.org>,
 =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?= <aleszlucero@gmail.com>
Subject: [RFC PATCH v2 02/13] hw/i2c: pca954x: Do not overwrite
 DeviceState::id in realize
Date: Tue, 22 Dec 2026 22:23:07 +0100
Message-ID: <20261222212318.14753-3-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222212318.14753-1-philmd@mailo.com>
References: <20261222212318.14753-1-philmd@mailo.com>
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

DeviceState::id is owned by qdev_set_id() and freed in device_finalize().
Overwriting d->id unconditionally in pca954x_realize() leaks the
previously allocated ID string whenever the device is instantiated via
-device or device_add with an explicit id, and breaks QOM/qdev ID
lookup.

Drop the manual d->id assignment. The "name" property only fed
it: as it is now deprecated, keep it, but warn and ignore it.

Cc: qemu-stable@nongnu.org
Fixes: 065177eeceff ("hw/i2c: add pca954x i2c-mux switch")
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
[PMD: keep the deprecated "name" property, warn and ignore it]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 docs/about/deprecated.rst |  4 ++--
 hw/i2c/i2c_mux_pca954x.c  | 10 +++++-----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/docs/about/deprecated.rst b/docs/about/deprecated.rst
index 7a5e828d30d2..35e593206cb9 100644
--- a/docs/about/deprecated.rst
+++ b/docs/about/deprecated.rst
@@ -396,8 +396,8 @@ form on the command line instead.
 ``pca9545``, ``pca9546`` and ``pca9548`` ``name`` property (since 11.2)
 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
 
-The ``name`` property of the PCA954x I2C multiplexers overrides the
-device ID. It is deprecated; use ``id`` instead.
+The ``name`` property of the PCA954x I2C multiplexers used to override
+the device ID. It is deprecated and now ignored; use ``id`` instead.
 
 Block device options
 ''''''''''''''''''''
diff --git a/hw/i2c/i2c_mux_pca954x.c b/hw/i2c/i2c_mux_pca954x.c
index 597e57d99a40..e53bcf91407c 100644
--- a/hw/i2c/i2c_mux_pca954x.c
+++ b/hw/i2c/i2c_mux_pca954x.c
@@ -29,6 +29,7 @@
 #include "hw/core/qdev.h"
 #include "hw/core/qdev-properties.h"
 #include "migration/vmstate.h"
+#include "qemu/error-report.h"
 #include "qemu/log.h"
 #include "qemu/queue.h"
 #include "qom/object.h"
@@ -57,7 +58,7 @@ typedef struct Pca954xState {
     bool enabled[PCA9548_CHANNEL_COUNT];
     I2CBus *bus[PCA9548_CHANNEL_COUNT];
 
-    char *name;
+    char *name; /* deprecated, ignored */
 } Pca954xState;
 
 /*
@@ -240,11 +241,10 @@ static void pca954x_realize(DeviceState *dev, Error **errp)
 {
     Pca954xState *s = PCA954X(dev);
     Pca954xClass *c = PCA954X_GET_CLASS(dev);
-    DeviceState *d = DEVICE(s);
+
     if (s->name) {
-        d->id = g_strdup(s->name);
-    } else {
-        d->id = g_strdup_printf("pca954x[%x]", s->parent.i2c.address);
+        warn_report("%s: property 'name' is deprecated and ignored",
+                    object_get_typename(OBJECT(dev)));
     }
 
     if (c->has_irq) {
-- 
2.55.0




