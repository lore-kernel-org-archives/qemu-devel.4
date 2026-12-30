Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B49B2606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 23:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=q2r8c9ay;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=AgP6zHUi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:Date:Subject:To:in-reply-to:
	references; bh=a9Fx8k7QItHzgcMkWXiTRowXOAp7BpxNBgftG/tuGqI=; b=q2r8c9ayZSI37N
	gIiFD5V9GOVrbRdov0i3qK5IaW5CJrrP56byN9UVVJqLXzAE3RWZ9l4uL6pDsCU4POBR4brar7KSl
	e+goYGKJQ3oFZqrv9sXy/tJHXIPmTz0WiC9usSnDv9HYfBE9OphbaJBeI3fepaupTy0vA4a4CZZzw
	r0+XnVbIsF88PvAlS/ddNhzTf3E/yz2RxXH2IfGIsO3YSuhVgglgJmp5ykZEv6pS0+zDSxiVKZxGr
	ASR2dtoSM8bJcUDwgYpOM3ij0xN3IdiGEMDgqCcnMI5lsdb8clZeFbAFkzt2FhzLLvuQyBZ+d70NW
	zvfjMmTiBPCDwkAxz2WQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj2lD-0005na-Cc; Wed, 30 Dec 2026 18:07:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xj2lB-0005lw-8F
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 18:07:09 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xj2l9-000287-Hw
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 18:07:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:
 To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=a9Fx8k7QItHzgcMkWXiTRowXOAp7BpxNBgftG/tuGqI=; b=AgP6zHUiziqZe0m
 oMB99zvNCQs8xNXX1els3LwDgl7tWjYrPpwdkNS+cz0C+no0IReGTBJJaFuYU2csclwoHkDm//nLu
 BpzYXVDBhxe0iTSKNTqWakTEJkqhGSdQXY+P62ynk3NNwC4ehu8J6DitS6riSUS86uWbYLm1fkROI
 Ec=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, philmd@oss.qualcomm.com,
 pierrick.bouvier@oss.qualcomm.com, Anton Johansson <anjo@rev.ng>
Subject: [PATCH] MAINTAINERS: Update Anton's email address
Date: Thu, 31 Dec 2026 00:13:16 +0100
Message-ID: <20261230231316.13984-1-anjo@rev.ng>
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Leaving rev.ng January 2027, use personal email address instead.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 MAINTAINERS                         | 2 +-
 .mailmap                            | 1 +
 scripts/gitdm/group-map-individuals | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 48f8535bd8..7bc4c44a77 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -276,7 +276,7 @@ T: git https://github.com/qualcomm/qemu.git hex-next
 
 Hexagon idef-parser
 M: Alessandro Di Federico <ale@rev.ng>
-M: Anton Johansson <anjo@rev.ng>
+M: Anton Johansson <dev@anjo.sh>
 S: Supported
 F: target/hexagon/idef-parser/
 F: target/hexagon/gen_idef_parser_funcs.py
diff --git a/.mailmap b/.mailmap
index c44990fd3d..79a3cb490b 100644
--- a/.mailmap
+++ b/.mailmap
@@ -85,6 +85,7 @@ Andrew Jones <andrew.jones@oss.qualcomm.com> <ajones@ventanamicro.com>
 Andrew Jones <andrew.jones@oss.qualcomm.com> <drjones@redhat.com>
 Ani Sinha <anisinha@redhat.com> <ani@anisinha.ca>
 Anthony Liguori <anthony@codemonkey.ws> Anthony Liguori <aliguori@us.ibm.com>
+Anton Johansson <dev@anjo.sh> <anjo@rev.ng>
 Brian Cain <brian.cain@oss.qualcomm.com> <bcain@quicinc.com>
 Brian Cain <brian.cain@oss.qualcomm.com> <quic_bcain@quicinc.com>
 Christian Borntraeger <borntraeger@linux.ibm.com> <borntraeger@de.ibm.com>
diff --git a/scripts/gitdm/group-map-individuals b/scripts/gitdm/group-map-individuals
index 190941bf72..a7228fab90 100644
--- a/scripts/gitdm/group-map-individuals
+++ b/scripts/gitdm/group-map-individuals
@@ -48,3 +48,4 @@ kosasihwilliam4@gmail.com
 philmd@mailo.com
 tomitamoeko@gmail.com
 neither@nut.email
+dev@anjo.sh
-- 
2.98.0


