Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4282C606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=truqkM6b
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvVC-0004Au-Oi; Sat, 02 Jan 2027 04:34:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvVA-0003zF-OP
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:16 -0500
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvV8-0008QC-Sb
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:16 -0500
Received: by mail-dl1-x1232.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so11125654c88.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882453; x=1799487253;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/5FySdOxGl5V6nMJcvmfUupvuzgTvGDvWck5ROdS/ww=;
 b=truqkM6bCSvTgaYocJYbHbZqj8px+6eG6qLhDK2g6GuQPPYa7rfuAfO0r4DNZ44VjI
 DnlmSknFioSmQIwzddFCyjSTcIY57ndLDomzKgtNc1x3tRc4b8B0rD7d2f3u4GCTeZzh
 DVoX0XWiEIS/1DRXFPEx+0VQUQHUspRJk1pG6gbMVi0Zq+jeku4SlEyVAI0bDmq4Qr+x
 0fcj4ld6diKr6FrSFKZ+7gt/8eSSkJFnIvsUMksNHFWTse7r8JpF1jw0pEInPVv1QaT8
 dLGQ5/0Ha06gh5GAAlI0ZE8yMPJQI4lzFPXEeFJGPhvkKgUVQluZl4VozBS/V3rjH/TK
 GgIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882453; x=1799487253;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/5FySdOxGl5V6nMJcvmfUupvuzgTvGDvWck5ROdS/ww=;
 b=0h48WiLqsZe2zsoCRSJk1FE+ley3Cc9LhkU4nG0u2LAL4LLr4dQ86WeftVtzqAsN/8
 Rjmp0TYYhG3OqY4kW2dHYcxwLvRoPmRQxkXp31PYJGo+w7yxoA8IN0QYapKnyFkboDlt
 J4LjPNAkJN4E6D3nDrbcIfaAN4wAVoZmF/Cfs8BkiksSc56mHMXqlvqZrYICHERM4GE0
 OQHkbCzZHpk+AFULgmOVGjfb+r83BFuI3OXlZ/KKz+gLQUvGcSaBqA4BnqdSMnbPcpiv
 KXwMNVgGQt03WjfAZSuAS0eZjNrZR1GUARBA/des6N+gmRNJNocWCTKGxZcF3Ce0+jNR
 90mA==
X-Gm-Message-State: AB4q+uEX14yCcHNK6hJsCwZ9+nbq/UJ11tHsO0Ym3SgogkG7tqaM1nAb
 cjT4kZqFRAZtu4MRKUwI8qQEJoFBGcX/sLbFFNAqeWM4AZhF9TGua/gGXG3POXtjNMWsE2zfPQE
 hPYODEhw=
X-Gm-Gg: AZFdTZexKvOCfxegfCPGXvFXvfCMXglT+wLqijtkZGo5V2GlyI2RogYupPYyVz4eDfH
 EJ8qF7LNsMP61FO9TW7mX7fcLPbstvVeS22HBfRUOvAKCWhuIemSR5MAVDcXoVoWCSAjM8HlpFA
 3BN7RlY47SvNbMqDwegN+8GPA5oVytj961U5qSqPQ7kooaUotEaMuClq0YyK7oBWsRRJEYCqi7M
 4tH+a5y335d9O/TBqxVaVZlIvpX2xfCAchLVHS9Fd3rHvTcYzBJtSWxexqsTxad7c0ts3i/ltT/
 J+jMECv/FuVkDlv3FRBQO9g9KIyxz8uuiQqC2oxm9HXkMwYk03HjcUGzTHfRWJuadwxIubyl4Jt
 J27QiBE2xfEotnsm6rG41J0InM3IyLDjKd7Sa1DXZK5JZNCdIsMFFkvd6Q1rNVBsDxw6EjyN3bq
 HZ7J6RUyYBSddP1qrZ8pYts0hoUY6Bk5BeMEQ6H4QMHO2tZVLg2qedFlkTzXuDB4tQSc+Xvcep+
 2WQW9MTXjeISHxPBxX7C3vpGRVs+qSAkgxzLjPTLu8HopwccrwECqWjXTyUbFhv1eLcQekTyvy9
 SZsDjX016e34U5UPeXcFc0VabAgLB4zTQ3LA7/NZQJOEIWP8z6BDc3I0+mQf3l2SzWGNG/eA4Gh
 Z
X-Received: by 2002:a05:701a:cc5d:20b0:1b7:8a24:edc5 with SMTP id
 a92af1059eb24-1c9b7db193fmr33912348c88.23.1798882452757; 
 Sat, 02 Jan 2027 01:34:12 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.34.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:34:12 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 31/88] accel/tcg: Use interval tree in tlb_lookup
Date: Sat,  2 Jan 2027 20:32:02 +1100
Message-ID: <20270102093259.2313570-32-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1232;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1232.google.com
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

Before tlb_fill_align, query the interval tree.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 9b37ff2ad6..ef27fd8d96 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1117,6 +1117,19 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
         }
     }
 
+    /*
+     * Next, lookup in the interval tree.
+     * If permissions check fails, or if it's a subpage translation,
+     * fall through to tlb_fill_align anyway to allow the target to
+     * raise required permission faults.
+     */
+    full = itree_lookup_addr(desc, addr);
+    if (full
+        && full->xlat_prot & (1 << access_type)
+        && full->lg_page_size >= TARGET_PAGE_BITS) {
+        goto found_itree;
+    }
+
     /* Finally, query the target hook. */
     if (!tlb_fill_align(cpu, addr, access_type, i->mmu_idx,
                         memop, i->size, probe, i->ra)) {
@@ -1131,6 +1144,7 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
 
     entry = tlbfast_entry(fast, addr);
 
+ found_itree:
     /* Construct the fast tlb entry from the full entry. */
     {
         int read_flags, write_flags, wp_flags;
-- 
2.53.0


