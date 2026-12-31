Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AC1606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=zDPb+f+W
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjN3D-0006c0-Ie; Thu, 31 Dec 2026 15:47:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjN39-0006bX-Ul; Thu, 31 Dec 2026 15:47:03 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.55])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjN35-000072-KG; Thu, 31 Dec 2026 15:47:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798750012;
 bh=xfbwba+4f1udwuIer6T4/V1MVtSiXtj2sYhGcLkbHq4=;
 h=From:To:Cc:Subject:Date;
 b=zDPb+f+WIFt/kPjZpEYZtJvZzYdptItCO10IroPsX8V7vSN6OlQ57OlrxIYPpQGIV
 WLDXDkx0moUyplXIYrgM6mCxuEnNgvVTsKmPH46Lcc6a4d07fl/IUL/RVmSt3O+Igb
 zs8W6n0vqhNUUqQqHk08VElHslAxWx2Z0r0Paaxc=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id BB1024FD; Fri, 01 Jan 2027 04:46:49 +0800
X-QQ-mid: xmsmtpt1798750009tq5jbg1l8
Message-ID: <tencent_0D0E07E72E41E873311A875EACD55E4D9507@qq.com>
X-QQ-XMAILINFO: MaaIYtAFx2QD1idM3eE0Z7gxZcnNvzehwBvmV9URcCfN+x9cHeZ8YWDOvnDFRm
 QISluHqy+Vm+ILuH8FTLX5fkSNFPuc4h5lgRkZSjn+sGYhQtG/vT761YJMRPMtGP9Lb2V4A09cOs
 FJahFmR09SIblGq2e1ZqzZZ4mQn3kWT/YT4yNMTokyJmLtz+V9rPvTpy6hY0JMn7a19W1ur+6pjp
 NRywFlki6pTacoibZA+MpNydwB2f+/89pOKwYIe5MK+fsFQtgKI13dMeNGxtE07xXm9/DuH1P+7P
 N/nfYmBm81fI/fzFXtcn5mGU5qji5PP0/zv9zVli+rb2heG8LlHlRgiS92XiY1VvE5Zycogko9IU
 jlObyxnDjB2Doo5Ao1BU61OtpZBfzvD+9Qqa0D+26l4zz2QGD9UaGqU7TF+YVN9RVtNXbidQXIXM
 ndk34ZwXiSIHM8ow9Qim2/QJlWkLCBCTRIF0EtEcbG/PT4y5rMsp+Nw0nz9/9pHNKU9i2N8TbIEk
 qYw54AA55wgSULyvMk8vgwDQOw1Gz9iH6z6Tc7t4B0GovG1eW64hjOAuEzHdhdAgLTfQKCB85f4k
 exwT+Wc+sQjPs7qs5sZOtr5h9FVmCzQ3bwD4k3S/8dxlOkuow9NPokNANUbeyrtu4EgY6V+Exb2O
 A1ITNGvwOY3FjSGw5oI9IzrXyDJJzPLTBmpfMtJQGgVuQ+U02SPPo2g2xL1oJabBCqKgbjQQov1x
 3kkf90MDlmiJPpcHGXbuFvk37zVAdBiebATFqNF8zoKQEKnhrbT/BpjQudm6kakvx2R350539vOh
 lbPR848atRKsbAKG+N2w1DN8/gYVdeRalvgq04QodtLNDUREP6wgLRLOSV4BL+AKUV9gklzxnTPo
 tGnC+fZk8hzPDMCvSZBkuOj35e3ZgaZdxWobnwlGqaCSV1QKTXdaWadMyMiIlJg98EibABzazJRc
 Ws51bycsQ9V/mWF8yyXU9CDCgQldD1840BquqbSFp/Qae6doYwQsOtSBJ6w54zmqKTxrtIMqBS7s
 ZNrYGdRN6+VYdAEy8LTVWbbzrSFoEJHTX+N62M2vPcpUFwJeJ3SkZnmJQC0he6OXKtD8UGbNgWzJ
 1q5nNk514uGecWqIU0k8VplbYTcFPkwRyY5HfQDM/3iEJqCcY=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-USESPAMBG: true
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Cc: peter.maydell@linaro.org
Subject: [PATCH 0/4] target/arm: Fix missing MTE tag checks
Date: Thu, 31 Dec 2026 15:46:48 -0500
X-OQ-MSGID: <20261231204648.2082522-1-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=43.163.128.55;
 envelope-from=quintin.kong@foxmail.com; helo=xmbghk7.mail.qq.com
X-Spam_score_int: 49
X-Spam_score: 4.9
X-Spam_bar: ++++
X-Spam_report: (4.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_PBL=3.335, RCVD_IN_SBL_CSS=3.335, RCVD_IN_XBL=0.375,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes missing MTE tag checks for some loads and stores on
AArch64. SVE accesses and LDAPUR/STLUR can use a pointer with the wrong
tag, and QEMU does not report a fault.

The causes are different, so each one is fixed in a small patch. Patch 1
is only for user mode. Patches 2 and 3 are for both user mode and system
mode. Patch 4 adds a test.

With this series, the behavior matches the Arm manual, which requires a
tag check for each of these accesses, unless the base register is SP. I
tested it only with QEMU, not on a real processor with MTE.

Quintin Kong (4):
  target/arm: Check MTE tags for SVE accesses in user mode
  target/arm: Check the MTE tag of every SVE element
  target/arm: Check MTE tags for LDAPUR and STLUR
  tests/tcg/aarch64: Test MTE with SVE, LDAPUR and STLUR

 target/arm/tcg/sve_helper.c    | 13 +++++---
 target/arm/tcg/translate-a64.c |  4 +--
 tests/tcg/aarch64/meson.build  |  1 +
 tests/tcg/aarch64/mte-11.c     | 68 ++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 80 insertions(+), 6 deletions(-)
 create mode 100644 tests/tcg/aarch64/mte-11.c


