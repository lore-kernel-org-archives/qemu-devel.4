Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257B0606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ob2vgSMh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgOWX-0002pA-9y; Wed, 23 Dec 2026 10:45:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xgOWS-0002o8-Tk
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:45:01 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xgOWR-0006K9-1Q
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:45:00 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b5e1so1062921f8f.2
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 07:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798040696; x=1798645496; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U5R8y2y/TNKlMKteZldsQjEQ375hcGRI7CE7n4EJopo=;
 b=Ob2vgSMhm9HS/xoZk4dZZ+L0um7o883BQvtGKYq5JTxEQ8+j3jczbEexLGIhXVtrGi
 bWejP2cNfxr4HnrUu7EpZMO6+TLK1uqLjd1tjI2UZNrTfXXfmxvWpgBmQy6VvXJaVKhW
 mMYHIdk+A0GCy1ZjEV1MSc/QiAQYA0xImVXnkvGDaau5YvctjVPyuSzbwMTAB0IlGkbW
 AioiYXeVPT/zZUlL4KkBXGikp4uolzT28xhy5nl1HafxGknfhdEn/Y1sWodz1iQSPrat
 Tw4wjbvhwdGDoxo5PJgX8fs2ZRl30BkdohIB1qDYuFZQVFuEVuxc6J1koF7I4byfag1s
 76OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798040696; x=1798645496;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=U5R8y2y/TNKlMKteZldsQjEQ375hcGRI7CE7n4EJopo=;
 b=ojAuYAkkgMD9Smmbt3FdxILYrx1ZUnbXYiCjZm7BxPTW20oE+x68//QrbH1fNplAYZ
 89MqKOasp7Uuppb3XNgaIIiG9QuMMWBPnH9hY3Hu02ugdxGAUFf4V1AYQFimJvCqc+U1
 eN3siNOAWrFJ0bu4MnlFwRa6r7SNs6zjI6yEFvMja8P91rFQiOw1Q0MJhV2Xl3BDmU8E
 uUwKYiXzUm25MUZaMopDbEIFwnNNfGtGjRzw4Huc7wQrO2HfVZODnRdKTGPn35l1OcJq
 3c4yMKV5wvimetPZdlFzn3V4mq0ZKXG6Son4l10vF3LvcRL9LCoZ7OPi9oauOwwd5BIX
 hfLQ==
X-Gm-Message-State: AB4q+uFJxPrfhPx7N+pyE4+qJ+1qQE8djOu3PWKboen2DmjjaqqP7MgW
 5tNftQoJVT4zBpaNmgXFoHEEv4FWj+icQg9x0pEd4/XclVfoJrQAEHj3MrVIRyOzPrZU6lyuBBy
 olBQsZE4=
X-Gm-Gg: AZFdTZciGUIUyw1jV8CQUnlKi+/fV5Nnh2xT43U0jvMBit1+QMyhUbOTT6UwoUD5kps
 7ljWRSfYTlpCCiwzDrWjlso+WoK1fDrjAmznBO9QwZv++I023qh0ssnDOX9vXNlyKPTweYafJ/1
 z6fUktyuE82xIvVu4Q7VuC83G6ezrdrEgICZfvssTFrx5LvTajZE0SKRbISWNdlaFz3XTxpb07i
 C+mLyqix1L5EUCtFer7hCn1u4JQ8PWtshuIjkkA6FxS5sun6HNTY+m0h6K7CtGc9f6FwtseaQo7
 rIcV/0WYC+KEVjVSff8mW6bDMk3njNz7W3pUWoRmiu49tT5xSNAsB0aN48kpxO1a/EhDyR8HYWR
 eVd+/h341+KNZp0THT35od5kFa2nmXBh+g8CcDdoQjSLU3YFzpi0AsWiCvLW4PBwKvbd+gkau4a
 F8/CpG6vuETnnNlHInF8NiFQVASRVAzKyP5hOwxr8WNtvh/CEXqNxCdKJYXDacwRLWFtCMvA+wN
 w03Z0XTk9EiZPQtu7ZRVUgr4p4iOpGlNgZ4QlE9s1IkR9qB5D3yyEjaTzXUeC2HFZTBvnIegYge
 q69WYBmdn13IDFc8db6p49i1FFzxq2PemGJV4DrhUxdrvN1PkBrCiKi1fR+CQL4gc8mcscqTDjA
 J
X-Received: by 2002:a05:6000:2381:b0:4ef:855a:4eb2 with SMTP id
 ffacd0b85a97d-4effb7a5c47mr11406534f8f.2.1798040696515; 
 Wed, 23 Dec 2026 07:44:56 -0800 (PST)
Received: from [127.0.1.1] ([2a10:d582:31e:0:66d4:a5ec:4a17:de30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efd74898d5sm24616626f8f.25.2026.12.23.07.44.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:44:56 -0800 (PST)
From: Jim MacArthur <jim.macarthur@linaro.org>
Date: Wed, 23 Dec 2026 15:44:50 +0000
Subject: [PATCH v4 2/2] hw/arm/sbsa-ref.c: Increase SMMU space for Root
 registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-jmac-smmu-root-registers-v4-2-8bde347fe9e6@linaro.org>
References: <20261223-jmac-smmu-root-registers-v4-0-8bde347fe9e6@linaro.org>
In-Reply-To: <20261223-jmac-smmu-root-registers-v4-0-8bde347fe9e6@linaro.org>
To: qemu-devel@nongnu.org
Cc: Eric Auger <eric.auger@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Leif Lindholm <leif.lindholm@oss.qualcomm.com>, 
 Gustavo Romero <gromero@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Jim MacArthur <jim.macarthur@linaro.org>
X-Mailer: b4 0.17-dev-6be7c
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=jim.macarthur@linaro.org; helo=mail-wr1-x429.google.com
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

In our implementation, SMMU Root registers are directly after the
non-optional SMMU registers. Realms registers will be added above the
root registers later. Hence, x-root-offset for the SMMU is set to 2
(2 * 64kB byte pages).

Signed-off-by: Jim MacArthur <jim.macarthur@linaro.org>
---
 hw/arm/sbsa-ref.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/hw/arm/sbsa-ref.c b/hw/arm/sbsa-ref.c
index 158b461eb4..2323c98630 100644
--- a/hw/arm/sbsa-ref.c
+++ b/hw/arm/sbsa-ref.c
@@ -35,6 +35,7 @@
 #include "hw/arm/bsa.h"
 #include "hw/arm/fdt.h"
 #include "hw/arm/smmuv3.h"
+#include "hw/arm/smmuv3-common.h"
 #include "hw/block/flash.h"
 #include "hw/core/boards.h"
 #include "hw/ide/ide-bus.h"
@@ -129,7 +130,7 @@ static const MemMapEntry sbsa_ref_memmap[] = {
     [SBSA_GPIO] =               { 0x60020000, 0x00001000 },
     [SBSA_SECURE_UART] =        { 0x60030000, 0x00001000 },
     [SBSA_SECURE_UART_MM] =     { 0x60040000, 0x00001000 },
-    [SBSA_SMMU] =               { 0x60050000, 0x00020000 },
+    [SBSA_SMMU] =               { 0x60050000, 3 * SMMUV3_PAGE_SIZE },
     /* Space here reserved for more SMMUs */
     [SBSA_AHCI] =               { 0x60100000, 0x00010000 },
     [SBSA_XHCI] =               { 0x60110000, 0x00010000 },
@@ -630,6 +631,7 @@ static void create_smmu(const SBSAMachineState *sms, PCIBus *bus,
                              &error_abort);
     object_property_set_link(OBJECT(dev), "secure-memory", OBJECT(secure_sysmem),
                              &error_abort);
+    object_property_set_uint(OBJECT(dev), "x-root-offset", 2, &error_abort);
     sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), &error_fatal);
     sysbus_mmio_map(SYS_BUS_DEVICE(dev), 0, base);
     for (i = 0; i < NUM_SMMU_IRQS; i++) {

-- 
2.43.0


