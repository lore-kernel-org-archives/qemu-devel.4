Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FE7606A683
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f5uXii9Z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVmx-0004GH-8G; Tue, 29 Dec 2026 06:54:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmu-00041j-Qb
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:45 -0500
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmt-0004gD-89
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:44 -0500
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-38af265f23cso13593898eec.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545282; x=1799150082; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BHpmbHj0vNKH4zG37xqzA3YNdcOkqzXilGaIV1NziTE=;
 b=f5uXii9Z1aIwRQXy3If2fSOE2CWJNTDETAl+cDIz6Rx81aWtef7dMmlCgioV/c4F/m
 SRMKswrr3+5VZXXEOHbjcBMwjhVPROlARtt0tj14ccCZbGMLRFXIfKuSA80FDrEetLXU
 yE/Dg9LfYAOfYViWXFWaJbdtFEZWSVo+AvYeTQsSwTrMA9P9dCnW5t77FTk4UdFrFbY0
 BOb1rmrs3dSC+XUeszHsfSC2RyIKXWh7+A6lWrQIUFJbVjIj54LA44lxcZmV/JM3kDVE
 hgnw+bJIeH9TW9rotqOoPGiNBoU8uGxlfUXjhpdjTaUYjcoWt4HI2a5SpeVOf0Z+vSp+
 owCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545282; x=1799150082;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BHpmbHj0vNKH4zG37xqzA3YNdcOkqzXilGaIV1NziTE=;
 b=u32XdXWhBSqfQCJoUpLkEQUIugnk/zchNLD03qp42vtFH7xXV8vEgi4yoL7sdmX0h0
 6r3XrG64H0VrekxcuKZ7+eaJzBC/R5nQRg+AGf1hRri4Pr33bSo57euVTpucINcezhWt
 b5atrD6Pv2FHkgtHeXwAdIDrbQoxcweLjSYj/LgA6TEuXPKnep3bMPWa40A8Qtfffdyf
 IPf03siuc0/nL3JDzDFRTkbN+keEdEfNsHpLvKxeSiNhr7nrqlRbfvFPdNH8cbutABvz
 y38ZH/a5leGhjZz9R/XeiHObh98+hGWDSEd5XIOVHTk41V1V/oAxNxNPGJgjNPBE+9eG
 3EEQ==
X-Gm-Message-State: AB4q+uHFIDq49ktsNdARVQJaJqa/b4V+NvV+VYPtbFsFDZlMwrO+NqSN
 8EA8oRDfOo97+r/uBUHiTC5kDe22+uj0cWI60/iA7vg1MkYMJYIi4VrjG4uqq+goZTANbepRrNA
 qG604W8I=
X-Gm-Gg: AZFdTZdU8h4f4ipLMO6U6fUFQrfn+bODo9/Mn330hThDVFHqrEUrXMhn2xAUx9ZBnD9
 VIwiXN1jOpFGAoFNfF3n/m/PM0I86Iiq2NuZz920Qmb0GGe4ur2L8OBn9DQNEWDIItSZmy5gfM6
 D78rllrEQ7kRyBQcvJu5AGkkl4t1BHqXjS4qZAufIN2Tr5m1VhfRbizgkQfluB8jAKUkMYsUsQl
 5BSulNtFV/SZOxOZFQmfIstNVBJSTkZhqCEDYo+EGEzsD3d0T+P4fpAn5zlnW1PcEJgM7//98R0
 Ic/u+0+TfSxEoehHnxy7HGEMcOh7nQDamQzh5y6Y+ha9nGXRm70FDfpm2Nv1yDOvOonwg7BNsf/
 yOPbegPrYS5FPoqItOd4bJKONXoo9HFWoU9Z9rbnjwnS7UKGFXkU8YUmKOBxLOzpTfSo9JOUPee
 hV7yuq4v/nHBv1R9SrF3hs8LGpRyiPLMV33Z0OOVPuKrgNOM5IPaTL9wcuSEFvT0yRBd68gYpWV
 3Hq7wamJ0SCUR5FQlIzIv9ag2+7SqUnMpGdbC8Etqqr/j9lV6XlXzxPFAhIoMTQ0xtKsfL5ErVk
 m7JEeAH+bdSnRvaqVyyaXyJwTJpZ86Y7T83ji64+abMGEc3Dmw9wYg==
X-Received: by 2002:a05:7300:d507:b0:386:a8a1:9855 with SMTP id
 5a478bee46e88-38b1487aeb9mr34010603eec.1.1798545281646; 
 Tue, 29 Dec 2026 03:54:41 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.54.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:41 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PULL 32/36] accel/tcg: Rename tb_hash_func() cf_mask parameter to
 cflags
Date: Tue, 29 Dec 2026 22:53:09 +1100
Message-ID: <20261229115314.2458236-34-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1334;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1334.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Since bf253ac606de ("accel/tcg: drop the use of CF_HASH_MASK and
rename params") callers pass the full cflags, not a mask.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223102740.80448-4-philmd@mailo.com>
---
 accel/tcg/tb-hash.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/accel/tcg/tb-hash.h b/accel/tcg/tb-hash.h
index 819b594618..61bd5ef90b 100644
--- a/accel/tcg/tb-hash.h
+++ b/accel/tcg/tb-hash.h
@@ -63,10 +63,10 @@ static inline unsigned int tb_jmp_cache_hash_func(vaddr pc)
 
 static inline
 uint32_t tb_hash_func(tb_page_addr_t phys_pc, vaddr pc,
-                      uint64_t flags, uint64_t flags2, uint32_t cf_mask)
+                      uint64_t flags, uint64_t flags2, uint32_t cflags)
 {
-    /* Fold the upper flag bits into the cf_mask slot. */
-    return qemu_xxhash8(phys_pc, pc, flags2, flags, cf_mask ^ (flags >> 32));
+    /* Fold the upper flag bits into the cflags slot. */
+    return qemu_xxhash8(phys_pc, pc, flags2, flags, cflags ^ (flags >> 32));
 }
 
 #endif
-- 
2.53.0


