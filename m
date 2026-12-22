Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2597E606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rUmL2iSL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxj6-0007nt-GE; Tue, 22 Dec 2026 06:08:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiv-0006jo-O7
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:08:05 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxit-00055b-Tz
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:08:05 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38ab8092b33so1073261eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937682; x=1798542482; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LjbLmVnYubIG1EgdGv9A0lywz+wte8qzqkM8r1O9Ob8=;
 b=rUmL2iSLPXncD77vEHt21LS7dPwxyEiF0nBpM64Qrj3cBMpmTmpu4avQdDGoo1Tjv/
 EeWuA20jPgB6MdKiO7+2PU+6LorrAL6FzNJQhdRNPxXIuB0BnguynzgJtCN+fLYbux0f
 XrtPXEucdbedm626RLhVPXB9tqPXYEWzuiMI7JP27rhumy1vjzJgQq6z4oY4WuXVdkFY
 3hLkx2KUJg4ARH8pXUjMbrPY7wTESAZXSEO+WyNdW2i0ZOz2qWpOzwXy6pZOPgIKmguG
 IHosHnuqUTVvf9oc+nUUBeJIr4GhkBM7X+y1Wqe3we+WRLKNs1nSzCtHYUeWfK+Jqxza
 zrjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937682; x=1798542482;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LjbLmVnYubIG1EgdGv9A0lywz+wte8qzqkM8r1O9Ob8=;
 b=YWY3KQCCDz5ojNRRmCqbXRONmF/yAWF06VCvWifx54SYNtPbuP3ps0FHTn2r8rsDDh
 6aatQvprlLu67tEBWFyLpEnQLC4+2Y6nwH7UMqZkFwSAFZbROl5YQHQm3SkuDqG0NBj4
 Z7tN1DmUm0DzclF4T0WzxLSR/rkUEPlu2NVAxc7gGNVBcX1J8szeCbIATQRZTk4fnkvW
 Z2cSfPekWzTLEqCXjberEkoWSBvBWtorEPX0FaPZkJuAur1YvPJ6Y23vplXDyZwsIz5q
 c6DHqvY9Iah6io1tONK+x2zc8FSXo9WJuhcK1AeIoOCeRnLVhC6pcSYWeHmOMrh3u4N1
 4s4Q==
X-Gm-Message-State: AB4q+uHVdEOqHm/JoDCseKZIZfLsEFIxU536b++lHbTuuom5IDtr185h
 Pde9YAy5vy0KDhCEHc42Mh45XCkL3JMlI8933AsV3fRHp9BzONIKeeJIVFHnGnqImKMWYjMcveh
 G6klH+Wk=
X-Gm-Gg: AZFdTZfCN9QtpJvlOYm99L7SElhtK3XsXYK/abdNMs+xdgnpk10bFfkAWvDDhWAaqUe
 b3HLNRdLADp0L0gbPf/ZFe+CtbjBd2Mr7OZdg4A+vlb6KFJHMKmsJUjCyDj0P8dqIvNynRAako4
 jUfu7Xn3M5ivHcUoyXMZMD6/57T6V8VCa4wJdfJj51txr2z3hMByeba6Vaw0iS5R4cAjwjENIjs
 9ZVUWcK5VOaQWlgPdU9RCD6Yz6ZpI/AZdm2IPkumVwjU3KGAbmZQleDEwGGAiGdIwc6VuaX4eBz
 +pkEVh+TUBqK3s30pt3+1SBUyaJnPp2A3R/LMOhcov0KfLx/UrDnxa+oJU+OXc0ucZc55VheTis
 hnue+HcYnj/1Khmv4hDQINnHSj/Ust1QJZkuZ1mchkcmG4+exBmil+XxDZ5ZLIcXja6DF5h9+6W
 d1SuzpbaV/GVoYblucGwPrzS/Vg3uA2EitzROLxLVnavmRdew4zfuVd4sUNp0gp+c7lLYSFMFNs
 HqcqQGk84Mqhj3rCiysODjWpaTjS4/jlh+c7iQDoZeSqNrfN8NMHnecjZwn/s2OQjGJN+TIyycD
 uPc6lCWPPdpA+Z+I1NuF6v6nTsCrj8yDkclQ1FAoDWFXWIbtg8DOn3E=
X-Received: by 2002:a05:7300:d70b:b0:38a:a854:b707 with SMTP id
 5a478bee46e88-38b2787b7edmr2254933eec.9.1797937682353; 
 Tue, 22 Dec 2026 03:08:02 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:08:02 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 51/52] system: Use tlb_flush_range_by_mmuidx in
 cpu_watchpoint_insert
Date: Tue, 22 Dec 2026 22:01:34 +1100
Message-ID: <20261222110135.3769238-52-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1336.google.com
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

Update to newer tlb_flush api and flush exactly what is required,
not single-page vs everything.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 system/watchpoint.c | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/system/watchpoint.c b/system/watchpoint.c
index 70a134b9cb..c7f5d127ce 100644
--- a/system/watchpoint.c
+++ b/system/watchpoint.c
@@ -29,7 +29,6 @@ CPUBreakpoint *cpu_watchpoint_insert(CPUState *cpu, vaddr addr, vaddr len,
 {
     CPUBreakpoint *wp;
     vaddr last = addr + len - 1;
-    vaddr in_page;
 
     assert(len != 0);
     assert(last >= addr);
@@ -46,12 +45,8 @@ CPUBreakpoint *cpu_watchpoint_insert(CPUState *cpu, vaddr addr, vaddr len,
 
     interval_tree_insert(&wp->itree, &cpu->watchpoints);
 
-    in_page = -(addr | TARGET_PAGE_MASK);
-    if (len <= in_page) {
-        tlb_flush_page(cpu, addr);
-    } else {
-        tlb_flush(cpu);
-    }
+    tlb_flush_range_by_mmuidx(cpu, addr, last, ALL_MMUIDX_BITS,
+                              target_long_bits());
     return wp;
 }
 
-- 
2.53.0


