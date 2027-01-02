Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF325606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iwbUMEIE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvV9-0003qd-Of; Sat, 02 Jan 2027 04:34:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvV7-0003hT-Vd
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:14 -0500
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvV6-00087M-AH
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:13 -0500
Received: by mail-dl1-x1231.google.com with SMTP id
 a92af1059eb24-1b7839816d1so14285984c88.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882451; x=1799487251;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kEQ+P36twNAwJxwCxjdcuk1c5x1b6y+ac+PZ3EGkZLc=;
 b=iwbUMEIEjHKlIduGGjNZWqLTPUI0W1WBP4wynySfhKKvLRvdcWYV/pfcsTLWyJ9Xaa
 CHGlnJJwOIC4f5xZDLzmEqyPnO+DsbHDN0bZfskNdaz2PpNP2JKyAGJvJ42f5646g2tH
 rUE6pboJsFW3icQ0b/9bU80tMVGEl4/a5ecsALjVyXkXjOnA/8bqECSHi2EyK7CHRJCP
 r8iKt4OUj0Y2yPNCG4jf5lijPN27rAeg/u4NJsDW3cvaCQE7q3qrTRbe9qAA+MCDAxCl
 oJ4n2vwS0Wurq1JSdo3BHhhJmYlQVBjzLaxNTtO7TAYPuSGZMf5IsXh8med8yAMaAI/G
 qu9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882451; x=1799487251;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kEQ+P36twNAwJxwCxjdcuk1c5x1b6y+ac+PZ3EGkZLc=;
 b=f+4XOZ51aUbmgVEH372GVznTciPAZeTJolDLhHFbToRK3o9EmVCL/4L2Wq8s+FNH7N
 /pG9JM5c3Zu8L3MxSHdxhgh9/52VBVmsGfwwasgVziyL7nW10JPDadmLxp+C88VBAK+l
 s47/OBP8ZnZDvqUtDIXJOCy00YlONJEb9fAtTZFg+0SMkB1UyNMb8geppUado0o13Eqg
 8T9iqVapiOqojsPqMd+lK2UugTWWLIS0y4FMTVAu3Ko93AAD4NgmBci8gAnqNwuRFFDt
 62qH7SCX8PfmddT1U2r5z/TwQaiOHr6dqaYoLHyWDT5YqK51xmEfFfHfvPAyjTWDVvtX
 7zng==
X-Gm-Message-State: AB4q+uGvDPPu70BCXXG9eKNOXjs846SEJeGuzuXIXJ7qmPrU5tJg5Whf
 5LT8eH6aAigeRwgKJn/kyuNBpLU6i27tqsho7Y24fQdA4ZABOVIQYurZhz6IR7HpZsdqACIP2Lr
 kg+Ki76c=
X-Gm-Gg: AZFdTZdK6S+CxWW6YELtm9bMckOiKq5FN2XR86g3RGZt2HTreEz2qAhBvRsvaXE/XPj
 R2eZwjRxPQJDilPXADbqcRpzRiVvWyDDT+606UPmueM5ujNP9z6oukejrRVPHPEsoiU4KeKWWNZ
 Ulhfj/AVbm7KLyvSoOQZUnbhG3pR9KMMQfE5rDozA59/l6/7y1RdAFKkRg4mLkawxzfspqT1/+0
 yv2tF/V9/zbxVvIEpMk2mvkem2UG24qzPofPhW20VqqM/16fJlVOVmTeYgl5qfx6NkG4By3hi8O
 oPIi/NNvfp72oplU3A1Tub7Ic6x3YnekrMV4oGqyfHP+mTiRGbRuqzm8eQTBICIj3WQTuVXyFEb
 8CZTKF5N+Sm2g+o+ZXLLfxWIOgeHdul31jzrKH3So112stwkEKBul8sKQYPD/wOoG5SeVX/wZvi
 OK0GEc/R2V/ESvBDqVzj41PgTOPM4a+F3kilL3abYT8qtI16gG7GJTyq7H4qLukDSfj1UuX7uvs
 4LU1y0wEZ/Wtg66djblBBYn6bRc1zrus4L5txOlsIKfYduxuFpyWnymYxbQJL5rMo/zz5HkbmFh
 OjYA1Z/GhfHkfSmzGhIPK4rKScCa69dIwLXF9DUmtfksHy8T5/na+tc=
X-Received: by 2002:a05:7023:e5d:10b0:1c4:b62b:d6d2 with SMTP id
 a92af1059eb24-1c9b81886acmr35485679c88.15.1798882450622; 
 Sat, 02 Jan 2027 01:34:10 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.34.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:34:10 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 30/88] accel/tcg: Drop return value from mmu_lookup1
Date: Sat,  2 Jan 2027 20:32:01 +1100
Message-ID: <20270102093259.2313570-31-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1231;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1231.google.com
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

Now that the reported CPUTLBEntryFull is from the
interval tree, it is stable and does not need to
be refreshed across resizes.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 5e5b4ec876..9b37ff2ad6 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1552,10 +1552,9 @@ typedef struct MMULookupLocals {
  *
  * Resolve the translation for the one page at @data.addr, filling in
  * the rest of @data with the results.  If the translation fails,
- * tlb_fill_align will longjmp out.  Return true if the softmmu tlb for
- * @mmu_idx may have resized.
+ * tlb_fill_align will longjmp out.
  */
-static bool mmu_lookup1(CPUState *cpu, MMULookupPageData *data, MemOp memop,
+static void mmu_lookup1(CPUState *cpu, MMULookupPageData *data, MemOp memop,
                         int mmu_idx, MMUAccessType access_type, uintptr_t ra)
 {
     TLBLookupInput i = {
@@ -1568,7 +1567,6 @@ static bool mmu_lookup1(CPUState *cpu, MMULookupPageData *data, MemOp memop,
     };
 
     tlb_lookup_nofail(cpu, &data->o, &i);
-    return data->o.did_tlb_fill;
 }
 
 /**
-- 
2.53.0


