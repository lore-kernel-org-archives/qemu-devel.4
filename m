Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED395606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 13:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=FdS06Vpk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiB9P-0006Te-7p; Mon, 28 Dec 2026 08:52:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiB9K-0006T2-Vl
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 08:52:31 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiB9I-0001io-PR
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 08:52:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798465936; bh=KMteFta3HNl9dmAFoVED4Bs46HuAHjQqG5MsmeoOCj4=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=FdS06VpkAHRc0mlEqH2DTfaRxzY4grQhYyHPqX5rK6qyt8OW/xXpMnIBk/OpyBpSP
 yu66TmwhHHHUPJHFkJh70FxhnZi9jhgkCJLQFjr6ujJuOD8sjb2Yw6RDKhVWiJJ1ho
 hpyMQwMuzW+awV1+bD1WdVaCUJUaZZqS6Qj7lgS8=
Received: by be1-8.in.mailobj.net [192.168.91.18] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 28 Dec 2026 14:52:16 +0100 (CET)
X-EA-Auth: a0Nhc4Fl+5m43AWoewhPeh/ZB8ISHtpeRomwfGaRDrqoZHdz+7mXghETpC2DPxMe10UW9LAXeaqWxYYgWPJYXFDgoOf6EbOa
Message-ID: <7ae6eca0-d4c2-48c4-84b3-e8b30c47b151@mailo.com>
Date: Mon, 28 Dec 2026 14:52:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/pci-host/sabre: do not overwrite an active interrupt
 request
Content-Language: en-US
To: Brad Smith <brad@comstyle.com>, qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>
References: <azJV5_ddJrWT8ZA1@humpty.home.comstyle.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <azJV5_ddJrWT8ZA1@humpty.home.comstyle.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.8; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 28/12/26 13:28, Brad Smith wrote:
> pci_sabre_set_irq() can overwrite irq_request for a PCI slot while an
> earlier interrupt is still active. If the CPU has not taken the earlier
> interrupt, the new request is lost, and clearing the earlier request is
> ignored.
> 
> Once the active request is cleared, sabre_check_irqs() delivers the
> pending interrupt. Apply the active-request check already used by the
> OBIO branch to PCI slot interrupts.

Per hw/sparc64/sparc64.c:55, "clearing the earlier request is ignored"
so the core drops a raise while busy, thus the overwrite loses the
request.

Per 805-0087.pdf referenced in this file header, Section 11.8.3, the
I/O must not send another interrupt while the vector register is busy,
so holding the new request matches the hardware.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Rewording the 2nd chapter:

     Hold the new request while irq_request is active, as the
     OBIO branch does. Once the active request is cleared,
     sabre_check_irqs() delivers the held interrupt, since
     pci_irq_in keeps the line level.

> Commit 9625036d14bd ("sparc64: fix loosing interrupts") added this check
> for OBIO only.
> 
> Fixes: 9625036d14 ("sparc64: fix loosing interrupts")
> Signed-off-by: Brad Smith <brad@comstyle.com>
> ---
>   hw/pci-host/sabre.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/pci-host/sabre.c b/hw/pci-host/sabre.c
> index cd2328ad53fb6..b8c73a8876cdc 100644
> --- a/hw/pci-host/sabre.c
> +++ b/hw/pci-host/sabre.c
> @@ -308,7 +308,8 @@ static void pci_sabre_set_irq(void *opaque, int irq_num, int level)
>       if (irq_num < 32) {
>           if (level) {
>               s->pci_irq_in |= 1ULL << irq_num;
> -            if (s->pci_irq_map[irq_num >> 2] & PBM_PCI_IMR_ENABLED) {
> +            if ((s->irq_request == NO_IRQ_REQUEST)
> +                && (s->pci_irq_map[irq_num >> 2] & PBM_PCI_IMR_ENABLED)) {
>                   sabre_set_request(s, irq_num);
>               }
>           } else {
> 




