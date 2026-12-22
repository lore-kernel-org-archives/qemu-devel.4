Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDCF1606A334
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptUQgrDt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfydK-0003Bq-1G; Tue, 22 Dec 2026 07:06:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xfydH-0003AS-6E
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 07:06:19 -0500
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xfydE-0007pf-HU
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 07:06:18 -0500
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c598e30a5a8so111440266b.2
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 04:06:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797941175; cv=none;
 d=google.com; s=arc-20260327;
 b=SY+uLW4UOeV5hkXlUtTWGuyE76eYzLWBMbikO4RSNhjX1Bd/TKjj6LIELbFn11qVTc
 /C5G4eo1ZQg1dXsNJm8bFEBqCO5UDFHnvcKvs+4t8cn/1YSaHyY4UK8VzBGTwObdU582
 9iuGKEXvjtzrWTgOy2U/RabpQZ3IL32vOP8I1c2KCz1fZSfTDICcg5Rv91bXxwPkhDcy
 pydZn2Or0EJVqd7AfXQTFn6OvkaIsQiKPi/wu4pNnP+fforGoGlhIMoZoEkfsCg2ukNF
 dP9D9Slz7x8iwPFvLBFnYtc4UWvVm2up9EiHeEwl5h2clpo57+rdp0HgSDGhKyebBReD
 toog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=RUJct8FS/czYIt1apBAcjFpjxHC+oFRZw7cfs41q5hA=;
 fh=YG7JxH9kpgpp08Hjbt7dTZKdMofVQ9KdGZnlcU+qqW0=;
 b=Mz8SFleLiJfnna7tJHcmzJCQAXWvpe+WK4viRDAcWJra9ou5Cgf2s1QnjT4QwMzzjp
 MIBeZvnAx6x233y3BoDrGlDb8gokt+yg/mVheBCj1G2LaNSlGa73nliP2VTaJQXY5IuH
 BC8Y3o+V4oIZiddFWQZaSwPgMFIQMd+k16jXKN0H6zOuMk7waP2qN4M55sSPDTi5i18I
 1/1jYQFWI8xIGk35gT4YUOaWsTT62+V5eCF9+Ug47qfWSg1J+wsnfmR8El6M327xIaY5
 dhnOevknUyf1m87rBuAoMHL/aOrZlBgG/B+J4pEMphnuDf92017rn3MxIMs8PUhtyA6X
 hHXA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797941175; x=1798545975; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RUJct8FS/czYIt1apBAcjFpjxHC+oFRZw7cfs41q5hA=;
 b=ptUQgrDt+okAQNc/3Jyim4rlmTXvmWOPYolVpKOK0TBQyrB5qPqbX8262lZKfRmg+i
 +jRWknyEAqg2tbdqCMkgZphq0lU7PU03BZuQWglXLaWXtaohb8ARBN0dHtFIjMTl6EBx
 zTcotnuUDnfIQANM8OqJrMTbD5wp/e24aKL3S9tSWO5qblVNshgb0aa26ZZpNAIRToGQ
 gILf83HnwQ8CBxFNXREuYwda5baHUztub35vVCxWZ1DGefdBaqqH4yLwJK3XyDn08/r3
 fO8gyOv8AV+AOC7Q+yBQaYnPDEGw+KjHA/3ub2gSFVrH4n1Bmzoo0rNNgJZjno9jHrFr
 dDhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797941175; x=1798545975;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RUJct8FS/czYIt1apBAcjFpjxHC+oFRZw7cfs41q5hA=;
 b=wuZX7lsR5qbB0Fxb/ycJcNi/8+ITZVvy0v1CgK/RDr3JzogG2d5YJNZlV/h1dYz51R
 QyN5esBPTnCIgCu2Ms91NwaCag5jAWwE5UCCAMPrj5W//u+Ll0X5ljrF4WwJOViIN5zI
 MDS/oBLIxALuoUFM5BejAxc96E2S78PsSrnhmk+tDMskpujMyCHS/1QaztVNXPzVnBXx
 4QHyxnobHyCVWT0xiqcj7d8PhZO+7ZWODDWz1nXGHXZMWUCWu2p8U7dXU1143h+Inz0j
 L/6DeY22CBWALVU9EtZ776B6nhXCRMNhIT7oIexqHoFvT+7WGnZm6PNIk1UMTCuTVQhD
 3y0g==
X-Gm-Message-State: AB4q+uFvmV6w3l9gPlQ/OLBTmW/Suk/eqF/+X15iBb9cIzfFWNcxbt5l
 hHV9DLAjjogUVf1M5mRZrYRCLCNPvTdEohiihZVfMIGo/A5yAtWdFydjt7tZwsgw486GwXCq0bK
 CmS7HqXlQYwWzYkKPMCnfVY1XYTYb3eXjc3x6nHk=
X-Gm-Gg: AZFdTZcc/ScN3vJg2rZa659JSMLLBlmnRM+/XDQiVo8P6yu3zZQvcMqjWK9JiN4f6+1
 aTiGzToKXiXiSseqWFgZSUNl4Ms+BVPVPBBqysf6SoDBR+5mt2duBR5QagsepPU3qABRyLqE7QU
 +3awNabm/TH7+A6cWfCYf+P+BpcxlMSVrf9zJIiG4aQgvHu6CJprAoxPpF7Uf2p54rbhKa1rR8M
 Su26y9U5Z2Whtrx+ARuo+dhFLt+1gWEi/squ2Y1VduDg/Jcs+aa66g4DFONEs2D0SD3qnGSWRId
 WGrYGqOGUFI724CQ9nTKu0EGA2861d2mcGSXehPwImjHH3wW8yTzQfDegv3x/ZBJWD4NvtkniIn
 xq0mc9Kl3gp9TuPevCPjOXzCcQVfoubLQGDUhQTZA5u2cY37a2sQVsuLNCwLr7FLuBs1SPTuMx/
 uE/EqYOREYmfqiXk69uGN7wGqi42fsrFM=
X-Received: by 2002:a17:906:7954:b0:c59:aa6e:e4d1 with SMTP id
 a640c23a62f3a-c59ea81d294mr119997066b.36.1797941174509; Tue, 22 Dec 2026
 04:06:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217100117.2401617-1-radu.pascale@nxp.com>
 <20261217100117.2401617-7-radu.pascale@nxp.com>
In-Reply-To: <20261217100117.2401617-7-radu.pascale@nxp.com>
From: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 22 Dec 2026 06:06:02 -0600
X-Gm-Features: Aa3M54pR4l46kW2NJUYBbbvfRX8wpHZy45mZIdnbl2sC5K4no9rNhSBafoCwqTo
Message-ID: <CAHDi9tr+3weAafYqWF236g_iU1dR_5d6wuG3EAk=6wM-=vNG-g@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] hw/watchdog: Add i.MX LP WDOG implementation
To: Radu Pascale <radu.pascale@nxp.com>
Cc: qemu-devel@nongnu.org, Simona Toaca <simona.toaca@nxp.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::632;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x632.google.com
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>

El jue, 17 dic 2026 a la(s) 4:02=E2=80=AFa.m., Radu Pascale
(radu.pascale@nxp.com) escribi=C3=B3:
>
> From: Simona Toaca <simona.toaca@nxp.com>
>
> The lpwdt module is used in some i.MX platforms, such as the 91,
> 93 and 95. This implementation supports setting up the watchdog
> and the possibility of reconfiguration. Reconfiguration is done
> by unlocking it and writing all the needed registers. The watchdog
> automatically locks after reconfiguration. For now, the WINDOW
> option is not supported.
>
> Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
> Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
> ---
>  hw/watchdog/Kconfig              |   4 +
>  hw/watchdog/imx_lpwdog.c         | 309 +++++++++++++++++++++++++++++++
>  hw/watchdog/meson.build          |   1 +
>  hw/watchdog/trace-events         |   5 +
>  include/hw/watchdog/imx_lpwdog.h |  78 ++++++++
>  5 files changed, 397 insertions(+)
>  create mode 100644 hw/watchdog/imx_lpwdog.c
>  create mode 100644 include/hw/watchdog/imx_lpwdog.h
>
> diff --git a/hw/watchdog/Kconfig b/hw/watchdog/Kconfig
> index 55f77c5c84..30a17c4e6b 100644
> --- a/hw/watchdog/Kconfig
> +++ b/hw/watchdog/Kconfig
> @@ -22,6 +22,10 @@ config K230_WDT
>      bool
>      select PTIMER
>
> +config IMX_LPWDT
> +    bool
> +    select PTIMER
> +
>  config WDT_SBSA
>      bool
>
> diff --git a/hw/watchdog/imx_lpwdog.c b/hw/watchdog/imx_lpwdog.c
> new file mode 100644
> index 0000000000..cc6939ab6d
> --- /dev/null
> +++ b/hw/watchdog/imx_lpwdog.c
> @@ -0,0 +1,309 @@
> +/*
> + * i.MX LPWatchdog block emulation code
> + *
> + * Copyright 2025 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * Based on hw/watchdog/wdt_imx2.c
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "qapi/error.h"
> +#include "qemu/bitops.h"
> +#include "qemu/module.h"
> +#include "system/watchdog.h"
> +#include "system/reset.h"
> +#include "migration/vmstate.h"
> +#include "hw/core/qdev-properties.h"
> +
> +#include "hw/watchdog/imx_lpwdog.h"
> +#include "trace.h"
> +
> +static bool imx_lpwdt_is_configured(void *opaque)
> +{
> +    IMXLpWdtState *s =3D IMX_LPWDT(opaque);
> +
> +    if (!(s->cs & IMX_LPWDT_CS_WIN)) {
> +        /* Clear WIN bit because WIN is not enabled anyway */
> +        s->writable &=3D ~BIT(3);
> +    }
> +
> +    return (s->writable =3D=3D IMX_LPWDT_CONFIGURED);
> +}
> +
> +static void imx_lpwdt_update_timer(IMXLpWdtState *s, bool start)
> +{
> +    ptimer_transaction_begin(s->timer);
> +    ptimer_stop(s->timer);
> +
> +    if (start) {
> +        ptimer_set_limit(s->timer, s->toval, 1);
> +        ptimer_run(s->timer, 1);
> +    }
> +
> +    ptimer_transaction_commit(s->timer);
> +}
> +
> +static void imx_lpwdt_lock(void *opaque)
> +{
> +    trace_imx_lpwdt_msg("LOCK");
> +    IMXLpWdtState *s =3D IMX_LPWDT(opaque);
> +    s->cs &=3D ~IMX_LPWDT_CS_UL;
> +}
> +
> +static void imx_lpwdt_unlock(void *opaque)
> +{
> +    trace_imx_lpwdt_msg("UNLOCK");
> +    IMXLpWdtState *s =3D IMX_LPWDT(opaque);
> +    s->cs |=3D IMX_LPWDT_CS_UL;
> +    s->cs &=3D ~IMX_LPWDT_CS_RCS;
> +
> +    if (s->cs & IMX_LPWDT_CS_UPDATE) {
> +        s->writable =3D IMX_LPWDT_WRITABLE;
> +    }
> +}
> +
> +static void imx_lpwdt_refresh(void *opaque)
> +{
> +    trace_imx_lpwdt_msg("REFRESH");
> +    IMXLpWdtState *s =3D IMX_LPWDT(opaque);
> +    s->cnt =3D 0;
> +
> +    imx_lpwdt_update_timer(s, s->cs & IMX_LPWDT_CS_EN);
> +}
> +
> +static void imx_lpwdt_shadow_write(void *opaque, hwaddr addr,
> +                                   uint32_t value)
> +{
> +    IMXLpWdtState *s =3D IMX_LPWDT(opaque);
> +
> +    /* The WDOG is not writable */
> +    if (imx_lpwdt_is_configured(opaque)) {
> +        return;
> +    }
> +
> +    switch (addr) {
> +    case IMX_LPWDT_CS:
> +        s->shadow_cs =3D value;
> +        break;
> +    case IMX_LPWDT_TOVAL:
> +        s->shadow_toval =3D value;
> +        break;
> +    case IMX_LPWDT_WIN:
> +        s->shadow_win =3D value;
> +        break;
> +    default:
> +        return;
> +    }
> +
> +    /* Clear bit corresponding to the written register */
> +    s->writable &=3D ~BIT(addr >> 2);
> +
> +    /* Write final configuration */
> +    if (imx_lpwdt_is_configured(opaque)) {
> +        s->cs =3D s->shadow_cs;
> +        s->toval =3D s->shadow_toval;
> +        s->win =3D (s->cs & IMX_LPWDT_CS_WIN) ? s->shadow_win : s->win;
> +
> +        imx_lpwdt_lock(opaque);
> +
> +        /* Indicate that the watchdog reconfiguration was successful */
> +        s->cs |=3D IMX_LPWDT_CS_RCS;
> +
> +        trace_imx_lpwdt_msg("CONFIG SUCCESS");
> +
> +        imx_lpwdt_update_timer(s, s->cs & IMX_LPWDT_CS_EN);
> +    }
> +}
> +
> +static void imx_lpwdt_reset_hold(Object *obj, ResetType type)
> +{
> +    IMXLpWdtState *s =3D IMX_LPWDT(obj);
> +    trace_imx_lpwdt_msg("RESET");
> +
> +    ptimer_transaction_begin(s->timer);
> +    ptimer_stop(s->timer);
> +    ptimer_transaction_commit(s->timer);
> +
> +    s->writable =3D IMX_LPWDT_WRITABLE;
> +    s->cs =3D 0x00002900;
> +    s->cnt =3D 0;
> +    s->toval =3D BIT(10);
> +    s->win =3D 0;
> +    s->shadow_cs =3D 0;
> +    s->shadow_toval =3D 0;
> +    s->shadow_win =3D 0;
> +
> +    qemu_set_irq(s->irq, 0);
> +}
> +
> +static void imx_lpwdt_interrupt(void *opaque)
> +{
> +    IMXLpWdtState *s =3D IMX_LPWDT(opaque);
> +
> +    if (s->cs & IMX_LPWDT_CS_INT) {
> +        s->cs |=3D IMX_LPWDT_CS_FLG;
> +        trace_imx_lpwdt_msg("INTERRUPT");
> +        qemu_set_irq(s->irq, 1);
> +    }
> +}
> +
> +static void imx_lpwdt_expired(void *opaque)
> +{
> +    IMXLpWdtState *s =3D IMX_LPWDT(opaque);
> +
> +    if (s->cs & IMX_LPWDT_CS_EN) {
> +        imx_lpwdt_interrupt(opaque);
> +    }
> +}
> +
> +static uint64_t imx_lpwdt_read(void *opaque, hwaddr addr, unsigned int s=
ize)
> +{
> +    IMXLpWdtState *s =3D IMX_LPWDT(opaque);
> +    uint32_t value =3D 0;
> +
> +    switch (addr) {
> +    case IMX_LPWDT_CS:
> +        value =3D s->cs;
> +        break;
> +    case IMX_LPWDT_CNT:
> +        value =3D s->cnt =3D ptimer_get_count(s->timer);
> +        break;
> +    case IMX_LPWDT_TOVAL:
> +        value =3D s->toval;
> +        break;
> +    case IMX_LPWDT_WIN:
> +        value =3D s->win;
> +        break;
> +    }
> +
> +    trace_imx_lpwdt_read(addr, value);
> +    return value;
> +}
> +
> +static void imx_lpwdt_write(void *opaque, hwaddr addr,
> +                            uint64_t value, unsigned int size)
> +{
> +    IMXLpWdtState *s =3D IMX_LPWDT(opaque);
> +    trace_imx_lpwdt_write(addr, value);
> +
> +    if ((addr =3D=3D IMX_LPWDT_CS) && (value & IMX_LPWDT_CS_FLG)) {
> +        s->cs &=3D ~(IMX_LPWDT_CS_FLG);
> +        qemu_set_irq(s->irq, 0);
> +    }
> +
> +    if (addr =3D=3D IMX_LPWDT_CNT) {
> +        s->cnt =3D value;
> +
> +        if (s->cnt =3D=3D IMX_LPWDT_REFRESH_KEY) {
> +            imx_lpwdt_refresh(opaque);
> +        }
> +
> +        if (s->cnt =3D=3D IMX_LPWDT_UNLOCK_KEY) {
> +            imx_lpwdt_unlock(opaque);
> +        }
> +
> +        return;
> +    }
> +
> +    if (!(s->cs & IMX_LPWDT_CS_UL)) {
> +        return;
> +    }
> +
> +    imx_lpwdt_shadow_write(opaque, addr, value);
> +}
> +
> +static const MemoryRegionOps imx_lpwdt_ops =3D {
> +    .read  =3D imx_lpwdt_read,
> +    .write =3D imx_lpwdt_write,
> +    .endianness =3D DEVICE_LITTLE_ENDIAN,
> +    .impl =3D {
> +        /*
> +         * Our device would not work correctly if the guest was doing
> +         * unaligned access. This might not be a limitation on the
> +         * real device but in practice there is no reason for a guest
> +         * to access this device unaligned.
> +         */
> +        .min_access_size =3D 4,
> +        .max_access_size =3D 4,
> +        .unaligned =3D false,
> +    },
> +};
> +
> +static const VMStateDescription vmstate_imx_lpwdt =3D {
> +    .name =3D TYPE_IMX_LPWDT,
> +    .version_id =3D 1,
> +    .minimum_version_id =3D 1,
> +    .fields =3D (const VMStateField[]) {
> +        VMSTATE_UINT32(cs, IMXLpWdtState),
> +        VMSTATE_UINT32(cnt, IMXLpWdtState),
> +        VMSTATE_UINT32(toval, IMXLpWdtState),
> +        VMSTATE_UINT32(win, IMXLpWdtState),
> +        VMSTATE_UINT8(writable, IMXLpWdtState),
> +        VMSTATE_UINT32(shadow_cs, IMXLpWdtState),
> +        VMSTATE_UINT32(shadow_toval, IMXLpWdtState),
> +        VMSTATE_UINT32(shadow_win, IMXLpWdtState),
> +
> +        VMSTATE_PTIMER(timer, IMXLpWdtState),
> +        VMSTATE_END_OF_LIST()
> +    }
> +};
> +
> +static void imx_lpwdt_realize(DeviceState *dev, Error **errp)
> +{
> +    IMXLpWdtState *s =3D IMX_LPWDT(dev);
> +    SysBusDevice *sbd =3D SYS_BUS_DEVICE(dev);
> +
> +    if (!s->freq_khz) {
> +        error_setg(errp, "%s: freq-khz must be non-zero", TYPE_IMX_LPWDT=
);
> +        return;
> +    }
> +
> +    memory_region_init_io(&s->mmio, OBJECT(dev),
> +                          &imx_lpwdt_ops, s,
> +                          TYPE_IMX_LPWDT,
> +                          IMX_LPWDT_MMIO_SIZE);
> +    sysbus_init_mmio(sbd, &s->mmio);
> +    sysbus_init_irq(sbd, &s->irq);
> +
> +    s->timer =3D ptimer_init(imx_lpwdt_expired, s,
> +                           PTIMER_POLICY_TRIGGER_ONLY_ON_DECREMENT |
> +                           PTIMER_POLICY_NO_COUNTER_ROUND_DOWN);
> +    ptimer_transaction_begin(s->timer);
> +    ptimer_set_freq(s->timer,  s->freq_khz * 1000);
> +    ptimer_set_limit(s->timer, UINT16_MAX, 1);
> +    ptimer_transaction_commit(s->timer);
> +}
> +
> +static const Property imx_lpwdt_properties[] =3D {
> +    DEFINE_PROP_UINT8("freq-khz", IMXLpWdtState, freq_khz, 32),
> +};
> +
> +static void imx_lpwdt_class_init(ObjectClass *klass, const void *data)
> +{
> +    DeviceClass *dc =3D DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> +
> +    dc->realize =3D imx_lpwdt_realize;
> +    rc->phases.hold =3D imx_lpwdt_reset_hold;
> +    device_class_set_props(dc, imx_lpwdt_properties);
> +    dc->vmsd =3D &vmstate_imx_lpwdt;
> +    dc->desc =3D "i.MX LP Watchdog timer";
> +    set_bit(DEVICE_CATEGORY_WATCHDOG, dc->categories);
> +}
> +
> +static const TypeInfo imx_lpwdt_info =3D {
> +    .name          =3D TYPE_IMX_LPWDT,
> +    .parent        =3D TYPE_SYS_BUS_DEVICE,
> +    .instance_size =3D sizeof(IMXLpWdtState),
> +    .class_init    =3D imx_lpwdt_class_init,
> +};
> +
> +static void imx_lpwdt_register_type(void)
> +{
> +    type_register_static(&imx_lpwdt_info);
> +}
> +type_init(imx_lpwdt_register_type)
> diff --git a/hw/watchdog/meson.build b/hw/watchdog/meson.build
> index 5edae65a36..a71dd4b455 100644
> --- a/hw/watchdog/meson.build
> +++ b/hw/watchdog/meson.build
> @@ -7,5 +7,6 @@ system_ss.add(when: 'CONFIG_WDT_DIAG288', if_true: files(=
'wdt_diag288.c'))
>  system_ss.add(when: 'CONFIG_ASPEED_SOC', if_true: files('wdt_aspeed.c'))
>  system_ss.add(when: 'CONFIG_WDT_IMX2', if_true: files('wdt_imx2.c'))
>  system_ss.add(when: 'CONFIG_K230_WDT', if_true: files('k230_wdt.c'))
> +system_ss.add(when: 'CONFIG_IMX_LPWDT', if_true: files('imx_lpwdog.c'))
>  system_ss.add(when: 'CONFIG_WDT_SBSA', if_true: files('sbsa_gwdt.c'))
>  specific_ss.add(when: 'CONFIG_PSERIES', if_true: files('spapr_watchdog.c=
'))
> diff --git a/hw/watchdog/trace-events b/hw/watchdog/trace-events
> index 5963943d5d..f6b332c921 100644
> --- a/hw/watchdog/trace-events
> +++ b/hw/watchdog/trace-events
> @@ -23,6 +23,11 @@ imx2_wdt_write(const char *qom_path, uint32_t addr, ui=
nt16_t data) "%s: [0x%" PR
>  imx2_wdt_interrupt(const char *qom_path) "%s"
>  imx2_wdt_expired(const char *qom_path) "%s"
>
> +# imx_lpwdog.c
> +imx_lpwdt_msg(const char *func)    "%s"
> +imx_lpwdt_read(uint64_t addr, uint32_t value) "addr 0x%"PRIx64" value 0x=
%"PRIx32
> +imx_lpwdt_write(uint64_t addr, uint64_t value) "addr 0x%"PRIx64" value 0=
x%"PRIx64
> +
>  # spapr_watchdog.c
>  spapr_watchdog_start(uint64_t flags, uint64_t num, uint64_t timeout) "Fl=
ags 0x%" PRIx64 " num=3D%" PRId64 " %" PRIu64 "ms"
>  spapr_watchdog_stop(uint64_t num, uint64_t ret) "num=3D%" PRIu64 " ret=
=3D%" PRId64
> diff --git a/include/hw/watchdog/imx_lpwdog.h b/include/hw/watchdog/imx_l=
pwdog.h
> new file mode 100644
> index 0000000000..dfaefdf995
> --- /dev/null
> +++ b/include/hw/watchdog/imx_lpwdog.h
> @@ -0,0 +1,78 @@
> +/*
> + * i.MX LPWatchdog block emulation code
> + *
> + * Copyright 2025 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * Based on hw/watchdog/wdt_imx2.c
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#ifndef IMX_LPWDT_H
> +#define IMX_LPWDT_H
> +
> +#include "qemu/bitops.h"
> +#include "hw/core/sysbus.h"
> +#include "hw/core/irq.h"
> +#include "hw/core/ptimer.h"
> +#include "qom/object.h"
> +
> +#define TYPE_IMX_LPWDT "imx.lpwdt"
> +OBJECT_DECLARE_SIMPLE_TYPE(IMXLpWdtState, IMX_LPWDT)
> +
> +enum IMXLpWdtRegisters {
> +    IMX_LPWDT_CS  =3D 0x0,   /* Control and Status */
> +    IMX_LPWDT_CNT  =3D 0x4,  /* Counter */
> +    IMX_LPWDT_TOVAL =3D 0x8, /* Timeout Value */
> +    IMX_LPWDT_WIN =3D 0xC,   /* Watchdog Window */
> +};
> +
> +#define IMX_LPWDT_MMIO_SIZE 0x10
> +
> +/* Control Register definitions */
> +#define IMX_LPWDT_CS_STOP        BIT(0)                 /* STOP Enable *=
/
> +#define IMX_LPWDT_CS_WAIT        BIT(1)                 /* WAIT Enable *=
/
> +#define IMX_LPWDT_CS_DEBUG       BIT(2)                 /* Debug Enable =
*/
> +#define IMX_LPWDT_CS_TEST        (BIT(3) | BIT(4))      /* Test */
> +#define IMX_LPWDT_CS_UPDATE      BIT(5)                 /* Updates Allow=
ed */
> +#define IMX_LPWDT_CS_INT         BIT(6)                 /* Interrupt */
> +#define IMX_LPWDT_CS_EN          BIT(7)                 /* WDOG Enable *=
/
> +#define IMX_LPWDT_CS_CLK         (BIT(8) | BIT(9))      /* Clock */
> +#define IMX_LPWDT_CS_RCS         BIT(10)                /* Reconfig Succ=
ess */
> +#define IMX_LPWDT_CS_UL          BIT(11)                /* Unlock Status=
 */
> +#define IMX_LPWDT_CS_PRES        BIT(12)                /* Prescaler */
> +#define IMX_LPWDT_CS_32EN        BIT(13)                /* 32-bit */
> +#define IMX_LPWDT_CS_FLG         BIT(14)                /* Interrupt occ=
urred */
> +#define IMX_LPWDT_CS_WIN         BIT(15)                /* Window mode e=
nable */
> +
> +#define IMX_LPWDT_REFRESH_KEY    (0xB480A602)
> +#define IMX_LPWDT_UNLOCK_KEY     (0xD928C520)
> +
> +#define IMX_LPWDT_WRITABLE      (BIT(0) | BIT(2) | BIT(3))
> +#define IMX_LPWDT_CONFIGURED    (0x0)
> +
> +struct IMXLpWdtState {
> +    /* <private> */
> +    SysBusDevice parent_obj;
> +
> +    /*< public >*/
> +    MemoryRegion mmio;
> +    qemu_irq irq;
> +
> +    struct ptimer_state *timer;
> +    uint8_t freq_khz;
> +
> +    uint8_t writable;
> +    uint32_t cs;
> +    uint32_t cnt;
> +    uint32_t toval;
> +    uint32_t win;
> +
> +    uint32_t shadow_cs;
> +    uint32_t shadow_toval;
> +    uint32_t shadow_win;
> +};
> +
> +#endif /* IMX_LPWDT_H */
> --
> 2.53.0
>
>

