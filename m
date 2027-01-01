Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E88606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:57:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iYrVS4ZU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjjfH-0007uV-Kb; Fri, 01 Jan 2027 15:55:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjfG-0007tS-1s
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjfE-0005tv-BE
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798836951;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ink/QKC5WfQnyaeo91tbyYmvVNC/t+aUEerXMidkAic=;
 b=iYrVS4ZUkG7iyXF6s1Sm59lUm9/WCKkYoOtaKnsvCU4x3aE0dGMkLDhqag3wMU2FzwX76Z
 K2d4Y+VIFefLcsDCRpRMpH2J1nNrLWdu0dhsKHhDb+YfF2iqbIdzqcNvxZt6AEAhHwJRMm
 mBS95QNCJdzmyLzixLufraKzgyjWLIc=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-128-dgOkenwkNg2vIxdNiLNlfw-1; Fri,
 1 Jan 2027 20:55:49 +0000
X-MC-Unique: dgOkenwkNg2vIxdNiLNlfw-1
X-Mimecast-MFC-AGG-ID: dgOkenwkNg2vIxdNiLNlfw_1798836948
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C621A195608F
 for <qemu-devel@nongnu.org>; Fri,  1 Jan 2027 20:55:48 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id C840D1956088; Fri,  1 Jan 2027 20:55:47 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Cc: Elizabeth Ashurov <eashurov@redhat.com>
Subject: [PULL 18/29] scripts: Convert qemu-version to Python
Date: Fri,  1 Jan 2027 21:55:02 +0100
Message-ID: <20270101205514.2322866-19-pbonzini@redhat.com>
In-Reply-To: <20270101205514.2322866-1-pbonzini@redhat.com>
References: <20270101205514.2322866-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Elizabeth Ashurov <eashurov@redhat.com>

Replace qemu-version.sh with Python to remove the shell dependency
for native Windows builds. Preserve the package version and Git
version lookup.

Signed-off-by: Elizabeth Ashurov <eashurov@redhat.com>
Link: https://lore.kernel.org/r/20261222172920.293147-4-eashurov@redhat.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 meson.build             |  2 +-
 scripts/qemu-version.py | 36 ++++++++++++++++++++++++++++++++++++
 scripts/qemu-version.sh | 25 -------------------------
 3 files changed, 37 insertions(+), 26 deletions(-)
 create mode 100644 scripts/qemu-version.py
 delete mode 100755 scripts/qemu-version.sh

diff --git a/meson.build b/meson.build
index e2ca4ce6b7d..969fa233253 100644
--- a/meson.build
+++ b/meson.build
@@ -3549,7 +3549,7 @@ tracetool_depends = files(
   'scripts/tracetool/__init__.py',
 )
 
-qemu_version_cmd = [find_program('scripts/qemu-version.sh'),
+qemu_version_cmd = [find_program('scripts/qemu-version.py'),
                     meson.current_source_dir(),
                     get_option('pkgversion'), meson.project_version()]
 qemu_version = custom_target('qemu-version.h',
diff --git a/scripts/qemu-version.py b/scripts/qemu-version.py
new file mode 100644
index 00000000000..9a03df12010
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
index 3f6e7e6d41d..00000000000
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
2.98.0



