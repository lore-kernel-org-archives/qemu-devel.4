Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369C1606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 00:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=comstyle.com header.i=@comstyle.com header.a=rsa-sha256 header.s=default header.b=b1Jgf8iZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiKvQ-0002Tj-63; Mon, 28 Dec 2026 19:18:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brad@comstyle.com>)
 id 1xiKvO-0002TQ-6y; Mon, 28 Dec 2026 19:18:46 -0500
Received: from speedy.comstyle.com ([2607:f938:3000:8::2]
 helo=mail.comstyle.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <brad@comstyle.com>)
 id 1xiKvM-0007tv-N3; Mon, 28 Dec 2026 19:18:45 -0500
Received: from mail.comstyle.com (localhost [127.0.0.1])
 by mail.comstyle.com (Postfix) with ESMTP id 4jyv2B5JMKz8PbP;
 Mon, 28 Dec 2026 19:18:42 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed; d=comstyle.com; h=date
 :from:to:cc:subject:message-id:mime-version:content-type
 :content-transfer-encoding; s=default; bh=xllSbeS+OHzaBXISnoETGn
 nNy6StatT6rwaj85aM/YI=; b=b1Jgf8iZCPkoQMCowDyfp3BLhIJmlgpIOHkFyf
 m3I/RSDjYoS+Ce2fQ7srqL/joJvvUX/gGrJePx3vAPH3UKi3wOxoDTeeDO9X3mSh
 sI+qlMAbKzh8GahrijVjclsIB7QZ32F32b+mPzGC65s6jK99CJlW3A6XPotizO3U
 c92Xw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=comstyle.com; h=date:from:to
 :cc:subject:message-id:mime-version:content-type
 :content-transfer-encoding; q=dns; s=default; b=O/baaLJM+EfbhCc/
 EQ+ziVHIDYC08XTRBjeRBm1avvs2/rgXiKWty4U1N1qT5J0v8Je8EWn/PdlQRV/e
 Kh2FFSrmUdyxBsmPWDlNOoRDV16nq/l+TxUpmPBl+AP5EM1s76KcNL6sFNI1OwMb
 6JKQvzxdfnK2IbTLXq8MFHR8Q4M=
Received: from humpty.home.comstyle.com (unknown
 [IPv6:2001:470:b050:3:d0c9:e309:c1a:10f9])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA512)
 (No client certificate requested) (Authenticated sender: brad)
 by mail.comstyle.com (Postfix) with ESMTPSA id 4jyv2B4hYHz8PbN;
 Mon, 28 Dec 2026 19:18:42 -0500 (EST)
Date: Mon, 28 Dec 2026 19:18:41 -0500
From: Brad Smith <brad@comstyle.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Philippe =?unknown-8bit?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-stable@nongnu.org
Subject: [PATCH v2] hw/pci-host/sabre: do not overwrite an active interrupt
 request
Message-ID: <azL8YbuECkTYGAy6@humpty.home.comstyle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=unknown-8bit
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f938:3000:8::2;
 envelope-from=brad@comstyle.com; helo=mail.comstyle.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pci_sabre_set_irq() can overwrite irq_request for a PCI slot while an
earlier interrupt is still active. If the CPU has not taken the earlier
interrupt, the new request is lost, and clearing the earlier request is
ignored.

Hold the new request while irq_request is active, as the OBIO branch
does. Once the active request is cleared, sabre_check_irqs() delivers
the held interrupt, since pci_irq_in keeps the line level.

Commit 9625036d14bd ("sparc64: fix loosing interrupts") added this check
for OBIO only.

Fixes: 9625036d14bd ("sparc64: fix loosing interrupts")
Signed-off-by: Brad Smith <brad@comstyle.com>
Cc: qemu-stable@nongnu.org
Reviewed-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>
---
v2: reworded second paragraph (Philippe)

 hw/pci-host/sabre.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/hw/pci-host/sabre.c b/hw/pci-host/sabre.c
index cd2328ad53fb6..b8c73a8876cdc 100644
--- a/hw/pci-host/sabre.c
+++ b/hw/pci-host/sabre.c
@@ -308,7 +308,8 @@ static void pci_sabre_set_irq(void *opaque, int irq_n=
um, int level)
     if (irq_num < 32) {
         if (level) {
             s->pci_irq_in |=3D 1ULL << irq_num;
-            if (s->pci_irq_map[irq_num >> 2] & PBM_PCI_IMR_ENABLED) {
+            if ((s->irq_request =3D=3D NO_IRQ_REQUEST)
+                && (s->pci_irq_map[irq_num >> 2] & PBM_PCI_IMR_ENABLED))=
 {
                 sabre_set_request(s, irq_num);
             }
         } else {

