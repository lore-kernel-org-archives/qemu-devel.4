Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D4E606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=C20JgFRm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVmz-0004Z9-Jq; Tue, 29 Dec 2026 06:54:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmx-0004GS-1o
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:47 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmv-0004yb-Aj
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:46 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-33fb4680717so11535322eec.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545284; x=1799150084; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=oFXAsfLlb5CGCUnx3Y7ggx+EB3otFtxvcwqGRy1GD9k=;
 b=C20JgFRmehmXXhCpKoCHkc3wwZ24QbsjJbCDVYLyC08Ta/rSm/qhT+FAvZFJu5az1S
 ARsT+7u+9VYtFlmywyVyjiF2qyHAfZTctFGHAMkjU4exs5Qg/BtGeaEe9v4EfxKmByY/
 rCyLd7MMM72fMooUXW+seJ5BXBMGMzMHU0bCp+iDAroe7a4Ai/LW3/Mk+OKkd9bf+FjI
 XpjQ8y8YBDwvTqkwq021Ivm6Te8SKMmLRcRoaTB4+UVTfYEIzl4Ns3QQSlm68/MT7zzi
 BUwNScQjPxsrY6zHhQJ3n2IlUmrMLJFqtQomW1rWGIoNZXCmHcPM4ypY78crkyhUjc1L
 qFOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545284; x=1799150084;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oFXAsfLlb5CGCUnx3Y7ggx+EB3otFtxvcwqGRy1GD9k=;
 b=Af2HmrIIDlq19Gvvwm7qpetHV6cETZW8zP5cuLbNcTaAIzbaz7SZbL9PrdqXXMK3S0
 MTtWEO4QusLzghytelH+xfeNHP5fNK2OciAq1HMU9pCTv73+dO/k6DustjCrjZng3Rgw
 UgixbnK6TrGRAetNgwcs1IZ6RGMEap2OSq6cUZ/kkw7H5cp6TV9Ksfjr/YcM6+hvXe2X
 0FCc6QMkor2NONo5qWSYnyQb97j1FhX1/AuQNmcZj7opQxelwOiyJQ64mWG1M98yygK5
 ijcrDifT8ICBBDCfxwtax+u2u7mAFL8LOqiBmu77ALU7HYeO+IVQmZzUjAavKjbLCsPr
 vGPw==
X-Gm-Message-State: AB4q+uHKpkCv0Ft0wt/mCqq74ia6yfoTosOCUavwKbpPv49w0WYhyFBh
 OCC32F8fNV7q+Mb5HSWMOPuhUA1Cz6s9iTHyzx0yUDJBTAbtyLsUKKrpGxDUwMO8nQsfXCXJ6xs
 VMfalWHg=
X-Gm-Gg: AZFdTZdIymhLT5/fnT/FtLK/IMNpi2NMsQtK87Ao9Sh1GHWHMHDzkVzp4+MR/w/jWD/
 PhUB9a8c4lbLBR4w+xC3WP+qVk4/u9sVgUdowXmVLGIzMsiWxQvkwb3BAbJC+fO9weLs06PuTyH
 rZ4ExLlmyRX2KOzSWpBUBbZ3YDWZ4PS+WZaEhxE/Q9WZiHtFOQpbkMOy8mbFb87k1922ILzLr8P
 e/wWKMDWPqZhtk7ZcCduzTMK0nYzRqO6qgPDbcHP44frIGwuOG/r9gEBTQofYey6HOoCAQDEJRS
 AWdNJwMZRPUO7KsaChhdX/38og5y9tAetFe1ABdcC8n0LrOX8E0E2eHlKGP+xeNPIUfgqcPi09F
 5wBREROCaBfj38TF80ZP9Rrhiv1qoUYyIOk2n7JCB/2pFprXQcqwcEQiMgLDVvW85lUQXtgSMv0
 Z0pvWMdojaj/UErzPBhqy/1jEe2T0nZ7QOnmHfH1FPRsbD8o48WzmDREW4NPIBr5uFTZsDRV9eD
 +G2YnBeIkZMyaXJ/Xp7m9VFeHBImOjq92F9odQSM9Vcitz5NjfIbeBtgJ9Sg8ceAUcZrGgvBFa0
 sUXQfBK4nDUW5zajDAq/6oQol018mE2lKJYXgmLlzTuF1BvpFnFa0k+QMBa1LWI2O6oTEES7rQ=
 =
X-Received: by 2002:a05:7300:50a:b0:385:ce95:2e14 with SMTP id
 5a478bee46e88-38b27b0042amr34956286eec.30.1798545283698; 
 Tue, 29 Dec 2026 03:54:43 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.54.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:43 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PULL 33/36] accel/tcg: Move the xxhash TB hash to tb-hash-func.h
Date: Tue, 29 Dec 2026 22:53:10 +1100
Message-ID: <20261229115314.2458236-35-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

tb-hash.h is target specific. Move the hash computation to a new
target-independent header, so it can be used by a benchmark.

No functional change.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223102740.80448-5-philmd@mailo.com>
---
 accel/tcg/tb-hash-func.h | 20 ++++++++++++++++++++
 accel/tcg/tb-hash.h      |  5 ++---
 2 files changed, 22 insertions(+), 3 deletions(-)
 create mode 100644 accel/tcg/tb-hash-func.h

diff --git a/accel/tcg/tb-hash-func.h b/accel/tcg/tb-hash-func.h
new file mode 100644
index 0000000000..5461b9c1f4
--- /dev/null
+++ b/accel/tcg/tb-hash-func.h
@@ -0,0 +1,20 @@
+/*
+ * TranslationBlock hash functions, target independent.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#ifndef ACCEL_TCG_TB_HASH_FUNC_H
+#define ACCEL_TCG_TB_HASH_FUNC_H
+
+#include "qemu/xxhash.h"
+
+static inline
+uint32_t tb_hash_func_xxhash(uint64_t phys_pc, uint64_t pc,
+                             uint64_t flags, uint64_t flags2, uint32_t cflags)
+{
+    /* Fold the upper flag bits into the cflags slot. */
+    return qemu_xxhash8(phys_pc, pc, flags2, flags, cflags ^ (flags >> 32));
+}
+
+#endif
diff --git a/accel/tcg/tb-hash.h b/accel/tcg/tb-hash.h
index 61bd5ef90b..686a219778 100644
--- a/accel/tcg/tb-hash.h
+++ b/accel/tcg/tb-hash.h
@@ -23,7 +23,7 @@
 #include "exec/vaddr.h"
 #include "exec/target_page.h"
 #include "exec/translation-block.h"
-#include "qemu/xxhash.h"
+#include "tb-hash-func.h"
 #include "tb-jmp-cache.h"
 
 #ifdef CONFIG_SOFTMMU
@@ -65,8 +65,7 @@ static inline
 uint32_t tb_hash_func(tb_page_addr_t phys_pc, vaddr pc,
                       uint64_t flags, uint64_t flags2, uint32_t cflags)
 {
-    /* Fold the upper flag bits into the cflags slot. */
-    return qemu_xxhash8(phys_pc, pc, flags2, flags, cflags ^ (flags >> 32));
+    return tb_hash_func_xxhash(phys_pc, pc, flags, flags2, cflags);
 }
 
 #endif
-- 
2.53.0


