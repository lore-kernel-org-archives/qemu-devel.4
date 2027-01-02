Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ABC9606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hzxSKGZM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvVG-0004Op-U1; Sat, 02 Jan 2027 04:34:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvVE-0004I1-LJ
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:20 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvVC-0000XI-VR
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:20 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-38aa42d64daso15697496eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882457; x=1799487257;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Kn8QCY4NPQrrRRBQE1/WLAs1x5cGY7OX3oS6ct1XNjM=;
 b=hzxSKGZMMPVhwVP6fgflWIKhndHjrTwYd6RBfWYVIlexLkQe4lenxXJufOLwinf6Nh
 C8hp/fsFy5sMTsUVx//BGTO7DImY/AANzUMKoulTrSMJ0b2Hu/tdYeYmDSRwOaM+6s4x
 TLbiXjI011ldS/9pOpxkPG2UxsH9aZcHQYFwBUhHAA5+4ktvpIdb4kklsv67zsFzhIIG
 +waA0Ml/BieH0a5+8nMV9mq8RhV+iMAn6wVcnGyf+RLkN2O1y/AFWt5uPuVFnABeDYBd
 iHukyOh07OOL20q8vipX70j6bitgSCWLmMhqOxf+haAjtjwKHJnqWAWOHvFwJ1AK6n2n
 2gBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882457; x=1799487257;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Kn8QCY4NPQrrRRBQE1/WLAs1x5cGY7OX3oS6ct1XNjM=;
 b=P0jSmsflsnbzjPnTBXPkOVSJQV/FikOXNHOBpCWkmGZ4NZ5+63nSy1Cdo0zzHxxkj2
 3wbAqzt/7oFBtUOP1YnYzIdLSSeLt2FSWAoJ9+XqfJf48wC2ta/5KUCe8Li7TWD+GBx7
 5+s3mR5Np+ZsqbmsHq+L3wG2KTiruIeCR5zEJs4cmBBLS1LhpjmSbY3mcRk4cpjMbHOw
 7UwE1Jy2H85LdOpA0mdy/cqsGvK3J5H6XKk304vq5NWxmcIyOsOc1+2A2i1pjiEBuEme
 6CgWUdTkn5ASnfaIuy8nkdzyqRMqf44M7XH4wgFAJ4+Gl7YgB/ptRML0oCvSDTB4RO+u
 +LQA==
X-Gm-Message-State: AB4q+uHRSLPiWS0xRnrQAgX1tC4xMuDi51tnakywnLGhh5HAxH/mGak7
 n5/pKR27LsNnhhZDFS+9wCxFHzoJ3LS8RyM1LjrLzJxAYY3u+BDVYxqymshMvDcqvLHiaepK18g
 WSf70XR0=
X-Gm-Gg: AZFdTZcvezvZsvnQABqFHwx+KdDLp3LE5HIa3GRIXlzlz+6XTa3u2E6Sc4LDMJSGGmD
 CrKwLn6yRZB3P4zX5yQUaGh/pprZ5YvYe23Q6DmINUsgar7Qc175w/5SJJP17uSOu18+L1AI9I5
 pdGSChBUlHWYVhnhEePHUKeXFY+V/qSUrAmEvkOumEYIpzSp0y0QWlwgaICQVQ4BjTGKCVtjmKO
 llwfg/VYYy6JfJ2MW6JHrF8HnztD8qiQ+aS634zfAwDqidKaE+u+9ueKxsOPcHBy1GMKH2ESzDb
 WcKVyEB3ZVjzgs1fl/alFeGEJqaWFgx4rGLqyquT6zujTXwljncnHEKVWEnMG8MEBGb3GLeWVSW
 YXeB8+sn8UWLG5InuFP9BLqSGt8J57sr43H0t6ZKgejUijNrm0r0UzpBeq0eYmzlH9MKGft+n59
 qJudCTKL8AjrSwQtxF0gPISESkXmB1jPICD3YG3G0eAxkUAvNazrSW6xMJ/XqCJtw+rT7+2zXYg
 pyAmKKNUEHOIRS6O4xg25fKVXOMWUWIZ9ihyb9dPlhUgdhiayYnTLlizLYSiRBiX23xDnWCUXpP
 ptilxznwBxa4E2dzwOSRx1un7grJGivwv7p3GHWBWtT4GN1Dn7jhJEk0
X-Received: by 2002:a05:7022:b18b:10b0:187:c940:21b9 with SMTP id
 a92af1059eb24-1c9b96c91c5mr32043125c88.30.1798882457061; 
 Sat, 02 Jan 2027 01:34:17 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.34.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:34:16 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 33/88] accel/tcg: Remove tlb_n_used_entries_inc
Date: Sat,  2 Jan 2027 20:32:04 +1100
Message-ID: <20270102093259.2313570-34-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x132c.google.com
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

Expand it in the single caller, using the existing CPUTLBDesc local pointer.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 5e8c3aa5b1..af2e88b54a 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -294,11 +294,6 @@ static void tlb_mmu_init(CPUTLBDesc *desc, CPUTLBDescFast *fast, int64_t now)
     memset(&desc->froot, 0, sizeof(desc->froot));
 }
 
-static inline void tlb_n_used_entries_inc(CPUState *cpu, uintptr_t mmu_idx)
-{
-    cpu->neg.tlb.d[mmu_idx].n_used_entries++;
-}
-
 void tlb_init(CPUState *cpu)
 {
     int64_t now = get_clock_realtime();
@@ -1106,7 +1101,7 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
         tlb_set_compare(entry, addr_page, write_flags,
                         MMU_DATA_STORE, prot & PAGE_WRITE);
 
-        tlb_n_used_entries_inc(cpu, i->mmu_idx);
+        desc->n_used_entries++;
         qemu_spin_unlock(&cpu->neg.tlb.c.lock);
     }
 
-- 
2.53.0


