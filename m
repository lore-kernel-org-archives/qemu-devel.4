Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0147F606A683
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GJTZRfhw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVlt-00019T-8k; Tue, 29 Dec 2026 06:53:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVls-00019D-6c
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:40 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlq-0004qu-Jv
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:39 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38aa42d64daso10365902eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545217; x=1799150017; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uI5RUgtq+CePAKzDeESg59YAtB6MRL0hpsd7dL40Jmw=;
 b=GJTZRfhw2llf82HJ+71JsFmgB6nlNnMdE/hY0DaqTk4GbkX8Ffa17mzpClubWP9WTJ
 sbjdNUzwcpvy3ubf4Ma/AxG8GzE/1IjKPA8gmYZ4vnTjH0/EOlDXFj/DG6pLq7m5m45Q
 Xjo8DiyMqrvXNGnhaTInTKcHYVyO1nHJuxn4rleGW+/LpzNLzt1F5IX/6FM/zU8oQxJY
 hSNprOy/m6LA5Tq3+0VQ5rg4g+uBvnePdGnVf6OT0VHWmW8UsPwjk7arZYgqJBmDyFSJ
 2L7ghlsENxW2iYq0TvOe1ZtKFgorkB5tVkvj1KPjAC7GSsP14pofhDhuhjRv/fkv68x6
 pXIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545217; x=1799150017;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uI5RUgtq+CePAKzDeESg59YAtB6MRL0hpsd7dL40Jmw=;
 b=ytdL16894cHVV8eOC1sldop93vBlUynoyoQUGl/zglmcwHZBhSM0ThvfHw4NuhEK1b
 fPG0Hud0JDtBGp4uufkPk4O7jZLq5vKXP9Xcm1HdpCxuMJ75YX2NIxj3NcWPSBwCfTFx
 n5RD9pKKrk+dsWgqBE8Yd3Dq5i30HoU2aUBROLJfdHK4vzJyum1Ofo9R6qcPU5PprUBG
 1se0RpIjBfqHzGKTMaS4AfuyGnIRhb1Q2wyrdEW/1BIUr2oryiq1GkOy9aU60n4ri4H7
 ZWcB3XNVki3bPZdLretEgN5kbR91eG6y/2+QbYyVEbnAFtM/cQrOcZDriYSJygMTQF4c
 xqxg==
X-Gm-Message-State: AB4q+uHUKmu5yB+MRMZzUvKq8yhytp3yZt3/nBT8WmPaySEoy+aQtT9Q
 klvz1SzMR59asGazYHaMZ/eaSJYMI6O5Gf5TpMRtsqxNamRtukBYYcC4cSIDsGfa9O6zh1B28wc
 YnWdhV9g=
X-Gm-Gg: AZFdTZfvuQ3cLBodDnGCY6ZlVBwQp3xd2zABlo0G0Yh8NaoStkuSraI5RxitXg5sg17
 3m9qYX/P5AEEwGXp8xEfPnNSlvN5fvrL9QK1wJJwrLq+Av5L0pNdPj1mkVc+ouDZxeDvKpG+JWs
 /7ECRx9zQ21Zy7Y7KKfpdIhdwLHhGoq/YFtuMmqTZiMhpoEPDPadrHJHnglG/Xgbt2gERfih+kY
 smgN4iLuPlpw26PfqnXTWoF+9DjPbP4dL0theXSjxBinn4JyRKHZUub5ZymY5yzWfso+2Y84WZK
 6Ymlk0LfK5O+cMvg7nnikKqOqbtyQBRbqeRI6xQFfeqV3+gQ2NsRThroYh770gepiDvtQndxTqO
 xDffNB03h2T97hyV1YR8yFbuIyIvT37fQ5xdoXruUVMh/RKarCo6+HcVz/uqBkA2eJTd0y7SRxW
 e6jsn8OBXWIZuZQxMGOfFDhUfKD0Q0R7dpfCeW5jyby2M6lXzzQYmSuzjKWC7xf10ITA5qtwnij
 l9MABDmu+yluV1jM4iCdyGIwEjKj7Sq8Z2hfFWQXSXg6k4fHY+QJbfba3ZUX0I7t9mC1nDrmfyI
 U95iPCKRKq9K469OTmhZndhHnuub6MmUBsVIRzm3u7Mqc3m3Mgtg
X-Received: by 2002:a05:7300:7312:b0:369:1401:c5c2 with SMTP id
 5a478bee46e88-38b27835644mr31790542eec.26.1798545217141; 
 Tue, 29 Dec 2026 03:53:37 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.53.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:53:36 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>
Subject: [PULL 07/36] target/arm: Widen CPUARMTBFlags::flags to 64 bits
Date: Tue, 29 Dec 2026 22:52:44 +1100
Message-ID: <20261229115314.2458236-9-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132e.google.com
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

Use the 64-bit field accessors for TBFLAG_ANY and print the value
with PRIx64. Prepare for TranslationBlock::flags becoming 64-bit.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Anton Johansson <anjo@rev.ng>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223103130.81198-2-philmd@mailo.com>
---
 target/arm/cpu.h        | 12 ++++++------
 target/arm/tcg/hflags.c |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index 1061961188..7ae53ff55c 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -150,7 +150,7 @@ typedef struct ARMPACKey {
 
 /* See the commentary above the TBFLAG field definitions.  */
 typedef struct CPUARMTBFlags {
-    uint32_t flags;
+    uint64_t flags;
     uint64_t flags2;
 } CPUARMTBFlags;
 
@@ -2615,12 +2615,12 @@ FIELD(TBFLAG_A64, MTE0_STORE_ONLY, 48, 1)
 FIELD(TBFLAG_A64, MTX, 49, 2)
 
 /*
- * Helpers for using the above. Note that only the A64 accessors use
- * FIELD_DP64() and FIELD_EX64(), because in the other cases the flags
- * word either is or might be 32 bits only.
+ * Helpers for using the above. Note that only the ANY and A64 accessors
+ * use FIELD_DP64() and FIELD_EX64(), because the A32, M32 and AM32
+ * fields all fit in 32 bits.
  */
 #define DP_TBFLAG_ANY(DST, WHICH, VAL) \
-    ((DST).flags = FIELD_DP32((DST).flags, TBFLAG_ANY, WHICH, VAL))
+    ((DST).flags = FIELD_DP64((DST).flags, TBFLAG_ANY, WHICH, VAL))
 #define DP_TBFLAG_A64(DST, WHICH, VAL) \
     ((DST).flags2 = FIELD_DP64((DST).flags2, TBFLAG_A64, WHICH, VAL))
 #define DP_TBFLAG_A32(DST, WHICH, VAL) \
@@ -2630,7 +2630,7 @@ FIELD(TBFLAG_A64, MTX, 49, 2)
 #define DP_TBFLAG_AM32(DST, WHICH, VAL) \
     ((DST).flags2 = FIELD_DP32((DST).flags2, TBFLAG_AM32, WHICH, VAL))
 
-#define EX_TBFLAG_ANY(IN, WHICH)   FIELD_EX32((IN).flags, TBFLAG_ANY, WHICH)
+#define EX_TBFLAG_ANY(IN, WHICH)   FIELD_EX64((IN).flags, TBFLAG_ANY, WHICH)
 #define EX_TBFLAG_A64(IN, WHICH)   FIELD_EX64((IN).flags2, TBFLAG_A64, WHICH)
 #define EX_TBFLAG_A32(IN, WHICH)   FIELD_EX32((IN).flags2, TBFLAG_A32, WHICH)
 #define EX_TBFLAG_M32(IN, WHICH)   FIELD_EX32((IN).flags2, TBFLAG_M32, WHICH)
diff --git a/target/arm/tcg/hflags.c b/target/arm/tcg/hflags.c
index 0d53e1f3d7..807d342fde 100644
--- a/target/arm/tcg/hflags.c
+++ b/target/arm/tcg/hflags.c
@@ -755,8 +755,8 @@ static void assert_hflags_rebuild_correctly(const CPUARMState *env)
 
     if (unlikely(c.flags != r.flags || c.flags2 != r.flags2)) {
         fprintf(stderr, "TCG hflags mismatch "
-                        "(current:(0x%08x,0x%016" PRIx64 ")"
-                        " rebuilt:(0x%08x,0x%016" PRIx64 ")\n",
+                        "(current:(0x%016" PRIx64 ",0x%016" PRIx64 ")"
+                        " rebuilt:(0x%016" PRIx64 ",0x%016" PRIx64 ")\n",
                 c.flags, c.flags2, r.flags, r.flags2);
         abort();
     }
-- 
2.53.0


