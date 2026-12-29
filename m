Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DA2606A682
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=hfbVp0op;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=wh6aaHst
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=sdOWBfSHopl6ubbjbZWlt6DYpNS36VGP3Sp3SX6+fcc=; b=hfbVp0opzjETDwvMd/MSLy
	4juvHBdU75F5VEeqxex+zTlm6UyeP/at0EoSOvAEnsihtNXGTdj9oSazAqVnLeXMM2PlWhpaAyYd0
	uQVdT1QUZBKvxJ80+y1R1ka3mW2fuwL1NW3LH3tqnEtnCrflAOHjfmn0ib3fNQyUzDTUDZWBz7uZA
	aeKqMgJl7bc+EaRjs+Oq+aK0UY/6gJKnWkBEsd0ONYUqNpYHkfuMbqwq/NgD3WBph5hmuiXQ2ZSjN
	FGO69YoSJC5RqZJx6HsmTsWGXcSCj3vVlUG8PGp131M6VfdJN+3QKHr390u8+1sk2s9zQY1rn5cGU
	yuWmiN+v8b4A==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibxf-0001wR-9h; Tue, 29 Dec 2026 13:30:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvp-00053a-NN
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:25 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvl-0004Zm-TL
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=sdOWBfSHopl6ubbjbZWlt6DYpNS36VGP3Sp3SX6+fcc=; b=wh6aaHstLSyOUSv
 mN6IYJr20zdI1UfdOEyj5fmX/RjteD9xR7yd1ovxLabjjeWfmEdoBNw9QEpxRopeVT6MRq2ecVeKt
 yzIiigi11MWRVUAw37fhRr7UwmN06kD8Kg2k4eWbDn9rxv4JvjVhyBNhmw5sMNTstI1mvxT7R+AC9
 uQ=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 45/56] target/hexagon: Ignore clang self-assignment warnings
Date: Tue, 29 Dec 2026 19:33:00 +0100
Message-ID: <20261229183312.27880-46-anjo@rev.ng>
In-Reply-To: <20261229183312.27880-1-anjo@rev.ng>
References: <20261229183312.27880-1-anjo@rev.ng>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=94.130.142.21; envelope-from=anjo@rev.ng;
 helo=rev.ng
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
Reply-to:  Anton Johansson <anjo@rev.ng>
From:  Anton Johansson via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently helper-only builds with --disable-hexagon-idef-parser are
broken.  Temporary helpers with self-assignment statements are emitted
for a HMX which, clang complains so silcense the warning temporarily.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 target/hexagon/op_helper.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/target/hexagon/op_helper.c b/target/hexagon/op_helper.c
index d6049672cc..c0883ca9e0 100644
--- a/target/hexagon/op_helper.c
+++ b/target/hexagon/op_helper.c
@@ -2189,7 +2189,16 @@ void HELPER(mxclracc)(CPUHexagonState *env)
     }
 }
 
+/*
+ * FIXME: helper-only builds are currently broken since helpers with
+ * self-assignment are produced for HMX, clang complains.
+ */
+#pragma GCC diagnostic push
+#ifdef __clang__
+#pragma GCC diagnostic ignored "-Wself-assign"
+#endif
 #include "helper_funcs_generated.c.inc"
+#pragma GCC diagnostic pop
 
 #define DO_ABSDIFF(NAME, TYPE, UTYPE) \
 void HELPER(NAME)(void *vd, void *vn, void *vm, uint32_t desc) \
-- 
2.52.0


