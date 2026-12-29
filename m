Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D543606A684
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=N4h7KQo1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVm7-0001bS-48; Tue, 29 Dec 2026 06:53:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVm4-0001WG-Ta
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:52 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVm3-0006Qf-AW
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:52 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38aa42d64daso10366136eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545230; x=1799150030; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4Z0LDehFOFy8Jd+q70zfybZ7rYL6k20wOuS/LbDYJi0=;
 b=N4h7KQo1SGB8yQtfLykvRLNAfcXryKkYDzkPPOyHLL/yIBKzqyL5lKi4mkB4vEhaOy
 BgmuKDUKKRoGu/azFFrWHiNe4PgR0VYXbhHIVnMCTZiRyTQPraUvpWCmxqUkforw3LMT
 kVOebkKBdj0besb968LTFs5euWfQkYw553zVV3DVRXJ+7PDJfjEFaDistm1BMTkpT37M
 E6j1l96nMKILquOhw3JVinfml3F+LzBWBtA9/xlFmaQlhUUIzUpwRvp0T9xIMnp4gRMo
 Wc9BQ27lXvgXb1WCcZ9s88OaWvqmlf0b2LlYnZcsGaf0c45+4CNiEs6BwX8Qqj9NKtIF
 agLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545230; x=1799150030;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4Z0LDehFOFy8Jd+q70zfybZ7rYL6k20wOuS/LbDYJi0=;
 b=VPv37w0ppxmXmQpRIsDXqyCXtxfJGHrWDTLMawDrZoGx8+x7ossIbLiMiirZvGRg3F
 XIcLgNU0uRifhPK9PxsFt2j6BEthEASxUa8Ti2T//uAGUjPP1oV1NmrF0e4zHLDHfcbQ
 0WyIDuAPji6IbjVTw6E2313P6+XjgwmI1XpHyhcmNZGEyse5bNk4OI05GrIft9/CgpHZ
 DEZZbWl4bMIKuc0v2q9SJf1N6nId1typQPp8P4UXMlWr5s21800qU1qHRH3SeEyJVaW1
 is/OMDVbPTShAjuOGIZthoyWTqzE4+1ioM3a9eF2q0QibuVYYcqBxmFGf/lzrjmW85PI
 DPdw==
X-Gm-Message-State: AB4q+uE8Rgn5dCQ6V9cmEh3dQ/kkNWVeFbzltfD4tynRLaPFvcLk9r93
 Frb+GcHWN9Ck19LMgTZkyFRjawV27vVCLtekg+gnDLRsZzlofrEM3+qSv1PucRtGY6y4qziGwJT
 5uQgwUXQ=
X-Gm-Gg: AZFdTZc3wdH+dRVYfQaO/DySW6MxeScJ+X8Sumi8KhBORgOqvoSrpv3O4qpGDK6mNws
 D1g4cxJEPlFLPNbOpG20jKsosh86TFDEiFwSixIiyEoURPoo0ZGwWhGhr/5Q/nHf0JxLpsysQWl
 tIVezAcAJLtGJhIPqivuCB4JE+xqlNLNEK9oGkwN0d7SXR+FHUIQevvnRzdxS1TNoh/E7VAVPp1
 ZKicDsoNT0/fBlEIxZhy9SUdIsDsUFdaNNW4jFZNK4r7hh6sT4+uGhMiOZ3RKFxMj0y2r/su0Tu
 y1atsB0OTl1m8jPvFBkCgTlRAyzm+wcy0+JyBtZ9vMKHDZyM0neM2vubO+JNRxX6WQds4XY2zzc
 7eAAgyQrHr3bvw8YjKz5AcW+GGTr/e2oEA7w4skFRz01ngnmq0zwBa2AojmxQkaAHpAshsare09
 1hNhopoimi8jowJqADFqa9ovuStHxVP3K6AtrTf8SM5xmqGNlHCXvvySgjNfdYtE3DMmsdPUj23
 3PfxANR5CZmuIkcRXB7hrHe8xYbigZnxzlLIMNigmhyf9qvdEDWArlFy5XoU7zY56MzAMPjgbIb
 Dn7v//CTbq5hsiO/ooQ74QC+FUdPKiSDsswoEYRr36hHxyOD91fM
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id
 5a478bee46e88-38b182d2085mr31007261eec.7.1798545229856; 
 Tue, 29 Dec 2026 03:53:49 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.53.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:53:49 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>
Subject: [PULL 12/36] target/hppa: Use 64-bit TB flags
Date: Tue, 29 Dec 2026 22:52:49 +1100
Message-ID: <20261229115314.2458236-14-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
Reviewed-by: Anton Johansson <anjo@rev.ng>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223103130.81198-7-philmd@mailo.com>
---
 target/hppa/cpu.c       | 2 +-
 target/hppa/translate.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/hppa/cpu.c b/target/hppa/cpu.c
index 158c907aae..1952867e58 100644
--- a/target/hppa/cpu.c
+++ b/target/hppa/cpu.c
@@ -56,7 +56,7 @@ static vaddr hppa_cpu_get_pc(CPUState *cs)
 static TCGTBCPUState hppa_get_tb_cpu_state(CPUState *cs)
 {
     CPUHPPAState *env = cpu_env(cs);
-    uint32_t flags = 0;
+    uint64_t flags = 0;
     uint64_t cs_base = 0;
     vaddr pc;
 
diff --git a/target/hppa/translate.c b/target/hppa/translate.c
index 905eda68ea..a8778097b4 100644
--- a/target/hppa/translate.c
+++ b/target/hppa/translate.c
@@ -82,7 +82,7 @@ typedef struct DisasContext {
     TCGv_i64 zero;
 
     uint32_t insn;
-    uint32_t tb_flags;
+    uint64_t tb_flags;
     int mmu_idx;
     int privilege;
     unsigned goto_tb_idx;
-- 
2.53.0


