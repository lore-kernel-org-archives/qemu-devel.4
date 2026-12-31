Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D942606A683
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 18:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=QKMjF7uV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjKWh-00063y-PK; Thu, 31 Dec 2026 13:05:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjKWU-000628-3H; Thu, 31 Dec 2026 13:05:12 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.44])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjKWP-0000jJ-TM; Thu, 31 Dec 2026 13:05:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798740296;
 bh=lPA0Gi1sNwfa8+HxaG/dYj3LvjHtA73RrAhkTBk4qyM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=QKMjF7uVaRGdJLjBt0FF0PltvhMX+BgzNzd2bHQfkDCyGrXub+TtFLenTtXnx0m78
 CPXixeTycoiUi2Nix804cMwxqVp1c/9Wsc9j3E8b4giSve6fVttKMPOuA0cEMZx7K+
 Qgzhk7Pfq4jdVlVZ1sqh2GdTWPyQeNe85E9HwAhM=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id 134B867C; Fri, 01 Jan 2027 02:04:52 +0800
X-QQ-mid: xmsmtpt1798740292t0bisdqjh
Message-ID: <tencent_77BBD51BCDF08E6FE732C1FB73449A9A5E07@qq.com>
X-QQ-XMAILINFO: N8SxiNij3TXeDADC8Us6TNbsqVmgmvMKR5f0h9WcCv0LGwd50+/iWs7epWY338
 I9cHb/qG8RDAUzVMb+naPe58BGkgHdam04UVwxXh4yA0hbD+pT7otQJYEVh3c3G8Xy5wn1DV+mpp
 EZPGKH0sZ1Xa70i1anKf68wY/Zg/WuMio3sGzEW4Ihv/Wv9k37Uth6MBAMGDmYneTCO+d4dLqsmQ
 2ano2jBkn5Yu3O3rdcw2SX6KdmK9ny+5//YmNHEhrUeG/IrvO7Muv6QTzaJcoGWkreUxpd/p2wAu
 Jr+DbWkMIVWOMqZmorsm4I/b88+JMOmFW/2EsoUFVpegLlJWKbB11KyIkunG5ZhY0GaaYnb/Mu9Q
 QkuNEpK669YZsOL75Of4oMgJcUUCsvxXTulUjt42Lzvifz64nO12/y/J8+5ISa3oc17RuI9EWL51
 mXtH0MPZ6TT7wJ1o7J16ciYQo2yEYzg85ZRmd3SHuGlA73y4V9EQp7fnhAl/E/WYs7S0qkT1O9aK
 59Z28f8LEwzgdERMAXdXZMulljg+9ANW6Qhs/0eVqLnu6ef7SCDYERPlK1jfD75OmMClBSSSCrTA
 RXWTtBLhX0DbFTpkigrqIeGNzYpZP3k70lLZ8VCvLBF76qo2xR31FD/oakZQz3/6Nxi0V7UltzJz
 OTK23zsn9ds8ym//FSa8t+skGDRf+7D/m88CLCo9GlvhShM6+j5dZn0hjXCMeJuME4/on2qRj4OM
 MrxHDw9JplfI+yLIhfqQgFg7AJu2d0EgAeUtehNb1UGcURLslu6pW2/CWOs/CGMGS0LHt7ax2HIU
 938R9pXgmkjYV9iEEjbj1ZMfCMvpH7Fi6zuVmJCV3LkgMWgf8oQqoV5vh4/nKXGPPd6NGNppH9nf
 2wUTcoz7audiSE5rUw6xewZ4JR0Zhv9kzwjbT2YS6phEFI7MPGrKhzQS3MFFZbxPjpn2Xy3c8SZD
 kaLMtIWEMe3iSp/eAyqb7CSr50qxSnOEAVa5RXyt2vrpIUX1MtDSgH4zJjtEmbMAhKEgSqgQTEbM
 uMTsqVP6TSt2P6DIm2yaMaxpB0JJBqaWfY4fOsuJwfbLducNMTA/WF/0TrUldTGU6rf4wgXKfzHk
 x7n6RPQgKZIKR1kUw8jaZ9ECdc3Rkjt2fbZl23
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org,
	qemu-ppc@nongnu.org
Cc: npiggin@gmail.com,
	rathc@linux.ibm.com
Subject: [PATCH v2 1/2] target/ppc: Check CPU features for xxspltw and xxspltib
Date: Thu, 31 Dec 2026 13:04:51 -0500
X-OQ-MSGID: <20261231180452.220069-1-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_CC631DACCEA98209E71E34DCBD93AB299A08@qq.com>
References: <tencent_CC631DACCEA98209E71E34DCBD93AB299A08@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=43.163.128.44;
 envelope-from=quintin.kong@foxmail.com; helo=xmbghk7.mail.qq.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The instructions xxspltw and xxspltib abort QEMU on CPUs without VSX.
Such a CPU does not know these instructions, so Linux should report
SIGILL to the program. Instead, QEMU itself crashes.

In November 2021, both instructions were moved to QEMU's new decoder. The
old code checked that the CPU has them, but this check got lost in the
move. Put the checks back.

This also makes xxspltib illegal on POWER7 and POWER8, because it was
added in POWER9.

Fixes: 30dfca8d8f83 ("target/ppc: moved XXSPLTW to using decodetree")
Fixes: 6166fced10f6 ("target/ppc: moved XXSPLTIB to using decodetree")
AI-used-for: code(partial)
Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>
---
 target/ppc/translate/vsx-impl.c.inc | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/target/ppc/translate/vsx-impl.c.inc b/target/ppc/translate/vsx-impl.c.inc
index 95003be..67154e7 100644
--- a/target/ppc/translate/vsx-impl.c.inc
+++ b/target/ppc/translate/vsx-impl.c.inc
@@ -1637,6 +1637,7 @@ static bool trans_XXSPLTW(DisasContext *ctx, arg_XX2_uim *a)
 {
     int tofs, bofs;
 
+    REQUIRE_INSNS_FLAGS2(ctx, VSX);
     REQUIRE_VSX(ctx);
 
     tofs = vsr_full_offset(a->xt);
@@ -1654,6 +1655,8 @@ static bool trans_XXSPLTW(DisasContext *ctx, arg_XX2_uim *a)
 
 static bool trans_XXSPLTIB(DisasContext *ctx, arg_X_imm8 *a)
 {
+    REQUIRE_INSNS_FLAGS2(ctx, ISA300);
+
     if (a->xt < 32) {
         REQUIRE_VSX(ctx);
     } else {
-- 
2.43.0


