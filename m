Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7A9606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ycfJfv44
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxeT-0004Ob-9i; Tue, 22 Dec 2026 06:03:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeI-0004E4-Qa
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:03:19 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeH-0001lo-39
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:03:18 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso1591370eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:03:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937396; x=1798542196; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ly//GgsZBF0Z909+aurgZJG6htWMxeLNbMajBHfYGxE=;
 b=ycfJfv44OWYxd1P8z2elJWi+6Z4kY1+qcbSnnqdvh9mUOrSLrtQo32bBv+e8UooBrw
 qrW1rAb3jdePmvNXyOUL7ruz00u3GboN/vopXPEbmcVVRVY2J55vRHPsvbC7ynx80hSe
 YGU0jIogJiArY8awzwR5qbBdv6TbGNhkH75f27jQ3KQQlO8EPeMj9GruF3y3Pqq803Ws
 H/+zK0xTkxNr2DHMHHWAGWaSjrDgKaabzn/MDMfRvOcOo3HslzlgHwfHy5ajlX+TNKes
 dAwN+U0KzS9RNEuzUuNRAjzcHb1sUv9aMYhof+U6XgMv7eyHy4WYzqSXvLk3kz2bB+df
 cXfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937396; x=1798542196;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ly//GgsZBF0Z909+aurgZJG6htWMxeLNbMajBHfYGxE=;
 b=UavGm0urZp9UoKztBQ7JKaR0kccFJ1osUKuyoYdIPGVRI3S+C0S4iI0KkQLnkgf6YK
 G0ZF9IaZRE38vUjBwgl45T8jir0TM88F0lXNjcjrbF6/Zb2T/MVVKVtvhx+uJniG21GL
 4l40ME0VRMrIuumy2oByTfEXrsMtd53rOwIRxQdSmQa0LQdpupbAQFRx8OZ1MRmZ6ng3
 aZjj0Z9LDWhq3ZwSbXJCTli/zmA3DZJTigGu0tn5L3luGnPx3nm0k6hGrKWUy1fDDmp6
 e6dhMm9Mmcw6cmQ09hw5M0Em+KcRn1Wyix9z22iDBKBK/Zz52quHeuObQbcq8Ylw9tJ+
 7ncg==
X-Gm-Message-State: AB4q+uEEFrwkSblRnfdMUGk+Cdp1EjU74kdEgCVbK2kfal3X9c0nzZSM
 lSohmgyUjueEeBQ1awW0LWrZGVZUbSjwdDzyy/PB3maZi8nmH/NJFDCNGKkDcebO9tS/H6B2pAy
 UWva7NfY=
X-Gm-Gg: AZFdTZfIiz8ituCMy8jwXmW4ApthZy5+QRfC3i97SzrV3aTWWnq3658KlZy2+eSlBKE
 Jp/xgNZ3wDbZ0qaHLxqTXIslg3ZMoz32BXtUZfisb3koOxfBS6ZqcCxu8nEXjuXcie+V2zwEuBZ
 SokOL7g0g6UiNV2eCvV5KTvhzr7pZMBZ/T0rFVIgBr/tCrLY5I3knLqvW6I3NGN1i6yGrDQM6Ny
 Y5uVB8NAq/iuJmvsBa0ov0+IxNVVTD7aNqPhI6bJdlmUY9uQDxVQyBzvaVBoIgPstqZCTOMtRLV
 EHPGkbkxy3k7Qq+JVuorzpiN+A4L9DI9l0c3fADikAtVwjz9E4ihhuUEaAtVvf6zAvG/tJdbtj/
 iCGjEwzt1AGirXoKCan6rX+U9KyZPri/cMWU2OkZ2UvztwuKfugAjfCu26YvsNFNXSaBwNkXzHX
 cMtkng4swcF2tK1iN5u4R1h9gHe+Q5W2VjSCVBA44ywyWsYu9Jna5TrnaQ/LBjVOnEu7ek8wSxk
 2bsUqzRiEc+PMS+2cgJPTEZIDMPxhAxwXUoXDdqPIBJkvP+jPnp5k5L5/p0xkVvQwWf3PJKwRrc
 lo612+Rpxk6K+p0xn5U0oNqzRW/wGyi8I4UFB3bCX2MtrmUZiqfvfTA=
X-Received: by 2002:a05:7300:50a:b0:38a:65f0:2bc with SMTP id
 5a478bee46e88-38b27918350mr2268139eec.30.1797937395454; 
 Tue, 22 Dec 2026 03:03:15 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:15 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 23/52] system: Validate flags in cpu_watchpoint_insert
Date: Tue, 22 Dec 2026 22:01:06 +1100
Message-ID: <20261222110135.3769238-24-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132e.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Flags must watch reads, writes, or both.
Flags must specify GDB or CPU but not both.
Flags must not contain extraneous bits.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 system/watchpoint.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/system/watchpoint.c b/system/watchpoint.c
index 74d634f25a..d865ce078f 100644
--- a/system/watchpoint.c
+++ b/system/watchpoint.c
@@ -33,6 +33,9 @@ CPUWatchpoint *cpu_watchpoint_insert(CPUState *cpu, vaddr addr, vaddr len,
 
     assert(len != 0);
     assert(last >= addr);
+    assert(flags & BP_MEM_ACCESS);
+    assert(ctpop32(flags & BP_ANY) == 1);
+    assert(!(flags & ~(BP_ANY | BP_MEM_ACCESS | BP_STOP_BEFORE_ACCESS)));
 
     wp = g_new0(CPUWatchpoint, 1);
 
-- 
2.53.0


