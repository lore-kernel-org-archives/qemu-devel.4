Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E1B606A698
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=XfKNSH60
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiJWi-0004F7-Ug; Mon, 28 Dec 2026 17:49:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiJWh-0004Ej-F2
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 17:49:11 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiJWf-0000Na-NM
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 17:49:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798498148; bh=uv9hGSI4QmCuaAxZ4wIpUArNS59HA+yvXSjIq/NnlOU=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=XfKNSH60S8ai3sxj8RKBSTmvdAREuyu2mw1u3QEIoZDqn5afIJZ8V9KkbSlRPSKUX
 YqvLzQiSSvRQZoJ59maAX85jfpEulF1p92k4bYT4U3vN6IPf6XJ7Emrb01ynkSvM3Z
 LiG3BP3y1c/QufEg/t7VvRbwiqAaPxM4CUSz5Ojs=
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 28 Dec 2026 23:49:08 +0100 (CET)
X-EA-Auth: kSziJDuBUk0iG+sJBOiROLsbJAkDlmYCN8/mmdEFMeYuhKR7ftrnIeX1b2dkrHkkJpJrYDJautEp1zpQcjOamQ/fBWYM6/YA
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: "Edgar E . Iglesias" <edgar.iglesias@amd.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Luc Michel <luc.michel@amd.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH v3 2/6] tests/tcg/microblaze: Check reversed halfword loads
Date: Mon, 28 Dec 2026 23:48:53 +0100
Message-ID: <20261228224857.9572-3-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261228224857.9572-1-philmd@mailo.com>
References: <20261228224857.9572-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.15; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Add the MicroBlaze linux-user TCG test setup, for both
endiannesses. Check that LHUR returns the swapped halfword
and does not modify its address register.

AI-used-for: tests
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 MAINTAINERS                         |  1 +
 meson_options.txt                   |  8 ++++++++
 tests/tcg/meson.build               |  1 +
 tests/tcg/microblaze/meson.build    | 18 ++++++++++++++++
 tests/tcg/microblaze/reverse-load.S | 32 +++++++++++++++++++++++++++++
 5 files changed, 60 insertions(+)
 create mode 100644 tests/tcg/microblaze/meson.build
 create mode 100644 tests/tcg/microblaze/reverse-load.S

diff --git a/MAINTAINERS b/MAINTAINERS
index 0215b232c581..f11ff708792c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -317,6 +317,7 @@ F: hw/microblaze/
 F: disas/microblaze.c
 F: tests/docker/dockerfiles/debian-microblaze-cross.d/build-toolchain.sh
 F: tests/functional/microblaze/
+F: tests/tcg/microblaze/
 
 MIPS TCG CPUs
 M: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
diff --git a/meson_options.txt b/meson_options.txt
index ada233473eab..59ef47ffa18c 100644
--- a/meson_options.txt
+++ b/meson_options.txt
@@ -433,6 +433,14 @@ option('tcg_tests_cross_cc_m68k', type: 'string',
        description: 'cc for m68k tcg tests')
 option('tcg_tests_cross_cflags_m68k', type: 'string',
        description: 'cflags for m68k tcg tests')
+option('tcg_tests_cross_cc_microblaze', type: 'string',
+       description: 'cc for microblaze tcg tests')
+option('tcg_tests_cross_cflags_microblaze', type: 'string',
+       description: 'cflags for microblaze tcg tests')
+option('tcg_tests_cross_cc_microblazeel', type: 'string',
+       description: 'cc for microblazeel tcg tests')
+option('tcg_tests_cross_cflags_microblazeel', type: 'string',
+       description: 'cflags for microblazeel tcg tests')
 option('tcg_tests_cross_cc_mips', type: 'string',
        description: 'cc for mips tcg tests')
 option('tcg_tests_cross_cflags_mips', type: 'string',
diff --git a/tests/tcg/meson.build b/tests/tcg/meson.build
index 01c0aaf96857..befd2fed29c9 100644
--- a/tests/tcg/meson.build
+++ b/tests/tcg/meson.build
@@ -175,6 +175,7 @@ subdir('hppa')
 subdir('i386')
 subdir('loongarch64')
 subdir('m68k')
+subdir('microblaze')
 subdir('mips')
 subdir('mipsel')
 subdir('mips64')
diff --git a/tests/tcg/microblaze/meson.build b/tests/tcg/microblaze/meson.build
new file mode 100644
index 000000000000..14e16cecb55d
--- /dev/null
+++ b/tests/tcg/microblaze/meson.build
@@ -0,0 +1,18 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+foreach endian, arch : {'big': 'microblaze', 'little': 'microblazeel'}
+  if 'qemu-' + arch in emulators
+    tcg_tests += {
+      arch + '-linux-user': {
+        'cc': 'microblaze-linux-musl-gcc',
+        'cc_alt': [arch + '-linux-gnu-gcc'],
+        'folder': 'microblaze',
+        'gdb_arch': 'microblaze',
+        'qemu': emulators['qemu-' + arch],
+        'tests': [{
+          'reverse-load.S': {'cflags': ['-nostdlib', '-m' + endian + '-endian']},
+        }],
+      },
+    }
+  endif
+endforeach
diff --git a/tests/tcg/microblaze/reverse-load.S b/tests/tcg/microblaze/reverse-load.S
new file mode 100644
index 000000000000..3af06c5145ca
--- /dev/null
+++ b/tests/tcg/microblaze/reverse-load.S
@@ -0,0 +1,32 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+    .text
+    .globl _start
+_start:
+    addik   r3, r0, data
+    addik   r4, r3, 0
+    addik   r5, r0, 1
+
+    /* The reversed load selects the other halfword without changing r3. */
+    lhur    r7, r3, r0
+    xor     r6, r3, r4
+    bnei    r6, exit
+    xori    r6, r7, 0x7856
+    bnei    r6, exit
+
+    /* Neither ordinary addressing mode should reverse the address. */
+    lhu     r7, r3, r0
+    xori    r6, r7, 0x1234
+    bnei    r6, exit
+    lhui    r7, r3, 0
+    xori    r6, r7, 0x1234
+    bnei    r6, exit
+    addik   r5, r0, 0
+exit:
+    addik   r12, r0, 1
+    brki    r14, 8
+
+    .section .rodata
+    .balign 4
+data:
+    .short  0x1234, 0x5678
-- 
2.55.0




