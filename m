Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C26606A687
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=txSnLNUP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvb2-000488-93; Sat, 02 Jan 2027 04:40:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZm-0000nE-BS
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:39:02 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZk-0007WD-Dh
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:39:01 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-387486ad5abso17668886eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882739; x=1799487539;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=j+9tCmtb4rEAbPzmdFmyovSIhYj1hJEJPpkoq83eQL0=;
 b=txSnLNUPJE0904zl2ODdWYaNPczYyFvDRdUrAZoLO9Mrbehyx4Ub/nnufeS2fpfKSC
 TB3avqcBK/atlvVrw2CRNhZ9yxoo7LQUQr0Ml+1MUykm+bd8HbgirAfTw4J9ta1uKiZ0
 7/zOaWNtk/bPizY3IlbhGqCj3Viur7+IAIA0LxJE0Y5NMT6m+8/24D1BTceLGSV9Y87p
 ELrMRXmxeTDfNdbMgQ/tSfeoSHZ273aT21BgD2rPwICSCu3WptabDAE3p8HDPvZbLcQ/
 8A9sHUapgrXegXSSaz99pglO5JeHVmIHLbld+2OZY1/cLWRrJjp1V+Qa+9jSa7/PX/h2
 nWYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882739; x=1799487539;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=j+9tCmtb4rEAbPzmdFmyovSIhYj1hJEJPpkoq83eQL0=;
 b=LncWVhtzYbWpexb4tb4dgKVIjvHfVN6CO+TzIBSSXCqaNTETfDYKAxV6qkQSFs/bYE
 ocHJZ31Zt+052FBBjvLcFGeijBUivySlqQHzTikmSZuVQKGuPto02xk+++QZFqv4uCPK
 QUOD2s2VNAHo6XjQpT1QIkVbegFRjmzXv9FYJutx08hh5F/ps0VlzDR31+kbgDqZoUv4
 Qm+Jtam8bea/TKvNsNZdOXkBnHn1s1nRrRnxAEbTo2m0+hci1YmGMnNR4Frpc6t2agOy
 i1xVYWk/00HuSw0rhgjFYNiXxgkkrrFMZTYxTuO6lLvFJqqvNgKhnRB1AfN/N0LYbxuv
 lpIw==
X-Gm-Message-State: AB4q+uFPq+6G5IiXUXSi8B7YrROGOw0DxlCbYjVJA7RV1qJeFAOvHrW5
 9GNlH3YoECbWtug0vuxRxxnwaujtbxcm2Hecvgx23ijZ1cq1SkkOqVI7Gyk4vkdc7wjH1FNWX95
 sYC36kZo=
X-Gm-Gg: AZFdTZdbJUpJrIu/xKkRa5wa9JxHUIMDZfdLME6OdWO2oqJmPy+O6QbxF7A/KXJWFSX
 etqZz2+m7HT+eVFCZT/QsxSy0Grju5mrUpXwSmnN1cirFhwod5OCzt6F0KY+61GBVjsI34WVDCH
 kLFuQrSQpbtXTUNyIQApKWXbmktV7v9rbCQr5Ul7yGGk7A4Qmw09GJDJiXzYQm9nHR/WNDeb4r6
 yw3uUkR5nDVsEHV8SMAUyTdev0ZrYjOBKDviIO/Eq+N9UIMOhL8GdZ4PjC/0hO1BHs7E4cozLZ6
 1nr6tqo8yhuUChUeqH0fh3gbLDuVlF+GYG9u7ZKHFFTPTxc02JAPPF1RboFtlMGCKVntYC2UCMb
 0dwgxcW7d7yv0V4OT5Xxlv+K2On60/O8ptKQxjm/WES2ZMqadlKbXKY381cmjtc9cJvwe3gsrKu
 XHyeJ9LVxXrml53IQbuW9B7883jTlLp+6lOlBtrlytU5AHAs+/ZiDwOmoMC0WQqx3SJG30l3DQ6
 +C5TuTP8fGsvf9bHALc1zWIChd3oZxp7RSbiv2Fn1FYB7i00A/hZDW8voG1gDUOuUaFeaKpYkRc
 8d62cPUuadxFTQZ414Vvq/YpkNE/xuHUDCoC/PECkGc/E2a6dp3TifE=
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id
 5a478bee46e88-38b180cde8fmr51543691eec.4.1798882738695; 
 Sat, 02 Jan 2027 01:38:58 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:58 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 79/88] target/arm: Limit get_phys_addr result to GPC region
Date: Sat,  2 Jan 2027 20:32:50 +1100
Message-ID: <20270102093259.2313570-80-richard.henderson@linaro.com>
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

Prepare for get_phys_addr result being more than TARGET_PAGE_SIZE.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/ptw.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index 8c6e43b0a8..f3597396ff 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -4017,12 +4017,30 @@ static bool get_phys_addr_gpc(CPUARMState *env, S1Translate *ptw,
             .gpt_as = arm_addressspace(env_cpu(env), attrs)
         };
         hwaddr pa = phys_addr_from_full(&result->f, address);
+        unsigned lps = arm_granule_protection_check(config, pa,
+                                                    result->f.attrs.space,
+                                                    ptw->in_space, fi);
+        vaddr gpc_mask, gpc_start, gpc_last;
 
-        if (!arm_granule_protection_check(config, pa, result->f.attrs.space,
-                                          ptw->in_space, fi)) {
+        if (lps == 0) {
             fi->type = ARMFault_GPCFOnOutput;
             return false;
         }
+
+        /*
+         * Limit the returned translation to the gpc region.
+         * Note that lg_page_size describes the flushing region (ftree),
+         * while we want to limit the translation region (itree).
+         */
+        gpc_mask = -1ull << lps;
+        gpc_start = address & gpc_mask;
+        gpc_last = address | ~gpc_mask;
+
+        if (result->f.itree.start < gpc_start) {
+            result->f.phys_addr += gpc_start - result->f.itree.start;
+            result->f.itree.start = gpc_start;
+        }
+        result->f.itree.last = MIN(result->f.itree.last, gpc_last);
     }
 
     return true;
-- 
2.53.0


