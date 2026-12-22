Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA1B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GHBRzsgx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxdw-0002ra-3m; Tue, 22 Dec 2026 06:02:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdp-0002Y3-Ir
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:49 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdm-00007D-95
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:49 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38acbc73b74so1057496eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937362; x=1798542162; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=q31OpDR153C5gSuEDX2evbji2uAq0yDJHKt7+XXeNtE=;
 b=GHBRzsgxt6549C3pD/X2EDK4cy4ui0syYU7pXFjHGrpW+lF4uWHnmmLWvi61tMto2L
 MmNudSuigQ/mXdPnH9OR9XHHx9qy/0lvIAw45VQjT3mzOUlf9Q2gARjqCrnYNPbcVdR1
 rla1hrHeycA9OIELFPWpT7yVJP1dP4uA0tV2N0n58QHiDNWBk+V95vyQw+ANXIsgmZb9
 0cVVjskoMjxeu21cor+22dp9+zyHBemTeb8P0V/RPcEOY80Qi/gN+r/MZFym/s3kjhXf
 ULE7kQJUxTNikV/eQyWIVqDgm5euBEGf//n1l82mRtO9MWkVOAUCROuqedMzpts8kDzI
 8avg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937362; x=1798542162;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=q31OpDR153C5gSuEDX2evbji2uAq0yDJHKt7+XXeNtE=;
 b=bHZZqpZnkYgsefO0bDf/RbYpjpc7cF3P8TLiGgQT6NAPoDiR41NydkELhTSGdNkz7j
 7sDgPHycSra1ocI6qW/FOIRadFiKkOKWDSXNzvCm2Oait6YxM0Ylahus2YgXjooN/Xc9
 AeiGGBT6VfdzVpfXIhTU5SMcIUQbcjtB6m5e8s+kgnYm94B7TCh28JAct2QGEhh0M4hF
 zGEY4XBGG0Z6nseEU0hchbvKicl56HJ81ksGAOHzT9hgUB0k7TeljogA6HBE0plGiUTn
 pnLupeU3xwAcG7bU0VN7i/RSRwRFo8wEdi0S8tb8EXJsEyQmyglJPWZhoEqE3BBti/Yb
 vmiQ==
X-Gm-Message-State: AB4q+uHcTQUMsxE6sX4ul8vJHlC8FjWiZ5g+DgWXywCCGYNs2Zk8ujiP
 +A68gt06Nv/AhHb56zyMSKQ8lhA/gMOIRPeMR6YdUOeegQnoaK9s2o//umXNisIS07uF+5qADO1
 WyHKN2kU=
X-Gm-Gg: AZFdTZe6SX1y+jSaZXzCwZdvDm4yU10wGcJNNGJW1NcmAJ++gILiCgdYRVlZy9xGY3L
 XNtdx8d0u/rSo1824er5pM3ZV3+EQhJtMlw4qm6ojATHbskvhUAph3Ct2Bj0q/WLI9oj6XWzmz3
 3bECF54+1xyOWmQ/wWFgQ/NpRpQM3TvhNAAdbAujWpNFFbuMH28v3f2ZNfCvd0XN0LvF7hLDEMU
 frQ83beDXI9Xy/Ui8YIDCDGQLX8Zzyg5YtancEu3tm4nbQt1CwRfPKZFPcS1ThpY7DY0OVFiyM7
 9VnkUQUknwtkYdrjNM/6BUMMbbYTgeRIuzPwW3cusEm838nx5qQaesYXbNhd0YdOYZb/zFN358K
 dWsMLsEwSkqjfIKVJCzQ3FY/B8fIsIoyg/xQrN4+ProV7ZuN2qryNGTMuczSqs9fQ5Qi3O4j4bB
 q66UJEM6VuOWrLgxPbHMDe2Pe3eLGktWwTSzLYZ27AAMIiR1KxpZMZii6bbYwKDd/foBIBl7r6z
 1Ig/SpZFoipaWRfLBAei7SHBOb1i/3aYnl8ELVTdwECaGyQbouVidg/5i4ASG70OqeuEObga8NY
 gzu/ZdpLDGvNE9NbkYgBgTUPl4vRPNuX//cP33GObPZiTAY27mhxDD8=
X-Received: by 2002:a05:693c:87d9:10b0:386:b4f1:dab0 with SMTP id
 5a478bee46e88-38ad483713fmr2951379eec.1.1797937361924; 
 Tue, 22 Dec 2026 03:02:41 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:41 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 15/52] target/xtensa: Use bp argument in
 xtensa_debug_check_breakpoint
Date: Tue, 22 Dec 2026 22:00:58 +1100
Message-ID: <20261222110135.3769238-16-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1332.google.com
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

Use the ID of the breakpoint instead of a loop over all.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/xtensa/dbg_helper.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/target/xtensa/dbg_helper.c b/target/xtensa/dbg_helper.c
index 557a7852c8..b08bd03435 100644
--- a/target/xtensa/dbg_helper.c
+++ b/target/xtensa/dbg_helper.c
@@ -67,18 +67,11 @@ void HELPER(wsr_ibreaka)(CPUXtensaState *env, uint32_t i, uint32_t v)
 bool xtensa_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
 {
     CPUXtensaState *env = cpu_env(cs);
-    unsigned int i;
 
     if (xtensa_get_cintlevel(env) >= env->config->debug_level) {
         return false;
     }
-    for (i = 0; i < env->config->nibreak; ++i) {
-        if (env->sregs[IBREAKENABLE] & (1 << i) &&
-            env->sregs[IBREAKA + i] == env->pc) {
-            return true;
-        }
-    }
-    return false;
+    return (env->sregs[IBREAKENABLE] >> bp->id) & 1;
 }
 
 static void set_dbreak(CPUXtensaState *env, unsigned i, uint32_t dbreaka,
-- 
2.53.0


