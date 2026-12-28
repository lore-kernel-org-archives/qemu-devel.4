Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0E8606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=mn1vh0bM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiBRh-0001WC-2M; Mon, 28 Dec 2026 09:11:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiBRS-0001RR-Cz
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 09:11:16 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiBRO-0001UO-CA
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 09:11:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798467065; bh=IpPCBwLsUN865umuTPgeiJKiDqovh4W9zp6DW1HwEnU=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=mn1vh0bMkon9J3rSh9bpljpNhF4coC4rI0DhuM4BpJG+kErev/gzEUOU2wl9Dj3Xd
 ZtZnDC75OSKiIwNspPnHPDXrsvWJ4n7mvmf6IwvsDdLY9v9WyMalfiuFLadY87Uit1
 sosj0609LY2981TD5WFRNCMJn3Z2oSRPAK1K45oc=
Received: by be1-8.in.mailobj.net [192.168.91.18] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 28 Dec 2026 15:11:04 +0100 (CET)
X-EA-Auth: 0JCqzRh8b5PVbdUwYhYoE085WhJGQF0Uj0UdMQ8mR1piL0rSyODMPcgyfQPThF5WB9dx9lvgZrVgqep1UO5Y/8er+N4huWHv
Message-ID: <f280239a-d9f6-427c-a467-e19a7a313160@mailo.com>
Date: Mon, 28 Dec 2026 15:11:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 05/11] hw/hexagon: add the SAR2230P ADSP machine
Content-Language: en-US
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>, Paolo Bonzini <pbonzini@redhat.com>,
 Fabiano Rosas <farosas@suse.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
References: <20261225005615.1686630-1-brian.cain@oss.qualcomm.com>
 <20261225005615.1686630-6-brian.cain@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <20261225005615.1686630-6-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=213.182.54.15; envelope-from=philmd@mailo.com;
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

On 25/12/26 01:56, Brian Cain wrote:
> Add the LPASS ADSP of the SAR2230P, a 12-thread v81.  It has the TCSR,
> the QDSP6SS public registers, RAM that reads as 1 where the firmware
> polls the random number generator, and the memory that the firmware has
> pools of.  The rest of the LPASS is unimplemented devices.
> 
> Add helpers to place the public registers, the core windows and the
> random number generator RAM, which the ADSP machines share.  Add it to
> the generic qtests, with a test of the public registers.
> 
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>   include/hw/hexagon/hexagon.h               |   1 +
>   include/hw/hexagon/qcom_dsp.h              |  35 +++++++
>   hw/hexagon/machine_cfg_sar2230p_adsp.h.inc |  47 +++++++++
>   hw/hexagon/qcom_dsp.c                      |  42 ++++++++
>   hw/hexagon/sar2230p_adsp.c                 | 107 +++++++++++++++++++++
>   tests/qtest/l2vic-test.c                   |   2 +
>   tests/qtest/qcom-dsp-test.c                |  86 +++++++++++++++++
>   tests/qtest/qct-qtimer-test.c              |   2 +
>   hw/hexagon/Kconfig                         |   7 ++
>   hw/hexagon/meson.build                     |   1 +
>   10 files changed, 330 insertions(+)
>   create mode 100644 hw/hexagon/machine_cfg_sar2230p_adsp.h.inc
>   create mode 100644 hw/hexagon/sar2230p_adsp.c


> diff --git a/hw/hexagon/Kconfig b/hw/hexagon/Kconfig
> index 46b573e7674..30d0314981a 100644
> --- a/hw/hexagon/Kconfig
> +++ b/hw/hexagon/Kconfig
> @@ -56,6 +56,13 @@ config HEX_SA8797P_NSP0
>       depends on HEX_DSP && FDT
>       select HEX_QCOM_DSP
>   
> +config HEX_SAR2230P_ADSP
> +    bool
> +    default y
> +    depends on HEX_DSP && FDT

HEX_DSP is not a bus. As a preliminary or future
cleanup (all boards):

   -    depends on HEX_DSP && FDT
   +    depends on FDT
   +    select HEX_DSP

> +    select HEX_QCOM_DSP
> +    select QCOM_QDSP6SS_PUB




