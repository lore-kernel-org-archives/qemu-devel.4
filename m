Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32BB606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 03:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhW5JfXh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xikpy-0000On-Hn; Tue, 29 Dec 2026 22:58:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jcmvbkbc@gmail.com>)
 id 1xikpx-0000O3-Ea
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 22:58:53 -0500
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jcmvbkbc@gmail.com>)
 id 1xikpv-0003zV-Mf
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 22:58:53 -0500
Received: by mail-dl1-x1236.google.com with SMTP id
 a92af1059eb24-1aefd1bf74aso6610583c88.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 19:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798603130; x=1799207930; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8w/SsqW5qc7RvWLwF2gaZSm8NV4BRwcwrY1Yczm1xcA=;
 b=KhW5JfXhfxO4oB181YYVERdVq6yh9AJWDj4Oc/p5UO34DQ+0PWmmhtzoR2xUZHh5eP
 qumZnwazU5mU831PvlOsrESjOFA+sG8J7BrfFOpz1AR4LhOeJhYl8+AbVJOs6hU2bwJC
 fFeNICbp6sPV/70eAP3dKNrrfMAmCyeG/yyUwM1q8xKix0gbT/EY/kJm9NdO61gva65j
 GKMowSs9kEJCmofEAN+fOdyU1XlggJ0qOQtLgDEqU2bByLVUZ43piIjrJWUKojoLReV+
 SbF5jM/ihJYUuidH/TldKk8elkj67Cyv+hm3CD8PlFA8ZjBZUweUz2ainxTm1esOK6P8
 E4DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798603130; x=1799207930;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8w/SsqW5qc7RvWLwF2gaZSm8NV4BRwcwrY1Yczm1xcA=;
 b=mk5VHd3GUJKvaed2FfKDsncnacj4JN0D1j0tIu61najiOIcEp2RLQf/nPBJdrSfoIn
 feY5D9Djn96MBfd0M5gTFnCmhXMGdtdUBWpqUGox6T5qRk7o4Xv7bTxJbh1pC4XMzX5Y
 cUeDXvFD0vTGVLr13WbDC989eZLVEbj4CJoSROUfjDLdi1woaesLKqU+eyCfijJFflL0
 szd8trbkYFD0oc/FZnIwLiEFn8bDg6G2EE4oMcM5UK0MWjmHHaxRbJtk6I+xRk428y0u
 TRsliDz67q9VIAbS7pJaNugepE8mbwEmIwf8xH8IQsJnV1iiuqYoGKYAiY5po/VKrTLr
 wfRw==
X-Gm-Message-State: AB4q+uEcSIWTPrd1YAv4xbeLayZ9y+K75gIgC0htkOUaQMJ0IWTQbHlw
 CwTW56IdN1lMY1HA6VXCOUhywL4nqRyKo/cQpKg4vfdp9n6NRHiG6dklJFSbfQ==
X-Gm-Gg: AZFdTZetXimAcvBREZOurIXwPwoV7bbPqetDYtnhlRE9IhEk9MWUeHCzFYIIRbpE6NS
 dBDj//PPrr7omvVsEc4ewMNsl/kc9+l9nruUgQSbIOypPG6Jamxbofm9gcXN5Da62fxVf6M2zlb
 GmsbIz+wYt79K5f6unnOhJZpqNAznXzwiEiNt9sxq9h58ygR18DR+VC6F3GnnPPSqQ2IfcvFxvw
 ZHsDyjn/iPt+mTNoqXwVl5fjndUd1envYSDgLapNMkRbBLiM7VrZaNspxTnZzfGTBniKUZouyaM
 fJfvUOFaF9wCYLo5kyN5bH/zQGFQPhtT2NeUaHe2wXC4LB6WA24LSksTqdX2JbrXdv1jmHL9H9f
 b+XNJ5ufFwfebGz0IiKwKSs8Q+5nFxfo1fgZ04A1AUeChSoq3lW3nB9bR3YK12wA03YtVQvneJR
 M4x74Q9StSTAK1ZQq3nn/ECGwTs0IX5z/h8+qnAvvb1+1LsAkus4vGLxRBiftPE5+4teIQ7+rkE
 yKh9+W2eZSnTfwKzU+tH5KxDy031ItLe8HiZvV3L7l1lcOCgrmmW7yYqAU1c87A1b5o1HxeZUw7
 glBkTtuG4QvBk1DdC2IObpwEbpumc0VdEvTjyE9ctmzyVwN25hb4UD3COJjHeGPPdIw6TbF5PSE
 Dd/Jib2a+ZVYHuLoljw3GX1voIyNxYa+C4Z5H/FJKIOQAi/Zkl8DPONblyvo=
X-Received: by 2002:a05:701a:6999:20b0:159:f192:5290 with SMTP id
 a92af1059eb24-1c8b752562dmr26178687c88.13.1798603130029; 
 Tue, 29 Dec 2026 19:58:50 -0800 (PST)
Received: from octofox.hsd1.ca.comcast.net
 ([2601:647:4d7e:c9e0:7e96:f111:eed0:93b1])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c1601896besm92819138c88.12.2026.12.29.19.58.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 19:58:49 -0800 (PST)
From: Max Filippov <jcmvbkbc@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Laurent Vivier <lvivier@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Max Filippov <jcmvbkbc@gmail.com>
Subject: [PATCH 5/5] tests/tcg/xtensa: add test for external registers
Date: Tue, 29 Dec 2026 19:58:16 -0800
Message-ID: <20261230035817.4057284-6-jcmvbkbc@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230035817.4057284-1-jcmvbkbc@gmail.com>
References: <20261230035817.4057284-1-jcmvbkbc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1236;
 envelope-from=jcmvbkbc@gmail.com; helo=mail-dl1-x1236.google.com
X-Spam_score_int: 0
X-Spam_score: 0.0
X-Spam_bar: /
X-Spam_report: (0.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FROM_LOCAL_NOVOWEL=0.5, HK_RANDOM_ENVFROM=0.6, HK_RANDOM_FROM=0.999,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check that rer from an external register either succeeds and overwrites
its output register or throws an illegal operation exception.

Signed-off-by: Max Filippov <jcmvbkbc@gmail.com>
---
 tests/tcg/xtensa/meson.build          |  1 +
 tests/tcg/xtensa/test_external_regs.S | 34 +++++++++++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 tests/tcg/xtensa/test_external_regs.S

diff --git a/tests/tcg/xtensa/meson.build b/tests/tcg/xtensa/meson.build
index 627fb14a7f5c..153750aef627 100644
--- a/tests/tcg/xtensa/meson.build
+++ b/tests/tcg/xtensa/meson.build
@@ -42,6 +42,7 @@ foreach core: cores
     'test_clamps.S': setup,
     'test_dfp0_arith.S': setup,
     'test_exclusive.S': setup,
+    'test_external_regs.S': setup,
     'test_extui.S': setup,
     'test_flix.S': setup,
     'test_fp0_arith.S': setup,
diff --git a/tests/tcg/xtensa/test_external_regs.S b/tests/tcg/xtensa/test_external_regs.S
new file mode 100644
index 000000000000..27ab8e4921b7
--- /dev/null
+++ b/tests/tcg/xtensa/test_external_regs.S
@@ -0,0 +1,34 @@
+#include "macros.inc"
+
+test_suite external_regs
+
+#if XCHAL_HAVE_EXTERN_REGS
+
+test rer
+    set_vector kernel, .Lrer_exception_handler
+    movi    a2, 0
+    movi    a3, 0x56789abc
+    mov     a4, a3
+.Lrer:
+    /*rer   a3, a2*/
+#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+    .byte   0x30, 0x62, 0x40
+#elif __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__
+    .byte   0x03, 0x26, 0x04
+#else
+#error Unsupported byte order
+#endif
+    assert  ne, a3, a4
+    j       1f
+.Lrer_exception_handler:
+    rsr     a2, exccause
+    assert  eqi, a2, 0
+    rsr     a2, epc1
+    movi    a3, .Lrer
+    assert  eq, a2, a3
+1:
+test_end
+
+#endif
+
+test_suite_end
-- 
2.47.3


