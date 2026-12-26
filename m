Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35F0606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 00:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INxqEbNn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhcKH-0008Tq-84; Sat, 26 Dec 2026 19:41:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <baptiste.coudurier@gmail.com>)
 id 1xhbJy-0006bW-84
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 18:37:07 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <baptiste.coudurier@gmail.com>)
 id 1xhbJv-0007j5-R1
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 18:37:05 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38a2a394335so5684970eec.1
 for <qemu-devel@nongnu.org>; Sat, 26 Dec 2026 15:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798328222; x=1798933022; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xQ0w1Vr0EK+tDAT+g950Wapg0PHg0GajtdARUXmEQk4=;
 b=INxqEbNneaoShcfb4bYK+wiF4mlIiY+OUvVpM7svJibsMRguX62VRDZ7NjzhRXEHRD
 W/wbMUN/5DR9ImFozNRIh+X/iSP0evC6Sh6uSga604oKqyMXez311Ec0U1lOCp9moa6W
 LkTdtKt1NU2ZM55AlvCtweTuvdKFzh9pgaCP7s0f5A+lCVD4I2/i7TlKJYy/MtCTy9Hx
 b33WremkmLTCMhSDj34lIFpGnqdPs3ufUIvwQRKOtM/wwgBNtjgxhZxg1v6L14RfqkPS
 6VKY0wQrPR2Yi5jwMhGRAyksssjD9po5sZiyd8G7b6iGaF19qQ5TVzfr+BH3dLHkIHEw
 9oAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798328222; x=1798933022;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xQ0w1Vr0EK+tDAT+g950Wapg0PHg0GajtdARUXmEQk4=;
 b=PhimCDt0ricrUouaRsvdlYYGjO/KHAqUyvN28AlAhnTT6GvSv9pqZi2K1GXtAw74VV
 B5htxylRBTGeR1yrtwcgEFSwvTgMfhZa3IkeBHSdGdPheKBWBINrLZV7AoesbaYba9lx
 OSIZC/80Y46YVhVOX+WRy6aJHtINTOeyYG+njeDXGH/cp1sV2o2VOPN18X0dJoi6/SOd
 H8z8CBlb+DbVCIQHgwz9Dr1kFtTrk3Bnr6yVm/43/c1U++ZCF8iV62rq4XmKiROY7Ifv
 lQO3Sqz88CsyeEVtkJASCZK+1qGhXP9HoHo3u8E56HKDOkKRkufXfHr1FpuLKhAwBq7p
 1wIw==
X-Gm-Message-State: AB4q+uHQolbsH4imEjTeLZpeo/jdQyJLvlLvyxLZWRNZ0zDQAeMiAwCJ
 EedMxoYw6Yk0kxk2wbB/BRBYcZJyt19UYBeK4BrBfKhbdZVMpr0L29ZRjTfcSSqX
X-Gm-Gg: AZFdTZcCisinr5CrKiraAn9UzPOEGsZ0ldqKsbeBscnIC1swPXn4GCemmaFOzLZEbX8
 39th+CmKetfsv/f9n/beeSNxuuj5TRPr2gOwAZeZSkhlo+AHqWHsiHssFvWTI/qOZyNAtz60vOI
 ZkjLU44Ks/FGZdc3gKYde6nYiEpOa5x5ChgRCxh/tTQcl2oge3IeZAD/uNSE0WLyd0NrfY3Vf60
 lqNMz5IV4Y+yeMznAoE3sJourUvUc2w5MShsHUrI9Vq1JnM9Q0IYzM+VFXgOnNvLgd0OhJtpWiB
 SE5iculi2T2r7JDeUV8ZbX2HhwFl9cKtNLuRu293NBHp5Z4v/m4J0BxSf8n9WV9s96MCCGn0auJ
 6ngrk9aiERlPSvSk4TB293N5w349FsuMtfxX78pGVr+/QHm8gslcKtMhMGhBuF2AwNHoJg5BHI2
 DfNPg+c4Rw/5YuJHeFEoUr6eC+lrSukASXdQjjsJH+DlOSxIs4ULxEcEFpIDaitCN02bf0z3X2x
 3/qFjHYNxtaR2925bkpWA0BEKt7w780dGoZulRXzKBEl++H1DcuByJ5QDkpMc1t5EIkQBaqqMFl
 zFjlj69eqF8yiE25txvVwwRjupXpcGZbt2GXgwI/SQNmAmMAbzz5AfZju75Kj8SEfsFoGSAvB9q
 4q9uqxjKeQi2xeRix1EaSQiwJy5fQJ+98AQ==
X-Received: by 2002:a05:7300:238f:b0:38a:5ce0:3919 with SMTP id
 5a478bee46e88-38b1822abadmr22872907eec.7.1798328222184; 
 Sat, 26 Dec 2026 15:37:02 -0800 (PST)
Received: from localhost.localdomain ([47.154.24.103])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38bfd67a38asm50989921eec.3.2026.12.26.15.37.01
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 26 Dec 2026 15:37:01 -0800 (PST)
From: Baptiste Coudurier <baptiste.coudurier@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Aleksandar Rikalo <arikalo@gmail.com>,
 Baptiste Coudurier <baptiste.coudurier@gmail.com>
Subject: [PATCH 2/6] target/mips: Fix Loongson MMI PMAXUB/PMINUB upper four
 bytes
Date: Sat, 26 Dec 2026 15:35:53 -0800
Message-ID: <20261226233558.17282-3-baptiste.coudurier@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261226233558.17282-1-baptiste.coudurier@gmail.com>
References: <20261226233558.17282-1-baptiste.coudurier@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=baptiste.coudurier@gmail.com; helo=mail-dy1-x1336.google.com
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

Only the low four bytes were handled, the upper four came from the
first operand.

Fixes: bd277fa1966b ("target-mips: Implement Loongson Multimedia Instructions")
AI-used-for: code
Signed-off-by: Baptiste Coudurier <baptiste.coudurier@gmail.com>
---
 target/mips/tcg/lmmi_helper.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/mips/tcg/lmmi_helper.c b/target/mips/tcg/lmmi_helper.c
index 2cd449af5a..725c32ca6a 100644
--- a/target/mips/tcg/lmmi_helper.c
+++ b/target/mips/tcg/lmmi_helper.c
@@ -456,7 +456,7 @@ uint64_t HELPER(pmaxub)(uint64_t fs, uint64_t ft)
 
     vs.d = fs;
     vt.d = ft;
-    for (i = 0; i < 4; i++) {
+    for (i = 0; i < 8; i++) {
         vs.ub[i] = (vs.ub[i] >= vt.ub[i] ? vs.ub[i] : vt.ub[i]);
     }
     return vs.d;
@@ -469,7 +469,7 @@ uint64_t HELPER(pminub)(uint64_t fs, uint64_t ft)
 
     vs.d = fs;
     vt.d = ft;
-    for (i = 0; i < 4; i++) {
+    for (i = 0; i < 8; i++) {
         vs.ub[i] = (vs.ub[i] <= vt.ub[i] ? vs.ub[i] : vt.ub[i]);
     }
     return vs.d;
-- 
2.54.0 (Apple Git-157)


