Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05136606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LD1OPO+s
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVli-00016H-UV; Tue, 29 Dec 2026 06:53:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlh-00015y-D4
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:29 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlf-0002zR-LR
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:29 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38acbc73b74so5966297eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545206; x=1799150006; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zghHnVpEtN/QMTrlOvHmqtAjkeUXRi4nR9OmGzsxk78=;
 b=LD1OPO+s6PsTw0wbtKaNDgj75Z2E1W95iH07xdVJ/k/uVsXyOA/a5VIwbwDfkdkK0+
 uLRudm1RmdmVg0KnoIAYa8N+KXLqSkX4iSyOdowyNHxxy5P8wXbdTamb0Wq3s5QOpExf
 xLH6770sD+ONW/CoI4Svu9OJrIyy0BZs+xQIZEqnOyltVIfCTus8wr7EboYom1XLSX6p
 KzYrPDzQ0XcUwfpPcqFNOuCRrpK7hET4goMR8Yw2Ca3nnBqSxIPxt/7XtjqKqAb5pmEB
 vb1UaCwlzWxh7T+znxgx9GsK/uMaypLTSOxMyGoH/jgQrkuj8sgnv0c1DadNWKd2EEHX
 fnwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545206; x=1799150006;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zghHnVpEtN/QMTrlOvHmqtAjkeUXRi4nR9OmGzsxk78=;
 b=BN7ESTxjWHVK++hkUqU38EQYudinlLcVL8ZqVJS2cqVdUoGwrOcNbmaIw00M6lX0dF
 BxOci7DEOlJQMVGl/FuNMAUZRaIYvdzRPOQ5ujB1+yORmowJL7PRDlqve9J2+cqcMJz/
 /qo0yr/p+WpnHLtzXZ/s+jhCZJA4lqtUtjW4LKfFR5grUzAIkfJ5k2dFIXIvN86CSAPD
 +FCm8vUWucPtDEaBIfXr4DvqC7eUMNjtwiFLIqvyZ+5IC6HtyJlsxqvkeNE3SIYD9cxJ
 UJmT38L2PGb9oJT9R9bG0khqveNGvGQOIbYRdwrBftgdnYjpLPO9weovtg4mp9UPsRJC
 fz8w==
X-Gm-Message-State: AB4q+uHqkIWZyw+cRbTsdDOQ8BctaUT2EdTe66/2QjObxBGY/7cF/AhN
 4iWKKyuO6Ee2wsL8uovWUFNJbD5MMzKAcsoc7Lvg9Tuic23vm8dRDWzYGIiKXwo/vcokMFgSrRw
 rsyOzTvo=
X-Gm-Gg: AZFdTZfb2hsY3f+PhxrJrbL/aBKWBlw9AoG3a/hXm6/GAtAtd3FkOiYTuzEriFZl6Fm
 WNiIQB2ICCLMQG/144kSVIkFzHGBeSZ0uviGSxWz8G9Aw22jclNJsCF904fL9OOYYE36/zDarYS
 4ugrzz356eoc9wRndUBivPkAxLGGpwmMf5vOj6Q3WSDyPtt3udiAJZU/44qxuwouuy7kBs3en26
 WRRNQ/uL4GDYajiK/9zxKsZqwckP4PUcMj5b7n6bLlT+EYMsqZRHTXI/crJDX1OySnUQEIk1xSc
 nEFq5kvvpT49PGOZbF2XA7qWcZHh+HTkUfic4l6R9KGWU0V/aNVu7kfrD7v+pVlP9Ta25+Jp8bP
 siwvO9TGrFAWvDn3L+3pUmC/rBbBp9bwgrqfmjXGFYbkl8NG16Cju07ZOFNsayJzka0CjwA8uKO
 7xOKQkzaOq6s53ZnIvg5uhd3PpyhhpdsyXDM6N1dCyzDjhbhbaLq7G3fXWm8CncUv3+bmvulLqS
 M+lDoGVp7kQN3NEU8ANmyvRxf+pY/y7Ts/B8Hnraq+JwtOGOu54o3W6WRtuw1hU5DbDG7nNxADY
 2+tuBNZae8ZV7o3BX1LOZix1zVWEIP0isaab3ydsvi2LJrgMSmfx
X-Received: by 2002:a05:7300:7b8a:b0:386:9e9c:867 with SMTP id
 5a478bee46e88-38b2795e64dmr39630242eec.10.1798545206088; 
 Tue, 29 Dec 2026 03:53:26 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.53.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:53:25 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: Alex Ivanov <alexivanov@google.com>,
	qemu-stable@nongnu.org
Subject: [PULL 02/36] accel/tcg: fix counter underflow in victim TLB accounting
Date: Tue, 29 Dec 2026 22:52:39 +1100
Message-ID: <20261229115314.2458236-4-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alex Ivanov <alexivanov@google.com>

Fix wrapping of the primary TLB occupancy counter "n_used_entries".
When an entry is evicted, its removal from the primary TLB is already
accounted for. Invalidating that victim entry later incorrectly
decrements the counter a second time.

Under repeated address collisions, this causes an unsigned counter
underflow, making QEMU believe the TLB is heavily utilized and
triggering unnecessary exponential growth. On Cortex-M7, we observed the
TLB growing from 256 to 2,097,152 entries, increasing the memory cleared
per MPU-triggered flush from 8 KiB to 64 MiB.

This patch removes the redundant decrement while preserving the actual
invalidation, preventing pathological TLB growth without changing
guest-visible behavior.

A microbenchmark on the ARM MPS2 AN500 (Cortex-M7) shows a reduction in
median host CPU time from 1305.86 ms to 24.22 ms (53.9x speedup) when
instruction and MPU register accesses conflict in the primary TLB.

AI-used-for: code
Cc: qemu-stable@nongnu.org
Fixes: 86e1eff8bc31 ("tcg: introduce dynamic TLB sizing")
Signed-off-by: Alex Ivanov <alexivanov@google.com>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261222110135.3769238-1-richard.henderson@linaro.org>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261225163135.3822200-1-alexivanov@google.com>
---
 accel/tcg/cputlb.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 8f5f834a87..10e846b673 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -460,9 +460,7 @@ static void tlb_flush_vtlb_page_mask_locked(CPUState *cpu, int mmu_idx,
 
     assert_cpu_is_self_or_stopped(cpu);
     for (k = 0; k < CPU_VTLB_SIZE; k++) {
-        if (tlb_flush_entry_mask_locked(&d->vtable[k], page, mask)) {
-            tlb_n_used_entries_dec(cpu, mmu_idx);
-        }
+        tlb_flush_entry_mask_locked(&d->vtable[k], page, mask);
     }
 }
 
-- 
2.53.0


