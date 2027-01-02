Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04BF6606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UUU/tRgk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvZw-0001Fn-Op; Sat, 02 Jan 2027 04:39:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZf-0000Nf-FW
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:56 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZd-0006aW-UZ
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:55 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-38ab8092b33so13925132eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882732; x=1799487532;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6qUBPyWSLH+N3ixIFZErOU6pZRjrjyzGCyg8btoh6po=;
 b=UUU/tRgk/l7a0+d80wMO4/9Rn3ji+RLP+9fRJoMEQAc+L5JykkZTsCyjy7lZVvlugB
 nKPtIcNTbNYBfdy5d91E2cdI9/g0IaGdBYOZ9cl5BQnyzcxwvRHTFAx16gixA0aM9pbx
 Fi0twXYKEVVfFufmbeXS9CW4xaJL5Zfw/O7xBH+FGKPejpsz52/NYmg44KzEotWPDxTL
 W4blct+4o8OonS/YRmQLyREN+jkotHvMAszRhH2XQty3pDE3IYSod7QonXqKqbmCf9sq
 8PIlllHTJX/TEWTBGYfNh5ezvQ0/Z+ZZ3e4zCjkNUrE155zbiiS6Y3OfStQtAM3mOlmR
 A09w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882732; x=1799487532;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6qUBPyWSLH+N3ixIFZErOU6pZRjrjyzGCyg8btoh6po=;
 b=aHJdUpjyyTqt4uf3V5/IK4JGWkRvo2RuCd9vmWHblZ1pjT3KkrZNi98uxVp1uTdBNx
 GncPQyrX/PA3bKLw21PVl46g2Z5tu+/KaGrEcDRcHPeMKTxR0GCeFJ3mxAnl/utbEZEY
 nPQYXBHWdrloojOwel8EpYOiHIKfqePCAHwoUJ13rgzdOlwLwTnyJ25pioOXPAL4Wuuc
 gfbheMJYw0Cop3E98PgG7xsFH0wU39GkJVaPtZTj8uhKJuJEO6eCQsNR1BgF8XRD+UiR
 kq09yLxEjhQmb3fZ0B50gj8+fuK73o9mZw6pj/PN5W8sex6JOtjm6szRaZxcRr/1N8ee
 Djsg==
X-Gm-Message-State: AB4q+uEtrK+jNWuUNby14MdUvPGoaehSSU16fs/7aivjSLZx7aaOo2NM
 QF7RnSTWQBFI7PRw7tlmeLwmRhg8od7ufDCSP+DUzgZkzixDxph7UaASY7qladHUNeeiq5MI7Wq
 7iZHm9QA=
X-Gm-Gg: AZFdTZdC5Xj2VfqCmPPpkMo+9A9ToR/zNrk1r6kku5JOtPt4f7ttZR1FF21XRna4P0r
 k3H9CksivBxnznDMg0nMle5MBgINWxEVax99tjOdmROVHit6z2yy9zImjdtCfqIjLArYhxtpix0
 yIQBfEdAzgEB/9dkSk3WY/H4q4HGzDeBnGjMsuyJfIXV/8+2QZXc2uABvxCmgh/vZ5AKDhCV2PM
 koaK7oQ0WEADz/uSWMX9ZounuFJhiWeV0qFs5SQpsWkVUyuIHzTNwNi8TyZ22jxQcUUEayvQ2cc
 TZvKoUAMyUhdJXnEXpsStYpZzubufi5iLkr2cSL38BeZYNDVBKV716Ym0Qr569kzXbQr5NRzLbw
 qZZkbbNAU5bFuGhAWXbAHhXkTkIGimqbB5zvGyi+1x7qnbCRMzNFmFlWo/7Nr0VjNaEgrYa/TB3
 qSoaoE89I/bXUlFrUcNw3JL5AfzfUEEDB1u/0JYvtN29a6plHRTOlW5aw5goq2wfVwQCbH+cmtx
 4gpV2XVFwok6gBJp76gCE1HaKez4jkEf0nxiY3AtBQRB1Ih1ua4BM2NhPpzQMovuSsdAJyZS2NI
 EUGxW6pkvBBdMMIIW06S+8OGcwRDujQkFayv17JVnN4VNpEc5jJF7kQ=
X-Received: by 2002:a05:7300:b58a:b0:38a:24a7:4340 with SMTP id
 5a478bee46e88-38b2794c2e7mr53359135eec.28.1798882732299; 
 Sat, 02 Jan 2027 01:38:52 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:52 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
	qemu-stable@nongnu.org
Subject: [PATCH v4 76/88] target/arm: Flush tlb in gpccr_write
Date: Sat,  2 Jan 2027 20:32:47 +1100
Message-ID: <20270102093259.2313570-77-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x132b.google.com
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

Changes to GPCCR_EL3 affect whether any given translation
may or may not be allowed, so we need to recheck everything.

Cc: qemu-stable@nongnu.org
Fixes: ef1febe758c ("target/arm: Add RME cpregs")
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/helper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/target/arm/helper.c b/target/arm/helper.c
index 5e1b867fed..44434e7d18 100644
--- a/target/arm/helper.c
+++ b/target/arm/helper.c
@@ -5207,6 +5207,7 @@ static void gpccr_write(CPUARMState *env, const ARMCPRegInfo *ri,
     }
 
     env->cp15.gpccr_el3 = (value & rw_mask) | (env->cp15.gpccr_el3 & ~rw_mask);
+    tlb_flush(env_cpu(env));
 }
 
 static void gpccr_reset(CPUARMState *env, const ARMCPRegInfo *ri)
-- 
2.53.0


