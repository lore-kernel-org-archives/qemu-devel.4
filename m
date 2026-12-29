Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A584E606A335
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f463aiKd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVn0-0004dD-6h; Tue, 29 Dec 2026 06:54:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmp-0003sh-R6
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:41 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmo-0003tU-AL
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:39 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38adaf3b69aso6560037eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545277; x=1799150077; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=o9pz1LRNdhowDdQPzpVCM46NVg1KJ5ftiMI6DhaT9pM=;
 b=f463aiKdcuXaikrdPAXC2TWQsw9y/1HyChMiWqsFzI1YIrDLSqWdIHfIji2MGbid+o
 fXLNW7Q6nUzhscvhIIFG1EuCQ3zEXQ24XdYpkPwFsU6vPDt7kPjewz3iscfLgY/WIjLK
 sfapVq4GfZFtCe7gIFA6N+ikY9Y+zkbLNh9U9E1oM0OvXB73o/ewrPfL6wDVM67tE11i
 MSkVFTWy/kDttysVPyPbGdtE336knoklU5dndBpXbllXTxR1J1JYY6yC6EZeMnyH9afy
 2i88dqn/g54fIPRpusMxDea+6Xc8BPiOXr/wxT8ZLgUZC86gje6jE3hhpe27/cUJIlpR
 Zv3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545277; x=1799150077;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=o9pz1LRNdhowDdQPzpVCM46NVg1KJ5ftiMI6DhaT9pM=;
 b=WlqSE/E0uZ+6XCm2w8kBqpizyGpNoABekUlsh/nM2g/olrr8WnEfmqqxyulJxNeEap
 eh4LuQ0FWpAaqM4MSqYOP61Rc1EFN1ll0eWqffPyU2IHASXjgS8/ILVfYbw0pPp4/Ngp
 F8Pnjck0iuV0s2lmywckL7Cv0hk9aYpL9waWOZyivagHnvaXSjWEYVNdDfstrE5qO5LZ
 2qvmFavCKZ6wmh7NfzhE9MrZlvtc43n9vUc8RA0N/Vwy23THIveW+/mTk7FDCPPuV4mt
 Cr3jrN5podTXY31Vv83CGrUTjTdNgAWGMsXhduFbgkMVeMAgewGz8jjt1t3lNysYZs3D
 kAVg==
X-Gm-Message-State: AB4q+uEY5WWlnbD0y6THcYLRD0zBKMB0qvKas80Ej64iBpjv+D6yfm9e
 +rIjXXJkw6NvtMgaB7FuZ/O4LzbN6ZSdXXNotl7sKcF7I6hWGgnSHXbgqTOZwBtFRPd8KtC+EyB
 c2D0+L3c=
X-Gm-Gg: AZFdTZcauN5iUXCgxI4udx1gymLsDM9cLnVDULoUrpmnAVeg+dHdsw4Ahtk5S6ZmMeA
 8OQqsOaY+iG1dmiMvd5jKb7mhs6seRXJoVSz20QY/abQPe1NwvsGwr/hrUbcZP0ruLRYehMEti3
 iBvEVXc/QdD8unafF+Ed7Co2qTc/ov/YFJnXJpSt5uSE+HdHk3+dpUOL+3ANpdvE035/DMydaQz
 aoDxyWFCFioxeeUPLRx1azsB7+gPQxWVtZuRDggeF6LOap4mNJdtzmYuojPt+7NEJRSto/ZWt6s
 1zCET0o8GImQ3bOF4p3KsdNrwDpR3mlHnyfdMd/apGO5HG8qRl/W7QfZJyjiSWhYTsL4irvN4lg
 VMCWVd2gtscRsrV63tWPc4L56RuM3+VdPpKGiubmfwqkLoXVWOTcKsC9niyp4+byZUATCDd2bTU
 45BScX0cAgtSpfFtR9/NK7fX7POFGKumPi0hBZeC1ldrx27W4xaWvas7YYLRy6/faaTxAlXWhpG
 aRnCDJXCv+73EvSXksB8T9ZIPRBR7vDnunWbF89c331L50JSyq1aScrubDLuprANwmVpqzkci0t
 B0LzWcIFFhjPl7doTekvsfXUFgmeFMQ5bbKT4Ru7ICqLgTRpv/f6
X-Received: by 2002:a05:7300:5b88:b0:387:4c40:b7a0 with SMTP id
 5a478bee46e88-38b182a9d4amr31525714eec.14.1798545276638; 
 Tue, 29 Dec 2026 03:54:36 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.54.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:36 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>
Subject: [PULL 30/36] accel/tcg: Update stale TranslationBlock::jmp_lock
 comment
Date: Tue, 29 Dec 2026 22:53:07 +1100
Message-ID: <20261229115314.2458236-32-richard.henderson@linaro.org>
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

jmp_lock was placed to fill a 4-byte hole, but commit 9da6079b2695
("tcg: Add TranslationBlock.jmp_insn_offset") added jmp_insn_offset[],
so jmp_lock, jmp_reset_offset[] and jmp_insn_offset[] now take 12
bytes, leaving a 4-byte hole after jmp_insn_offset.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Anton Johansson <anjo@rev.ng>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223102740.80448-2-philmd@mailo.com>
---
 include/exec/translation-block.h | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/include/exec/translation-block.h b/include/exec/translation-block.h
index 1400daab8e..95523e53e3 100644
--- a/include/exec/translation-block.h
+++ b/include/exec/translation-block.h
@@ -120,7 +120,11 @@ struct TranslationBlock {
     tb_page_addr_t page_addr[2];
 #endif
 
-    /* jmp_lock placed here to fill a 4-byte hole. Its documentation is below */
+    /*
+     * jmp_lock, jmp_reset_offset[] and jmp_insn_offset[] take 12 bytes,
+     * leaving a 4-byte hole before jmp_target_addr[].
+     * jmp_lock documentation is below.
+     */
     QemuSpin jmp_lock;
 
     /* The following data are used to directly call another TB from
-- 
2.53.0


