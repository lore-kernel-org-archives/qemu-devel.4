Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E5C606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mwYjLjdM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg7BG-0001bM-OW; Tue, 22 Dec 2026 16:13:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xg7BF-0001ZK-3f
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:13:57 -0500
Received: from mail-qt1-x82f.google.com ([2607:f8b0:4864:20::82f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xg7BA-00056t-Mv
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:13:56 -0500
Received: by mail-qt1-x82f.google.com with SMTP id
 d75a77b69052e-56081eabd66so15969911cf.2
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 13:13:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797974031; x=1798578831; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FdyTJG+guKb7+HBeMb7+XAeWTjUoPk+mNXbaNTwiPgc=;
 b=mwYjLjdMhWULJTyOJ/zLpm9bbqhgPG+X1Nf0pWm9xvbqyPGrP6JhDGGuqQmm7WZoso
 GD0IW4zDgz45l8OTwX4GosNt/P1C5pnRBL5DbhekexdEotm0sNOzNH2du0laYt8QTQe/
 xeX2wfsEIU2OJt6TGGSCLsqT7oYhr9wgosHPtNWab/huwiievbrPYTn12OTkL3Wpu2wr
 08zPIHmle3NqBEmckFmvwc/ackumJPe6pl5AeWc2x+AbFAx8xDXuvqj4QeRyoE1th2H7
 IowKiKRNxBBukJ2QD+UW/sxoxlvLAU900Jm6Z/HK9T0fJAdhjpLZG78kC5PvG82Q5uJJ
 iqXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797974031; x=1798578831;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FdyTJG+guKb7+HBeMb7+XAeWTjUoPk+mNXbaNTwiPgc=;
 b=tCqnUt3tK3ORC2RsRTQ87cRzmWYV6ezBtNc5m+txye83Jk6RfCdKQRMdBkdLuw2zQo
 VSUa41BUq7gkGh+0vWC2tkpJMDCF7r66qANK2AWtdWChv0+hvv1SImtQAOJ05rkPSqE7
 x40LrOSxrAioSJPZpWmCbgrQ2wwU08gOrZDnut3psT1/G0wbrFpmZeTGf+beXSGhTuB5
 EqHFrRL4APkJIXWGhJ6ucW6QlpJY1MzpO8WK3QSNxeikRHy4JERZZWTHbKMRYwU1heEZ
 1O2aTFYXS+PYAYKNcuavRY9T1d2jV0ZCIu4eurIMRfpivP/Yz4xJUZca/ZWNq5ZZkG4v
 3FQQ==
X-Gm-Message-State: AB4q+uEIpfx0ZnGIIT6UyZ8hWZvOfytq/ymBO6Q6sOT1Cvq0c2BzlEjy
 5oqjPv4LvcJyjAkggvZqdu2IawzCFve05XXVBsZyPtRa8mU2ZryvZXIQzcFTww0aSTA=
X-Gm-Gg: AZFdTZdvs9pqVICXWOmDkG8QkYKkQcv/i/0mB+cgfhRCTgIcHkgvOFJa6Eepa3lmxfm
 +edfvNGf38lu/xWm7vG5GeTs523TR6+Ddjiwmbt2zoNc/ibasYDHpQXbe0nkOmJlADTdQJcZfMw
 exhE6yXcRugVSpyarv1TfjgQ4WZgwxXkoSvrVy09+/Lw35kFFWBlvCzbJxU2ydnE+p9Tlpdsdnp
 EuSgD8H4SCSDquvzBdoyTJIebIxBrmkWI217qzmk9iciLXln8TT4dH+jDq+d/LBgbYUs8uo/auT
 FIMAqC4OM2uXCUrBz4Vj5JaAQz9aU9r6PvpzwpTMflE6EZUmZnpapgCDZ2IPiIFRtsqA/+N0B+M
 uU98Sqnv7iQ0Bl2E2P8EEBZ3fFzLW4MFfprUJG87lkiC7AlnSXv/xQFhhS3plj5IpTP0AZO5Lwv
 vZDpbJjMdS/dl8dmO9FEz0LBcKRUUKbWEQiDDp9kQiKVOgIW4lE2Cd9X7e1YFtzCJ8L3pk1Xf+h
 Y1K5hITSVWVWiBuC+pKnH2/Th/I8pVFSzpn5T/34k5IeHYxzrjfJn1gJSZqiGVDatqR3ER/2ONr
 chA55WHFnNlHGhDW3l1jkgi+uSdW/edJMODYoY30iXCHFLvUCl08G8+d8HSokCEEM1/C3dolgVN
 aQluhtLNdRJXgp83ZOmM=
X-Received: by 2002:ac8:598b:0:b0:560:7e79:4c62 with SMTP id
 d75a77b69052e-5608f3bc9bfmr62189791cf.3.1797974031422; 
 Tue, 22 Dec 2026 13:13:51 -0800 (PST)
Received: from [192.168.40.230] ([2001:1970:3847:e000:1977:be2f:4a71:2892])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-560813f7c3csm58157631cf.28.2026.12.22.13.13.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 13:13:50 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
Date: Tue, 22 Dec 2026 16:13:36 -0500
Subject: [PATCH 2/2] target/riscv: add ziccamoc, gate on zacas
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-ziccamoc-v1-2-bbdd8cb24e8e@baylibre.com>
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
X-Developer-Signature: v=1; a=openssh-sha256; t=1797974022; l=2831;
 i=tgamblin@baylibre.com; h=from:subject:message-id;
 bh=VsIJeBQ7aKfFxS+ZktL6R2j3YTz21Knq/qYKwOsZtsE=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgUcqXz03EQCLmeMcFWHJ02d0VYeV6z
 Ttk+yGZStDiR14AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QKUXiB6GCsxtSyBDY8HTWPpPWTBSX9ooDClysnwsaPgHTHnU7MN/D7cYLu8uf4NGtMrTAJ6coSq
 Rngz1EMEiUAU=
X-Developer-Key: i=tgamblin@baylibre.com; a=openssh;
 fpr=SHA256:s+VaJcD7eTAm/Hi9cl2BGATus4b9m4IlclRWXnHE1xI
Received-SPF: pass client-ip=2607:f8b0:4864:20::82f;
 envelope-from=tgamblin@baylibre.com; helo=mail-qt1-x82f.google.com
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

According to the AMO PMA part of the RISC-V spec[1], "Ziccamoc extension
requires AMOCASQ-level support in main memory regions with both the
coherence and cacheability PMAs." However, Ziccamoc is not currently
advertised for CPUs, even if the Zacas extension (which defines AMOCASQ
support) is included. Add it with enablement gated on the presence of
Zacas, since Ziccamoc requires it[2]. TCG doesn't have a cache model, so
it can guarantee Ziccamoc whenever Zacas is present.

With the change, CPUs with Zacas will advertise Ziccamoc.

[1]: https://riscv.github.io/riscv-isa-manual/snapshot/spec/#sec:amo-pma
[2]: https://github.com/riscv/riscv-unified-db/blob/main/spec/std/isa/ext/Ziccamoc.yaml

Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
---
 target/riscv/cpu.c                | 1 +
 target/riscv/cpu_cfg_fields.h.inc | 1 +
 target/riscv/tcg/tcg-cpu.c        | 7 +++++++
 3 files changed, 9 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 57526ae118..968890b863 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -168,6 +168,7 @@ const RISCVIsaExtData isa_edata_arr[] = {
     ISA_EXT_DATA_ENTRY(zicbop, PRIV_VERSION_1_12_0, ext_zicbop),
     ISA_EXT_DATA_ENTRY(zicboz, PRIV_VERSION_1_12_0, ext_zicboz),
     ISA_INTERNAL_EXT_DATA_ENTRY(ziccamoa, PRIV_VERSION_1_11_0, ext_ziccamoa),
+    ISA_INTERNAL_EXT_DATA_ENTRY(ziccamoc, PRIV_VERSION_1_12_0, ext_ziccamoc),
     ISA_INTERNAL_EXT_DATA_ENTRY(ziccif, PRIV_VERSION_1_11_0, has_priv_1_11),
     ISA_EXT_DATA_ENTRY(zicclsm, PRIV_VERSION_1_11_0, ext_zicclsm),
     ISA_EXT_DATA_ENTRY(ziccrse, PRIV_VERSION_1_11_0, ext_ziccrse),
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index ebd7694ecf..b4e0429e27 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -128,6 +128,7 @@ BOOL_FIELD(rvv_vsetvl_x0_vill)
 BOOL_FIELD(ext_svade)
 BOOL_FIELD(ext_zic64b)
 BOOL_FIELD(ext_ziccamoa)
+BOOL_FIELD(ext_ziccamoc)
 BOOL_FIELD(ext_ssstateen)
 BOOL_FIELD(ext_sha)
 
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 561371294d..046dfbeb1a 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -521,6 +521,13 @@ static void riscv_cpu_update_cfg(RISCVCPU *cpu)
      * implemented those operations before being split into zaamo and zalrsc.
      */
     cpu->cfg.ext_ziccamoa = riscv_has_ext(&cpu->env, RVA) || cpu->cfg.ext_zaamo;
+
+    /*
+     * ziccamoc guarantees that main memory with cacheability and coherence PMAs
+     * actually support the amocas.q instruction, which is implemented by zacas,
+     * so gate ziccamoc on it.
+     */
+    cpu->cfg.ext_ziccamoc = cpu->cfg.ext_zacas;
 }
 
 static void riscv_cpu_validate_g(RISCVCPU *cpu)

-- 
2.56.1


