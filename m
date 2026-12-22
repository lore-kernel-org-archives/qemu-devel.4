Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEDF2606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 03:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=Tte741P6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfqYF-0006yO-OJ; Mon, 21 Dec 2026 22:28:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xfqXk-0006wL-0w
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 22:28:07 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xfqXi-0000g1-FJ
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 22:28:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797910078; bh=ZUEa3oS9kLeTTY2aqpehG7PY+r72xuluSikLl50QhSQ=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=Tte741P6NjWGoUkC4jFPRxVKlV4ya4t+frkmGDtnjoeyDHy4qk3vM88Zb7YxXIB36
 4zJ45Hke8dswxmWoMojZUXSFl/p8vJzePo7c9NhNnFjXtnuJbN6vQao+NG/mV1sKjZ
 rrfgnrHeOJVDgn8AXmloCFio1wUeEfohlOZxXXMs=
Received: by be1-7.in.mailobj.net [192.168.91.17] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 22 Dec 2026 04:27:58 +0100 (CET)
X-EA-Auth: tM18cRJNfkTM+b4ieldrbuB5DH7PA63lExxjXMrd3krzan9JBkDoVqNSBCjnzc++ldaK1MJrUpWNN8/fTdgj2ywkGpnTFBhz
Message-ID: <f01dcfcc-05ca-4eef-b33a-8129bb07201a@mailo.com>
Date: Tue, 22 Dec 2026 04:27:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 05/12] hw/char/qup-geni-uart: add UART loopback
Content-Language: en-US
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Laurent Vivier <lvivier@redhat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Fabiano Rosas <farosas@suse.de>
References: <20261218022707.3571607-1-brian.cain@oss.qualcomm.com>
 <20261218022707.3571607-6-brian.cain@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <20261218022707.3571607-6-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=213.182.54.12; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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

On 18/12/26 03:27, Brian Cain wrote:
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>   include/hw/misc/qup-geni-se-internal.h |  1 +
>   hw/char/qup-geni-uart.c                | 30 +++++++++++++++++++++++++-
>   2 files changed, 30 insertions(+), 1 deletion(-)


> diff --git a/hw/char/qup-geni-uart.c b/hw/char/qup-geni-uart.c
> index 27dba71c3b1..da5ec1d93d2 100644
> --- a/hw/char/qup-geni-uart.c
> +++ b/hw/char/qup-geni-uart.c
> @@ -12,6 +12,7 @@
>   #include "hw/misc/qup-geni-se-internal.h"
>   
>   /* UART specific registers */
> +#define SE_UART_LOOPBACK_CFG            0x22c
>   #define SE_UART_IO_MACRO_CTRL           0x240
>   #define SE_UART_TX_TRANS_CFG            0x25c
>   #define SE_UART_TX_WORD_LEN             0x268

Please define SE_UART_LOOPBACK_CFG bit 0 and use the definition.

> @@ -332,7 +339,22 @@ static void qup_uart_tx_fifo_write(QupGeniSeState *s, uint32_t word)
>   
>       stl_le_p(tx_data, word);
>       len = MIN(u->tx_remaining, BYTES_PER_FIFO_WORD);
> -    qup_tx_send(s, tx_data, len);
> +    if (u->loopback_cfg & 1) {
> +        bool pushed = false;
> +
> +        for (uint32_t i = 0; i < len && u->rx_enabled; i++) {
> +            if (!qup_geni_se_rx_push_byte(r, tx_data[i])) {
> +                r->geni_s_irq_status |= S_RX_FIFO_WR_ERR;
> +                break;
> +            }
> +            pushed = true;
> +        }
> +        if (pushed) {
> +            qup_rx_data_pushed(r);
> +        }
> +    } else {
> +        qup_tx_send(s, tx_data, len);
> +    }
>       u->tx_remaining -= len;
>       qup_uart_latch_irqs(s);
>       if (u->tx_remaining == 0) {
> @@ -396,6 +418,9 @@ static int qup_can_receive(void *opaque)
>       QupGeniSeState *s = opaque;
>       QupGeniSeRegs *r = &s->regs;
>   
> +    if (s->uart.regs.loopback_cfg & 1) {
> +        return 0;
> +    }
>       if (!s->uart.regs.rx_enabled) {
>           return 0;
>       }
> @@ -412,6 +437,9 @@ static void qup_receive(void *opaque, const uint8_t *buf, int size)
>       if (!s->uart.regs.rx_enabled) {
>           return;
>       }
> +    if (s->uart.regs.loopback_cfg & 1) {
> +        return;
> +    }
>   
>       for (int i = 0; i < size; i++) {
>           if (!qup_geni_se_rx_push_byte(r, buf[i])) {




