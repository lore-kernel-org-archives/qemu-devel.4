Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C77606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 00:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaQNbRS3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhcKM-0008Uc-1w; Sat, 26 Dec 2026 19:41:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <baptiste.coudurier@gmail.com>)
 id 1xhbJz-0006bw-TE
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 18:37:10 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <baptiste.coudurier@gmail.com>)
 id 1xhbJy-0007uS-1R
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 18:37:07 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38431138772so5172838eec.1
 for <qemu-devel@nongnu.org>; Sat, 26 Dec 2026 15:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798328224; x=1798933024; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5G8QJe3o4WZENTlWbpnW7QwFUk7YLvht26nPLkwwkPg=;
 b=VaQNbRS3g3y55Ku/oAJTXM7VM8NCZkFue0KMppmFX2vPY8QTq6qQFksGHqHaoHIiEc
 4Oh01wK2vZ9hPWJU5K5MgAqncgtdASjvOhUZRoRKEYXMqkJOIgQfZxy+Ma8CW5QBO3uS
 x7KDsd6KsjJY6nD9uaxtH3Tnb6VYQ88AMDF1VRJE/LR6ANeHEB/YUPs4uuCaQAYWe5It
 aaqwZCpRoee5z8fvk+aLq6v31K7rPboLglD73p8wMF6UQebHesk9Rg1TEeJY+zELulwc
 k6psN/7EAct2UAMvQb8KaXseSk9XuFZ+9F+EaAolOAWRc2At0dtxAV4t3DEAC7qrgZO8
 iwcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798328224; x=1798933024;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5G8QJe3o4WZENTlWbpnW7QwFUk7YLvht26nPLkwwkPg=;
 b=ixQG2ybj3ajLuncLpweoMgoP0crRudOpW0ezCMWWQuL7krA+bsbr4BGNowkAk/FErv
 EXs4AXb4xpX+iozUGbtsXIxrD6I1o9WwQc0i+OE4kg8ZGuGticc+faMI5H24e7kK2MR/
 F8+GjHDC+IfyE/YF5iGPCa5oWeHD3kGoZlMQjrtBkYXiDilOMypVuuyLPpECwvMpbMc5
 SxQHMVRL2V4jxS+1DguW4aXTgN0Rwuk+tZN/35Kf5rbOk3cUvUwHLh79H5bDtY91rpIG
 BuK8IRuaoYezXdTAVkFkc+TxOx62msLpYdi1h9xG7KIzakIVA5IX6V4Lym8djwxEGCvv
 Vk/Q==
X-Gm-Message-State: AB4q+uE6eP8uhbHgmm2FfLKvQ5Go/xpXNBp2q9a2DJSIrzlggmMn7U6G
 j5n7CkUn1mqGxPOdLHED34Z3oUlBpXgX3g+agJN3IUFznfza24JV4NEq9RZlp2+R
X-Gm-Gg: AZFdTZcvFSsEoNfVt5C1PB+xVgSgFKw/RGsCdIpx0IhHyNJmKeEer25StEsBRA2tU7V
 9NQ9uXpo9oMl98Lk2YeHi5rQxPXA/Dmc3vYxc+6G0Zv7hzNr1TdkVB0ZRP62bdqmGijGwj23THt
 FXQJzGmAotZIlf4l14jZRvNHm/dPHE+clbdNw6c7YTU5DP8BS+JPCaePTwc11zDMa7s376+q7S2
 WXC+4WSWObGrxWmNkb17/+iaXdU7EIbQyPdrzx5nMTW34VjRbRXA9RyOYsdSSDjMAZuRjpB0U9q
 X0RkVxNcCjTxV0JgY8smBWksq8z7LqFvVMdVsYR5TEbDOa0gr01FgSnIIRYeasIxJ1st7Y6Gfhl
 ZYxS9OgKAd44dLNKzST2YtkSBRCWpq9xnkgbEZz8dO87/23dsVrjUEXLxcuS5z5OdcrAJTyNL6/
 ECQY829WVbuYSGXF9YPao96jWasO+MrLhpnHLV0myoQGQdwW8LvwaXq8+ZSbnhKON6NBD7hOeAi
 41uyuOTOLi+V2gEgJq4yl5h2CGTFPIFKsNVeeeBAnMEGNFGGnGbisdhJoRUGakKyn1Ei5AWYWXM
 6Fp5ElMGcRRpJ+bF90llPJCBoYEeG26PEA93924l4gCM2E0x19/wuZQC5DXjNpQ+Q3DdITzBleJ
 G52h4ydpgYpeF
X-Received: by 2002:a05:7300:fd13:b0:382:c1cf:163b with SMTP id
 5a478bee46e88-38b27a91a5cmr24652758eec.32.1798328224377; 
 Sat, 26 Dec 2026 15:37:04 -0800 (PST)
Received: from localhost.localdomain ([47.154.24.103])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38bfd67a38asm50989921eec.3.2026.12.26.15.37.03
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 26 Dec 2026 15:37:04 -0800 (PST)
From: Baptiste Coudurier <baptiste.coudurier@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Aleksandar Rikalo <arikalo@gmail.com>,
 Baptiste Coudurier <baptiste.coudurier@gmail.com>
Subject: [PATCH 6/6] tests/tcg/mips64el: Test Loongson MMI and EXT instructions
Date: Sat, 26 Dec 2026 15:35:57 -0800
Message-ID: <20261226233558.17282-7-baptiste.coudurier@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261226233558.17282-1-baptiste.coudurier@gmail.com>
References: <20261226233558.17282-1-baptiste.coudurier@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=baptiste.coudurier@gmail.com; helo=mail-dy1-x132f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 26 Dec 2026 19:41:27 -0500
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check the cases fixed by the previous commits. Use Loongson-3A1000,
since Loongson-3A4000 only runs NaN2008 binaries.

AI-used-for: tests
Signed-off-by: Baptiste Coudurier <baptiste.coudurier@gmail.com>
---
 tests/tcg/mips64el/loongson-insns.c | 116 ++++++++++++++++++++++++++++
 tests/tcg/mips64el/meson.build      |  12 ++-
 2 files changed, 127 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/mips64el/loongson-insns.c

diff --git a/tests/tcg/mips64el/loongson-insns.c b/tests/tcg/mips64el/loongson-insns.c
new file mode 100644
index 0000000000..f2e4c21fa9
--- /dev/null
+++ b/tests/tcg/mips64el/loongson-insns.c
@@ -0,0 +1,116 @@
+/*
+ * Test Loongson MMI and EXT user-mode instructions.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <stdint.h>
+#include "../include/tap.h"
+
+#define MMI_OP(insn)                                            \
+static uint64_t insn(uint64_t fs, uint64_t ft)                  \
+{                                                               \
+    uint64_t fd;                                                \
+                                                                \
+    asm volatile(                                               \
+        "dmtc1 %[fs], $f2\n\t"                                  \
+        "dmtc1 %[ft], $f4\n\t"                                  \
+        #insn " $f6, $f2, $f4\n\t"                              \
+        "dmfc1 %[fd], $f6\n\t"                                  \
+        : [fd] "=r" (fd)                                        \
+        : [fs] "r" (fs), [ft] "r" (ft)                          \
+        : "$f2", "$f4", "$f6");                                 \
+                                                                \
+    return fd;                                                  \
+}
+
+MMI_OP(packushb)
+MMI_OP(psubusb)
+MMI_OP(psubush)
+MMI_OP(pmaxub)
+MMI_OP(pminub)
+MMI_OP(pcmpgtb)
+MMI_OP(pcmpgth)
+MMI_OP(pcmpgtw)
+
+static uint64_t gslwxc1_f0(const void *base, uint64_t index)
+{
+    uint64_t r;
+
+    asm volatile(
+        "dmtc1 $0, $f0\n\t"
+        "gslwxc1 $f0, 0(%[base], %[index])\n\t"
+        "mfc1 %[r], $f0\n\t"
+        : [r] "=r" (r)
+        : [base] "r" (base), [index] "r" (index)
+        : "$f0");
+
+    return r;
+}
+
+static uint64_t gsldxc1_f0(const void *base, uint64_t index)
+{
+    uint64_t r;
+
+    asm volatile(
+        "dmtc1 $0, $f0\n\t"
+        "gsldxc1 $f0, 0(%[base], %[index])\n\t"
+        "dmfc1 %[r], $f0\n\t"
+        : [r] "=r" (r)
+        : [base] "r" (base), [index] "r" (index)
+        : "$f0");
+
+    return r;
+}
+
+static uint64_t gsldx_zero_index(const void *base)
+{
+    uint64_t r;
+
+    asm volatile(
+        "gsldx %[r], 0(%[base], $0)\n\t"
+        : [r] "=r" (r)
+        : [base] "r" (base));
+
+    return r;
+}
+
+int main(void)
+{
+    static const uint64_t mem[2] = { 0, 0x0123456789abcdefull };
+
+    TAP_START();
+
+    /* Unsigned saturation clamps negative values to zero */
+    TAP_CHECK(packushb(0x800000800100ffffull, 0x007fff807fff0001ull) ==
+              0x7f00ff010080ff00ull);
+    TAP_CHECK(psubusb(0x000180ff107f0009ull, 0x01027fff2080ff05ull) ==
+              0x0000010000000004ull);
+    TAP_CHECK(psubush(0x000080000001ffffull, 0x00017fff00020001ull) ==
+              0x000000010000fffeull);
+
+    /* All eight bytes are compared */
+    TAP_CHECK(pmaxub(0x01ff7f8000ff0180ull, 0xff0180ff01007f7full) ==
+              0xffff80ff01ff7f80ull);
+    TAP_CHECK(pminub(0x01ff7f8000ff0180ull, 0xff0180ff01007f7full) ==
+              0x01017f800000017full);
+
+    /* Compares are signed */
+    TAP_CHECK(pcmpgtb(0x7f80ff0001ff8000ull, 0x807f00ff00017f80ull) ==
+              0xff0000ffff0000ffull);
+    TAP_CHECK(pcmpgth(0x7fff8000ffff0000ull, 0x80007fff0000ffffull) ==
+              0xffff00000000ffffull);
+    TAP_CHECK(pcmpgtw(0x7fffffffffffffffull, 0x8000000000000000ull) ==
+              0xffffffff00000000ull);
+    TAP_CHECK(pcmpgtw(0x8000000000000000ull, 0x7fffffffffffffffull) ==
+              0x00000000ffffffffull);
+
+    /* Indexed FP loads into $f0 are not prefetches */
+    TAP_CHECK(gslwxc1_f0(mem, 8) == 0xffffffff89abcdefull);
+    TAP_CHECK(gsldxc1_f0(mem, 8) == 0x0123456789abcdefull);
+
+    /* $zero is a valid index register */
+    TAP_CHECK(gsldx_zero_index(mem + 1) == 0x0123456789abcdefull);
+
+    return tap_done();
+}
diff --git a/tests/tcg/mips64el/meson.build b/tests/tcg/mips64el/meson.build
index a68ceab3b4..8c56d0ba04 100644
--- a/tests/tcg/mips64el/meson.build
+++ b/tests/tcg/mips64el/meson.build
@@ -1,5 +1,15 @@
 subdir('system')
 
+tests = tcg_tests_mips64
+
+tests += {
+  'loongson-insns.c': {
+    'cflags': ['-march=loongson3a'],
+    'qemu_args': ['-cpu', 'Loongson-3A1000'],
+    'protocol': 'tap',
+  },
+}
+
 if 'qemu-mips64el' in emulators
   tcg_tests += {
     'mips64el-linux-user': {
@@ -8,7 +18,7 @@ if 'qemu-mips64el' in emulators
       'folder': 'mips64el',
       'gdb_arch': 'mips64el',
       'qemu': emulators['qemu-mips64el'],
-      'tests': tcg_tests_mips64,
+      'tests': tests,
     }
   }
 
-- 
2.54.0 (Apple Git-157)


