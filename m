Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EA6606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ltGn+IEq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxj5-0007iq-LQ; Tue, 22 Dec 2026 06:08:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxim-0005ut-Li
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:07:57 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxij-0003OW-LW
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:07:56 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-386bd881d39so1336380eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937672; x=1798542472; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Si2pfMfpgBOvqESUNuDyEYRkJmxGLBjM1mEzTSI+lek=;
 b=ltGn+IEqnyxezBoGrIXsIjf1OxjjGLkJAOq3IQK23ii6YZOb5i5GkLALJDUBXEApLR
 fh2rmjD8SiPv0eQud4qnHseOyzcuzMTqCZgQK5POjcktojhJhtM+qaQ6aYyAkN2WpaRu
 8A/BVwOnzHgyiKdtShlI7aiy0gWJVdlIst8T7iw0x7ofbeTEjBWn9PYsMcB5pPPdHDMY
 0+uRTbks6gUCe0u/MZUhIZwa24TK9pMI+x6X1c4RNkuA93xg+6FZ4ZVRpZATlg6nFaxf
 KXDae7uKIaeRWRDR3eiyrFfZrlRsC6y/apHnvHrPiKkAikbTLD7HHj6NPxspzZQgghPh
 rJIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937672; x=1798542472;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Si2pfMfpgBOvqESUNuDyEYRkJmxGLBjM1mEzTSI+lek=;
 b=t0RRNGbjo0KSOwUIVt4B0l7UEccwwe2nKbDngGApQwOE6FyR/e7kyoNYyH+lT/MaVL
 gRX5tjXMmC4BNoH1uGkKzGUinNBzuIBIZrmlDejWC1jn/+gYzabvrpWumDOfVR3LNiQa
 IIkuWUwMGL5XtTrQ/auuEbDozvA+R/6VlTUUkEmuMYmycOe26n3vosvAIwQXFPsQ8qfG
 gkCCdiIppKs44Wd2WVf+/sfJmg2KE6/JXag/NikUGngPKQOdPhohNjt7o8LrZk/VQZ4K
 phfw66BnDgxqv14ssKCM+YrBm1FijTJe7kAxJ4rPQNSBdh596032OM4hrUGMAIcYHjVW
 HqPA==
X-Gm-Message-State: AB4q+uHUqWwoAThJDZoMajytTebpkCc9zbwieQbRz36qZjMOyVtPJgLl
 FKSBjGw7/jGzCs0lpnuvMBbEVJD1bj4xBAXQqpN10UjBb/XPwppVb3ufA1Y40AO8DzI+1ajD7SV
 jHv+H9nQ=
X-Gm-Gg: AZFdTZeXYSbOzcCS7F2FZm7qhTrQk6BGAYeNwiB+a+cFR+QJMF381nuka5rDgAV02V3
 Cj0sv3I+iPL4JdtVehpqu/gPxeQqKAPriVuZM+m6Fy+NPKgBNKaV3Ti0MB2Kwme0HwW6M1P1qdd
 Of0XGp43D9H1nmMIClWXmpD3SMCrXFEamPYJWkHNIdk8iS5RryCCtWHbn9PshhYqqxCCeCks8kR
 1lJaALjMfQuPTE5h/VNPFCbqnYSGPfvkOOTe1rYTQZz3ld2jHa7jLh34qlwKRdE3NPKHiXG3qEY
 u0vhE4G5SjeGgsE7VwMrUpo4/nOM7g2JRdp3E2WKmFtx1ayVSPogN96u6Sdc4duoDciCemwq2my
 Wrbcca6FXyimhk2x+0y4ljwEbTRcRvY26Kmt86wEkb9INkm/QGDh4UDoh9wlXdx7H0unoX8iQ9x
 2Xjr4ZfZQEJQkbLfaJcviPGAfLBhQ/dLM77Hnk/UAynp3Xa4hKRELEZ2ovthZteavNLgkiyvYZE
 EFOl4umpjYa51pn2NXPMIY1n2M0HHZTf448xhjfpirXOpstxvzVH1QSJl2JZK8NjkONHNUn9Oau
 LQP+SLfJ/iGFKIdgUjAAVKCoErkYDWGiMi+87/MB0GpNaqG9Pio5PJc41ujb9UwlMOLsKsCUjvz
 uWQ==
X-Received: by 2002:a05:693c:2d91:b0:38a:3dcd:159e with SMTP id
 5a478bee46e88-38b2795c505mr2306678eec.31.1797937672005; 
 Tue, 22 Dec 2026 03:07:52 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:07:51 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoshkevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 48/52] accel/tcg: Drop stale assert for vaddr
Date: Tue, 22 Dec 2026 22:01:31 +1100
Message-ID: <20261222110135.3769238-49-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1330.google.com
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

We no longer support 32-bit hosts.

Reviewed-by: Ilya Leoshkevich <iii@linux.ibm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index f2844aed50..83a3004530 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -64,11 +64,6 @@
 #endif
 
 
-/* run_on_cpu_data.target_ptr should always be big enough for a
- * vaddr even on 32 bit builds
- */
-QEMU_BUILD_BUG_ON(sizeof(vaddr) > sizeof(run_on_cpu_data));
-
 static inline size_t tlb_n_entries(CPUTLBDescFast *fast)
 {
     return (fast->mask >> CPU_TLB_ENTRY_BITS) + 1;
-- 
2.53.0


