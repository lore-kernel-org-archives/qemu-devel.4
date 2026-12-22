Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE36606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mtUDkUms
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxdx-0002ui-GG; Tue, 22 Dec 2026 06:02:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdr-0002eR-4P
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:51 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdm-0008Ee-9M
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:50 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-3282db206d3so1408555eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937358; x=1798542158; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QY85tGkDacnOcGhqkOKWHdDk/HWraw6Cq698VMIa4I4=;
 b=mtUDkUmsU1TaHQp75l+a5uaKNRu/RMZ+QDu0yF3QPQ3uu0mtWWZd0LFXVtWO1pJP9/
 H29udXFj6GTZhgF6240srrif6GZ1WIdKQT84+asmXBv3/DFQh7XGa+M7Ok7sDCSU708H
 IJfyBGaW/AOezLlA///Wgs8/2zV+1jW0xuJDhd9yF8aBiEi49U8FzXm9sxmVc7Sh4b2D
 ZqURuN3KagAct3LgT/lK6PdXTIJhxTCI2jNqDPUV7sqQcMXS65J7AChT+XK1hvtMTkWL
 9nQvWTNlAQYGMO3zE3LSX4FqQ19eGf730ZwIGP+WkhhzUoRDLNrXQfJy2AEO8Zw+KD6v
 aIPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937358; x=1798542158;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QY85tGkDacnOcGhqkOKWHdDk/HWraw6Cq698VMIa4I4=;
 b=H925nfdgeKjmXRLdhzfc7iZ+SmtkexhrELpWdeQP1Kn/6VL9u8d15sE7ZslCYnsXL2
 uPC8Af42twkGDajEj1SqN9PjCr65Nc2zxJUUk5UrdBQfkAlGx1m0pGHO8HDBVKecH1Gd
 W1Qbx8yEyI1XvJ0PkJlnwjNAv0z7Y4qEQEoOuQs9sa4bgFZEj168EonIbnC+5DhrcJV0
 e8Gp3tXDQqSN+eOoOr6HJRogz1Erlw59MZz8WEnIUaufhCEcsCxyEudsMlo1MvmkSen2
 zO5iM6sAGehkoQw0cHNvz7ZYdvmsL4IMrNJdnwXYzCinaRgEVlOjNjT0Bv/EfXxL2+2S
 1fFg==
X-Gm-Message-State: AB4q+uF2spKmljQmUHCDpAUB4E7HbPW5UB0i5tnzuUZbcmXKEgk3z0AS
 oHrwYs+orAHDoEJEqZqwnhg7cLc3SYXm6reNHsayVu3PRYFNiz4b/jLemIs3P39gFzgWk+ci9ry
 vRNiZ+EQ=
X-Gm-Gg: AZFdTZeFVubsL77irIMXIMpO3QPsMN4AiMCfjoxotvPgkRWpHUaEsHVA9pcgSZemSqx
 OqjexZ9LjaERDQDG/pb2NHmigyZS69xNpwhJs8iA3yzFA6t2EzAmsy/HJTHUP0rFSD1uNaO4I+s
 coZCZxztOzluJlBWyl2T8aKsXeldAYVJiPG/7eeXf7TfXRefKUzKV1ldQLAfhnBxA1+RZMkx4pd
 DzATeIVwUMLrfY0bYeD4XQQ1IxQBhmETYvmewDR3uoW5FyDOUUDEhowx5GlD9eDl+j64uXOghFl
 lFmJ0/GcttFrun+8pVhTcY57NfPxLaoI1jntNIYY7795K3wIs/PZWRtHZvimNCu7ERB+5PVA/wx
 3LEMeCqSpZaIQTcEaLXhB8BGjYrGVVmq58+f1KqaYa0muDB1iDub2EJpl1aUbrJKU+/Wq++sOPc
 izzAL8utivocDiNXSGN1UHgKwbH/5g8ULKovKQ7pk+oRLZo88oc8WEEmCf8lJwWV5V4rh2sNV/T
 dXuIGs6Um9bhnnUxqjvPdZHV+TPXM4blsn1a8Vp7iQIPPJ4AkVh9x0IbY7Dd4ewTU4zU2Iei0kC
 BUH8AFys+vMDtGCa4woSUnJhU4SBK5yr0/sT70360WjDeuiWLa4Ai4Y=
X-Received: by 2002:a05:7300:2149:b0:38a:d71f:103f with SMTP id
 5a478bee46e88-38b181ea93dmr2524387eec.4.1797937357974; 
 Tue, 22 Dec 2026 03:02:37 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:37 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 14/52] target/riscv: Use bp argument in
 riscv_cpu_debug_check_watchpoint
Date: Tue, 22 Dec 2026 22:00:57 +1100
Message-ID: <20261222110135.3769238-15-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132a;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132a.google.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUSPICIOUS_RECIPS=2.51 autolearn=no autolearn_force=no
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the ID of the watchpoint instead of a loop over all.

This fixes a bug in which addr was compared against wp->vaddr,
so that we never recognized watchpoints that didn't trigger at
the start of the region.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/riscv/tcg/debug.c | 55 +++-------------------------------------
 1 file changed, 3 insertions(+), 52 deletions(-)

diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index 501aad0f15..01fdfb230e 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -1059,59 +1059,10 @@ bool riscv_cpu_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *wp)
 {
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
-    target_ulong ctrl;
-    target_ulong addr;
-    int trigger_type;
-    BreakpointFlags flags;
-    int i;
+    int i = wp->id;
+    trigger_type_t trigger_type = get_trigger_type(env, i);
 
-    for (i = 0; i < env->num_triggers; i++) {
-        trigger_type = get_trigger_type(env, i);
-
-        if (!trigger_common_match(env, trigger_type, i)) {
-            continue;
-        }
-
-        switch (trigger_type) {
-        case TRIGGER_TYPE_AD_MATCH:
-            ctrl = env->tdata1[i];
-            addr = env->tdata2[i];
-            flags = 0;
-
-            if (ctrl & TYPE2_LOAD) {
-                flags |= BP_MEM_READ;
-            }
-            if (ctrl & TYPE2_STORE) {
-                flags |= BP_MEM_WRITE;
-            }
-
-            if ((wp->flags & flags) && (wp->vaddr == addr)) {
-                return true;
-            }
-            break;
-        case TRIGGER_TYPE_AD_MATCH6:
-            ctrl = env->tdata1[i];
-            addr = env->tdata2[i];
-            flags = 0;
-
-            if (ctrl & TYPE6_LOAD) {
-                flags |= BP_MEM_READ;
-            }
-            if (ctrl & TYPE6_STORE) {
-                flags |= BP_MEM_WRITE;
-            }
-
-            if ((wp->flags & flags) && (wp->vaddr == addr)) {
-                return true;
-            }
-            break;
-        default:
-            /* other trigger types are not supported */
-            break;
-        }
-    }
-
-    return false;
+    return trigger_common_match(env, trigger_type, i);
 }
 
 void riscv_trigger_realize(CPURISCVState *env)
-- 
2.53.0


