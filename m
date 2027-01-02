Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03486606A684
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IaIX5KCI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvcx-0008B3-Mu; Sat, 02 Jan 2027 04:42:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvcn-00081p-3l
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:42:09 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvcj-0007Le-Un
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:42:07 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-3282db206d3so458701eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882924; x=1799487724;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AibKarQGVXIpb/M7mBdT/987I2qqbiKXdYN6xpCF2AM=;
 b=IaIX5KCIv/P/L6ExXQAaI3F3eVhm3OAcEDBhlzHVLzUa0d9232+N0OeVQ70JXa0T9J
 B+DLsS8j1kTDPCzM8p/LAkNdKm3xcApyWCC24NSB69I1u9pPbczg7KZyFkuJDw32NhAT
 97RNWW/Qvcm7FhkWIQi/x5gB8WtAtCoX3ICgfM1y2a0Dj71SSknGTXhVSy9FbugurTwN
 RXgHGSMlMzQZjNJNDId3n4oNiuLnQz9YUkEzDb1cZ0DskiTrKqn0Z45RsMrBCvXys9Va
 hJqpfBKoC9XiwR9oNBj9VDV5f/QinDXb+ILgwP6tUH+/pbxVogXu/663lRNbQLI1tBxB
 5NyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882924; x=1799487724;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AibKarQGVXIpb/M7mBdT/987I2qqbiKXdYN6xpCF2AM=;
 b=BstWtEEn0k36vX/k/sD7BORV5IQkxqvyLyOIAWZgx1d1/7c34Lv8uyCFPpW7Wf0xfs
 DOFqVIcb9vNYdA9DssAn0MUIMwH360HAq2ofjYqeZQv4ADDar//RaSsheep8cDZVP9r/
 zwc/qrzctV5KNTnZuXcz8NIIgZVyyQvkLlSnU6tvm4sQyEuva/kZNKfjiCOVTBbClb9u
 NT10qYRNSP08cXUJJNaxqeXtvaD+6zbHpKZCWZd0mdw33nWhGLavRXEfdUnGpzGWKMig
 5mM0XD+w43kbRdUUNcaPS6PZEAG81quLDJaGOVZ88eqoWY6ZyoJ3w6RMHriDN1YFhhkf
 6iyg==
X-Gm-Message-State: AB4q+uHOVv+5vJN7CLxL4RWOYhrQHHe02xFkEcbNanrYlm64J8IBalSs
 FpWDCreP+G3MAQ8YK3CuQZaF2jR/j45BA9caowOoKfqDrBKisApOblfKWOwpOkxFUR+nq7sQA8H
 E+PqXtUc=
X-Gm-Gg: AZFdTZdp8QVFOSYQnDS965dragwdNquTPSW+hOn4GZCWAC5qU1I8B7n02gb/SCSvuTG
 0USQ1y5HSDSygo0RuNBikruqT02jSHVCn0PoNu1I2jhasbsFHgHWBQFhiSWQ/OBCgUFVP4ioFvm
 whPfAmdPqE28YYmmVS8vC4GMAj35pogiWcm0BwEZ71TIsOHo8Ce+0F4flkvNbACIVKrlPtIGHU2
 uvYrP0Kh3PvHHaPhljM6cTLz9awaD4eu4VVYzSNe9j5HFlseACAavjvSocCjMu+0cFfQWngraJx
 jns13/RZJNEroCpKSVF26fYsU58G9urBWyS7/2zjEYG9Of4fZiNLrjM2XmAGGjmiv5qeB7egGpn
 vgwqL38fH7NgsJcawTCauIouPzmkNLFAkl1Sn4wiMrLl6x8ycuxzfXXERZRKatqh424GjG4/SSr
 /60caj2PFON8dwcxjDtVQxTOtgij90rBgeLDt2cSpmGAaiLD8ZXzLZJPiItZ6WmY3VPHoqF2EMq
 8CTIhJ8XNnhfUdeKA41YxuBL/uTj/eEIMoU5odTGDU5qDgulIFyTf8a5HsFZnuRsb+cEFEQbFes
 yyh7Ja2DDLJqswNod2YZ+CD3eAKNRWameAiD6yQ5F6uKGUig72Z6cui9
X-Received: by 2002:a05:7300:dc05:b0:38a:b4f3:1e48 with SMTP id
 5a478bee46e88-38b181ea948mr48256335eec.2.1798882924210; 
 Sat, 02 Jan 2027 01:42:04 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d0f373596sm112030427eec.16.2027.01.02.01.42.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:42:03 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 80/88] target/arm: Provide full space from
 get_phys_addr_disabled
Date: Sat,  2 Jan 2027 20:32:51 +1100
Message-ID: <20270102093259.2313570-81-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1329.google.com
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
 target/arm/ptw.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index f3597396ff..4deb974b9e 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -3724,9 +3724,11 @@ static bool get_phys_addr_disabled(CPUARMState *env,
         break;
     }
 
-    result->f.phys_addr = address;
+    result->f.ftree.start = result->f.itree.start = 0;
+    result->f.ftree.last = result->f.itree.last = -1;
+    result->f.phys_addr = 0;
     result->f.prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
-    result->f.lg_page_size = TARGET_PAGE_BITS;
+    result->f.lg_page_size = 64;
     result->cacheattrs.shareability = shareability;
     result->cacheattrs.attrs = memattr;
     return true;
-- 
2.53.0


