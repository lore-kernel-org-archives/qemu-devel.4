Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80FEF606A68A
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 15:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=FD89G/tJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiCVu-0003hw-Eq; Mon, 28 Dec 2026 10:19:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xiCVn-0003hQ-VV
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 10:19:47 -0500
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xiCVm-0002Sv-5m
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 10:19:47 -0500
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b5e1so3702402f8f.2
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 07:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798471184; x=1799075984; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1f0SqSnHM+raAEc7hsm/NeRWnZ5yF+d0f7e+VcctFYQ=;
 b=FD89G/tJjvgpIVRTViu2jFAw3ZGVb66oStxu6Ui3ap0/eeiavCLhmfv+RYw7JpE+cc
 CSPx0wRJYkWj3y4ozjUhq6XEzwdUHNEqXFocrH1KfXZjFI87nkssZmNrkZae6GgEogj9
 FGv5sCO0KMVD+YRAf+au8aUwykK0PzFIOxcFisE6B9abnZMrdOEzDfsEyR++J5sB91HY
 oIKJFTZ3fY0AVYWe9Q1qXis0s2PY02bdEQjj4B7ViQARjDqe7+lJgUab91BtiW/EV5L/
 O7ta10Por1w+DqMjMxqOKFm0oMUQHJ8RON3QZaruWHHa7xkW03ROG6xuHhLfunzzXWaX
 jPoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798471184; x=1799075984;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1f0SqSnHM+raAEc7hsm/NeRWnZ5yF+d0f7e+VcctFYQ=;
 b=cFnVjJNKALqHCjdrZzmBSIzcaML2LM5aLvJhb9uLE6LLgKY+EjEE0Lu8mr7oxAexuz
 F9+u5nMnfqrdWgA205AASedxmvIHV3q0m9rFpR1gimoRIIyJl1JVvvXyYKK4cXdUsMMy
 KjtOUuDxV89oSBdCkt1bHC1msctxk0wD+1WDYQtiCM8HdCM70wZr+0taF8UczYL2+Uzv
 DL4ucKzVJEku8AjmMZ+zGmop9ONs7iCQm8PV2NFkTKrqlzzW1mNmxfMsLB5Fxrb8yuIz
 PqSMD4CvEISD1Jve0zft8hd7woUzpZeAJgE4vSm+1N4x+2nCC2xFO+BiZ3ZDzAgfYHp3
 UMog==
X-Gm-Message-State: AB4q+uEE0jpy/EXC07qoOd9me5AZNI8+RWq8GO+B3NtUX7LiglRQKl/f
 Q0SbJ9JKpJxnv4XzHCxtCjPV7+kSJP0XlAIG2FZBTtpPBu1Ju/T9ZuhP5wh5jpa8HTHnTaKegmG
 nJKPlvhc=
X-Gm-Gg: AZFdTZeCv+60PYUdggl8oAKmnprtEEW/JECGlr7uk5OIG2erjRWNPKfj58iF0TsW8oW
 +FPFc08APXmQ5fuylY+AVOoPBhWxkLKaC2/jGb9GdEGwA7x9cmd7m4bVm+m5Wnk9Y9LK78FlHpN
 prD9xPP5D+Xg/7pbeU5Vk401YdXX6yj74gXg3H6WilxqX+796hM04c41TdCEwQrakIXV2iPbuVr
 IBgxqycKpD3wwGvDdkhcPCeTH6Xevvh9zKZ42P2/aCD9s/pszxzJafI4DBd8+wmrtUdL5Rru5+c
 joCWB+ouaUBZS5eL0x4FIzUKHzyFolQ80nxFnjcyC5YIMMWVyajsrSlO/DdZ5U9D6cMhsD0J++f
 0LUSh5YwsW2RGBZvxVqhjm4F2ciNb2gBbpIvvM4KdL+b1ICsKEnjxjZY4Fi/Kint1qafrisZXNF
 n4XaKR/fVcUKghpQ5WKRl1oAg56mO/YpbzPoKmZ1Wgx0DzluricqIM3E6G6gcorP12nrpC8GFVw
 v4T1+4+NgTKtY2JWcFh0t4xUkoEQEs9128JY1mYA2GKZrw2Q2cyauTSSbL1K+iLbmxTunEnrJvX
 Sp3ak2ObEWgZHjdcPrz8mMnWFo5U5Ahep20EHlfZn0l914X0KQeN99+XgaAHmQ==
X-Received: by 2002:a05:6000:2913:b0:4f1:5c06:76a5 with SMTP id
 ffacd0b85a97d-4f15c067bb7mr13827893f8f.19.1798471184297; 
 Mon, 28 Dec 2026 07:19:44 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm52443964f8f.42.2026.12.28.07.19.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 07:19:43 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH] target/riscv: hard-wire trigger mode bits of absent modes to 0
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Mon, 28 Dec 2026 20:19:40 +0500
Message-ID: <179847118064.1199257.8007244259005610455@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wr1-x42e.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The debug spec says the vs and vu bits of mcontrol6 and icount are
hard-wired to 0 if the hart does not support virtualization mode, and
the s and u bits of mcontrol, mcontrol6 and icount are hard-wired to 0
if the hart does not support S-mode or U-mode.

QEMU keeps these bits as written. On a hart without H, writing
vs|vu|m|s|u|execute to mcontrol6 reads back with vs and vu set, and
on an M-only hart s and u are also set.

Clear the bits for modes the hart does not have.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5284
Fixes: 95799e36c15a ("target/riscv: Add initial support for the Sdtrig extension")
Fixes: c472c142a755 ("target/riscv: debug: Add initial support of type 6 trigger")
Fixes: 2c9d747121aa ("target/riscv: Add itrigger support when icount is not enabled")
Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
---
 target/riscv/tcg/debug.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index 988bc815..a398d4e3 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -510,6 +510,14 @@ static target_ulong type2_mcontrol_validate(CPURISCVState *env,
     val |= (ctrl & (TYPE2_U | TYPE2_S | TYPE2_M |
                     TYPE2_LOAD | TYPE2_STORE | TYPE2_EXEC));
 
+    /* s and u are hard-wired to 0 if the hart has no S-mode or U-mode */
+    if (!riscv_has_ext(env, RVS)) {
+        val &= ~TYPE2_S;
+    }
+    if (!riscv_has_ext(env, RVU)) {
+        val &= ~TYPE2_U;
+    }
+
     return val;
 }
 
@@ -655,6 +663,17 @@ static target_ulong type6_mcontrol6_validate(CPURISCVState *env,
     val |= (ctrl & (TYPE6_VU | TYPE6_VS | TYPE6_U | TYPE6_S | TYPE6_M |
                     TYPE6_LOAD | TYPE6_STORE | TYPE6_EXEC));
 
+    /* mode bits of modes the hart does not have are hard-wired to 0 */
+    if (!riscv_has_ext(env, RVH)) {
+        val &= ~(TYPE6_VU | TYPE6_VS);
+    }
+    if (!riscv_has_ext(env, RVS)) {
+        val &= ~TYPE6_S;
+    }
+    if (!riscv_has_ext(env, RVU)) {
+        val &= ~TYPE6_U;
+    }
+
     return val;
 }
 
@@ -901,6 +920,17 @@ static target_ulong itrigger_validate(CPURISCVState *env,
     val |= ctrl & (ITRIGGER_VU | ITRIGGER_VS | ITRIGGER_U | ITRIGGER_S |
                    ITRIGGER_M | ITRIGGER_COUNT);
 
+    /* mode bits of modes the hart does not have are hard-wired to 0 */
+    if (!riscv_has_ext(env, RVH)) {
+        val &= ~(ITRIGGER_VU | ITRIGGER_VS);
+    }
+    if (!riscv_has_ext(env, RVS)) {
+        val &= ~ITRIGGER_S;
+    }
+    if (!riscv_has_ext(env, RVU)) {
+        val &= ~ITRIGGER_U;
+    }
+
     return val;
 }
 
-- 
2.43.7


