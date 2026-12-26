Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8708606A31F
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 00:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5IkdAQQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhcKR-0008VE-Ns; Sat, 26 Dec 2026 19:41:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <baptiste.coudurier@gmail.com>)
 id 1xhbJz-0006bs-LY
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 18:37:10 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <baptiste.coudurier@gmail.com>)
 id 1xhbJx-0007rd-Nz
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 18:37:07 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38d03109f4cso3587709eec.0
 for <qemu-devel@nongnu.org>; Sat, 26 Dec 2026 15:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798328224; x=1798933024; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=asmlwjWgG0IVTfm0Xwe2ZWL0kxeKHfAdPobjlcMXrlg=;
 b=J5IkdAQQn2eW+psRDqnELBGzZJgLAMMaW2LRPEyNydqqwW11KeZ//TcyOfZ2lwjdaA
 jwN1WVL01TURMsc6JQYhSrvBz1yswdhIYAwbhWk+LTQUhEcLyoFf3x42w+zPOhQOKxL/
 VssexHweSs/89O3nwBLy1rU6gJJ0CgkYOgEo57wJSOJGafnp+Q4g33KhXyWyDlvq5eI5
 ylNeY7NVRpmumVejWL4gMxb+9/b4Ln4JlSsz2xorOTgUYgqO7wwIIfNZNmmskUnzRw0e
 YND/nzhDJY4/258InZsqB1l+fM8feq0b6FkIgaFsHxB2Qr9eQVOFmUq5J3fnEKhJOdNt
 ZtoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798328224; x=1798933024;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=asmlwjWgG0IVTfm0Xwe2ZWL0kxeKHfAdPobjlcMXrlg=;
 b=POqJQ5UCIClO4dwxRqSK2TfgSsFbO7mbsNfj+MWW7cedAOtLggSMJMMxQVB6tzckFf
 aJR7HFBnMraILggQ7YXeNSDIULhpH9+7MwZBzxJUeYuLGuwzj+cpz4CZdLqxq3YQsps1
 6R1TzsaTaA12ir8fBrbsdsPC7/fZwNpjtZmKDzzWtl7QPxYG1IyF7hBYFVKO+ZQzXtBa
 X7ooiqX/4l1HK1ULMFlRQHBOT7q+R5jZQrDVdBXmfc7UU4WXnPL31Anx8VT+gbxLsVQO
 07IOIXI6QooBlxDBBFE0W05xWtjCr3wl+1ol/QyMJm6uu1U8wvZW+gI5QcVm6SpOqBjc
 DFdQ==
X-Gm-Message-State: AB4q+uGuCZtzYykd5KQS9wTtK8BerSQT7/JmhlN8YwRbJp7deuKLbR83
 Srz40JHDvIqigMcUR/ls8wqO28Yqw5hQHuvOx99hzEZZm1l8ZDu9f+mB3i8lsJzs
X-Gm-Gg: AZFdTZeKq1Hk1KUvOjE7MpRlCuG+PpPOA7MT4UPsT1rj7utikAXlwq5cZi1Kcd4BtGZ
 NtmmlDSYn1yXsWnL14Jyofa/y4GjOGdGJ1nju3mOe+ckj0FBunolvgefJogik9BmCLpsw6O2QDL
 SCdmB8C0lCnwDkUkMUrXY/fdHUBwVAu/xLTeOM9HkxaCaPEc+Lfj9hTkJuM+KshRodukCMLDYIR
 EetH5wXywmKwBXwCdbzYFAXZ5mfJcfcLv4sRmywYvf6fNGtdk5QSCVEtGmXgmotJ0PtfvA2pQXd
 D9zcB6ve3tkecN6z7ARank1gsgp7QmEw9RgD31q6oxISRRDRNMwADmFbGGEPmps+aeOrCijVkqy
 0uYTgxzf9rVkvaHQObvuxdWLCvykNcpZLkjQ7vcrDjep2ySzYmShZubiC6LabJ5nGGReYoKB1uU
 KUSmMFxXgjiUewBDBO5XO2h72GB2gqa6FsmFXVBkk1OOzyqk1ku5qcEeWdDqXwCDTf3waz7vbLs
 SulidlYBkrSP7hoCx+HCpPeQRPobBhP3F4N19OPB5Yq502AQnC1wqEC0v8JUnA9NIDqxiyVsVwY
 +opQHEbWF145hHphiu2JOrpUUWffFynVhkK2pR+jvhdZciOPb3rSHDpwChwtV6D+jkwfkncjk8D
 kAnAu56gDENOz
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id
 5a478bee46e88-38b182068a6mr24724386eec.9.1798328223884; 
 Sat, 26 Dec 2026 15:37:03 -0800 (PST)
Received: from localhost.localdomain ([47.154.24.103])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38bfd67a38asm50989921eec.3.2026.12.26.15.37.03
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 26 Dec 2026 15:37:03 -0800 (PST)
From: Baptiste Coudurier <baptiste.coudurier@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Aleksandar Rikalo <arikalo@gmail.com>,
 Baptiste Coudurier <baptiste.coudurier@gmail.com>
Subject: [PATCH 5/6] target/mips: Fix Loongson EXT indexed accesses with $zero
 as index
Date: Sat, 26 Dec 2026 15:35:56 -0800
Message-ID: <20261226233558.17282-6-baptiste.coudurier@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261226233558.17282-1-baptiste.coudurier@gmail.com>
References: <20261226233558.17282-1-baptiste.coudurier@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=baptiste.coudurier@gmail.com; helo=mail-dy1-x132e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 26 Dec 2026 19:41:27 -0500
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cpu_gpr[0] is NULL and was added to the address without a check, which
crashed QEMU. Compute the address once, with the check.

Fixes: 90e22a57af97 ("target/mips: Add loongson-ext lsdc2 group of instructions")
AI-used-for: code
Signed-off-by: Baptiste Coudurier <baptiste.coudurier@gmail.com>
---
 target/mips/tcg/translate.c | 20 +++-----------------
 1 file changed, 3 insertions(+), 17 deletions(-)

diff --git a/target/mips/tcg/translate.c b/target/mips/tcg/translate.c
index fe7ddc0aaf..dea6f89580 100644
--- a/target/mips/tcg/translate.c
+++ b/target/mips/tcg/translate.c
@@ -4177,7 +4177,9 @@ static void gen_loongson_lsdc2(DisasContext *ctx, int rt,
     t0 = tcg_temp_new();
 
     gen_base_offset_addr(ctx, t0, rs, offset);
-    gen_op_addr_add(ctx, t0, cpu_gpr[rd], t0);
+    if (rd) {
+        gen_op_addr_add(ctx, t0, cpu_gpr[rd], t0);
+    }
 
     switch (opc) {
     case OPC_GSLBX:
@@ -4190,30 +4192,18 @@ static void gen_loongson_lsdc2(DisasContext *ctx, int rt,
         gen_store_gpr(t0, rt);
         break;
     case OPC_GSLWX:
-        gen_base_offset_addr(ctx, t0, rs, offset);
-        if (rd) {
-            gen_op_addr_add(ctx, t0, cpu_gpr[rd], t0);
-        }
         tcg_gen_qemu_ld_tl(t0, t0, ctx->mem_idx, mo_endian(ctx) | MO_SL |
                            ctx->default_tcg_memop_mask);
         gen_store_gpr(t0, rt);
         break;
 #if defined(TARGET_MIPS64)
     case OPC_GSLDX:
-        gen_base_offset_addr(ctx, t0, rs, offset);
-        if (rd) {
-            gen_op_addr_add(ctx, t0, cpu_gpr[rd], t0);
-        }
         tcg_gen_qemu_ld_tl(t0, t0, ctx->mem_idx, mo_endian(ctx) | MO_UQ |
                            ctx->default_tcg_memop_mask);
         gen_store_gpr(t0, rt);
         break;
 #endif
     case OPC_GSLWXC1:
-        gen_base_offset_addr(ctx, t0, rs, offset);
-        if (rd) {
-            gen_op_addr_add(ctx, t0, cpu_gpr[rd], t0);
-        }
         fp0 = tcg_temp_new_i32();
         tcg_gen_qemu_ld_i32(fp0, t0, ctx->mem_idx, mo_endian(ctx) | MO_SL |
                             ctx->default_tcg_memop_mask);
@@ -4221,10 +4211,6 @@ static void gen_loongson_lsdc2(DisasContext *ctx, int rt,
         break;
 #if defined(TARGET_MIPS64)
     case OPC_GSLDXC1:
-        gen_base_offset_addr(ctx, t0, rs, offset);
-        if (rd) {
-            gen_op_addr_add(ctx, t0, cpu_gpr[rd], t0);
-        }
         tcg_gen_qemu_ld_tl(t0, t0, ctx->mem_idx, mo_endian(ctx) | MO_UQ |
                            ctx->default_tcg_memop_mask);
         gen_store_fpr64(ctx, t0, rt);
-- 
2.54.0 (Apple Git-157)


