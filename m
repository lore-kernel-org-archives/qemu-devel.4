Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B83C9606A330
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xLaewgf0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVmO-0002KT-UW; Tue, 29 Dec 2026 06:54:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmN-0002Dp-3N
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:11 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmL-00080k-FX
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:10 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38adaf3b69aso6559784eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545248; x=1799150048; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Koa3LGTuGhrjKOTFpObaSN4at6BsOT1WPB6E+D+lJbo=;
 b=xLaewgf0BwqNwpjTwcZBLprpiG96/5pkNH67jczi2EXG54/TVK4zbs3DQkg5DHkYMO
 4e+AR1Nj+fNN21HpBw4Dd9BoaexOqeBCyiG4bx+Tt2Bmk5JiHr312BSJ2sBgKV7Mfu5z
 co08x4qZMTPYJ/LFwYs6HBmpixLCWPbeHg0360zn1N6NMMiUjaHVYy2ovxtfSaTETcjQ
 4N7mPCiTD6JG2xUg2F9iynaUGo32VEkZofxi9SXMTVv/xYbdQto+vV5BvkB9RivshuP4
 L2xT8jGr0MWREsaUxLRPMtkIhizAEa4HaQs8janZ5PWPMhq7qXA8Dk0eT1hSFLcIDnvw
 G7dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545248; x=1799150048;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Koa3LGTuGhrjKOTFpObaSN4at6BsOT1WPB6E+D+lJbo=;
 b=nq3+BXU9+Y1Nn7mzXsBtwM4sIyNvuNGZf9yEymrgkG/gLMaqKwquXopuRL9x4lT9JF
 NaXxUMZYf6kUvP+94iReCSy0gMbhzW0q20IkBEUKg3bcS8s8he3JpjhJjA7PmLA6ISwQ
 Oj3mKOyvfrD9PAeOgbcmcG20DjoRgaqXmVivnK+v98FjjJfUhs64YDpjaki2e7IFeh8N
 HsF/thCjbYvGYmzCEeShb66obSjOvoXN5RI5cbD0NluZ1xsn28IX78WBOD8+M5s6VH1V
 muDwFru9yqTsq8Wp8h1Qsj7pSxtb4tkz7xj8LNhlAPm2f4y6cyeBiVSF598w4kmdCuKl
 pq1w==
X-Gm-Message-State: AB4q+uFH3lbThuHdFiv069/P+zk/VXt1DsHgvgsGyzv0RyOYibnzYco9
 f2s5wilnxqEczqhw5b4TE3FLpZWSqfYnsIdMVfXM0Z8oOj1fva7D3G8LEGmxlgvichFUATbZLX1
 8REgztRc=
X-Gm-Gg: AZFdTZdLlLxDoNZt6sHr4dmgcBkCwYJgYNNy+Dcs0LLnsjrieDrOLtQ1SrD1D6Iiboo
 D7B1WAczd+3iP8Lw5OaNZw+he9noTz8PYn0oZhB+Sfu0km+axRy/QhLI29nfQV4Ij+gmssdEVPz
 jpxaeKoWJUuMktpbLc+4P0xKdFOWq9pWxxF9ZTT0+TtCRMVJXEnzvXDXe+OWgOEADbCma7fh+6A
 0Smmy3XaY4XV/45+2MeJlWmFSOVN4utG8y4bAAjjXIG8MViqDTcLi9xGW9Xp6YyMOouOmEs+6PJ
 GI5rZl5Q6aFrtiAVObTgubBguMBVRXDAalMaXQ/kN726F4ex2/RrpsnOW32t//Ry2xHRY/AeARz
 k3LCKjgk+eipB6Nn+w1jDjTzgtt+9+Lf4X1jNeEACdaDztX/kB/6fiGhbt6nN0Yk+FXPHe9RYwF
 0J3RH3/bZ0gTw8E6W0hpSrraRpatkm8lhGGHBSayitYrL4ssN3SdaoXVARIjFATSObzJqsmjrDc
 9+zZKbGEKRo63G0+4bXoVZcB5i6iPe8rHIY5LY+WYmwUdRlrC9m5IS5DQP5eSJ/GV5hyfWGZGmm
 0EAXDYqeYcIPxfWV4VQX4JW3CALSmsHf+ZCenHqufWbRDO1EVFZUPjaFpCwhPNyAuwBPOQSP4Pc
 =
X-Received: by 2002:a05:7300:2d07:b0:38d:1577:6877 with SMTP id
 5a478bee46e88-38d15778dfamr26730970eec.12.1798545247858; 
 Tue, 29 Dec 2026 03:54:07 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.54.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:07 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Chinmay Rath <rathc@linux.ibm.com>
Subject: [PULL 19/36] target/ppc: Use 64-bit TB flags
Date: Tue, 29 Dec 2026 22:52:56 +1100
Message-ID: <20261229115314.2458236-21-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132e.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

TranslationBlock::flags and TCGTBCPUState::flags are now
64-bit, use matching types for the values derived from them.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223103130.81198-14-philmd@mailo.com>
---
 target/ppc/translate.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/target/ppc/translate.c b/target/ppc/translate.c
index dccae25bb4..e7bb0e4d46 100644
--- a/target/ppc/translate.c
+++ b/target/ppc/translate.c
@@ -4996,7 +4996,7 @@ static void ppc_tr_init_disas_context(DisasContextBase *dcbase, CPUState *cs)
 {
     DisasContext *ctx = container_of(dcbase, DisasContext, base);
     CPUPPCState *env = cpu_env(cs);
-    uint32_t hflags = ctx->base.tb->flags;
+    uint64_t hflags = ctx->base.tb->flags;
 
     ctx->spr_cb = env->spr_cb;
     ctx->pr = (hflags >> HFLAGS_PR) & 1;
-- 
2.53.0


