Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF33606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=znF888E1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVmv-00041c-9z; Tue, 29 Dec 2026 06:54:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmk-0003fE-Ro
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:35 -0500
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmj-00037l-3F
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:34 -0500
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so14635892eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545271; x=1799150071; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=edchRcS2cMVpKbPNfnVmR21vgk24Lh/rr2eXaOvEaeI=;
 b=znF888E1WXy4AIwMDaV4JpF0fIt9wh2E23ttDBtLyimw8/dGrlJ8p56dqyDY+TLxlv
 KqcGqz2lPqDOg1SISgkeA+jd1jKi1+vm4/RoVNkylcQ8IrAxBmItYdTC2b4uaWO4aMp/
 U190MvMEKQ2xnAbOcLqgIb8xTIBZe6W5W0QqaayMfX1vERzarROSvqy3NfIbNkwBBo50
 K3JbjKw/kWbipJfcFAcdNPfS1kHgRBeqajrSU/WxYFWRndrLUU10ju1wHmiH7Yjs0Y/O
 x5AbCGv3vcSPJxvbKykoi/2PSbSLpCf2GZS+POicGQNCodzIfzAl2BZUahAhI9FMCGq6
 93Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545271; x=1799150071;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=edchRcS2cMVpKbPNfnVmR21vgk24Lh/rr2eXaOvEaeI=;
 b=h8IvVicPS5VmcCw6rgxr4hvuFFLZKiS6+QNA4WtbphO6Jnu5SXtB7ZbVwFNsOd0oKx
 GBE/EQjSMkw34gSBBq6uZIfSoXXcokYaUAvL1Nw1sVFQgZOMK0utD4K+QuQQQhFgy6kJ
 SWB8cYFo5ML7uIXJdiYpcqVeukPy9+ldFVHHK6dAC6XsNlH7KeXNqQ86f+xS+1qE7fMt
 s2eTWvKBYe8zSYLLtniahrY2zLW/V3tlrQFaGmLkj/7j/Mnv3ocgUjPcH+cED5PqxX84
 PJQhDwjc0pdRmkMTAbxNig0Y2AuiiLg6ooc/wIt5LpDSVUHX/7WRFNkEOApFnekc+N2E
 5c8g==
X-Gm-Message-State: AB4q+uFDq/KJk5hCISYyS5bzuVVNdMxKZHkoJtvnrlum6F8FdwlkG4t7
 agICFhkxnNwWdBwpZI3fDsxmaDKNyLD98AkC+DMQAYJxKd0UNLy70qtOVpSuvtC1gpYXC9mND3Y
 /6x2M1Ac=
X-Gm-Gg: AZFdTZfQ4H3jpUZu7GSiOs4j92DTZxq8sAj5TaWKBq3Ohfx8+DHmxif4UaB6Jq2w61I
 fZ7JRlir3lu4td6q3eRCaUdTUS6MhdHk51w5xxY2W9+H9wfPwJGII55+V/5L/g5S2yhriqQS7t0
 p4UldGga6bseVteag3eiQzgiwjfvPbsiSpNdqG0ZA20OOpIr9HAL1hA2zEpe+Z50TW+wRXr6qn3
 5yu5Ar1wX+Gw2n4mS00emiY1j5IZd2aBUnIcI+h/TkuaPJJvM0Ky9eDywsLf9SfX8UXpA8QYr4r
 wVCOtOiLC8YluIuCsAjTzli26h93RCd97n5L0RGpICtn0HeB1A4m2Y5UIIS7osw5cEZqxXva5VC
 xDUgthlFcclDlrMtJVOPhISgMPH98jQ7mTA1OS73xtv4uFvUWKOD2QvQnkFTN8kN6Cfdf63Wthu
 DgfpDIawpjxOfGTW98Q02eHC/RiLglezBxA7VK8yiNk8O+deOQ0m/dGvlh2E0SCLoLCE+dtSNY6
 92V1EJAA6XeSmeUWCZTGSQRhFDOrAnXt8Fc3B8yWYoxgEKOhuogwzjZ/D5mtf7Hdp/pUFQTZJOI
 7oCfBrMWbw9iS2Y37H3LhL0OH9Zy22LOmuoEIE3VT/Pg0HZBGDkN
X-Received: by 2002:a05:7300:6da2:b0:38d:d54:5ce2 with SMTP id
 5a478bee46e88-38d0d545f4bmr27666723eec.21.1798545271406; 
 Tue, 29 Dec 2026 03:54:31 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.54.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:31 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>
Subject: [PULL 28/36] accel/tcg: Update TranslationBlock::cs_base description
Date: Tue, 29 Dec 2026 22:53:05 +1100
Message-ID: <20261229115314.2458236-30-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1334;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1334.google.com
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

Describe the current TranslationBlock::cs_base users.

Commits that introduced target use of cs_base:
  arm:        a378206a205a target/arm: Move mode specific TB flags to tb->cs_base
  hppa:       c301f34e798e target/hppa: Implement IASQ
              ebd0e151149a target/hppa: Include priv level in user-only iaoq
  microblaze: d7ecb757d199 target/microblaze: Ensure imm constant is always available
  riscv:      55b490b58fbf target/riscv: Record misa_ext in TCGTBCPUState.cs_base
              1c88ab9e77bd target/riscv: Use the tb->cs_base as the extend tb flags
  s390x:      303c681a8f50 target/s390x: Implement EXECUTE via new TranslationBlock
  sh4:        4bfa602bc222 target/sh4: Handle user-space atomics
  sparc:      b453b70bd8e6 sparc fixes (first commit matching cs_base = env->npc)
  xtensa:     5d630cef4f91 target/xtensa: rework zero overhead loops implementation

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Anton Johansson <anjo@rev.ng>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223103130.81198-23-philmd@mailo.com>
---
 include/exec/translation-block.h | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/include/exec/translation-block.h b/include/exec/translation-block.h
index 418ef6f94c..1400daab8e 100644
--- a/include/exec/translation-block.h
+++ b/include/exec/translation-block.h
@@ -60,12 +60,19 @@ struct TranslationBlock {
     vaddr pc;
 
     /*
-     * Target-specific data associated with the TranslationBlock, e.g.:
-     * x86: the original user, the Code Segment virtual base,
-     * arm: an extension of tb->flags,
+     * cs_base: target-specific data associated with the TranslationBlock,
+     * as returned by cpu_get_tb_cpu_state() and part of the lookup key.
+     *
+     * Targets using it:
+     * x86: the Code Segment virtual base (0 in 64-bit mode),
+     * arm: an extension of tb->flags (CPUARMTBFlags::flags2),
+     * hppa: the CS_BASE_DIFF* bits and the IAOQ_B page offset,
+     * microblaze: the IMM prefix value,
+     * riscv: misa_ext (lookup key only, not read by the translator),
      * s390x: instruction data for EXECUTE,
+     * sh4: r0 (gUSA region end) when in a gUSA sequence (user-only),
      * sparc: the next pc of the instruction queue (for delay slots),
-     * riscv: misa_ext.
+     * xtensa: zero-overhead loop end distance and loop begin offset.
      */
     uint64_t cs_base;
 
-- 
2.53.0


