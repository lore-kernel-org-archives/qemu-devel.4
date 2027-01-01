Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DCF606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cyEe5YvC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjjff-0008QA-Dc; Fri, 01 Jan 2027 15:56:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjfR-00087l-SZ
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:56:06 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjfP-0007L6-Ib
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:56:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798836962;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=JvNB9BgFzzDpuUMiDjyvHNgQ92z/Ho3aQe/8I+6HCtM=;
 b=cyEe5YvCqeTGvK3ctiMJcu92BAFP9wpp4+ZeIHOuRv1zG3eA5sLi5hyuULt41+tFC5kAUW
 lvcf8aWi2oN8JjH+YdWbqnbPNKqF3iHLYk/7LEK3qQMgVLtRMTCuJfkVqetfEHIf7ZcoI9
 EpRG7XKQgy2ZlUEYEaddjXM3Qq3ptdc=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-460-AaL4sY2KPUqKoByVchnH9A-1; Fri,
 1 Jan 2027 20:56:01 +0000
X-MC-Unique: AaL4sY2KPUqKoByVchnH9A-1
X-Mimecast-MFC-AGG-ID: AaL4sY2KPUqKoByVchnH9A_1798836960
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4DC5418004D2
 for <qemu-devel@nongnu.org>; Fri,  1 Jan 2027 20:56:00 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 9C7E11956088
 for <qemu-devel@nongnu.org>; Fri,  1 Jan 2027 20:55:59 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Subject: [PULL 25/29] drop ui/icons/Makefile
Date: Fri,  1 Jan 2027 21:55:09 +0100
Message-ID: <20270101205514.2322866-26-pbonzini@redhat.com>
In-Reply-To: <20270101205514.2322866-1-pbonzini@redhat.com>
References: <20270101205514.2322866-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Makefile is not called from any other part of the build system.
Turn it into a meson run_target.

Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 ui/icons/Makefile      | 13 -------------
 ui/icons/meson.build   |  7 ++++++-
 ui/icons/regenerate.sh | 20 ++++++++++++++++++++
 3 files changed, 26 insertions(+), 14 deletions(-)
 delete mode 100644 ui/icons/Makefile
 create mode 100644 ui/icons/regenerate.sh

diff --git a/ui/icons/Makefile b/ui/icons/Makefile
deleted file mode 100644
index 20bd64ccce5..00000000000
--- a/ui/icons/Makefile
+++ /dev/null
@@ -1,13 +0,0 @@
-
-# Regenerate bitmaps from the SVG using inkscape CLI export
-# and ImageMagick. Don't use ImageMagick for the initial
-# SVG conversion, since it merely calls inkscape, but uses
-# 96 DPI res resulting in poor quality output.
-
-regenerate:
-	for s in 16 24 32 48 64 128 256 512; \
-	do \
-	    inkscape --without-gui --export-png=qemu_$${s}x$${s}.png \
-		--export-width=$$s --export-height=$$s qemu.svg ; \
-	done
-	convert qemu_32x32.png qemu_32x32.bmp
diff --git a/ui/icons/meson.build b/ui/icons/meson.build
index 12c52080ebd..42f10d22bfc 100644
--- a/ui/icons/meson.build
+++ b/ui/icons/meson.build
@@ -1,9 +1,14 @@
-foreach s: [16, 24, 32, 48, 64, 128, 256, 512]
+icon_sizes = [16, 24, 32, 48, 64, 128, 256, 512]
+args = [sh, meson.current_source_dir() / 'regenerate.sh']
+
+foreach s: icon_sizes
+  args += s.to_string()
   s = '@0@x@0@'.format(s.to_string())
   install_data('qemu_@0@.png'.format(s),
                rename: 'qemu.png',
                install_dir: qemu_icondir / 'hicolor' / s / 'apps')
 endforeach
+run_target('regenerate-icons', command: args)
 
 install_data('qemu_32x32.bmp',
              rename: 'qemu.bmp',
diff --git a/ui/icons/regenerate.sh b/ui/icons/regenerate.sh
new file mode 100644
index 00000000000..90d23bc380d
--- /dev/null
+++ b/ui/icons/regenerate.sh
@@ -0,0 +1,20 @@
+#! /bin/sh
+
+# Regenerate bitmaps from the SVG using inkscape CLI export
+# and ImageMagick. Don't use ImageMagick for the initial
+# SVG conversion, since it merely calls inkscape, but uses
+# 96 DPI res resulting in poor quality output.
+
+set -e
+test -n "$MESON_SOURCE_ROOT" || {
+    echo 'Use "make regenerate-icons" to run this program.' >&2
+    exit 1
+}
+
+cd "$MESON_SOURCE_ROOT/$MESON_SUBDIR"
+for s
+do
+    inkscape --export-filename=qemu_${s}x${s}.png \
+	--export-width=$s --export-height=$s qemu.svg
+done
+convert qemu_32x32.png qemu_32x32.bmp
-- 
2.98.0



