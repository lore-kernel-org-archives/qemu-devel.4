Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1740E606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=e6Hsc6nD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvaA-0001yM-Rb; Sat, 02 Jan 2027 04:39:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZY-0000Kg-RO
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:52 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZX-0005iS-1V
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:48 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-387486ad5abso17668737eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882725; x=1799487525;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5Ve93Jayjd9EEkRqZ9wI1KsvlkxuXUgfUJH5QnvBttY=;
 b=e6Hsc6nDyZuoJJlTeKQRtQhYlCppyiVsj3DD4a5HRb2zI7dWx51sTDjGCxbx3o87y1
 fTrptPSf6DEIN+q0tiglDfLmisZx/GKlpQp9TSY38qtD/3qKOmqH01rx/jRHBbvg1wmb
 SuQ9C/KmsDkvCbiM+TRJ29XRddkq+PN+CZYYUGG79ySD/8qsmGBXOhw4mwCmTD+2U/C2
 gn16YqS05indLq0PNNl/6ntZ1zmf8yPgz5jR0OlKTFaHWYO4cu56yV9hm63VOmoYywFn
 bF91s83DcYyNqmqrury7st6fz03IU+Ug5ur/DKFAH6j1Jidh0NF7RHPPjBNNhUJqda8A
 HUAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882725; x=1799487525;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5Ve93Jayjd9EEkRqZ9wI1KsvlkxuXUgfUJH5QnvBttY=;
 b=i5jbUIsebJT3kOCPGyob/J041sdmrU9aUz/GPS1f9LBrwlpf5ugYlw+uBlx3zXSZpX
 ZOLNo9kNaEq/UQrK5YOUHEtW+o9NCZWF3sOh3hrCCuWvm8dJ9d/NGhd+ZJxuRB37aXSx
 /jEk/PerhwWcjQHTzRJ66+TNi7V1Z6cdCmOOGkL1EKJwRLtfQEiS106SoTv61s2B+R9O
 uQIsluEjKhaEsxXQF3i3JaHjocgkeN+rBpoF9Uxx20EVQGSqLRg+fgXKOZjEA//Bj7Tl
 yYuQorzjpNUq7izSH/thdDPRCwzkGmLrZujri8CGwYSm3lOCPOnGjrUQps3fRCvxcC91
 DWcw==
X-Gm-Message-State: AB4q+uEdvSTUUmfZey1e1M6iyd+KqtF1jm8N2NJsKXTYEwHMEVEOHfed
 bzxJk6ifr+rr880i3mPMNzDrAHK0ExJrMgKsc7o8VWkztfu2n641RxH3Hk6dLX69LTft3K4zg3n
 2cdvd/jI=
X-Gm-Gg: AZFdTZe4Jv215VtBvIaeJML1WC1I0WYAIwDI6lBnM00XLBAenANguXQMpEd7lhOK3gi
 onnWGef8WsfTxJiMsieuYg9FO08sbWjHGM/MuRkkf2AMu7BE6KvMFcndx3q0MV1GluqzAJvwN7h
 HuWrLs73p4gJ8xgSavd7hy85irsx3yrqgsXBDFBi88i8W6cudSowOwfKd6ZfBKnyIRlCRQYqD/N
 jGrT0qN8cKhORMLl71eP4MrkDf51GHllsLbOJc7CznmPhnvJdEs4jJQvkSxrsKUfEUaF0aobHh5
 6q/TDocyfUWKNISJeJ+DppppLGjeFS5nBT3Djzvr1gjN2MmiWGENJ1Mx0VvVDu2n4nAPRE2/+EY
 tS4cYTb3BX5yFuUq+Rhzf21YdGYbSK0INjjElLTdtiqXf86QSFxPoU/rrAoksg54z/F3JO0+nn/
 cGm5a5gKTJi1LIkEfQrUH6/RQhn6Q2MNBPG0C7G+bKyTu0cWpm3RwvL5bmb5YlYNc7B8iaRc7NZ
 wwOK5fgzlZ6xtkijRFOoRWOphiMDC2EuPASBwsV74YWdDf2okunzjPXvn3MnXfNCGhoXl6y63ce
 LCFV46ih5XdOgDHmESxEBu10G2YZ1d57imaXkDONm7rhRLFrcqoKW6w=
X-Received: by 2002:a05:7300:a2cd:b0:38d:a41d:bc5f with SMTP id
 5a478bee46e88-38da41dc226mr5086667eec.19.1798882725231; 
 Sat, 02 Jan 2027 01:38:45 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:44 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 73/88] accel/tcg: Grab the tlb_lock once in tlb_lookup
Date: Sat,  2 Jan 2027 20:32:44 +1100
Message-ID: <20270102093259.2313570-74-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1333.google.com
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

Rather than dropping the lock between interval tree
manipulation and fast tlb entry insertion, hold onto
it for the entire time.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 7d5d28736a..ca38a7e308 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -985,8 +985,6 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
         full->single_xlat_offset = xlat - start;
         full->single_host_offset = addend - start;
         full->xlat_prot = prot;
-
-        qemu_spin_unlock(&cpu->neg.tlb.c.lock);
     }
     did_tlb_fill = true;
     entry = tlbfast_entry(fast, addr);
@@ -1089,7 +1087,13 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
         wp_flags = cpu_watchpoint_address_matches(cpu, addr_page,
                                                   TARGET_PAGE_SIZE);
 
-        qemu_spin_lock(&cpu->neg.tlb.c.lock);
+        /*
+         * On the tlb_fill path, we acquired the lock before manipulating
+         * the interval trees and we still own it.
+         */
+        if (!did_tlb_fill) {
+            qemu_spin_lock(&cpu->neg.tlb.c.lock);
+        }
 
         entry->addend = host_offset;
         entry->full = full;
-- 
2.53.0


