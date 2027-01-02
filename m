Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30FA5606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=U3Ch7tFc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvZy-0001Py-P8; Sat, 02 Jan 2027 04:39:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZi-0000Yp-Lt
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:59 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZg-0006vZ-IO
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:58 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-38aa42d64daso15701217eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882735; x=1799487535;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n6Vra9FDISBXVO3GeMoN1D6aCZLwFSXRw4zX2ACjz7A=;
 b=U3Ch7tFcyQ58tcjyTLgKf2g95AYdPehm8QgEkUdNQbqk+MbVCMrMqp4ntLVR9pKHDa
 DbV+OkInUQ4IWJp+OmYeYC92ylZ2uEKlTFSTftfVkAkgmMR0MdE2KTGCYg6DMjt1HvVf
 t9aLVdGJbwdG0nxH9jW/G/aFsuiI0rbYsxdi4zzrINiJ7TXkkMluoKFfA6425ZqIMFb2
 vCAgXHTMz70Q8y1dZHIFGOmNtIzT53Dtrx48iZjmsDvhG+42JDK6fMcPqIOjUF2lv6f5
 MiLB2TAtu4Hue3whTOrnouVuoQrFsZ1zd79/jgFHwWvAOL58DX+BKk0Bae8E1Nb2B3IZ
 8QKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882735; x=1799487535;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=n6Vra9FDISBXVO3GeMoN1D6aCZLwFSXRw4zX2ACjz7A=;
 b=ZZZoNu9+Anl8x5zz6jfPKnz7f2r6WAJbl+ahj3++RRCS6xihri5P/8gnrObexKT0/i
 gWh1t9fRj+AhTbot1FrIFRn435TEe6UXgoRrxTHQQaf9suOtSVGM+XydoZL2OrkYZ0Dy
 84vesz2oRnY0mUQ9S1ooONDE2DB4PoMuuDF2w+EABY5J1nRv/Rd7mEd7D/vFBJRk28Aw
 DrkzIIyR89KFoc03f60rlBouZJuuFjQtDIzk8eoyGbBRUSZozVjvGj+KtrC3aYiY1Kqd
 3sDWjvl0V1KerqbEr4FX/uLoVYyTSH0lXOPckXEvBgHgLBaWHgst6ML0xrc8BGkF42Ba
 DZSA==
X-Gm-Message-State: AB4q+uH/5Vmd4AiiQeH++sAPk5w4cD9Ss7XEdLhr7xNNCpoZHoJEEm3O
 dCuW7G34H9tJznidtlMyaZqw82g3Rn6k5p/M5sq265uot8Kjh6IbKCP61nILS95DnmBtX5EnxwX
 ezVsEsNA=
X-Gm-Gg: AZFdTZd/WQGlw7J985J21uo2rHriACmkF1ibAU3jtDiRkg1mr72InZI842e3cs1HT/f
 DNC9gdKwwtNWg5KrRTj2/iSSvgkxZZZvN2afHIetFlMziFMji2QejDHPq/+Oy/wTDHedqMASMRc
 IWjqWa/e1OT5a2nRCs/45WqVPYbSK2YxAxx4rbRL4HrPYgi6zw6v+VRhmzq11GJd0d0q/wJjVXX
 4EsFwxGAD8yx/U6llQYsBzvpFgy6tnyIPlxtTz7TckCKCzmelMUynrYwiZUpsiguSXPOEmQkhId
 ZJLbRhaaPWx1vV0Lg36AztQzqyQVGRrof2c6WjsXiYcBkPwwy1dlWXv2vtR7f51TBQIhDdZCypJ
 JSRftsoOAxfHU1vzhnTVAsN8VCtirwNJLbC98Ju5rLJje5P0g7BiCW3tQ9CEg5iSFtEQ00hqAwV
 L48MOKg7+LrG0FDGGP1+sGknJyAblgWXlW9NVMy5qI/tDSkDgtgNPRPj+OZjTISFWpX6NHzVhnm
 tUzQmfeN8k7mSMTaO8lp3265xQQIgxgFoB57wItvtBF8/JmnfKa7nOuksw+exHG8fvzj3Y3Uu+Q
 YYSoT4LbgNn0xgNlaYz8R4bgdjk3ej0mII/6yP8kFKDhVFosLID8egk=
X-Received: by 2002:a05:693c:a8cb:20b0:38d:24ee:596f with SMTP id
 5a478bee46e88-38d24ee74bbmr26141702eec.29.1798882734447; 
 Sat, 02 Jan 2027 01:38:54 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:54 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 77/88] target/arm: Tidy gpcbw_write
Date: Sat,  2 Jan 2027 20:32:48 +1100
Message-ID: <20270102093259.2313570-78-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132a;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x132a.google.com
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

Use env_cpu instead of env_archcpu+CPU.  Perform the flush after
writing the new value, so that we can tail-call to the flush.
No functional change.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/helper.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/target/arm/helper.c b/target/arm/helper.c
index 44434e7d18..13426625a0 100644
--- a/target/arm/helper.c
+++ b/target/arm/helper.c
@@ -5221,10 +5221,9 @@ static void gpcbw_write(CPUARMState *env, const ARMCPRegInfo *ri,
 {
     uint64_t rw_mask = R_GPCBW_BWADDR_MASK | R_GPCBW_BWSTRIDE_MASK |
                        R_GPCBW_BWSIZE_MASK;
-    ARMCPU *cpu = env_archcpu(env);
 
-    tlb_flush(CPU(cpu));
-    env->cp15.gpcbw_el3 = (value & rw_mask);
+    env->cp15.gpcbw_el3 = value & rw_mask;
+    tlb_flush(env_cpu(env));
 }
 
 static const ARMCPRegInfo rme_reginfo[] = {
-- 
2.53.0


