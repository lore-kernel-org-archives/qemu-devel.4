Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06192606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLyWCk1f
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfyaM-0000Pd-Sx; Tue, 22 Dec 2026 07:03:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xfyaF-0000NO-Sv
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 07:03:13 -0500
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xfyaC-00004z-Mr
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 07:03:11 -0500
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c566eb60272so125626866b.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 04:03:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797940987; cv=none;
 d=google.com; s=arc-20260327;
 b=KQHkWHFcRmJnyHTvHdXkECBJJBL6IBTLCJeapYN+ZyvmO/fKgetG9/9xHBcWlsuQVV
 o/O8m1Zp71Sy7iSuawK195AAeRyLJeezSRdGJEkLT1wBxTI/YP0SvdM4wAmNIkgtVR2L
 KRO0d+a7KxB6jshKHhdL/NGmHdJ5KUos4q+FjrjrG1sjry/BcAbiejvWgOv5ZAyoJnSj
 cARAWfRZw89svonpnDui8+abugAFGk8cP49J4LjwxnBXuteTXNtuG8bFPTLbN+nmyYM9
 eYE3ga0ea58dOVJe/si4d+2fwcO8+DxREd14AwIwxLUZyFFGXL9ZoCZyArvpXdwKgIkj
 m8yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=L90tyBxnWxSxWaWoHRPHDiYSB8FBN2NP0qY+NQwBPgs=;
 fh=KX/JuILfwUCWVILbLtm8JEPtBDJme1cLauDhuvBxAFE=;
 b=butwgyH+KLG+uL7s9avjG/kReyWtYhLZInGIn91YrXIkuc5yYEmsHTR+n+biCRE6UW
 EsKeK373vjpApi9jrWAs0Qiw1p8t/VYzjHV8brVeSmBQpy7WOJ7Y7jDvSB5m9k2KvIvt
 +QOTI3ahFRkG1metw+A6oay3kvRDqc4QUKEjxlfjPscup+BD32JfN6zVRqmkNNIOKfWW
 k+6OVtBwnnLczOoj6/A69rBaFLnePmk7DSKIho1WxIbfIfsKHulY8+wacCJ7nocBzhfr
 fTtcFr82AumG1zqwSfHxMOc3tny1ZgwXPakGb+1KrjNEvxJmgNLgduXrIn8cseXIp7QW
 NYnA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797940987; x=1798545787; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=L90tyBxnWxSxWaWoHRPHDiYSB8FBN2NP0qY+NQwBPgs=;
 b=NLyWCk1fJ4FN4jkDG7jtxQeKVnNznTHIpNxm34dkVUjWXWcRHkgLLN0BC740Lgg/uM
 p6piJxaZ0fCUyS3KZNl6fTjPdR7uLVXGTYIf2UT/8eqZPTnxp6N5Vg/2XYzSP7CrMFg0
 W068Y1Ce3Lldyy50Kdtr8IJpHV+Zw2v086HTE3ncw2BtH/qgFYgyRng+U5zLPV3yu7sZ
 5taD4B18T8gpNgBI8OtW6+/PWSNRnT30OR35TubE4OygXOGqrwPVzxez+MDd339WXMpu
 +4/5zv5X9gXv4HRcrZC0T9LiP6Lg8MjLSuz7saLcaC9l4Kyyi900XmBQ2gJ+mStzp9pX
 r1/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797940987; x=1798545787;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=L90tyBxnWxSxWaWoHRPHDiYSB8FBN2NP0qY+NQwBPgs=;
 b=Osb6hwvT9bWiDc0xCT/Z3DSigQAuO3hLXirPdwPJwNV4AWqNblO5RJ+7ZX/PialuGa
 pJvr8bC/5vLv31Npz86ZnMiz0Fvi+5KE59pvxpLVlSmzOdKx8o/T4rgSKJl/1U1i0VOF
 Mel/rLIyBf/EgpFhMR9PYDCfR2r3HrI3ARqk21u8craCWAsb2UwvxEnREF6Gb4u6eMBK
 kkyrhZXhjx8CwDoSyTbkhrlf7UtxXMIzvjtIfiqG6eBg7bWO39tPbvt2qIQ91EXxxr/x
 7TjCt4TRLZ88AKoFSkF7X3ixbXNgkOntrpfLENxCUByTwGfb8m24/nJ+vETsTvD59j7D
 AsGQ==
X-Gm-Message-State: AB4q+uEQyM5+AK8Vz+R5LZ42FZg/P8RN9JXXhU5YNrT4NNAoqCreCw8N
 jnHjBPlwtFRNj2I5V55OzTHhDO7n8WYvtWn1e6AJoxUUmgRpghQeNozGC9Qf+WsjvSt+KIz06Oz
 JHzuQRqc2Hc1kPciIwnXpzS9jzgv5JRs=
X-Gm-Gg: AZFdTZdou270DfEjCpuMtnB57reQMfXwAOND0Sn0R779nkNxwUb2fvaR9l2wc+gd5s/
 v9M1iVVd/C/cavoqxgOn/1+2F69zzRneX63E7wfpHlvOjNeHTDLTj/eM7CI2iYPxZsLJR0bkRxo
 /McY4z/N1O8xyyRuF9oPS0Twy9BqN43k8m6rDyvgAN2AZaiseoKrw14E7iExrcnNRmegSwe3a8F
 iTodNWXKw2Kbugw7xNdPzEnMfAKKGS0ma0SkcEQWhKXlfggoIu9CNEc/pjuA8MzbojABXOfl4Nf
 U11eg4phEC8CEHVVFPS2G/Lcps5nqzm6n/akHh4Og17jKrFAEyxOqAfBOiXKc8i76TWjD5JkI1R
 VPN37lLBElacZmYp9pna5tYRp+1iJFaIomEf9opi58uA2sijECfC91BKVhvaVXJsChPDDOc2O1e
 96k9qEtufGXfXJ2mRl/GoR2uUlkkccmVVSBvNeSxC2qMBfLmZNHx3S
X-Received: by 2002:a17:907:86a1:b0:c51:5589:355f with SMTP id
 a640c23a62f3a-c59ea5e33f7mr134245766b.5.1797940986580; Tue, 22 Dec 2026
 04:03:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217100117.2401617-1-radu.pascale@nxp.com>
 <20261217100117.2401617-3-radu.pascale@nxp.com>
In-Reply-To: <20261217100117.2401617-3-radu.pascale@nxp.com>
From: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 22 Dec 2026 06:02:54 -0600
X-Gm-Features: Aa3M54p1aMpr8Zel94LiNuMvhUBgCNd89EI16QEec9TXkitgL27sjQ5hqlqeLg4
Message-ID: <CAHDi9tobg-YQwbfUje=xDnEiCKhFB2wr9LzZO2MvNBx02mM1Cw@mail.gmail.com>
Subject: Re: [PATCH v2 2/7] hw/misc: Add i.MX95 CCM implementation
To: Radu Pascale <radu.pascale@nxp.com>
Cc: qemu-devel@nongnu.org, Simona Toaca <simona.toaca@nxp.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x631.google.com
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
> The Clock Control Module implementation provides the needed register
> interface for the software to set/read clock frequencies and other
> settings with which this module is concerned. Internally, no clock
> frequencies are computed yet, since there is no need.
>
> Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
> Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
> ---
>  hw/misc/Kconfig             |   4 +
>  hw/misc/imx95_ccm.c         | 475 ++++++++++++++++++++++++++++++++++++
>  hw/misc/meson.build         |   1 +
>  hw/misc/trace-events        |  10 +
>  include/hw/misc/imx95_ccm.h |  87 +++++++
>  5 files changed, 577 insertions(+)
>  create mode 100644 hw/misc/imx95_ccm.c
>  create mode 100644 include/hw/misc/imx95_ccm.h
>
> diff --git a/hw/misc/Kconfig b/hw/misc/Kconfig
> index b9f95bc5ba..cadfcac789 100644
> --- a/hw/misc/Kconfig
> +++ b/hw/misc/Kconfig
> @@ -137,6 +137,10 @@ config FSL_IMX8MP_CCM
>  config FSL_IMX95_ANALOG
>      bool
>
> +config FSL_IMX95_CCM
> +    bool
> +    select IMX_CCM
> +
>  config STM32_RCC
>      bool
>
> diff --git a/hw/misc/imx95_ccm.c b/hw/misc/imx95_ccm.c
> new file mode 100644
> index 0000000000..3ffb074ce7
> --- /dev/null
> +++ b/hw/misc/imx95_ccm.c
> @@ -0,0 +1,475 @@
> +/*
> + * i.MX 95 CCM IP block emulation code
> + *
> + * Copyright 2025 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * Based on hw/misc/imx8mp_ccm.c
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "qemu/log.h"
> +
> +#include "hw/misc/imx95_ccm.h"
> +#include "migration/vmstate.h"
> +#include "qapi/error.h"
> +#include "trace.h"
> +
> +#define CLOCK_ROOT_INDEX(offset)   ((offset) / 0x80)
> +#define CLOCK_ROOT_BITOP(offset)   ((offset) % 0x80)
> +
> +#define GPR_INDEX(offset)   ((offset) >> 4)
> +#define GPR_BITOP(offset)   ((offset) & (hwaddr)0xF)
> +
> +#define OSCPLL_LPCG_INDEX(offset)   ((offset) / 0x40)
> +#define OSCPLL_LPCG_REG(offset)     (((offset) % 0x40) >> 2)
> +
> +#define CCM_AUTHEN_RESET        (0xFFFF0000)
> +#define CCM_STATUS1_RESET       (0x0000FFFF)
> +#define OSCPLL_DIRECT_RESET     (0x00000001)
> +#define LPCG_DIRECT_RESET       (0x000F0001)
> +#define CCM_DIRECT_ON           BIT(0)
> +#define CCM_STATUS0_ON          BIT(0)
> +
> +static void imx95_ccm_reset_hold(Object *obj, ResetType type)
> +{
> +    IMX95CCMState *s =3D IMX95_CCM(obj);
> +    int i;
> +
> +    memset(s->clk_root, 0, sizeof(s->clk_root));
> +    memset(s->gpr, 0, sizeof(s->gpr));
> +    memset(s->oscpll, 0, sizeof(s->oscpll));
> +    memset(s->lpcg, 0, sizeof(s->lpcg));
> +
> +    for (i =3D 0; i < IMX95_CCM_CLK_ROOTS_MAX; i++) {
> +        s->clk_root[IMX95_CLOCK_ROOT_AUTHEN][i] =3D CCM_AUTHEN_RESET;
> +    }
> +
> +    /* Odd columns hold the GPR AUTHEN registers */
> +    for (i =3D 1; i < IMX95_CCM_GPR_MAX; i +=3D 2) {
> +        s->gpr[IMX95_GPR_SHARED][i] =3D CCM_AUTHEN_RESET;
> +        s->gpr[IMX95_GPR_PRIVATE][i] =3D CCM_AUTHEN_RESET;
> +    }
> +
> +    for (i =3D 0; i < IMX95_CCM_OSCPLL_MAX; i++) {
> +        s->oscpll[IMX95_OSCPLL_DIRECT][i] =3D OSCPLL_DIRECT_RESET;
> +        s->oscpll[IMX95_OSCPLL_STATUS0][i] =3D CCM_STATUS0_ON;
> +        s->oscpll[IMX95_OSCPLL_STATUS1][i] =3D CCM_STATUS1_RESET;
> +        s->oscpll[IMX95_OSCPLL_AUTHEN][i] =3D CCM_AUTHEN_RESET;
> +    }
> +
> +    for (i =3D 0; i < IMX95_CCM_LPCG_MAX; i++) {
> +        s->lpcg[IMX95_LPCG_DIRECT][i] =3D LPCG_DIRECT_RESET;
> +        s->lpcg[IMX95_LPCG_STATUS0][i] =3D CCM_STATUS0_ON;
> +        s->lpcg[IMX95_LPCG_STATUS1][i] =3D CCM_STATUS1_RESET;
> +        s->lpcg[IMX95_LPCG_AUTHEN][i] =3D CCM_AUTHEN_RESET;
> +    }
> +}
> +
> +enum {
> +    CLOCK_ROOT_BITOP_NONE   =3D 0x00,
> +    CLOCK_ROOT_BITOP_SET    =3D 0x04,
> +    CLOCK_ROOT_BITOP_CLR    =3D 0x08,
> +    CLOCK_ROOT_BITOP_TOG    =3D 0x0C,
> +    CLOCK_ROOT_BITOP_STATUS =3D 0x20,
> +    CLOCK_ROOT_BITOP_AUTHEN =3D 0x30
> +};
> +
> +enum {
> +    GPR_BITOP_NONE   =3D 0x00,
> +    GPR_BITOP_SET    =3D 0x04,
> +    GPR_BITOP_CLR    =3D 0x08,
> +    GPR_BITOP_TOG    =3D 0x0C,
> +};
> +
> +static const char *clk_root_regs[] =3D {
> +    [CLOCK_ROOT_BITOP_NONE]    =3D "CTRL",
> +    [CLOCK_ROOT_BITOP_SET]     =3D "CTRL SET",
> +    [CLOCK_ROOT_BITOP_CLR]     =3D "CTRL CLR",
> +    [CLOCK_ROOT_BITOP_TOG]     =3D "CTRL TOG",
> +    [CLOCK_ROOT_BITOP_STATUS]  =3D "STATUS",
> +    [CLOCK_ROOT_BITOP_AUTHEN]  =3D "AUTHEN",
> +};
> +
> +static const char *oscpll_lpcg_regs[IMX95_OSCPLL_MAX_REGS] =3D {
> +    [IMX95_OSCPLL_DIRECT]      =3D "DIRECT",
> +    [IMX95_OSCPLL_LPM_STATUS0] =3D "LPM_STATUS0",
> +    [IMX95_OSCPLL_LPM_STATUS1] =3D "LPM_STATUS1",
> +    [IMX95_OSCPLL_LPM0]        =3D "LPM0",
> +    [IMX95_OSCPLL_LPM1]        =3D "LPM1",
> +    [IMX95_OSCPLL_LPM_CUR]     =3D "LPM_CUR",
> +    [IMX95_OSCPLL_STATUS0]     =3D "STATUS0",
> +    [IMX95_OSCPLL_STATUS1]     =3D "STATUS1",
> +    [IMX95_OSCPLL_AUTHEN]      =3D "AUTHEN",
> +};
> +
> +static uint64_t imx95_clk_root_read(void *opaque, hwaddr offset,
> +                                    unsigned size)
> +{
> +    IMX95CCMState *s =3D IMX95_CCM(opaque);
> +    const uint32_t bitop =3D CLOCK_ROOT_BITOP(offset);
> +    const uint32_t index =3D CLOCK_ROOT_INDEX(offset);
> +    uint64_t value =3D 0;
> +
> +    switch (bitop) {
> +    case CLOCK_ROOT_BITOP_NONE:
> +    case CLOCK_ROOT_BITOP_SET:
> +    case CLOCK_ROOT_BITOP_CLR:
> +    case CLOCK_ROOT_BITOP_TOG:
> +        value =3D s->clk_root[IMX95_CLOCK_ROOT_CONTROL][index];
> +        break;
> +    case CLOCK_ROOT_BITOP_STATUS:
> +        value =3D s->clk_root[IMX95_CLOCK_ROOT_STATUS][index];
> +        break;
> +    case CLOCK_ROOT_BITOP_AUTHEN:
> +        value =3D s->clk_root[IMX95_CLOCK_ROOT_AUTHEN][index];
> +        break;
> +    default:
> +        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset 0x%" HWADDR_PRIx =
"\n",
> +                      __func__, offset);
> +        return 0;
> +    }
> +
> +    trace_imx95_ccm_clk_root_read(index, clk_root_regs[bitop], value);
> +
> +    return value;
> +}
> +
> +static void imx95_clk_root_write(void *opaque, hwaddr offset,
> +                                 uint64_t value, unsigned size)
> +{
> +    IMX95CCMState *s =3D IMX95_CCM(opaque);
> +    const uint32_t bitop =3D CLOCK_ROOT_BITOP(offset);
> +    const uint32_t index =3D CLOCK_ROOT_INDEX(offset);
> +
> +    switch (bitop) {
> +    case CLOCK_ROOT_BITOP_NONE:
> +        s->clk_root[IMX95_CLOCK_ROOT_CONTROL][index] =3D value;
> +        break;
> +    case CLOCK_ROOT_BITOP_SET:
> +        s->clk_root[IMX95_CLOCK_ROOT_CONTROL][index] |=3D value;
> +        break;
> +    case CLOCK_ROOT_BITOP_CLR:
> +        s->clk_root[IMX95_CLOCK_ROOT_CONTROL][index] &=3D ~value;
> +        break;
> +    case CLOCK_ROOT_BITOP_TOG:
> +        s->clk_root[IMX95_CLOCK_ROOT_CONTROL][index] ^=3D value;
> +        break;
> +    case CLOCK_ROOT_BITOP_STATUS:
> +        qemu_log_mask(LOG_GUEST_ERROR,
> +                      "%s: write to read-only offset 0x%" HWADDR_PRIx "\=
n",
> +                      __func__, offset);
> +        return;
> +    case CLOCK_ROOT_BITOP_AUTHEN:
> +        s->clk_root[IMX95_CLOCK_ROOT_AUTHEN][index] =3D value;
> +        break;
> +    default:
> +        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset 0x%" HWADDR_PRIx =
"\n",
> +                      __func__, offset);
> +        return;
> +    }
> +
> +    trace_imx95_ccm_clk_root_write(index, clk_root_regs[bitop], value);
> +}
> +
> +static uint64_t imx95_gpr_read(void *opaque, hwaddr offset, unsigned siz=
e)
> +{
> +    IMX95CCMState *s =3D IMX95_CCM(opaque);
> +    const uint32_t row =3D offset / GPR_PRIVATE_BASE_OFFSET;
> +    const uint32_t col =3D GPR_INDEX(offset % GPR_PRIVATE_BASE_OFFSET);
> +    uint64_t value;
> +
> +    if (col >=3D IMX95_CCM_GPR_MAX) {
> +        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset %" HWADDR_PRIx "\=
n",
> +                      __func__, offset);
> +        return 0;
> +    }
> +
> +    value =3D s->gpr[row][col];
> +
> +    trace_imx95_ccm_gpr_read(row =3D=3D IMX95_GPR_PRIVATE ? "PRIVATE" : =
"SHARED",
> +                             col / 2, col % 2 ? "_AUTHEN" : "", value);
> +
> +    return value;
> +}
> +
> +static void imx95_gpr_write(void *opaque, hwaddr offset,
> +                            uint64_t value, unsigned size)
> +{
> +    IMX95CCMState *s =3D IMX95_CCM(opaque);
> +    const uint32_t row =3D offset / GPR_PRIVATE_BASE_OFFSET;
> +    const uint32_t col =3D GPR_INDEX(offset % GPR_PRIVATE_BASE_OFFSET);
> +    const uint32_t bitop =3D GPR_BITOP(offset);
> +
> +    if (col >=3D IMX95_CCM_GPR_MAX) {
> +        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset %" HWADDR_PRIx "\=
n",
> +                      __func__, offset);
> +        return;
> +    }
> +
> +    switch (bitop) {
> +    case GPR_BITOP_NONE:
> +        s->gpr[row][col] =3D value;
> +        break;
> +    case GPR_BITOP_SET:
> +        s->gpr[row][col] |=3D value;
> +        break;
> +    case GPR_BITOP_CLR:
> +        s->gpr[row][col] &=3D ~value;
> +        break;
> +    case GPR_BITOP_TOG:
> +        s->gpr[row][col] ^=3D value;
> +        break;
> +    }
> +
> +    trace_imx95_ccm_gpr_write(row =3D=3D IMX95_GPR_PRIVATE ? "PRIVATE" :=
 "SHARED",
> +                              col / 2, col % 2 ? "_AUTHEN" : "", value);
> +}
> +
> +static uint64_t imx95_oscpll_read(void *opaque, hwaddr offset,
> +                                  unsigned size)
> +{
> +    IMX95CCMState *s =3D IMX95_CCM(opaque);
> +    const uint32_t reg =3D OSCPLL_LPCG_REG(offset);
> +    const uint32_t index =3D OSCPLL_LPCG_INDEX(offset);
> +    uint64_t value;
> +
> +    if (reg >=3D IMX95_OSCPLL_MAX_REGS || index >=3D IMX95_CCM_OSCPLL_MA=
X) {
> +        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset %" HWADDR_PRIx "\=
n",
> +                      __func__, offset);
> +        return 0;
> +    }
> +
> +    value =3D s->oscpll[reg][index];
> +
> +    trace_imx95_ccm_oscpll_read(index, oscpll_lpcg_regs[reg], value);
> +
> +    return value;
> +}
> +
> +static void imx95_oscpll_write(void *opaque, hwaddr offset,
> +                               uint64_t value, unsigned size)
> +{
> +    IMX95CCMState *s =3D IMX95_CCM(opaque);
> +    const uint32_t reg =3D OSCPLL_LPCG_REG(offset);
> +    const uint32_t index =3D OSCPLL_LPCG_INDEX(offset);
> +
> +    if (reg >=3D IMX95_OSCPLL_MAX_REGS || index >=3D IMX95_CCM_OSCPLL_MA=
X) {
> +        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset %" HWADDR_PRIx "\=
n",
> +                      __func__, offset);
> +        return;
> +    }
> +
> +    switch (reg) {
> +    case IMX95_OSCPLL_DIRECT:
> +    case IMX95_OSCPLL_LPM0:
> +    case IMX95_OSCPLL_LPM1:
> +    case IMX95_OSCPLL_AUTHEN:
> +        s->oscpll[reg][index] =3D value;
> +        break;
> +    default:
> +        qemu_log_mask(LOG_GUEST_ERROR,
> +                      "%s: Write to read-only %s at 0x%" HWADDR_PRIx "\n=
",
> +                      __func__, oscpll_lpcg_regs[reg], offset);
> +        break;
> +    }
> +
> +    trace_imx95_ccm_oscpll_write(index, oscpll_lpcg_regs[reg], value);
> +}
> +
> +static uint64_t imx95_lpcg_read(void *opaque, hwaddr offset,
> +                                unsigned size)
> +{
> +    IMX95CCMState *s =3D IMX95_CCM(opaque);
> +    const uint32_t reg =3D OSCPLL_LPCG_REG(offset);
> +    const uint32_t index =3D OSCPLL_LPCG_INDEX(offset);
> +    uint64_t value;
> +
> +    if (reg >=3D IMX95_LPCG_MAX_REGS || index >=3D IMX95_CCM_LPCG_MAX) {
> +        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset %" HWADDR_PRIx "\=
n",
> +                      __func__, offset);
> +        return 0;
> +    }
> +
> +    value =3D s->lpcg[reg][index];
> +
> +    trace_imx95_ccm_lpcg_read(index, oscpll_lpcg_regs[reg], value);
> +
> +    return value;
> +}
> +
> +static void imx95_lpcg_write(void *opaque, hwaddr offset,
> +                             uint64_t value, unsigned size)
> +{
> +    IMX95CCMState *s =3D IMX95_CCM(opaque);
> +    const uint32_t reg =3D OSCPLL_LPCG_REG(offset);
> +    const uint32_t index =3D OSCPLL_LPCG_INDEX(offset);
> +
> +    if (reg >=3D IMX95_LPCG_MAX_REGS || index >=3D IMX95_CCM_LPCG_MAX) {
> +        qemu_log_mask(LOG_GUEST_ERROR, "%s: Bad offset %" HWADDR_PRIx "\=
n",
> +                      __func__, offset);
> +        return;
> +    }
> +
> +    trace_imx95_ccm_lpcg_write(index, oscpll_lpcg_regs[reg], value);
> +
> +    switch (reg) {
> +    case IMX95_LPCG_DIRECT:
> +        s->lpcg[reg][index] =3D value;
> +        if (value & CCM_DIRECT_ON) {
> +            s->lpcg[IMX95_LPCG_STATUS0][index] |=3D CCM_STATUS0_ON;
> +        } else {
> +            s->lpcg[IMX95_LPCG_STATUS0][index] &=3D ~CCM_STATUS0_ON;
> +        }
> +        break;
> +    case IMX95_LPCG_LPM0:
> +    case IMX95_LPCG_LPM1:
> +    case IMX95_LPCG_LPM_CUR:
> +    case IMX95_LPCG_AUTHEN:
> +        s->lpcg[reg][index] =3D value;
> +        break;
> +    default:
> +        qemu_log_mask(LOG_GUEST_ERROR,
> +                      "%s: write to read-only %s at 0x%" HWADDR_PRIx "\n=
",
> +                      __func__, oscpll_lpcg_regs[reg], offset);
> +        break;
> +    }
> +}
> +
> +#define IMX95_CCM_VALID_ACCESS \
> +    .valid =3D {                 \
> +        .min_access_size =3D 4,  \
> +        .max_access_size =3D 4,  \
> +        .unaligned =3D false,    \
> +    }
> +
> +static const struct MemoryRegionOps imx95_ccm_ops[] =3D {
> +    {
> +        .read =3D imx95_clk_root_read,
> +        .write =3D imx95_clk_root_write,
> +        .endianness =3D DEVICE_LITTLE_ENDIAN,
> +        .impl =3D {
> +            .min_access_size =3D 4,
> +            .max_access_size =3D 4,
> +            .unaligned =3D false,
> +        },
> +        IMX95_CCM_VALID_ACCESS,
> +    },
> +    {
> +        .read =3D imx95_gpr_read,
> +        .write =3D imx95_gpr_write,
> +        .endianness =3D DEVICE_LITTLE_ENDIAN,
> +        .impl =3D {
> +            .min_access_size =3D 4,
> +            .max_access_size =3D 4,
> +            .unaligned =3D false,
> +        },
> +        IMX95_CCM_VALID_ACCESS,
> +    },
> +    {
> +        .read =3D imx95_oscpll_read,
> +        .write =3D imx95_oscpll_write,
> +        .endianness =3D DEVICE_LITTLE_ENDIAN,
> +        .impl =3D {
> +            .min_access_size =3D 4,
> +            .max_access_size =3D 4,
> +            .unaligned =3D false,
> +        },
> +        IMX95_CCM_VALID_ACCESS,
> +    },
> +    {
> +        .read =3D imx95_lpcg_read,
> +        .write =3D imx95_lpcg_write,
> +        .endianness =3D DEVICE_LITTLE_ENDIAN,
> +        .impl =3D {
> +            .min_access_size =3D 4,
> +            .max_access_size =3D 4,
> +            .unaligned =3D false,
> +        },
> +        IMX95_CCM_VALID_ACCESS,
> +    },
> +};
> +
> +static void imx95_ccm_init(Object *obj)
> +{
> +    SysBusDevice *sd =3D SYS_BUS_DEVICE(obj);
> +    IMX95CCMState *s =3D IMX95_CCM(obj);
> +    int i;
> +
> +    struct {
> +        MemoryRegion *region;
> +        hwaddr offset;
> +        uint64_t size;
> +        const char *name;
> +    } imx95_ccm_mem_regs[] =3D {
> +        { &s->clk_root_mem, 0x0,
> +          IMX95_CCM_CLK_ROOTS_MEM_SIZE, TYPE_IMX95_CCM ".clkroot" },
> +        { &s->gpr_mem, 0x4800,
> +          IMX95_CCM_GPR_MEM_SIZE, TYPE_IMX95_CCM ".gpr" },
> +        { &s->oscpll_mem, 0x5000,
> +          IMX95_CCM_OSCPLL_MEM_SIZE, TYPE_IMX95_CCM ".oscpll" },
> +        { &s->lpcg_mem, 0x8000,
> +          IMX95_CCM_LPCG_MEM_SIZE, TYPE_IMX95_CCM ".lpcg" },
> +    };
> +
> +    memory_region_init(&s->iomem, obj, TYPE_IMX95_CCM, IMX95_CCM_MEM_SIZ=
E);
> +
> +    for (i =3D 0; i < ARRAY_SIZE(imx95_ccm_mem_regs); i++) {
> +        memory_region_init_io(imx95_ccm_mem_regs[i].region,
> +                              obj,
> +                              &imx95_ccm_ops[i],
> +                              s,
> +                              imx95_ccm_mem_regs[i].name,
> +                              imx95_ccm_mem_regs[i].size);
> +        memory_region_add_subregion(&s->iomem, imx95_ccm_mem_regs[i].off=
set,
> +                                    imx95_ccm_mem_regs[i].region);
> +    }
> +
> +    sysbus_init_mmio(sd, &s->iomem);
> +}
> +
> +static const VMStateDescription imx95_ccm_vmstate =3D {
> +    .name =3D TYPE_IMX95_CCM,
> +    .version_id =3D 1,
> +    .minimum_version_id =3D 1,
> +    .fields =3D (const VMStateField[]) {
> +        VMSTATE_UINT32_2DARRAY(clk_root, IMX95CCMState,
> +                               IMX95_CLOCK_ROOT_MAX_REGS,
> +                               IMX95_CCM_CLK_ROOTS_MAX),
> +        VMSTATE_UINT32_2DARRAY(gpr, IMX95CCMState,
> +                               IMX95_GPR_MAX_REGS,
> +                               IMX95_CCM_GPR_MAX),
> +        VMSTATE_UINT32_2DARRAY(oscpll, IMX95CCMState,
> +                               IMX95_OSCPLL_MAX_REGS,
> +                               IMX95_CCM_OSCPLL_MAX),
> +        VMSTATE_UINT32_2DARRAY(lpcg, IMX95CCMState,
> +                               IMX95_LPCG_MAX_REGS,
> +                               IMX95_CCM_LPCG_MAX),
> +        VMSTATE_END_OF_LIST()
> +    },
> +};
> +
> +static void imx95_ccm_class_init(ObjectClass *klass, const void *data)
> +{
> +    DeviceClass *dc =3D DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> +
> +    rc->phases.hold =3D imx95_ccm_reset_hold;
> +    dc->vmsd  =3D &imx95_ccm_vmstate;
> +    dc->desc  =3D "i.MX 95 Clock Control Module";
> +}
> +
> +static const TypeInfo imx95_ccm_types[] =3D {
> +    {
> +        .name          =3D TYPE_IMX95_CCM,
> +        .parent        =3D TYPE_IMX_CCM,
> +        .instance_size =3D sizeof(IMX95CCMState),
> +        .instance_init =3D imx95_ccm_init,
> +        .class_init    =3D imx95_ccm_class_init,
> +    },
> +};
> +
> +DEFINE_TYPES(imx95_ccm_types);
> diff --git a/hw/misc/meson.build b/hw/misc/meson.build
> index 5b3cf8ae4a..e5b8735f22 100644
> --- a/hw/misc/meson.build
> +++ b/hw/misc/meson.build
> @@ -74,6 +74,7 @@ system_ss.add(when: 'CONFIG_FSL_IMX7_SRC', if_true: fil=
es('imx7_src.c'))
>  system_ss.add(when: 'CONFIG_FSL_IMX8MP_ANALOG', if_true: files('imx8mp_a=
nalog.c'))
>  system_ss.add(when: 'CONFIG_FSL_IMX8MP_CCM', if_true: files('imx8mp_ccm.=
c'))
>  system_ss.add(when: 'CONFIG_FSL_IMX95_ANALOG', if_true: files('imx95_ana=
log.c'))
> +system_ss.add(when: 'CONFIG_FSL_IMX95_CCM', if_true: files('imx95_ccm.c'=
))
>  system_ss.add(when: 'CONFIG_IMX_CCM', if_true: files('imx_ccm.c'))
>  system_ss.add(when: 'CONFIG_IMX_RNG', if_true: files('imx_rngc.c'))
>  system_ss.add(when: 'CONFIG_MAX78000_AES', if_true: files('max78000_aes.=
c'))
> diff --git a/hw/misc/trace-events b/hw/misc/trace-events
> index 962997a05d..cb1e72da55 100644
> --- a/hw/misc/trace-events
> +++ b/hw/misc/trace-events
> @@ -300,6 +300,16 @@ imx31_ccm_write(const char *reg, uint32_t value) "re=
g[%s] <=3D 0x%" PRIx32
>  imx95_analog_pll_read(int pll, uint64_t reg, uint32_t value)   "pll %d r=
eg 0x%"PRIx64" value 0x%"PRIx32
>  imx95_analog_pll_write(int pll, uint64_t reg, uint32_t value)  "pll %d r=
eg 0x%"PRIx64" value 0x%"PRIx32
>
> +# imx95_ccm.c
> +imx95_ccm_clk_root_read(uint32_t idx, const char *reg, uint64_t value) "=
clk_root[%u][%s] =3D 0x%"PRIx64
> +imx95_ccm_clk_root_write(uint32_t idx, const char *reg, uint64_t value) =
"clk_root[%u][%s] <- 0x%"PRIx64
> +imx95_ccm_gpr_read(const char *type, uint32_t idx, const char *reg, uint=
64_t value) "GPR_%s%u%s =3D 0x%"PRIx64
> +imx95_ccm_gpr_write(const char *type, uint32_t idx, const char *reg, uin=
t64_t value) "GPR_%s%u%s <- 0x%"PRIx64
> +imx95_ccm_oscpll_read(uint32_t idx, const char *reg, uint64_t value) "os=
cpll[%u][%s] =3D 0x%"PRIx64
> +imx95_ccm_oscpll_write(uint32_t idx, const char *reg, uint64_t value) "o=
scpll[%u][%s] <- 0x%"PRIx64
> +imx95_ccm_lpcg_read(uint32_t idx, const char *reg, uint64_t value) "lpcg=
[%u][%s] =3D 0x%"PRIx64
> +imx95_ccm_lpcg_write(uint32_t idx, const char *reg, uint64_t value) "lpc=
g[%u][%s] <- 0x%"PRIx64
> +
>  # iotkit-sysinfo.c
>  iotkit_sysinfo_read(uint64_t offset, uint64_t data, unsigned size) "IoTK=
it SysInfo read: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
>  iotkit_sysinfo_write(uint64_t offset, uint64_t data, unsigned size) "IoT=
Kit SysInfo write: offset 0x%" PRIx64 " data 0x%" PRIx64 " size %u"
> diff --git a/include/hw/misc/imx95_ccm.h b/include/hw/misc/imx95_ccm.h
> new file mode 100644
> index 0000000000..c0db4f8e64
> --- /dev/null
> +++ b/include/hw/misc/imx95_ccm.h
> @@ -0,0 +1,87 @@
> +/*
> + * i.MX 95 CCM IP block emulation code
> + *
> + * Copyright 2025 NXP
> + *
> + * Author: Simona Toaca, <simona.toaca@nxp.com>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#ifndef IMX95_CCM_H
> +#define IMX95_CCM_H
> +
> +#include "hw/misc/imx_ccm.h"
> +#include "qom/object.h"
> +
> +#define IMX95_CCM_MEM_SIZE (0xbff4)
> +#define IMX95_CCM_CLK_ROOTS_MEM_SIZE (0x3d30 + 0x4)
> +#define IMX95_CCM_GPR_MEM_SIZE       (0x4cfc - 0x4800 + 0x4)
> +#define IMX95_CCM_OSCPLL_MEM_SIZE    (0x59b0 - 0x5000 + 0x4)
> +#define IMX95_CCM_LPCG_MEM_SIZE      (0xbff0 - 0x8000 + 0x4)
> +
> +#define IMX95_CCM_CLK_ROOTS_MAX (123)
> +#define IMX95_CCM_GPR_MAX (16)
> +#define IMX95_CCM_OSCPLL_MAX (39)
> +#define IMX95_CCM_LPCG_MAX (256)
> +
> +#define GPR_PRIVATE_BASE_OFFSET (0x400)
> +
> +#define TYPE_IMX95_CCM "imx95.ccm"
> +OBJECT_DECLARE_SIMPLE_TYPE(IMX95CCMState, IMX95_CCM)
> +
> +enum IMX95ClockRootRegisters {
> +    IMX95_CLOCK_ROOT_CONTROL =3D 0,
> +    IMX95_CLOCK_ROOT_STATUS  =3D 1,
> +    IMX95_CLOCK_ROOT_AUTHEN  =3D 2,
> +    IMX95_CLOCK_ROOT_MAX_REGS
> +};
> +
> +enum IMX95GPRRegisters {
> +    IMX95_GPR_SHARED  =3D 0,
> +    IMX95_GPR_PRIVATE =3D 1,
> +    IMX95_GPR_MAX_REGS
> +};
> +
> +enum IMX95OscPllRegisters {
> +    IMX95_OSCPLL_DIRECT      =3D 0,
> +    IMX95_OSCPLL_LPM_STATUS0 =3D 1,
> +    IMX95_OSCPLL_LPM_STATUS1 =3D 2,
> +    IMX95_OSCPLL_LPM0        =3D 4,
> +    IMX95_OSCPLL_LPM1        =3D 5,
> +    IMX95_OSCPLL_LPM_CUR     =3D 7,
> +    IMX95_OSCPLL_STATUS0     =3D 8,
> +    IMX95_OSCPLL_STATUS1     =3D 9,
> +    IMX95_OSCPLL_AUTHEN      =3D 12,
> +    IMX95_OSCPLL_MAX_REGS
> +};
> +
> +enum IMX95LPCGRegisters {
> +    IMX95_LPCG_DIRECT      =3D 0,
> +    IMX95_LPCG_LPM_STATUS0 =3D 1,
> +    IMX95_LPCG_LPM_STATUS1 =3D 2,
> +    IMX95_LPCG_LPM0        =3D 4,
> +    IMX95_LPCG_LPM1        =3D 5,
> +    IMX95_LPCG_LPM_CUR     =3D 7,
> +    IMX95_LPCG_STATUS0     =3D 8,
> +    IMX95_LPCG_STATUS1     =3D 9,
> +    IMX95_LPCG_AUTHEN      =3D 12,
> +    IMX95_LPCG_MAX_REGS
> +};
> +
> +struct IMX95CCMState {
> +    IMXCCMState parent_obj;
> +
> +    MemoryRegion iomem;
> +    MemoryRegion clk_root_mem;
> +    MemoryRegion gpr_mem;
> +    MemoryRegion oscpll_mem;
> +    MemoryRegion lpcg_mem;
> +
> +    uint32_t clk_root[IMX95_CLOCK_ROOT_MAX_REGS][IMX95_CCM_CLK_ROOTS_MAX=
];
> +    uint32_t gpr[IMX95_GPR_MAX_REGS][IMX95_CCM_GPR_MAX];
> +    uint32_t oscpll[IMX95_OSCPLL_MAX_REGS][IMX95_CCM_OSCPLL_MAX];
> +    uint32_t lpcg[IMX95_LPCG_MAX_REGS][IMX95_CCM_LPCG_MAX];
> +};
> +
> +#endif /* IMX95_CCM_H */
> --
> 2.53.0
>
>

