Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDC5606A339
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z3RH23L3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg3gY-0006Ue-HU; Tue, 22 Dec 2026 12:30:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eashurov@redhat.com>)
 id 1xg3gV-0006UV-SG
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:29:59 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eashurov@redhat.com>)
 id 1xg3gT-0002Ay-OX
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:29:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797960597;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Bhr3EcNHRYyTdQfmTFTBGIg2wTCp8b5iG9J24ScXWjA=;
 b=Z3RH23L3v7uML/2BUpwAzw9h1kZeTjNhvwPR5xBE42o5p8xpk3N0YkCfsBZXujnxmQqQK1
 XLkLpnd8JWR6QchcEAaiURK5poVJVehs3qjC5fuIal3w6IhrkKhem8wl0/yCcp/lp7AVl0
 8AynGYI9LIOquAo7+kaA8BydI6KGlbQ=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-98-qkj3K2BbPAOCPKAfpEsUog-1; Tue,
 22 Dec 2026 17:29:55 +0000
X-MC-Unique: qkj3K2BbPAOCPKAfpEsUog-1
X-Mimecast-MFC-AGG-ID: qkj3K2BbPAOCPKAfpEsUog_1797960594
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 173A11800356; Tue, 22 Dec 2026 17:29:54 +0000 (UTC)
Received: from eashurov-thinkpadx1carbongen12.raanaii.csb (unknown
 [10.44.32.5])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 124C930002D3; Tue, 22 Dec 2026 17:29:49 +0000 (UTC)
From: Elizabeth Ashurov <eashurov@redhat.com>
To: qemu-devel@nongnu.org
Cc: pbonzini@redhat.com, kkostiuk@redhat.com, yvugenfi@redhat.com,
 marcandre.lureau@redhat.com, berrange@redhat.com, jsnow@redhat.com,
 peter.maydell@linaro.org, mchehab+huawei@kernel.org,
 pierrick.bouvier@oss.qualcomm.com, crosa@redhat.com,
 Elizabeth Ashurov <eashurov@redhat.com>
Subject: [PATCH v2 2/4] scripts: Convert hxtool to Python
Date: Tue, 22 Dec 2026 19:29:18 +0200
Message-ID: <20261222172920.293147-3-eashurov@redhat.com>
In-Reply-To: <20261222172920.293147-1-eashurov@redhat.com>
References: <20261222172920.293147-1-eashurov@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eashurov@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the shell-based header generator with Python to support
native Windows builds. Keep the -h option and normalize CRLF
line endings.

Name the new script hx-to-header.py to avoid a naming conflict
with the Sphinx hxtool extension.

Update the Meson build rules and developer documentation.

Signed-off-by: Elizabeth Ashurov <eashurov@redhat.com>
---
 docs/devel/docs.rst     |  4 +--
 meson.build             |  4 +--
 scripts/hx-to-header.py | 51 ++++++++++++++++++++++++++++++++++++
 scripts/hxtool          | 57 -----------------------------------------
 4 files changed, 55 insertions(+), 61 deletions(-)
 create mode 100644 scripts/hx-to-header.py
 delete mode 100755 scripts/hxtool

diff --git a/docs/devel/docs.rst b/docs/devel/docs.rst
index 7fe7e44429..4242241b14 100644
--- a/docs/devel/docs.rst
+++ b/docs/devel/docs.rst
@@ -14,8 +14,8 @@ The documentation for QEMU command line options and Human Monitor Protocol
 (HMP) commands is written in files with the ``.hx`` suffix. These
 are processed in two ways:
 
- * ``scripts/hxtool`` creates C header files from them, which are included
-   in QEMU to do things like handle the ``--help`` option output
+ * ``scripts/hx-to-header.py`` creates C header files from them, which are
+   included in QEMU to do things like handle the ``--help`` option output
  * a Sphinx extension in ``docs/sphinx/hxtool.py`` generates rST output
    to be included in the HTML or manpage documentation
 
diff --git a/meson.build b/meson.build
index de02fe207f..0addd66365 100644
--- a/meson.build
+++ b/meson.build
@@ -3514,7 +3514,6 @@ run = configure_file(input: 'run.in',
                      configuration: run_config)
 run_command('chmod', 'a+x', run, check: true)
 
-hxtool = find_program('scripts/hxtool')
 shaderinclude = find_program('scripts/shaderinclude.py')
 qapi_gen = find_program('scripts/qapi-gen.py')
 qapi_gen_depends = [ meson.current_source_dir() / 'scripts/qapi/__init__.py',
@@ -3588,7 +3587,8 @@ foreach d : hx_headers
                 input: files(d[0]),
                 output: d[1],
                 capture: true,
-                command: [hxtool, '-h', '@INPUT0@'])
+                command: [find_program('scripts/hx-to-header.py'),
+                          '-h', '@INPUT0@'])
 endforeach
 genh += hxdep
 
diff --git a/scripts/hx-to-header.py b/scripts/hx-to-header.py
new file mode 100644
index 0000000000..5186c49ee6
--- /dev/null
+++ b/scripts/hx-to-header.py
@@ -0,0 +1,51 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+import sys
+
+
+def hxtoh(source):
+    in_rst = False
+    seen_name = False
+
+    for line in source:
+        if line.startswith('HXCOMM'):
+            continue
+        if line.startswith('SRST'):
+            if in_rst:
+                raise SystemExit('Error: SRST inside another RST')
+            seen_name = False
+            in_rst = True
+            continue
+        if line.startswith('ERST'):
+            if not in_rst:
+                raise SystemExit('Error: ERST already outside RST')
+            in_rst = False
+            continue
+
+        # HMP entries need an intervening documentation block.
+        if line.lstrip().startswith('.name'):
+            if seen_name:
+                raise SystemExit(
+                    'Error: Seen another .name, maybe missing docs?'
+                )
+            seen_name = True
+        if not in_rst:
+            print(line, end='')
+
+
+def main():
+    if len(sys.argv) < 3:
+        print(f'Usage: {sys.argv[0]} -h FILE', file=sys.stderr)
+        return 2
+
+    if sys.argv[1] != '-h':
+        return 1
+
+    with open(sys.argv[2], 'r', encoding='utf-8') as source:
+        hxtoh(source)
+    return 0
+
+
+if __name__ == '__main__':
+    sys.exit(main())
diff --git a/scripts/hxtool b/scripts/hxtool
deleted file mode 100755
index 617a694eaf..0000000000
--- a/scripts/hxtool
+++ /dev/null
@@ -1,57 +0,0 @@
-#!/bin/sh
-
-print_if_not_rst()
-{
-    test $in_rst -eq 0 && printf "%s\n" "$str"
-}
-
-hxtoh()
-{
-    in_rst=0
-    # .name for HMP
-    seen_name=0
-    while read -r str; do
-        case $str in
-            HXCOMM*)
-            ;;
-            SRST*)
-              if [ $in_rst -eq 1 ]
-              then
-                echo "Error: SRST inside another RST" >&2
-                exit 1
-              fi
-              # consume the name
-              seen_name=0
-              in_rst=1
-            ;;
-            ERST*)
-              if [ $in_rst -eq 0 ]
-              then
-                echo "Error: ERST already outside RST" >&2
-                exit 1
-              fi
-              in_rst=0
-            ;;
-            # Note the space at the start - we need to exclude something.name
-            ( .name*)
-              if [ $seen_name -eq 1 ]
-              then
-                echo "Error: Seen another .name, maybe missing docs?" >&2
-                exit 1
-              fi
-              seen_name=1
-              print_if_not_rst
-            ;;
-            *)
-            print_if_not_rst
-            ;;
-        esac
-    done
-}
-
-case "$1" in
-"-h") hxtoh ;;
-*) exit 1 ;;
-esac < "$2"
-
-exit 0
-- 
2.55.0


