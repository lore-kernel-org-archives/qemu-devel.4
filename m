Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9FA606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sJX8IwgN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvYf-0006tT-2M; Sat, 02 Jan 2027 04:37:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYV-0006VV-VC
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:47 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYU-0004ik-3K
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:43 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38a456f1491so1120876eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882659; x=1799487459;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i+x4OBgLcgm4AeGzjnD0ljW5N7+XXK59Bjj9bImkT8k=;
 b=sJX8IwgN8/KniHU7eyiqf4TFZVFOL3/QLjFhh0FrkK9rXBP8t6oEhmw/bDA3J2G7P6
 WMCPmJjNzANDiCyEubcsGPM8CzYxC00bSfla8BI0tCn7/SaQX1EQqsdUBltG+XYbeXNu
 6vNr9i7kHLiJ5PeVWDdaoOF18COkG+6AZSkZ6X1EA8IaL2FbAZ+ZJ9JmoLgihib0mlF5
 oWyK/It+Fhimzdsb584UINzdlw7zg0leyz8WxsBs7tMHpnMjpB20lAZARGlXxthc6qGn
 qJXhq8lf2SK/J0WSr+YWs7yFcZprkLMC4EMAnRtabW0Tsrn7RulKFuRE1VjH4fk+deYB
 LnBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882659; x=1799487459;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=i+x4OBgLcgm4AeGzjnD0ljW5N7+XXK59Bjj9bImkT8k=;
 b=wdpTm+kXLe7bAjo6BvB31qisGG2zsWbFo1oHMyh5DgU00+kpoW74YiKtS+b98NqP+Z
 gLy7Goew1vecWVeqRhhJUWpOZxTpl1xkQySF29IegIM391MSZjjnG/kC9xQPGtLYfO6m
 QukoY0w1xkVhBnbKVf/aXCZcY+ztiVrV+s6NWvgek8YbQP3jB/exWusm0UcYvgAutBSJ
 2TKBLU/teJ9Vkt+irf7LGLRft+fQsxRvKo9H5v3qa+t9SVuLgOwqS79jcBkw5ZDJrdCX
 OniWOLyH8Q91sM3+f3NsYYhY1Pj0vD9hmKNfSnSu6785kFsHW9h7mBBaJu14ud4QP/JX
 TPOA==
X-Gm-Message-State: AB4q+uFZYb1mQlg1R+JR9TTJpssFCF5pjVilgvQG4RW5JDjH5Ot/Wqnp
 iMYr5ZhN0Bn4+4IC6LkLgO6XaIB30FGjw5skKUYRi+jCdh7dSy/Xfp4oqvJu6Lvh/h1RFDoWKBH
 gdry4RmQ=
X-Gm-Gg: AZFdTZcQqipJu3nH2wYMf5WP3sTFoNQAMqRn05ZzNM1t3zQxl69BFUuDhhqNDlgrnvG
 cL/Vu6iM+A2QqYgQoSbQbOgGgc6PYfVYlYmOeZNQORoJZgM25DVORfpTCW3NUWvYyPCG1kLpHAT
 iuYfJfFAODECQCC2Dpuljn/5HbHHiZJ3sd19IfqEwlPQ5skjXC1nSzTsaH+q5i0c15ocUVjsKQq
 HTPAZLaS6sgm5n2yBtuV3m+WgAtbGZac4xW7WzGJPE0lIjNEm0WdSVpHCtcMDAtA5QyGbZjFE/2
 XHsxWEKR6aa9hQaVE1HB7sMQ8E+b+3CsUg/+M86iCPdQkNIVvsZVbmrA3taPprB5MwwMH9Z9J1r
 GRaNSdWr0Xk7FpPUFasOlwDK92r9Z0DYlhn2vQIHkTzmzJLqrVBA8Sp79rCFHY3SwJKqnxfp5Zy
 1CxE22QpcCkZgqQZl2JRcAcLnnbikO4F77dlNFNqGY3R53GKyguhpNL7aXiqzlQ8klGwjbcODi3
 zKR2oS79YDGSD4QwtPr2eP3L/MqduxGJbFQ8jmfUHdBNy9FivYaE18qpPBd6OOAO1Y/Z9hRjO1C
 1cCFshqKGGJynpp7s1hmjEvthY1rj2nB2Muk4XYF5O8IyeoZHWj6az8=
X-Received: by 2002:a05:7300:6da4:b0:38a:68b2:729 with SMTP id
 5a478bee46e88-38b277cf83bmr46924631eec.25.1798882658991; 
 Sat, 02 Jan 2027 01:37:38 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.37.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:37:38 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 42/88] accel/tcg: Add tracepoint for tlb_set_page_full
Date: Sat,  2 Jan 2027 20:32:13 +1100
Message-ID: <20270102093259.2313570-43-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1332.google.com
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
 accel/tcg/cputlb.c     | 2 ++
 accel/tcg/trace-events | 1 +
 2 files changed, 3 insertions(+)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 52add5e914..1504a6ce98 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -792,6 +792,8 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     addr_page = addr & TARGET_PAGE_MASK;
     paddr_page = full->phys_addr & TARGET_PAGE_MASK;
 
+    trace_tlb_set_page(addr_page, addr | ~TARGET_PAGE_MASK, full->lg_page_size, paddr_page, full->prot);
+
     prot = full->prot;
     asidx = cpu_asidx_from_attrs(cpu, full->attrs);
     section = address_space_translate_for_tcg(cpu,
diff --git a/accel/tcg/trace-events b/accel/tcg/trace-events
index 0816cafd33..9eafab5749 100644
--- a/accel/tcg/trace-events
+++ b/accel/tcg/trace-events
@@ -9,6 +9,7 @@ exec_tb_exit(void *last_tb, unsigned int flags) "tb:%p flags=0x%x"
 # cputlb.c
 memory_notdirty_write_access(uint64_t vaddr, uint64_t ram_addr, unsigned size) "0x%" PRIx64 " ram_addr 0x%" PRIx64 " size %u"
 memory_notdirty_set_dirty(uint64_t vaddr) "0x%" PRIx64
+tlb_set_page(uint64_t start, uint64_t last, int lps, uint64_t page, int prot) "[%016" PRIx64 ":%016" PRIx64 "]/%d -> %016" PRIx64 " prot %x"
 
 # translate-all.c
 translate_block(void *tb, uintptr_t pc, const void *tb_code) "tb:%p, pc:0x%"PRIxPTR", tb_code:%p"
-- 
2.53.0


