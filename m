Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACC2606A687
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=I7bJEj5j
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvd6-0008RM-RY; Sat, 02 Jan 2027 04:42:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvcs-00086s-5N
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:42:16 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvcq-0008A8-94
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:42:13 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-3282db206d3so458789eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882931; x=1799487731;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7roXd0sSLwjd1mT1/5RHmZ494VcAm0nSOw/2s69F4ZA=;
 b=I7bJEj5j1vO4atXjBs6rIOiybfHlCezanN9NfjDYl4k7z41oQsWvuXHlWRu3ojo6c4
 MMHkr4QX1jwGgGf4ZE6D0z8u6fuF4ifStMxkPLHuLBEXY+qG8Tu6CUHrqpAoPF8A90WD
 Png9Fqsbg7O/ePEvaeFSqnrIWQAhAs1XOU0W540cfWA356Xsep+F5ncbkOc46c1NHToa
 udp2RE3wMRxWSc6/rIyN33RUsC+r7C+ErZ72Z2KDlk8x4s+THOZZ5VMX02vD5FOsDCgP
 MnYCK/1pWHCWK72mIbLjeFSydW3WzQAT7elr7AjJTMMKfzfqMcJr1OYDZEMXIw2fEFJL
 aPBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882931; x=1799487731;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7roXd0sSLwjd1mT1/5RHmZ494VcAm0nSOw/2s69F4ZA=;
 b=oPsvlUj2lpm2O27pMozdS9wgZpJGDMeFhsqA+Pyn1/W2rB7onlvuKGyVzZcD7V1+8D
 mt5c2ZiBIuf61uRb05eoSsksf2jgU6IP1VsJJOiYSn1pqZIGbxxwhJsq4yI2OymtVH+o
 GKBRft/x4tnWD/TPot0kOMZ+BCLUzubArCr+V8L8RQFc7FMf51APVvv2HPy7tOfbmraB
 7T4wgwd1T59E9rlyLTaylk33ycnCzUkulsTExTg5+LK1dKd40eKWaZMalR52KFU5hZ5s
 FFNlhMRhz1mBR026EEprIl/zNrLScJigTfkArMyIR9TzJVnuAm8TnzplzopbKe1QcEfK
 fJ+A==
X-Gm-Message-State: AB4q+uEaDWeJG6IZf3w8MKd8IsYpJfVIj6WxZJ14ceOuDoVRoMVvv/6H
 IwFisPnXdgtJtJDy9RLvBTckWQtngnTqydHVpAfkaI5hnJC7O+MkDvvgjKxBT8YbJ6JG5geRpSp
 XytyY32c=
X-Gm-Gg: AZFdTZcESxMFUpj59IclBrMKQCiCkM5SXW8INy1wp34gexvP/5g8g5lYGHPQXJnCfxN
 NVNLY29LYaz3dsY9/rSGt/hPe2yoxC2ls4wM8J4/uIJhTifh6FE4ssFU5XQofcVzhBMze7g6X3u
 vTT2dig25zlsv8Og82tJVmjPi0xsmylYHe3+Lv7dnfROFJ9vqOKF+vX9YXtUjbP1QGiR1R/pq2o
 OI+Y7GQe4dA4YCdFu0ClCvq033mJUhPDpJIvixwHZ6T4hBDTvFIQKZq/BNJqBt956g3Q5brTRY3
 Q9YGekMPRI+QbZhRT4SWyahqxLpCxlzAEzP1QIbielPLiTp5h3qitg/LbinunWJ1Q1sXJ5b93uP
 +AdNjl08XdvEPSjbUcKgjp28kGY8f2JK9IHryqL48hYCFdNItV0rPQ1q0/q7VPFiM2175FEBV0e
 2ud1SdtipUfxT/gPlDkcn1R+2IZCEB5z0p0SnYSo07OBorGnD40ftlR9yh1ktQl740zMdfBrTs1
 IdGL9MCIPUcKJ00y259mc1notw+NRiC/v1aeHcNu1m8cmeyXTZ1Le1ZWwEq+rDbd/LhTG+qkiEh
 VNUgg+N+C0DrWLKthz9fW81c81allkS60ycdOKYKafIGXuOHkwo/t9M=
X-Received: by 2002:a05:7301:9c87:b0:38a:bd7d:df06 with SMTP id
 5a478bee46e88-38b2791031emr56047999eec.17.1798882930662; 
 Sat, 02 Jan 2027 01:42:10 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d0f373596sm112030427eec.16.2027.01.02.01.42.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:42:10 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 83/88] target/arm: Provide exact page bounds from
 get_phys_addr_v6
Date: Sat,  2 Jan 2027 20:32:54 +1100
Message-ID: <20270102093259.2313570-84-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1336.google.com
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
 target/arm/ptw.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index b394a66419..ec0fad3df3 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -1280,7 +1280,9 @@ static bool get_phys_addr_v6(CPUARMState *env, S1Translate *ptw,
     int ap;
     int domain = 0;
     int domain_prot;
+    int lg_page_size;
     hwaddr phys_addr;
+    hwaddr page_mask;
     uint32_t dacr;
     bool ns;
     ARMSecuritySpace out_space;
@@ -1328,14 +1330,14 @@ static bool get_phys_addr_v6(CPUARMState *env, S1Translate *ptw,
     if (type != 1) {
         if (desc & (1 << 18)) {
             /* Supersection.  */
-            phys_addr = (desc & 0xff000000) | (address & 0x00ffffff);
+            phys_addr = desc;
             phys_addr |= (uint64_t)extract32(desc, 20, 4) << 32;
             phys_addr |= (uint64_t)extract32(desc, 5, 4) << 36;
-            result->f.lg_page_size = 24;  /* 16MB */
+            lg_page_size = 24;  /* 16MB */
         } else {
             /* Section.  */
-            phys_addr = (desc & 0xfff00000) | (address & 0x000fffff);
-            result->f.lg_page_size = 20;  /* 1MB */
+            phys_addr = desc;
+            lg_page_size = 20;  /* 1MB */
         }
         ap = ((desc >> 10) & 3) | ((desc >> 13) & 4);
         xn = desc & (1 << 4);
@@ -1361,14 +1363,14 @@ static bool get_phys_addr_v6(CPUARMState *env, S1Translate *ptw,
             fi->type = ARMFault_Translation;
             goto do_fault;
         case 1: /* 64k page.  */
-            phys_addr = (desc & 0xffff0000) | (address & 0xffff);
+            phys_addr = desc;
             xn = desc & (1 << 15);
-            result->f.lg_page_size = 16;
+            lg_page_size = 16;
             break;
         case 2: case 3: /* 4k page.  */
-            phys_addr = (desc & 0xfffff000) | (address & 0xfff);
+            phys_addr = desc;
             xn = desc & 1;
-            result->f.lg_page_size = 12;
+            lg_page_size = 12;
             break;
         default:
             /* Never happens, but compiler isn't smart enough to tell.  */
@@ -1412,10 +1414,16 @@ static bool get_phys_addr_v6(CPUARMState *env, S1Translate *ptw,
             goto do_fault;
         }
     }
+
+    page_mask = -1ull << lg_page_size;
+    result->f.ftree.start = result->f.itree.start = address & page_mask;
+    result->f.ftree.last = result->f.itree.last = address | ~page_mask;
+    result->f.phys_addr = phys_addr & page_mask;
+    result->f.lg_page_size = lg_page_size;
     result->f.attrs.space = out_space;
     result->f.attrs.secure = arm_space_is_secure(out_space);
-    result->f.phys_addr = phys_addr;
     return true;
+
 do_fault:
     fi->domain = domain;
     fi->level = level;
-- 
2.53.0


