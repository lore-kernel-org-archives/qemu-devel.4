Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0505B606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=shadow.mov header.i=@shadow.mov header.a=rsa-sha256 header.s=default header.b=gV9PXaLy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgNsj-0001SA-DY; Wed, 23 Dec 2026 10:03:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <me@shadow.mov>) id 1xgNi3-0004fo-HH
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 09:52:55 -0500
Received: from [115.124.28.62] (helo=out28-62.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <me@shadow.mov>) id 1xgNhz-0003Ub-Qu
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 09:52:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shadow.mov; s=default;
 t=1798037441; h=From:To:Subject:Date:Message-ID:MIME-Version;
 bh=Bb1NYSZ1LRjb4Di0quINZPmzVJo8IaMWc+/d4k7kkO8=;
 b=gV9PXaLynkX80J82qu1KYnYtE7N8nS+cbexQQU4eBPgtNi5fc+VJEUmFeTY7IEiov4n+N4v9T3+K8LRNVOzAqo4/fPWHiyy13g5Fcq3+FZ7kkMItaCauqq1u9uDja2qONIR6lUljZkljyMS5SwcN+OGjC1xlL3ORJxTD0jiIRGDKXWsHyMaBZhnjjKmMTzcVDYslyUqtIGvGeabUzfwZ1/z0+Rx2RTWXIjoLN6WB0NJB/7ObyOLon1YoZ74Yy+s1fBv1Ccw9F05VcKvb5sBA2BeHNftmy/LPO1IL/FRYMU0TBKDzjrxp5qWD58DLOU/kQJM175PYCxryu2/s0rvlFw==
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07452814|-1; CH=green;
 DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.00292428-0.000228798-0.996847;
 FP=16486373308300264650|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033045038069; MF=me@shadow.mov; NM=1; PH=DS; RN=2;
 RT=2; SR=0; TI=SMTPD_---.kUYlsQ3_1798037128; 
Received: from shadow.mov(mailfrom:me@shadow.mov
 fp:SMTPD_---.kUYlsQ3_1798037128 cluster:ay29) by smtp.aliyun-inc.com;
 Wed, 23 Dec 2026 22:45:28 +0800
From: ShadowMov <me@shadow.mov>
To: qemu-devel@nongnu.org
Cc: pbonzini@redhat.com
Subject: [PATCH 2/2] tests/tcg/i386/system: add regression test for TLB
 flushing on SMM entry
Date: Wed, 23 Dec 2026 22:45:11 +0800
Message-ID: <20261223143435.18141-3-me@shadow.mov>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223143435.18141-1-me@shadow.mov>
References: <20261223143435.18141-1-me@shadow.mov>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.28.62 (deferred)
Received-SPF: pass client-ip=115.124.28.62; envelope-from=me@shadow.mov;
 helo=out28-62.mail.aliyun.com
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 23 Dec 2026 10:03:28 -0500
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
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a test case that writes to VGA RAM and triggers an SMI in real mode.
In this case 0xffff is written to offset 0x8000 in VGA RAM to check
whether the SMI handler from SMRAM will be fetched.
If a stale TLB entry is used, the CPU fetches 0xffff from VGA RAM and
raises #UD.

AI-used-for: tests
Signed-off-by: ShadowMov <me@shadow.mov>
---
 tests/tcg/i386/system/meson.build   | 10 ++++++
 tests/tcg/i386/system/smm-tlb.S     | 50 +++++++++++++++++++++++++++++
 tests/tcg/x86_64/system/meson.build |  1 +
 3 files changed, 61 insertions(+)
 create mode 100644 tests/tcg/i386/system/smm-tlb.S

diff --git a/tests/tcg/i386/system/meson.build b/tests/tcg/i386/system/meson.build
index 44e86a1..839a865 100644
--- a/tests/tcg/i386/system/meson.build
+++ b/tests/tcg/i386/system/meson.build
@@ -34,7 +34,17 @@ foreach t: tcg_tests['multiarch-softmmu']['tests']
   endforeach
 endforeach
 
+# Boot directly in real mode on both x86 targets.
+x86_smm_tlb = {
+  'cflags': ['-nostdlib', '-Wl,--oformat=binary,--build-id=none'],
+  'qemu_args': ['-machine', 'pc,smm=on', '-accel', 'tcg', '-display', 'none',
+                '-nic', 'none', '-vga', 'std',
+                '-device', 'isa-debug-exit,iobase=0xf4,iosize=0x4',
+                '-snapshot', '-hda'],
+}
+
 tests += {
+  'smm-tlb.S': x86_smm_tlb,
   'wraparound.S': { 'cflags': cflags, 'qemu_args': ['-m', '4G'] + qemu_def_args }
 }
 
diff --git a/tests/tcg/i386/system/smm-tlb.S b/tests/tcg/i386/system/smm-tlb.S
new file mode 100644
index 0000000..d13afd9
--- /dev/null
+++ b/tests/tcg/i386/system/smm-tlb.S
@@ -0,0 +1,50 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * SeaBIOS sets SMBASE to 0xa0000.  In real mode the VGA window and
+ * the SMI entry point share a linear address and a TCG MMU index.
+ */
+        .code16
+        .text
+        .globl _start
+_start:
+        cli
+        xorw    %ax, %ax
+        movw    %ax, %ss
+        movw    $0x7c00, %sp
+        movw    $0x13, %ax
+        int     $0x10                   /* VGA mode 13h */
+
+        /* A stale VGA fetch decodes ff ff as #UD.  Fail without looping. */
+        cli
+        xorw    %ax, %ax
+        movw    %ax, %ds
+        movw    $(0x7c00 + fail - _start), 6 * 4
+        movw    %ax, 6 * 4 + 2
+
+        movl    $0x34, %ecx             /* MSR_SMI_COUNT */
+        rdmsr
+        movl    %eax, %ebx
+        movw    $0xa000, %ax
+        movw    %ax, %es
+        movw    $0xffff, %es:0x8000     /* Cache the normal VGA mapping. */
+        xorb    %al, %al
+        outb    %al, $0xb2              /* Trigger an SMI via PIIX4 APMC. */
+
+        /* An ignored APMC write must not count as success. */
+        rdmsr
+        cmpl    %ebx, %eax
+        je      fail
+        cmpw    $0xffff, %es:0x8000     /* Back in the normal address space. */
+        jne     fail
+
+        movw    $0x604, %dx             /* ACPI poweroff */
+        movw    $0x2000, %ax
+        outw    %ax, %dx
+        hlt
+fail:
+        movb    $1, %al
+        outb    %al, $0xf4              /* isa-debug-exit */
+        hlt
+
+        .org    510
+        .word   0xaa55
diff --git a/tests/tcg/x86_64/system/meson.build b/tests/tcg/x86_64/system/meson.build
index 46a35d2..ac37c33 100644
--- a/tests/tcg/x86_64/system/meson.build
+++ b/tests/tcg/x86_64/system/meson.build
@@ -36,6 +36,7 @@ foreach t: tcg_tests['multiarch-softmmu']['tests']
 endforeach
 
 tests += {
+  '../../i386/system/smm-tlb.S': x86_smm_tlb,
   'patch-target.c': {
     'cflags': cflags,
     'qemu_args': qemu_def_args,
-- 
2.54.0 (Apple Git-157)


