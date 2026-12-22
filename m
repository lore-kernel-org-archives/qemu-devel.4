Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B36D606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f1U+NSRK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxfJ-0005hs-Iu; Tue, 22 Dec 2026 06:04:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeq-0004nq-SY
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:03:53 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeo-0001vq-NO
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:03:52 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so1326410eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937429; x=1798542229; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kwt/vqbaja4c9nmCdoUFtIkChgZw1AxTXuqyw7HOi8I=;
 b=f1U+NSRKQnk2jC24rlP9NMKS1eRJmdN7f/X5j7EPF45j9rUnHC8g+888gD27qrSqbq
 V88YuqjlwJbgPf6yVAQ1roNMq/4X9sW3r7DxpyDf5TqsZQ4nKyk2b6uqHZJnrcPia3P7
 4pPO7GLow4/dLM4uokZE+kAH8sYcm3bOJ7U0bFuHMWyZVblS8RnhtQVp0GaXtOvWsKxt
 ILwlQ/0/B9vgkU7QfI1dNfGjqFImOE4gPOpJkuFKabUtzSt81xxWhdavnY2fwd1d+0aX
 YhAnXYPVRBqqoN2PXeq4RpAPf9yyBebXZ+Qa0jnTfPnmeH3TiQXoGqVrFe0BcfifmmbU
 qlow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937429; x=1798542229;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kwt/vqbaja4c9nmCdoUFtIkChgZw1AxTXuqyw7HOi8I=;
 b=N8yD1uLE++/DdnmtF0yGfwhP/7TFTiM1wwUalIy81Ayu+3nmacCZkPi6dgo3o4ifI9
 ufpBg3C1KcS/D7MY8tI3LKKgW81oxkDx/fog1ntUVFtGvNUrcxdN3zChMcmI1pPvNYxi
 KXNTDwIpQ0/NBenzK2LlNwXrwCE/OI5NNRwG1kzHLC1lMi8SoYIV63X7oOB91XoZMEVZ
 sxhGTm+ybFZJMYVKSK+oG5pQieI1HORNC/VwpatVBqHCQqEwyjMvhNod7lfMnPCHf5nw
 cSzrf8guQBjlyibUbxDPtQNh12Fw705um9UhJSt4CqcQDuyXE45TnFOKbfr2B0YkGlgq
 SAoA==
X-Gm-Message-State: AB4q+uF2pqzXSrouMOC1GJd/mjaoC30kW5FRs/4pnUAiARtbi8CDsWik
 hs5GyUzivcG3Y8dPnlZVDoTzxiSPhUsI9T+AOd/IphUxUExQEcZ/b2RBtFVtMpwE0JOlpvQ4xal
 K1GrSJGg=
X-Gm-Gg: AZFdTZeTuNTBrpfpxkhh+7Ep8OSvN5O/dINoFgbFOzt0Ub+4IdkQOepnytAcSe2DJn/
 2VDMBsouo2ucaGO3mJc0tWQCXYHlXPC6dxpGEJPtqoslYqXbpgBcRSnrkKy1jOKp0iff3evl4jJ
 0rHDY60Ic2xefz03GdYUcs8rlCtJqNulfzj8CdvU49BLEUQsR8jHxGCfkoclxyKbH3s+v58z4L7
 x0QF6et1N6LREQz1PysK5nPUgnVgw76sgQst9GCyq33bOsH6m5ylO1EmgCNsCuFSbC4dzTnLKwe
 hhCjuKLh+a6f/MDOzS0PL6C1fFgw0KcN01+dOJmb/WfgmuAaOVWoz1AHD9xV7rwsUY21HaiDRB2
 ncKqh1uO6mSi/s+OJM2IISnRa5Y0kuyV04zcaTDUTjxnRsvI+wMbZuRrHTeWJVLCzEhaNirGCYh
 W/T4hnX7bmFvyT8VANyd9IrU2vP8U5ZjcpGTXywJm8CLcomH56hAEqLTmPYSns5SGZu0aacGVbO
 SlrtHDJvD5v1kg6Bb9xhQMniXIHpmRNGOTtEUGa+UrzKAmnec0CSUBc53WlVWAVa+xgIrQCANef
 Ku/0eD/Jnp/rrUOKqyvtK3Be5/UCJoLCnwxRqF4faBNBbjvTT25WFsc=
X-Received: by 2002:a05:7300:80d5:b0:386:548e:e533 with SMTP id
 5a478bee46e88-38b278b7c7emr2218793eec.18.1797937429126; 
 Tue, 22 Dec 2026 03:03:49 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:48 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 32/52] target/ppc: Use CPUBreakpoint arg in
 breakpoint_handler
Date: Tue, 22 Dec 2026 22:01:15 +1100
Message-ID: <20261222110135.3769238-33-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1336.google.com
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

We don't need to check PPC2_ISA207, because that's already
done starting with register_book3s_207_dbg_sprs().
We no longer need to check BP_CPU.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/ppc/tcg-excp_helper.c | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/target/ppc/tcg-excp_helper.c b/target/ppc/tcg-excp_helper.c
index 0d0d8b9f29..02289889ac 100644
--- a/target/ppc/tcg-excp_helper.c
+++ b/target/ppc/tcg-excp_helper.c
@@ -314,19 +314,15 @@ void ppc_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
 #if defined(TARGET_PPC64)
     CPUPPCState *env = cpu_env(cs);
 
-    if (env->insns_flags2 & PPC2_ISA207) {
-        if (cs->watchpoint_hit) {
-            if (cs->watchpoint_hit->flags & BP_CPU) {
-                env->spr[SPR_DAR] = cs->watchpoint_hit->hitaddr;
-                env->spr[SPR_DSISR] = PPC_BIT(41);
-                cs->watchpoint_hit = NULL;
-                raise_exception(env, POWERPC_EXCP_DSI);
-            }
-            cs->watchpoint_hit = NULL;
-        } else if (cpu_breakpoint_test(cs, env->nip, BP_CPU)) {
-            raise_exception_err(env, POWERPC_EXCP_TRACE,
-                                PPC_BIT(33) | PPC_BIT(43));
-        }
+    if (hit->flags & BP_MEM_ACCESS) {
+        /* watchpoint */
+        env->spr[SPR_DAR] = hit->hitaddr;
+        env->spr[SPR_DSISR] = PPC_BIT(41);
+        cs->watchpoint_hit = NULL;
+        raise_exception(env, POWERPC_EXCP_DSI);
+    } else {
+        /* breakpoint */
+        raise_exception_err(env, POWERPC_EXCP_TRACE, PPC_BIT(33) | PPC_BIT(43));
     }
 #endif
 }
-- 
2.53.0


