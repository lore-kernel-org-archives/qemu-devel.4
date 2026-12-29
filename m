Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003D9606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 00:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qP6ga7ay
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xihaE-0001c7-6a; Tue, 29 Dec 2026 19:30:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhengxiuyuan3@gmail.com>)
 id 1xiglC-0005Ms-8r
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 18:37:42 -0500
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhengxiuyuan3@gmail.com>)
 id 1xigl9-00060j-Tt
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 18:37:41 -0500
Received: by mail-qt1-x835.google.com with SMTP id
 d75a77b69052e-55eafee7931so95105461cf.3
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 15:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798587459; x=1799192259; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Z1A4dsqgMmXIw347DdlLNuZUiP1cwcAxdQCsauowqbk=;
 b=qP6ga7ay12lcL9bvuB27w9r/bT/lGPgwVu2My6uYkgSi3Ouei/a1OqjFmvtzp88be0
 PQx+5Xk/mo6uayVuLYjObnbFvYmNwlro4aKudjyaf8VpFZ8pFZrL7GwxjAjk53eW9Wpz
 1zKcJMrK68NjDMvU7j6CoyK7vqOVUqmfxyw+sl95sMHtmoqcVNas+Gjoz5Sk3xz0HAfH
 vb+xxizUeSySIFu8hCWrLtj27bYxunjVT4duJKjnF/lyoR6JOMVOw8EO1zQKqUOLf0fH
 UM8GT3rjPIZDPv6Avb8SZKAZ4NpxVYIMCvpMYvlV2nZKAbcbDgbf+O837m8Sui8LDMTg
 jf9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798587459; x=1799192259;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Z1A4dsqgMmXIw347DdlLNuZUiP1cwcAxdQCsauowqbk=;
 b=EKaXDr9jtubkkDheKAGbe2YlrKTKtu9p0gGGFvYaTCpGMPdfeq6HP86i9hONKmNEo+
 B3gG+4fcEjj1NXxZtW3JM5bKLjjXVhKGHxjmYiedG1pryTtmYPuCHSG0iWGG9F0ty70X
 4+dhp9EPs/r3zfmBvSodXj7L+NZ1kd17e4s3N1INjdt3jK/wqjy/zXrK8oU76PlEQeQ1
 7v3XVLOwLEK48Z0JCs5D4sKHJz3LpkRwwVcqzSL/AYMhDIcSdAi6B9tipfmirp329za6
 oguksE+iNn5MNgtWSQb7BMCQbWuFN1igaSYN2XTLyAQJF5orQOgcYLVn598WN/F9Q7st
 hlHg==
X-Gm-Message-State: AB4q+uGoxlb5riROlESlrae961cOFJ17cZ18n0PYEUH2IjVR5RmvpOFv
 zKUd8Kk4RZEwc0gHfaNt2zNU+HO1oDuv1uQD+ZY3U/zWqGl0lDl36KwB7ff4161wCSQ=
X-Gm-Gg: AZFdTZfi8Dls2z+RY/N/qpscmyfzDaJCR5s0p5Ug6wSpX5zkbUHsec5/tVRdLSxHPeO
 5ROafmFh2hARiocy5yDcuv7ck84hK21Ov5LMll7iGRHzdcGoW6iWjtaLqYPDfG09VNXqTdyKoDX
 c87Tz4kTASSHgJqOvR30FOKnDe9uOm4N1Rnlk33KfPNAVhRHLEyxwpFQaqSsyJQDkp8DdiOiPxU
 +bJIOBaB1/by2V4hoEJV+qbu/qthUHpNJneMmZelyziEMe9OhYbzJxTxEnFRXUONeybGoWgG5Gg
 XS5SxBm8iIsfVbMl8rD82L/XFOnARwo90oDP69NRrcoPUgVW6pnxQEntetn3s6GN0PxYuibmwcE
 zKrB1QkiGROgR94Z9yRzp6mU3iyJ45oscm0ujlR9KvrdqKLO4OLhoutJU+4BEGNn8VnXpVrh9d+
 9xPFCL2SiLVC2DIYLH9jSpv3nGSx6I2CtwjdHdyBnMNqfv1fbzwvvpEP4nMmDtHKPgFBjWhVrrj
 q4UQKmU8J/H92p3qqBluqokpJfwUnNjTqTaWc4xwmXZWfcMIK1ki0lBeLcffDQszrH2BEIpg/ls
 iRG9zdH04XVaGVpcIr009Jm5rUk1Rssn6HSPF5CSIUUPQjbw/Zy6jT8DEs+w4C7FJ5XcdOsCA6F
 9O11an3nbmJ7CVvhpIpie62YPtUNOKXbtDC8RtHp4tY4Q75B1yrPwFy6kOnP4utk6Ebe5bcB60b
 uWnaM=
X-Received: by 2002:a05:622a:34a:b0:560:8d2f:6fc9 with SMTP id
 d75a77b69052e-5608f51413cmr378358231cf.74.1798587459008; 
 Tue, 29 Dec 2026 15:37:39 -0800 (PST)
Received: from garret-gcp.us-east4-c.c.peppy-appliance-482116-q3.internal
 (99.74.48.34.bc.googleusercontent.com. [34.48.74.99])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a698462sm265122361cf.29.2026.12.29.15.37.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 15:37:38 -0800 (PST)
From: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 qemu-stable@nongnu.org
Subject: [PATCH 1/2] target/riscv: Fix STCE enable check in write_henvcfgh()
Date: Tue, 29 Dec 2026 23:37:12 +0000
Message-ID: <fd2064e8ae26faf1f6d575efef039b9b25c26cc5.1798585424.git.zhengxiuyuan3@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798585424.git.zhengxiuyuan3@gmail.com>
References: <cover.1798585424.git.zhengxiuyuan3@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::835;
 envelope-from=zhengxiuyuan3@gmail.com; helo=mail-qt1-x835.google.com
X-Spam_score_int: -1
X-Spam_score: -0.2
X-Spam_bar: /
X-Spam_report: (-0.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HK_RANDOM_ENVFROM=0.6,
 HK_RANDOM_FROM=0.999, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 29 Dec 2026 19:30:22 -0500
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On RV32, henvcfg.STCE is accessed through bit 31 of henvcfgh,
while HENVCFG_STCE represents bit 63 of the full register.

write_henvcfgh() correctly uses the shifted value valh to detect
STCE changes, but uses the unshifted value val when notifying
riscv_timer_stce_changed(). Consequently, the enable argument is
always false, preventing the VS timer from being armed when STCE
is set.

Use valh for the enable check, consistent with write_menvcfgh().

Fixes: dff5f515409f ("target/riscv: Enable/Disable S/VS-mode Timer when STCE bit is changed")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5146
Cc: qemu-stable@nongnu.org
AI-used-for: code
Signed-off-by: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>
---
 target/riscv/tcg/csr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index c6e63d6..fcb6e21 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -3789,7 +3789,7 @@ static RISCVException write_henvcfgh(CPURISCVState *env, int csrno,
     }
 
     if (stce_changed) {
-        riscv_timer_stce_changed(env, false, !!(val & HENVCFG_STCE));
+        riscv_timer_stce_changed(env, false, !!(valh & HENVCFG_STCE));
     }
 
     return RISCV_EXCP_NONE;

