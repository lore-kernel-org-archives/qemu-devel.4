Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F9BC606A335
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DTvKgB82
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVmI-00020M-8H; Tue, 29 Dec 2026 06:54:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmF-0001to-GB
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:03 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmD-0007JP-TX
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:03 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-38d03109f4cso365167eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545240; x=1799150040; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CGf9q7wGYHwHCMk030g49Xkm50lcwHC2zArxBdpt5LU=;
 b=DTvKgB825pKSsc9fyKJKwYUqI/2IJ1oAT3xNSICkS2lDm+ZrSFAxzSmuf0uzViXMsh
 ORK35NXmq68zrQKMwax7zD3t1nEY1B3HifkEp6TovgvvzCj+RXotrtjcOr54u0a5o36u
 NYm6aMoyYKxlJ9jnWiJAXZnXzUTwgWZ3uWnouqYwR/QiQm5nAcVlulKI83yKPNKxq/4f
 +7srkxyddQmipaB6mF2janIs8t6c9cm7iUjvatgG+otYBALqyiqyp9a4t7giDedFLSF5
 GJTcZrAOvOVTIBoA912Gs2LsiT8VXQprRruvj7DXYnIs0pl+pD901OMmtOkvOHW3O6Ty
 UU8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545240; x=1799150040;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CGf9q7wGYHwHCMk030g49Xkm50lcwHC2zArxBdpt5LU=;
 b=0pUzfXpXBJ6dcgvx+M4vKjng9QiZukqUNMB2KNjLaSvM2zZkZ89ZaW87MeDwaY8LbY
 FpV6yTwhzReYTi/foSDIQZFMsUO81d/FnurpGnH61wyluuiYxQdZH/Brps6/rRAhxCE8
 8S8smftNA33/NfSb5ny8ETHPZFUCWdF4k3F/NXpn2UfbLox2rfWroSefUdOEzhllco+a
 tfq6d/8eMjj5yIN8h/UbS+mpEunUnZrRpZAZDsbVQtEGZ4PQLUSSu9mb5NTRB2q4sost
 VVgcv3rep/s9J9q0DuPeoJOJJ8QBY49wKKF8WtrEvQYTVD5wvma3Gyj4blRqbAxYd08n
 m1dw==
X-Gm-Message-State: AB4q+uF78032/6ewZTg9bkw3TaaAYkTHYWqalXYe8cNIez/9isyUO8DN
 m9bxdJ/FPZiPTUVWzXnqJKtmPfuhRkEYrCkaboTEzuDERTlRdTpF1qHZ/hw0okkvUdo7r4RYe5E
 gHgDRcx4=
X-Gm-Gg: AZFdTZfyAJC2EJfd4ohBRw1e489LOYRDSMJbeyuzhwUwmofy7QaofhIKsQxvCs0T8uq
 lt+HY553j7EO40T1PQ5kwbXSD/O56/imjyoMntX9RQD3u7g0nQrWKv1KgmetMF2FLLjzuR0uagH
 r54ltfXhf29j0r9NqHh5+nnn+4y0E33UKn1tBw2lMezI4dx1eiOP3tCdqsMqPy85pGAwxCWzDSi
 i9aLZvx9P0N0Rhs5OJvnl4Dw4JuQCdL/tuRt3XVSp55swc13R/0TECz3ealmQeSyccicDXanWJa
 /xsfJqARabCmsDJwXvYyrqtUCO0xxM48GgKLcJ4T4hokey7r8Q9QTSlZrtqdzfK2rrSrcOBT77r
 OHFLS0Iu2eYjQbbo3ZBhQ0G8NtKMaqLIqIZ9m+dtfVTcF0jt5a21mx+1cw3hzA36v8MjLFhXyGE
 ICdwPhB+8m08dnk0pd7bZizkR664YHKxHU1/uxNMlvkLwQzpA7670Qg9x53gsPwIAXIxO9iZI0G
 ftzQ3VClJqBULr/BpzcKS3JQrKHksGbQNKGXtsnlwunRb419wwpD+7rUqNROwTB0v903NEDSpyN
 bhSf+g3u8CFfjK44y6dW9OpOfJLjTAS713t9oa/r0gjBQl3AQv1ZdQ==
X-Received: by 2002:a05:7300:6d23:b0:38d:4988:dcc3 with SMTP id
 5a478bee46e88-38d4988e50amr11662303eec.18.1798545240339; 
 Tue, 29 Dec 2026 03:54:00 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.53.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:00 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>
Subject: [PULL 16/36] target/microblaze: Use 64-bit TB flags
Date: Tue, 29 Dec 2026 22:52:53 +1100
Message-ID: <20261229115314.2458236-18-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132c.google.com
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

TranslationBlock::flags and TCGTBCPUState::flags are now
64-bit, use matching types for the values derived from them.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Anton Johansson <anjo@rev.ng>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223103130.81198-11-philmd@mailo.com>
---
 target/microblaze/translate.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/target/microblaze/translate.c b/target/microblaze/translate.c
index 8b219afb5d..4c869f77f5 100644
--- a/target/microblaze/translate.c
+++ b/target/microblaze/translate.c
@@ -68,8 +68,8 @@ typedef struct DisasContext {
 
     /* Decoder.  */
     uint32_t ext_imm;
-    unsigned int tb_flags;
-    unsigned int tb_flags_to_set;
+    uint64_t tb_flags;
+    uint64_t tb_flags_to_set;
     int mem_index;
 
     /* Condition under which to jump, including NEVER and ALWAYS. */
@@ -1668,7 +1668,7 @@ static void mb_tr_translate_insn(DisasContextBase *dcb, CPUState *cs)
         /*
          * Finish any return-from branch.
          */
-        uint32_t rt_ibe = dc->tb_flags & (DRTI_FLAG | DRTB_FLAG | DRTE_FLAG);
+        uint64_t rt_ibe = dc->tb_flags & (DRTI_FLAG | DRTB_FLAG | DRTE_FLAG);
         if (unlikely(rt_ibe != 0)) {
             dc->tb_flags &= ~(DRTI_FLAG | DRTB_FLAG | DRTE_FLAG);
             if (rt_ibe & DRTI_FLAG) {
-- 
2.53.0


