Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD6B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BrZhsmVz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xftxp-0007RI-4L; Tue, 22 Dec 2026 02:07:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xftxE-00074f-OH
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:06:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xftx9-0001I9-IE
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:06:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797923189;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=LXIW7c7ltobsx37Bvi3v8P8TuJY9NlBgur1XSEE4ngg=;
 b=BrZhsmVzywWpQMQmRq9iSXEHmr3A00pRrMM6O1k0GqSJvyLG8x/kCri9Q3lN7yXo90C+MB
 bSHtUXjIm7YG72fq8bYoedOqmMZ1gevVgTB/s6VgCNJq+N0PFAKej8G/n8+D+OrulQzrlR
 7KzGL+TNFyN53/eUldljSS7om3ddrzo=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-447-_7_ExBP1PYu-hL6TcFHyQg-1; Tue,
 22 Dec 2026 07:06:27 +0000
X-MC-Unique: _7_ExBP1PYu-hL6TcFHyQg-1
X-Mimecast-MFC-AGG-ID: _7_ExBP1PYu-hL6TcFHyQg_1797923186
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 323CD1800488; Tue, 22 Dec 2026 07:06:26 +0000 (UTC)
Received: from blackfin.pond.sub.org (unknown [10.44.22.2])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E3B0230002DE; Tue, 22 Dec 2026 07:06:25 +0000 (UTC)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 73F81222B1D1; Tue, 22 Dec 2026 08:06:18 +0100 (CET)
From: Markus Armbruster <armbru@redhat.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, eblake@redhat.com, kwolf@redhat.com,
 lukasstraub2@web.de
Subject: [PATCH RFC 20/23] qapi/block-export: Eliminate
 BlockExportOptionsNbdBase
Date: Tue, 22 Dec 2026 08:06:15 +0100
Message-ID: <20261222070618.636228-21-armbru@redhat.com>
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

BlockExportOptionsNbdBase's sole remaining use is as base of
BlockExportOptionsNbd.  Inline it there.

BlockExportOptionsNbd is "Since: 5.2".  The inlined members are older.
Drop their (since ...).

Signed-off-by: Markus Armbruster <armbru@redhat.com>
---
 qapi/block-export.json | 25 +++++++------------------
 1 file changed, 7 insertions(+), 18 deletions(-)

diff --git a/qapi/block-export.json b/qapi/block-export.json
index 700e1ef8532..0096e27080a 100644
--- a/qapi/block-export.json
+++ b/qapi/block-export.json
@@ -76,27 +76,16 @@
   'data': 'NbdServerOptionsLegacy',
   'allow-preconfig': true }
 
-##
-# @BlockExportOptionsNbdBase:
-#     An NBD block export (common options shared between
-#     `nbd-server-add` and the NBD branch of `block-export-add`).
-#
-# @name: Export name.  If unspecified, the @device parameter is used
-#     as the export name.  (Since 2.12)
-#
-# @description: Free-form description of the export, up to 4096 bytes.
-#     (Since 5.0)
-#
-# Since: 5.0
-##
-{ 'struct': 'BlockExportOptionsNbdBase',
-  'data': { '*name': 'str', '*description': 'str' } }
-
 ##
 # @BlockExportOptionsNbd:
 #     An NBD block export (distinct options used in the NBD branch of
 #     `block-export-add`).
 #
+# @name: Export name.  If unspecified, the @device parameter is used
+#     as the export name.
+#
+# @description: Free-form description of the export, up to 4096 bytes.
+#
 # @bitmaps: Also export each of the named dirty bitmaps reachable from
 #     @device, so the NBD client can use NBD_OPT_SET_META_CONTEXT with
 #     the metadata context name "qemu:dirty-bitmap:BITMAP" to inspect
@@ -111,8 +100,8 @@
 # Since: 5.2
 ##
 { 'struct': 'BlockExportOptionsNbd',
-  'base': 'BlockExportOptionsNbdBase',
-  'data': { '*bitmaps': ['BlockDirtyBitmapOrStr'],
+  'data': { '*name': 'str', '*description': 'str',
+            '*bitmaps': ['BlockDirtyBitmapOrStr'],
             '*allocation-depth': 'bool' } }
 
 ##
-- 
2.56.1


