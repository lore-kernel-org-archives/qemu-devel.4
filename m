Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE9E606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sPWrgCOd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUf-0002em-JO; Sat, 02 Jan 2027 04:33:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUd-0002ca-Tq
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:43 -0500
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUc-00044e-6V
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:43 -0500
Received: by mail-dl1-x1235.google.com with SMTP id
 a92af1059eb24-1e1a25c75d3so2840652c88.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882421; x=1799487221;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bctl6WOdOtD4A0NT3swlDPs8Y4YUXXbwkqU0Q0amHvM=;
 b=sPWrgCOdcVrw3nmX/foFygbM8eTKo6FQaJbbnaMmMy91tbkWSFNjTwLI0rmFsNK3RF
 VGKm+MogSWJ9Snt7wnSiwW2OosA07ArLBo+7CsL+943btLYS1i4zZ7aoZ3G/a4nYbKbJ
 YtYO1q25EFZqLpx2M30iJZydRxPTq8DKCQchj5QGLMcvAZvnZ5t51RXVi33GiX2FSLKk
 OFE8FOPStvs60WIqrBf1dMwcrC1MR4eC+UPLJUKDDji0xZi+LKXY6i0iIQfABZyNzeH5
 LH/zXbKL6McpZhqIMJyyZ5+Sf13quAwqLELe+s0drLmi9jjntRz7Y7ggDVtI1GAAeNOB
 8wDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882421; x=1799487221;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bctl6WOdOtD4A0NT3swlDPs8Y4YUXXbwkqU0Q0amHvM=;
 b=znCC8upTW2xVWoIp0DXcmH+6cWmNwSHNP3GjQhCL3KwuHBwcAN0uZPasW0ZOMyZwn5
 Cmvy+Xn9wjBoY0wwMpIsSS1D2Gl6MdJnAY4uOb5o4Dkz3fqlVivWHEjvEPgCoX2JDkZ0
 h4AZxwyXLf9kbTcmPdfPXVlQIds+cu0q0PEKtbmVfXHU8uoE9SMoBrXRzNb2ygNaV2Jr
 waYrEkXbVojlmpEIrmUwaaxT7xHVonG1MZUk8KkckITEDkXteSVVQJo4yBbGjI7hOvCO
 FXdcXwP7xLC+khQgPFi/lIIuq29QSHlFytO5KAZVxYUtm3TnzvcZA80IDp/lvID+i3cr
 1zvw==
X-Gm-Message-State: AB4q+uGRnkC8d7hG9+m9vdsq3O8dgEtAN7GmATliNVw1oNySdUbbsXy2
 zipM/jAPURQ2h+StKdvCW5VY6rUSJGnUA71POWyohJpzkSPheiZxxMq4O0JlEW0zHryityhYhNe
 tLy5nMxc=
X-Gm-Gg: AZFdTZdObNoSdZb8a3MUAzKL5JaRog3Nu7aoGOzJD7LHb2kDT8fCfxtVjGgJUg9291r
 fOdP0Nr+BZnKMUJzfBDFFSLu/kGu4DkNfGzYXuNZuGIXVcXDycbolKN0V37qfdhOi89nZQ9kO91
 hFd2216HoAKzdwDEytNCvIIgYHlZ3Q/16OxwThu3RAQcPqJp67o7AqeJkz/PqR1twBZGj55ceRY
 u8EcZbGLJRLCt4gkCMhIXki4GDGu8iaGI0trOGdFfJnhlkIVxJ7RRhtTE8AesoMLwRogo6cPdOg
 YeihPRT+VSZGiieuoikC+W/lx4Pddj9diX6KweeHe19t2SMl8sU3DmC+kPogTbh+PBPK0W2jlgP
 QNP3yt028W61s2e+rRmqVwx0L9GSw+bGEBeSvYz4tBT2dxzHXqAH/J5PxfPkRtm3LxcM4J8roWn
 FQ/77zmWJWkaxg/iJWS5CitfJmc3N2PIN1bBF54IORxBap2AALn2epYs0NeY7hiNLPvKCb+78oP
 KoHf3Ij/rylVkIT2F/25jExu0Yu2elfEkWHLZvV7jMjWPdmWOZ8fC1+Fq2zp3NFqxq/nZTeGKpp
 ADKt+r3/WwaUVdB2kEOm3EoqQeIQZ7Kvj2W86hPRIDiWM05vnBSvEJLXQSx+P/2Nzkwb6f8a6BN
 1XQ==
X-Received: by 2002:a05:7022:b059:10b0:1b6:2e5c:5464 with SMTP id
 a92af1059eb24-1c9b731bbcfmr34483315c88.18.1798882420371; 
 Sat, 02 Jan 2027 01:33:40 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:40 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 16/88] accel/tcg: Add mr and xlat to TLBLookupOutput
Date: Sat,  2 Jan 2027 20:31:47 +1100
Message-ID: <20270102093259.2313570-17-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1235;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1235.google.com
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

Prepare for these to not be available from CPUTLBEntryFull.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 2f8c650a69..6f0e00b80b 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1258,6 +1258,8 @@ typedef struct TLBLookupInput {
 typedef struct TLBLookupOutput {
     CPUTLBEntryFull *full;
     void *haddr;
+    MemoryRegion *mr;
+    hwaddr xlat_offset;
     int flags;
     bool did_tlb_fill;
 } TLBLookupOutput;
@@ -1338,6 +1340,8 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
         *o = (TLBLookupOutput){
             .full = full,
             .haddr = (void *)((uintptr_t)addr + entry->addend),
+            .mr = full->section->mr,
+            .xlat_offset = full->xlat_offset,
             .flags = flags,
             .did_tlb_fill = did_tlb_fill,
         };
@@ -1361,8 +1365,8 @@ static MemoryRegion *io_prepare(hwaddr *out_offset, CPUState *cpu,
         cpu_io_recompile(cpu, retaddr);
     }
 
-    *out_offset = o->full->xlat_offset + addr;
-    return o->full->section->mr;
+    *out_offset = o->xlat_offset + addr;
+    return o->mr;
 }
 
 static void io_failed(CPUState *cpu, CPUTLBEntryFull *full, vaddr addr,
-- 
2.53.0


