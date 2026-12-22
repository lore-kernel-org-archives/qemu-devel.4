Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8329B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JwgHuDNr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxfY-0007TD-Ho; Tue, 22 Dec 2026 06:04:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxf3-0005Sx-7N
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:04:13 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxf0-0001zq-GD
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:04:04 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-38af265f23cso1046691eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937440; x=1798542240; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UpO1S1uW6cn9QhtW7dtdyt1C3WnM0NrO7TFsC6+mHaM=;
 b=JwgHuDNrI3GjogKkt+tAaNPTx2MOTH9IYzc4HyGalHTSvIYxBmxJxKzOCB14ANxykw
 xa3GW1ydSvpELIMxXYPLLW80mtVvml2v7mK7KL/J401FrheNgHgZV1unV6edbx/63DYY
 m5xA+C19nm/W0jstU2hsAhZp57vVIPHbfdZcQuk7HvxSmX+rgYGS9OtRb1rdv/lFNHsQ
 PXZYzp4T+00YHblxUXzzdDsH4ZUZ8AkmWt3b2bG4E/eNA8fhK+aI0bdcyxZck57E3Gv6
 ChoHjvqZzg1b8ySc/CwQQmK540iaCl9WZq4CZrPclTnMchCrPUA6NjmIA8ItioKhcLaB
 JJZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937440; x=1798542240;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UpO1S1uW6cn9QhtW7dtdyt1C3WnM0NrO7TFsC6+mHaM=;
 b=h3xZ0r+1sRLgjYX5L5qs95SJQKt5aYe08L6sdCYWMYWN7yFD0dL+NhWWg0MWLqkBA9
 bVSFQn+kEnzxtLfLaKZPqvLhwQDaHn1K67RQ/WKIZbpIPcnUgc+423A2KnN9Lax9zbHp
 OJhI+/J7QjZ2iWEB3hcadXDtt/wwgHSZAuVOgySHhBSTzAq9UvwtUQS4hHRtU7NssoB5
 eZeA4C0Sd5c7QDgtWtrq2HVa39Zt3DM5cI+uisnTeiJ2Enkm+AdL/uBJwg6S/Cn6FhJY
 6QHsgWKct7JwCM5ApnLBDmQm+bzyXQkEeazO3M0yJqjOMB9WPL0UruGuI2UENITgyDM2
 obkA==
X-Gm-Message-State: AB4q+uGak9+DKwqlFMUj3hDTZLDhIoNFysCyDR/FXRfmXIbaLc8zWGMk
 cXO82b9GWlIOrW9mBQ3GiS0ywDbXJg1zjwufTmg8JBOFNfnRff0JkIub+wAakk+ao+9O/6g3UNe
 PpWSyhTk=
X-Gm-Gg: AZFdTZcEl7ANzOytJko2w8sGPd+YyKbT/+pyLIl0lAosMeSj1iwEYgDads+bwqu7Cgc
 SPnTiVtLbUcAofBYKPLQKrnXtHkvHUSP5Cu1RUBZwwMDpHnHtkFPBbfobLfktcJdQJG64ClLfqr
 O+0vu8fnri+jY4G+L9unSFJwefWmKXrZVNOnxYk7+IX56TnbKMDAKo1YEsOCFCNx2OeRg3YrJRN
 9Cu6nzycx49NpOTOoWcCEN0/4TzZoMPQcNgMLM7RMiX7iQxclgNA+cvQICfhOTbJrwYRvohmH6c
 DBmSx4zxnIkakYFj9eaiZKp6V7jmosPrn2LDqxj9GewONKKGheQzGwi4nNY5UANLjY8ZPVmUOuT
 I9nRT2XDg+FBCj4kZJfTEbsUfz7c7JErLu435N67+YGW+HR1Ch2jAV1BqC7BoIR/DeNqJ9/LIgK
 H4bsqksZGzuUQChMrvmLDqhbJ83BgBJsGIAUGfOeGlPrPe9WrtSkcPFqS+FuHvcOVYqpU+CJxDB
 ti1/zAKlD2kALCveXrYiC4mGvZ+GPooAxbQirwgCRCqVjlLBOLM+WtluafkpytDU6aKOYL8YY7c
 gb3UXdKpl31zQQFFad7OeQie12Zg6R+h6kS0nLozXQRWipspdvSLJ7s=
X-Received: by 2002:a05:7300:2306:b0:36e:aa5c:7851 with SMTP id
 5a478bee46e88-38b27837dc3mr2577934eec.27.1797937439901; 
 Tue, 22 Dec 2026 03:03:59 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:59 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>
Subject: [PATCH v4 35/52] target/s390x: Use CPUBreakpoint arg in
 breakpoint_handler
Date: Tue, 22 Dec 2026 22:01:18 +1100
Message-ID: <20261222110135.3769238-36-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132b.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We no longer need to test for BP_CPU.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/s390x/tcg/debug.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/s390x/tcg/debug.c b/target/s390x/tcg/debug.c
index 58d9cc6e79..f89d4566a1 100644
--- a/target/s390x/tcg/debug.c
+++ b/target/s390x/tcg/debug.c
@@ -52,9 +52,9 @@ void s390_cpu_recompute_watchpoints(CPUState *cs)
 void s390x_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
 {
     CPUS390XState *env = cpu_env(cs);
-    CPUBreakpoint *wp_hit = cs->watchpoint_hit;
 
-    if (wp_hit && wp_hit->flags & BP_CPU) {
+    if (hit->flags & BP_MEM_ACCESS) {
+        /* watchpoint */
         /*
          * FIXME: When the storage-alteration-space control bit is set,
          * the exception should only be triggered if the memory access
-- 
2.53.0


