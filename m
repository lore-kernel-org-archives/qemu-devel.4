Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CC7606A683
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Kt/waeMm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjjfs-0000LH-0k; Fri, 01 Jan 2027 15:56:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjfT-0008Ad-Kf
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:56:08 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjfQ-0007U9-O2
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:56:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798836964;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=NUGPjEd1Wti5BfbZPMQeqm9g0Ek38YdMaJf0vQFvnug=;
 b=Kt/waeMmoyhA12UL2EqP1+FnJ9Cu1F35Xa6KIbClGYBFFJ9YWjwYYgE7Mzt4xZj0daPZ+L
 5u4tL6wEy5YfaWU9xx3ah38ufuIcboJ4buEhWP3w3lpkdZBSLsVsNd/9rFX3wqa9qfFtrP
 bJNEF1+VsjwEj07uzF8cBRQg2PbGz9o=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-426-m7rIqsMbO1ariWTVaSy1nw-1; Fri,
 1 Jan 2027 20:56:00 +0000
X-MC-Unique: m7rIqsMbO1ariWTVaSy1nw-1
X-Mimecast-MFC-AGG-ID: m7rIqsMbO1ariWTVaSy1nw_1798836959
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 3617A195608B; Fri,  1 Jan 2027 20:55:59 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 86B371956088; Fri,  1 Jan 2027 20:55:57 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Cc: Paul Galbraith <paul@galbraiths.ca>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: [PULL 24/29] tests/tcg/i386: Add regression test for wrapping 16-bit
 near branches
Date: Fri,  1 Jan 2027 21:55:08 +0100
Message-ID: <20270101205514.2322866-25-pbonzini@redhat.com>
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

From: Paul Galbraith <paul@galbraiths.ca>

Jump from IP 0xFFF0 to IP 0x0020 with a CS base that is not page
aligned, and check that EIP wraps.

Signed-off-by: Paul Galbraith <paul@galbraiths.ca>
Link: https://lore.kernel.org/r/20260926032336.933-3-paul@galbraiths.ca
[rth: Simplfy slightly with ljmpl to pass/fail.
      Put 16-bit code in its own section with labels for
      ease of disassembly via "objdump -d -M i8086 -j .text16"]
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Link: https://lore.kernel.org/r/20260926235620.851099-4-richard.henderson@linaro.org
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 tests/tcg/i386/system/meson.build          |   3 +-
 tests/tcg/i386/system/test-branch-wrap16.S | 101 +++++++++++++++++++++
 2 files changed, 103 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/i386/system/test-branch-wrap16.S

diff --git a/tests/tcg/i386/system/meson.build b/tests/tcg/i386/system/meson.build
index 44e86a12cdd..9db0b3c9d39 100644
--- a/tests/tcg/i386/system/meson.build
+++ b/tests/tcg/i386/system/meson.build
@@ -35,7 +35,8 @@ foreach t: tcg_tests['multiarch-softmmu']['tests']
 endforeach
 
 tests += {
-  'wraparound.S': { 'cflags': cflags, 'qemu_args': ['-m', '4G'] + qemu_def_args }
+  'test-branch-wrap16.S': { 'cflags': cflags, 'qemu_args': qemu_def_args },
+  'wraparound.S': { 'cflags': cflags, 'qemu_args': ['-m', '4G'] + qemu_def_args },
 }
 
 if 'qemu-system-i386' in emulators
diff --git a/tests/tcg/i386/system/test-branch-wrap16.S b/tests/tcg/i386/system/test-branch-wrap16.S
new file mode 100644
index 00000000000..9a64b4c6d04
--- /dev/null
+++ b/tests/tcg/i386/system/test-branch-wrap16.S
@@ -0,0 +1,101 @@
+/*
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * A 16-bit near branch must truncate EIP to 16 bits.
+ *
+ * The test jumps from IP 0xFFF0 to IP 0x0020 in 16-bit code. The jump
+ * crosses 0xFFFF. For correct 16-bit behaviour the CPU should wrap the
+ * target to 0x0020, rather than branching to 0x10020.
+ *
+ * TCG used to skip the wrap when the untruncated target (CS base +
+ * 0x10020) was on the same guest page as the jump. That only happens
+ * when the CS base is not page aligned, so the code segment starts at
+ * a page boundary plus 0x10.
+ */
+
+#define SEL_CODE32   0x08
+#define SEL_CODE16   0x18
+
+        .data
+
+/* 0x08 and 0x10 must match boot.S, which loaded the data selectors */
+        .balign 8
+gdt16:
+        .quad 0
+        .word 0xFFFF, 0
+        .byte 0, 0x9b, 0xCF, 0
+        .word 0xFFFF, 0
+        .byte 0, 0x93, 0xCF, 0
+gdt16_code16:
+        /* 16-bit code, 64 KiB limit; main fills in the base */
+        .word 0xFFFF, 0
+        .byte 0, 0x9b, 0x00, 0
+gdt16_end:
+
+gdtr16:
+        .word gdt16_end - gdt16 - 1
+        .long gdt16
+
+fail_msg:
+        .asciz "FAIL: branch left EIP untruncated\n"
+pass_msg:
+        .asciz "PASS\n"
+
+        .section .text16, "ax"
+        .code16
+
+        /*
+         * Page aligned plus 0x10. A larger alignment breaks the
+         * multiboot load in boot.S.
+         */
+        .balign 0x1000
+        .skip 0x10
+wrap16_cs_base:
+
+        .skip 0x10
+wrap16_target:
+        /* jmp lands here when EIP wraps to 0x0020 */
+        ljmpl $SEL_CODE32, $test_passed
+
+        .org wrap16_cs_base + 0xfff0
+wrap16_entry:
+        /*
+         * The problematic branch, which should wrap EIP:
+         * 16-bit relative 'jmp target', hand-assembled because clang rejects a
+         * rel16 displacement outside [-0x8000, 0x7FFF]. But, in 16-bit code, any
+         * 16-bit displacement is valid. GAS correctly accepts any 16-bit offset.
+         */
+        .byte 0xe9                              /* jmp rel16 opcode */
+        .word wrap16_target - (. + 2)           /* cw: 16-bit offset */
+
+        .org wrap16_cs_base + 0x10020
+wrap16_fail:
+        /* jmp lands here when EIP does not wrap (0x10020) */
+        ljmpl $SEL_CODE32, $test_failed
+
+        .text
+        .code32
+        .globl main
+main:
+        movl $wrap16_cs_base, %eax
+        movw %ax, gdt16_code16 + 2
+        shrl $16, %eax
+        movb %al, gdt16_code16 + 4
+        movb %ah, gdt16_code16 + 7
+        lgdt gdtr16
+
+        ljmpw $SEL_CODE16, $0xFFF0
+
+test_passed:
+        pushl $pass_msg
+        call ml_printf
+        addl $4, %esp
+        xorl %eax, %eax
+        ret
+
+test_failed:
+        pushl $fail_msg
+        call ml_printf
+        addl $8, %esp
+        movl $1, %eax
+        ret
-- 
2.98.0



