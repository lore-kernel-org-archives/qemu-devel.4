Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654AB606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=USmG/ir2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxfS-0006cP-AP; Tue, 22 Dec 2026 06:04:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeS-0004R1-Va
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:03:29 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeP-0001o0-5V
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:03:28 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-38ab327ff1bso415366eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937404; x=1798542204; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rEBk4KsBjmGXpFVTZ5bKHVgUmOb1LqRa2LgayGQiFmo=;
 b=USmG/ir2INVTVEg/zBbyDiu6aNlesMaEtHqwVxl2X9AV/mk4aplKAZyhvloLJBSmza
 FjsYKtl9W1JjHiNjnv3/2lEdrzwIGarc7GRiuYVw41+weTeC3breJx4apR4bUMQ+EJoq
 b749VPHaBzM0FjlmcHHJt8/i2KujxVSQIDqImSz5Tok80s0LoZk8lxKgyKsgRDq8Noke
 N9+CiLT1umemXethvNvdES8cijxzvIRgiZE2NKuch/uiztNka99ubrEHn7U4Z1S/igz5
 L/fjNEeyZ7ItYHJY4p6JR3Ql8wca9giPwGOVKll335wHdkbpxaUAtdnR5kzPpXPXrXVt
 euUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937404; x=1798542204;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rEBk4KsBjmGXpFVTZ5bKHVgUmOb1LqRa2LgayGQiFmo=;
 b=WJ0tBYvyKU1w4i5Aax82TtkHQHLVAY1abAF1+4tvhWBCZw1YXjqGT8eL00ipBV3jqZ
 QDfSfrHC+vdxq050A0rZ1Z28RgdqmxbhMypwRWJq7cHrkDIHmYtywG/+PwG6jJcOeCfT
 7XRozbKk6hvqArlrr4V7v8SPfxiYKKMsjJYK/7yAiC47CnpMx92y4vmmSfX6HQgBnods
 vm92pBVFXo3kUD9+63pDJMCQD+TFdf8ixlCxCZfAa/I2/3jzxCPoGxqjpniFy4dXpIZ1
 DJz376Oc9mWvXr9PNRAT2ZdVBpqIOE5jkc4rLgIq37zYKSVq7lf3T9XQy3U75xjdnkYv
 tWeg==
X-Gm-Message-State: AB4q+uFXrF+v0hraDYcMTJTMXAsDnrXXgId65pDykZUfxS1SBnbg/aqB
 Fwf2l5r2chMi0GEq0bMt5GmcFJhe0b4yqtv5rYEe13jTi1rFRHwuKxflCj9XewVw5b9FNZauqp6
 r4KP/XNw=
X-Gm-Gg: AZFdTZd5lNC7Yxh3wufz0bqE+VyjyUh6aoHvLQNStg6G/Y7vnRcJU1RVg0jIB8Opak1
 heGHfGSmVCz7G83IDHnTEjmpzRRJ0+1UdLks62pAWR7vwfeUj+HU5vwDdHlhzW4XVZsL0bhtAxG
 wPsaGfMr/ayh9/E8C5XpR4JYfa1OlNVykEk9vKOf4aRsVb5JoNtgu2nZp79OcAeSQY1sTAZEzuD
 NmYr7OBDYO3ML7gkFwsgRaIdvmQemjbW2Myg7JRJ4fvi7ncB09VrxR7m0j3QAKwnPuPkd9XPNLP
 UhhSjWeu8UiQVJ+kc3oWPrTxkB141rde8fCE/Ce//hlu4aAI0yURowhnJb3kCOjUYsdO5uo3CCd
 i6PggXkGCl7FaYq1/+o5Oyp8mKJ6DwaTvwZnUxmzUTjTq/X/Fd7xGkh6+fXZLWz/xCyIfM9klrW
 C3wvkk9r1AnEMDQvFtJBcBq5xg/Xr6Jd4lZvZU9YEySpPqK6yp+tsnGFVYZZ7KOhje7/x0omJwN
 i2oQKFddlkZhfRee+1cNn4Xta+0XD1cEAIaehFkMU8JAFhB9STY9UKx6mf/O87nxv4VjmqCPICX
 XAbiYXg1uWATT/S4e2HGYLFVyLsQpU38cmNVdQBSV/L6snTKoTVch0Q=
X-Received: by 2002:a05:7300:d709:b0:38a:ca28:64b6 with SMTP id
 5a478bee46e88-38b279310f1mr2251185eec.9.1797937403472; 
 Tue, 22 Dec 2026 03:03:23 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:23 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>
Subject: [PATCH v4 25/52] exec/breakpoint: Add CPUWatchpoint.hitlast
Date: Tue, 22 Dec 2026 22:01:08 +1100
Message-ID: <20261222110135.3769238-26-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132d;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Allow the debug_check_watchpoint callback to see the
entire range that triggered the query.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/breakpoint.h | 1 +
 accel/tcg/watchpoint.c    | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/include/exec/breakpoint.h b/include/exec/breakpoint.h
index 60fda8dbb7..fe6dd02bdf 100644
--- a/include/exec/breakpoint.h
+++ b/include/exec/breakpoint.h
@@ -37,6 +37,7 @@ struct CPUBreakpoint {
 struct CPUWatchpoint {
     IntervalTreeNode itree;
     vaddr hitaddr;
+    vaddr hitlast;
     MemTxAttrs hitattrs;
     BreakpointFlags flags;
     unsigned id;
diff --git a/accel/tcg/watchpoint.c b/accel/tcg/watchpoint.c
index a7ce5fa9dd..edd1d5708b 100644
--- a/accel/tcg/watchpoint.c
+++ b/accel/tcg/watchpoint.c
@@ -89,6 +89,7 @@ void cpu_check_watchpoint(CPUState *cpu, vaddr addr, vaddr len,
                 wp->flags &= ~BP_WATCHPOINT_HIT;
                 wp->flags |= flags << BP_HIT_SHIFT;
                 wp->hitaddr = MAX(addr, wp->itree.start);
+                wp->hitlast = MIN(last, wp->itree.last);
                 wp->hitattrs = attrs;
 
                 found_wp = wp;
@@ -109,6 +110,7 @@ void cpu_check_watchpoint(CPUState *cpu, vaddr addr, vaddr len,
                 wp->flags &= ~BP_WATCHPOINT_HIT;
                 wp->flags |= flags << BP_HIT_SHIFT;
                 wp->hitaddr = MAX(addr, wp->itree.start);
+                wp->hitlast = MIN(last, wp->itree.last);
                 wp->hitattrs = attrs;
 
                 if (tcg_ops->debug_check_watchpoint
-- 
2.53.0


