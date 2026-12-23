Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52433606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Vby5GRUJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgNx8-00042n-3V; Wed, 23 Dec 2026 10:08:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xgNx5-00042M-SX
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:08:27 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xgNx4-00047I-21
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:08:27 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso18583685e9.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 07:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798038503; x=1798643303; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nsQed1Zc4ONI79QdOlFRxjjWuKMnl5dvp/qAf4VamUA=;
 b=Vby5GRUJwvx37hWtV1julw1PFmnvmy6LlNxc5U+KH9ug3o5LWb9doT1WJyEzQnvu9I
 oixace6dB7Pbq0zGcZmvRthaFALYEPJFq4m/HdkJ2RLydKaA9BbYVoRABQDVoxwncmxh
 9SQL0p5EEDZ1LXm8Fs9bu49mTAD3pCJM3pw8Noj6Bv9uy6u4PGPqQ3/41EVC932FUA2H
 svFF6Rc2+1QZ28EdhXsSQK0nruscg4YucE9Gulqo9cx9xCD6SucUncNJz8LI0tpL/wGP
 aGTTYyVwp5APcxFnrJTYKmzX6w4Hgl2ROTETnJ3S6Jm1xumQmVPqcCeMP/QWn60g0TRz
 7yuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798038503; x=1798643303;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nsQed1Zc4ONI79QdOlFRxjjWuKMnl5dvp/qAf4VamUA=;
 b=LcjRiIoGw8/GvUdIGfp/yCChqA2jY7Rwgl6b+/biBvUik15AzqRURjDwYz1C3EPsxe
 OFDD566F3JsGzgjEcE50IWC9oJePSIsu26v/2qmwD6BJAo7+MYZdsJUblw5dX2euZ4v4
 3RP5XbM7HMiMthE3ozeiBrsFO8qh6+/ewqOEAckOUJvbag4KzVVDhAoTSxgTdT8CPUz6
 PsLDOtB4GDd8xbpeAx/Jnl6v02vhcRw1JYMBmOue159Dc74HnWwJs6vwOHwvGQytvwTY
 3wP17uCEvDBVZXDdKMErPon1xdtgby46SRK4a14sTBKq+7JTJ+EWrwlpAseMtc2T8mmS
 tNRw==
X-Gm-Message-State: AB4q+uHQVv82aDwlcmUo9WyQ3nYJF3CiHu7ZDs2gPFHbesgyH7Hov/Wi
 ScdwtZ2FbZrKng738ih3W4yP3j/efUfYZ11cRsZ4Xnhphbdgw7a/rCHXbvyauBr4evM=
X-Gm-Gg: AZFdTZdM8UifQ7vQBADBRqg2ngbGOgdys490iOa1F/b5R592BeB7Djnld9vdbJ1t3T0
 UfKPcO57UAonCOK5hKuZYVFl8lCC0ZMf9Z68HVQTjMcn0IZItKAd/a7CJjYJ4yFzpOUp0YarIxK
 nGq8iIecYXTRBf+rTzJPM0Vx7mya7QfXmTrcYFvr62aJ0e/x982u6xarwAK1HpoSAwRo9TNe7Xq
 KGxI5zy8rc30nYoriprCKuYk8cuWLcQRRw4+MiNZk9SOlE9yGl9vFroaTpBtMj4/8m14Twhm2Ip
 Cvsu+ohgzyByMauA57xj1RCoq108X5AJkUE1RGlpLFciKLVXZCcThrdUUF8qMLvSpXHyH+rcB3d
 RrvLrnSHXOgSmwuOUPUVhLGZFdx+0mkzRGM3uVzZEN/2RaGXdZZkuShCCWuUOdIHz+MSGu1VHst
 uvv951WP/a9DcblIqJNli4sSe2puTamsgzHU/3AgF4fYQE0zzueaqQXwuI1NWq+GIAONhw9xnLn
 MtbdOUqKWOnZdAqWy9ZNjT1kM4zd21nlwuBoMLA1ToC9kWmoqbHdaLXQ55Gx0imFvQvdAov2byn
 WYxj99QRot3ebpiqKr4iad+uGmbHlJLRfz0b9srrHCqZfcHtmQUz1Q==
X-Received: by 2002:a05:600d:8:b0:4bd:b2e4:9892 with SMTP id
 5b1f17b1804b1-4bdcf85ea62mr89050435e9.2.1798038502848; 
 Wed, 23 Dec 2026 07:08:22 -0800 (PST)
Received: from linaro.org ([2a10:d582:31e:0:66d4:a5ec:4a17:de30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f6307sm389376095e9.13.2026.12.23.07.08.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:08:22 -0800 (PST)
Date: Wed, 23 Dec 2026 15:08:20 +0000
From: Jim MacArthur <jim.macarthur@linaro.org>
To: Eric Auger <eauger@redhat.com>
Cc: qemu-devel@nongnu.org, Eric Auger <eric.auger@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Leif Lindholm <leif.lindholm@oss.qualcomm.com>,
 Gustavo Romero <gromero@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: Re: [PATCH v3 1/2] hw/arm/smmuv3: define Root registers and x-root
 flag
Message-ID: <ayvj5GL1dCNjQSIH@linaro.org>
References: <20261126-jmac-smmu-root-registers-v3-0-b46a8ac59b6d@linaro.org>
 <20261126-jmac-smmu-root-registers-v3-1-b46a8ac59b6d@linaro.org>
 <18b5aaf4-e6bb-4622-899a-bc0c7984e7d5@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <18b5aaf4-e6bb-4622-899a-bc0c7984e7d5@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=jim.macarthur@linaro.org; helo=mail-wm1-x32f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 04:22:38PM +0100, Eric Auger wrote:
> > +static MemTxResult smmu_root_writel(SMMUv3State *s, hwaddr offset,
> > +                                    uint64_t data, MemTxAttrs attrs)
> > +{
> For 64b registers don't you want to handle + 4 offsets too? Same for read? Looks strange you don't have any.

While a full implementation is required to support 32-bit reads and 
writes to 64-bit registers, this isn't a full implementation, only being 
accessible if an x-prefix option is supplied. This is why the LOG_UNIMP
message says unhandled rather than unexpected. There are other rules for
accessing these which we don't implement (such as the _FAR registers 
having writes ignored unless FAULT is cleared) which make a complete 
implementation a lot more complicated.

> > +    case A_ROOT_IDR0:
> > +    case A_ROOT_IIDR:
> > +    case A_ROOT_CR0ACK:
> > +        /* RO registers, write ignored */
> > +        return MEMTX_OK;
> > +    case A_ROOT_TLBI_CTRL:
> > +        /* Optional, not implemented. Present if IDR0.RGPTM == 1 */

...

> > diff --git a/include/hw/arm/smmuv3-common.h b/include/hw/arm/smmuv3-common.h
> > index 4609975edf..a8919d5be6 100644
> > --- a/include/hw/arm/smmuv3-common.h
> > +++ b/include/hw/arm/smmuv3-common.h
> > @@ -411,6 +411,36 @@ REG32(EVENTQ_IRQ_CFG2,     0xbc)
> >  
> >  #define A_IDREGS           0xfd0
> >  
> > +/*
> > + * SMMUV3_ROOT_REG_OFFSET is implementation dependent. QEMU fixes this at one
> implementation defined
> it is named Root Control Page in the spec, right? In the prositive can we use the same terminology here?> + * address for now, but this may need to vary at some point to suit actual
> > + * hardware implementations.
> Shouldn't be SMMUV3_ROOT_REG_OFFSET a property then. Why is it set to 0x20000
> Don't we have other pages inbetwee, optional pages, realm?> + */
> > +#define SMMUV3_PAGE_SIZE        0x10000
> > +#define SMMUV3_REGS_SIZE        (2 * SMMUV3_PAGE_SIZE) /* Page 0 and Page 1 */
> I would add mandatory pages> +#define SMMUV3_ROOT_REG_OFFSET  0x20000
> so you decide to put the root ctrl page at 0x20000. This is an arbitrary choice for the layout.

Fair point; SMMUV3_ROOT_REG_OFFSET will be removed and replaced with a 
property for the SMMUv3 in the next patch.

It is, I think, fine to put the Root Control page at offset 0x20000 
though, and this is what sbsa-ref will do. While the Realm pages are 
listed before Root in 6.1, O_REALM can be anything before or after the 
Root Control page by my reading.

> 
> > +#define SMMUV3_ROOT_PAGE_SIZE   SMMUV3_PAGE_SIZE
> ROOT_CTRL_PAGE_SIZE would be clearer I think

Done.

> +
> > +REG32(ROOT_IDR0,            0x0)
> > +    FIELD(ROOT_IDR0, ROOT_IMPL,   0,  1)
> > +    FIELD(ROOT_IDR0, BGTPM,       1,  1)
> > +    FIELD(ROOT_IDR0, RGPTM,       2,  1)
> > +    FIELD(ROOT_IDR0, REALM_IMPL,  3,  1)
> > +    FIELD(ROOT_IDR0, BA_REALM,   22, 10)
> > +
> > +REG32(ROOT_IIDR,             0x8)
> > +REG32(ROOT_CR0,             0x20)
> > +REG32(ROOT_CR0ACK,          0x24)
> > +REG64(ROOT_GPT_BASE,        0x28)
> > +REG64(ROOT_GPT_BASE_CFG,    0x30)
> > +REG64(ROOT_GPF_FAR,         0x38)
> > +REG64(ROOT_GPT_CFG_FAR,     0x40)
> > +REG64(ROOT_TLBI,            0x50)
> > +REG32(ROOT_TLBI_CTRL,       0x58)
> > +REG64(ROOT_GPT_BASE2,       0x60)
> > +REG32(ROOT_GPT_BASE_UPDATE, 0x68)
> > +REG32(ROOT_GPCBW,           0x70)
> this one is 64-bit> +

Good spot, thank you!

> >  /* Commands */
> >  
> >  typedef enum SMMUCommandType {
> > diff --git a/include/hw/arm/smmuv3.h b/include/hw/arm/smmuv3.h
> > index d39fe8850b..a8b354438c 100644
> > --- a/include/hw/arm/smmuv3.h
> > +++ b/include/hw/arm/smmuv3.h
> > @@ -34,6 +34,18 @@ typedef struct SMMUQueue {
> >       uint8_t log2size;
> >  } SMMUQueue;
> >  
> > +typedef struct SMMUv3RootRegBank {
> > +    uint32_t idr0;
> > +    uint32_t iidr;
> > +    uint32_t cr0;
> > +    uint32_t cr0ack;
> > +    uint64_t gpt_base;
> > +    uint64_t gpt_base_cfg;
> > +    uint64_t gpf_far;
> > +    uint64_t gpt_cfg_far;
> > +    uint64_t gpt_base2;
> > +} SMMUv3RootRegBank;
> > +
> so we add some regs in the state but we don't update VMStateDescription. What about migration?>  struct SMMUv3State {

As per the previous email, I've now done migration support and this will 
be in the next patch series.

Thanks again for the review.

Jim

