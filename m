Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A216606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 03:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=b3HXrLjK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfqWK-0006EG-4J; Mon, 21 Dec 2026 22:26:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xfqWI-0006E4-3z
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 22:26:34 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xfqWG-0000GR-JN
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 22:26:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797909987; bh=Asf2+ROgA/7p5zB7sYGVYBza/MqrSHyaHdBAM80OkIU=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=b3HXrLjKJrUhkqR3pxT3MRt4d/WvImDJBTPb3ZKdHT2H69boMwS+n0BVJq6lqpRqq
 M96PZv2mnnLXKkxF5oeY47haMJAweOMBkXOt3+Wh/QAZMsl8lpHcbfnCXo4WsXz3Ts
 QKFr4Qx17KnBYeu7kjlgGNTRYSOu0uX2X2qk/N+8=
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 22 Dec 2026 04:26:26 +0100 (CET)
X-EA-Auth: OZpWo2Fvkr4z0UQZUXbBQhkoB8tSysaOlkKWrhvUnhbkS9su3mCxTTmoNJTNAaQnt3w1aufKcBpn4yB3yZufIY165HAaunmD
Message-ID: <158627e8-f719-4021-947f-52d418361eb8@mailo.com>
Date: Tue, 22 Dec 2026 04:26:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/12] hw/char/qup-geni-uart: add PIO receive
Content-Language: en-US
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Laurent Vivier <lvivier@redhat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Fabiano Rosas <farosas@suse.de>
References: <20261218022707.3571607-1-brian.cain@oss.qualcomm.com>
 <20261218022707.3571607-5-brian.cain@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <20261218022707.3571607-5-brian.cain@oss.qualcomm.com>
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

Hi Brian,

On 18/12/26 03:26, Brian Cain wrote:
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>   include/hw/misc/qup-geni-se-internal.h |  40 +++++++++
>   hw/char/qup-geni-uart.c                | 107 ++++++++++++++++++++++
>   hw/misc/qup-geni-se.c                  | 119 +++++++++++++++++++++++++
>   3 files changed, 266 insertions(+)


> +/*
> + * RX_LAST_BYTE_VALID can describe only the last FIFO word, so fill a
> + * partial word before appending another one.
> + */
> +bool qup_geni_se_rx_push_byte(QupGeniSeRegs *r, uint8_t byte)
> +{
> +    if (r->rx_last_byte_cnt > 0 && r->rx_fifo_len > 0) {
> +        if (r->rx_tail_closed) {
> +            return false;
> +        }
> +        r->rx_fifo[r->rx_fifo_len - 1] |= (uint32_t)byte
> +                                          << (r->rx_last_byte_cnt * 8);
> +        r->rx_last_byte_cnt = (r->rx_last_byte_cnt + 1) % BYTES_PER_FIFO_WORD;
> +        return true;
> +    }
> +    if (r->rx_fifo_len >= QUP_GENI_SE_FIFO_DEPTH_WORDS) {
> +        return false;
> +    }
> +    r->rx_fifo[r->rx_fifo_len++] = byte;
> +    r->rx_last_byte_cnt = 1;
> +    return true;
> +}
> +
> +size_t qup_geni_se_rx_room(const QupGeniSeRegs *r)
> +{
> +    if (r->rx_tail_closed) {
> +        return 0;
> +    }
> +    return (QUP_GENI_SE_FIFO_DEPTH_WORDS - r->rx_fifo_len) *
> +           BYTES_PER_FIFO_WORD +
> +           (r->rx_last_byte_cnt > 0 ?
> +            BYTES_PER_FIFO_WORD - r->rx_last_byte_cnt : 0);
> +}
> +
> +/* Take the oldest word of a non-empty RX FIFO */
> +static uint32_t qup_se_rx_pop(QupGeniSeRegs *r)
> +{
> +    uint32_t word = r->rx_fifo[0];
> +
> +    r->rx_fifo_len--;
> +    memmove(&r->rx_fifo[0], &r->rx_fifo[1],
> +            r->rx_fifo_len * sizeof(r->rx_fifo[0]));
> +    if (r->rx_fifo_len == 0) {
> +        r->rx_last_byte_cnt = 0;
> +        r->rx_tail_closed = false;
> +    }
> +    return word;
> +}

Could you have a look whether "qemu/fifo32.h" API simplifies
this model? Otherwise LGTM.



