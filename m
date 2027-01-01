Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5537606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 21:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztykCYCU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjkU3-0002kf-3C; Fri, 01 Jan 2027 16:48:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sun4qemu@gmail.com>)
 id 1xjkU1-0002jS-DS
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 16:48:21 -0500
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <sun4qemu@gmail.com>)
 id 1xjkTz-0001Up-Fw
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 16:48:21 -0500
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-c5678b92ac1so1033225766b.0
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 13:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798840098; x=1799444898; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+aZcxt40zU3WSvcS6LRRYoD74Enfn9RPsn6iHDNj0Eo=;
 b=ztykCYCUufRdfCd/fmcWSTkFuq5b2n6wZZjAL8e5f/JjAaloRuaTIvgSim+ijtBkMv
 8V/h3Hh36zpwQcv4DKVNvnKTjZXuMzdrIv7N/KpAlCo9fK2OtIaHBLalTf4O7WvqYgC+
 uNPFZ2Eoy9fQQcUMCsZQJafM2+8CtZLRVMvrnYyBEo/EevvoLQr283ndZhWxEpddQzJU
 B2zSgpcCk/ewwSiKRmiVC9NHrwFvXriR05b7qXe0BaXZTJjpZbJTeIiXjwl3bl+jztZp
 7IPva5G5FQ5IRd6Do7MkY+rgf5x+6EQMArwJizPjWmkFJQuySybt9IdIQJptcazn2NuB
 BT+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798840098; x=1799444898;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+aZcxt40zU3WSvcS6LRRYoD74Enfn9RPsn6iHDNj0Eo=;
 b=iG6+xQ9YRt+aylzaL7YhZGs75QRARkiYi7SvMVc0PkAA5rmm+DtfZvLK3ElTOiOR4c
 uFd673g0/XLwDc96EJCgBsikfeOUGAVARjaT92oVyflvOCzbP7jnKECs3NpnSX/kUIT/
 e7ZU6W1+q47iIsHEOizwmmq4CGuy+wTRSDd5hoRuKR4oIn7wyZS6DMrqpCgaPyrSCMYp
 ZWl0oAw7I8m1BK/yCn/IETEMd9C39TkA1d3PAy18Zu+RGsipxHGbCosXf1kdFE3pQd6v
 ogELKBQqNhP5ptDXXkaGXiKn5t+0sYSnXivVMnHggMKpptWrBD740Bx84unzZMqHvnpX
 eJMQ==
X-Gm-Message-State: AB4q+uEDmMuPsnh77IP/I6ZeBJ9NZQ5xAF6adWUDFYuMAOqMgu5PHE9O
 S3TTMs5K4cahrglvRl+IMr1DaHlRvcqBl1Ds64p9ZZ6RP05swL+a0lHsueskUg4N
X-Gm-Gg: AZFdTZcRLYILtQAWeR7sI8b6yTPxhHIdh+YxU0Pnde73miwB/d/ptiFxb1xKi4Q41+o
 QrTSZshNf5Ltw6V7XhQYBJvUovZu/6Hcf1cslxlxE7CgjeCGLvs1ZxgZg+XYsKep8DHB/nvCKJ6
 xbQybV5X0g4NFqoN47V+eFGVJ6zUGr77NcMmSTViOOfhyJKSBJvP5I3n526GnWOSN842K3d/vxV
 gkshHLX8fEtoHhdBJ9IHdWcdM1e5SQrEF92YO+lKmjlUrO/qxi3YsgjDKKwn3pTIdAb64JfmQCi
 zMUcfH77u//nUoLPjPTZShgfo+8ymuL0UK29Rxb7Tvnt3WL0JOS2EdQDs41LymYdD/ZHpJVcawz
 rm80WJToXXvxK3zTx9CKLouQkf93EpIovh7dn2CoC6z2ONilVVv+Tem70/8Wq8Q6JllYGwPSdIZ
 SDN9qgh3HQ5SxFinl/2msA3yR9zVFFtfwcm4avcnVljRfqKZ91DZfiv7r3VgoNZ8Ac+07rshcc9
 MybvTOFY2aNJfJttOrmUOMtRUcD+tncaFxQDz7wxuDiOlBRudvS5ns/yBA+zfjiaEeui2jMBZCr
 p5Pu2V7cX6J5ZIWIF+sDfvXYE8iVvGpXulCIuSf1feLn/oBWMn1BoO2S6NSyWAMrvXRsCG7+lyt
 eS0SS/o5hV7A6BTVFdzNnNzPUbL6gPimgZSG2Lw==
X-Received: by 2002:a17:907:3f28:b0:c59:9748:a2c1 with SMTP id
 a640c23a62f3a-c59ea8016c7mr1900588366b.10.1798840097820; 
 Fri, 01 Jan 2027 13:48:17 -0800 (PST)
Received: from vmbox.lan (088156177242.warszawa.vectranet.pl. [88.156.177.242])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a440385sm1228930166b.11.2027.01.01.13.48.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 13:48:16 -0800 (PST)
From: Dmitry Pimenov <sun4qemu@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, jsnow@redhat.com, den@openvz.org,
 mark.cave-ayland@ilande.co.uk, richard.henderson@linaro.org,
 balaton@eik.bme.hu, Dmitry Pimenov <sun4qemu@gmail.com>
Subject: [PATCH 2/2] hw/ide/cmd646: keep interrupt status while the channel is
 blocked
Date: Fri,  1 Jan 2027 22:47:21 +0100
Message-ID: <20270101214721.1143224-3-sun4qemu@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101214721.1143224-1-sun4qemu@gmail.com>
References: <20270101214721.1143224-1-sun4qemu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::636;
 envelope-from=sun4qemu@gmail.com; helo=mail-ej1-x636.google.com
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

ATA/ATAPI-7 Volume 2, section 8.2.9, says about the interrupt line of
the drive (INTRQ): "When asserted, this signal shall be negated by the
device within 400 ns of the negation of DIOR- that reads the Status
register to clear Interrupt Pending." This is the drive-side view.

MRDMODE is the controller-side view: its interrupt status bits [2-3] are
cleared by writing 1 to them ("Write 1 to clear this bit", PCI646U2 Chip
Specification [1], p. 22). Currently QEMU clears bits [2-3] even when
the channel is blocked by bits [4-5].

The closed-source uata(7D) driver of Solaris 10, which supports the
CMD646U, depends on this bit. The driver sets MRDMODE[4] or [5] (writes
0x10 or 0x20 to BAR4+1) to block the interrupt of its channel and issues
the ATA command SET FEATURES. Then it reads the Status register and
polls CFR[2] or ARTTIM23[4], which mirror MRDMODE[2] and MRDMODE[3],
waiting for the interrupt to appear. But cmd646_set_irq() has already
cleared this bit, so the driver reports "Interrupt not seen after
set_features" and the disk is not attached.

Do not clear the status bit while the channel is blocked. The chip
manuals of 1997 (PCI0646U [2], p. 15) and 2000 (PCI-648, p. 7-16, and
PCI-649, p. 6-16) say that blocking a channel "does not affect the
function of bit 2", but for some reason the manual in between, of 1999
(PCI646U2 [1], p. 22), does not say this explicitly.

Nothing changes when the channel is not blocked: the bit is still
cleared together with INTRQ in QEMU. This makes sense because
cmd646_set_irq() then calls cmd646_update_irq(), and the PCI interrupt
follows this bit. The patch keeps Linux and OpenBSD working and lets the
uata(7D) driver of Solaris 10 attach the disk on sun4u.

[1] PCI646U2, 1999:
https://theretroweb.com/chip/documentation/pci0646u2specr030399-64207746b2f43606886654.pdf
[2] PCI0646U, 1997:
https://theretroweb.com/chip/documentation/pci0646u-rev0-9-645664df4daa4179729169.pdf

AI-used-for: code
Signed-off-by: Dmitry Pimenov <sun4qemu@gmail.com>
---
 hw/ide/cmd646.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/hw/ide/cmd646.c b/hw/ide/cmd646.c
index 3c93c0d06e..b014539491 100644
--- a/hw/ide/cmd646.c
+++ b/hw/ide/cmd646.c
@@ -198,12 +198,14 @@ static void cmd646_set_irq(void *opaque, int channel, int level)
 {
     PCIIDEState *d = opaque;
     PCIDevice *pd = PCI_DEVICE(d);
-    int irq_mask;
+    int irq_mask, blk_mask;
 
     irq_mask = MRDMODE_INTR_CH0 << channel;
+    blk_mask = MRDMODE_BLK_CH0 << channel;
     if (level) {
         pd->config[MRDMODE] |= irq_mask;
-    } else {
+    } else if (!(pd->config[MRDMODE] & blk_mask)) {
+        /* while the channel is blocked only the guest clears the status */
         pd->config[MRDMODE] &= ~irq_mask;
     }
     cmd646_update_dma_interrupts(pd);
-- 
2.43.0


