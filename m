Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B914F606A330
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ysfdHGdD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVlg-00015o-HR; Tue, 29 Dec 2026 06:53:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVle-00015J-Ut
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:26 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVld-0002aD-7y
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:26 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-38adaf3b69aso6559338eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545204; x=1799150004; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UiU4UQePXMIOqTpcu/k4xJwo39qjXzVyQiJY++o694g=;
 b=ysfdHGdDYcIVf8t9ERdHBYkSgJULi5mycWPvxIViLtKOni3+wQMbKlMph7BN8UkZxb
 TFwmosldt6KWnD6vTYgJklwuDE9apEXIM3pVJ1ajL662T1PLnAu2kYEmkgyGK+a/bj2V
 71ugYlqJojQOu3TRwPRAg0NQiYTrOHDFTVcuc3OqT3bnAdiGPn7qHAFdsUSVs5JTkrkh
 rqucS8khlUNqL9Rux+t0sxen9gpYDyhG0quNa6MNtCN/S1btDv9qDxf9D/mA2lxRSzc2
 AVLV6V1xUxcew38cbX3L2WCv0PfVCf5WOBFG4J4Ch+IAsX2tEJJp9qkL/kVnIijADSY1
 wUKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545204; x=1799150004;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UiU4UQePXMIOqTpcu/k4xJwo39qjXzVyQiJY++o694g=;
 b=n4ImM3O0KfYmYdWYMLV34FzeAS/a7mdKcHQ7DNPrnPGkQ67Tl+k3SPTwi9IkgCZeKr
 kXgwBKJdSGgX61RY6X2G6kMj4ftq+q32DVaG6iTfky7Ox3GPj6P2IhjGXgaofqta2Xkn
 VZdbOWKUW21ZoUx5Vhj0zO9Jf/Jk5eCk31aqt9dj4Su9bvB5X957x8motI3bVKmo6bzs
 VZgI79EJuz84uEV1ZKv5Fvg+WkZjPjIIqmjW0p16VnlVgCrWwIOazrqGuM/DzbFzuHjt
 Sp7QUe2urhNvuK9IbS+dexSAJcrKYg70/MkOa1PsrLtAPBpa5IuIcpM7+zZFKnCMuVow
 4C5A==
X-Gm-Message-State: AB4q+uHpsxGeXEWJ9ejYgawQJKvFC4M6B2/zV6pzy4JuicJf+0GhGFEs
 L2TrPbhVWGEDvWoolzyPV+RUEG9cmdhK0WV15DjWwoEqjO7wT+8NYZZQc9Mzu6uzjl5HgOrD2XG
 VcPfpYAY=
X-Gm-Gg: AZFdTZfctdbclxEqKsGbAYybSyhp4ZiI7JXombHhB9+OJUJjEIrdYmKS2r8iBUwM6zM
 uYr2PHvHwBwq1Y5G2MdlC+OkVOOL2LoSD7oa+a7xhSuZbC54sTz8QwqEIkitl9n7GXIKD1m2XgC
 +uL4XMu/4TvLuhjcwao20CA7hjBwSx1/rsrElGEuLdPnjwO7ugHQa5qj9aXz2RfR6TR0OxnMcKN
 MxUCszq1UwFxqAuU2zo1Njs30jhRZ4yYOwT5izroDtuZJHd3JeaKMt2aq7/ZK4tunHKAEKTVp54
 ArvxlNPVJlSYVf8b20+nd9wArQxCqgmHeIVWKcbF01Kf5FlzU/1CT2F7zXnZYtqsU6kMBT37cGA
 fkKNAE+odK0t3OysR2RGiIw4rNDcz82O618r3xHD705HM+fXiNXtySEqPnK9+RCyWDd73dyxcIV
 3qp3rgaoIv30gGbVkhuQgRIAH67BLq1Ha3lHf5t8wz9dHFYs6lqEdwz5UesvWmt3YILOLYIyZ3k
 rG7ZErFVG5Iib7oXHB5IMLibJh2C6ceAjF9fdgVea3JyZcDSM41r8yinaWKwVWABgHT5G0aB15o
 cdu70lbuY30ClnWBewaAKCT14bcjWmwokIYvq6p4p5O3ZGwQKkTQ
X-Received: by 2002:a05:7300:6d23:b0:38d:290a:a201 with SMTP id
 5a478bee46e88-38d290ab644mr22247020eec.5.1798545203566; 
 Tue, 29 Dec 2026 03:53:23 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.53.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:53:23 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: Taksh Patel <takshformal@gmail.com>
Subject: [PULL 01/36] tcg: report error instead of asserting on undersized
 tb-size
Date: Tue, 29 Dec 2026 22:52:38 +1100
Message-ID: <20261229115314.2458236-3-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1329.google.com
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Taksh Patel <takshformal@gmail.com>

Since each regions requires 2 pages, a smaller tb-size causes assert.
But the user does not come to know about the error for it.
So replaced the assert with an error report and exit instead of SIGABRT.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5136
AI-used-for: analyze issue and understanding qemu specific coding style
Signed-off-by: Taksh Patel <takshformal@gmail.com>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261221091442.47513-1-takshformal@gmail.com>
---
 tcg/region.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/tcg/region.c b/tcg/region.c
index 1145f35085..8a7d5f599c 100644
--- a/tcg/region.c
+++ b/tcg/region.c
@@ -797,7 +797,13 @@ void tcg_region_init(size_t tb_size, int splitwx, unsigned max_threads)
     region_size = QEMU_ALIGN_DOWN(region_size, page_size);
 
     /* A region must have at least 2 pages; one code, one guard */
-    g_assert(region_size >= 2 * page_size);
+    if (region_size < 2 * page_size) {
+        error_report("tb-size %zu MiB is too small: "
+                     "%u vCPUs need at least %zu MiB",
+                     (size_t)(tb_size / MiB), max_threads,
+                     (size_t)DIV_ROUND_UP(region.n * 2 * page_size, MiB));
+        exit(1);
+    }
     region.stride = region_size;
 
     /* Reserve space for guard pages. */
-- 
2.53.0


