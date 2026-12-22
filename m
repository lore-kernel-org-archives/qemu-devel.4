Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2608E606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 03:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=bPHW5MhU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfqeN-0008Vn-RW; Mon, 21 Dec 2026 22:34:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xfqeM-0008VW-59
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 22:34:54 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xfqeJ-0002Dg-Rb
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 22:34:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797910483; bh=qsn/pCQgrP2llAosjo+KSE6TwolQ88Is0sugc6FF4Cg=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=bPHW5MhUiVyvBQqu86VTfG7aCppOVZcSAd+5vMHh1JYXgqEF/zIMS/wjq2mldWgCN
 Pfoc1OdDMF5U8TosrwB0EmTXnhyQcQDo5VmtRQYJIiGrrXPdSiJEq/njZdMSEfggLA
 kLECg7dpKkgpc1HcumXLqAhClF8lnbg1xEzZQGVQ=
Received: by be1-3.in.mailobj.net [192.168.91.13] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 22 Dec 2026 04:34:43 +0100 (CET)
X-EA-Auth: jgqgiGuWoMnJq5g2utRkwds8YaozX7mHfdtruqCQn+gwT0M1vuJ78Z4/JSd8bhd4thiHpvEZ1S2Gn/cTBPdIie9HyxAvhgoT
Message-ID: <909d0b36-5844-4666-93d2-dbd98932ec10@mailo.com>
Date: Tue, 22 Dec 2026 04:34:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/12] hw/misc/qup-geni-se: add TX DMA
Content-Language: en-US
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Laurent Vivier <lvivier@redhat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Fabiano Rosas <farosas@suse.de>
References: <20261218022707.3571607-1-brian.cain@oss.qualcomm.com>
 <20261218022707.3571607-8-brian.cain@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <20261218022707.3571607-8-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=213.182.54.15; envelope-from=philmd@mailo.com;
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
> A large transfer yields to the main loop rather than holding the BQL
> for its whole length.
> 
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>   include/hw/misc/qup-geni-se-internal.h |  11 ++
>   hw/char/qup-geni-uart.c                | 156 +++++++++++++++++++++++++
>   hw/misc/qup-geni-se.c                  |  35 ++++++
>   3 files changed, 202 insertions(+)


> +/*
> + * Plan the next chunk of TX DMA.  Guest memory may map this device, so the
> + * caller performs the access and then re-checks the state.
> + */
> +static bool qup_dma_tx_plan(QupGeniSeState *s, hwaddr *addr, size_t *count)
> +{
> +    QupGeniSeRegs *r = &s->regs;
> +    QupGeniUartRegs *u = &s->uart.regs;
> +    QupGeniSeDma *dma = &r->dma_tx;
> +    uint32_t len = MIN(dma->len, u->tx_trans_len);
> +    hwaddr base;
> +    size_t n;
> +
> +    if (!qup_tx_dma_running(s)) {
> +        return false;
> +    }
> +    if (dma->done >= len) {
> +        qup_geni_se_dma_finish(dma, true);
> +        if (u->tx_remaining == 0) {
> +            u->tx_enabled = false;
> +            qup_geni_se_m_cmd_done(r, M_CMD_DONE);
> +        }
> +        return false;
> +    }
> +
> +    n = MIN(len - dma->done, DMA_CHUNK_SIZE);
> +    if ((u->loopback_cfg & 1) && u->rx_enabled) {
> +        if (!r->dma_rx.armed) {
> +            return false;
> +        }
> +        n = MIN(n, r->dma_rx.len);
> +    }
> +    base = qup_geni_se_dma_addr(dma);
> +    if (base + dma->done < base) {
> +        qup_geni_se_dma_finish(dma, false);
> +        return false;
> +    }
> +    if (n == 0) {
> +        return false;
> +    }
> +    *addr = base + dma->done;
> +    *count = n;
> +    return true;
> +}
> +
> +static void qup_run_dma_tx_chunks(QupGeniSeState *s)
> +{
> +    QupGeniSeRegs *r = &s->regs;
> +    QupGeniUartRegs *u = &s->uart.regs;
> +    QupGeniSeDma *dma = &r->dma_tx;
> +    uint8_t buf[DMA_CHUNK_SIZE];
> +    uint32_t budget = DMA_TX_CHUNKS_PER_RUN;
> +
> +    for (;;) {
> +        hwaddr addr;
> +        size_t count;
> +        size_t sent;
> +        bool ok;
> +
> +        if (budget == 0) {
> +            /*
> +             * Resume from the main loop.  Without a source to wake us keep
> +             * going rather than stall the transfer.
> +             */
> +            if (qup_arm_tx_watch(s)) {
> +                break;
> +            }
> +            budget = DMA_TX_CHUNKS_PER_RUN;
> +        }
> +        budget--;
> +
> +        if (!qup_dma_tx_plan(s, &addr, &count)) {
> +            break;
> +        }
> +        ok = qup_geni_se_dma_read(s, addr, buf, count);
> +
> +        if (!qup_tx_dma_running(s)) {
> +            break;
> +        }
> +        if (!ok) {
> +            qup_geni_se_dma_finish(dma, false);
> +            break;
> +        }
> +
> +        if (u->loopback_cfg & 1) {
> +            if (u->rx_enabled && r->dma_rx.armed) {
> +                qup_dma_rx_deliver(s, buf, count);
> +            }
> +            sent = count;
> +        } else {
> +            int ret;
> +
> +            /* Bytes the FIFO could not hand to the backend go first */
> +            if (u->tx_pending_len > 0) {
> +                qup_tx_flush(s);
> +                if (u->tx_pending_len > 0) {
> +                    if (qup_arm_tx_watch(s)) {
> +                        break;
> +                    }
> +                    u->tx_pending_len = 0;
> +                    qup_uart_latch_irqs(s);
> +                }
> +            }
> +            ret = qup_chr_write(s, buf, count);
> +            if (ret == 0) {
> +                /*
> +                 * No backend: discard the rest without reading guest
> +                 * memory, as there is no source to wake us either.
> +                 */
> +                uint32_t len = MIN(dma->len, u->tx_trans_len);
> +
> +                sent = len > dma->done ? len - dma->done : 0;
> +            } else if (ret > 0) {
> +                sent = ret;
> +            } else if (ret == -EAGAIN) {
> +                if (qup_arm_tx_watch(s)) {
> +                    break;
> +                }
> +                qemu_log_mask(LOG_UNIMP,
> +                              "QUP GENI UART: backend cannot report "
> +                              "writability, dropping %zu bytes of TX DMA "
> +                              "data\n", count);
> +                sent = count;
> +            } else {
> +                sent = count;
> +            }
> +        }
> +        dma->done = MIN((uint64_t)dma->done + sent, UINT32_MAX);
> +        u->tx_remaining -= MIN(u->tx_remaining, sent);
> +    }
> +}
> +
> +static void qup_uart_run(QupGeniSeState *s)
> +{
> +    qup_geni_se_run_dma(s, qup_run_dma_tx_chunks);
> +}

Consider QEMUSGList (see qemu_sglist_init in "system/dma.h"),
but no objection.




