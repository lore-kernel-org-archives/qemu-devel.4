Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F001D606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=t+LEG6LM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvd9-0008WF-KY; Sat, 02 Jan 2027 04:42:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvcu-0008B4-Ix
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:42:19 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvcs-0008VU-Ok
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:42:16 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38aa699ce1cso15911941eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882933; x=1799487733;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H9X3uyWsaZMDz+KanqvoHBQTMDX85t3zCWtPlxUgf/Q=;
 b=t+LEG6LMKvjfCifLn50M2gQwomhyubtM19yzp2DelNz76OcuF5sR5aqgh7/I69jyy2
 zCMGaq+fx8LZR4gOUjxo4jySF/rqC0qhb8P5wT0c4EJNYDgk19Ol24MRa2qOTHW8mNhz
 LsP1NAARNpbKxm1fznLwXdBVZSLQ5I9PU4GRgeFxSf6S2mbSy94QXBq1YOLI9t14uIBH
 aFMLUna/XiKmauvWPWC3CLR4HbJ7DD5UxJi9ZgXJULdCU3SfVYu9QyeAAYGV5lvDrzxd
 OFmOFgM95/rv7UBtgQye2JxHQebVrlnla9w6h01A9xDNfkAWlkq726M+ctnF0w44krx8
 ggxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882933; x=1799487733;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=H9X3uyWsaZMDz+KanqvoHBQTMDX85t3zCWtPlxUgf/Q=;
 b=xF/meWNXqaz0m50N5Yu7cNsTQnhkPuAii/0nNArDft3g3lvDMezITfIPoh36tTHlcE
 0XrTMD6TVC8uF1y5ntZXGZy4GvgnRpK1Rv1aK3obXH4OXHj+FHAK/1lYvoWjTEmnQkv2
 Xw0bnpIrDVOzAKcreJa/RXzHqF2dmzIdfbE7IKPveIrSr+FSJqko3W9ZiWEXGMiUlDrL
 QkaVVm5wk510Bo7H1YQQJGxwMe6Y3KOsFfqYT7IByk7koFTFbDSD8epu9RJrEO4OMB7F
 LhN4dWt8zEQut3hVbCHT6hAzPZ8VwOw5EgRcOIaHgsZjbeYLf3HoX1xEdBGQRtRlSft7
 qB8w==
X-Gm-Message-State: AB4q+uH4BJFdhB3jVrPzlSuemQZLizEsa/zF3eL8GuHJ1ACZLaTHp9cq
 zIwuqT1bIW6uvQ00lsJlbxZFgu9AbLtHWlqEkZo991I+/AWnOlr5ngX/HuVHl8xZfyaJ9amUdbB
 kiGiFLJs=
X-Gm-Gg: AZFdTZefM9yu9M+Afz6zQJgxiu8ECGBqGv+xATD+dYUmBfW5QaSrIsjOUdE0vSmNErL
 Ta6dESnyJ/lukNZPJhuUtGTWHL0DDzHSAI3ty+VyumuItrOQkFusZcumJqosWaRAaK7ZDznXryJ
 w+WVE4RN7c7hrKoMfzY+xSNCPZoyKxYwg9HVWsuAjvqKbmRbkLmLDH1aC4/BuPFtYz5fhQ94+7l
 /6PES6SxJzjK223ssQagwJX2ehuUJa5f4TKE+40JqCZqT3iZoBWKWRPs8sp8xuF/uz2eLaLQftd
 6J0VlXrlr0/vHTSLteMYVM0Ow4eicyDPm/TViMI4j9id74LcFQQvkZQsH/JTc0A8gotvRP+04rA
 AKm8hCJWHozzqcRaxHtcPR0fACA7T4JUJI3JQx6oOqiHfMn3kE88+zdCiNpW3Yw/WyvUwxN3X7E
 nUp4b/8po5J59g6YIZc0iYtSuByoarfIp8duJgw5BCJczeaSCaS3eD/VjIi/AlyDQB0KPBI1GIy
 mX+QlZIhZ86/BPIDu9OF1mvDmRvfpVfza1owIVtw/HSq4dpHCX1aDocPY5DVVZHvUxgnkXip1UG
 c/AouOwUezqrObnhuOh4YaDtZDVcVfrkPok8AEoAiTAVAW2i0jmorDE=
X-Received: by 2002:a05:7300:7312:b0:38a:bdf8:e70b with SMTP id
 5a478bee46e88-38b278c53e8mr45839829eec.24.1798882933139; 
 Sat, 02 Jan 2027 01:42:13 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d0f373596sm112030427eec.16.2027.01.02.01.42.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:42:12 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 84/88] target/arm: Provide exact page bounds from
 get_phys_addr_twostage
Date: Sat,  2 Jan 2027 20:32:55 +1100
Message-ID: <20270102093259.2313570-85-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1332.google.com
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
 target/arm/ptw.c | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index ec0fad3df3..384842a671 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -3797,14 +3797,6 @@ static bool get_phys_addr_twostage(CPUARMState *env, S1Translate *ptw,
         return ret;
     }
 
-    /*
-     * TODO: Legacy encoding where only lg_page_size is significant.
-     * Reset to the S1 address which was overwritten by the S2 call
-     * to get_phys_addr_nogpc.
-     */
-    result->f.itree.start = address;
-    result->f.itree.last = address;
-
     /*
      * If either S1 or S2 returned a result smaller than TARGET_PAGE_SIZE,
      * this means "don't put this in the TLB"; in this case, return a
@@ -3819,8 +3811,19 @@ static bool get_phys_addr_twostage(CPUARMState *env, S1Translate *ptw,
     if (result->f.lg_page_size < TARGET_PAGE_BITS ||
         s1_lgpgsz < TARGET_PAGE_BITS) {
         result->f.lg_page_size = 0;
-    } else if (result->f.lg_page_size < s1_lgpgsz) {
-        result->f.lg_page_size = s1_lgpgsz;
+        result->f.itree.start = address;
+        result->f.itree.last = address;
+    } else {
+        int min_lps = MIN(result->f.lg_page_size, s1_lgpgsz);
+        int max_lps = MAX(result->f.lg_page_size, s1_lgpgsz);
+        hwaddr min_pm = -1ull << min_lps;
+        hwaddr max_pm = -1ull << max_lps;
+
+        result->f.itree.start = address & min_pm;
+        result->f.itree.last = address | ~min_pm;
+        result->f.ftree.start = address & max_pm;
+        result->f.ftree.last = address | ~max_pm;
+        result->f.lg_page_size = max_lps;
     }
 
     /* Combine the S1 and S2 cache attributes. */
-- 
2.53.0


