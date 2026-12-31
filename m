Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD758606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 21:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=mdGPwSYL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjNIO-0001Rv-66; Thu, 31 Dec 2026 16:02:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjNIH-0001QY-4T; Thu, 31 Dec 2026 16:02:41 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.52])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjNI6-00032l-2x; Thu, 31 Dec 2026 16:02:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798750942;
 bh=LqO1V1GHNkEXyqaOnyGxOCXIklAFOCI02oLBpyeWe6c=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=mdGPwSYLgY4xb4nXMIWJP/TRGYG+yxiY1TFU68VQ95joQUwN1vB2MFPVLNEmUVQuh
 epShugODq+8lYzJfCQL1i5T02WAaRZ3VmzWUo8V6iwQd/4H6foxWEfS/u/Usk+WUJu
 qCmaMn92z+uVrmfLg/pTgqH2oRirAwNsHW15t38o=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 90B2843; Fri, 01 Jan 2027 05:02:16 +0800
X-QQ-mid: xmsmtpt1798750939twkefykgf
Message-ID: <tencent_92CEE568F67B9356A134933B309C2D054909@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb50Qbrqr+WRAsJjw1u1aGfODQiaSFd4RMtRtdTaJ1wlDnyz1DkG9
 aaIGoSx+twzZUy0tFRQLS6SeV+/qxjggB5edUbRH+qT0K4zHVnXilLww0A2YUuwBfbeD6Vx1bb2f
 TEirdjRF/PsBtNFdt86SQBP2YQ2B3Cv4Q6CNZFBTafYpggmpAz1381kKsQM0yjNgWF0qo/xR9NgD
 7CDmMmWk/K91D3PUjbOT1dz6QoBgSKOAJUfI8sbHIf5W/KAXIExn0kjGo0bV89aT5Qc8CWlqUPrp
 QsjwrnNgtKSV+duq3Wua6jVJ+9dOkeMUgeTh0Ky7i4B79qf5/zuDDpPOvSyTcztE9BkFvB4CW95i
 r7cAbZr59Mn9r2y0eLLkrWoM/aHm+/4uSYLeuXGCKZtk61bsHOcWoeMPTUIIOrt8ZMy7TYlIWjxj
 uhu58LXyZkP2wOoxDT/T1Sp4BjubEBSv6KGPDNGaiFt3plw7IA8Bwwu0k6RzJwMLdIp1dHUB8W3U
 p/jPAlzOpq3e9zIcNfdKa32GadvePoVb0C8qvUieGIaUnmqmMoaAzDvApXDhbNYUglXu8ITSVq5F
 JRcNqdaeZNdIwMW/NjfLgQMN7rZ37/1ExCqxSM8xCr/33gMzeQM1+iRByGUuUYiYpQym7YTqjSYu
 G/G5TvbR9ERp7Zx2lhcBsKEyfmrUAw/vx+gYNgngbSPq03Ey1eC6tMvAVP55KYqOqV26uVgvnONQ
 RBc9neUttCuu/cx7FXT5fKwIdBhVnWkutdNuwLnUttIGMfaVn7Gsb6AO3IeM5rKHzQ/yHC6/7Hul
 pOr/iL6/HKf3jX2oKEhum97OHWpCLyXEYX5378Nv9deV+MpJKr6QzT1WwptQqEnZ4dSeO/0w8P0x
 xXTnEEr766W0Rawj4aHx5FMlSAtGP2+HhZh/wO7BOWrTYTweXaTvZq4vSxpma7Wh+tUakd8eyx9K
 2+OGQ0AjqzQwCbYg/FTqYmxj0AwzuuRNwTJsmWynUW+2isttJXqOEpvQP7JVOU8AiXWiXqr5TOtq
 Ey/t07ztMnKFrAHX/8IzOmtjejmBgN8wQ/zWS79ToFLEZLtdHJSph2TCXY6zmUhP2qk2Z60A==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Cc: peter.maydell@linaro.org
Subject: [PATCH 2/4] target/arm: Check the MTE tag of every SVE element
Date: Thu, 31 Dec 2026 16:02:14 -0500
X-OQ-MSGID: <20261231210216.4046631-2-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_0D0E07E72E41E873311A875EACD55E4D9507@qq.com>
References: <tencent_0D0E07E72E41E873311A875EACD55E4D9507@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=43.163.128.52;
 envelope-from=quintin.kong@foxmail.com; helo=xmbghk7.mail.qq.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QEMU should check the MTE tag of every active SVE element. However,
sve_cont_ldst_mte_check() checks each element with the address of the
first one. If a load covers two 16-byte blocks and only the second one
has a different tag, it does not fault.

A correct program can also crash by mistake, if the first elements are
inactive and only their block has a different tag.

The memory offset is counted for each element, but it is not used for
the check. Add it to the address.

Fixes: 206adacfb8d3 ("target/arm: Add mte helpers for sve scalar + int loads")
AI-used-for: code(partial)
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>
---
 target/arm/tcg/sve_helper.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/sve_helper.c b/target/arm/tcg/sve_helper.c
index 8650063..112a7a5 100644
--- a/target/arm/tcg/sve_helper.c
+++ b/target/arm/tcg/sve_helper.c
@@ -6308,7 +6308,7 @@ void sve_cont_ldst_mte_check(SVEContLdSt *info, CPUARMState *env,
             uint64_t pg = vg[reg_off >> 6];
             do {
                 if ((pg >> (reg_off & 63)) & 1) {
-                    mte_check(env, mtedesc, addr, ra);
+                    mte_check(env, mtedesc, addr + mem_off, ra);
                 }
                 reg_off += esize;
                 mem_off += msize;
@@ -6325,7 +6325,7 @@ void sve_cont_ldst_mte_check(SVEContLdSt *info, CPUARMState *env,
             uint64_t pg = vg[reg_off >> 6];
             do {
                 if ((pg >> (reg_off & 63)) & 1) {
-                    mte_check(env, mtedesc, addr, ra);
+                    mte_check(env, mtedesc, addr + mem_off, ra);
                 }
                 reg_off += esize;
                 mem_off += msize;
-- 
2.43.0


