Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A24606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 19:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LnXkJEvb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hoHiidhB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgRx0-0001F7-Ml; Wed, 23 Dec 2026 14:24:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgRwv-0001CO-3a
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 14:24:33 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgRws-00025t-02
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 14:24:32 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNJLlNs393316
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 19:24:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 xx5ocmHxTXqqJZAG0ITsvxvnFieGhKUdZb4veUF3gyw=; b=LnXkJEvbu+dNgXKw
 oTcN/Y3qicjrTX/bPe9t1B1U18uso9JsYVZDPtxqOXdcCxOH+s0wt/rkL1UelZQF
 vGu0e5HlftlEwwHp1oHfJXojMv+aZ699RauB6k+Y+Cli3sxy4jBggg2Ud3YSazGb
 ks9dsoP+pNIntzRNPy0uXhKZ5hHRmJeLCSJ5wE7NNkk+ixv09xqgtOcs61Cx8e6a
 NsSopdbFIfhQCgTeNewBgculL5QDdf1AoKuk2eiLnUrO2/UyCMZ0S2+seKcGTmWI
 c9XmuCXn0sw2POjASYmZGsyFATw/miXVaZm/z2tgW2OcYLNBmc+CAZIsLpC76HfO
 5DfUUg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yt1av-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 19:24:27 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94e09c4d687so319740085a.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 11:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798053867; x=1798658667; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xx5ocmHxTXqqJZAG0ITsvxvnFieGhKUdZb4veUF3gyw=;
 b=hoHiidhBjlJRDRdvuUZCd+fwF0mS8DWzD7fkdYRP5w2wJi5wXuYZ16nej2L8x2kZwg
 rmAkTLguxhI+C83KQASYHp6GFOk59IQ9CugNEXibr4X0dhjWV3zX/FOO0EtQD2T8Eo9Y
 n+7AQ0eJ2/SLFnzh/JSwVtBU/bnGQ+dyH8Crze09hSB6ovV+71p+ncfz43H6q+iyt4ff
 V03twZGJJXWjtsEzUCib30Pq6DEOs1rNHThl+RCudjQCK6/TlrFLxFz/6spQAZjisSB9
 2gU+5Gd2EgxqqvRzspqbbeD40wRnG6gSltIhRb3Jy3chbUzpc9oRQ/ChbjsM6nMTlSsB
 5wsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798053867; x=1798658667;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xx5ocmHxTXqqJZAG0ITsvxvnFieGhKUdZb4veUF3gyw=;
 b=J5fjevXV6ASl43Qm94dIEpAuUzVf0VGYlM0m7vrYIfufemuSLgPuhk8qVzl41Qq0uU
 5wecJ5MPlsM7/KIcAEizOaIEgfaZLpORNVO4x4z4RdBcI4TqAXxVdddOWZrHksPFVrlN
 uuxhSE5DpOlMDHrmeufcnteeHZx2FxaU876CGMdaIpp/RYvYJkh18QOhEwk+gDnYRGVS
 iOhErlevXwGaYixeerSXdPAxZNpFkIMVjwVcf9cry0hwRkolVwDOlxVW3VjqVcJ+QpgS
 2MMJ0wvwvdEe3Yr93SRJGBxRsddDgqqKmngBZp3iOccZAtZA9eH0q/UWfAOtKhV9fNmc
 BYyA==
X-Forwarded-Encrypted: i=1;
 AL+hErFWdlLs95h47zGxXfPGEgUrZgVIEpjpi7ZIAB3Y+zMFHvcq3tb3PrP6f2msGfTLXWJW7qvZVU864q4F@nongnu.org
X-Gm-Message-State: AB4q+uGg2NXavCBdEVb7rnrQDR8QITROiCMAprgq7qyxVCwfNDdd1Ym7
 aRTxV6sYB9pskGba6e9xhldZISpIb/Q/7Rxz+3hn2VXTySB1BZEeXhx7V00ROEoasjzDfa4k0p/
 WOZ35GhiikBjO0S826pJwFNSv3a3Wyd8sV/INbw4tnz4PY/ihM9j/cAy+yw==
X-Gm-Gg: AZFdTZdB+ErlMMaS67ooUINx71uw/veEJQ6YRS3llemIjqvrC3rdtLvaYmzCjVzBcTU
 TMVIEBiWVHdRTH4ILoTw8ek/vJpl9tcf1k1JBjiciHtq9qhJ1BjmLWY+G+WbA8I8FRYOsrfLoGc
 peliDhIjVgjgE95G/U9+CGdFLjA8fcVLmlg5Fjz0O5Vy+6fqnlISs9Y34TiV39jqvDvta3raadc
 nNKcBByyVFcgL6HCleFoKwhWaoaujkCjsJut5F2Yaib90R7/Szl89frT7lFPMjHYsZ54CM7PE/7
 YY94nne61uqfTsPMOl++TR7cVHjK/Rk6qzIDTi/UQ8qMN2FViuLmRWLC8SH89wrvCKjsEMQ1xM5
 Vmc/dklsU0hbRYEFDtAOt7rEjWenLIBIyPbuCObVbyXF2CIxopfvAMH1hk8s4boTLk8e/zv7fLp
 NfiB5ZNaRft/9fRli6VhjO
X-Received: by 2002:a05:620a:410f:b0:93e:c12c:fbd0 with SMTP id
 af79cd13be357-9562ec8dc08mr1144211485a.76.1798053866661; 
 Wed, 23 Dec 2026 11:24:26 -0800 (PST)
X-Received: by 2002:a05:620a:410f:b0:93e:c12c:fbd0 with SMTP id
 af79cd13be357-9562ec8dc08mr1144204585a.76.1798053865842; 
 Wed, 23 Dec 2026 11:24:25 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-95387921531sm907339285a.39.2026.12.23.11.24.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 11:24:25 -0800 (PST)
Message-ID: <deda56e0-679e-4fa8-819c-b61b3906ab68@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:24:22 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 02/10] hw/misc: add RISC-V RPMI transport and Base
 support
To: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <20261113075906.715870-1-subrahmanya.lingappa@oss.qualcomm.com>
 <20261113075906.715870-3-subrahmanya.lingappa@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261113075906.715870-3-subrahmanya.lingappa@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 17rCWBfxID5CJrnWvKmHROnBBKNTMsh2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NSBTYWx0ZWRfX99k5ExqsoCtN
 zrYLFIL89PyY9HvGPapFoEA5MhYvVyfWBWvL297yMZWGiQAl4zOQmrSN2pTLI3JQGtGwxb8poJL
 5RgfDhxLk7cPQtZpoePb5llhSh5AUApW0uHzSgLb04rzDun18B+LAOzvwSOOYAb6yqLhsXt81qA
 qM9IS0GrsQDAdYMShNYY99R1sPYcynaz5/F9oYXH6Y7bkohSyl2orRU5n4ASVUfvyIlVa2uEWFp
 VMKfkxk1McOtOnFgM9kQyVIXbvRAJlov9lwJ4xLFVK7diergngBRtAFRD/b342FGV57glF86tRi
 +Dd9btW/bItQvmaaJcBFvOj1M7RH18Usxoizz8S2wIs3I96fFhep1l22tsusVhXyEt8/h1q315+
 kP62Rs1V/Hzkph7uJGD7VVaDQtIAss7HdX3Bl8pWtfPVmKHqzqSx4u4ooJKNsx5gllh4gxlzv7W
 nKEc14brd7OOtORZVlw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NSBTYWx0ZWRfX4kNFqL339ZCe
 pGqLkEQwhgzw4OOX1uLZougq+2e+9SGEm0yfG3LEzC1gARzhYuyrzWpMORYEkpg8JQtF1G01YHU
 20Pc5yv75/LCQjEJrjDe6hyewG/qleo=
X-Proofpoint-ORIG-GUID: 17rCWBfxID5CJrnWvKmHROnBBKNTMsh2
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2c1fec cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=V1jnuoLLAAAA:20 a=NEAV23lmAAAA:8 a=hwM_GrIuAAAA:20 a=EUspDBNiAAAA:8
 a=Dft70qH_Ist_2AbwKJcA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230075
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/13/2026 4:58 AM, Subrahmanya Lingappa wrote:
> RPMI (RISC-V Platform Management Interface) is the RISC-V non-ISA
> platform management specification. It defines a shared-memory transport,
> message protocol, and service groups for platform management.
> 
> Add the QEMU transport backend and Base service plumbing for virt using
> librpmi. Keep context lifecycle, service-group changes, and request
> dispatch under the existing device paths' BQL ownership. Document that
> the librpmi environment lock hooks are no-ops because QEMU provides
> synchronization at the call sites that need it.
> 
> This implementation targets the RISC-V Platform Management Interface
> (RPMI) Specification v1.0 Ratified:
> 
> https://github.com/riscv-non-isa/riscv-rpmi/releases/download/v1.0/riscv-rpmi.pdf
> 
> The librpmi backend is maintained at:
> 
> https://github.com/riscv-software-src/librpmi
> 
> Signed-off-by: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
> ---


Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   MAINTAINERS                   |   2 +
>   hw/misc/Kconfig               |   4 +
>   hw/misc/meson.build           |   4 +
>   hw/misc/riscv_rpmi-stub.c     |  16 ++
>   hw/misc/riscv_rpmi.c          | 522 ++++++++++++++++++++++++++++++++++++++++++
>   hw/misc/riscv_rpmi_internal.h |  25 ++
>   include/hw/misc/riscv_rpmi.h  |  92 ++++++++
>   7 files changed, 665 insertions(+)
>   create mode 100644 hw/misc/riscv_rpmi-stub.c
>   create mode 100644 hw/misc/riscv_rpmi.c
>   create mode 100644 hw/misc/riscv_rpmi_internal.h
>   create mode 100644 include/hw/misc/riscv_rpmi.h
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 55463103ff..7f7764b03b 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -379,6 +379,8 @@ F: gdbstub/gdb-xml/riscv*.xml
>   F: hw/char/riscv_htif.c
>   F: hw/riscv/
>   F: hw/intc/riscv*
> +F: hw/misc/riscv_rpmi*
> +F: include/hw/misc/riscv_rpmi.h
>   F: include/hw/char/riscv_htif.h
>   F: include/hw/riscv/
>   F: common-user/host/riscv*
> diff --git a/hw/misc/Kconfig b/hw/misc/Kconfig
> index 685b7ff1e7..cabdf3473c 100644
> --- a/hw/misc/Kconfig
> +++ b/hw/misc/Kconfig
> @@ -303,3 +303,7 @@ source macio/Kconfig
>   
>   config QCOM_QDSP6SS_CLK
>       bool
> +
> +config RISCV_RPMI
> +    bool
> +    depends on LIBRPMI
> diff --git a/hw/misc/meson.build b/hw/misc/meson.build
> index fc3800baec..b755796170 100644
> --- a/hw/misc/meson.build
> +++ b/hw/misc/meson.build
> @@ -182,3 +182,7 @@ system_ss.add(when: 'CONFIG_AXIADO_CLK', if_true: files('axiado_clk.c'))
>   
>   # Qualcomm Hexagon DSP subsystems
>   system_ss.add(when: 'CONFIG_QCOM_QDSP6SS_CLK', if_true: files('qcom-qdsp6ss-clk.c'))
> +
> +system_ss.add(when: 'CONFIG_RISCV_RPMI', if_true: [files(
> +  'riscv_rpmi.c',
> +), librpmi], if_false: files('riscv_rpmi-stub.c'))
> diff --git a/hw/misc/riscv_rpmi-stub.c b/hw/misc/riscv_rpmi-stub.c
> new file mode 100644
> index 0000000000..dc32b43227
> --- /dev/null
> +++ b/hw/misc/riscv_rpmi-stub.c
> @@ -0,0 +1,16 @@
> +/*
> + * RISC-V RPMI stubs.
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "qapi/error.h"
> +#include "hw/misc/riscv_rpmi.h"
> +
> +DeviceState *riscv_rpmi_create(const RiscvRpmiConfig *cfg G_GNUC_UNUSED,
> +                               Error **errp)
> +{
> +    error_setg(errp, "RISC-V RPMI support is not compiled in");
> +    return NULL;
> +}
> diff --git a/hw/misc/riscv_rpmi.c b/hw/misc/riscv_rpmi.c
> new file mode 100644
> index 0000000000..cbfea1f733
> --- /dev/null
> +++ b/hw/misc/riscv_rpmi.c
> @@ -0,0 +1,522 @@
> +/*
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + *
> + * RISC-V RPMI transport device.
> + *
> + * Copyright (c) 2026 Qualcomm Technologies, Inc.
> + * Author:
> + *  Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
> + */
> +
> +#include "qemu/osdep.h"
> +#include "qapi/error.h"
> +#include "qemu/log.h"
> +#include "qemu/module.h"
> +#include "hw/core/qdev-properties.h"
> +#include "hw/misc/riscv_rpmi.h"
> +#include "hw/misc/riscv_rpmi_internal.h"
> +#include "migration/vmstate.h"
> +#include "system/address-spaces.h"
> +#include "system/memory.h"
> +#include "system/runstate.h"
> +#include "librpmi.h"
> +#include "librpmi_env.h"
> +
> +/*
> + * These functions implement the platform hooks declared by librpmi_env.h.
> + * Its inline lock hooks are no-ops; context lifecycle and request dispatch
> + * are serialized by QEMU's BQL.
> + * See https://github.com/riscv-software-src/librpmi/blob/main/include/
> + * librpmi_env.h for the external hook declarations and their contract.
> + */
> +void *rpmi_env_zalloc(rpmi_size_t size)
> +{
> +    return g_malloc0(size);
> +}
> +
> +void rpmi_env_free(void *ptr)
> +{
> +    g_free(ptr);
> +}
> +
> +void rpmi_env_writel(rpmi_uint64_t addr, rpmi_uint32_t val)
> +{
> +    MemTxResult result;
> +
> +    address_space_stl_le(&address_space_memory, addr, val,
> +                         MEMTXATTRS_UNSPECIFIED, &result);
> +    if (result != MEMTX_OK) {
> +        qemu_log_mask(LOG_GUEST_ERROR,
> +                      "%s: failed write at 0x%" PRIx64
> +                      " (result 0x%x)\n",
> +                      __func__, (uint64_t)addr, result);
> +    }
> +}
> +
> +static enum rpmi_error riscv_rpmi_memtx_result_to_error(MemTxResult result)
> +{
> +    return result == MEMTX_OK ? RPMI_SUCCESS : RPMI_ERR_IO;
> +}
> +
> +static bool riscv_rpmi_addr_in_range(uint64_t addr, uint32_t len,
> +                                     uint64_t base, uint64_t size)
> +{
> +    return len && size >= len && addr >= base && addr - base <= size - len;
> +}
> +
> +static enum rpmi_error shmem_qemu_read(void *priv, rpmi_uint64_t addr,
> +                                       void *buf, rpmi_uint32_t len)
> +{
> +    RiscvRpmiState *s = RISCV_RPMI(priv);
> +
> +    if (!s || !buf ||
> +        !riscv_rpmi_addr_in_range(addr, len, s->shmem_base,
> +                                  s->shmem_size)) {
> +        return RPMI_ERR_BAD_RANGE;
> +    }
> +
> +    return riscv_rpmi_memtx_result_to_error(
> +        address_space_read(&address_space_memory, addr,
> +                           MEMTXATTRS_UNSPECIFIED, buf, len));
> +}
> +
> +static enum rpmi_error shmem_qemu_write(void *priv, rpmi_uint64_t addr,
> +                                       const void *buf, rpmi_uint32_t len)
> +{
> +    RiscvRpmiState *s = RISCV_RPMI(priv);
> +
> +    if (!s || !buf ||
> +        !riscv_rpmi_addr_in_range(addr, len, s->shmem_base,
> +                                  s->shmem_size)) {
> +        return RPMI_ERR_BAD_RANGE;
> +    }
> +
> +    return riscv_rpmi_memtx_result_to_error(
> +        address_space_write(&address_space_memory, addr,
> +                            MEMTXATTRS_UNSPECIFIED, buf, len));
> +}
> +
> +static enum rpmi_error shmem_qemu_fill(void *priv, rpmi_uint64_t addr,
> +                                       char ch, rpmi_uint32_t len)
> +{
> +    RiscvRpmiState *s = RISCV_RPMI(priv);
> +
> +    if (!s ||
> +        !riscv_rpmi_addr_in_range(addr, len, s->shmem_base,
> +                                  s->shmem_size)) {
> +        return RPMI_ERR_BAD_RANGE;
> +    }
> +
> +    return riscv_rpmi_memtx_result_to_error(
> +        address_space_set(&address_space_memory, addr, (uint8_t)ch, len,
> +                          MEMTXATTRS_UNSPECIFIED));
> +}
> +
> +const struct rpmi_shmem_platform_ops rpmi_shmem_qemu_ops = {
> +    .read = shmem_qemu_read,
> +    .write = shmem_qemu_write,
> +    .fill = shmem_qemu_fill,
> +};
> +
> +static uint64_t riscv_rpmi_read(void *opaque, hwaddr offset, unsigned int size)
> +{
> +    RiscvRpmiState *s = opaque;
> +
> +    if (offset != 0 || size != 4) {
> +        qemu_log_mask(LOG_GUEST_ERROR,
> +                      "%s: invalid read at 0x%" HWADDR_PRIx " size %u\n",
> +                      __func__, offset, size);
> +        return 0;
> +    }
> +
> +    return s->doorbell;
> +}
> +
> +static bool riscv_rpmi_transport_indices_valid(RiscvRpmiState *s);
> +
> +static void riscv_rpmi_write(void *opaque, hwaddr offset, uint64_t value,
> +                             unsigned int size)
> +{
> +    RiscvRpmiState *s = opaque;
> +
> +    if (offset != 0 || size != 4) {
> +        qemu_log_mask(LOG_GUEST_ERROR,
> +                      "%s: invalid write at 0x%" HWADDR_PRIx " size %u\n",
> +                      __func__, offset, size);
> +        return;
> +    }
> +
> +    s->doorbell = value;
> +
> +    if (value == 1) {
> +        if (s->context && riscv_rpmi_transport_indices_valid(s)) {
> +            riscv_rpmi_context_process_a2p_request(s);
> +        }
> +    }
> +    s->doorbell = 0;
> +}
> +
> +static const MemoryRegionOps riscv_rpmi_ops = {
> +    .read = riscv_rpmi_read,
> +    .write = riscv_rpmi_write,
> +    .endianness = DEVICE_LITTLE_ENDIAN,
> +    .valid = {
> +        .min_access_size = 4,
> +        .max_access_size = 4,
> +    },
> +};
> +
> +static bool riscv_rpmi_queue_indices_valid(RiscvRpmiState *s,
> +                                           uint64_t queue_base,
> +                                           uint32_t queue_size)
> +{
> +    uint8_t *shmem = memory_region_get_ram_ptr(&s->shmem);
> +    uint32_t data_slots = queue_size / RPMI_QUEUE_SLOT_SIZE - 2;
> +    uint32_t head;
> +    uint32_t tail;
> +
> +    head = ldl_le_p(shmem + queue_base);
> +    tail = ldl_le_p(shmem + queue_base + RPMI_QUEUE_SLOT_SIZE);
> +    if (head >= data_slots || tail >= data_slots) {
> +        qemu_log_mask(LOG_GUEST_ERROR,
> +                      "%s: invalid queue indices head %u tail %u slots %u\n",
> +                      __func__, head, tail, data_slots);
> +        return false;
> +    }
> +
> +    return true;
> +}
> +
> +static bool riscv_rpmi_transport_indices_valid(RiscvRpmiState *s)
> +{
> +    if (!s->has_shmem || !s->a2p_req_size) {
> +        return false;
> +    }
> +
> +    if (!riscv_rpmi_queue_indices_valid(s, 0, s->a2p_req_size)) {
> +        return false;
> +    }
> +
> +    return riscv_rpmi_queue_indices_valid(s, s->a2p_req_size,
> +                                          s->a2p_req_size);
> +}
> +
> +static void riscv_rpmi_configure_base(RiscvRpmiState *s,
> +                                      const RiscvRpmiConfig *cfg)
> +{
> +    s->platform_info = g_strdup(cfg->platform_info);
> +    s->services = cfg->services;
> +    s->service_count = cfg->service_count;
> +
> +    s->hart_count = cfg->hart_count;
> +    if (cfg->hart_ids) {
> +        s->hart_ids = g_memdup2(cfg->hart_ids,
> +                                cfg->hart_count * sizeof(*cfg->hart_ids));
> +    }
> +}
> +
> +static void riscv_rpmi_init(Object *obj)
> +{
> +    RiscvRpmiState *s = RISCV_RPMI(obj);
> +
> +    memory_region_init_io(&s->mmio, obj, &riscv_rpmi_ops, s,
> +                          TYPE_RISCV_RPMI, RPMI_DBREG_SIZE);
> +    sysbus_init_mmio(SYS_BUS_DEVICE(obj), &s->mmio);
> +}
> +
> +static void riscv_rpmi_reset_hold(Object *obj, ResetType type)
> +{
> +    RiscvRpmiState *s = RISCV_RPMI(obj);
> +
> +    s->doorbell = 0;
> +
> +    if (s->has_shmem) {
> +        memset(memory_region_get_ram_ptr(&s->shmem), 0, s->shmem_size);
> +        memory_region_set_dirty(&s->shmem, 0, s->shmem_size);
> +    }
> +}
> +
> +static void riscv_rpmi_cleanup(RiscvRpmiState *s)
> +{
> +    if (s->context) {
> +        rpmi_context_destroy(s->context);
> +        s->context = NULL;
> +    }
> +
> +    if (s->transport) {
> +        rpmi_transport_shmem_destroy(s->transport);
> +        s->transport = NULL;
> +    }
> +
> +    if (s->rpmi_shmem) {
> +        rpmi_shmem_destroy(s->rpmi_shmem);
> +        s->rpmi_shmem = NULL;
> +    }
> +
> +    if (s->has_shmem) {
> +        memory_region_del_subregion(get_system_memory(), &s->shmem);
> +        s->has_shmem = false;
> +    }
> +}
> +
> +bool riscv_rpmi_service_enabled(RiscvRpmiState *s,
> +                                enum rpmi_servicegroup_id service_group)
> +{
> +    uint32_t i;
> +
> +    for (i = 0; i < s->service_count; i++) {
> +        if (s->services[i].service_group == service_group) {
> +            return true;
> +        }
> +    }
> +
> +    return false;
> +}
> +
> +void riscv_rpmi_context_process_a2p_request(RiscvRpmiState *s)
> +{
> +    if (s->context) {
> +        rpmi_context_process_a2p_request(s->context);
> +    }
> +}
> +
> +static bool riscv_rpmi_validate_config(RiscvRpmiState *s, Error **errp)
> +{
> +    uint64_t queue_bytes;
> +
> +    if (!s->shmem_size) {
> +        error_setg(errp, "RPMI shared memory size must be non-zero");
> +        return false;
> +    }
> +
> +    if (s->shmem_size > UINT32_MAX) {
> +        error_setg(errp,
> +                   "RPMI shared memory size exceeds the 32-bit API limit");
> +        return false;
> +    }
> +
> +    if (s->shmem_base & (RPMI_QUEUE_SLOT_SIZE - 1)) {
> +        error_setg(errp, "RPMI shared memory base must be %u-byte aligned",
> +                   RPMI_QUEUE_SLOT_SIZE);
> +        return false;
> +    }
> +
> +    if (s->a2p_req_size < RPMI_DATA_SLOT_SIZE) {
> +        error_setg(errp,
> +                   "RPMI A2P request queue needs at least one data slot");
> +        return false;
> +    }
> +
> +    if (!s->hart_count || !s->hart_ids) {
> +        error_setg(errp, "RPMI transport requires hart IDs");
> +        return false;
> +    }
> +
> +    for (uint32_t i = 0; i < s->hart_count; i++) {
> +        for (uint32_t j = i + 1; j < s->hart_count; j++) {
> +            if (s->hart_ids[i] == s->hart_ids[j]) {
> +                error_setg(errp, "RPMI hart ID %u is duplicated",
> +                           s->hart_ids[i]);
> +                return false;
> +            }
> +        }
> +    }
> +
> +    if (s->service_count && !s->services) {
> +        error_setg(errp, "RPMI service count requires service descriptors");
> +        return false;
> +    }
> +
> +    if (s->a2p_req_size % RPMI_QUEUE_SLOT_SIZE) {
> +        error_setg(errp,
> +                   "RPMI A2P request queue size must be a multiple of %u",
> +                   RPMI_QUEUE_SLOT_SIZE);
> +        return false;
> +    }
> +
> +    if (s->p2a_req_size &&
> +        s->p2a_req_size < RPMI_DATA_SLOT_SIZE) {
> +        error_setg(errp,
> +                   "RPMI P2A request queue needs at least one data slot");
> +        return false;
> +    }
> +
> +    if (s->p2a_req_size % RPMI_QUEUE_SLOT_SIZE) {
> +        error_setg(errp,
> +                   "RPMI P2A request queue size must be a multiple of %u",
> +                   RPMI_QUEUE_SLOT_SIZE);
> +        return false;
> +    }
> +
> +    queue_bytes = 2 * (uint64_t)s->a2p_req_size +
> +                  2 * (uint64_t)s->p2a_req_size;
> +    if (queue_bytes > s->shmem_size) {
> +        error_setg(errp,
> +                   "RPMI shared memory size 0x%" PRIx64
> +                   " is too small for queues 0x%" PRIx64,
> +                   s->shmem_size, queue_bytes);
> +        return false;
> +    }
> +
> +    return true;
> +}
> +
> +static bool riscv_rpmi_add_service_group(RiscvRpmiState *s,
> +                                         const RiscvRpmiServiceConfig *service,
> +                                         Error **errp)
> +{
> +    error_setg(errp, "unsupported RPMI service group %u",
> +               service->service_group);
> +    return false;
> +}
> +
> +static bool riscv_rpmi_init_services(RiscvRpmiState *s, Error **errp)
> +{
> +    uint32_t i;
> +
> +    for (i = 0; i < s->service_count; i++) {
> +        if (!riscv_rpmi_add_service_group(s, &s->services[i], errp)) {
> +            return false;
> +        }
> +    }
> +
> +    return true;
> +}
> +
> +static bool riscv_rpmi_init_context(RiscvRpmiState *s, Error **errp)
> +{
> +    const char *platform_info = s->platform_info ?: RPMI_PLAT_INFO;
> +
> +    s->rpmi_shmem = rpmi_shmem_create("rpmi-shmem", s->shmem_base,
> +                                      s->shmem_size,
> +                                      &rpmi_shmem_qemu_ops, s);
> +    if (!s->rpmi_shmem) {
> +        error_setg(errp, "failed to create RPMI shared memory backend");
> +        return false;
> +    }
> +
> +    s->transport = rpmi_transport_shmem_create("rpmi-shmem-transport",
> +                                               RPMI_QUEUE_SLOT_SIZE,
> +                                               s->a2p_req_size,
> +                                               s->p2a_req_size,
> +                                               s->rpmi_shmem);
> +    if (!s->transport) {
> +        error_setg(errp, "failed to create RPMI shared memory transport");
> +        return false;
> +    }
> +
> +    s->context = rpmi_context_create("rpmi-virt", s->transport,
> +                                     RPMI_SRVGRP_ID_MAX_COUNT,
> +                                     RPMI_PRIVILEGE_M_MODE,
> +                                     strlen(platform_info) + 1,
> +                                     platform_info);
> +    if (!s->context) {
> +        error_setg(errp, "failed to create RPMI context");
> +        return false;
> +    }
> +
> +    return riscv_rpmi_init_services(s, errp);
> +}
> +
> +static void riscv_rpmi_realize(DeviceState *dev, Error **errp)
> +{
> +    RiscvRpmiState *s = RISCV_RPMI(dev);
> +    g_autofree char *name = NULL;
> +
> +    if (!riscv_rpmi_validate_config(s, errp)) {
> +        return;
> +    }
> +
> +    name = g_strdup_printf("rpmi-shmem@%" PRIx64, s->shmem_base);
> +    if (!memory_region_init_ram(&s->shmem, OBJECT(dev), name, s->shmem_size,
> +                                errp)) {
> +        return;
> +    }
> +
> +    memory_region_add_subregion(get_system_memory(), s->shmem_base, &s->shmem);
> +    s->has_shmem = true;
> +
> +    if (!riscv_rpmi_init_context(s, errp)) {
> +        riscv_rpmi_cleanup(s);
> +    }
> +}
> +
> +static void riscv_rpmi_unrealize(DeviceState *dev)
> +{
> +    riscv_rpmi_cleanup(RISCV_RPMI(dev));
> +}
> +
> +static const VMStateDescription riscv_rpmi_vmstate = {
> +    .name = TYPE_RISCV_RPMI,
> +    .unmigratable = 1,
> +};
> +
> +static const Property riscv_rpmi_properties[] = {
> +    DEFINE_PROP_UINT64("shmem-base", RiscvRpmiState, shmem_base, 0),
> +    DEFINE_PROP_UINT64("shmem-size", RiscvRpmiState, shmem_size, 0),
> +    DEFINE_PROP_UINT32("a2p-req-size", RiscvRpmiState, a2p_req_size, 0),
> +    DEFINE_PROP_UINT32("p2a-req-size", RiscvRpmiState, p2a_req_size, 0),
> +};
> +
> +static void riscv_rpmi_finalize(Object *obj)
> +{
> +    RiscvRpmiState *s = RISCV_RPMI(obj);
> +
> +    g_free(s->platform_info);
> +    g_free(s->hart_ids);
> +}
> +
> +static void riscv_rpmi_class_init(ObjectClass *klass, const void *data)
> +{
> +    DeviceClass *dc = DEVICE_CLASS(klass);
> +    ResettableClass *rc = RESETTABLE_CLASS(klass);
> +
> +    dc->realize = riscv_rpmi_realize;
> +    dc->unrealize = riscv_rpmi_unrealize;
> +    dc->vmsd = &riscv_rpmi_vmstate;
> +    rc->phases.hold = riscv_rpmi_reset_hold;
> +    device_class_set_props(dc, riscv_rpmi_properties);
> +}
> +
> +static const TypeInfo riscv_rpmi_info = {
> +    .name          = TYPE_RISCV_RPMI,
> +    .parent        = TYPE_SYS_BUS_DEVICE,
> +    .instance_size = sizeof(RiscvRpmiState),
> +    .instance_init = riscv_rpmi_init,
> +    .instance_finalize = riscv_rpmi_finalize,
> +    .class_init    = riscv_rpmi_class_init,
> +};
> +
> +static void riscv_rpmi_register_types(void)
> +{
> +    type_register_static(&riscv_rpmi_info);
> +}
> +
> +type_init(riscv_rpmi_register_types)
> +
> +DeviceState *riscv_rpmi_create(const RiscvRpmiConfig *cfg, Error **errp)
> +{
> +    DeviceState *dev;
> +    RiscvRpmiState *s;
> +
> +    if (!cfg) {
> +        error_setg(errp, "missing RPMI configuration");
> +        return NULL;
> +    }
> +
> +    dev = qdev_new(TYPE_RISCV_RPMI);
> +    qdev_prop_set_uint64(dev, "shmem-base", cfg->shmem_base);
> +    qdev_prop_set_uint64(dev, "shmem-size", cfg->shmem_size);
> +    qdev_prop_set_uint32(dev, "a2p-req-size", cfg->a2p_req_size);
> +    qdev_prop_set_uint32(dev, "p2a-req-size", cfg->p2a_req_size);
> +
> +    s = RISCV_RPMI(dev);
> +    riscv_rpmi_configure_base(s, cfg);
> +
> +    if (!sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), errp)) {
> +        return NULL;
> +    }
> +
> +    sysbus_mmio_map(SYS_BUS_DEVICE(dev), 0, cfg->doorbell_base);
> +    return dev;
> +}
> diff --git a/hw/misc/riscv_rpmi_internal.h b/hw/misc/riscv_rpmi_internal.h
> new file mode 100644
> index 0000000000..95aa8dec14
> --- /dev/null
> +++ b/hw/misc/riscv_rpmi_internal.h
> @@ -0,0 +1,25 @@
> +/*
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + *
> + * RISC-V RPMI internal service helpers.
> + *
> + * Copyright (c) 2026 Qualcomm Technologies, Inc.
> + * Author:
> + *  Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
> + */
> +
> +#ifndef HW_MISC_RISCV_RPMI_INTERNAL_H
> +#define HW_MISC_RISCV_RPMI_INTERNAL_H
> +
> +#include "qapi/error.h"
> +#include "hw/misc/riscv_rpmi.h"
> +#include "librpmi.h"
> +
> +#define RPMI_PLAT_INFO "QEMU RISC-V RPMI"
> +
> +extern const struct rpmi_shmem_platform_ops rpmi_shmem_qemu_ops;
> +bool riscv_rpmi_service_enabled(RiscvRpmiState *s,
> +                                enum rpmi_servicegroup_id service_group);
> +void riscv_rpmi_context_process_a2p_request(RiscvRpmiState *s);
> +
> +#endif
> diff --git a/include/hw/misc/riscv_rpmi.h b/include/hw/misc/riscv_rpmi.h
> new file mode 100644
> index 0000000000..c207501405
> --- /dev/null
> +++ b/include/hw/misc/riscv_rpmi.h
> @@ -0,0 +1,92 @@
> +/*
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + *
> + * RISC-V RPMI definitions shared by RPMI transport and FDT helpers.
> + *
> + * Copyright (c) 2026 Qualcomm Technologies, Inc.
> + * Author:
> + *  Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
> + */
> +
> +#ifndef HW_MISC_RISCV_RPMI_H
> +#define HW_MISC_RISCV_RPMI_H
> +
> +#include "exec/hwaddr.h"
> +#include "hw/core/sysbus.h"
> +#include "qom/object.h"
> +
> +#ifdef CONFIG_LIBRPMI
> +#include "librpmi.h"
> +#else
> +enum rpmi_servicegroup_id {
> +    RPMI_SRVGRP_SYSTEM_RESET = 0x0003,
> +    RPMI_SRVGRP_SYSTEM_SUSPEND = 0x0004,
> +    RPMI_SRVGRP_HSM = 0x0005,
> +};
> +#endif
> +
> +#define RPMI_QUEUE_SLOT_SIZE 64
> +/* Minimum queue size: head, tail, and one data slot. */
> +#define RPMI_DATA_SLOT_SIZE  (3 * RPMI_QUEUE_SLOT_SIZE)
> +#define RPMI_DBREG_SIZE      0x1000
> +
> +#define RPMI_ALL_NUM_QUEUES 4
> +#define RPMI_A2P_NUM_QUEUES 2
> +#define RPMI_ALL_NUM_REGS   (RPMI_ALL_NUM_QUEUES + 1)
> +#define RPMI_A2P_NUM_REGS   (RPMI_A2P_NUM_QUEUES + 1)
> +
> +#define TYPE_RISCV_RPMI "riscv-rpmi"
> +OBJECT_DECLARE_SIMPLE_TYPE(RiscvRpmiState, RISCV_RPMI)
> +
> +struct rpmi_context;
> +struct rpmi_service_group;
> +struct rpmi_shmem;
> +struct rpmi_transport;
> +
> +typedef struct RiscvRpmiServiceConfig {
> +    const char *node_name;
> +    const char *compatible;
> +    enum rpmi_servicegroup_id service_group;
> +    bool has_mpxy_channel;
> +    uint32_t mpxy_channel;
> +} RiscvRpmiServiceConfig;
> +
> +typedef struct RiscvRpmiConfig {
> +    hwaddr doorbell_base;
> +    hwaddr shmem_base;
> +    hwaddr shmem_size;
> +    uint32_t a2p_req_size;
> +    uint32_t p2a_req_size;
> +    const char *platform_info;
> +
> +    const uint32_t *hart_ids;
> +    uint32_t hart_count;
> +    const RiscvRpmiServiceConfig *services;
> +    uint32_t service_count;
> +} RiscvRpmiConfig;
> +
> +struct RiscvRpmiState {
> +    SysBusDevice parent_obj;
> +
> +    MemoryRegion mmio;
> +    MemoryRegion shmem;
> +    uint64_t shmem_base;
> +    uint64_t shmem_size;
> +    uint32_t a2p_req_size;
> +    uint32_t p2a_req_size;
> +    char *platform_info;
> +
> +    uint32_t *hart_ids;
> +    uint32_t hart_count;
> +    const RiscvRpmiServiceConfig *services;
> +    uint32_t service_count;
> +    uint32_t doorbell;
> +    struct rpmi_shmem *rpmi_shmem;
> +    struct rpmi_transport *transport;
> +    struct rpmi_context *context;
> +    bool has_shmem;
> +};
> +
> +DeviceState *riscv_rpmi_create(const RiscvRpmiConfig *cfg, Error **errp);
> +
> +#endif


