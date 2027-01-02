Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12103606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f7C4rprh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvd3-0008MK-FA; Sat, 02 Jan 2027 04:42:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvcq-00085a-8z
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:42:13 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvcn-0007sF-VF
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:42:11 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-38acbc73b74so8897335eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882928; x=1799487728;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qYKXPUNM745y0Oej+gw9skU4ROz/j5ukO7AL1bK02hI=;
 b=f7C4rprhHs9iIjI4emXNoBvQaqIEjrYSJ4kp1JivROVOXRX1epUuD4mjxlU4j/cBs5
 38U7P2uxpA0Q92zL/2NuT49qp/ioy9fNh2VpkgARWD6MgD3CAFVSkQTxYu2kB0/Awuag
 Kgs9fUTyRsPZeX2nTQcaF/KywM/katmaK817B2LGs2LosbQrTJGu4yO7eUEbPVnKD3ad
 qmJc55XeU9WPD9wJykWvIPdlR3ppEVoBhzyxPek3X8T1HBqod3qAgRiGaCdvHcD8OHE8
 ucn8WHlNdlwMbZmMsCjOlgYMwfzf17pu18yaaLKYLTKk7eq6XVlbxxoQn104Gp+EMg09
 8c1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882928; x=1799487728;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qYKXPUNM745y0Oej+gw9skU4ROz/j5ukO7AL1bK02hI=;
 b=BzqctSmCv6+9SMr1mAyDa+MPmzAJmUBJ210nxNan0Pu6wykHdPlAbHM0I9u0NqgKDt
 Q4Vimddpv/y/XbNDgXAGpskP63fgtbLceJahgqB1iUY1D8NiK8f9crn1gyGQSdWARC1q
 flsvHeY0bo5diVv0qrpQaXCSNQxiY+5BZ6y8C5H2KDG5dRdTld/ExUN/umZObF+MRCw8
 g3Cuscuxbil3/TJUh9lRZC9V2K6XQWuWc3VTA+WpGzD9EgQ2iiNKyHVD/+KTn5SVtzTs
 plsKNS7YJ7f/kaEa79UzJ3Bs1JGRMWIcLA1sXlGv6737UCs9i0ywrPwBqFl369yadox1
 eiWA==
X-Gm-Message-State: AB4q+uGf37tCSJNHBDqyzmbhpC5yBlBZINgGVwkZv9sCsVd875mor+K9
 xHz/zptgC8la7pAKFqW+UjFJU84r6+wzUui1jcGHQQJhXQfG6xBmLTLwxVIY7KSR0jGPe+PnxF1
 FMbPquuY=
X-Gm-Gg: AZFdTZf6EYgryiXZKc69cDXLe2XZoh8T2okBd9tfW8paqNByiCK9ummGcHxgOZ5xbPJ
 oqGWOIbMbZEB8xuiWyDDn0i5HJKzoCfpvJH3piVV0w15j8+Y5NXBJ6+zN4p9NZTSt2JIKIgv43C
 D1ZjAJ6AiPEmWWWhZ84vqz2ncbZaoaxwdN54bbH2gHlhhLHUAh1F98hIAT8itJItxyFkBBKCT/W
 ngwMrr5nKNAJbFYjdkM3zVIvaKfq2cJJYDuEnxfoTu7jU9KMd1SYQV7/ahuTuniZ51STIbTLkAC
 7FiYE+o4gOxNyKI2vMlhbuesfZ14SzbNSuNyeFV6UImOu9uXGfgpSnnR4J8QW9A/SauWGqFT3YD
 1zJltBPkje8dTFIjhfWFH9o729NZS3vztyi6oKFEpGGgxRhDKaW2KwlxQYZhdVRbVbvxgT5KjSt
 8r9iZAJeOYebOhCd+cmHAz+orMRO5XbPH3Ijq+MWAjpI0Ni74A8XIZhuRHJhsDbPeXbIVgu6PLb
 zYR6jlsS8hE88DoDrORrdXj4bHDjrn7hPOA4Etmiir9PvGTPIf6d0ACakR/jhPOsZ64qCn8+02X
 bgbg402sJcsHb3p3dYOQORAD+ZmYKrZA7JRxA9nNuz9AqPzSF41WbXoVYGpkXPXsP8JpPobrH/x
 5
X-Received: by 2002:a05:693c:65d0:b0:38d:2174:1145 with SMTP id
 5a478bee46e88-38d21741434mr30011066eec.13.1798882928489; 
 Sat, 02 Jan 2027 01:42:08 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d0f373596sm112030427eec.16.2027.01.02.01.42.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:42:08 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 82/88] target/arm: Provide exact page bounds from
 get_phys_addr_v5
Date: Sat,  2 Jan 2027 20:32:53 +1100
Message-ID: <20270102093259.2313570-83-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132a;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x132a.google.com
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
 target/arm/ptw.c | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index 8916d4997e..b394a66419 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -1151,7 +1151,8 @@ static bool get_phys_addr_v5(CPUARMState *env, S1Translate *ptw,
     int ap;
     int domain = 0;
     int domain_prot;
-    hwaddr phys_addr;
+    int lg_page_size;
+    uint32_t page_mask;
     uint32_t dacr;
 
     /* Pagetable walk.  */
@@ -1190,9 +1191,8 @@ static bool get_phys_addr_v5(CPUARMState *env, S1Translate *ptw,
     }
     if (type == 2) {
         /* 1Mb section.  */
-        phys_addr = (desc & 0xfff00000) | (address & 0x000fffff);
         ap = (desc >> 10) & 3;
-        result->f.lg_page_size = 20; /* 1MB */
+        lg_page_size = 20;
     } else {
         /* Lookup l2 entry.  */
         if (type == 1) {
@@ -1214,21 +1214,18 @@ static bool get_phys_addr_v5(CPUARMState *env, S1Translate *ptw,
             fi->type = ARMFault_Translation;
             goto do_fault;
         case 1: /* 64k page.  */
-            phys_addr = (desc & 0xffff0000) | (address & 0xffff);
             ap = (desc >> (4 + ((address >> 13) & 6))) & 3;
-            result->f.lg_page_size = 16;
+            lg_page_size = 16;
             break;
         case 2: /* 4k page.  */
-            phys_addr = (desc & 0xfffff000) | (address & 0xfff);
             ap = (desc >> (4 + ((address >> 9) & 6))) & 3;
-            result->f.lg_page_size = 12;
+            lg_page_size = 12;
             break;
         case 3: /* 1k page, or ARMv6 "extended small (4k) page" */
             if (type == 1) {
                 /* ARMv6 extended small page format */
                 if (arm_feature(env, ARM_FEATURE_V6)) {
-                    phys_addr = (desc & 0xfffff000) | (address & 0xfff);
-                    result->f.lg_page_size = 12;
+                    lg_page_size = 12;
                 } else {
                     /*
                      * UNPREDICTABLE in ARMv5; we choose to take a
@@ -1238,8 +1235,7 @@ static bool get_phys_addr_v5(CPUARMState *env, S1Translate *ptw,
                     goto do_fault;
                 }
             } else {
-                phys_addr = (desc & 0xfffffc00) | (address & 0x3ff);
-                result->f.lg_page_size = 10;
+                lg_page_size = 10;
             }
             ap = (desc >> 4) & 3;
             break;
@@ -1255,8 +1251,14 @@ static bool get_phys_addr_v5(CPUARMState *env, S1Translate *ptw,
         fi->type = ARMFault_Permission;
         goto do_fault;
     }
-    result->f.phys_addr = phys_addr;
+
+    page_mask = -1u << lg_page_size;
+    result->f.ftree.start = result->f.itree.start = address & page_mask;
+    result->f.ftree.last = result->f.itree.last = address | ~page_mask;
+    result->f.phys_addr = desc & page_mask;
+    result->f.lg_page_size = lg_page_size;
     return true;
+
 do_fault:
     fi->domain = domain;
     fi->level = level;
-- 
2.53.0


