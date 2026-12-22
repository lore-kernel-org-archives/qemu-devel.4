Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E2C606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z62iBUn6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxe2-0003BJ-KN; Tue, 22 Dec 2026 06:03:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdx-0002uf-Bt
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:57 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdr-0000hL-H4
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:57 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38af265f23cso1044728eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937370; x=1798542170; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xbPK8CjBz91/mV2bkmX0MkM/GhGa7pIYk+F3HaGozGw=;
 b=Z62iBUn6nQMLGdxgzmJZCVYTrioth1rfQEVWDnuBi5xYC1YuVi0uZwkDpBHdW2BUU0
 09/Nx3Ai1TC42Wzo7upt4KQoocDNlZpM5GaTdBSmIy0MzNqaxWsHIs5Fs8tOebX5JKxM
 yGSe45vCeDq2AjAA9AijyF25za+1nBSQ6uaZr9PdMTXuz96oy4+pIhQ4H7lWyYSeYBn8
 BMKNo9wa6JQwkykV00Mn0tMhYv0vUDcN+vlnYbFTdS0EyGAqi9BK/bPKGrxZ9cBiNa1m
 NI+zebL0zHrFy+948Q6WcPin/pbztwY5Zrn6K14MzU0ArJQf97dBDwlOgAHDASnYnK60
 fl1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937370; x=1798542170;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xbPK8CjBz91/mV2bkmX0MkM/GhGa7pIYk+F3HaGozGw=;
 b=aTpT7iR1HP8HTglhzmEABmVg6m3pyFgqlNgnUiFPmu9O4HFmJyQEhuZRcDARsdf/YT
 V5bCm8aHPCR+dssTTYR9Qoe11KxousRd/bgxbvj9mrkEmd3we9GhePXFE7Tv1dF2hiO2
 g3NGO8UGwq8feYjDf3DZjD3f9jRvEBw+GonA7qGSpfMZpqAEcFSeTCxigMnV+z8ZXawm
 vdGpELbp+OnzS21YRX+upHUNI6piHMjx2ZwWyXPXwIwdapL11hCAxepXcHfryQQq1eYW
 MM1AXNn3gQPVDRoVSVHgaY4H3CEzqe/sG/PKnV5/Db63XjEpZhuAXYhKSvEH2rjGh7UB
 sg0A==
X-Gm-Message-State: AB4q+uH70QpgulMezsS086pi8mBlD2TrWgAn293k4UAPXiywra9JKI+t
 Z9bR/ONjsNJkxCSQvmO3ZDGPdJoQ1ADQLuyYvjHXxKJICmEDuuWKsJc2LH3FTIs4mddtyLbH08R
 8YFZRhYA=
X-Gm-Gg: AZFdTZfVRratSwci0qf7hjTLUnDvgkF3XGws398Hf4lJUdjWWVev+aVKqbQ0hWKWEAK
 i3DF8yiIWphF8/rs/RRu6CfFkTC11CDiLJM82zZALal2kESJBa4fdWgLGOQQyNb9qqa/Voq5BJl
 Plnj/vhlNZepyxcV3GznvRbITONNaNiZP4zjHB/NYqdXhnCFZFUtDGB6PH+MD6vKDfY5kG49OqJ
 RRSWNu7UiV1J15lvFur2IGd7WMIzrqP1cbch4O0ygq+Htg/Wqc9/yx7lwci0CcPcUi5jYUHx5fB
 uDNRg6t5Z3itYsg+McgrB4CTboCV9be24dOJ0Ucdon1rWUiM3RiPDqVTBT7GUOmsjfqbm1Xkp/w
 /jbFsO3QwnGP9zSD3z/owwCIA/m/zVZl0YhojSwui3iUR8PHPaZRGJeyjEEx/i4Kl13+Czk+Vrj
 uOOkRNZ7gBESww5LWm84F2em6bTLvtDFnBF8X81+uKVqQ+a16rG8Ob8BZI5J6RwNqoDO9ZigF82
 ba6ATmhcouLpiwsXzlzlXOA+TKGUL6vA7ZzWegEruwjckUjUg4pw4UGHciw+s7TQNLEkBOkSmPb
 hMSatN0ROfwQ88ajbAXiTivoLoy/OcOC+wEqITlJg6uNAmW7zHvE5s4=
X-Received: by 2002:a05:7301:3e1b:b0:386:b429:fe0 with SMTP id
 5a478bee46e88-38b18358707mr2071402eec.16.1797937369717; 
 Tue, 22 Dec 2026 03:02:49 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:49 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 17/52] target/arm: Make check_watchpoint_in_range static
Date: Tue, 22 Dec 2026 22:01:00 +1100
Message-ID: <20261222110135.3769238-18-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This function is not used outside hyp_gdbstub.c.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/internals.h   | 1 -
 target/arm/hyp_gdbstub.c | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/target/arm/internals.h b/target/arm/internals.h
index 394cf1c189..c2ea4d7551 100644
--- a/target/arm/internals.h
+++ b/target/arm/internals.h
@@ -1999,7 +1999,6 @@ bool find_hw_breakpoint(CPUState *cpu, vaddr pc);
 int insert_hw_breakpoint(vaddr pc);
 int delete_hw_breakpoint(vaddr pc);
 
-bool check_watchpoint_in_range(int i, vaddr addr);
 CPUWatchpoint *find_hw_watchpoint(CPUState *cpu, vaddr addr);
 int insert_gdbstub_hw_watchpoint(vaddr addr, vaddr len, GdbBreakpointType type);
 int delete_gdbstub_hw_watchpoint(vaddr addr, vaddr len, GdbBreakpointType type);
diff --git a/target/arm/hyp_gdbstub.c b/target/arm/hyp_gdbstub.c
index dda6946dda..c91efa7495 100644
--- a/target/arm/hyp_gdbstub.c
+++ b/target/arm/hyp_gdbstub.c
@@ -182,7 +182,7 @@ int insert_gdbstub_hw_watchpoint(vaddr addr, vaddr len, GdbBreakpointType type)
     return 0;
 }
 
-bool check_watchpoint_in_range(int i, vaddr addr)
+static bool check_watchpoint_in_range(int i, vaddr addr)
 {
     HWWatchpoint *wp = get_hw_wp(i);
     uint64_t addr_top, addr_bottom = wp->wvr;
-- 
2.53.0


