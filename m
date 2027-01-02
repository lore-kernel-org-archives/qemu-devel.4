Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3DD606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 04:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwtCFJiV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjqXZ-0007Nq-Ok; Fri, 01 Jan 2027 23:16:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <apolivodaa433@gmail.com>)
 id 1xjqXM-0007KS-Dj
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 23:16:14 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <apolivodaa433@gmail.com>)
 id 1xjqXK-00026S-Bn
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 23:16:12 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bf4602d727so18131355e9.0
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 20:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798863368; x=1799468168; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=iPbq1duAGK+kDxWdVYHZ6vtDEPLbg9idJ2vdza/u7mc=;
 b=hwtCFJiVPji4XcEGIbYDe6FbBbJyDrcLC0XhQgvXkA4YW9ujvNh1Vxmeh3Gd4fRwCE
 kPwzK7wI+JlXH4VHw7eAmj40sltI2Bbf6vDzJn9UF51p8l7yBtvWp7dHdo0HKfSwfrXF
 dbighdiMAZ0ELa8tAdZy+se4CNr8i8ANBBIO7MXIXX/EhnAKEDt9VV5aKTQvuEUlJsd8
 GSEA2uuhm+lWgaFtiHUyP1aTiH2oOuvZ7AmPvf7ZmN6jJcRAB+bjwAdwlzUZO5bnQkx2
 wfR2YANrBzn+EU7K/IyWGS+abG68+YEZRumXFWl9u2oMbrgLCYUbce6zv9Ji9q9kTCBD
 /2nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798863368; x=1799468168;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iPbq1duAGK+kDxWdVYHZ6vtDEPLbg9idJ2vdza/u7mc=;
 b=X8YJe2vqIj2W1/4GctSZ+4XvX+1I7cNnOMLp9wCgyeHo1HxcfetiPdAqqnowoT6W4O
 Ar9qnf4iLkThrudYGOMt6PDqJVUl9EgPrVziGlOl90cGyZktuXQp3+GcazeQvcBELh8G
 n9hHQ5BaYnJQFMDQudyb9Uc21/AlwLtGctsh2Pjcv4+vODSfXtCxTfrAwC/sS0IRsY1g
 14Dxo2MJiHRt7IaSjQgGUfmalcuVkJkwWF+gz8U1keO03nFAFlmL0weCfKt8u+nej68D
 vqHELMGI920lDJ0rxoL1zwLnn4mDCVDv0EXWeG48TQZBqzxtZ4vSFkneRvib5BMGWrsc
 PuCQ==
X-Gm-Message-State: AB4q+uFv1FdbHhgA21TqnX0A2H47ZOSw7xNhXJLY2aLsuR45HtQJw9J2
 npxqKwtlmhEZpMjopl4K84X3QXPl5CzNrogkLxvtDY2ZplHSLJURuTDWZhQlpdwrL44=
X-Gm-Gg: AZFdTZeEKobplZDQ++WU3+vVpdd5BLU8zya+70TJX8izL4BWPJmS9vOeWRM6E7zquxK
 2zzUU91BHcUrhQglDsy8+ztI2rRE9GlwVKQy5/3cjKO2FuRHv/BouS+uiwe2hSDjrGREl/dBV6i
 rhDdzjiOoQBKCCGsR5LuuslIOA7Ylq2bCx/9ZZ7D+kxNug3l8iYnihjQX0o/4PURCF+9RByqINF
 54CT1IJNyI/T+yCoWSa288m2wvJYj/zkd4NEbmMdRENMJpqfO1HX1LzwLXwqt2riYvuSuiccLsu
 B2aa2/j5D4jasmkiyN2OR9XZVIUkdhhvTwaCHuUeeiam2CqKkDMT4SFHryo/YzR4mfYCxDWYAbM
 +K6tsQXaQQShj2DWpX6XqiGZKKE6Utn+eSiDedtoTIpUlER7vFmxsCc0FUXZPxrxumucJIuaXzv
 vWFRFued4JbtJ7/9GHXY1+hbSDxTs5zMhhT+3tLd1MwYfeFMz63ujzFL/XddjdD7kL6LewFUvjH
 Gj3GpWpieYYLQtjQyFhOaIarICnAi1BO4yBYhWSPqN4trt5Hq1x0fqHT7GsFO+OcUvkjpQTwNx/
 0TPtxy+d1cMEsyvUh9He/FBm+w8eFPclIOTrmIQZSgMNI68Wq6cFl1NUsRgf/Dcvfx1kbSOQK21
 R
X-Received: by 2002:a05:600c:e551:b0:4bc:450:d973 with SMTP id
 5b1f17b1804b1-4bdcf8c0f65mr418452435e9.13.1798863367530; 
 Fri, 01 Jan 2027 20:16:07 -0800 (PST)
Received: from kali ([82.162.57.219]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2bab3baesm692708035e9.9.2027.01.01.20.16.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 20:16:07 -0800 (PST)
From: Andrey Polivoda <apolivodaa433@gmail.com>
To: qemu-devel@nongnu.org
Cc: QEMU Stable <qemu-stable@nongnu.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH] target/i386: Ignore CPL and EFLAGS.AC when performing
 implicit supervisor-mode accesses
Date: Sat,  2 Jan 2027 14:16:03 +1000
Message-ID: <20270102041603.492955-1-apolivodaa433@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=apolivodaa433@gmail.com; helo=mail-wm1-x32f.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

According to both Volume 3A of Intel 64 and IA-32 Architectures
Software Developer's Manual and Volume 2 of AMD64 Architecture Programmer's
Manual, implicit supervisor-mode accesses of user-mode pages are not allowed
regardless of the values of EFLAGS.AC and CPL when CR4.SMAP = 1.

Currently, QEMU disables the SMAP checks for these accesses not only when
CR4.SMAP = 0, but also when CPL < 3 and EFLAGS.AC = 1.
This behavior does not match that of the real hardware.

This patch fixes this bug by removing both CPL and EFLAGS.AC checks when
selecting an MMU index for these accesses.

Cc: QEMU Stable <qemu-stable@nongnu.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: Richard Henderson <richard.henderson@linaro.org>
Fixes: 8a201bd47e47 ("target-i386: fix kernel accesses with SMAP and CPL = 3")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3221
Signed-off-by: Andrey Polivoda <apolivodaa433@gmail.com>
---
Note: trailing whitespace errors from checkpatch.pl are false-positives, since
they are created by git format-patch and are required for git to work properly

 target/i386/tcg/seg_helper.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/target/i386/tcg/seg_helper.c b/target/i386/tcg/seg_helper.c
index f11b55d136..099be73f32 100644
--- a/target/i386/tcg/seg_helper.c
+++ b/target/i386/tcg/seg_helper.c
@@ -130,20 +130,18 @@ int get_pg_mode(CPUX86State *env)
     return pg_mode;
 }
 
-static int x86_mmu_index_kernel_pl(CPUX86State *env, unsigned pl)
+static int x86_mmu_index_kernel(CPUX86State *env)
 {
     int mmu_index_32 = (env->hflags & HF_LMA_MASK) ? 0 : 1;
     int mmu_index_base =
-        !(env->hflags & HF_SMAP_MASK) ? MMU_KNOSMAP64_IDX :
-        (pl < 3 && (env->eflags & AC_MASK)
-         ? MMU_KNOSMAP64_IDX : MMU_KSMAP64_IDX);
+        (env->hflags & HF_SMAP_MASK) ? MMU_KSMAP64_IDX : MMU_KNOSMAP64_IDX;
 
     return mmu_index_base + mmu_index_32;
 }
 
 int cpu_mmu_index_kernel(CPUX86State *env)
 {
-    return x86_mmu_index_kernel_pl(env, env->hflags & HF_CPL_MASK);
+    return x86_mmu_index_kernel(env);
 }
 
 /* return non zero if error */
-- 
2.53.0


