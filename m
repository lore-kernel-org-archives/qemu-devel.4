Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB4D606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QK/Bdph+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xftxp-0007TC-Hb; Tue, 22 Dec 2026 02:07:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xftxC-00074G-5t
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:06:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xftx7-0001Eo-Nc
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:06:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797923188;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=1zoBHq1/Wb8IsNOsm06Hi5PVcviSKPMEOFm6KCpRXDo=;
 b=QK/Bdph+YLk9zztw40uyQCMTcq1uUvKnfgOS2Id/CdgKqwF5nCYi5Qu0963l64/oqzvqW+
 Xa7X+cebpM9lQZPSVnTB6TPemQyyOD9TvD+JUQHl3rwzrXme/K1zWVW32FLIsxGTXu/Jxw
 12tyCoIm6luPqxT60b5bAQXUGsR6RYY=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-449-q0AxgX5XOwOHvgAft09AFQ-1; Tue,
 22 Dec 2026 07:06:27 +0000
X-MC-Unique: q0AxgX5XOwOHvgAft09AFQ-1
X-Mimecast-MFC-AGG-ID: q0AxgX5XOwOHvgAft09AFQ_1797923186
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 484E6180044D; Tue, 22 Dec 2026 07:06:26 +0000 (UTC)
Received: from blackfin.pond.sub.org (unknown [10.44.22.2])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E34AC30002DD; Tue, 22 Dec 2026 07:06:25 +0000 (UTC)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 76CAC222B1D2; Tue, 22 Dec 2026 08:06:18 +0100 (CET)
From: Markus Armbruster <armbru@redhat.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, eblake@redhat.com, kwolf@redhat.com,
 lukasstraub2@web.de
Subject: [PATCH RFC 21/23] qapi/block-export: Fix block-export-add defaults
 documentation
Date: Tue, 22 Dec 2026 08:06:16 +0100
Message-ID: <20261222070618.636228-22-armbru@redhat.com>
In-Reply-To: <20261222070618.636228-1-armbru@redhat.com>
References: <20261222070618.636228-1-armbru@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=armbru@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

Argument @name is documented to default to @device.  No such argument
exists.  It actually defaults to @node-name.

@name and its documentation was shared with nbd-server-add, where it
did default to @device.  The removal of nbd-server-add has made the
mistake easier to see.

Argument @allocation-depth lacks default documentation.  Fix that, and
drop the superfluous (since 5.2).

Signed-off-by: Markus Armbruster <armbru@redhat.com>
---
 qapi/block-export.json | 5 ++---
 block/export/export.c  | 1 -
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/qapi/block-export.json b/qapi/block-export.json
index 0096e27080a..f0422a0c753 100644
--- a/qapi/block-export.json
+++ b/qapi/block-export.json
@@ -81,8 +81,7 @@
 #     An NBD block export (distinct options used in the NBD branch of
 #     `block-export-add`).
 #
-# @name: Export name.  If unspecified, the @device parameter is used
-#     as the export name.
+# @name: Export name, defaults to @node-name.
 #
 # @description: Free-form description of the export, up to 4096 bytes.
 #
@@ -95,7 +94,7 @@
 # @allocation-depth: Also export the allocation depth map for @device,
 #     so the NBD client can use NBD_OPT_SET_META_CONTEXT with the
 #     metadata context name "qemu:allocation-depth" to inspect
-#     allocation details.  (since 5.2)
+#     allocation details.  (default: false)
 #
 # Since: 5.2
 ##
diff --git a/block/export/export.c b/block/export/export.c
index b733f269f3e..96c8baf1792 100644
--- a/block/export/export.c
+++ b/block/export/export.c
@@ -404,7 +404,6 @@ BlockExportInfoList *qmp_query_block_exports(Error **errp)
             .node_name      = g_strdup(bdrv_get_node_name(blk_bs(exp->blk))),
             .shutting_down  = !exp->user_owned,
         };
-
         QAPI_LIST_APPEND(tail, info);
     }
 
-- 
2.56.1


