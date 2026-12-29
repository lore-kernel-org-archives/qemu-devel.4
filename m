Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEAE606A682
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EwaZO6Vt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVn3-000533-N4; Tue, 29 Dec 2026 06:54:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVn1-0004pa-Jx
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:51 -0500
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmz-0005am-NW
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:51 -0500
Received: by mail-dl1-x1234.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so7344459c88.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545288; x=1799150088; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gmAWY7uHwCbgfvDByssggnnhYDwX++rGlDSDoY2Sv0c=;
 b=EwaZO6VtA5bCMEA0M0HuoMF87LgL0N3tjKej5tel0URIWdELZ1TVcKTwabhHelLG03
 hfYySPCyXKUBp+9ZreLwey8mU0K4kZU/TbkTE7n8Nbe9xbEjSjvvMk2PQWwEiw9uuAsH
 Tpjk3NwkiEnqg9puAty1Rc9E7RFAiSbFiHFMkw3JO7dLyJ4B/SEoiU+xxamMnKVm9EIZ
 +TU6cEv8FfxU5lMRaKWMZCVKR045itp8dlfpU6OnAzSjwuuhvz2m6sCInO/Q/r11GR7N
 3n2qJraw1h27EijxX5zSieV7Ndi+ljW+K1i2vtFKwmzgJnGL979FIsrHMmWog/TQZKJe
 lnrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545288; x=1799150088;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gmAWY7uHwCbgfvDByssggnnhYDwX++rGlDSDoY2Sv0c=;
 b=aknVAnOQiQhQ4fGCkXg7WV574yIoDQYnrXQy9wTkOsADbXcsq58XuEd7DD6Kp7O3Ab
 661TEhCJt8lOXS84D0TXe6r3B9/f04aEwIf0tFTSzNEWgrvErWq7DEwCDEbJRY8kL+jh
 ad7IEzVOSJRtwdE1KARKcrc8pyLMOEv03YUdDqe0sb3O0ozpT5ZFnTzMGX1m3UaDva5l
 vgJgKkwSUvnEtzYRzGmcWKZ8bLxPSkCtJc1xtUnJT2a35QN7QFAMrWJNmlLv320r4Dzt
 TvI/jGEO23TzlxmAXzS6VZAYjw8ONXM/dfcDKIm6XHmnxlyHopkcsrpXt6gB/a4K5Ahf
 HMTA==
X-Gm-Message-State: AB4q+uGQ86z8XeMl1ooRICm7kMKp+At+GGuEJ6xTaiUYOfL3rKENSyg3
 x2vE2+g5VeOjDeI4ViOYbQsj6aSrO4vw3XfY0iqTJUH4zq5Gt/GIdbEtnhG6blz5+uIO83/kUlw
 gFWPRL2Y=
X-Gm-Gg: AZFdTZdUzKjkzFFhfxAmr26QpnxRZJC2Em4LvErX4nagDWNraPc//2WrUm1U6WE4LMk
 C3jw52A2eOXZ7PKMG2Hy0jhXPCUOUZ1xWs3mRQrz/SIGvrIWuLNVAK0dDoF0W3KpeUt4nyeqreq
 dAWI9toLkqg4vvNMvNxv0U3hmCCnaFkgE7DnVt7i0Oh1s5D/bPGQ8ac49RnzjagsIB7IUI4D8AR
 JES8LZHF6pbmWBrjYLPnnuOphUAeisNczcmKwtEZs6J1jxRk7Vm6WXsFtALiJjzeX4TFwijkwwG
 I/MSl5oTbjR2VZXmy24OJgK3BzA8qvpqwGOcudxwnq538o0B4UBxI05u+/58z8iFzMyiE8q5u59
 ANfVpBKTXfP61L/mM1/rJh5wmYhH8z8tIDObHmz8MA1JxH1Xd/A6QkgBAWLjhxczkviPYOPdf6r
 RHlMeO/H43C/ASBe1cbdRxrcWlr6rrTxM22JT8ux2ShOmN7mQVaZu0R7ht1DqPdweAkppq8H4Ma
 3BsNChreSEMNMQv+6CUEjSHMZmGX2ZDcqCjFME7nsKBOoHRqMgUAImGQ4K8WiR5V+VZA+yJa+dw
 uajnzY5qeuz/dL+d8zwVgczjB5EbE8a2xawM4oVpnaiVdwas6+v6
X-Received: by 2002:a05:7301:d80f:10b0:38d:39ab:9e5c with SMTP id
 5a478bee46e88-38d39aba8c3mr11303256eec.23.1798545287994; 
 Tue, 29 Dec 2026 03:54:47 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.54.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:47 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PULL 35/36] accel/tcg: Hash upper TB flags separately in
 tb_hash_func()
Date: Tue, 29 Dec 2026 22:53:12 +1100
Message-ID: <20261229115314.2458236-37-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1234;
 envelope-from=richard.henderson@linaro.org; helo=mail-dl1-x1234.google.com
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

Folding flags bits 32..63 into the cflags argument lets them alias
CF_COUNT_MASK and other low cflags bits (e.g. riscv ALTFMT vs
CF_COUNT_MASK bit 0). Hash the upper flags in their own xxhash2()
call and XOR it into the result.

tb-hash-bench on an Apple M1 Pro (median, ns per hash):

                 before   after
    latency        12.3    12.9
    throughput      2.9     4.4

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223102740.80448-7-philmd@mailo.com>
---
 accel/tcg/tb-hash-func.h | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/accel/tcg/tb-hash-func.h b/accel/tcg/tb-hash-func.h
index 5461b9c1f4..69d0b2d215 100644
--- a/accel/tcg/tb-hash-func.h
+++ b/accel/tcg/tb-hash-func.h
@@ -13,8 +13,9 @@ static inline
 uint32_t tb_hash_func_xxhash(uint64_t phys_pc, uint64_t pc,
                              uint64_t flags, uint64_t flags2, uint32_t cflags)
 {
-    /* Fold the upper flag bits into the cflags slot. */
-    return qemu_xxhash8(phys_pc, pc, flags2, flags, cflags ^ (flags >> 32));
+    /* Hash the upper flag bits separately, so they do not alias cflags. */
+    return qemu_xxhash8(phys_pc, pc, flags2, flags, cflags)
+           ^ qemu_xxhash2(flags >> 32);
 }
 
 #endif
-- 
2.53.0


