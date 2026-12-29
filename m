Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8503606A335
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=ZZagkhtz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=lmtMb6ZZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=mb1dEwswhnWdsO39eK1FtREHfBxcze6BR4zGGmRsSRk=; b=ZZagkhtzxYxo2G++ZLLaBz
	bqP7eIMkAwqC2eXYnRC7RclsU6jH9TrKygZs91K/eLwcvWqOxb+GT/MyCclZmx/WMKawnCeZGx9fk
	YkN6qvejrQqNAH2JkJzbO02jL94HKiwPWI0GbyqwKtFN7xqL3GK/sk5LCg7h1k2Lv11mxm6KOynA2
	p940WVNszJtXOhBtlz1nYJZoKx2q6U6sWkwoLzsYJsrXo6Ix+WmP1dIeMXK/5GV6uW/DoGv7uyS7E
	OTAZPkjmVeCt6abj5PxZwfomRbitivtuwYf2RKJzjE8v+6ElylWFz7QXC5O2z5cBjWRlnfdcxVM5a
	zp36xak7z1gw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibxH-0007V9-GW; Tue, 29 Dec 2026 13:29:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvm-0004zu-1H
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:25 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvk-0004gS-EZ
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=mb1dEwswhnWdsO39eK1FtREHfBxcze6BR4zGGmRsSRk=; b=lmtMb6ZZ6pfrWWD
 r9nPOUaH3Fo2Mhb264T4DyosVfPBB+KrkQhCf7krXpynO1gv2x+VluOeQsEUQDgfZ7fYuZ9OT/jR3
 a6iM0bjUpfu8whl+undEmii8sV8CtGKO4Z7pF9FP5ljWS1PdEEffNMwPIKxdl/GdcJNRKGosxEQt0
 bA=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 46/56] target/hexagon: Add temporary vector storage
Date: Tue, 29 Dec 2026 19:33:01 +0100
Message-ID: <20261229183312.27880-47-anjo@rev.ng>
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

When helper-to-tcg emits vector code it sometimes need storage for
intermediate temporary vectors.  Add a `tmp_vmem` field when using
helper-to-tcg that gets passed via `--temp-vector-block=tmp_vmem`.

Note, the Hexagon frontend already has a block of memory set aside
for temporary vector storage `tmp_VReg`, which is used by HVX helpers.
helper-to-tcg cannot reuse this field without doing extra occupancy
tracking, since we might ovewrite temporaries written by existing HVX
helpers.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 target/hexagon/cpu.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/target/hexagon/cpu.h b/target/hexagon/cpu.h
index 3cb5ecee93..9ee138c007 100644
--- a/target/hexagon/cpu.h
+++ b/target/hexagon/cpu.h
@@ -244,6 +244,10 @@ typedef struct CPUArchState {
     MMVector future_VRegs[VECTOR_TEMPS_MAX] QEMU_ALIGNED(16);
     MMVector tmp_VRegs[VECTOR_TEMPS_MAX] QEMU_ALIGNED(16);
 
+#ifdef TARGET_HELPER_TO_TCG
+    uint8_t tmp_vmem[1024] QEMU_ALIGNED(16);
+#endif
+
     MMQReg future_QRegs[NUM_QREGS] QEMU_ALIGNED(16);
 
     /* Active HLX context, or NULL when disabled or unavailable. */
-- 
2.52.0


