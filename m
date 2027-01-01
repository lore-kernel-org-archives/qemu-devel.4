Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A7F606A683
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 21:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gh5YIFga
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjkTz-0002ir-7P; Fri, 01 Jan 2027 16:48:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sun4qemu@gmail.com>)
 id 1xjkTy-0002iU-HA
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 16:48:18 -0500
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <sun4qemu@gmail.com>)
 id 1xjkTv-0000rN-J4
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 16:48:18 -0500
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-6c2a323e1cbso14174090a12.1
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 13:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798840094; x=1799444894; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0+iXlE5NzCSa9QfUgieM2JDUKERftggkEYpbwiNFkJY=;
 b=gh5YIFgaEuv9yr6tGwdyGixYoAYNm3TKpfUfdj1hPcuZP/qlmMw4dQb6wkXvmF/sTz
 JZTma0flpQ3GBcYKxostW2QZsdtkgMlEK4CUc8HRPSZbCUKwlDj5ykcv8aZWKfLgmEdg
 z1NwtURHp9mRTnP24NmGsLU4L3A8jQ+Bxzd3hpe02xw+3A1SIfza+Gje5Vii1pyga4j8
 7Ff8R7CEHziCB4QqrpTW0kx1uojWHU2mwKThsWM2Eo6/F0qamzmA3T17GV1zEZdqKj+8
 7t5JX5xW6f8JPY2GXZjHMnMwdt99rEeWsSYgIMpsbNUeNxFo2MMfsqioocZESnHgV36k
 suvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798840094; x=1799444894;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0+iXlE5NzCSa9QfUgieM2JDUKERftggkEYpbwiNFkJY=;
 b=koMdZFbGAF4MYSxt3fvcl4zDdbsVC577Toi6FV5BiXpwAO9N7SHpU4ICHTjnHw7jpR
 rb1yR7wqmM4mSSQlKp90x+jnqN7//AJd9do16/z/+IuEqAK2w3oz5mcGw2ABHDEvrCRH
 ClcTFIr6/RdXTD362M4nCtc/GuJirIHU3HXqbYGwyMWg7rAECr/Tw2Fzd5W7UXPEkgy5
 6n8y8HRkHDcdscdSskBmrVfuOAVRqjc150zy+tBAiheOsBHUicw+8p155jm66q0eZwyY
 5ekSNko9lpn5Cg595/7hI7d/QFNW9btJ7XpGq6A367JCDpazfFFIISZBMn9xs2RmQoLH
 8RbA==
X-Gm-Message-State: AB4q+uFwS1+KzqdA1Ua8G6OC2fKXn56JKEsHN5azV6tXtSiGda7OAKgX
 rGEYjUozH4fZ2LqWshmP1yP+ZqxmZV8U/Jp724N0ET6FYH/e9PgHFCKStawDYz9B
X-Gm-Gg: AZFdTZd9MiECO30l9OU8PdBkgUnHFmP0BA9PEjtouAm2ms2UtjyjvM+brcWEAPRSUZe
 Dj5DlCI+1sNUakeH+yxn+HuRwK4+AvpfAlftgAp8aHWxxRv0bImcLwzMmnVlvJ+YZM/xqAIpSSJ
 2J0wv4WdQjzHtGL0+oejNaKLUwot0ylKh8cakOg9gkRejWrd6RD+SLPDM0R8fGzHmBu771hddhg
 2S8wc87FnjCygvl1qKQePkGM7R/EjlDX8RohdT5E2c54YyL/foIZkHMuWCY7KrBTUb6oLKYu8dd
 Id4WA96PbfVx/sOuVLGTR1MqDLLxoEgXqBBVzd3Jy9I4prNcnjz4WXI5jfwTp3uLrBkjbU1draZ
 mtuDT5Z42tyYBtWrxzsVaG+pJWZdaVVxbxWiC+D+2chsDKj1r5XVZdTd4uorHFKX40Y/gYDxX+2
 SjLHpRzpxHhs/oOEPm0Rkpz5l7xG+iix1yCcyBAGCpZnuCNgdiGEzO+KYUM91PVMitEoFADDKlv
 X+iTQjzVZAaLvNOqYEjKm9QTVQvPr+v+dz4ENu7rBXo5myvRNK8aGOXPTApKcMyR7vk1mNyZxii
 ur0oHVCZb8s7yeqE87s2GXaALAp1XKeZsHzO5GHJDJS20XHsHj4Kh2pP+3ZGcsGh+eRWITGasdd
 WsQnXcL4Fd1G8eK34XYIs3lLAjFV5ZGPIsMvTsw==
X-Received: by 2002:a17:906:dc92:b0:c5a:95b1:8380 with SMTP id
 a640c23a62f3a-c5a95b18a39mr538788966b.25.1798840093797; 
 Fri, 01 Jan 2027 13:48:13 -0800 (PST)
Received: from vmbox.lan (088156177242.warszawa.vectranet.pl. [88.156.177.242])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a440385sm1228930166b.11.2027.01.01.13.48.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 13:48:12 -0800 (PST)
From: Dmitry Pimenov <sun4qemu@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, jsnow@redhat.com, den@openvz.org,
 mark.cave-ayland@ilande.co.uk, richard.henderson@linaro.org,
 balaton@eik.bme.hu, Dmitry Pimenov <sun4qemu@gmail.com>
Subject: [PATCH 1/2] hw/ide/cmd646: make MRDMODE behave the same at both
 addresses
Date: Fri,  1 Jan 2027 22:47:20 +0100
Message-ID: <20270101214721.1143224-2-sun4qemu@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101214721.1143224-1-sun4qemu@gmail.com>
References: <20270101214721.1143224-1-sun4qemu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::536;
 envelope-from=sun4qemu@gmail.com; helo=mail-ed1-x536.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

bmdma_write() handles only bits MRDMODE[4-5] (interrupt enable, 1 =
block) and ignores writes to bits [2-3] (interrupt status). A write to
the same register at 71h in PCI config space (the masks are set in
pci_cmd646_ide_realize()) does the opposite: it clears bits [2-3] but
ignores bits [4-5].

This is against the PCI646U2 PCI-IDE Chip Specification [1], p. 22:
MRDMODE is one register, accessible from both sides (71h and BAR4+1), so
writes at both should follow the same rules.

Clear bits [2-3] in bmdma_write() when the guest writes 1 to them, and
make bits [4-5] of MRDMODE writable in wmask.

This patch is needed for the next one (2/2), which keeps the status bits
MRDMODE[2-3] while the channel is blocked. Solaris 10 depends on that.

[1] PCI646U2, 1999:
https://theretroweb.com/chip/documentation/pci0646u2specr030399-64207746b2f43606886654.pdf

AI-used-for: code
Signed-off-by: Dmitry Pimenov <sun4qemu@gmail.com>
---
 hw/ide/cmd646.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/hw/ide/cmd646.c b/hw/ide/cmd646.c
index fdac78b7e0..3c93c0d06e 100644
--- a/hw/ide/cmd646.c
+++ b/hw/ide/cmd646.c
@@ -141,6 +141,8 @@ static void bmdma_write(void *opaque, hwaddr addr,
     case 1:
         pci_dev->config[MRDMODE] =
             (pci_dev->config[MRDMODE] & ~0x30) | (val & 0x30);
+        pci_dev->config[MRDMODE] &=
+            ~(val & (MRDMODE_INTR_CH0 | MRDMODE_INTR_CH1));
         cmd646_update_dma_interrupts(pci_dev);
         cmd646_update_irq(pci_dev);
         break;
@@ -267,7 +269,7 @@ static void pci_cmd646_ide_realize(PCIDevice *dev, Error **errp)
     dev->w1cmask[CFR] = CFR_INTR_CH0;
     dev->wmask[ARTTIM23] = 0x0;
     dev->w1cmask[ARTTIM23] = ARTTIM23_INTR_CH1;
-    dev->wmask[MRDMODE] = 0x0;
+    dev->wmask[MRDMODE] = MRDMODE_BLK_CH0 | MRDMODE_BLK_CH1;
     dev->w1cmask[MRDMODE] = MRDMODE_INTR_CH0 | MRDMODE_INTR_CH1;
 
     memory_region_init_io(&d->data_bar[0], OBJECT(d), &pci_ide_data_le_ops,
-- 
2.43.0


