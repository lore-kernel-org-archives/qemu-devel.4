Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13315606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l7QZhhMs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxfM-00063d-16; Tue, 22 Dec 2026 06:04:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeR-0004QJ-NQ
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:03:29 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeL-0001nZ-L5
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:03:26 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-386bd881d39so1329334eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:03:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937400; x=1798542200; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ll4O9QTVZlf1n08ib4jfobeD12p5SxsxAmVAg/y6RnE=;
 b=l7QZhhMsIig369lBPwCdDu5rvOY9sXpGbGCakGS041iQDLaPCJwCS+GlDgBzo0+MRO
 fiRwZFl07hDalCkNw/8WKQARNhXGpX1YgzNOC0UsifYJ2eGNGAj+4rsGCGzCO6I289fq
 hLkNvgQdJbBircOYqdZjJyK4GKXNdSO4VDIUfpgr+rMBFCdOlM483pVbQO/gzSmsKyFN
 HVnb+iYAnLBWjmXorAuTSpWyD4eK/tq76TuO/Qdn97EFJA09O8AbjYxJ87UsMRJGw7Xx
 HAsgXg6F/ZewL4e/jXsyNaOJddRuOLbt4lW2u8DhJNSdPUbKUMQWMWyAfw01WflcqxfB
 EwDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937400; x=1798542200;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ll4O9QTVZlf1n08ib4jfobeD12p5SxsxAmVAg/y6RnE=;
 b=tqh4CThVqJW5QLdE7W3ZoHUR3GOcQrw6oUaTKrZPjDYW/ETw9OsjCJJEEtsAb0CCZv
 MkKUc5e1xpG1ZNWqbnPwjkQ231ed1XikpjpEC8FfP5YFjz8LCX+PjVfugt2eaZ6pnbgL
 3ssQHAcgIBRRslFGSI3sokM/8v0NmazR4Ckl/KLNg2BBdTzxXACy6fRTXPfN7cxsHtj9
 Hw/I+9Ih+dg9+xaS3ZN9Vx0/b9cyabu+2wJykQw1z7x7NciafM49uJKq3rZBLtXE6sYZ
 CMGzRfVqKKzjyYqLv9iNhZDZ6wwKbTGPLM9A+I8+cOeouTqP8TFkVs3T+ykv2cwVs7gG
 Fm2A==
X-Gm-Message-State: AB4q+uE9mLna3LDJvrGHTQK8N4Olgl8F8YPsLraqNBh1OMrwDDXGxNXw
 l6F3htlfk2sVG/pK55DAxbU8QrfyEDv6J3FNDl6PJEtVzlWCCuvMl1aLKt1W6nN+FWz+jD+YceE
 Cychl0VI=
X-Gm-Gg: AZFdTZe18gNVWuN2xgX2fKOp31wmFkbWAyiGLba4fcSmHkcSqg5Ri7JcxHJyhGR4NW0
 3pDbINa+wrbkR0/ho1TPzbiQr35NIqbOBx1fTPL2pnnHNw0P2WI0F4pg7dFMQfvBOp/i60HEpWK
 GMvZeJZt7zM8BQFvxv88TQ2HxozWXNq3MbWjuImkVK3pOr85wN7cTPQfEGUbf3ygWpzodaGPO+M
 OvsnpGfnz5lHWgIlnXS9PIDl6/e6gPFxVeSaIfdKGrNrBs4CSBu6PBqV7LZ9HlHWDH7YEGY6lct
 clfs05Sxojuoo2uJGHXQRW/XHtIANXsHfiumhm7oNZL6jK8ZR4WW5pS1xNlqevABDV4vjZl2C7U
 EZi26aYxt1dvlGtsEmNy8I09VpNdb38F8/lsIk88tG6UwK+yOFOs1+NxgJrumXsolVJI+7SVqI1
 +8N8J0jTFTCoCoifrR8CyYWvdYVvcdjr2iac5eXPP0LNuX+0GCm5zySbJ8uj266t2TeI4AAHSMs
 F2vQbn1wXIdTC4BWnGf8S8/CiGULnKCiDuahRxreYTmem4a28X62yIoKQhO/6SEQ/t9gBMrEmb4
 jJr2Nzah44eu/NIL+CORyRbszuuwxujQwdiKU9Ay+qkMkhMQ8LGziHg=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id
 5a478bee46e88-38b27906c26mr2185262eec.26.1797937399555; 
 Tue, 22 Dec 2026 03:03:19 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:19 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 24/52] cpu-common: Validate flags in cpu_breakpoint_insert
Date: Tue, 22 Dec 2026 22:01:07 +1100
Message-ID: <20261222110135.3769238-25-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1331.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Flags must specify GDB or CPU but not both.
Flags must not contain extraneous bits.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 cpu-common.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/cpu-common.c b/cpu-common.c
index fcc9bc77a3..80a4a191f4 100644
--- a/cpu-common.c
+++ b/cpu-common.c
@@ -410,6 +410,9 @@ CPUBreakpoint *cpu_breakpoint_insert(CPUState *cpu, vaddr pc,
 {
     CPUBreakpoint *bp;
 
+    assert(!(flags & ~BP_ANY));
+    assert(ctpop32(flags) == 1);
+
     if (cpu->cc->gdb_adjust_breakpoint) {
         pc = cpu->cc->gdb_adjust_breakpoint(cpu, pc);
     }
-- 
2.53.0


