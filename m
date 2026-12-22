Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE80606A337
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iWXVOUvi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg3gv-0006ln-PJ; Tue, 22 Dec 2026 12:30:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eashurov@redhat.com>)
 id 1xg3gd-0006Yg-Aq
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:30:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eashurov@redhat.com>)
 id 1xg3gb-0002xM-GT
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:30:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797960604;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=PJkgMmiAA8Yj32VDfWGo4ruR30PexbewXUf0vUMNwiU=;
 b=iWXVOUviTrB51n1ZBBged+xyLHzyoua//41niImNKAtz5CDuSBq/pPz/IZH+t+kljekwan
 pcL2cBmzNmWW3I87Z3YZ12x5p7W98KmEgTTPAW9+lZc1tayozzoYkFg2xEMsHAdW0gquly
 SaIXEHvFglwP7womVJEFJcZ112jq4Ao=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-582-XHIGzNAvOaOHwELhS3uaSQ-1; Tue,
 22 Dec 2026 17:30:00 +0000
X-MC-Unique: XHIGzNAvOaOHwELhS3uaSQ-1
X-Mimecast-MFC-AGG-ID: XHIGzNAvOaOHwELhS3uaSQ_1797960599
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A5CDB19560BB; Tue, 22 Dec 2026 17:29:59 +0000 (UTC)
Received: from eashurov-thinkpadx1carbongen12.raanaii.csb (unknown
 [10.44.32.5])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7497E30002D3; Tue, 22 Dec 2026 17:29:55 +0000 (UTC)
From: Elizabeth Ashurov <eashurov@redhat.com>
To: qemu-devel@nongnu.org
Cc: pbonzini@redhat.com, kkostiuk@redhat.com, yvugenfi@redhat.com,
 marcandre.lureau@redhat.com, berrange@redhat.com, jsnow@redhat.com,
 peter.maydell@linaro.org, mchehab+huawei@kernel.org,
 pierrick.bouvier@oss.qualcomm.com, crosa@redhat.com,
 Elizabeth Ashurov <eashurov@redhat.com>
Subject: [PATCH v2 3/4] scripts: Convert qemu-version to Python
Date: Tue, 22 Dec 2026 19:29:19 +0200
Message-ID: <20261222172920.293147-4-eashurov@redhat.com>
In-Reply-To: <20261222172920.293147-1-eashurov@redhat.com>
References: <20261222172920.293147-1-eashurov@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eashurov@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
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

Replace qemu-version.sh with Python to remove the shell dependency
for native Windows builds. Preserve the package version and Git
version lookup.

Signed-off-by: Elizabeth Ashurov <eashurov@redhat.com>
---
 meson.build             |  2 +-
 scripts/qemu-version.py | 36 ++++++++++++++++++++++++++++++++++++
 scripts/qemu-version.sh | 25 -------------------------
 3 files changed, 37 insertions(+), 26 deletions(-)
 create mode 100644 scripts/qemu-version.py
 delete mode 100755 scripts/qemu-version.sh

diff --git a/meson.build b/meson.build
index 0addd66365..0e72ff365c 100644
--- a/meson.build
+++ b/meson.build
@@ -3560,7 +3560,7 @@ tracetool_depends = files(
   'scripts/tracetool/__init__.py',
 )
 
-qemu_version_cmd = [find_program('scripts/qemu-version.sh'),
+qemu_version_cmd = [find_program('scripts/qemu-version.py'),
                     meson.current_source_dir(),
                     get_option('pkgversion'), meson.project_version()]
 qemu_version = custom_target('qemu-version.h',
diff --git a/scripts/qemu-version.py b/scripts/qemu-version.py
new file mode 100644
index 0000000000..9a03df1201
--- /dev/null
+++ b/scripts/qemu-version.py
@@ -0,0 +1,36 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+from pathlib import Path
+import subprocess
+import sys
+
+
+def git_describe(source_dir):
+    if not (Path(source_dir) / '.git').exists():
+        return ''
+
+    try:
+        result = subprocess.run(
+            ['git', 'describe', '--match', 'v*', '--dirty'],
+            cwd=source_dir, stdout=subprocess.PIPE, text=True, check=False,
+        )
+    except OSError:
+        return ''
+
+    return result.stdout.rstrip('\n')
+
+
+def main():
+    source_dir, pkgversion, version = sys.argv[1:]
+    pkgversion = pkgversion or git_describe(source_dir)
+    fullversion = version
+    if pkgversion:
+        fullversion += f' ({pkgversion})'
+
+    print(f'#define QEMU_PKGVERSION "{pkgversion}"')
+    print(f'#define QEMU_FULL_VERSION "{fullversion}"')
+
+
+if __name__ == '__main__':
+    main()
diff --git a/scripts/qemu-version.sh b/scripts/qemu-version.sh
deleted file mode 100755
index 3f6e7e6d41..0000000000
--- a/scripts/qemu-version.sh
+++ /dev/null
@@ -1,25 +0,0 @@
-#!/bin/sh
-
-set -eu
-
-dir="$1"
-pkgversion="$2"
-version="$3"
-
-if [ -z "$pkgversion" ]; then
-    cd "$dir"
-    if [ -e .git ]; then
-        pkgversion=$(git describe --match 'v*' --dirty) || :
-    fi
-fi
-
-if [ -n "$pkgversion" ]; then
-    fullversion="$version ($pkgversion)"
-else
-    fullversion="$version"
-fi
-
-cat <<EOF
-#define QEMU_PKGVERSION "$pkgversion"
-#define QEMU_FULL_VERSION "$fullversion"
-EOF
-- 
2.55.0


