Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A8A606A682
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 13:47:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=d9P01nel
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiB3S-0004Xb-Lp; Mon, 28 Dec 2026 08:46:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xiB3H-0004X1-NT
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 08:46:15 -0500
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xiB3F-0008Um-PR
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 08:46:15 -0500
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4f16b07fb09so605148f8f.3
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 05:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798465564; x=1799070364; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GxOQIj5hGi228boaX7avrygDAEoNRTiTieH2HvJWg2w=;
 b=d9P01nelzdQ7Uk5zBdSY7WQb7dw5FvKE9NuuBCXvxy6k6Vh+96AgREVAXoX46+KSje
 zt0brQQYhZHTDIEGmyFssRCUnpapC0EfXAvQ333WQYvV7/RoK53/Te5tjlAIAyW83LnT
 49TzS03+E/OPd3upwDKzmEnv/fzhA1SzophKE7K+5srtKj6lR2ao1O187OGfn42NzsvX
 q9i1IQyJlb2i8p0PAWPfM3w5+2STy6EKwRFDZjg4rt4Wa9kDZp4LmPr7gbCYD80D+86n
 tJvO0XwxrJ8FtwpdAaWmEvY9wrAdt9sKlqrz2u9axy9xFUGeQy+xdPhtPAysB3OCM7Mm
 BeOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798465564; x=1799070364;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GxOQIj5hGi228boaX7avrygDAEoNRTiTieH2HvJWg2w=;
 b=whA49i3ANTZmIHjZTPCsaBETOtG+L7u+UUnj80NbsHJrAdUm4MlZZKTCkoziWZQs6a
 Hm1WQ6GbwXYVLhpmWdJSEVVJ97WbnlyP7AoY4pqz0oIKsmLn5bNF7bD8zR71Ab+eY6Ay
 K/5I15eMkugzrL/ogYxJESfUIQmGheXAFgtEn7gQJ4QKHxqLxwreJZ9IxenXYsaxYApN
 P8+b+g58PWTKk5uVGE2tEUHDTHtY13CeqLnEiEL3D8LtjDkPpbCCG3c7AC8+ekr0alc6
 wGU9sxAy8kBrEQOx8NaHHmcsnq0dRbsxmpV03C8v5vw6qNiYdeSmiF5H/tBYQJl+3+RP
 i41A==
X-Gm-Message-State: AB4q+uEe6ceMU8Tns5dIwnI7BmuHGwTNK1BwLuJkn0UepH+nWk8XH/eQ
 5KVk5zIqoNfuSsIFfXt91yV092gmHLSzpwvaTMQxjrgP6GWHpnkU0TaowfBetm326QXBOV4Xhlh
 G3FBINq0=
X-Gm-Gg: AZFdTZfVjR4BHCJGn6vUSNZJBUtgs0rngbSEvoXX4GzLh+rdrL3BwxHGWTBnS3Mjum2
 X+ZwZwrBaXDVYEjaOepBF7jpH1VQMhg8oIR+mK3Dn7MKUJ23H5DoKRhCzUKlryI7wdMNGajUyXO
 Skj+RtaVXpH+WW5Ng83g9FTa9NkT5+xpHDf8CE9NUpDAOY5VmcgGXCC/YD/604vufbT9YIYVcvg
 DmRl10lFV8uZMjLMIlGjnB9oB55LQ1b+j1pxWn+gbvk1TF48hLW3ncBcTEyTK15NQ1EWoGlkY5g
 feD/Yr+spMvGkH7XiWLx32euubF5iD2G4TEpKNJCG+PMXW1x+2ZbV1EZVddh819umaWBYBon4LX
 IccDB0cBy9wN5oIrgiF1JAG8YqyxVJnQmfW7BFS23OOs3xFL2jhLgJkg5+i65JO2gUmDwNoZJ5m
 EDhYEoEz9oA1IKOklmZsnoWojo5Su6fR0NIB+keuUJiY5Nl70Apla345A/4Gv43lVd9NZNJNjda
 TD/O4HX385YCXibPhiFEfalmduZXdeqP8I3/uUsupAMR7ufJf+YlrOr9DCrl3LK3HXVSWqaAo5X
 F5pUivRJhU6aSMx3zGfy8Pe8hLhZsKNYjy0RUxQ6lSenPUhasbawJmorl06YHw==
X-Received: by 2002:a05:6000:4305:b0:4f1:5b2b:5a59 with SMTP id
 ffacd0b85a97d-4f15b2b5e83mr12725636f8f.54.1798465564023; 
 Mon, 28 Dec 2026 05:46:04 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efc12e8f12sm52873665f8f.37.2026.12.28.05.46.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 05:46:03 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH v2] target/riscv: use the RNMI exception vector only for traps
 from M-mode
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Mon, 28 Dec 2026 18:46:00 +0500
Message-ID: <179846556051.917580.5052693224497876736@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wr1-x432.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The Smrnmi spec says that if the hart takes an exception while
executing in M-mode with mnstatus.NMIE clear, the pc is set to the
RNMI exception trap handler address. QEMU does not check the current
privilege mode, so with NMIE = 0 (its reset value) an exception taken
from U, S, VS or VU-mode also goes to the RNMI exception vector
instead of mtvec.

Add the missing env->priv == PRV_M check.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5273
Fixes: 00af7d53601b ("target/riscv: Implement Smdbltrp behavior")
Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
v2: add Fixes tag and Daniel's Reviewed-by.

 target/riscv/tcg/cpu_helper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index fa891a9..e31b14b 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2446,6 +2446,7 @@ void riscv_cpu_do_interrupt(CPUState *cs)
          * the RNMI exception trap handler address.
          */
         nnmi_excep = cpu->cfg.ext_smrnmi &&
+                     env->priv == PRV_M &&
                      !get_field(env->mnstatus, MNSTATUS_NMIE) &&
                      !async;
 
-- 
2.43.7


