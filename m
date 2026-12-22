Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88545606A338
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=btyLnW8V
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xftxk-0007MH-Lr; Tue, 22 Dec 2026 02:07:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xftx6-00072q-EX
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:06:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xftx4-0000ry-4f
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:06:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797923184;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Vq1NepgfqDHRgt1L9d7iakJE+RN0qaTr70ofcF9Ct2E=;
 b=btyLnW8Vu/hMHvKHrfT6FIkdqnqK+awHjVu5yNHC1k3QHEKgaD6ACPpieV2vYytdtvHy9B
 UEmA1ShQ7ek5S5Wbw69ngZ3cKesSP0h4FgLepngeqdXA4Z84zaRdi0N13yklvU/FecPpIe
 cEoVmOLIQz0LAG8dWlb2WHl8ls9vDUw=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-44-dH-lHqK5NwWTjouf7Abxsw-1; Tue,
 22 Dec 2026 07:06:22 +0000
X-MC-Unique: dH-lHqK5NwWTjouf7Abxsw-1
X-Mimecast-MFC-AGG-ID: dH-lHqK5NwWTjouf7Abxsw_1797923181
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6DFE0195608B; Tue, 22 Dec 2026 07:06:21 +0000 (UTC)
Received: from blackfin.pond.sub.org (unknown [10.44.22.2])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A6F021800562; Tue, 22 Dec 2026 07:06:20 +0000 (UTC)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 41642222B1C0; Tue, 22 Dec 2026 08:06:18 +0100 (CET)
From: Markus Armbruster <armbru@redhat.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, eblake@redhat.com, kwolf@redhat.com,
 lukasstraub2@web.de
Subject: [PATCH RFC 03/23] block/monitor: Wean HMP off qmp_nbd_server_add()
Date: Tue, 22 Dec 2026 08:05:58 +0100
Message-ID: <20261222070618.636228-4-armbru@redhat.com>
In-Reply-To: <20261222070618.636228-1-armbru@redhat.com>
References: <20261222070618.636228-1-armbru@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=armbru@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QMP command nbd-server-add is deprecated.  Its handler
qmp_nbd_server_add() is still called by hmp_nbd_server_start() and
hmp_nbd_server_add().  qmp_nbd_server_add() wraps around
blk_exp_add(), the internal interface that is basically QMP
block-export-add.

To prepare for qmp_nbd_server_add()'s removal, add a copy of it next
to its HMP users, and call that instead.  The copy is takes its
arguments normally instead of wrapped in a struct.  Adjust two
comments not to talk about nbd-server-add.

The next commits will simplify this copy some.

Signed-off-by: Markus Armbruster <armbru@redhat.com>
---
 block/monitor/block-hmp-cmds.c | 94 ++++++++++++++++++++++++++++------
 1 file changed, 77 insertions(+), 17 deletions(-)

diff --git a/block/monitor/block-hmp-cmds.c b/block/monitor/block-hmp-cmds.c
index 7bae4d425c6..8aadbcc0ab4 100644
--- a/block/monitor/block-hmp-cmds.c
+++ b/block/monitor/block-hmp-cmds.c
@@ -39,8 +39,10 @@
 #include "hw/core/boards.h"
 #include "system/block-backend.h"
 #include "system/blockdev.h"
+#include "qapi/clone-visitor.h"
 #include "qapi/qapi-commands-block.h"
 #include "qapi/qapi-commands-block-export.h"
+#include "qapi/qapi-visit-block-export.h"
 #include "qobject/qdict.h"
 #include "qapi/error.h"
 #include "qapi/qmp/qerror.h"
@@ -376,6 +378,79 @@ void hmp_snapshot_delete_blkdev_internal(MonitorHMP *hmp, const QDict *qdict)
     hmp_handle_error(hmp, err);
 }
 
+static void nbd_server_add(const char *device, const char *name,
+                           bool writable, Error **errp)
+{
+    NbdServerAddOptions options = {
+        .device         = (char *)device,
+        .name           = (char *)name,
+        .has_writable   = true,
+        .writable       = writable,
+    };
+    NbdServerAddOptions *arg = &options;
+    BlockExport *export;
+    BlockDriverState *bs;
+    BlockBackend *on_eject_blk;
+    BlockExportOptions *export_opts;
+
+    bs = bdrv_lookup_bs(arg->device, arg->device, errp);
+    if (!bs) {
+        return;
+    }
+
+    if (!arg->name) {
+        arg->name = g_strdup(arg->device);
+    }
+
+    export_opts = g_new(BlockExportOptions, 1);
+    *export_opts = (BlockExportOptions) {
+        .type                   = BLOCK_EXPORT_TYPE_NBD,
+        .id                     = g_strdup(arg->name),
+        .node_name              = g_strdup(bdrv_get_node_name(bs)),
+        .has_writable           = arg->has_writable,
+        .writable               = arg->writable,
+    };
+    QAPI_CLONE_MEMBERS(BlockExportOptionsNbdBase, &export_opts->u.nbd,
+                       qapi_NbdServerAddOptions_base(arg));
+    if (arg->bitmap) {
+        BlockDirtyBitmapOrStr *el = g_new(BlockDirtyBitmapOrStr, 1);
+
+        *el = (BlockDirtyBitmapOrStr) {
+            .type = QTYPE_QSTRING,
+            .u.local = g_strdup(arg->bitmap),
+        };
+        export_opts->u.nbd.has_bitmaps = true;
+        QAPI_LIST_PREPEND(export_opts->u.nbd.bitmaps, el);
+    }
+
+    /*
+     * Unlike block-export-add, this doesn't complain when a read-only
+     * device should be exported as writable, but simply downgrades
+     * it.
+     */
+    if (bdrv_is_read_only(bs)) {
+        export_opts->has_writable = true;
+        export_opts->writable = false;
+    }
+
+    export = blk_exp_add(export_opts, errp);
+    if (!export) {
+        goto fail;
+    }
+
+    /*
+     * Remove the export when the named BlockBackend used for @device
+     * goes away.
+     */
+    on_eject_blk = blk_by_name(arg->device);
+    if (on_eject_blk) {
+        nbd_export_set_on_eject_blk(export, on_eject_blk);
+    }
+
+fail:
+    qapi_free_BlockExportOptions(export_opts);
+}
+
 void hmp_nbd_server_start(MonitorHMP *hmp, const QDict *qdict)
 {
     const char *uri = qdict_get_str(qdict, "uri");
@@ -384,7 +459,6 @@ void hmp_nbd_server_start(MonitorHMP *hmp, const QDict *qdict)
     Error *local_err = NULL;
     BlockInfoList *block_list, *info;
     SocketAddress *addr;
-    NbdServerAddOptions export;
 
     if (writable && !all) {
         error_setg(&local_err, "-w only valid together with -a");
@@ -418,14 +492,7 @@ void hmp_nbd_server_start(MonitorHMP *hmp, const QDict *qdict)
             continue;
         }
 
-        export = (NbdServerAddOptions) {
-            .device         = info->value->device,
-            .has_writable   = true,
-            .writable       = writable,
-        };
-
-        qmp_nbd_server_add(&export, &local_err);
-
+        nbd_server_add(info->value->device, NULL, writable, &local_err);
         if (local_err != NULL) {
             qmp_nbd_server_stop(NULL);
             break;
@@ -445,14 +512,7 @@ void hmp_nbd_server_add(MonitorHMP *hmp, const QDict *qdict)
     bool writable = qdict_get_try_bool(qdict, "writable", false);
     Error *local_err = NULL;
 
-    NbdServerAddOptions export = {
-        .device         = (char *) device,
-        .name           = (char *) name,
-        .has_writable   = true,
-        .writable       = writable,
-    };
-
-    qmp_nbd_server_add(&export, &local_err);
+    nbd_server_add(device, name, writable, &local_err);
     hmp_handle_error(hmp, local_err);
 }
 
-- 
2.56.1


