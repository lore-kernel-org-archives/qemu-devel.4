Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE76606A334
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JaBjMqD6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg7BE-0001ZA-Vl; Tue, 22 Dec 2026 16:13:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xg7BE-0001XZ-1x
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:13:56 -0500
Received: from mail-qt1-x82e.google.com ([2607:f8b0:4864:20::82e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xg7B9-00056k-VL
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:13:55 -0500
Received: by mail-qt1-x82e.google.com with SMTP id
 d75a77b69052e-56074c14164so12388521cf.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 13:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797974030; x=1798578830; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3sN0Uq+lStXHn8BTEk+Kazjh66YL5dNYK87nkgFngWM=;
 b=JaBjMqD6wQL/CCNte2L8433ti8bwsknXUeK2TZfHwp2PGGxtKo3coC6pcSgyrQfF/G
 qa2hu+0gPFOyKjOVRuuV7gkk10aeoH7hfPVRWp7WAyOMYzgSEa1fWTxwPtyH6SgL4LSc
 vPGx54IJOhGCVcXydMhazeefQixiqJLayPGXJAmcky4CkUU+e0GLcx/sHkHbZQLcN0g/
 S+G52kjlCa7CY5YgPa+5mI91XNrt28Fb+/aI1b4QjIDrz9S8CQW1omu41BV4jN5S0jr8
 5LZ6fWA3eBOEMEL8Wu8VTwdGxRsIhY3Vzry37avVRV1/z97WntH4FymROBeTzvpwQ4tz
 rYiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797974030; x=1798578830;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3sN0Uq+lStXHn8BTEk+Kazjh66YL5dNYK87nkgFngWM=;
 b=pgXZ/AgiIA1YH6qW30RpgxG/VBVLyFXOJciktI38s8mdlcjOSfsjlemoNJ6YNbHjTg
 OIUF/7esnl7gpn8m7BhgI02BllmZ2B8pEWoMm8Xm2+fo2g+4Wl480/xUbfNM35+SxyRR
 irE/2rTxfNOx7BfHkCWlWf6IrOZ4a1xRudMHXHzshPab8M846PJLnHqv6FkxySSiep/n
 U2Y3b2Lmf1u/k2VC1KJI/F6EIe1+ka0UkhlGhoY/xcAzesk173kPRbKbUTQV74VTVaHV
 MO3Jkx4i0AzQWIOAp7UFoNi/eFoPI03BbBNBvmQtKscNQyBAyoM2G0NSg4W8TCiwYj7u
 Prlg==
X-Gm-Message-State: AB4q+uE6DBe+ioZN5vsa+5Qp3064RTVjlbFKxAkd44B1bGldPETkXlqn
 gAuDyrW3T5c+227VSphc3mtjVp7OoEJurvnD+b2SbjjYZw9aGDlqwL4xZ3lnwhZ0Jmw=
X-Gm-Gg: AZFdTZd2pXdJ7AUj8PZujnT2DQagaaeJ4JNcmfKqGvbig0XOCWekBGPmHbnsrBCfaUe
 gwKtYbKW4oqFZQ2vpZTmf0/1ATFr7K0Wt4jYP6iJPTIdz/l1ChA2OBTWNJMpBEz2i4DC/y0q6ax
 ULIb20z8LxSL10IeaaMDQvmc/M9VKkdeoPF9DhvE28VAr0hrEjiq0Zc/0OQYZCJKAbmWRBR5ns8
 3HR8mUHBoZboXDNBozFoiIoRR64hutYr6QWO6EtE/JmuRgZoSDYNhkbJbMm5KPxaVZ6djNpUOby
 xxCUIHzs1pSpGN/gfh1LZH8g6Hv2SZ9QOpDG9etZ/hY91sNAUWSixdcokSLxzbwTk6CiIgUtrj0
 EdkMrbYiLBokTZJOdpm5tEmO2C+jJIaamEcnY3zcyxAdY4Q8WsMf4j+OBJ5/HYrT6Ub2cPl23Gg
 h4KSDiERGX/DxXyX05o3l2zgs5Z9ob5UU0yC9mlHN9c/dLsSMbio+sebcFREiscjIQ+AqAobfg6
 bu/ORLninm7UHqcL2ZdI2SO7RWqoaB4kUfYnKWTnrHCr8oBC139ziNum54TCXxSINsj+08EU6m2
 rLd6WCqCfQXgd6DEqUUpK+H1KdJJUNGH5Pv5GWL82nHnHbtisjfp7xGEqVNEIyW8FF0TFincfZL
 Vjal/puqEleAc3ILaCuYL
X-Received: by 2002:ac8:5f8a:0:b0:560:21a4:ec6e with SMTP id
 d75a77b69052e-5608f472b0fmr59790911cf.32.1797974029872; 
 Tue, 22 Dec 2026 13:13:49 -0800 (PST)
Received: from [192.168.40.230] ([2001:1970:3847:e000:1977:be2f:4a71:2892])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-560813f7c3csm58157631cf.28.2026.12.22.13.13.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 13:13:47 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
Date: Tue, 22 Dec 2026 16:13:35 -0500
Subject: [PATCH 1/2] target/riscv: gate ziccamoa on A or zaamo
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-ziccamoc-v1-1-bbdd8cb24e8e@baylibre.com>
References: <20261222-ziccamoc-v1-0-bbdd8cb24e8e@baylibre.com>
In-Reply-To: <20261222-ziccamoc-v1-0-bbdd8cb24e8e@baylibre.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Trevor Gamblin <tgamblin@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797974020; l=2990;
 i=tgamblin@baylibre.com; h=from:subject:message-id;
 bh=SeYVLvOOTjN+qIZmDY+B0wGcZtExJQbEZd7XyqtA6yk=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgUcqXz03EQCLmeMcFWHJ02d0VYeV6z
 Ttk+yGZStDiR14AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QEHDcRqFbe8Pzz9rnHLgHOLUXJ3kiYUfhO9g27M3SzjY+ZjgqfvFQcmsKBQgnukNTItuUwChFF/
 kNALMYfXnAQE=
X-Developer-Key: i=tgamblin@baylibre.com; a=openssh;
 fpr=SHA256:s+VaJcD7eTAm/Hi9cl2BGATus4b9m4IlclRWXnHE1xI
Received-SPF: pass client-ip=2607:f8b0:4864:20::82e;
 envelope-from=tgamblin@baylibre.com; helo=mail-qt1-x82e.google.com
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

QEMU advertises ziccamoa on any TCG CPU with priv 1.11+, even when
atomics are turned off. The ziccamoa extension requires zaamo[1], which
along with zalrsc comprise A in newer versions of the spec[2].
Advertisement of ziccamoa should therefore be gated on zaamo. However,
QEMU's minimum for zaamo is priv 1.12, so gating ziccamoa on it alone
would mean existing CPUs like thead-c906 (1.11, with A extension) would
lose ziccamoa in their riscv,isa string.

With this change, CPUs without A or zaamo no longer advertise ziccamoa.

[1]: https://github.com/riscv/riscv-unified-db/blob/main/spec/std/isa/ext/Ziccamoa.yaml
[2]: https://docs.riscv.org/reference/isa/v20260120/unpriv/a-st-ext.html

Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
---
 target/riscv/cpu.c                | 2 +-
 target/riscv/cpu_cfg_fields.h.inc | 1 +
 target/riscv/tcg/tcg-cpu.c        | 8 ++++++++
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 68ccd67acd..57526ae118 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -167,7 +167,7 @@ const RISCVIsaExtData isa_edata_arr[] = {
     ISA_EXT_DATA_ENTRY(zicbom, PRIV_VERSION_1_12_0, ext_zicbom),
     ISA_EXT_DATA_ENTRY(zicbop, PRIV_VERSION_1_12_0, ext_zicbop),
     ISA_EXT_DATA_ENTRY(zicboz, PRIV_VERSION_1_12_0, ext_zicboz),
-    ISA_INTERNAL_EXT_DATA_ENTRY(ziccamoa, PRIV_VERSION_1_11_0, has_priv_1_11),
+    ISA_INTERNAL_EXT_DATA_ENTRY(ziccamoa, PRIV_VERSION_1_11_0, ext_ziccamoa),
     ISA_INTERNAL_EXT_DATA_ENTRY(ziccif, PRIV_VERSION_1_11_0, has_priv_1_11),
     ISA_EXT_DATA_ENTRY(zicclsm, PRIV_VERSION_1_11_0, ext_zicclsm),
     ISA_EXT_DATA_ENTRY(ziccrse, PRIV_VERSION_1_11_0, ext_ziccrse),
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index 85fc3ad8bb..ebd7694ecf 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -127,6 +127,7 @@ BOOL_FIELD(rvv_vsetvl_x0_vill)
 /* Named features  */
 BOOL_FIELD(ext_svade)
 BOOL_FIELD(ext_zic64b)
+BOOL_FIELD(ext_ziccamoa)
 BOOL_FIELD(ext_ssstateen)
 BOOL_FIELD(ext_sha)
 
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 5834ec1524..561371294d 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -513,6 +513,14 @@ static void riscv_cpu_update_cfg(RISCVCPU *cpu)
                        cpu->cfg.ext_ssstateen;
 
     cpu->cfg.ext_ziccrse = cpu->cfg.has_priv_1_11;
+
+    /*
+     * ziccamoa guarantees that main memory with cacheability and coherence PMAs
+     * actually support arithmetic atomic operations for the A extension, which
+     * are implemented by zaamo, so gate ziccamoa on it or on A, which
+     * implemented those operations before being split into zaamo and zalrsc.
+     */
+    cpu->cfg.ext_ziccamoa = riscv_has_ext(&cpu->env, RVA) || cpu->cfg.ext_zaamo;
 }
 
 static void riscv_cpu_validate_g(RISCVCPU *cpu)

-- 
2.56.1


