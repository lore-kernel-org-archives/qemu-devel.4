Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0657E606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=kN8hxlz1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xipLr-0001UY-AV; Wed, 30 Dec 2026 03:48:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xipLo-0001U9-QG
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 03:48:04 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xipLn-0000S7-1I
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 03:48:04 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4ef523ef9aeso6257361f8f.1
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 00:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798620481; x=1799225281; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p0P7cIFANFgnEeOSPfEyZzuPYp3ID3T7/46w1zoRl0k=;
 b=kN8hxlz1wC6nxyuZATKZQwkP8AOGkHAQ0d0P5OG+1N8XknsD+v2inuCJkdKkOzcKiy
 tPKeFMqHwHuKfusS5IvpZieDuisafGvVgiGf6lzpTciEjhJzWJaoH6vDLnvhihZzkxe6
 mg2OPzzyb1bioJSCKrTk4oU22nnw+rhjTqgLxwOPs+0p8fYEyC6yBy5m+JAyY0dfHF7m
 oddcJFQ5UfsnVXR/Djyy18r54b0Je3DT+2LGJR4l4ORFUKc3EoKJahW/lrSyCMcDclZK
 /N0Ec2lMWWxJFf0B8dq3+SixgSOnNyimmAZ8e8Htlr6ysK2nu9csurndMXnzqVNFo3NF
 cYFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798620481; x=1799225281;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=p0P7cIFANFgnEeOSPfEyZzuPYp3ID3T7/46w1zoRl0k=;
 b=LQ8g9EZqWTmhigWocNawR2T1KbamzgaxG7My1sYxtxw0sCBlDRR4AWqbsiyrS6Pisn
 q78q3a8OI/L/c8+0irNdju4TAZe/4MKcMglRwUOvZeMPJTib5MY4M8g88txBcQE9ri/W
 fmXxZfA6wjGJCmxNP74H7p5RLwFUhgBe+drlxOGTjd50wDnvpWHKZLKDYU2sHOtM5L/w
 mMZ/PHdce2hWFCszlWzGEGqeqhmFiYBxIosmjyUG59MyKuNXXZmaYL1qqhPr0F8+usYc
 uRVMQ3En+XXB6cBKBDbImu+p6AhYpAtBOhtrkMvZLwh7dfOUdIo8bMGg19eeKefuweW3
 w4og==
X-Gm-Message-State: AB4q+uEcXOWpFH6dF32LpCB4zlRDrbDETea+6OsbM0zBdJatYClUBXYr
 pQ77ozpGNdggMu+DksneTrgwbqbsw5QyjXKsT72xu6z0oxhEYhhCg5IZOEDdDPJSF8I3IXG2Z9A
 BlIEeyi4=
X-Gm-Gg: AZFdTZd8o/k8Yb+CtpJPsAXE2rloSAKrKqKUy9C+lgJy7c87DCKK0I1HfoFq9PLipqn
 laxsAUcdVVDJ6x3P0gHcnmq6oNTi2g8wVQWQxNyBnsKJZXy09KtpWDcj7Mh1NZuziyVLhSY68XC
 ByDA3jSfAUdVMiCj30efwr+3I2wC7MMKYmkdllwo+ZLelk1O3DllmoarziOvILPzlUmmn2OhGv5
 M5ZvlGzwrlr52beWVFo+0CYwbLDxNgTGKFpval5blYcNdU40LYxd6MXw8xUVJeGREW8IoWCw+c8
 sFNIxKNdJzuPL2uYJARm5Vx3tabhK3RP9mzZp8LLZtBHchrp/FYhyKLCxP3G5mdTePtU5tXestf
 ZPOzabJ8pg1GELxa6F6r3QfTn59whBYCNtT0efLkbUJxgChJnqa6mDP66JES9w8aw29KCNkRldr
 y9nepL8xG2EkmW/z0o5pgymFe1r96p8rLN1wBtXCjwuXKwKgPVsMCZHaAl4Kl9hnwXR/CZbqyfJ
 5fqm0b3dXeghPPTdibqtGRjE+P1bxhXvW5/L1rj2Y2+9l75BtRbkvohJ0yaTTkje5+D/A1GMapN
 52L+ElbJQUXgdx2gVC5JQQai3d30MZpsVWrUTmKGp1d3vUbLSqGbCqkdhQiNtA==
X-Received: by 2002:a05:6000:2301:b0:4f1:4e90:4d24 with SMTP id
 ffacd0b85a97d-4f14e904db0mr28052666f8f.37.1798620481354; 
 Wed, 30 Dec 2026 00:48:01 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f134464036sm49922711f8f.10.2026.12.30.00.47.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 00:48:00 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH v2 0/2] target/riscv: allow misaligned Zalasr accesses within
 a Zama16b granule
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Wed, 30 Dec 2026 13:47:58 +0500
Message-ID: <179862047803.893444.2732522687925845030@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wr1-x433.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

With Zama16b, a Zalasr load-acquire or store-release whose bytes all
lie within one 16-byte granule must not raise an address-misaligned
exception. QEMU always requires natural alignment for them. Patch 1
fixes that, and patch 2 adds a TCG system test for it.

The test passes with the fix and fails on current master when Zama16b
is on. With Zama16b off it passes both before and after the fix.

This conflicts with the Zalasr part of WX Chen's "Fix memory ordering
for Ztso and Zalasr" series. I am happy to rebase on top of it if that
goes in first.

v2:
- Add a TCG test, ported from the test case in the GitLab issue
  (Daniel).
- No change to patch 1.

BilalAli10x (2):
  target/riscv: allow misaligned Zalasr accesses within a Zama16b
    granule
  tests/tcg/riscv64: test misaligned Zalasr accesses with Zama16b

 .../riscv/tcg/insn_trans/trans_rvzalasr.c.inc |  57 +++-
 tests/tcg/riscv64/system/meson.build          |  14 +
 tests/tcg/riscv64/test-zalasr-zama16b.S       | 259 ++++++++++++++++++
 3 files changed, 322 insertions(+), 8 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-zalasr-zama16b.S

-- 
2.43.7


