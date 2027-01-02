Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273DA606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kGZ3eLEw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvVQ-0004sp-0M; Sat, 02 Jan 2027 04:34:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvVO-0004sC-SB
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:30 -0500
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvVN-00020l-7D
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:30 -0500
Received: by mail-dl1-x1234.google.com with SMTP id
 a92af1059eb24-1b5ffcf1681so12366150c88.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882468; x=1799487268;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c6b/NPHhgst35ub1Jpi+VhriiFGNNh4Stg/aZ2o2ej0=;
 b=kGZ3eLEwnpG/IzCvCHV7CLHEarhgRrdDwoBG8gqwgdalnW81mVtjhwQ/lek6ynwqKd
 Z/CExF6VHgzXBiRL0EmWhgOLS0Ju01ADuG1nfSPSZXKqt2RrL37xkl/Rk0KTw59yNCdL
 yE5yAeBTg7RK7EoZCZM30UR7c/bFZ0CUHZ4yg0rljaLmfItZW6b2aO030nthGFuRHZAl
 zJ2FsFutMKg+YoN139Fqt9r5+Sxa+cVf+RZ1CU9D+0LCK4wgVNRYlH+EExcxtI4VP4gb
 bWPsjZ5F80xwtjLjldJReZ6jwfz4XfLRP8b1L/rymduupjzEbIunSJoYrX9e2bahyhhb
 IFWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882468; x=1799487268;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=c6b/NPHhgst35ub1Jpi+VhriiFGNNh4Stg/aZ2o2ej0=;
 b=pIsvZUO/hLuz+sbTyKcGNHrF1JSRFeq4elyUPdY8Z829hpFCQUBlrs7D4vphws1ujd
 euLe7+wuFYKNvzj3H2SC+0vFZ1k6DbY7PCkuB/t7t6cszwiKhZX5ZzqrYBEsP60Vi5y6
 I/M4RtYvU0RcTY8kTeqZlKJdFrZdknS2deSrl+Ihkt7RN9WWwG/AJBd4a72FTer+1T2Q
 XM9XAfTl/b1H4uNoqwVE9atQWlPN0bOdr1ZDWh4Wbr189E9SOz+sBChvdAxpdWYSe6ks
 zs1qkpAcq7831Ps0w3KNAl6MyPAJe0+Pcc//cS0wuj2XnlvTKcoq0/Wx3MCy6+PK2kTs
 bDUw==
X-Gm-Message-State: AB4q+uE62q7v+YAG1ZdCSknMORt5r3s44/yMD21mT8HEdY0/kZfNjV8i
 fix5oluR4Ej0UqGMnEIkgVmhv/NJEDbqoTK1OyauKK+IaJAb0YRv6pJBMXADOC29Ns22hlvTZU5
 xyGiu9Mk=
X-Gm-Gg: AZFdTZcmdFn1nET2Y+cOoYd52dmL9golxcVg7gJ+s/faA+aa7PfuWKw/RUKw6V71PWa
 WpL2YIDtUVCWsgq5E/p3B/F+q7zxkpC2FUYvd4lts3tiEb5/toT58XtGFcsaylGgkQYTR4g8nBa
 XkFvILCkUKjiQjcn+h3TK3Hu28UqR/aKRZAl15gre1na1181HkO3/MKJWYmkcUQo4EG81U0thp4
 Dw5h5Q+gIXKUA9ll/MMn7B87Ga23TCKQ0P001PHW4MhcTC0dcnXwASw9KA81tz2wkrpidVySyhS
 FWA5W+M0i+xH88h/Qz3/DNEjzuxAIaxKSpELntEN1ytkCsucnJoGElViitywXlP8bq+GPWxH1Qn
 PjLAINMzbVBFZ33yi+ebgVBApiRrUwb2n7Jo8TzmWjdfe+zeFmq5YdWZ2gnd0y4AUXRApkCpvb+
 /B/oWPsUkqoDnPQ6VxDFdFwyxAo/MNwJKhfFanvp5uEcMNibwdJOfBqKirjM6PBCVlfXNYW/cDl
 XEG98zLI+S4YWNi3Ft0/A53DBRyVQ5DqE2TVUqALiQVGVFQzQJI8CKh1f9Bu+nq5O/57Dt4gppC
 p0RZ0uwdNOTb1ZPMDznAlBWhGUj+J8veb4ZvEJ/WFRSK98IoQ36vimc=
X-Received: by 2002:a05:701a:694c:20b0:1b7:7b48:31b6 with SMTP id
 a92af1059eb24-1c9ba356197mr33090758c88.31.1798882467661; 
 Sat, 02 Jan 2027 01:34:27 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.34.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:34:27 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 38/88] target/sparc: Use phys_addr_from_full
Date: Sat,  2 Jan 2027 20:32:09 +1100
Message-ID: <20270102093259.2313570-39-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1234;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1234.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Richard Henderson <richard.henderson@linaro.org>

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/sparc/mmu_helper.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/target/sparc/mmu_helper.c b/target/sparc/mmu_helper.c
index 07ba25dfce..2c6fdbb913 100644
--- a/target/sparc/mmu_helper.c
+++ b/target/sparc/mmu_helper.c
@@ -236,7 +236,7 @@ bool sparc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
         qemu_log_mask(CPU_LOG_MMU,
                       "Translate at %" VADDR_PRIx " -> "
                       HWADDR_FMT_plx ", vaddr " TARGET_FMT_lx "\n",
-                      address, full.phys_addr, vaddr);
+                      address, phys_addr_from_full(&full, address), vaddr);
         tlb_set_page_full(cs, mmu_idx, vaddr, &full);
         return true;
     }
@@ -788,7 +788,9 @@ bool sparc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     error_code = get_physical_address(env, &full, &access_index,
                                       address, access_type, mmu_idx);
     if (likely(error_code == 0)) {
-        trace_mmu_helper_mmu_fault(address, full.phys_addr, mmu_idx, env->tl,
+        trace_mmu_helper_mmu_fault(address,
+                                   phys_addr_from_full(&full, address),
+                                   mmu_idx, env->tl,
                                    env->dmmu.mmu_primary_context,
                                    env->dmmu.mmu_secondary_context);
         tlb_set_page_full(cs, mmu_idx, address, &full);
@@ -898,7 +900,7 @@ static int cpu_sparc_get_phys_page(CPUSPARCState *env, hwaddr *phys,
 
     ret = get_physical_address(env, &full, &access_index, addr, rw, mmu_idx);
     if (ret == 0) {
-        *phys = full.phys_addr;
+        *phys = phys_addr_from_full(&full, addr);
     }
     return ret;
 }
-- 
2.53.0


