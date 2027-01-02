Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B099606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RXyWSjBS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUx-00038N-TE; Sat, 02 Jan 2027 04:34:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUv-0002ys-5D
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:01 -0500
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUt-0006Pk-CE
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:00 -0500
Received: by mail-dl1-x1234.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so11125538c88.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882438; x=1799487238;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GbmSfMBU2yPKagdI2/qIcIpAny0VwonFhf7b2iMlVwU=;
 b=RXyWSjBSp5GQtVeNcFjsjZiPv6GreLGjGTCAukfqzetrTwNnzrrWS4Hb0DpITyeKd5
 JPGUGa9a26+9K3KvjMkDOAIhcz5QDQM9fU63Vf90GRLfrshVsgu/90VGhAeSDoR3veQT
 NA0TvTkS6vBTowEBNJtS2JNsmZmH6Qv/isDl9BFHZUF7eYQVHV806X3CoP8Irt4B5VGD
 Qogd9NhQP/fgAkHpE+poV12Pi+yOmssr2qVcxUhe2MQT53hhexOnzUD5E5Waw0qMGPUW
 2OoTUUkLIOX86qlkudJIMLIZ/by9dNESNl0U8pG1ajBB2/RzWYRyzUXlWJetrQxDL/5L
 T2XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882438; x=1799487238;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GbmSfMBU2yPKagdI2/qIcIpAny0VwonFhf7b2iMlVwU=;
 b=nSbUjtDpfiuCxAKCYFKBmO5ug9qxbZgoXgTsOBrT4GKUNIsXaZYBSa5FamEnNcOYtq
 Ydq13zdjkFjoEwgNUIveTHB0+zx0EBcGuRDsrWP9fs0HlSIFYJ7wOj1GaoTUmK6GklHi
 HbTcH5fqm3i+q1J+mV/AtKwj8dOfvjnsr9hKrtG3QPGU5KlTKfrD1yeGeYyEKBWMH9R2
 drT9qUxaCZCA6h+Z9XaeDCf89HxZxXn1k3qaH08LcrSlQX88bzaepnmEeM9uZcSw4waa
 weTghTbHjQBupfFoRh7xGhL3io6ZrDeVp6viONrLSsc9dlx0FTGqOCz+8xbWeg0FunG8
 qbZg==
X-Gm-Message-State: AB4q+uHUzQ0/ghy2IEju4jk9i2vEm1l8tCQyixQUck8VArwmNEkWdsi4
 lrjVjFN9votnwjoAq/OEYQW9zQNwj0beOVxJZtuhUFceYxbGeviGl7mWkjeiS26xK6OK1nZ5x9x
 gg6XmTKM=
X-Gm-Gg: AZFdTZf643gk83qSEQW/2oyjHMgd/3p4pu73Sazc/yHLdR6bcf+0S5we+siS8CKlHg1
 Qn+jvt2dPFwxW12aJijy4fl+fMRUycABfDx19AhwagRfyOt4V9bODF+QK35lkDHMGWp+BVTLTyO
 t+Qh35IzFFqgpdni0808taTxoSms5osG3wO220luErDFplhm1ZOfzp+ncLWbvQ5TvnnOm/yJZNW
 wTqdY1bdekCjkCtN6ojjzFNJi6Vxhi0+B5kzJgkhglm2cUi1NjHFhq4X414jCMcgJ938QVtH6na
 YIMRnu5NtQ2vjClAqTqSbZWo27FOy9XMUtkaAGaxzjveCeDwrv7TDiwlt6WfIGSLqukXFxW5zGz
 c8Jm6wWO93oK0xlYPNCXnkWaOkya7WeMQkRHtaLxmoPc01+ysEbfrUbZ/p0ICInSErajSzg3Ppp
 g4RKflOgfOHjTfBgk5/aZYizCDr3Ij8r1roRXoXY3Pqn1aRLDp23jzmE4ftXDkHDEMmfa3b3lb+
 zsJIeAZ987ePRdayQXRYSoKl858MmB6CrSzCfSlMyO19kdPwbm9j0P/MqykgCSTNz994s5d2K8W
 Q3+ebnIsoEThxAvQ3imJ9NwEFsI/U89eFVyt5uNU5qXc5Vgm8LasawY=
X-Received: by 2002:a05:7023:c9d9:10b0:1b2:490b:6fdd with SMTP id
 a92af1059eb24-1c9b7db161emr32668584c88.24.1798882437510; 
 Sat, 02 Jan 2027 01:33:57 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:57 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 24/88] accel/tcg: Use identity mask flushing with
 target_long_bits
Date: Sat,  2 Jan 2027 20:31:55 +1100
Message-ID: <20270102093259.2313570-25-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1234;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1234.google.com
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

When bits is the maximum, we don't actually need a mask.
Test for this in the outermost tlb_flush_range* functions.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index ddf49aed70..e982f9e0f8 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -599,7 +599,7 @@ void tlb_flush_range_by_mmuidx(CPUState *cpu, vaddr addr,
         return;
     }
 
-    d.mask = MAKE_64BIT_MASK(0, bits);
+    d.mask = bits >= target_long_bits() ? -1 : MAKE_64BIT_MASK(0, bits);
     d.start = addr & d.mask & TARGET_PAGE_MASK;
     d.last = (addr + len - 1) & d.mask & TARGET_PAGE_MASK;
     d.idxmap = idxmap;
@@ -638,10 +638,9 @@ void tlb_flush_range_by_mmuidx_all_cpus_synced(CPUState *src_cpu,
         return;
     }
 
-    d.mask = MAKE_64BIT_MASK(0, bits);
+    d.mask = bits >= target_long_bits() ? -1 : MAKE_64BIT_MASK(0, bits);
     d.start = addr & d.mask & TARGET_PAGE_MASK;
     d.last = (addr + len - 1) & d.mask & TARGET_PAGE_MASK;
-    d.mask = MAKE_64BIT_MASK(0, bits);
     d.idxmap = idxmap;
 
     /* Allocate a separate data block for each destination cpu.  */
-- 
2.53.0


