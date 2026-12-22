Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A71606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uoTlKnsl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfyc4-0001xE-Dc; Tue, 22 Dec 2026 07:05:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xfyc2-0001vP-B6
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 07:05:02 -0500
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xfybx-0000wB-A7
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 07:05:02 -0500
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c55ca0025c1so126850366b.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 04:04:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797941096; cv=none;
 d=google.com; s=arc-20260327;
 b=rJLQIbweWi06DeOhK0z44954DW0uHb6FEEVhAwuj9Tc5m3RMsrwKEQR8k0j9jxOsy9
 uWbR76LdC3DfNPuVPGuoLro7pDXpS8lbLg8v7ATpaOjE7evJfUQKAFsPafG1nifjeUs3
 iOAWN3lo9/8ZlpRRhlq10VXNJuL+izpseapZw+qW+aHGaLLSYjk3/OEXF8J/Q2V1y7HL
 lfI0pbhh5ZVysI+1rGgURpw03zlhbAmZidHOAaaQR1DEwbnaC+IY8WJV3EngVz+7XIit
 sKAonk1+/fvd6cE6vYIXKsjJov06kcz2llzgR8PeWwGP1wqmTYPjhhpE7wjvMc1UDOf4
 4XlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=bWXdDnH57IQP98iOpRTDCM1ja5bUEq6lG064CHXBfkU=;
 fh=YG7JxH9kpgpp08Hjbt7dTZKdMofVQ9KdGZnlcU+qqW0=;
 b=V5FNPscsC2NcCL/uv6sYmv/t/OI/QOVv7XyBU4Z38hYUsFsBCnL4oq8Tm7i22aCFW7
 q/sXEsCUh1IIkiHrZ6Ce556SEPly/HOGAVEIxMOkQnGyKt0vlhOB205iwQLiXquXhtJf
 NxbhDbNUEwIfGHDoIP1/IhEpexPquEHz1FjgyGIwkTOqeZ5r1an7i5dFGJJOZi4z2Ge7
 chzAeW60FUgDZKodjXrtOzM+1FsdG4rALDW7kD/ie/EOENI4cn2SQ0bwzzLNBZquVhEp
 K0jtoriwZ7ZPjhgUytr5VKwaGjw1R5neM/CTF3stz2VCe18FKlTW6RiNTpHRh61wOa91
 xXJg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797941096; x=1798545896; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bWXdDnH57IQP98iOpRTDCM1ja5bUEq6lG064CHXBfkU=;
 b=uoTlKnslZ/xKk03ChbYicX+2eR/wAbO3Bt25ebpy5jQ6eSuvDBhWXQEswGJyw6ayS+
 qW643oUPM81kQxZUy4TUtxWIimnkMNiW8CB+pqpxNjAndmUwJ6akjSjPz51Jo+F3WBbZ
 YFhuVogDzKBKWCCohHdrx3K1/OQGQRGCea3p5xpbtidrw3Man8G5MhcEBHSDfxf3LLsQ
 aVnx31YmPBNEXNoZELbJ0vQvOQHHKIWvqGDSfaDJMbHzPGDr7PWmSErlpps0GdXtu5Sp
 TvGV1Y+qPObi1M5skSHGkWwoLyzucKczJTPnnr+ffimKj8BSJ8DE3XRwJPBesMFpsT57
 NyHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797941096; x=1798545896;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bWXdDnH57IQP98iOpRTDCM1ja5bUEq6lG064CHXBfkU=;
 b=0ConGBW2tPceTdvCDtz5Vh8Cl20+MleS73OvFikuYsvazi+m/ZdpOnXFtHxCoKz1Md
 foo2+lkyNJNyIobPwU3KTnQA07NgAuYvaiFpS1DyG1N2m3z/mRgWQ1QnW5wJ4j8xVwCQ
 h1fcO32Gir9o27O+28gh4JlH78hLXHfWVVj/4uiEHLOPOOxhK/2+EWci0/qyK2ahL89g
 7yuVJgbKBNQ8vh14xBs8kYaFe9rOR2pUMvXupNd84OigEge9aBC301dM6Vmq4MgoX8c+
 C8so72YVQZmMyO3RoCHrzDZ9WM1FmJQYE/XnkG3jh8y1jBEvgY023oZq+odRrvovK41C
 IW5g==
X-Gm-Message-State: AB4q+uE1raedt6046wTb7ze/xEkkkMVzUU+YoLrxzTYsWD/WvTfbN/2D
 Dc4YZ28+Ktz0EMRVIQUkbTdADjAFToUFmPZL9CfcevvG/duv2cENaykHqeYubKhwJOQmkxUAeRo
 MLa239z7lsLXb+MTlWbduYGc2OPgY2n0=
X-Gm-Gg: AZFdTZca2mT6SdaVDhgIh+fOz2sN30ltoONhrhxK/ZLLe4N+y/EVLzlKyPRLyFaTqWx
 L9r9olRKEAh0qXDjnl7pxlD27k3gmzDCnEBFwNOBN+JWD9BPvQqKAeOmpIWknQQeb6jKd+fAPMN
 6ZNEPF7TJo0HioEBaUHdgVFlbthKfnR7QmihrsehPYz8AiPh//VHbxC3QqDlWtybX1IhkHBoREF
 qCwuSSwfP5Ke5OhhWc/gFXhYTTtCLwjjuapFjeVg050q4/ozyDssfw6v6X9eiY2IM7t5pb7KqmI
 /RWfJfmXqPcbF+bBs2IGXHXMO2N8Pcrc7Cs0cnlnDwu7aOauOyp6i7sJNSggyI+BnX+p5VpUxHf
 bU9T0g6ofRqGcqY9y1jvWmlGF4Pq3wzo+1WfX5sIeGQ7RpSTskzFKWs+z8FSWxC3caNrTzctPox
 0Jp2aWXVMmjKkuFeo2iaUzXr7lpx9Hp8M=
X-Received: by 2002:a17:907:3f1b:b0:c56:b7ff:10ac with SMTP id
 a640c23a62f3a-c59ea7d0c4fmr127413266b.14.1797941095555; Tue, 22 Dec 2026
 04:04:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217100117.2401617-1-radu.pascale@nxp.com>
 <20261217100117.2401617-5-radu.pascale@nxp.com>
In-Reply-To: <20261217100117.2401617-5-radu.pascale@nxp.com>
From: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 22 Dec 2026 06:04:43 -0600
X-Gm-Features: Aa3M54pH22Ltshn7EKNMStPtaEtrA4eiIqhWGIBl6NjI78GwbFNQ7dnprkkFfPo
Message-ID: <CAHDi9trcEDdv1KBqgsjm5AQdFw4eKOa7F9Xvw=2=64cBEvC8sQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/7] hw/misc: Add i.MX MU implementation
To: Radu Pascale <radu.pascale@nxp.com>
Cc: qemu-devel@nongnu.org, Simona Toaca <simona.toaca@nxp.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x62f.google.com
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>

El jue, 17 dic 2026 a la(s) 4:03=E2=80=AFa.m., Radu Pascale
(radu.pascale@nxp.com) escribi=C3=B3:
>
> From: Simona Toaca <simona.toaca@nxp.com>
>
> The Messaging Unit enables communication between cores on
> i.MX platforms, usually to serve the SCMI protocol. It has
> 2 sides, each exposed to a different core (for example, an M33
> and an A55 core). The communication itself is done via 1K of
> shared memory, receiver/transmitter registers and optional
> triggering of interrupts.
>
> Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
> Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
> ---
>  hw/misc/Kconfig          |   3 +
>  hw/misc/imx_mu.c         | 458 +++++++++++++++++++++++++++++++++++++++
>  hw/misc/meson.build      |   1 +
>  hw/misc/trace-events     |   8 +
>  include/hw/misc/imx_mu.h |  99 +++++++++
>  5 files changed, 569 insertions(+)
>  create mode 100644 hw/misc/imx_mu.c
>  create mode 100644 include/hw/misc/imx_mu.h
>
> diff --git a/hw/misc/Kconfig b/hw/misc/Kconfig
> index 9fed7c6ba4..7f89529260 100644
> --- a/hw/misc/Kconfig
> +++ b/hw/misc/Kconfig
> @@ -95,6 +95,9 @@ config IMX_CCM
>  config IMX_RNG
>      bool
>
> +config IMX_MU
> +    bool
> +
>  config FSL_IMX25_CCM
>      bool
>      select IMX_CCM
> diff --git a/hw/misc/imx_mu.c b/hw/misc/imx_mu.c
> new file mode 100644
> index 0000000000..f6d762e08e
> --- /dev/null
> +++ b/hw/misc/imx_mu.c
> @@ -0,0 +1,458 @@
> +/*
> + * i.MX Messaging Unit (Mailbox)
> + *
> + * Copyright 2025 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "hw/misc/imx_mu.h"
> +#include "hw/core/irq.h"
> +#include "hw/core/qdev-properties.h"
> +#include "hw/core/qdev-properties-system.h"
> +#include "target/arm/arm-powerctl.h"
> +#include "migration/vmstate.h"
> +#include "qemu/log.h"
> +#include "qemu/module.h"
> +#include "qemu/bswap.h"
> +#include "qemu/fifo32.h"
> +#include "trace.h"
> +
> +#define GET_OTHER_SIDE(curr_side) (IMX_MU_N_SIDES - curr_side - 1)
> +
> +struct scmi_shared_mem {
> +    uint32_t reserved;
> +#define CHAN_FREE BIT(0)
> +#define CHAN_BUSY (0)
> +    uint32_t channel_status;
> +    uint32_t reserved_2[2];
> +    uint32_t flags;
> +    uint32_t length;
> +    uint32_t msg_header;
> +    uint32_t msg_payload[SHMEM_PAYLOAD_BYTES / 4];
> +};
> +
> +static const VMStateDescription vmstate_imx_mu_regs =3D {
> +    .name =3D TYPE_IMX_MU "/regs",
> +    .version_id =3D 1,
> +    .minimum_version_id =3D 1,
> +    .fields =3D (const VMStateField[]) {
> +        VMSTATE_UINT32(VER, struct mu_regs),
> +        VMSTATE_UINT32(PAR, struct mu_regs),
> +        VMSTATE_UINT32(CCR0, struct mu_regs),
> +        VMSTATE_UINT32(CIER0, struct mu_regs),
> +        VMSTATE_UINT32(CSSR0, struct mu_regs),
> +        VMSTATE_UINT32(CSR0, struct mu_regs),
> +        VMSTATE_UINT32(FCR, struct mu_regs),
> +        VMSTATE_UINT32(FSR, struct mu_regs),
> +        VMSTATE_UINT32_ARRAY(xTR, struct mu_regs, IMX_MU_xTR_MAX),
> +        VMSTATE_UINT32_ARRAY(xRR, struct mu_regs, IMX_MU_xRR_MAX),
> +        VMSTATE_UINT32_ARRAY(xSR, struct mu_regs, IMX_MU_xSR_MAX),
> +        VMSTATE_UINT32_ARRAY(xCR, struct mu_regs, IMX_MU_xCR_MAX),
> +        VMSTATE_UINT32(xBUF, struct mu_regs),
> +        VMSTATE_END_OF_LIST()
> +    },
> +};
> +
> +static const VMStateDescription vmstate_imx_mu =3D {
> +    .name =3D TYPE_IMX_MU,
> +    .version_id =3D 1,
> +    .minimum_version_id =3D 1,
> +    .fields =3D (const VMStateField[]) {
> +        VMSTATE_STRUCT_ARRAY(regs, IMXMUState, IMX_MU_N_SIDES, 1,
> +                             vmstate_imx_mu_regs, struct mu_regs),
> +        VMSTATE_UINT8_ARRAY(byte_shmem, IMXMUState, SHMEM_BYTES),
> +        VMSTATE_END_OF_LIST()
> +    },
> +};
> +
> +static void generate_irq(IMXMUState *s, enum imx_mu_side side)
> +{
> +    enum imx_mu_side other_side =3D GET_OTHER_SIDE(side);
> +
> +    /* Keep only the enabled irqs for this side */
> +    s->regs[other_side].xCR[IMX_MU_GCR] &=3D s->regs[side].xCR[IMX_MU_GI=
ER];
> +    s->regs[side].xSR[IMX_MU_RSR] &=3D s->regs[side].xCR[IMX_MU_RCR];
> +    s->regs[side].xSR[IMX_MU_TSR] &=3D s->regs[side].xCR[IMX_MU_TCR];
> +
> +    /* Mark the pending interrupts */
> +    s->regs[side].xSR[IMX_MU_GSR] =3D s->regs[other_side].xCR[IMX_MU_GCR=
];
> +
> +    /* No irqs pending */
> +    if (!s->regs[side].xSR[IMX_MU_GSR] &&
> +        !(s->regs[side].xSR[IMX_MU_RSR] & IMX_MU_RSR_RFn) &&
> +        !(s->regs[side].xSR[IMX_MU_TSR] & IMX_MU_TSR_TEn) &&
> +        !(s->regs[other_side].CCR0 & IMX_MU_CCR0_NMI)) {
> +        return;
> +    }
> +
> +    trace_imx_mu_irq_raise(side ? "B" : "A");
> +    qemu_set_irq(s->irq[side], 1);
> +}
> +
> +static void lower_irq(IMXMUState *s, enum imx_mu_side side)
> +{
> +    enum imx_mu_side other_side =3D GET_OTHER_SIDE(side);
> +
> +    /* Clear interrupt request from the other side */
> +    s->regs[other_side].xCR[IMX_MU_GCR] &=3D ~(s->regs[side].xSR[IMX_MU_=
GSR]);
> +
> +    /* GSR mirrors the other side's GCR */
> +    s->regs[side].xSR[IMX_MU_GSR] =3D s->regs[other_side].xCR[IMX_MU_GCR=
];
> +
> +    /* There are still irqs pending on this side */
> +    if (s->regs[side].xSR[IMX_MU_GSR] ||
> +        s->regs[side].xSR[IMX_MU_RSR] ||
> +        s->regs[side].xSR[IMX_MU_TSR] ||
> +        (s->regs[other_side].CCR0 & IMX_MU_CCR0_NMI)) {
> +        return;
> +    }
> +
> +    trace_imx_mu_irq_lower(side ? "B" : "A");
> +    qemu_set_irq(s->irq[side], 0);
> +}
> +
> +static void imx_mu_regs_reset_side(IMXMUState *s, enum imx_mu_side side)
> +{
> +    int i;
> +
> +    s->regs[side].VER =3D 0x0309000F;
> +    s->regs[side].PAR =3D 0x03040404;
> +
> +    for (i =3D 0; i < IMX_MU_xTR_MAX; i++) {
> +        s->regs[side].xTR[i] =3D 0x0;
> +    }
> +
> +    for (i =3D 0; i < IMX_MU_xRR_MAX; i++) {
> +        s->regs[side].xRR[i] =3D 0x0;
> +    }
> +
> +    s->regs[side].xSR[IMX_MU_SR] =3D 0x0;
> +    s->regs[side].CCR0 =3D 0x14;
> +    s->regs[side].CIER0 =3D 0x0;
> +    s->regs[side].CSSR0 =3D 0x0;
> +    s->regs[side].CSR0 =3D 0x0;
> +    s->regs[side].xSR[IMX_MU_GSR] =3D 0x0;
> +    s->regs[side].xSR[IMX_MU_TSR] =3D 0xF;
> +    s->regs[side].xSR[IMX_MU_RSR] =3D 0x0;
> +    s->regs[side].xCR[IMX_MU_CR] =3D 0x0;
> +    s->regs[side].xCR[IMX_MU_GIER] =3D 0x0;
> +    s->regs[side].xCR[IMX_MU_GCR] =3D 0x0;
> +    s->regs[side].xCR[IMX_MU_TCR] =3D 0x0;
> +    s->regs[side].xCR[IMX_MU_RCR] =3D 0x0;
> +}
> +
> +static void imx_mu_regs_reset(IMXMUState *s)
> +{
> +    int i;
> +
> +    for (i =3D IMX_MU_SIDE_A; i < IMX_MU_N_SIDES; i++) {
> +        imx_mu_regs_reset_side(s, i);
> +    }
> +
> +    memset(s->byte_shmem, 0x0, sizeof(s->byte_shmem));
> +}
> +
> +static void imx_mu_reset(IMXMUState *s)
> +{
> +    imx_mu_regs_reset(s);
> +
> +    ((struct scmi_shared_mem *)s->byte_shmem)->channel_status =3D CHAN_F=
REE;
> +}
> +
> +static void imx_mu_reset_hold(Object *obj, ResetType type)
> +{
> +    IMXMUState *s =3D IMX_MU(obj);
> +
> +    imx_mu_reset(s);
> +}
> +
> +static uint32_t *imx_mu_reg_ptr(IMXMUState *s, hwaddr offset,
> +                                enum imx_mu_side side, bool is_write)
> +{
> +    struct mu_regs *r =3D &s->regs[side];
> +
> +    /* Read/write registers */
> +    switch (offset) {
> +    case 0x8:
> +        return &r->xCR[IMX_MU_CR];
> +    case 0xC:
> +        return &r->xSR[IMX_MU_SR];
> +    case 0x10:
> +        return &r->CCR0;
> +    case 0x14:
> +        return &r->CIER0;
> +    case 0x18:
> +        return &r->CSSR0;
> +    case 0x100:
> +        return &r->FCR;
> +    case 0x110:
> +        return &r->xCR[IMX_MU_GIER];
> +    case 0x114:
> +        return &r->xCR[IMX_MU_GCR];
> +    case 0x118:
> +        return &r->xSR[IMX_MU_GSR];
> +    case 0x120:
> +        return &r->xCR[IMX_MU_TCR];
> +    case 0x128:
> +        return &r->xCR[IMX_MU_RCR];
> +    case 0x200 ... 0x20C:
> +        return &r->xTR[(offset - 0x200) >> 2];
> +    case 0x8000:
> +        return &r->xBUF;
> +    }
> +
> +    if (is_write) {
> +        return NULL;
> +    }
> +
> +    /* Read-only registers */
> +    switch (offset) {
> +    case 0x0:
> +        return &r->VER;
> +    case 0x4:
> +        return &r->PAR;
> +    case 0x1C:
> +        return &r->CSR0;
> +    case 0x104:
> +        return &r->FSR;
> +    case 0x124:
> +        return &r->xSR[IMX_MU_TSR];
> +    case 0x12C:
> +        return &r->xSR[IMX_MU_RSR];
> +    case 0x280 ... 0x28C:
> +        return &r->xRR[(offset - 0x280) >> 2];
> +    default:
> +        return NULL;
> +    }
> +}
> +
> +static uint64_t imx_mu_reg_read_common(void *opaque, hwaddr offset,
> +                                       unsigned size, enum imx_mu_side s=
ide)
> +{
> +    IMXMUState *s =3D (IMXMUState *)opaque;
> +    enum imx_mu_side other_side =3D GET_OTHER_SIDE(side);
> +    uint64_t value =3D 0;
> +    const uint32_t *ptr;
> +
> +    ptr =3D imx_mu_reg_ptr(s, offset, side, false);
> +
> +    if (ptr) {
> +        value =3D *ptr;
> +    }
> +
> +    /* RRn registers */
> +    if ((offset & 0xfff0) =3D=3D 0x280) {
> +        uint8_t idx =3D (offset & 0xf) >> 2;
> +
> +        s->regs[other_side].xSR[IMX_MU_TSR] |=3D BIT(idx);
> +        s->regs[side].xSR[IMX_MU_RSR] &=3D ~BIT(idx);
> +        generate_irq(s, other_side);
> +    }
> +
> +    trace_imx_mu_reg_read(side ? "B" : "A", offset, value);
> +
> +    return value;
> +}
> +
> +static void imx_mu_reg_write_common(void *opaque, hwaddr offset,
> +                                    uint64_t value, unsigned size,
> +                                    enum imx_mu_side side)
> +{
> +    IMXMUState *s =3D (IMXMUState *)opaque;
> +    enum imx_mu_side other_side =3D GET_OTHER_SIDE(side);
> +    uint32_t *ptr;
> +
> +    trace_imx_mu_reg_write(side ? "B" : "A", offset, value);
> +
> +    ptr =3D imx_mu_reg_ptr(s, offset, side, true);
> +
> +    if (!ptr) {
> +        return;
> +    }
> +
> +    *ptr =3D value & UINT32_MAX;
> +
> +    s->regs[other_side].FSR =3D s->regs[side].FCR;
> +
> +    /* Check for reset */
> +    if (s->regs[side].xCR[IMX_MU_CR] & IMX_MU_CR_MUR) {
> +        imx_mu_reset(s);
> +        return;
> +    }
> +
> +    /* TRn registers */
> +    if ((offset & 0xff00) =3D=3D 0x200) {
> +        uint8_t idx =3D (offset & 0xf) >> 2;
> +        s->regs[other_side].xRR[idx] =3D s->regs[side].xTR[idx];
> +
> +        s->regs[side].xSR[IMX_MU_TSR] &=3D ~BIT(idx);
> +        s->regs[other_side].xSR[IMX_MU_RSR] |=3D BIT(idx);
> +        generate_irq(s, other_side);
> +        return;
> +    }
> +
> +    /* Setting GIPn clears the interrupt */
> +    if (s->regs[side].xSR[IMX_MU_GSR] & IMX_MU_GSR_GIRn) {
> +        lower_irq(s, side);
> +        return;
> +    }
> +
> +    /* Raise interrupt */
> +    if (s->regs[side].xCR[IMX_MU_GCR] & IMX_MU_GCR_GIRn) {
> +        generate_irq(s, other_side);
> +        return;
> +    }
> +
> +    /* Clear NMI on current side */
> +    if (s->regs[side].CSSR0 & IMX_MU_CSSR0_NMIC) {
> +        s->regs[other_side].CCR0 &=3D ~IMX_MU_CCR0_NMI;
> +        s->regs[side].CSSR0 &=3D ~IMX_MU_CSSR0_NMIC;
> +        lower_irq(s, side);
> +        return;
> +    }
> +
> +    /* Issue NMI to other side */
> +    if (s->regs[side].CCR0 & IMX_MU_CCR0_NMI) {
> +        generate_irq(s, other_side);
> +        return;
> +    }
> +}
> +
> +
> +static uint64_t imx_mu_a_reg_read(void *opaque, hwaddr offset,
> +                                  unsigned size)
> +{
> +    return imx_mu_reg_read_common(opaque, offset, size, IMX_MU_SIDE_A);
> +}
> +
> +static uint64_t imx_mu_b_reg_read(void *opaque, hwaddr offset,
> +                                  unsigned size)
> +{
> +    return imx_mu_reg_read_common(opaque, offset, size, IMX_MU_SIDE_B);
> +}
> +
> +static void imx_mu_a_reg_write(void *opaque, hwaddr offset,
> +                               uint64_t value, unsigned size)
> +{
> +    imx_mu_reg_write_common(opaque, offset, value, size, IMX_MU_SIDE_A);
> +}
> +
> +static void imx_mu_b_reg_write(void *opaque, hwaddr offset,
> +                               uint64_t value, unsigned size)
> +{
> +    imx_mu_reg_write_common(opaque, offset, value, size, IMX_MU_SIDE_B);
> +}
> +
> +static uint64_t imx_mu_shmem_read(void *opaque, hwaddr offset,
> +                                  unsigned size)
> +{
> +    IMXMUState *s =3D (IMXMUState *)opaque;
> +    uint64_t value =3D ldn_le_p(&s->byte_shmem[offset], size);
> +
> +    trace_imx_mu_shmem_read(offset, value);
> +
> +    return value;
> +}
> +
> +static void imx_mu_shmem_write(void *opaque, hwaddr offset,
> +                               uint64_t value, unsigned size)
> +{
> +    IMXMUState *s =3D (IMXMUState *)opaque;
> +    trace_imx_mu_shmem_write(offset, value);
> +
> +    stn_le_p(&s->byte_shmem[offset], size, value);
> +}
> +
> +#define IMX_MU_REG_ACCESS          \
> +    .valid =3D {                     \
> +        .min_access_size =3D 4,      \
> +        .max_access_size =3D 4,      \
> +        .unaligned =3D false,        \
> +    },                             \
> +    .impl =3D {                      \
> +        .min_access_size =3D 4,      \
> +        .max_access_size =3D 4,      \
> +    }
> +
> +static const struct MemoryRegionOps imx_mu_ops[] =3D {
> +    {
> +        .read =3D imx_mu_a_reg_read,
> +        .write =3D imx_mu_a_reg_write,
> +        .endianness =3D DEVICE_LITTLE_ENDIAN,
> +        IMX_MU_REG_ACCESS,
> +    },
> +    {
> +        .read =3D imx_mu_b_reg_read,
> +        .write =3D imx_mu_b_reg_write,
> +        .endianness =3D DEVICE_LITTLE_ENDIAN,
> +        IMX_MU_REG_ACCESS,
> +    },
> +    {
> +        .read =3D imx_mu_shmem_read,
> +        .write =3D imx_mu_shmem_write,
> +        .endianness =3D DEVICE_LITTLE_ENDIAN,
> +        .valid =3D {
> +            .min_access_size =3D 1,
> +            .max_access_size =3D 8,
> +            .unaligned =3D false,
> +        },
> +        .impl =3D {
> +            .min_access_size =3D 1,
> +            .max_access_size =3D 8,
> +        },
> +    },
> +};
> +
> +static void imx_mu_init(Object *obj)
> +{
> +    SysBusDevice *sbd =3D SYS_BUS_DEVICE(obj);
> +    IMXMUState *s =3D IMX_MU(obj);
> +    int i;
> +
> +    for (i =3D IMX_MU_SIDE_A; i < IMX_MU_N_SIDES; i++) {
> +        memory_region_init(&s->iomem[i], obj, TYPE_IMX_MU, 0x1400);
> +        memory_region_init_io(&s->reg_mem[i], obj, &imx_mu_ops[i], s,
> +                              TYPE_IMX_MU, 0x1000);
> +        memory_region_init_io(&s->shmem[i], obj, &imx_mu_ops[2], s,
> +                              TYPE_IMX_MU, 0x400);
> +
> +        memory_region_add_subregion(&s->iomem[i], 0x0, &s->reg_mem[i]);
> +        memory_region_add_subregion(&s->iomem[i], 0x1000, &s->shmem[i]);
> +        sysbus_init_mmio(sbd, &s->iomem[i]);
> +    }
> +
> +    /* Setup irqs for both MU sides */
> +    for (i =3D IMX_MU_SIDE_A; i < IMX_MU_N_SIDES; i++) {
> +        sysbus_init_irq(sbd, &s->irq[i]);
> +    }
> +}
> +
> +static void imx_mu_class_init(ObjectClass *klass, const void *data)
> +{
> +    DeviceClass *dc =3D DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> +
> +    dc->vmsd =3D &vmstate_imx_mu;
> +    rc->phases.hold =3D imx_mu_reset_hold;
> +    set_bit(DEVICE_CATEGORY_MISC, dc->categories);
> +    dc->desc =3D "i.MX series Messaging Unit";
> +}
> +
> +static const TypeInfo imx_mu_info =3D {
> +    .name           =3D TYPE_IMX_MU,
> +    .parent         =3D TYPE_SYS_BUS_DEVICE,
> +    .instance_size  =3D sizeof(IMXMUState),
> +    .instance_init  =3D imx_mu_init,
> +    .class_init     =3D imx_mu_class_init,
> +};
> +
> +static void imx_mu_register_types(void)
> +{
> +    type_register_static(&imx_mu_info);
> +}
> +
> +type_init(imx_mu_register_types)
> diff --git a/hw/misc/meson.build b/hw/misc/meson.build
> index f2dd6e8f4a..6e4061ff9b 100644
> --- a/hw/misc/meson.build
> +++ b/hw/misc/meson.build
> @@ -77,6 +77,7 @@ system_ss.add(when: 'CONFIG_FSL_IMX95_ANALOG', if_true:=
 files('imx95_analog.c'))
>  system_ss.add(when: 'CONFIG_FSL_IMX95_CCM', if_true: files('imx95_ccm.c'=
))
>  system_ss.add(when: 'CONFIG_FSL_IMX95_SRC', if_true: files('imx95_src.c'=
))
>  system_ss.add(when: 'CONFIG_IMX_CCM', if_true: files('imx_ccm.c'))
> +system_ss.add(when: 'CONFIG_IMX_MU', if_true: files('imx_mu.c'))
>  system_ss.add(when: 'CONFIG_IMX_RNG', if_true: files('imx_rngc.c'))
>  system_ss.add(when: 'CONFIG_MAX78000_AES', if_true: files('max78000_aes.=
c'))
>  system_ss.add(when: 'CONFIG_MAX78000_GCR', if_true: files('max78000_gcr.=
c'))
> diff --git a/hw/misc/trace-events b/hw/misc/trace-events
> index b95e119d81..1d843d143f 100644
> --- a/hw/misc/trace-events
> +++ b/hw/misc/trace-events
> @@ -320,6 +320,14 @@ imx95_src_mem_write(int mem, uint64_t offset, uint32=
_t value) "mem %d reg 0x%"PR
>  imx95_src_pwr_dom(int pd, const char *pwr) "Power Domain %d, %s"
>  imx95_src_pwr_cpu(int cpu, const char *pwr, uint64_t addr) "CPU %d, %s (=
addr 0x%"PRIx64")"
>
> +# imx_mu.c
> +imx_mu_reg_read(const char *side, uint64_t offset, uint32_t value) "side=
 %s offset: 0x%"PRIx64" value 0x%"PRIx32
> +imx_mu_reg_write(const char *side, uint64_t offset, uint64_t value) "sid=
e %s offset: 0x%"PRIx64" value 0x%"PRIx64
> +imx_mu_shmem_read(uint64_t offset, uint32_t value) "offset: 0x%"PRIx64" =
value 0x%"PRIx32
> +imx_mu_shmem_write(uint64_t offset, uint64_t value) "offset: 0x%"PRIx64"=
 value 0x%"PRIx64
> +imx_mu_irq_raise(const char *side) "Raising irq on side %s"
> +imx_mu_irq_lower(const char *side) "Lowering irq on side %s"
> +
>  # iotkit-sysinfo.c
>  iotkit_sysinfo_read(uint64_t offset, uint64_t data, unsigned size) "IoTK=
it SysInfo read: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
>  iotkit_sysinfo_write(uint64_t offset, uint64_t data, unsigned size) "IoT=
Kit SysInfo write: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
> diff --git a/include/hw/misc/imx_mu.h b/include/hw/misc/imx_mu.h
> new file mode 100644
> index 0000000000..0286e3b925
> --- /dev/null
> +++ b/include/hw/misc/imx_mu.h
> @@ -0,0 +1,99 @@
> +/*
> + * i.MX Messaging Unit (Mailbox)
> + *
> + * Copyright 2025 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#ifndef IMX_MU_H
> +#define IMX_MU_H
> +
> +#include "hw/core/sysbus.h"
> +#include "chardev/char-fe.h"
> +#include "qom/object.h"
> +#include "qemu/fifo32.h"
> +
> +#define TYPE_IMX_MU "imx.mu"
> +OBJECT_DECLARE_SIMPLE_TYPE(IMXMUState, IMX_MU)
> +
> +#define SHMEM_BYTES            (0x400)
> +#define SHMEM_PAYLOAD_BYTES    (0x400 - 7 * 4)
> +#define IMX_MU_xTR_MAX (4)
> +#define IMX_MU_xRR_MAX (4)
> +
> +#define IMX_MU_CCR0_NMI BIT(0)
> +#define IMX_MU_CSSR0_NMIC BIT(0)
> +
> +#define IMX_MU_CR_MUR   BIT(0)
> +#define IMX_MU_CR_MURIE BIT(1)
> +
> +#define IMX_MU_SR_MURS  BIT(0)
> +
> +#define IMX_MU_GCR_GIRn (0xf)
> +#define IMX_MU_GSR_GIRn (0xf)
> +
> +#define IMX_MU_TSR_TEn  (0xf)
> +#define IMX_MU_RSR_RFn  (0xf)
> +
> +enum imx_mu_xcr {
> +    IMX_MU_CR,
> +    IMX_MU_GIER,
> +    IMX_MU_GCR,
> +    IMX_MU_TCR,
> +    IMX_MU_RCR,
> +    IMX_MU_xCR_MAX
> +};
> +
> +enum imx_mu_xsr {
> +    IMX_MU_SR,
> +    IMX_MU_GSR,
> +    IMX_MU_TSR,
> +    IMX_MU_RSR,
> +    IMX_MU_xSR_MAX
> +};
> +
> +enum imx_mu_side {
> +    IMX_MU_SIDE_A,
> +    IMX_MU_SIDE_B,
> +    IMX_MU_N_SIDES
> +};
> +
> +struct IMXMUState {
> +    /*< private >*/
> +    SysBusDevice parent_obj;
> +
> +    /*< public >*/
> +
> +    /* Container memory */
> +    MemoryRegion iomem[IMX_MU_N_SIDES];
> +
> +    MemoryRegion reg_mem[IMX_MU_N_SIDES];
> +
> +    /* 0x1000 shared between MUA and MUB */
> +    MemoryRegion shmem[IMX_MU_N_SIDES];
> +
> +    struct mu_regs {
> +        uint32_t VER;
> +        uint32_t PAR;
> +        uint32_t CCR0;
> +        uint32_t CIER0;
> +        uint32_t CSSR0;
> +        uint32_t CSR0;
> +        uint32_t FCR;
> +        uint32_t FSR;
> +        uint32_t xTR[IMX_MU_xTR_MAX];
> +        uint32_t xRR[IMX_MU_xRR_MAX];
> +        uint32_t xSR[IMX_MU_xSR_MAX];
> +        uint32_t xCR[IMX_MU_xCR_MAX];
> +        uint32_t xBUF;
> +    } regs[IMX_MU_N_SIDES];
> +
> +    uint8_t byte_shmem[SHMEM_BYTES];
> +
> +    qemu_irq irq[IMX_MU_N_SIDES];
> +};
> +
> +#endif
> --
> 2.53.0
>
>

