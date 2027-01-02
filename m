Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0245B606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XpsnGTgl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvVO-0004sA-R8; Sat, 02 Jan 2027 04:34:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvVN-0004pR-1M
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:29 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvVL-0001j7-DA
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:28 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-38aa42d64daso15697619eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882466; x=1799487266;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rOosDTFmIPRcjhDfC3eTZF3FS+s+b+A58rAVQnzJbUM=;
 b=XpsnGTglKxvfENv5rDvpSQyGA8lZUpQqII4aFxRlWPhJDQiad+488j7qMo3Og5Eq/w
 u/9KGVQBK+58ki6mqbfWgQ0tKyInUuZrS5g/1ws4lPGxJWTMgHGcXJop/vOcRs79Zk9K
 0TV9EOVGNVR/Hmhbx5QSNDsspnTmfx+mSxMiQvhw28j8qMtphhIiCTyFNTD92UKu5GLn
 L8XiLUVhqEztcITf9xjAde3AyTJzwiAIBuvmPNoGEsnVTVvxlJrlvyQbJczE3NNbMAwM
 XZ3WrBi1SVlT7qSVT2R1bwOnzSmGQr0UmMSJRx4rGDNgEzA5BJn4PUpOuSUJMgejbJOn
 Tpdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882466; x=1799487266;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rOosDTFmIPRcjhDfC3eTZF3FS+s+b+A58rAVQnzJbUM=;
 b=tURjbU69YsCssOvWW8Qzet1McdE/Yv0A2u8vbk0oyXIAcyDiUK0OzEPi3CLLRmkbh+
 /KC4wA1w3DPPoaK+SSFc999jQfUPAlb5/PpMnmQSgFjqfI74nYKX/apbE/vAQ+GpNBiR
 EgFScwjJ2X+vRC1SPHjad7wVJeO+K421i++M5e4PUsIuRatnH710fWUvqdVbM2SARd8w
 WNXvsxhzb8E6NZwnW6aNyGRk3kDszUXhyzPcOhvj/DxlWjEP8ZPG6KiYxTyBdKpsldHJ
 F8Zz04zzPUuoXvBJHmrrwyT+tVCvASXNmatxzRPc6ie6v8iRgzq3K9wd56oiTSkTdk6L
 NuXw==
X-Gm-Message-State: AB4q+uEBrdXHQhGdJqI4cjti9fFavN3+8jSnpSuoKNmVJ3Nqm0oZragT
 o+4TfQYf5NQ5QdPfmR7Nzl7EM4a/zEzaPifJSpi2HXGUGthTS20wyMk9E3eTlatS6tDDV5axqEl
 bRnNpIFE=
X-Gm-Gg: AZFdTZd4H94Zr1n/QhePOnYWlWiH6F3Dy0h6OfkKKZLOgdaAvIYOu/+5iAKVQ1hxxa2
 Q9NSOiKuYfap0OjrsJA0yykYZi9JmZHnfahvU1IzLY5/vOchzac/dU6RMjVYhT1SRsJ1hvL2OPl
 RnbAh87xWH0RgLGeY1q3GToNzwARY77EieFYSKYDs6A2i8RoHUzt/FEh/JWicGKIsxLHBq27Tdy
 f2Je1h3Tolmd075c1icZ/qZPBsj/qqHbuZnfp6IL5k23fZu/SpdcbK+ay02jxkPq+YM9G6rsbR+
 77kgrr5kSj1I2AzZobk083DoI5INRkkbGD6+shfHIwtxERwz4KeotBcVPAYNvX5bp5408PSYHnw
 hWOhop33TREwR4dr3w6GxzzFGjVqZkWNrSSFkijwrAxL6hq3wuLkSSw7KZne8RZi4Ok/wcZdvyr
 MMo9/g6ocSnWD9Lywzbep4LW4DWICFGifNwS05wk/Q1h5B+l/kQZTLQ6x0PYQpGztGX+GNVoBqF
 44+THNrucGIv2XMZfgPUH/fz3pWzHr0K5mZWZkJmFJsC+9P4vh26royPGsHbM2f7fPLhoJ4s5m2
 msEO+V+3lvXAoCBBWSg5Dj629TIcAh4T/vLUuBwMjYNzJ37nhd1wMlw=
X-Received: by 2002:a05:7023:c9c6:20b0:1ba:5489:6067 with SMTP id
 a92af1059eb24-1c9b96c89b9mr31922348c88.31.1798882465575; 
 Sat, 02 Jan 2027 01:34:25 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.34.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:34:25 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 37/88] target/mips: Use phys_addr_from_full
Date: Sat,  2 Jan 2027 20:32:08 +1100
Message-ID: <20270102093259.2313570-38-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1330.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Richard Henderson <richard.henderson@linaro.org>

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/mips/tcg/ldst_helper.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/target/mips/tcg/ldst_helper.c b/target/mips/tcg/ldst_helper.c
index 13bf71ca22..1dae3af419 100644
--- a/target/mips/tcg/ldst_helper.c
+++ b/target/mips/tcg/ldst_helper.c
@@ -47,7 +47,7 @@ target_ulong HELPER(name)(CPUMIPSState *env, target_ulong arg,                \
     flags = probe_access_full(env, arg, size, MMU_DATA_LOAD, mem_idx,         \
                               true, &host_unused, &full, ra);                 \
     assert(!(flags & TLB_INVALID_MASK));                                      \
-    env->CP0_LLAddr = full->phys_addr;                                        \
+    env->CP0_LLAddr = phys_addr_from_full(full, arg);                         \
     env->lladdr = arg;                                                        \
     return env->llval;                                                        \
 }
-- 
2.53.0


