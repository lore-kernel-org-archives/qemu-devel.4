Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBF6606A321
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 00:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EBVxZSan
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhcKT-0008Vj-IT; Sat, 26 Dec 2026 19:41:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <baptiste.coudurier@gmail.com>)
 id 1xhbJx-0006bJ-1X
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 18:37:05 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <baptiste.coudurier@gmail.com>)
 id 1xhbJv-0007gF-BO
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 18:37:04 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38aa42d64daso7095213eec.0
 for <qemu-devel@nongnu.org>; Sat, 26 Dec 2026 15:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798328222; x=1798933022; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+Oyw6FbGdRNaiD73P/86jqvnYrvPNOrT+JNa5eAUr8E=;
 b=EBVxZSanxmN4OCg54fIouy+KeL0xuaT+eMWxLKbF5YOWkUrDx5TRaNEvssHLh0HwWf
 V0KvGdZI53tXuHeLOQdkpVrRFGtknjKeAVR1rHa07IHbhW4QbajMXfBnS+3OyzcJvmfi
 i/7GTyS5Y9A9P0SXnl8A3oxI2TFAvmssmwqYd3u4rUJ0veDPV5f0mWJUWrH47te2Qhyp
 cNKlj5ByckUxv0uD9JZ+ZA7n561El30fDuhIxUbaImz8SBmdFVOEoKgrnuiUvKX3HXQz
 OhDLjx4RRyIwoD9z46No5JT9qAQ23x+1j65nVtfHinZ9GK2jYhnFaSuHCLgxa2nmTsjU
 lh3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798328222; x=1798933022;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+Oyw6FbGdRNaiD73P/86jqvnYrvPNOrT+JNa5eAUr8E=;
 b=V+jxbPOro0OstRLxfLjWyYTFB0uRLuL3Ekg60nb6srSTcVhiyAzjbvvbcbFEA44Hly
 gwU4i7c/orghjgJCmmryOTCeLpr4wDyp68Ksaf8j108v7P9CYujw+UEAFRoujkEXweSF
 ibHiwVwP8YHXwLTJmcrfxfSrRYCpFaZ+YDu5lD4iyoWNlOhAqwwmFDN6eHm6JtP8wjvx
 7gUd2YH5nbSmcXPT4mtau6c0yUT2cmxKHfd2cax5S8rEPI4Yz4GcepeRhG7tUOh8s4Cb
 TvK3AF7aQoMOyb75KV7m3kNXCUw6zMI9ZMwS+xfQWARwk8ynYlNoYtxGUp6po59im9AQ
 CCpQ==
X-Gm-Message-State: AB4q+uEnaiAgLEYujnixnpNNPmDMYxhfAmBEduN0guyuXELDlx7wjORV
 rA90upICCVcbxCDaa6/YOu/U6dsssdIojDLAYayAu50/ctaxz5qHoTz0NnHnG2cT
X-Gm-Gg: AZFdTZeB3j4iTHP5B3EG5Tx2I/NxhVowYqvRFflxRw6jXHg9lGYUFOX94psI7+BerhX
 Oe/MyTno+gUlsHD3zkw5Ox+3xZyxymmceIHLpfBbW+BrczPB2jiC1naC80il3ISkVfvjbJex33r
 BMfqs/PYSY6F/ue1rfFE+IxbemXcmEy1qwqllBfZIz5EAKPmQHOLA+H+tqeji8zskNnW2Qt3jxB
 V/88PnpiJ+02ErxGZMsaKB4BBE0E8K31ve9A6i50BJDph7XC6Vj0EBImzjbLexmjBUcEb4aBtR1
 ZMDAIpkgH1wJpTiw6VyCTkGgS8b+Tgstw2g0OKF5ksbZdjvSWBD5D/25csLMdVUsxpn/QwLsJTO
 yBGZ9gALLAZL4cw4ijTN+4AYouovTJNoRHSYjRuiEXnKqohkAhRpu28Jpbm2JTwGq1xY8KVEQbp
 T5ZYIFvQ5pxrA4sWTi54LTGkWs5wpCgm3prutU5zTLiIGs8aWZLWF2oIAbLvlnmUIkfmzmpMVxB
 76t+JfleZw9qsWq2/MXLVVhgBbbdZEYNng7jpQ/Ll/qXQxa0xEZmDOA8pi+jwJeHT+WcokY/qN0
 oKE9ac9lBKfm6OnbHStYh1Zl6iTK4ZoPnAQRd9On7f6C0pHX38TDPkXn60u7w1pWDtRivSHzOHh
 GGiglBlRg/r3E
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id
 5a478bee46e88-38b182d1fc9mr21990026eec.6.1798328221549; 
 Sat, 26 Dec 2026 15:37:01 -0800 (PST)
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
Subject: [PATCH 1/6] target/mips: Fix Loongson MMI unsigned saturation of
 negative values
Date: Sat, 26 Dec 2026 15:35:52 -0800
Message-ID: <20261226233558.17282-2-baptiste.coudurier@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261226233558.17282-1-baptiste.coudurier@gmail.com>
References: <20261226233558.17282-1-baptiste.coudurier@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=baptiste.coudurier@gmail.com; helo=mail-dy1-x1332.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Negative values were not clamped to 0, so PACKUSHB, PSUBUSB and
PSUBUSH returned the wrapped low bits.

Fixes: bd277fa1966b ("target-mips: Implement Loongson Multimedia Instructions")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5083
AI-used-for: code
Signed-off-by: Baptiste Coudurier <baptiste.coudurier@gmail.com>
---
 target/mips/tcg/lmmi_helper.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/mips/tcg/lmmi_helper.c b/target/mips/tcg/lmmi_helper.c
index acda1b69be..2cd449af5a 100644
--- a/target/mips/tcg/lmmi_helper.c
+++ b/target/mips/tcg/lmmi_helper.c
@@ -44,10 +44,10 @@ typedef union {
 #endif
 
 #define SATSB(x)  (x < -0x80 ? -0x80 : x > 0x7f ? 0x7f : x)
-#define SATUB(x)  (x > 0xff ? 0xff : x)
+#define SATUB(x)  (x < 0 ? 0 : x > 0xff ? 0xff : x)
 
 #define SATSH(x)  (x < -0x8000 ? -0x8000 : x > 0x7fff ? 0x7fff : x)
-#define SATUH(x)  (x > 0xffff ? 0xffff : x)
+#define SATUH(x)  (x < 0 ? 0 : x > 0xffff ? 0xffff : x)
 
 #define SATSW(x) \
     (x < -0x80000000ll ? -0x80000000ll : x > 0x7fffffff ? 0x7fffffff : x)
-- 
2.54.0 (Apple Git-157)


