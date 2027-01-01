Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0059606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 04:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GxnhTAtR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjUfw-0007tH-7X; Thu, 31 Dec 2026 23:55:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xjUft-0007sh-TU
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 23:55:35 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xjUfr-00088h-A0
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 23:55:33 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so20046956eec.0
 for <qemu-devel@nongnu.org>; Thu, 31 Dec 2026 20:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798779329; x=1799384129; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7s8VRmzT3BbEFuv1ZQ+f4CBe+vjTqC/c72uv1C9kxAk=;
 b=GxnhTAtRJmtOqXjmhYKxAru2w/nCX2jb70I6ji29fLbV87PSvMZ46ySNa841PHncgm
 PJH+AQkuUe6sQ6/Wrfvh7AzQOxl8/lG4N/XS2Vvby8CPcdv20dTg0nVBwGIXFHUwfb9q
 iYLje2Y19z1A0VnsORgtLZZPkXj39/9+nWj/LRhbiteWdTnZigR4ZgYBTUzv0sVfrKrg
 bYwj+2pRR4FuZD25MxiZFnkS1UJ23Cl+1jjrTNr1KInjhFAgyKRgNYEz0TrZxgthc52l
 XO1M3X8ROEuVFR7e2XCeU+bXUhPlQkmIiSBqyohUfQ0TakMuJewrdxPNS9OfjPEDg8Ce
 zcjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798779329; x=1799384129;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7s8VRmzT3BbEFuv1ZQ+f4CBe+vjTqC/c72uv1C9kxAk=;
 b=c6G28a49FrQku8L59Ob4iffUMhRivR3jZmtdfnsBtuoEvUU3UhLucxf9oDcXD5XrVQ
 2esT0K2KUhkfaYgXyNOt6QnNwXrEgNZ52HDihbSWaEziGq+8jtB6LXuNGTbLnSUG+boj
 pEJ2DLzrGFpBSgMpVboQqifp1JIw5Mw0/7zSS+NMrIlpWfJ83y5MYAMYIHlqMx5D2lWK
 cZrSkr+A4pYl7HQ8H8x9R8ZYkN4bupsdzjw3nKL7htG5XU7+d52U6rG+njHDc2kJIkcw
 o6QJK+uLEFfzrZX7sZSuMWBG9PfNidzcaW/wP57MHVuRwYCw6QIjGoxEKEoj8oQxgdUs
 eZ5w==
X-Gm-Message-State: AB4q+uFSljA0z1xnGyfYpEkluBXu512m9c8a99wTa14pTIsFDZf5F9ws
 xMwR1v83IIYoKEYejSY8Jzu5xro2qLkC/Ib6gOVUueRf5c+96Tf4PRN9EDYgNUQUjR/1Jd7LQ72
 uLIUJcE8=
X-Gm-Gg: AZFdTZdROiTrcF14RHhoMI9MHjbpLGWEQSplUk0ljzkNhrglGaOje7yeKm73dRz+MXr
 kMF2qUL09GeZse6rKbJUHaMzQip7RHMNMYGM2r+mTLq/sUruT3ZlQJON0kYWks2oB8R2oktMjKG
 SXag0RHxplsO75WJ7RSJBhi2todM6RXT+iwRiIwCD9SqoG8hoL3UErSV99U5CIz11m5vG2YtNRP
 iSQTDw4gieARAhnoNUT4Dd2KcQNlI03qD5e6+hNi3qONUf0ayjC0zk5W57L6Nnwre665TKhYK6Z
 +dtHg33qpTY0ajtN8H5MIEua75PA4g2kR5WGVqsoaIsZfrLzr2biDFzRGguE7IQ4+bqhYj3k9LX
 7PFtOlpFVBV9UVOhmQiSxz6gfTtswmzroNzf3LTjylOtSGBQ8M8E38+eS+TeT9Dv8fjfQR5ZxPb
 VsILKm1jZCjO51znLT+Sxwwprc1t03gOj/AizhbhTO5q2KI459qq0jPe4Ekkh35j01ZkZRkM/+u
 WMFg3P4uMIUN4uOYoGV7ScTGRpHMPNh7Ckv+5r9goPGDx43pKEjGa4oQodlEEfZjhoa8ynClpyx
 l9yvaxbdKh26kvY0/u/o8dIhyUF05PZjh0BpP/fHXpayoDE6j1M+7MuRDwVJXNgvhzZQAAZX/0E
 j
X-Received: by 2002:a05:7300:3b1a:b0:38d:8e2:1cae with SMTP id
 5a478bee46e88-38d08e2207fmr39824482eec.26.1798779328659; 
 Thu, 31 Dec 2026 20:55:28 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2cc2384esm67000232eec.9.2026.12.31.20.55.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 20:55:28 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org,
	qemu-stable@nongnu.org
Subject: [PATCH] target/arm: Flush tlb in gpccr_write
Date: Fri,  1 Jan 2027 15:55:22 +1100
Message-ID: <20270101045522.958602-1-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132c.google.com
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

Changes to GPCCR_EL3 affect whether any given translation
may or may not be allowed, so we need to recheck everything.

Cc: qemu-stable@nongnu.org
Fixes: ef1febe758c ("target/arm: Add RME cpregs")
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/helper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/target/arm/helper.c b/target/arm/helper.c
index 5e1b867fed..44434e7d18 100644
--- a/target/arm/helper.c
+++ b/target/arm/helper.c
@@ -5207,6 +5207,7 @@ static void gpccr_write(CPUARMState *env, const ARMCPRegInfo *ri,
     }
 
     env->cp15.gpccr_el3 = (value & rw_mask) | (env->cp15.gpccr_el3 & ~rw_mask);
+    tlb_flush(env_cpu(env));
 }
 
 static void gpccr_reset(CPUARMState *env, const ARMCPRegInfo *ri)
-- 
2.53.0


