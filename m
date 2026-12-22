Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B21A4606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C+IvclTe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xftxi-0007Kk-U8; Tue, 22 Dec 2026 02:07:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xftxA-00073z-8X
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:06:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xftx6-00015A-8n
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:06:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797923186;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=3kSd5FTOHe31p+yKDLsSRzaMFXwjTXovAwAsrJmrDx8=;
 b=C+IvclTerY5fhJrsKGMKTB31GOLZUZL+p5QydRBqJzSnTSMlSv5yokBDT2ek7Sdg1vRI/H
 B040RnrQ0aYss/pwYD+y4jfXxyPw9v+jVvIwDrIirqGq5BJuW5zrtr6nTalfULqTQeDFBC
 Kr0Lav/R/VnMK1rYmFuilxi9gGMselk=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-44-_1J0O49BM1eUSROPAgiMrQ-1; Tue,
 22 Dec 2026 07:06:22 +0000
X-MC-Unique: _1J0O49BM1eUSROPAgiMrQ-1
X-Mimecast-MFC-AGG-ID: _1J0O49BM1eUSROPAgiMrQ_1797923181
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2F22C19560A7; Tue, 22 Dec 2026 07:06:21 +0000 (UTC)
Received: from blackfin.pond.sub.org (unknown [10.44.22.2])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id B202C18005BD; Tue, 22 Dec 2026 07:06:20 +0000 (UTC)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 44458222B1C1; Tue, 22 Dec 2026 08:06:18 +0100 (CET)
From: Markus Armbruster <armbru@redhat.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, eblake@redhat.com, kwolf@redhat.com,
 lukasstraub2@web.de
Subject: [PATCH RFC 04/23] block/monitor: Specialize nbd_server_add() some more
Date: Tue, 22 Dec 2026 08:05:59 +0100
Message-ID: <20261222070618.636228-5-armbru@redhat.com>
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

The previous commit made nbd_server_add() a copy of
qmp_nbd_server_add() with fewer parameters: it takes only a few
members of NbdServerAddOptions instead of the entire struct, then
wraps the members in the struct.

Struct member @bitmap remains null.  Delete the code for non-null
@bitmap.

The QAPI_CLONE_MEMBERS() clones two members: @name and @description.
The latter remains null.  Replace the QAPI_CLONE_MEMBERS() by a simple
initializer for @name.

Signed-off-by: Markus Armbruster <armbru@redhat.com>
---
 block/monitor/block-hmp-cmds.c | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/block/monitor/block-hmp-cmds.c b/block/monitor/block-hmp-cmds.c
index 8aadbcc0ab4..52e755fc5a3 100644
--- a/block/monitor/block-hmp-cmds.c
+++ b/block/monitor/block-hmp-cmds.c
@@ -409,19 +409,8 @@ static void nbd_server_add(const char *device, const char *name,
         .node_name              = g_strdup(bdrv_get_node_name(bs)),
         .has_writable           = arg->has_writable,
         .writable               = arg->writable,
+        .u.nbd.name             = g_strdup(arg->name),
     };
-    QAPI_CLONE_MEMBERS(BlockExportOptionsNbdBase, &export_opts->u.nbd,
-                       qapi_NbdServerAddOptions_base(arg));
-    if (arg->bitmap) {
-        BlockDirtyBitmapOrStr *el = g_new(BlockDirtyBitmapOrStr, 1);
-
-        *el = (BlockDirtyBitmapOrStr) {
-            .type = QTYPE_QSTRING,
-            .u.local = g_strdup(arg->bitmap),
-        };
-        export_opts->u.nbd.has_bitmaps = true;
-        QAPI_LIST_PREPEND(export_opts->u.nbd.bitmaps, el);
-    }
 
     /*
      * Unlike block-export-add, this doesn't complain when a read-only
-- 
2.56.1


