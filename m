Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4EC606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=biM1eY3P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjjfE-0007sa-Ji; Fri, 01 Jan 2027 15:55:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjfD-0007s6-5o
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:51 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjfB-0005cF-DS
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798836948;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=JUlFLDkzBwCSQp8GjkOzCtHwIuSX2SsgqvbhpafCBXc=;
 b=biM1eY3P6R2VrU4wH0jiJLYby8gEbaGiXlUw1CYyPfKSjBzNion+G+49YA0RRtWgb5ksMI
 KxeUd/dqqD2BXQu8SzmA5mM2u0+2JgF9RMWanxzHoB4s7s2FNPTzrbeNi5xKJpIhWExB9Z
 0dMAFm6dBs5wKJExcbk/bsUlMq04LoM=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-173-pbJglYT3OG-0iDc-X8PRQg-1; Fri,
 1 Jan 2027 20:55:46 +0000
X-MC-Unique: pbJglYT3OG-0iDc-X8PRQg-1
X-Mimecast-MFC-AGG-ID: pbJglYT3OG-0iDc-X8PRQg_1798836946
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1F97D195608B
 for <qemu-devel@nongnu.org>; Fri,  1 Jan 2027 20:55:46 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 0A8321956088; Fri,  1 Jan 2027 20:55:44 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Cc: Elizabeth Ashurov <eashurov@redhat.com>
Subject: [PULL 16/29] scripts: Convert make-config-poison to Python
Date: Fri,  1 Jan 2027 21:55:00 +0100
Message-ID: <20270101205514.2322866-17-pbonzini@redhat.com>
In-Reply-To: <20270101205514.2322866-1-pbonzini@redhat.com>
References: <20270101205514.2322866-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Elizabeth Ashurov <eashurov@redhat.com>

Replace the shell script with Python to remove the dependency on
sh, sed, and sort for native Windows builds.

Preserve the existing exclusions and generate a sorted, unique
list of poisoned identifiers.

Signed-off-by: Elizabeth Ashurov <eashurov@redhat.com>
Link: https://lore.kernel.org/r/20261222172920.293147-2-eashurov@redhat.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 meson.build                   |  2 +-
 scripts/make-config-poison.py | 33 +++++++++++++++++++++++++++++++++
 scripts/make-config-poison.sh | 19 -------------------
 3 files changed, 34 insertions(+), 20 deletions(-)
 create mode 100644 scripts/make-config-poison.py
 delete mode 100755 scripts/make-config-poison.sh

diff --git a/meson.build b/meson.build
index 1ecdaf4408e..2c851868497 100644
--- a/meson.build
+++ b/meson.build
@@ -3453,7 +3453,7 @@ genh += custom_target('config-poison.h',
                       input: [target_configs_h],
                       output: 'config-poison.h',
                       capture: true,
-                      command: [find_program('scripts/make-config-poison.sh'),
+                      command: [find_program('scripts/make-config-poison.py'),
                                 target_configs_h])
 
 if fdt_required.length() > 0
diff --git a/scripts/make-config-poison.py b/scripts/make-config-poison.py
new file mode 100644
index 00000000000..0ef77c52d92
--- /dev/null
+++ b/scripts/make-config-poison.py
@@ -0,0 +1,33 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+import sys
+
+
+# These config switches are handled separately.
+EXCLUDED = {
+    'CONFIG_TCG',
+    'CONFIG_USER_ONLY',
+    'CONFIG_SOFTMMU',
+    'TARGET_NOT_USING_LEGACY_LDST_PHYS_API',
+    'TARGET_NOT_USING_LEGACY_NATIVE_ENDIAN_API',
+}
+
+
+def main():
+    define = '#define '
+    identifiers = set()
+    for filename in sys.argv[1:]:
+        with open(filename, 'r', encoding='utf-8') as header:
+            for line in header:
+                if line.startswith(define):
+                    definition = line.split()[1]
+                    if definition not in EXCLUDED:
+                        identifiers.add(definition)
+
+    for identifier in sorted(identifiers):
+        print(f'#pragma GCC poison {identifier}')
+
+
+if __name__ == '__main__':
+    main()
diff --git a/scripts/make-config-poison.sh b/scripts/make-config-poison.sh
deleted file mode 100755
index b4d61e8bc9e..00000000000
--- a/scripts/make-config-poison.sh
+++ /dev/null
@@ -1,19 +0,0 @@
-#! /bin/sh
-
-if test $# = 0; then
-  exit 0
-fi
-
-# Create list of config switches that should be poisoned in common code,
-# but filter out several which are handled manually.
-exec sed -n \
-  -e' /CONFIG_TCG/d' \
-  -e '/CONFIG_USER_ONLY/d' \
-  -e '/CONFIG_SOFTMMU/d' \
-  -e '/TARGET_NOT_USING_LEGACY_LDST_PHYS_API/d' \
-  -e '/TARGET_NOT_USING_LEGACY_NATIVE_ENDIAN_API/d' \
-  -e '/^#define / {' \
-  -e    's///' \
-  -e    's/ .*//' \
-  -e    's/^/#pragma GCC poison /p' \
-  -e '}' "$@" | sort -u
-- 
2.98.0



