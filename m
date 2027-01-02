Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCFA606A687
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hIdr++r8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjva4-0001bx-Hx; Sat, 02 Jan 2027 04:39:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZX-0000Ec-9j
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:52 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZV-0005Pv-8D
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:46 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38adbe81e8dso10909783eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882723; x=1799487523;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A316mDgNV+SHeCz3cLxK2Ft+uHVpkKPXO2mBGGmqCEk=;
 b=hIdr++r8iTFuaadNF3S+GRMCxYZERyFrMs8xqwr4YxZ6bhIZCeEn0ILLSOoM8BnXZO
 uHlvnBvGYRZ3F8/AMSe6B8KVgs8NnXKZoP0jISs5KXqMxFFjPew/Bc6xxQHDCCj+C6rk
 mJsvFFyuBxFiMcVnqsfRvqrxS11+Pb9/fWgSct9u3VWduiBUWX6QuZd/jtbmAXUXM+jZ
 SCFo6MqvGyyG7NJoXIsv3h/uoH7srml3R3LZWwoXcgS4cCFC8zEqbLpJiRzb152SQzc6
 9deVsqR+bO3uV+ZG5kbSEEzp57+PBZTxQ7nLJgK06T1HGhS2+q7d+jS1SgrkXAsEKd0N
 ZVUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882723; x=1799487523;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=A316mDgNV+SHeCz3cLxK2Ft+uHVpkKPXO2mBGGmqCEk=;
 b=wes/h9P8qMSEV4X4LsZNBE2G+ALb4J5U6AZsuu8x6H+2UaztYx+PdoaJ1U8A1c+etd
 H5A778E20P7MFgwXiGPbUfEjzDbxzxMapy5KxoLH/Pij2kZ42Roa5RXHaqwxw0NJk96D
 NyiizjYNtdCBo9F+QpWc8Z5lziQFrO0DvLCQ5UNzPogj2srdSzPWK6Xg19avzhssfOwO
 HQH7sGIGpXe6ufpFw+c/LcVmKIIaDog5Re9WEf+5u7hGKnvZBzk14DQh8614rRtt8LGW
 UAH+XoBrevSFJUM3WM3DmWAr8VIfeVuEfOhrRYVfdGsP56YeFqApbGDoUp77nbt6xUrU
 bPOA==
X-Gm-Message-State: AB4q+uGRl3biQ62IR2koLx9Khsv3Oqhk1vv2xnjPvfmzECHBn/Gj6Ejn
 9y6mh4Ngq0wfo6goZbLPetfnnXYEjRDAeEkhM26MBqD0doI2p3Wsu2Zx+xWNtYwCLz2Vesu7qCJ
 zXY6E9j8=
X-Gm-Gg: AZFdTZddnweQBHJTnrBj8BUVAVKK3VxkEa8TB63ZF7Ol3X+MYyPaHlfsArweq3fJgpN
 uKPHGdj8riR9HKEWxL2YpBrihy/bvn1CtVl2Vit3rzmR8PALZKrLMVf6PCrmRCOQ/7a6nPYtzGt
 oidOiZib5p4DU+bAEWt2/N+bilIvxwI+v0574JJGE+CrDpmtiXwN1CzEZViomqTQA0jIIkhrhA/
 2K5TvQbU2J2rsprclliJHQcfNyBdHEE2eMxKJDyKTPFpX02+DsqtCtES1eB0DKvMIJu0MQwtctY
 tgvltEY36+S3tvHQ++cIgMCak/h87nxIH85/jYfzjzSHmSj3CIMgaHA3rYvE0FBZ6XvmHdgn4Fj
 v21ox7Jeq4xgWxmwKZeg/pM99iZW1Apw0m0gVdTjSuzriKxIWhmGm3WE5/ySk/HtZidj282WEj/
 WCgZivCpDEorGXyUIhIr5ehoVbWngqf4hqB9FaUEo01u6qOb4qh1xM9gdj4GIVsHx2+4FHTr7Yq
 8Rp5wL1NpdD+eqVD0g7p6rWtCVpoj64VBvxIU3u8Xi1Ti7tvbOUpt3oTjGS8LhtGBxh5xZXqK46
 2Wp+iHQkxs2J9djTadQYDqwHZUoLbU5wM8cK4jxOV/GJatze9Mc3UNw=
X-Received: by 2002:a05:7300:2302:b0:38a:9ce4:6aa with SMTP id
 5a478bee46e88-38b278af0c0mr48710774eec.32.1798882723086; 
 Sat, 02 Jan 2027 01:38:43 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:42 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 72/88] accel/tcg: Ensure the tlb lookup result matches the
 address
Date: Sat,  2 Jan 2027 20:32:43 +1100
Message-ID: <20270102093259.2313570-73-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1336.google.com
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
 accel/tcg/cputlb.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 235f2c09a8..7d5d28736a 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -885,6 +885,9 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
             tcg_debug_assert(last <= fill.ftree.last);
         }
 
+        tcg_debug_assert(start <= addr);
+        tcg_debug_assert(addr <= last);
+
         trace_tlb_set_page(start, last, fill.lg_page_size,
                            fill.phys_addr, fill.prot);
 
-- 
2.53.0


