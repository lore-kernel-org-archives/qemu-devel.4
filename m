Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2F2606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=C/JP7P2z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxfj-0000Is-Mu; Tue, 22 Dec 2026 06:04:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxfA-0005bR-Cf
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:04:15 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxf7-00021f-BA
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:04:11 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38431138772so835038eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937448; x=1798542248; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Mxi5wIO92MAXA2ehzW5NgkwWYDmIAKZXA+GIXDXSGiE=;
 b=C/JP7P2zfF1eqgGc76GBTnL742U/sCukVqmz1UfcqSixOsByknvwyxIf9TI31dIOji
 7MEo2nbMOUOnkF99eD452d1A+gY9D2wT6vZ4z+LKJr9akEJ+vH8j81IqR8wtTQsq7pJS
 LvP2VXzjamyMktSUip2B2vnXvCtv6u9koodLLTaBEGLaLr5M3Zc56QnEtoX4+u+13i+E
 ap5+NSN/tgPEDrMIWygWfTl+ekxga8aiUJIkFaxDtlIuIZbdQm873SkrRVCQ9pLCLKkG
 dPhqBoS3C69/h5kNPfwah0WTJdSFT/CBqMgoUBF37Gc94ef9ua0jPnRkcpaD6szuDXsv
 WSGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937448; x=1798542248;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Mxi5wIO92MAXA2ehzW5NgkwWYDmIAKZXA+GIXDXSGiE=;
 b=ADKMWYaDoZuZVnW/IetzZGRXBMKB8O42VPRRl8N5phd5cdcFtsiccXheN6vu3L23M7
 Snddpw+TS2ZaTmhch+DX03aUkxtEL/tbxjIkrgFcoaiOAVM3hIP9oymAjSj3i4pdo8g7
 OUJrkothfZ3CoqC3eyIxP//yMl4hF5R5IA56NATnuicNxJnYfHfdWtGAezxE7xnwl867
 Du3uHAPNx51nAKTIS0PamaEnxVYhcHZNBlV6TirbU/Xu5DjYGvu2dqnrqQ5RqXIk4oFv
 fPTwqevzyZL9BTE42zo7dbZwOjdbWwLh6O0hV4Ue34UcjEN4HFeqAEZKatLpAdgRXW3I
 pNPg==
X-Gm-Message-State: AB4q+uEhC0wVWg4sh1G1OsGDmujj2Cb4s/rz/w4W7/uHERYguUqBteLD
 YWnviJM1DPgW6llwyH0nlwYFkGid76H3jWubjYT5ppNS4cDt6bF74vwiEQ0VGMKAGvwcPKEN1pV
 Hvfv87V4=
X-Gm-Gg: AZFdTZc1hZaSZAMAsGz/u99oHZsXYje8C6Z+rGatQ8cY1Qc2kZBH769LxmHjYVq5+Fq
 /WIzkSdON9bGOg3yeqXko+0bg7u02kXFZIfNqLfoGiYMkQj32d+Z/2T7YZz5Iqsv00dl06uco/G
 3F4/hxfPyZWweJ5tj3FnX05jfOf4afCIKhuYWembPx08pk/KuNodolKh6qT24cnTwx8NHAFLQ65
 Y11an7Zaz7Z93m2wiIBcZLsUdDr8A+OOqeX9tJqhJ3BegAYFnDhWa7z8ljY3udC1GAA8xdjCOjw
 ptMHzS0j8VuXjA4qDQ5wZ4pT8pFklG0wKUM1VJuiAvDrV8T1Q8DP/TfP2aN4HhI9r/588t8pntU
 K6wKr/YLtJLB7AZ94T2R7TiDgq5Js2Whk3Sasz+wm1CK+ymrBhxxPSUP8dNYwJUd15ELTdj3Ju0
 KR9aZPmZ6VwMLSXNcIabB5ZtAKr4t65okxe09XgNinqCGcWhQf5/XACXLg07O7JXDSjPfVYe56Z
 WSY9xy5pDcBhwOFGnieJLmWWTPaL3HOtk3k+YlIxWzsmRU1N1OmLawrVppToY4fOdPR0WrsjYGo
 pwAPrKGcj4lst4pmPG4N4uSgCUBeNT9XaLBQhZcG51X7eUe4VX3b9dw=
X-Received: by 2002:a05:7300:fd13:b0:386:9b9c:ef1b with SMTP id
 5a478bee46e88-38b181e8086mr2844718eec.3.1797937447849; 
 Tue, 22 Dec 2026 03:04:07 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.04.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:04:07 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 37/52] target/riscv: Simplify riscv_cpu_debug_excp_handler
Date: Tue, 22 Dec 2026 22:01:20 +1100
Message-ID: <20261222110135.3769238-38-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132e.google.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUSPICIOUS_RECIPS=2.51 autolearn=no autolearn_force=no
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

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/riscv/tcg/debug.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index d5d2ad90de..4f29be571a 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -1018,15 +1018,7 @@ void riscv_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
 
-    if (cs->watchpoint_hit) {
-        if (cs->watchpoint_hit->flags & BP_CPU) {
-            do_trigger_action(env, DBG_ACTION_BP);
-        }
-    } else {
-        if (cpu_breakpoint_test(cs, env->pc, BP_CPU)) {
-            do_trigger_action(env, DBG_ACTION_BP);
-        }
-    }
+    do_trigger_action(env, DBG_ACTION_BP);
 }
 
 bool riscv_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
-- 
2.53.0


