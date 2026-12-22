Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CAE7606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WRPFx7xa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxeC-0003p6-4T; Tue, 22 Dec 2026 06:03:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeA-0003gv-6S
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:03:10 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxe8-0001jP-Gh
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:03:09 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so1325321eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937387; x=1798542187; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=AQBY/Q/v1YZZ/dPjDYYQkTdEAh/PtQYoffno6zIne/Y=;
 b=WRPFx7xaKFFCf+CJVx8e2eyCI2PwwsLw+zr0dDO26Qea9G7rsI3Ocp6f2yjyIZ+RIO
 agrLsbSioD9bRoOT6P/518OIt7RAWOWaOZdT+FTAJFBddLz1x9mi6mlsB3jAvXMy72Fs
 LyMND75oUm7I0ywK0g2bf4DnnyMU1CyHNX0KCLzJUcvFKUfJOhrvTFkLxu/KW6kXTJZY
 3wcQwpjKOAFsRQWEUu0ytzSQH9AvoxxFgcHv9Igy5l6QDy1LB3ZvrtRwb5lO95F9zKqW
 5yGH1pv1xlaWUAszhSQajjWC8Jrc+o/Bj2j+nVcXcYrsh+hogxwrX+6ejgWw+3XPod5E
 +bDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937387; x=1798542187;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AQBY/Q/v1YZZ/dPjDYYQkTdEAh/PtQYoffno6zIne/Y=;
 b=pcyr5NLK7O/IgXQCBsjndrgm/8GadvkdFVpjkbCA3V5wu7lux4adLCFJVtDqkdwKPf
 0Tgogp/ziP7WIP9+gVFHYAHZz/NZaGsHfcR0IkMwPCdng/CCDNDItna8mOtnyqCdP59e
 q6h7wcmjWax7fbBURUmAxtbyk1pSFGWXDxZKscGq4yya5FoZ84DOA0yQRhMtQDK02YUQ
 lFNQRLH4pBmxUhvAITjcT4tkw6bPXWZw+t5On3QH9BqTTYhoWr9C5bGzZEwIOAJy/58e
 AYezB5rz0XnICK27KHKdrrd/zwtehEWXEqjk2/Py1YpEOO85XbXVThMt9v3DPoWaxdIX
 BhrA==
X-Gm-Message-State: AB4q+uGM9uWduYY0lTkxJCfo4pjYR0DxlORKPp6w2FHQCFYg4c2oe5mS
 KjYLTgh/Ea3T+T24/Oo4xP0aCIib8n09/jnoUXfndZYOU8fYIpAilDJW3pF7CGeGg+gUFKcJqLA
 B5s5/35w=
X-Gm-Gg: AZFdTZdbTS+AcXwOAG1S2DnvC6VaAS/OSh2EtzrYhaWZA3LAAORqOWYhkjD9BYfter+
 zx6MdxSrq3BPi64FhiH5ONNaFZMEEjPrx99/WeTEGJEOBo23mL4ocYpUJSOE56mNEDV0fzg2Qmf
 9Xq5uhwsujKNaoVNH1I7NU/h9qce4UjEMtB/M/SSO9CEmZKAFNlEw9peoJ96mIWC1nIgHAACBvK
 7kOnyYNOhcWfR3wSQQ1/yh+JL2MV4qvymbnKOb6s7XeSrHPU/98I7N/FWzO6ntR2SWGBrEhxzLZ
 uMfcw3DarzRBxspGiTEKC+UdD7J0p6a7gdp6lZbUbYEzKsQZR5yps31Eyhsc5nj6tFkYdJQ+2OP
 rGdD6gwehNLBWZkRlhXOQw7i6QZu+M03zavq4NwnbWTuvHyIX+fFTpJR9mJGtIhJpwm/9EV4r/y
 8sb3I501rvIPoTPq/XxCXnO6/e1mtcrZ3QsCRS0m0uGH0A7RywcEvov/XdGtxdfDAYzfUT8nMFL
 wLv+fy2dKcbCs4QwEBB3FczuL+5j7jsKjzgeFv6gNqpVrIP5BndKuWbDzd6u0mgjFbuzPk+hg60
 a4HsqFZ8o7OktKg5zmn++iaUkISYYwV+T/k7JcfyUhFmLY89Beb1xbM=
X-Received: by 2002:a05:7300:7256:b0:387:4e5c:397d with SMTP id
 5a478bee46e88-38b2787b77dmr2047658eec.11.1797937386885; 
 Tue, 22 Dec 2026 03:03:06 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:06 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 21/52] system: Remove cpu_watchpoint_insert error return
 path
Date: Tue, 22 Dec 2026 22:01:04 +1100
Message-ID: <20261222110135.3769238-22-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132e.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the validation of the address range to tcg_insert_breakpoint,
which has to deal with gdbstub inputs.  Leave assertions behind
in cpu_watchpoint_insert, but no error return path.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/tcg-accel-ops.c | 3 +++
 system/watchpoint.c       | 9 ++-------
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/accel/tcg/tcg-accel-ops.c b/accel/tcg/tcg-accel-ops.c
index 6f81bab68f..2501138ced 100644
--- a/accel/tcg/tcg-accel-ops.c
+++ b/accel/tcg/tcg-accel-ops.c
@@ -144,6 +144,9 @@ static int tcg_insert_gdbstub_breakpoint(CPUState *cs, GdbBreakpointType type,
     case GDB_WATCHPOINT_WRITE:
     case GDB_WATCHPOINT_READ:
     case GDB_WATCHPOINT_ACCESS:
+        if (len == 0 || addr + (len - 1) < addr) {
+            return -EINVAL;
+        }
         CPU_FOREACH(cpu) {
             err = cpu_watchpoint_insert(cpu, addr, len,
                                         xlat_gdb_type(cpu, type), 0, NULL);
diff --git a/system/watchpoint.c b/system/watchpoint.c
index f8e433de09..303acba372 100644
--- a/system/watchpoint.c
+++ b/system/watchpoint.c
@@ -18,7 +18,6 @@
  */
 
 #include "qemu/osdep.h"
-#include "qemu/error-report.h"
 #include "exec/cputlb.h"
 #include "exec/target_page.h"
 #include "exec/breakpoint.h"
@@ -33,12 +32,8 @@ int cpu_watchpoint_insert(CPUState *cpu, vaddr addr, vaddr len,
     vaddr last = addr + len - 1;
     vaddr in_page;
 
-    /* forbid ranges which are empty or run off the end of the address space */
-    if (len == 0 || last < addr) {
-        error_report("tried to set invalid watchpoint at %"
-                     VADDR_PRIx ", len=%" VADDR_PRIu, addr, len);
-        return -EINVAL;
-    }
+    assert(len != 0);
+    assert(last >= addr);
 
     wp = g_new0(CPUWatchpoint, 1);
 
-- 
2.53.0


