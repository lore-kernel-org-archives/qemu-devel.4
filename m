Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA83606A683
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iokTD+5W
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVlv-0001A6-LG; Tue, 29 Dec 2026 06:53:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlv-00019u-0M
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:43 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlt-0005LG-GI
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:42 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38af265f23cso13592355eec.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545220; x=1799150020; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NaYuJ9ocjuEl+TeykzuEeH7E4LlkYdT2lWmRdursams=;
 b=iokTD+5Wek9uk7i4BuKWUivGhczViXg2t96Alut/Ah6qNsoNXCfxe24sWln5GFwZUn
 s0LDFFlJqJubRwWgg5fte8dKlGBixMPjOLBSVUWi0Di8vpX5PLNW/ZIz+ZYaESCkky7u
 tD+EgX2bR/R0G0oiRsFVTHr9U2Yij1iE8QThLEmmxjD+iiI6XNPCSXOdUmy3wwK9x3Iu
 XtypEGRtflXnqPnGEKuooj1MS2EqJTpy2n9XrPAL1VZbaV9bnP7BfG++9NLNz9xhNPtk
 Hr925Z3RXuSnMLs9yaNoIHX2mT65fYi6nljmlxpl+F5alCsdZR/Efiuip/kU2LAy9knz
 ywTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545220; x=1799150020;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NaYuJ9ocjuEl+TeykzuEeH7E4LlkYdT2lWmRdursams=;
 b=U/5g4bt+4IKsQlMbH5ixcWvpktQ9EuRkJ8S1PZxqPtmvHIh6rG+OTjDLocI1lGrg03
 g8TY7jEktDQxpYEh6A4xySN591g4AXYcE2+2KCvjiHiHjqanxO4ZgivY+j2Amo1myhW5
 d4/KrOBP2NsOYNs3/Jr4vcclJ2O4JxSxev8mtPqyxCSmfzsBUmoRKYkkK5JmkXzBW7os
 jEAZzr7dAq4qXbpxT73MFgJr1DZ+m4VINg6YdQ3fQmrDvJmqwCU4/xK6B7GwgIopOYhX
 /FVZhQxnZVgneVMc+SwLW+G52flMZhIBzSTEDezwwKZPzJ79cYLJCjfIkAf3FtHnouzJ
 QEoA==
X-Gm-Message-State: AB4q+uGIboKMA9HJAMtFrT6SiE2oxeqHTMoFvRknzPBxf6Q8m0fJ06JB
 N1s+K+7sVqOSsm0LFSVva4gwIYpD9q350LiXOZwhjY9MSr2il9z+RJxTIWCgrVP1Olyg6S3jCC+
 njUskgS0=
X-Gm-Gg: AZFdTZf8dgctYSreuNTEsrVPYYJmLMyuELVECwDlXpEAXc7dSHkG6ZyY0jr9GFmHyy3
 jCs1jfNg6pnulR28aKk4Zidgo2VI6kB7STqD0CoTn12EJYgCz0+/rdBxak/G0wdDio6GyMvaN/O
 Obf1BlY5J+N98zUGUCzRo0PZeBgw/cYjItP30ehbaHVTosIxGaODK5LSqxDetEkSc/HbNkeGuvS
 mG88s+JMxnezSdc9GYWpMYj0LfE5Yg4V3QjkgQAai9UbgGb+zuVrVxsVu3eSNW0EoXLRgm/Gv08
 uxHOtm2MV8hAGIhuJxZoHi1bRtUnBmcGMJtB4MgtW5pJ9hSTPWkeb5QC2jwG/0yWNgNn7xs9Afo
 DzR+Xf7gs+wjWpoPU6/toJgaHKFAAYJFs4DEgRsG29RbXAqWkBKOW8YQvghjB6MedK4XEeC8uek
 oHJZHhQay50LkCpFPml9K+U4S9ro1ahYUjo/CSu+j0AnOdku1chp8soVijGqbFIXRVQsUJcJU31
 0aVSNU6OeQDPxSgu5sPGCqrDa+jysS7zdvqexSasBG5VW5QPP5q10DhwiHmO0WmwQEoteQsB+UN
 QOWbg8Uc4ct7oKXTCZTNZKWkt1ZjEcnca7NoguxC1E+6qx6Y36h8
X-Received: by 2002:a05:693c:8844:b0:38a:b414:e22c with SMTP id
 5a478bee46e88-38b18357f2dmr25259575eec.14.1798545219707; 
 Tue, 29 Dec 2026 03:53:39 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.53.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:53:39 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>
Subject: [PULL 08/36] target/arm: Update TB flags split comment for 64-bit
 tb->flags
Date: Tue, 29 Dec 2026 22:52:45 +1100
Message-ID: <20261229115314.2458236-10-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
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

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

TranslationBlock::flags is now 64-bit, but AArch64 needs
TBFLAG_ANY (15 bits) plus TBFLAG_A64 (51 bits), so the split
with tb->cs_base is still required.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Anton Johansson <anjo@rev.ng>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223103130.81198-3-philmd@mailo.com>
---
 target/arm/cpu.h | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index 7ae53ff55c..779f5122ca 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -2485,8 +2485,9 @@ static inline bool arm_sctlr_b(const CPUARMState *env)
 uint64_t arm_sctlr(const CPUARMState *env, int el);
 
 /*
- * We have more than 32-bits worth of state per TB, so we split the data
- * between tb->flags and tb->cs_base, which is otherwise unused for ARM.
+ * We have more than 64-bits worth of state per TB (AArch64 needs
+ * TBFLAG_ANY (15 bits) plus TBFLAG_A64 (51 bits)), so we split the data
+ * between tb->flags and tb->cs_base.
  * We collect these two parts in CPUARMTBFlags where they are named
  * flags and flags2 respectively.
  *
-- 
2.53.0


