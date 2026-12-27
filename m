Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D9F606A31F
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 23:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=fhXc4bMS;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=f7yr8btK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:MIME-Version:Subject:Date:in-reply-to:
	references; bh=G15c6cleN/iPg1QStqslwQX6cUugxPfXgx5RNg5YLm0=; b=fhXc4bMST9nUBv
	CIUx+RqBu9Pgtk5stVuKk+Uo4sdduHSx+wjALATHj8nxAV07w3BrUjL/xBTdtWA05YdeykbMQkWjo
	dSE/j3aYefeaFETkyVrNtqqyjLhkes0jYQMl5QwwT3Mtx2AgXRCnAExQGyviDeoCsU7uxkBVg125T
	uy6+1LgYD8l8DbamVcDH7vPuzdt0EaptBHcqS7KjAV8De+yXR+Piu9Ufmx9s+ygXk1iVheqsxC1Q1
	Qlg/J//rcf9lwbEh+b52u0a54wNPKkfBoKCut/lUud2Qs9pa9Lk7m8FiAbex74qjFoRRH3xDS1a+H
	1+vGiVCn3Zwkz4hGWp3Q==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhxRb-0004NN-Mx; Sun, 27 Dec 2026 18:14:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612272304134d6aedb7e6000207da-IhWcqS@rts-flowmailer.siemens.com>)
 id 1xhxRZ-0004N1-3h
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 18:14:25 -0500
Received: from mta-64-228.siemens.flowmailer.net ([185.136.64.228])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612272304134d6aedb7e6000207da-IhWcqS@rts-flowmailer.siemens.com>)
 id 1xhxRW-0007xT-TP
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 18:14:24 -0500
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id
 202612272304134d6aedb7e6000207da for <qemu-devel@nongnu.org>;
 Mon, 28 Dec 2026 00:04:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=G15c6cleN/iPg1QStqslwQX6cUugxPfXgx5RNg5YLm0=;
 b=f7yr8btKFF/KGI93ErirFtqXtgTaNUnh4E9O3IVVviYwQYvhxcL7EXFZmNFzc1Ozw05toH
 5Q+O0RVKUvi7khJBvhqkQYn01+UHmC/ZR7uoIUvq0GkZjyQwRjow6sfBsQse+05173VOEuTb
 SkDmGLH8NkjSJEyhRVp/pAccg8NlEHwu5C3UgvmC34wcpTXQY4+gcWXI7yCjcbN9BMtf3yOw
 VU0zGKHyP41jyqUnw51DcwKXbknp18c5ioSXN7BbNwfmhFUNX73DVnK2qVsSI0xa96joeVqN
 oVrMqRXqvjlUvivBbg34txyg6yDaeLjvF8dkuNG2W4k9ESJBSZ5IbkWQ==;
Date: Mon, 28 Dec 2026 00:03:54 +0100
Subject: [PATCH] tests/units/meson.build: use relative path to refer to files
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-tests-meson-relpath-v1-1-38385f0cca37@siemens.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MMQqAMAxA0atIZgO2oKJXEYfaRA1olaaIIN7d4
 viG/x9QjsIKffFA5EtUjpBhygL86sLCKJQNtrKNsbbFxJoUd9YjYOTtdGlFIpqMp7lztYFcnpF
 nuf/rML7vB0uXjEdlAAAA
X-Change-ID: 20261227-tests-meson-relpath-dddb1cdf9a51
To: qemu-devel@nongnu.org
Cc: Changqing Li <changqing.li@windriver.com>, 
 Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
Received-SPF: pass client-ip=185.136.64.228;
 envelope-from=fm-1329275-202612272304134d6aedb7e6000207da-IhWcqS@rts-flowmailer.siemens.com;
 helo=mta-64-228.siemens.flowmailer.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
Reply-to:  Adrian Freihofer <adrian.freihofer@siemens.com>
From:  Adrian Freihofer via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Changqing Li <changqing.li@windriver.com>

Fix error like:
Fatal error: can't create tests/ptimer-test.p/..._qemu-5.2.0_hw_core_ptimer.c.o: File name too long

when build path is too long, use meson.source_root() will make this
filename too long. Fixed by using relative path to refer to files

Signed-off-by: Changqing Li <changqing.li@windriver.com>
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
Using relative paths is consistent with how other test meson.build
files already refer to sources outside their directory, e.g.
tests/fp/meson.build ('../../fpu/softfloat.c') and
tests/qtest/meson.build ('../../contrib/ivshmem-server/ivshmem-server.c').

This patch has been carried in Yocto Project's / OpenEmbedded's qemu
recipe since early 2021 (originally against QEMU 5.2) and refreshed for
each release since.
---
 tests/unit/meson.build | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/tests/unit/meson.build b/tests/unit/meson.build
index 185765e44f..ba81787d99 100644
--- a/tests/unit/meson.build
+++ b/tests/unit/meson.build
@@ -150,24 +150,24 @@ endif
 
 if have_system
   tests += {
-    'ptimer-test': ['ptimer-test-stubs.c', meson.project_source_root() / 'hw/core/ptimer.c'],
+    'ptimer-test': ['ptimer-test-stubs.c', '../../hw/core/ptimer.c'],
     'test-iov': [],
     'test-opts-visitor': [testqapi],
     'test-xs-node': [qom],
-    'test-virtio-dmabuf': [meson.project_source_root() / 'hw/display/virtio-dmabuf.c'],
+    'test-virtio-dmabuf': ['../../hw/display/virtio-dmabuf.c'],
     'test-qmp-cmds': [testqapi],
     'test-xbzrle': [migration],
     'test-util-sockets': ['socket-helpers.c'],
     'test-base64': [],
     'test-bufferiszero': [],
-    'test-smp-parse': [qom, meson.project_source_root() / 'hw/core/machine-smp.c'],
+    'test-smp-parse': [qom, '../../hw/core/machine-smp.c'],
     'test-vmstate': [migration, io],
-    'test-cpr': [migration, io, meson.project_source_root() / 'migration/cpr.c'],
+    'test-cpr': [migration, io, '../../migration/cpr.c'],
     'test-yank': ['socket-helpers.c', qom, io, chardev],
     'test-ram-discard-manager': [
       'test-ram-discard-manager.c',
       'test-ram-discard-manager-stubs.c',
-      meson.project_source_root() / 'system/ram-discard-manager.c',
+      '../../system/ram-discard-manager.c',
       genh, qemuutil, qom
     ],
   }

---
base-commit: 90f510207ed9b3dbef2ac81bd89fcbe0e8b07093
change-id: 20261227-tests-meson-relpath-dddb1cdf9a51

Best regards,
-- 
Adrian Freihofer <adrian.freihofer@siemens.com>


