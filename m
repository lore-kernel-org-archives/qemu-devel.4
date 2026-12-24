Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D78606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QRgnRvAc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgegO-0007BI-P4; Thu, 24 Dec 2026 04:00:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iush.wrk@gmail.com>)
 id 1xgegM-00079w-AA
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:00:18 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <iush.wrk@gmail.com>)
 id 1xgegJ-0006yf-Ld
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:00:18 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3bb73409ab1so1797253a91.3
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 01:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798102814; x=1798707614; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gLFV8M89iXg7A2iXAzzJk+V9t6AV+QQdmijpcczx4aw=;
 b=QRgnRvAcHHDxCZDR8orjweByyP9zZAUf0Fmv25loReKzp2K/hCxZ3f9BcuLWDqz2QC
 qRYxjHiaqp2jYSyywnbjpQPG46ijjo9PP0vx3r4Af8eq9Bgr76Q/JMj+Z3aQd94mx60v
 td1eYAfQpazuQMRaqQxQs/CKGYKO+zQYnHDp7pHieTxrbgN0cWZ9+rCAGA3O5tnn0SmY
 m74t7WHmvmv7ACwUmo+ptfO0EzYaUD7oT4yVQFJk3Z1IiQzNLpZDI7YWex6KwvKhwO02
 dwI8FBdEVnIxUTKJzELGSRGu/86Eyuxc81tOWgAkxNkH44SAho1MfvRino1LbGyGh4Tk
 qJig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798102814; x=1798707614;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gLFV8M89iXg7A2iXAzzJk+V9t6AV+QQdmijpcczx4aw=;
 b=BB1MgYlSZUK+4PJpoU7oJrVPOmvYri509bhNOzI9IOzsndTfFAc+KM8fz/NWK0QaLN
 4cAksMUh+8M9XV6dUrZ513+tNH+tMMc7tCf+o/1woJAG6vTSQdz0eTU7QiJPEvUoO7Vz
 z1v8hxxPUZu6NZDQjP4blH/4UlgkXv/+S+FCKr8Jf0/lICC54yMyAmGitlpsjKtFYv0/
 Yl8KDn4yC2KhQHwzEECR8QtJn67rMYHCv2JjTtsfRtJzbJex2FIQWH3ORoxUI8zWvMGG
 tzyLvttlSAl8qrVL0kKuJLgx4qmD//66Muae05B8PP/oRpdduTo0P1XupFvMiu4gFgHE
 zMhw==
X-Gm-Message-State: AB4q+uFlBiWNSG5UyZfRtKbr90zFutZcQmk+GU1hPd1NizwsES/ueGD2
 ZHb1XUppe3nUQ9B14YzuBfh61tDvn99hycXIKxKb6+zxZsmjV4LTIcT9yVc9Sw==
X-Gm-Gg: AZFdTZfwH9b9aLc5G9HcedOFuk6Xv9gBPGypquVp/wKAvT+6RfJbHUCYTJmWk0XWuIW
 j+oVkDC5fc+ljeTOCbIDlT5dQZvpKUf2L6KI8lWeqU1/08vIuwZi5RY/iFnWmw2A8Q7oLRpkxAO
 FidO5lFc6Mb7gXyyVu1X1PbmfV7HqJ0Zzrhd3/FEsYdQ8SRVmroYcLtwbMINcOX0vEca4TxuhOr
 tKCQnzM+ZNP6+AmFAe2MAw1U4CAdDVKA4+wc2L2sbLZgE9nk11nRu7MXTyTm+0jD+YhMuFdEXgE
 ajUDyEAahYvkyI31yx59q2+mdf1au784hmudy7eYW5GjulF+iDW0rt9OEc20PoUuWBkYuKpnPQ8
 tqDd4i4aG/EyEX/dHDBcerZ2K2yhAt0EcE9iEfLw7kkeSmoaT2FqUpWII9Cxy4h0ONscTkSJ4nQ
 bYU4qyQ5hAH1G2cgHqNF11lNUisdH4QLjSDE7zcpEzR+tN6j+uBc6iU7L1Zsd7ORHNc4hQ+WyMj
 iPwRqPU5xPm3apme1miyNObJRg7VtpcP3OonV6FFfWvG1Gf4umifOWH3/t/vCpQkJZE/alNxv1J
 nvEeWL1w8EAj+sngICYU8Uwb3yEtFdWE4Uy9hxrX8LYmRQ2pvNrp5mxouKmtTZ0AE01BRnUDVSz
 w8LeIdrTOyFMlm6xDlCd7C5X3hXvS6EF0HB8b7h3AR3U8t1ENHtMkDyLE+9t0TaRGnR5mFQ==
X-Received: by 2002:a17:90a:2ca2:b0:3bb:dc7f:def2 with SMTP id
 98e67ed59e1d1-3bbdc7fe055mr3755480a91.22.1798102813777; 
 Thu, 24 Dec 2026 01:00:13 -0800 (PST)
Received: from t14.dsi.edu.net ([106.51.251.74])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6a30cf5sm28385437a91.2.2026.12.24.01.00.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 01:00:13 -0800 (PST)
From: ahhyoushh <iush.wrk@gmail.com>
To: qemu-devel@nongnu.org
Cc: richard.henderson@linaro.org, mark.cave-ayland@ilande.co.uk,
 atar4qemu@gmail.com, pbonzini@redhat.com, marcandre.lureau@redhat.com,
 berrange@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 alex.bennee@linaro.org, ahhyoushh <iush.wrk@gmail.com>
Subject: [PATCH v2 2/2] tests/tcg/sparc64: Add FNADD and FNHADD regression
 tests
Date: Thu, 24 Dec 2026 14:29:07 +0530
Message-ID: <20261224085907.3257824-3-iush.wrk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224085907.3257824-1-iush.wrk@gmail.com>
References: <20261224085907.3257824-1-iush.wrk@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=iush.wrk@gmail.com; helo=mail-pj1-x102f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register SPARC64 Linux-user TCG tests in the Meson build system.

Test FNADD and FNHADD in single and double precision under all
four rounding modes. Check result encodings and FSR exception
flags, including signed zeros, NaNs, overflow and underflow.

The test fails on unmodified QEMU and passes with the fix.

AI-used-for: tests
Signed-off-by: ahhyoushh <iush.wrk@gmail.com>
---
 MAINTAINERS                   |   1 +
 meson_options.txt             |   4 +
 scripts/meson-buildoptions.sh |   2 +
 tests/tcg/meson.build         |   1 +
 tests/tcg/sparc64/fnadd.c     | 167 ++++++++++++++++++++++++++++++++++
 tests/tcg/sparc64/meson.build |  21 +++++
 6 files changed, 196 insertions(+)
 create mode 100644 tests/tcg/sparc64/fnadd.c
 create mode 100644 tests/tcg/sparc64/meson.build

diff --git a/MAINTAINERS b/MAINTAINERS
index 0215b232c5..940284db85 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -452,6 +452,7 @@ F: hw/sparc64/
 F: include/hw/sparc/sparc64.h
 F: disas/sparc.c
 F: tests/functional/sparc*/meson.build
+F: tests/tcg/sparc64/
 
 X86 TCG CPUs
 M: Paolo Bonzini <pbonzini@redhat.com>
diff --git a/meson_options.txt b/meson_options.txt
index ada233473e..4e55074978 100644
--- a/meson_options.txt
+++ b/meson_options.txt
@@ -493,6 +493,10 @@ option('tcg_tests_cross_cc_sh4', type: 'string',
        description: 'cc for sh4 tcg tests')
 option('tcg_tests_cross_cflags_sh4', type: 'string',
        description: 'cflags for sh4 tcg tests')
+option('tcg_tests_cross_cc_sparc64', type: 'string',
+       description: 'cc for sparc64 tcg tests')
+option('tcg_tests_cross_cflags_sparc64', type: 'string',
+       description: 'cflags for sparc64 tcg tests')
 option('tcg_tests_cross_cc_tricore', type: 'string',
        description: 'cc for tricore tcg tests')
 option('tcg_tests_cross_cflags_tricore', type: 'string',
diff --git a/scripts/meson-buildoptions.sh b/scripts/meson-buildoptions.sh
index 0f8b56bd7f..0198cbe374 100644
--- a/scripts/meson-buildoptions.sh
+++ b/scripts/meson-buildoptions.sh
@@ -552,6 +552,7 @@ _meson_option_parse() {
     --tcg-tests-cross-cc-riscv64=*) quote_sh "-Dtcg_tests_cross_cc_riscv64=$2" ;;
     --tcg-tests-cross-cc-s390x=*) quote_sh "-Dtcg_tests_cross_cc_s390x=$2" ;;
     --tcg-tests-cross-cc-sh4=*) quote_sh "-Dtcg_tests_cross_cc_sh4=$2" ;;
+    --tcg-tests-cross-cc-sparc64=*) quote_sh "-Dtcg_tests_cross_cc_sparc64=$2" ;;
     --tcg-tests-cross-cc-tricore=*) quote_sh "-Dtcg_tests_cross_cc_tricore=$2" ;;
     --tcg-tests-cross-cc-x86-64=*) quote_sh "-Dtcg_tests_cross_cc_x86_64=$2" ;;
     --tcg-tests-cross-cc-xtensa=*) quote_sh "-Dtcg_tests_cross_cc_xtensa=$2" ;;
@@ -580,6 +581,7 @@ _meson_option_parse() {
     --tcg-tests-cross-cflags-riscv64=*) quote_sh "-Dtcg_tests_cross_cflags_riscv64=$2" ;;
     --tcg-tests-cross-cflags-s390x=*) quote_sh "-Dtcg_tests_cross_cflags_s390x=$2" ;;
     --tcg-tests-cross-cflags-sh4=*) quote_sh "-Dtcg_tests_cross_cflags_sh4=$2" ;;
+    --tcg-tests-cross-cflags-sparc64=*) quote_sh "-Dtcg_tests_cross_cflags_sparc64=$2" ;;
     --tcg-tests-cross-cflags-tricore=*) quote_sh "-Dtcg_tests_cross_cflags_tricore=$2" ;;
     --tcg-tests-cross-cflags-x86-64=*) quote_sh "-Dtcg_tests_cross_cflags_x86_64=$2" ;;
     --tcg-tests-cross-cflags-xtensa=*) quote_sh "-Dtcg_tests_cross_cflags_xtensa=$2" ;;
diff --git a/tests/tcg/meson.build b/tests/tcg/meson.build
index 01c0aaf968..a3089bbd42 100644
--- a/tests/tcg/meson.build
+++ b/tests/tcg/meson.build
@@ -186,6 +186,7 @@ subdir('riscv32')
 subdir('riscv64')
 subdir('s390x')
 subdir('sh4')
+subdir('sparc64')
 subdir('tricore')
 subdir('x86_64')
 subdir('xtensa')
diff --git a/tests/tcg/sparc64/fnadd.c b/tests/tcg/sparc64/fnadd.c
new file mode 100644
index 0000000000..71af6edef0
--- /dev/null
+++ b/tests/tcg/sparc64/fnadd.c
@@ -0,0 +1,167 @@
+/*
+ * Regression test for SPARC FNADD and FNHADD (Oracle SPARC Architecture
+ * 2015, section 8.5.2): negate the exact result before rounding.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <inttypes.h>
+#include <stdint.h>
+#include <stdio.h>
+
+#define NX 0x01
+#define UF 0x04
+#define OF 0x08
+#define NV 0x10
+
+/* FSR.RD, FSR.AEXC, FSR.CEXC */
+#define FSR_MASK UINT64_C(0xc00003ff)
+
+/* FSR.RD order: nearest even, toward zero, +infinity, -infinity. */
+#define ALL(x) { x, x, x, x }
+#define NEG_TIE(even, away) { even, even, even, away }
+#define POS_TIE(even, away) { even, even, away, even }
+#define CANCEL_ZERO(sign) { 0, 0, 0, sign }
+
+struct test_case {
+    uint64_t a, b;
+    uint64_t add[4], half[4];
+    unsigned int add_exceptions, half_exceptions;
+};
+
+static const struct test_case single_tests[] = {
+    /* Positive and negative halfway cases. */
+    { 0x3f800000, 0x33800000,
+      NEG_TIE(0xbf800000, 0xbf800001), NEG_TIE(0xbf000000, 0xbf000001),
+      NX, NX },
+    { 0xbf800000, 0xb3800000,
+      POS_TIE(0x3f800000, 0x3f800001), POS_TIE(0x3f000000, 0x3f000001),
+      NX, NX },
+    /* Same-sign zeros negate; exact cancellation follows FSR.RD. */
+    { 0, 0, ALL(0x80000000), ALL(0x80000000), 0, 0 },
+    { 0x80000000, 0x80000000, ALL(0), ALL(0), 0, 0 },
+    { 0, 0x80000000,
+      CANCEL_ZERO(0x80000000), CANCEL_ZERO(0x80000000), 0, 0 },
+    { 0x3f800000, 0xbf800000,
+      CANCEL_ZERO(0x80000000), CANCEL_ZERO(0x80000000), 0, 0 },
+    /* Halving before rounding prevents overflow. */
+    { 0x7f7fffff, 0x7f7fffff,
+      { 0xff800000, 0xff7fffff, 0xff7fffff, 0xff800000 },
+      ALL(0xff7fffff), OF | NX, 0 },
+    /* Exact subnormal sum, inexact tiny halved result. */
+    { 1, 0, ALL(0x80000001), NEG_TIE(0x80000000, 0x80000001), 0, UF | NX },
+    /* Halved result is tiny before rounding, even when rounded to normal. */
+    { 0x007ffffe, 0x00800001, ALL(0x80ffffff),
+      { 0x80800000, 0x807fffff, 0x807fffff, 0x80800000 }, 0, UF | NX },
+    { 0x7f800000, 0xff800000, ALL(0x7fffffff), ALL(0x7fffffff), NV, NV },
+    { 0x7f800000, 0x7f800000, ALL(0xff800000), ALL(0xff800000), 0, 0 },
+    /* NaN sign and payload are preserved; signalling NaNs are quieted. */
+    { 0xffc00123, 0x3f800000, ALL(0xffc00123), ALL(0xffc00123), 0, 0 },
+    { 0x3f800000, 0xff800123, ALL(0xffc00123), ALL(0xffc00123), NV, NV },
+    { 0xffc00123, 0x7fc00456, ALL(0x7fc00456), ALL(0x7fc00456), 0, 0 },
+    { 0xff800123, 0x7fc00456, ALL(0xffc00123), ALL(0xffc00123), NV, NV },
+};
+
+static const struct test_case double_tests[] = {
+    { 0x3ff0000000000000, 0x3ca0000000000000,
+      NEG_TIE(0xbff0000000000000, 0xbff0000000000001),
+      NEG_TIE(0xbfe0000000000000, 0xbfe0000000000001), NX, NX },
+    { 0xbff0000000000000, 0xbca0000000000000,
+      POS_TIE(0x3ff0000000000000, 0x3ff0000000000001),
+      POS_TIE(0x3fe0000000000000, 0x3fe0000000000001), NX, NX },
+    { 0, 0, ALL(0x8000000000000000), ALL(0x8000000000000000), 0, 0 },
+    { 0x8000000000000000, 0x8000000000000000, ALL(0), ALL(0), 0, 0 },
+    { 0, 0x8000000000000000,
+      CANCEL_ZERO(0x8000000000000000), CANCEL_ZERO(0x8000000000000000),
+      0, 0 },
+    { 0x3ff0000000000000, 0xbff0000000000000,
+      CANCEL_ZERO(0x8000000000000000), CANCEL_ZERO(0x8000000000000000),
+      0, 0 },
+    { 0x7fefffffffffffff, 0x7fefffffffffffff,
+      { 0xfff0000000000000, 0xffefffffffffffff,
+        0xffefffffffffffff, 0xfff0000000000000 },
+      ALL(0xffefffffffffffff), OF | NX, 0 },
+    { 1, 0, ALL(0x8000000000000001),
+      NEG_TIE(0x8000000000000000, 0x8000000000000001), 0, UF | NX },
+    { 0x000ffffffffffffe, 0x0010000000000001, ALL(0x801fffffffffffff),
+      { 0x8010000000000000, 0x800fffffffffffff,
+        0x800fffffffffffff, 0x8010000000000000 }, 0, UF | NX },
+    { 0x7ff0000000000000, 0xfff0000000000000,
+      ALL(0x7fffffffffffffff), ALL(0x7fffffffffffffff), NV, NV },
+    { 0x7ff0000000000000, 0x7ff0000000000000,
+      ALL(0xfff0000000000000), ALL(0xfff0000000000000), 0, 0 },
+    { 0xfff8000000000123, 0x3ff0000000000000,
+      ALL(0xfff8000000000123), ALL(0xfff8000000000123), 0, 0 },
+    { 0x3ff0000000000000, 0xfff0000000000123,
+      ALL(0xfff8000000000123), ALL(0xfff8000000000123), NV, NV },
+    { 0xfff8000000000123, 0x7ff8000000000456,
+      ALL(0x7ff8000000000456), ALL(0x7ff8000000000456), 0, 0 },
+    { 0xfff0000000000123, 0x7ff8000000000456,
+      ALL(0xfff8000000000123), ALL(0xfff8000000000123), NV, NV },
+};
+
+#define DEFINE_OP(name, uint_type, fp_type, constraint)                       \
+    static uint64_t name(uint64_t a, uint64_t b, uint64_t fsr_in,              \
+                         uint64_t *fsr_out)                                  \
+    {                                                                         \
+        union { uint_type i; fp_type f; } x = { .i = a }, y = { .i = b }, r; \
+                                                                              \
+        asm volatile("ldx %2, %%fsr\n\t"                                    \
+                     #name " %3, %4, %0\n\t"                                \
+                     "stx %%fsr, %1"                                         \
+                     : "=" constraint (r.f), "=m"(*fsr_out)                  \
+                     : "m"(fsr_in), constraint (x.f), constraint (y.f));      \
+        return r.i;                                                           \
+    }
+
+DEFINE_OP(fnadds, uint32_t, float, "f")
+DEFINE_OP(fnhadds, uint32_t, float, "f")
+DEFINE_OP(fnaddd, uint64_t, double, "e")
+DEFINE_OP(fnhaddd, uint64_t, double, "e")
+
+typedef uint64_t (*fp_op)(uint64_t, uint64_t, uint64_t, uint64_t *);
+
+static int check(const char *name, fp_op op, const struct test_case *test,
+                 unsigned int rd, uint64_t expected, unsigned int exceptions)
+{
+    uint64_t fsr_in = (uint64_t)rd << 30;
+    uint64_t expected_fsr = fsr_in | (exceptions << 5) | exceptions;
+    uint64_t fsr, result;
+
+    result = op(test->a, test->b, fsr_in, &fsr);
+    fsr &= FSR_MASK;
+    if (result != expected || fsr != expected_fsr) {
+        fprintf(stderr, "%s(0x%016" PRIx64 ", 0x%016" PRIx64 ") RD=%u:\n"
+                "  result 0x%016" PRIx64 " expected 0x%016" PRIx64 "\n"
+                "  FSR    0x%08" PRIx64 " expected 0x%08" PRIx64 "\n",
+                name, test->a, test->b, rd, result, expected, fsr, expected_fsr);
+        return 1;
+    }
+    return 0;
+}
+
+int main(void)
+{
+    unsigned int rd, i;
+    int failed = 0;
+
+    for (rd = 0; rd < 4; rd++) {
+        for (i = 0; i < sizeof(single_tests) / sizeof(single_tests[0]); i++) {
+            const struct test_case *t = &single_tests[i];
+
+            failed |= check("fnadds", fnadds, t, rd,
+                            t->add[rd], t->add_exceptions);
+            failed |= check("fnhadds", fnhadds, t, rd,
+                            t->half[rd], t->half_exceptions);
+        }
+        for (i = 0; i < sizeof(double_tests) / sizeof(double_tests[0]); i++) {
+            const struct test_case *t = &double_tests[i];
+
+            failed |= check("fnaddd", fnaddd, t, rd,
+                            t->add[rd], t->add_exceptions);
+            failed |= check("fnhaddd", fnhaddd, t, rd,
+                            t->half[rd], t->half_exceptions);
+        }
+    }
+    return failed;
+}
diff --git a/tests/tcg/sparc64/meson.build b/tests/tcg/sparc64/meson.build
new file mode 100644
index 0000000000..d15edb0e55
--- /dev/null
+++ b/tests/tcg/sparc64/meson.build
@@ -0,0 +1,21 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+if 'qemu-sparc64' in emulators
+  tcg_tests += {
+    'sparc64-linux-user': {
+      'cc': 'sparc64-linux-gnu-gcc',
+      'cc_dockerfile': 'debian-all-test-cross',
+      'folder': 'sparc64',
+      'gdb_arch': 'sparc:v9',
+      'qemu': emulators['qemu-sparc64'],
+      'tests': [
+        {
+          'fnadd.c': {
+            'cflags': ['-mcpu=niagara3'],
+            'qemu_args': ['-cpu', 'Sun-UltraSparc-T2,+vis3'],
+          },
+        },
+      ],
+    },
+  }
+endif
-- 
2.56.1


