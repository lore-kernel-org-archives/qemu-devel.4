Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E9D606A339
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=h/hoD0xJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xftxk-0007MN-SQ; Tue, 22 Dec 2026 02:07:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xftxD-00074R-E6
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:06:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xftx9-0001Gr-HC
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:06:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797923189;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=USONwgwRfMTPmSwwAmNqEwNmFuxnYIHIOy71UF1HGFg=;
 b=h/hoD0xJWV66HKQZZAj1Qo9PfKLBKmRsWn8GaTToyMr0uJRk6Y8e9jKzZVMO/zElmpwOkS
 eZUUzZIAlUNaXQSQhAdBM8CXA7qKt9HaZxQW4RzDIYX3K0MBMgPrBgCIeEpHmi4QffUs4c
 EFa+5IZlV1JSK4SxgQPsuOyll97cUWo=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-640-PYoon0guN9-AJYqsqUZCrg-1; Tue,
 22 Dec 2026 07:06:27 +0000
X-MC-Unique: PYoon0guN9-AJYqsqUZCrg-1
X-Mimecast-MFC-AGG-ID: PYoon0guN9-AJYqsqUZCrg_1797923186
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6792C19560AD; Tue, 22 Dec 2026 07:06:26 +0000 (UTC)
Received: from blackfin.pond.sub.org (unknown [10.44.22.2])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 252B51801A67; Tue, 22 Dec 2026 07:06:26 +0000 (UTC)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 79E242229F4D; Tue, 22 Dec 2026 08:06:18 +0100 (CET)
From: Markus Armbruster <armbru@redhat.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, eblake@redhat.com, kwolf@redhat.com,
 lukasstraub2@web.de
Subject: [PATCH RFC 22/23] nbd: Drop delete of export created with HMP when
 its node goes away
Date: Tue, 22 Dec 2026 08:06:17 +0100
Message-ID: <20261222070618.636228-23-armbru@redhat.com>
In-Reply-To: <20261222070618.636228-1-armbru@redhat.com>
References: <20261222070618.636228-1-armbru@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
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

HMP nbd_server_add automatically deletes the export when its node goes
away, unlike QMP block-export-add.  Stop that.

Signed-off-by: Markus Armbruster <armbru@redhat.com>
---
 include/block/nbd.h            |  2 --
 block/monitor/block-hmp-cmds.c | 10 ----------
 nbd/server.c                   | 28 ----------------------------
 3 files changed, 40 deletions(-)

diff --git a/include/block/nbd.h b/include/block/nbd.h
index ab40842da9a..42cecb26462 100644
--- a/include/block/nbd.h
+++ b/include/block/nbd.h
@@ -410,8 +410,6 @@ int nbd_client(int fd);
 int nbd_disconnect(int fd);
 int nbd_errno_to_system_errno(int err);
 
-void nbd_export_set_on_eject_blk(BlockExport *exp, BlockBackend *blk);
-
 AioContext *nbd_export_aio_context(NBDExport *exp);
 NBDExport *nbd_export_find(const char *name);
 
diff --git a/block/monitor/block-hmp-cmds.c b/block/monitor/block-hmp-cmds.c
index a6b87dccfe2..d066d5e4a7d 100644
--- a/block/monitor/block-hmp-cmds.c
+++ b/block/monitor/block-hmp-cmds.c
@@ -383,7 +383,6 @@ static void nbd_server_add(const char *device, const char *name,
 {
     BlockExport *export;
     BlockDriverState *bs;
-    BlockBackend *on_eject_blk;
     BlockExportOptions *export_opts;
 
     bs = bdrv_lookup_bs(device, device, errp);
@@ -420,15 +419,6 @@ static void nbd_server_add(const char *device, const char *name,
         goto fail;
     }
 
-    /*
-     * Remove the export when the named BlockBackend used for @device
-     * goes away.
-     */
-    on_eject_blk = blk_by_name(device);
-    if (on_eject_blk) {
-        nbd_export_set_on_eject_blk(export, on_eject_blk);
-    }
-
 fail:
     qapi_free_BlockExportOptions(export_opts);
 }
diff --git a/nbd/server.c b/nbd/server.c
index 8c45f9fc43f..3e739873d03 100644
--- a/nbd/server.c
+++ b/nbd/server.c
@@ -95,9 +95,6 @@ struct NBDExport {
     QTAILQ_HEAD(, NBDClient) clients;
     QTAILQ_ENTRY(NBDExport) next;
 
-    BlockBackend *eject_notifier_blk;
-    Notifier eject_notifier;
-
     bool allocation_depth;
     BdrvDirtyBitmap **export_bitmaps;
     size_t nr_export_bitmaps;
@@ -1772,27 +1769,6 @@ static bool nbd_drained_poll(void *opaque)
     return false;
 }
 
-static void nbd_eject_notifier(Notifier *n, void *data)
-{
-    NBDExport *exp = container_of(n, NBDExport, eject_notifier);
-
-    assert(qemu_in_main_thread());
-
-    blk_exp_request_shutdown(&exp->common);
-}
-
-void nbd_export_set_on_eject_blk(BlockExport *exp, BlockBackend *blk)
-{
-    NBDExport *nbd_exp = container_of(exp, NBDExport, common);
-    assert(exp->drv == &blk_exp_nbd);
-    assert(nbd_exp->eject_notifier_blk == NULL);
-
-    blk_ref(blk);
-    nbd_exp->eject_notifier_blk = blk;
-    nbd_exp->eject_notifier.notify = nbd_eject_notifier;
-    blk_add_remove_bs_notifier(blk, &nbd_exp->eject_notifier);
-}
-
 static const BlockDevOps nbd_block_ops = {
     .drained_begin = nbd_drained_begin,
     .drained_end = nbd_drained_end,
@@ -2023,10 +1999,6 @@ static void nbd_export_delete(BlockExport *blk_exp)
     g_free(exp->description);
     exp->description = NULL;
 
-    if (exp->eject_notifier_blk) {
-        notifier_remove(&exp->eject_notifier);
-        blk_unref(exp->eject_notifier_blk);
-    }
     blk_remove_aio_context_notifier(exp->common.blk, blk_aio_attached,
                                     blk_aio_detach, exp);
     blk_set_disable_request_queuing(exp->common.blk, false);
-- 
2.56.1


