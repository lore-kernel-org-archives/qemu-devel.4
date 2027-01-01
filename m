Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78A4606A684
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 21:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wtz6SJpH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjkTy-0002iI-22; Fri, 01 Jan 2027 16:48:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sun4qemu@gmail.com>)
 id 1xjkTv-0002hg-7q
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 16:48:15 -0500
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <sun4qemu@gmail.com>)
 id 1xjkTs-0008Vp-W1
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 16:48:14 -0500
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c5552e47aa3so1176797566b.3
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 13:48:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798840089; x=1799444889; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Qbb95Yu8GVeNVVorUhcT/KbA74VtBRs4MZHNGbpPhk8=;
 b=wtz6SJpHlEabLxVtTAlCGY/vLp+kFiidP2PjoO60lct5XdUkA8vV8abRz3LHPnXgMd
 S9Lkv/Z+vZXO1lUK6KDdUT8y96w+eFrxDdkTRgmk3TwnERAtp2eOBBKOXHI4gpSV7rz3
 Zyd8R1aH2M6uGzjIPdfSQT3ngLpAR8wDLQmUgSzqJrd8b5aJ4lCZP6lCnJPcL633wFMc
 vOunjLrDYs04mDDVkg34sE3+shtuX5pmy7JtTMneDMhYjyR0RgKP8FJ7z1oq2nUsvD26
 Cw+I/Ffsnlv+1IR6bRFVr2zcZwP1EBg735mST4PguX2A/MOM2jfDKldXBGYBkZBG2DCi
 EqkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798840089; x=1799444889;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qbb95Yu8GVeNVVorUhcT/KbA74VtBRs4MZHNGbpPhk8=;
 b=M/ysb8Yp25sQ5lJ8nLYdo6OLztdBUSog0pOT5KBPJTAr8mTR5THhmhtImQvX3/+vfq
 YLw9oWma+cLPxHTSIcyiZR3hQqyaf89XOCMScUji9S4JjjbSFyvTWE42Pn3mJw7PJXJJ
 GKjje2xruNEJXAOo9dv7NkLlL8CLbcpt8LTudKSJhlIooRwLk6Y0+5aHxUJg01cIcjcK
 J/spQw1nnANMcJFVK4Q+G5G4qOG2a7M9FFOupJbID7pz2TQr05to/FdvuaBzORJrBLFM
 +yZsSdDB4S2OGzFdalKl4ZJ2EKJJxcquB6sWEtVjeqWjOaOO8AFJ2E9gVJqf9vBAmHhq
 gVbg==
X-Gm-Message-State: AB4q+uE6ScoFBKfsDzJWjRp6vqjSeW3UR/lCXhXQtg7I2mDDLYncA/Uu
 D+PZbALbOwuQaaFZs3ZlZT3H7R8hH5XwSr68fij9XxUGRWz9Bb0U5grN1zeWJpFP
X-Gm-Gg: AZFdTZe0hYARppBBkxY0PwTJ+Zj6MDTcIZ6ERJZwbw2SzS8pDp6eLJ2XbKbO6Gu8ohG
 BRpUaQgfOAct+V1BlVK2SXS0mEHqIpKr8To+RZAIHqS70tLnbcMEQq1DsuvLED+LhYHtrnYlmqs
 ZZjdUK+1TBEuHYm02UC7uBmuSyyZRORx0bLS1DpN5XXoo0rRRCdrNZNDEdMwfD1Y9YYGfHlBg7c
 F7RmX3lbLwPzmHI8YM30gKTh3WlqCZF7p9i00tQHVmDD6GhRuWbVUdYpPfBVF/nDTnE9p/lfkQW
 oT8X3NPtjMQEBr6gc+FlkKHQSRuk0dhn9qNc0vu90CG5k2L8LOGcu5oUFFR/kOc38PYUeT2BSYT
 SsCdAWHfKyCJew3/K24anMwwyj5FDQ5ADzv9dh+4sNJL3hHE/5xrjVH5Akt15m+1SP6tcaNCp/p
 oC8PyNtqjRajwKzmWTTg2YCaxcJgqYQ5CPEDz7uAYL8DYPkSLRH5kzW+M0+VtnU9Wl4AyTk8V3g
 gj8tHbumQO7Xb0+Hkuj5FCSf9Nda1q1JlD7YsBSAqm8fv3HqfpZ8cLsWO7mbq+R/R5PR4i0RHos
 n2oreS6hAi8pOH10v5ZdAfD2HOVkyB+vW2G2mkVRHGKVTRVFdtFlXGgkKMN7jHosdZt1HR4iRCe
 oTHuPJBoMbP647pVp2x92NkORmt0UvDJuoSi5MA==
X-Received: by 2002:a17:907:7b91:b0:c52:5165:9f15 with SMTP id
 a640c23a62f3a-c59ea829f14mr1930067466b.33.1798840089307; 
 Fri, 01 Jan 2027 13:48:09 -0800 (PST)
Received: from vmbox.lan (088156177242.warszawa.vectranet.pl. [88.156.177.242])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a440385sm1228930166b.11.2027.01.01.13.48.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 13:48:08 -0800 (PST)
From: Dmitry Pimenov <sun4qemu@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, jsnow@redhat.com, den@openvz.org,
 mark.cave-ayland@ilande.co.uk, richard.henderson@linaro.org,
 balaton@eik.bme.hu, Dmitry Pimenov <sun4qemu@gmail.com>
Subject: [PATCH 0/2] hw/ide/cmd646: fix interrupt status handling for Solaris
 10 guests
Date: Fri,  1 Jan 2027 22:47:19 +0100
Message-ID: <20270101214721.1143224-1-sun4qemu@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=sun4qemu@gmail.com; helo=mail-ej1-x635.google.com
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series is based on the investigation in the 2020 thread:

Link: https://lists.gnu.org/archive/html/qemu-devel/2020-02/msg06202.html

These two patches fix the handling of the CMD646 interrupt status bits.
Currently, the closed-source uata(7D) driver in Solaris 10 (sun4u)
fails to initialize the disk with
"Interrupt not seen after set_features".

During initialization the guest blocks the interrupt of the channel
through bits [4-5] of MRDMODE and requests SET FEATURES (0xef). Then it
reads the Status register of the drive and polls CFR (0x50) in a loop,
waiting for the interrupt status bit to be raised, but QEMU has already
cleared this bit (0x4 -> 0x0). Here are excerpts from the QEMU traces
before and after the patches:

https://unix0cc.github.io/md-artefacts/sun4u-3072__sol-10-u11-dvd__qemu-a8576ec53c__cmd646-before-patch__ide-trace.txt
https://unix0cc.github.io/md-artefacts/sun4u-3072__sol-10-u11-dvd__qemu-a8576ec53c__cmd646-after-patch__ide-trace.txt

Currently QEMU clears the status bits MRDMODE[2-3] ([2] is mirrored in
CFR[2], [3] in ARTTIM23[4]) even when the channel is blocked by
MRDMODE[4-5]. Three manuals, CMD646U (1997), CMD648 and CMD649 (2000),
clearly say that bits [4-5] do not affect bits [2-3]. Surprisingly, this
description is missing in the manual of the CMD646U2 (1999), the chip
that is modelled by QEMU.

CMD646U (used on the original Sun Ultra 5/10 "Darwin" board), 1997, p. 15:
https://theretroweb.com/chip/documentation/pci0646u-rev0-9-645664df4daa4179729169.pdf
CMD646U2 (QEMU), 1999, p. 22:
https://theretroweb.com/chip/documentation/pci0646u2specr030399-64207746b2f43606886654.pdf
CMD648, 2000, p. 7-16:
https://gkernel.sourceforge.net/specs/sii/SiI648-DS-0065.pdf.bz2
CMD649, 2000, p. 6-16:
https://theretroweb.com/chip/documentation/sii649-ds-0066-642077647f49e529155734.pdf

Patch 1 aligns the handling of bits [2-3] and [4-5] of MRDMODE in the
two places where it can be written: 71h in PCI config space and BAR4+1.
With patch 2 QEMU doesn't clear bits [2-3] while the channel is blocked.

Tested with QEMU a8576ec53c (v11.2.0-562) on sun4u: Solaris 10u11
(1/13), Debian 13 and OpenBSD 7.8, also on alpha (clipper): NetBSD 11.0
and Debian 5 with the obsolete cmd64x driver.

Console logs of Solaris 10 1/13 on sun4u (-m 3G), QEMU a8576ec53c,
before and after the patches:

https://unix0cc.github.io/md-artefacts/sun4u-3072__sol-10-u11-dvd__stock-a8576ec53c__uata-FAIL.txt
https://unix0cc.github.io/md-artefacts/sun4u-3072__sol-10-u11-dvd__stock-a8576ec53c-cmd646-series__uata-OK.txt

Console logs of NetBSD 11.0 and Debian 5 on alpha (clipper), same QEMU,
before and after the patches:

https://unix0cc.github.io/md-artefacts/alpha-clipper__netbsd-11.0__qemu-a8576ec53c__cmd646-before-patch.txt
https://unix0cc.github.io/md-artefacts/alpha-clipper__netbsd-11.0__qemu-a8576ec53c__cmd646-after-patch.txt
https://unix0cc.github.io/md-artefacts/alpha-clipper__debian-5__qemu-a8576ec53c__cmd646-before-patch.txt
https://unix0cc.github.io/md-artefacts/alpha-clipper__debian-5__qemu-a8576ec53c__cmd646-after-patch.txt

Dmitry Pimenov (2):
  hw/ide/cmd646: make MRDMODE behave the same at both addresses
  hw/ide/cmd646: keep interrupt status while the channel is blocked

 hw/ide/cmd646.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)


base-commit: a8576ec53c3204c6335270e7b71270da272bf56a
-- 
2.43.0


