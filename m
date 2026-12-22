Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C5E606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 03:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=ZU+LZxpK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfqT9-0005el-8r; Mon, 21 Dec 2026 22:23:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xfqT6-0005ec-LM
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 22:23:16 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xfqT4-0002N9-0i
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 22:23:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797909786; bh=le9Bl1prTiP9NPzxYHE0DordBemud4RjewSsoBwmrec=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=ZU+LZxpKHem4METKJGnoQQSM7BTop49LinBQmYYxbv2C7oz1xl/qKoZCD5ZueIuoN
 VItCuAa2JbHltLsgDz6aevtoV+BJrswvw+4zdAVonjJyb09ozIXyzPCUus09z2yo7Q
 aS8pkd/coL8JxRpp6ATyTJ2yhKfa8yM8cqHLpbOw=
Received: by be1-3.in.mailobj.net [192.168.91.13] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 22 Dec 2026 04:23:06 +0100 (CET)
X-EA-Auth: Ce3XncAANS4+wEMIpJUCxYEiJj07Zr+k1vonZa36w8SkZ8tM47EFJyXUoRpr/kE/1xU2GmUfKtt7J9wTDIWR0e60CkROs19p
Message-ID: <f6bcbfac-c62c-413a-bf75-49609d740698@mailo.com>
Date: Tue, 22 Dec 2026 04:23:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/12] hw/misc: add the QUP wrapper device
Content-Language: en-US
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Laurent Vivier <lvivier@redhat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Fabiano Rosas <farosas@suse.de>
References: <20261218022707.3571607-1-brian.cain@oss.qualcomm.com>
 <20261218022707.3571607-2-brian.cain@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <20261218022707.3571607-2-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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

Hi Brian,

On 18/12/26 03:26, Brian Cain wrote:
> The Linux qcom_geni_serial driver expects a GENI UART to be a child of
> a QUP wrapper.

No clue what a QUP wrapper is, but Linux driver rarely expect QEMU
parentship...

[PATCH 10/12] "hw/hexagon: add a QUP GENI UART to virt" gives more hints:

+/*
+ * The QUP wrapper is the DT parent of the individual GENI serial engines.
+ * The Linux qcom_geni_se driver probes the wrapper and the child drivers
+ * fetch it back via dev_get_drvdata(pdev->dev.parent); without it
+ * geni_se_get_qup_hw_version() dereferences NULL.  Returns the node's 
name.
+ */

Maybe slightly expand descriptions, and re-order as 9/12?

> 
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>   MAINTAINERS                   |  2 +
>   include/hw/misc/qup-wrapper.h | 27 ++++++++++++
>   hw/misc/qup-wrapper.c         | 81 +++++++++++++++++++++++++++++++++++
>   hw/misc/Kconfig               |  3 ++
>   hw/misc/meson.build           |  3 ++
>   5 files changed, 116 insertions(+)
>   create mode 100644 include/hw/misc/qup-wrapper.h
>   create mode 100644 hw/misc/qup-wrapper.c
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index e35c8d865a0..cd711bc6abf 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1388,8 +1388,10 @@ R: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>   S: Supported
>   F: hw/hexagon/
>   F: hw/misc/qcom-qdsp6ss-clk.c
> +F: hw/misc/qup-wrapper.c
>   F: include/hw/hexagon/
>   F: include/hw/misc/qcom-qdsp6ss-clk.h
> +F: include/hw/misc/qup-wrapper.h
>   F: configs/devices/hexagon-softmmu/default.mak
>   F: docs/system/hexagon/
>   F: tests/functional/hexagon/
> diff --git a/include/hw/misc/qup-wrapper.h b/include/hw/misc/qup-wrapper.h
> new file mode 100644
> index 00000000000..6180092b799
> --- /dev/null
> +++ b/include/hw/misc/qup-wrapper.h
> @@ -0,0 +1,27 @@
> +/*
> + * QUP wrapper (GENI SE QUP) device
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#ifndef HW_MISC_QUP_WRAPPER_H
> +#define HW_MISC_QUP_WRAPPER_H
> +
> +#include "hw/core/sysbus.h"
> +#include "qom/object.h"
> +
> +#define TYPE_QUP_WRAPPER "qup-wrapper"
> +OBJECT_DECLARE_SIMPLE_TYPE(QupWrapperState, QUP_WRAPPER)
> +
> +#define QUP_WRAPPER_MMIO_SIZE 0x6000
> +
> +struct QupWrapperState {
> +    SysBusDevice parent_obj;
> +
> +    MemoryRegion iomem;
> +
> +    uint32_t hw_version;
> +};
> +
> +#endif /* HW_MISC_QUP_WRAPPER_H */




