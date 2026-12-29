Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECF3606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TzINJPku
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVld-00014w-MQ; Tue, 29 Dec 2026 06:53:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlc-00014Q-Kn
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:24 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlb-0002Cg-1G
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:24 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-3282db206d3so10188049eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545201; x=1799150001; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yyYHmrUbiAd/qlEnX7ZLiOz5UXSWwMKtMvKyOQdNYho=;
 b=TzINJPkuPBCRO0Y1C7tO3gbqmMCPSLGN54ilERIggbp7Fd/1TNuo9kFZ6MeT2wkZmo
 EucZCw9qHp1omotIhFNzyEfMzPK5+O0GP9Xsp21G6joEn2bjFqdJMClCHFobplcpNtLe
 PBREsFYH/wsNut/LXTaLSnb61LSvi096Gdx1nEQbpYwswZoxBRrHapMWy45H2FWe2mxG
 pHrSjd3cc0pKObwoOtbb08EngKKCdOQ5PR0+7G49qCJhoEdMMH5etCe6V+IWm/i9Isy+
 GAb5SueXDTP3LeJSZJViyUb4yIQ+2scp+nG2ri2RGEUVAYWLtJrAHLM9FEh2wKXZiKJ0
 VaqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545201; x=1799150001;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=yyYHmrUbiAd/qlEnX7ZLiOz5UXSWwMKtMvKyOQdNYho=;
 b=wha39t0gt1iS1LLHlxTO3Er42VQyEyFY+w7krYUchUEsRNXOWTxJ1Wgmh/tJdgJuC3
 qZBOk04lpmA0c9ihDaMDjCHw9zj3YMftTCR2EjaO/DFMzVCEE8fRTFIzpiDmvg2qHWyd
 p4lIh/3xJFKn/NzMO+iOKL2GY2SQlSsXYQG1hF+cJBBCPX5Xoohr0/5Q9iqdzPNCwRrC
 fzwoRlPiPshYur/Bh21kxoRJcEjz94fat7EnWTQ2F3w3/ybgTppK0uOt5OoPZXkXWtWb
 G9KCREbkfIvErIMnvzWZHXCYJtl7KEFgmg/xQOY2U7LQTiJWkmNt2ZqgKiHbGD4pDSqc
 g51g==
X-Gm-Message-State: AB4q+uF6h5Uvh+FpnKeVdvxeGu/dZrRDwkFwvy0WEt1EGLqNjJaaLSX3
 pFmLN5iFDX/+zz4+6/VACobVu2BRM26Z5Zr+85WlQ5BxtoctYEquDLHXFqiGMq/mVyNmbO2CtTF
 8mThoxgg=
X-Gm-Gg: AZFdTZcmj0vw1EuXiKI52Mj/R5RFsxeaMyNDqL6yBvxTmacImoxZs+YhRcvlSlI1X5m
 gH2ILCdDsRYWK20vyTXZgl4Nf/U4OewrVdyn/7q8y1wQdXJad1p+Fpvi1sqAefRWXR0xL0Uo9Tu
 FKedHhMCcOtI93DzN+jZe9ATZFlo00U/iH34KKO36+MNA89lQVrw3u40q06Au38Vh55OIF3BjS/
 4HlITQRnAlWsumkXz4sU1gsOueEHtJbCLyJOe7TOA6SQhjp8kLJMkkXq9f5Qeq9pQCsyJADjP+Z
 k7LSoBBN16cA8K17DlvwBo79KygM6UjTU1pITI/AVI+/2eWk4176g0EtyTER0D2W/6nuhg6yQ/e
 xYml71czNdfJrXiVXKrEJdclTTPbBnT41NUjyQo2hUVgKpfHYPPfoFXD84Je31khbA3pDWUtUW8
 1gk4aiFD3WyECX8+RkmTR9YvsHb+zjm4cRjMSCnR/FAxa9JHzL+wZ9wFcs8eaV//EVodNBFgn2g
 5k15H/bvt4ZEfCXoCP+06Al3Zw93hv+R1LK50M42B3Agb/QeDHtvqr1tRHfO9kcXkKQXSrcsjde
 qZl/2ji+YHCCIYDbCACd69cqFD5R5I0115Bz6BwgcxgZjOjZbzAt
X-Received: by 2002:a05:7300:8196:b0:386:9a67:3be with SMTP id
 5a478bee46e88-38b27a88b26mr33945631eec.23.1798545201186; 
 Tue, 29 Dec 2026 03:53:21 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.53.19
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:53:20 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH] bp_wp_hit is system-only
Date: Tue, 29 Dec 2026 22:52:37 +1100
Message-ID: <20261229115314.2458236-2-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---
 accel/tcg/cpu-exec.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/accel/tcg/cpu-exec.c b/accel/tcg/cpu-exec.c
index 8741a003e6..db02f318d2 100644
--- a/accel/tcg/cpu-exec.c
+++ b/accel/tcg/cpu-exec.c
@@ -366,7 +366,9 @@ static bool check_for_breakpoints_slow(CPUState *cpu, vaddr pc,
     bp->hitaddr = pc;
     bp->hitlast = pc;
     bp->hitattrs = MEMTXATTRS_UNSPECIFIED;
+#ifndef CONFIG_USER_ONLY
     cpu->bp_wp_hit = bp;
+#endif
     cpu->exception_index = EXCP_DEBUG;
     return true;
 }
@@ -690,7 +692,8 @@ static bool cpu_poll_while_halted(CPUState *cpu)
 }
 #endif /* !CONFIG_USER_ONLY */
 
-static inline void cpu_handle_debug_exception(CPUState *cpu)
+#ifndef CONFIG_USER_ONLY
+static void cpu_handle_debug_exception(CPUState *cpu)
 {
     CPUBreakpoint *hit = cpu->bp_wp_hit;
 
@@ -699,6 +702,7 @@ static inline void cpu_handle_debug_exception(CPUState *cpu)
         cpu->cc->tcg_ops->debug_excp_handler(cpu, hit);
     }
 }
+#endif
 
 static inline bool cpu_handle_exception(CPUState *cpu, int *excp)
 {
@@ -717,9 +721,11 @@ static inline bool cpu_handle_exception(CPUState *cpu, int *excp)
     if (cpu->exception_index >= EXCP_INTERRUPT) {
         /* exit request from the cpu execution loop */
         *excp = cpu->exception_index;
+#ifndef CONFIG_USER_ONLY
         if (*excp == EXCP_DEBUG) {
             cpu_handle_debug_exception(cpu);
         }
+#endif
         cpu->exception_index = -1;
         return true;
     }
-- 
2.47.3


